-- Purchase order lines not yet received
WITH p AS (
    SELECT 'usmf' AS company, CAST(GETDATE() AS date) AS as_of
)
SELECT h.PurchId AS order_no, h.OrderAccount AS vendor, h.PurchName AS vendor_name,
       l.ItemId AS item, l.Name AS item_name, l.PurchUnit AS unit,
       l.PurchQty AS ordered, l.RemainPurchPhysical AS remaining,
       CASE WHEN l.PurchQty <> 0 THEN ROUND(l.LineAmount * l.RemainPurchPhysical / l.PurchQty, 2) ELSE 0 END AS remaining_amount,
       l.CurrencyCode AS currency, l.DeliveryDate AS delivery_date,
       CASE WHEN DATEDIFF(day, l.DeliveryDate, p.as_of) > 0 THEN DATEDIFF(day, l.DeliveryDate, p.as_of) ELSE 0 END AS days_late
FROM p
JOIN PurchTable h ON h.DataAreaId = p.company
JOIN PurchLine l ON l.PurchId = h.PurchId AND l.DataAreaId = h.DataAreaId
WHERE l.PurchStatus = 1
  AND l.IsDeleted = 0
  AND l.RemainPurchPhysical > 0
ORDER BY l.DeliveryDate, h.PurchId, l.LineNumber;

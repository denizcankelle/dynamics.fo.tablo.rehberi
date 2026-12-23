-- Sales order lines not yet delivered
-- SalesStatus 1 is an open order. The amount is in the document currency.
WITH p AS (
    SELECT 'usmf' AS company, CAST(GETDATE() AS date) AS as_of
)
SELECT h.SalesId AS order_no, h.CustAccount AS customer, h.SalesName AS customer_name,
       l.ItemId AS item, l.Name AS item_name, l.SalesUnit AS unit,
       l.SalesQty AS ordered, l.RemainSalesPhysical AS remaining,
       CASE WHEN l.SalesQty <> 0 THEN ROUND(l.LineAmount * l.RemainSalesPhysical / l.SalesQty, 2) ELSE 0 END AS remaining_amount,
       l.CurrencyCode AS currency, l.ShippingDateRequested AS requested_ship_date,
       CASE WHEN DATEDIFF(day, l.ShippingDateRequested, p.as_of) > 0 THEN DATEDIFF(day, l.ShippingDateRequested, p.as_of) ELSE 0 END AS days_late
FROM p
JOIN SalesTable h ON h.DataAreaId = p.company
JOIN SalesLine l ON l.SalesId = h.SalesId AND l.DataAreaId = h.DataAreaId
WHERE h.SalesType = 3
  AND l.SalesStatus = 1
  AND l.RemainSalesPhysical > 0
ORDER BY l.ShippingDateRequested, h.SalesId, l.LineNum;

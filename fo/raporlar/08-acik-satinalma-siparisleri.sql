-- Teslim alınmamış satınalma siparişi satırları
WITH p AS (
    SELECT 'usmf' AS sirket, CAST(GETDATE() AS date) AS tarih
)
SELECT h.PurchId AS siparis, h.OrderAccount AS satici, h.PurchName AS satici_adi,
       l.ItemId AS stok_kodu, l.Name AS stok_adi, l.PurchUnit AS birim,
       l.PurchQty AS siparis_miktari, l.RemainPurchPhysical AS kalan,
       CASE WHEN l.PurchQty <> 0 THEN ROUND(l.LineAmount * l.RemainPurchPhysical / l.PurchQty, 2) ELSE 0 END AS kalan_tutar,
       l.CurrencyCode AS para_birimi, l.DeliveryDate AS teslim_tarihi,
       CASE WHEN DATEDIFF(day, l.DeliveryDate, p.tarih) > 0 THEN DATEDIFF(day, l.DeliveryDate, p.tarih) ELSE 0 END AS geciken_gun
FROM p
JOIN PurchTable h ON h.DataAreaId = p.sirket
JOIN PurchLine l ON l.PurchId = h.PurchId AND l.DataAreaId = h.DataAreaId
WHERE l.PurchStatus = 1
  AND l.IsDeleted = 0
  AND l.RemainPurchPhysical > 0
ORDER BY l.DeliveryDate, h.PurchId, l.LineNumber;

-- Teslim edilmemiş satış siparişi satırları
-- SalesStatus 1 açık sipariştir. Tutar belgenin para birimindedir.
WITH p AS (
    SELECT 'usmf' AS sirket, CAST(GETDATE() AS date) AS tarih
)
SELECT h.SalesId AS siparis, h.CustAccount AS musteri, h.SalesName AS musteri_adi,
       l.ItemId AS stok_kodu, l.Name AS stok_adi, l.SalesUnit AS birim,
       l.SalesQty AS siparis_miktari, l.RemainSalesPhysical AS kalan,
       CASE WHEN l.SalesQty <> 0 THEN ROUND(l.LineAmount * l.RemainSalesPhysical / l.SalesQty, 2) ELSE 0 END AS kalan_tutar,
       l.CurrencyCode AS para_birimi, l.ShippingDateRequested AS istenen_sevk,
       CASE WHEN DATEDIFF(day, l.ShippingDateRequested, p.tarih) > 0 THEN DATEDIFF(day, l.ShippingDateRequested, p.tarih) ELSE 0 END AS geciken_gun
FROM p
JOIN SalesTable h ON h.DataAreaId = p.sirket
JOIN SalesLine l ON l.SalesId = h.SalesId AND l.DataAreaId = h.DataAreaId
WHERE h.SalesType = 3
  AND l.SalesStatus = 1
  AND l.RemainSalesPhysical > 0
ORDER BY l.ShippingDateRequested, h.SalesId, l.LineNum;

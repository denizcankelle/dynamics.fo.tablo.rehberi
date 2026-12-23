-- Depo bazında eldeki stok
-- Kaynak: InventSum. Miktarlar stok birimindedir. Değer, finansal ve fiziksel maliyetin toplamıdır.
WITH p AS (
    SELECT 'usmf' AS sirket
)
SELECT s.ItemId AS stok_kodu, i.NameAlias AS arama_adi, b.InventSiteId AS site, b.InventLocationId AS depo,
       SUM(s.PhysicalInvent) AS fiziksel, SUM(s.ReservPhysical) AS rezerve, SUM(s.AvailPhysical) AS kullanilabilir,
       SUM(s.Ordered) AS sipariste, SUM(s.PostedValue + s.PhysicalValue) AS deger
FROM p
JOIN InventSum s ON s.DataAreaId = p.sirket
JOIN InventDim b ON b.InventDimId = s.InventDimId AND b.DataAreaId = s.DataAreaId
JOIN InventTable i ON i.ItemId = s.ItemId AND i.DataAreaId = s.DataAreaId
WHERE s.Closed = 0
GROUP BY s.ItemId, i.NameAlias, b.InventSiteId, b.InventLocationId
HAVING SUM(s.PhysicalInvent) <> 0 OR SUM(s.Ordered) <> 0
ORDER BY stok_kodu, depo;

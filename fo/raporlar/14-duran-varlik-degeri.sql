-- Duran varlıkların seçilen tarihteki net defter değeri
-- Edinme artı, amortisman eksi yazıldığı için hareketlerin toplamı net değeri verir.
WITH p AS (
    SELECT 'usmf' AS sirket, CAST(GETDATE() AS date) AS tarih
)
SELECT v.AssetGroup AS grup, v.AssetId AS varlik, v.Name AS varlik_adi, h.BookId AS defter, SUM(h.AmountMST) AS net_deger
FROM p
JOIN AssetTrans h ON h.DataAreaId = p.sirket AND h.TransDate <= p.tarih
JOIN AssetTable v ON v.AssetId = h.AssetId AND v.DataAreaId = h.DataAreaId
GROUP BY v.AssetGroup, v.AssetId, v.Name, h.BookId
HAVING SUM(h.AmountMST) <> 0
ORDER BY grup, varlik, defter;

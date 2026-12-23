-- Hareketsiz stok: elde olup seçilen gün sayısından uzun süredir çıkışı olmayan stoklar
-- Transfer (6, 21, 22) ve sayım (13) hareketleri sayılmaz. Son girişi yeni olan stoklar listelenmez.
WITH p AS (
    SELECT 'usmf' AS sirket, 180 AS gun, CAST(GETDATE() AS date) AS tarih
), stok AS (
    SELECT s.ItemId, SUM(s.PhysicalInvent) AS eldeki, SUM(s.PostedValue + s.PhysicalValue) AS deger
    FROM p
    JOIN InventSum s ON s.DataAreaId = p.sirket AND s.Closed = 0
    GROUP BY s.ItemId
    HAVING SUM(s.PhysicalInvent) > 0
), hareket AS (
    SELECT h.ItemId,
           MAX(CASE WHEN h.StatusIssue IN (1, 2) THEN h.DatePhysical END) AS son_cikis,
           MAX(CASE WHEN h.StatusReceipt IN (1, 2) THEN h.DatePhysical END) AS son_giris
    FROM p
    JOIN InventTrans h ON h.DataAreaId = p.sirket
    JOIN InventTransOrigin o ON o.RecId = h.InventTransOrigin
    WHERE o.ReferenceCategory NOT IN (6, 13, 21, 22)
    GROUP BY h.ItemId
)
SELECT s.ItemId AS stok_kodu, i.NameAlias AS arama_adi, s.eldeki, s.deger, h.son_giris, h.son_cikis,
       DATEDIFF(day, COALESCE(h.son_cikis, h.son_giris), p.tarih) AS hareketsiz_gun
FROM stok s
CROSS JOIN p
JOIN InventTable i ON i.ItemId = s.ItemId AND i.DataAreaId = p.sirket
LEFT JOIN hareket h ON h.ItemId = s.ItemId
WHERE COALESCE(h.son_cikis, CAST('1900-01-01' AS date)) < DATEADD(day, -p.gun, p.tarih)
  AND COALESCE(h.son_giris, CAST('1900-01-01' AS date)) < DATEADD(day, -p.gun, p.tarih)
ORDER BY s.deger DESC, stok_kodu;

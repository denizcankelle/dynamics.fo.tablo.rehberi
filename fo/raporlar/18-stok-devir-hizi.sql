-- Stok devir hızı: dönem çıkışının ortalama stoka oranı ve stokta kalma günü
-- Ortalama stok = (dönem başı + dönem sonu) / 2. Miktar bazındadır. GUN, seçilen dönemin gün sayısıdır.
-- Çıkış: satış siparişi (0) ve üretim malzemesi (8) hareketleri, iadeler düşülmüş. Yalnızca fiziksel kaydı yapılmış hareketler alınır.
WITH P AS (
    SELECT 'usmf' AS SIRKET, CAST('2026-01-01' AS date) AS BAS, CAST('2026-12-31' AS date) AS BIT, 365 AS GUN
), STOK_OZET AS (
    SELECT h.ItemId AS STOK,
           SUM(CASE WHEN h.DatePhysical < P.BAS THEN h.Qty ELSE 0 END) AS DONEM_BASI,
           SUM(h.Qty) AS DONEM_SONU,
           SUM(CASE WHEN h.DatePhysical >= P.BAS AND o.ReferenceCategory IN (0, 8) THEN -h.Qty ELSE 0 END) AS CIKIS
    FROM P
    JOIN InventTrans h ON h.DataAreaId = P.SIRKET AND h.DatePhysical < DATEADD(day, 1, P.BIT)
    JOIN InventTransOrigin o ON o.RecId = h.InventTransOrigin
    WHERE h.StatusIssue IN (1, 2) OR h.StatusReceipt IN (1, 2)
    GROUP BY h.ItemId
)
SELECT k.STOK AS STOK_KODU, i.NameAlias AS STOK_ADI,
       k.DONEM_BASI AS DONEM_BASI, k.DONEM_SONU AS DONEM_SONU, k.CIKIS AS CIKIS,
       ROUND(k.CIKIS / NULLIF((k.DONEM_BASI + k.DONEM_SONU) / 2.0, 0), 2) AS DEVIR_HIZI,
       ROUND(P.GUN * (k.DONEM_BASI + k.DONEM_SONU) / 2.0 / NULLIF(k.CIKIS, 0), 0) AS STOKTA_KALMA_GUNU
FROM STOK_OZET k
CROSS JOIN P
JOIN InventTable i ON i.ItemId = k.STOK AND i.DataAreaId = P.SIRKET
WHERE k.CIKIS <> 0 OR k.DONEM_BASI <> 0 OR k.DONEM_SONU <> 0
ORDER BY DEVIR_HIZI DESC, STOK_KODU;

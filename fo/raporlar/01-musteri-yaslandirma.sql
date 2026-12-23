-- Müşteri açık kalemleri ve yaşlandırma (vadeye göre)
-- Kaynak: CustTransOpen, bugünkü açık kalemler. Tutarlar şirket para birimindedir; tahsilat ve iadeler eksidir.
WITH p AS (
    SELECT 'usmf' AS sirket, CAST(GETDATE() AS date) AS tarih
), k AS (
    SELECT o.AccountNum, o.DueDate, o.AmountMST AS tutar
    FROM p
    JOIN CustTransOpen o ON o.DataAreaId = p.sirket
)
SELECT c.AccountNum AS musteri, t.Name AS musteri_adi, c.CustGroup AS grup,
       SUM(k.tutar) AS acik_toplam,
       SUM(CASE WHEN DATEDIFF(day, k.DueDate, p.tarih) <= 0 THEN k.tutar ELSE 0 END) AS vadesi_gelmeyen,
       SUM(CASE WHEN DATEDIFF(day, k.DueDate, p.tarih) BETWEEN 1 AND 30 THEN k.tutar ELSE 0 END) AS gun_1_30,
       SUM(CASE WHEN DATEDIFF(day, k.DueDate, p.tarih) BETWEEN 31 AND 60 THEN k.tutar ELSE 0 END) AS gun_31_60,
       SUM(CASE WHEN DATEDIFF(day, k.DueDate, p.tarih) BETWEEN 61 AND 90 THEN k.tutar ELSE 0 END) AS gun_61_90,
       SUM(CASE WHEN DATEDIFF(day, k.DueDate, p.tarih) > 90 THEN k.tutar ELSE 0 END) AS gun_90_ustu
FROM k
CROSS JOIN p
JOIN CustTable c ON c.AccountNum = k.AccountNum AND c.DataAreaId = p.sirket
LEFT JOIN DirPartyTable t ON t.RecId = c.Party
GROUP BY c.AccountNum, t.Name, c.CustGroup
HAVING SUM(k.tutar) <> 0
ORDER BY acik_toplam DESC, musteri;

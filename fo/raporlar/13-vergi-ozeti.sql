-- Ay ve vergi kodu bazında vergi
-- Satış vergisi eksi, alış vergisi artı tutulur. Beyanname yerine geçmez.
WITH p AS (
    SELECT 'usmf' AS sirket, CAST('2026-01-01' AS date) AS ilk, CAST('2026-12-31' AS date) AS son
)
SELECT YEAR(v.TransDate) AS yil, MONTH(v.TransDate) AS ay, v.TaxCode AS vergi_kodu, k.TaxName AS vergi_adi,
       SUM(v.TaxBaseAmount) AS matrah, SUM(v.TaxAmount) AS vergi
FROM p
JOIN TaxTrans v ON v.DataAreaId = p.sirket AND v.TransDate BETWEEN p.ilk AND p.son
LEFT JOIN TaxTable k ON k.TaxCode = v.TaxCode AND k.DataAreaId = v.DataAreaId
GROUP BY YEAR(v.TransDate), MONTH(v.TransDate), v.TaxCode, k.TaxName
ORDER BY yil, ay, vergi_kodu;

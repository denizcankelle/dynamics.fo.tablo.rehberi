-- Tax by month and tax code
-- Tax on sales is stored as negative, tax on purchases as positive. It does not replace a tax return.
WITH p AS (
    SELECT 'usmf' AS company, CAST('2026-01-01' AS date) AS date_from, CAST('2026-12-31' AS date) AS date_to
)
SELECT YEAR(v.TransDate) AS year, MONTH(v.TransDate) AS month, v.TaxCode AS tax_code, k.TaxName AS tax_name,
       SUM(v.TaxBaseAmount) AS tax_base, SUM(v.TaxAmount) AS tax
FROM p
JOIN TaxTrans v ON v.DataAreaId = p.company AND v.TransDate BETWEEN p.date_from AND p.date_to
LEFT JOIN TaxTable k ON k.TaxCode = v.TaxCode AND k.DataAreaId = v.DataAreaId
GROUP BY YEAR(v.TransDate), MONTH(v.TransDate), v.TaxCode, k.TaxName
ORDER BY year, month, tax_code;

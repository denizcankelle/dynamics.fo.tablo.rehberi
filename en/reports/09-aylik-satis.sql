-- Monthly sales (before tax, company currency)
-- Shows posted customer invoices. Lines of returns and credit notes are negative. Free text invoices are in the same table.
WITH p AS (
    SELECT 'usmf' AS company, CAST('2026-01-01' AS date) AS date_from, CAST('2026-12-31' AS date) AS date_to
)
SELECT YEAR(l.InvoiceDate) AS year, MONTH(l.InvoiceDate) AS month,
       SUM(CASE WHEN l.LineAmountMST > 0 THEN l.LineAmountMST ELSE 0 END) AS sales,
       SUM(CASE WHEN l.LineAmountMST < 0 THEN -l.LineAmountMST ELSE 0 END) AS returns,
       SUM(l.LineAmountMST) AS net_sales
FROM p
JOIN CustInvoiceTrans l ON l.DataAreaId = p.company AND l.InvoiceDate BETWEEN p.date_from AND p.date_to
GROUP BY YEAR(l.InvoiceDate), MONTH(l.InvoiceDate)
ORDER BY year, month;

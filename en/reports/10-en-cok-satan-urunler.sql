-- Best-selling items (net of returns)
WITH p AS (
    SELECT 'usmf' AS company, CAST('2026-01-01' AS date) AS date_from, CAST('2026-12-31' AS date) AS date_to
)
SELECT TOP 50 l.ItemId AS item, MAX(l.Name) AS item_name,
       SUM(l.InventQty) AS quantity, SUM(l.LineAmountMST) AS amount
FROM p
JOIN CustInvoiceTrans l ON l.DataAreaId = p.company AND l.InvoiceDate BETWEEN p.date_from AND p.date_to
WHERE l.ItemId <> ''
GROUP BY l.ItemId
ORDER BY amount DESC, item;

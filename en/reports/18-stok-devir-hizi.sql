-- Inventory turnover: issues divided by average stock, and days on hand
-- Average stock = (opening + closing) / 2, in quantity. DAYS is the number of days in the period.
-- Issues: sales order (0) and production line (8) transactions, net of returns. Only physically posted transactions are used.
WITH P AS (
    SELECT 'usmf' AS COMPANY, CAST('2026-01-01' AS date) AS PERIOD_START, CAST('2026-12-31' AS date) AS PERIOD_END, 365 AS DAYS
), STOCK_SUMMARY AS (
    SELECT h.ItemId AS ITEM,
           SUM(CASE WHEN h.DatePhysical < P.PERIOD_START THEN h.Qty ELSE 0 END) AS OPENING_QTY,
           SUM(h.Qty) AS CLOSING_QTY,
           SUM(CASE WHEN h.DatePhysical >= P.PERIOD_START AND o.ReferenceCategory IN (0, 8) THEN -h.Qty ELSE 0 END) AS ISSUED_QTY
    FROM P
    JOIN InventTrans h ON h.DataAreaId = P.COMPANY AND h.DatePhysical < DATEADD(day, 1, P.PERIOD_END)
    JOIN InventTransOrigin o ON o.RecId = h.InventTransOrigin
    WHERE h.StatusIssue IN (1, 2) OR h.StatusReceipt IN (1, 2)
    GROUP BY h.ItemId
)
SELECT k.ITEM AS ITEM_CODE, i.NameAlias AS ITEM_NAME,
       k.OPENING_QTY AS OPENING, k.CLOSING_QTY AS CLOSING, k.ISSUED_QTY AS ISSUED,
       ROUND(k.ISSUED_QTY / NULLIF((k.OPENING_QTY + k.CLOSING_QTY) / 2.0, 0), 2) AS TURNOVER,
       ROUND(P.DAYS * (k.OPENING_QTY + k.CLOSING_QTY) / 2.0 / NULLIF(k.ISSUED_QTY, 0), 0) AS DAYS_ON_HAND
FROM STOCK_SUMMARY k
CROSS JOIN P
JOIN InventTable i ON i.ItemId = k.ITEM AND i.DataAreaId = P.COMPANY
WHERE k.ISSUED_QTY <> 0 OR k.OPENING_QTY <> 0 OR k.CLOSING_QTY <> 0
ORDER BY TURNOVER DESC, ITEM_CODE;

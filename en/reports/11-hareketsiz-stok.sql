-- Slow-moving stock: items on hand with no issue for more than the given number of days
-- Transfers (6, 21, 22) and counting (13) are ignored. Items received recently are not listed.
WITH p AS (
    SELECT 'usmf' AS company, 180 AS days, CAST(GETDATE() AS date) AS as_of
), stock AS (
    SELECT s.ItemId, SUM(s.PhysicalInvent) AS on_hand, SUM(s.PostedValue + s.PhysicalValue) AS stock_value
    FROM p
    JOIN InventSum s ON s.DataAreaId = p.company AND s.Closed = 0
    GROUP BY s.ItemId
    HAVING SUM(s.PhysicalInvent) > 0
), movement AS (
    SELECT h.ItemId,
           MAX(CASE WHEN h.StatusIssue IN (1, 2) THEN h.DatePhysical END) AS last_issue,
           MAX(CASE WHEN h.StatusReceipt IN (1, 2) THEN h.DatePhysical END) AS last_receipt
    FROM p
    JOIN InventTrans h ON h.DataAreaId = p.company
    JOIN InventTransOrigin o ON o.RecId = h.InventTransOrigin
    WHERE o.ReferenceCategory NOT IN (6, 13, 21, 22)
    GROUP BY h.ItemId
)
SELECT s.ItemId AS item, i.NameAlias AS search_name, s.on_hand, s.stock_value, h.last_receipt, h.last_issue,
       DATEDIFF(day, COALESCE(h.last_issue, h.last_receipt), p.as_of) AS idle_days
FROM stock s
CROSS JOIN p
JOIN InventTable i ON i.ItemId = s.ItemId AND i.DataAreaId = p.company
LEFT JOIN movement h ON h.ItemId = s.ItemId
WHERE COALESCE(h.last_issue, CAST('1900-01-01' AS date)) < DATEADD(day, -p.days, p.as_of)
  AND COALESCE(h.last_receipt, CAST('1900-01-01' AS date)) < DATEADD(day, -p.days, p.as_of)
ORDER BY s.stock_value DESC, item;

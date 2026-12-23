-- Item profitability: net sales, cost, profit and margin
-- Sales come from invoice lines, cost from the financial posting of inventory transactions, both dated in the period. Cost adjustments may be missing if the inventory close has not been run.
WITH P AS (
    SELECT 'usmf' AS COMPANY, CAST('2026-01-01' AS date) AS PERIOD_START, CAST('2026-12-31' AS date) AS PERIOD_END
), SALES AS (
    SELECT l.ItemId, SUM(l.InventQty) AS QTY, SUM(l.LineAmountMST) AS AMOUNT
    FROM P
    JOIN CustInvoiceTrans l ON l.DataAreaId = P.COMPANY AND l.InvoiceDate BETWEEN P.PERIOD_START AND P.PERIOD_END
    WHERE l.ItemId <> ''
    GROUP BY l.ItemId
), COGS AS (
    SELECT h.ItemId, -SUM(h.CostAmountPosted + h.CostAmountAdjustment) AS COST
    FROM P
    JOIN InventTrans h ON h.DataAreaId = P.COMPANY AND h.DateFinancial BETWEEN P.PERIOD_START AND P.PERIOD_END
    JOIN InventTransOrigin o ON o.RecId = h.InventTransOrigin AND o.ReferenceCategory = 0
    GROUP BY h.ItemId
), PROFITABILITY AS (
    SELECT s.ItemId AS ITEM, s.QTY, s.AMOUNT AS SALES, COALESCE(g.COST, 0) AS COST
    FROM SALES s
    LEFT JOIN COGS g ON g.ItemId = s.ItemId
)
SELECT k.ITEM AS ITEM_CODE, i.NameAlias AS ITEM_NAME,
       k.QTY AS NET_QUANTITY, k.SALES AS NET_SALES, k.COST AS COST,
       k.SALES - k.COST AS PROFIT,
       ROUND(100.0 * (k.SALES - k.COST) / NULLIF(k.SALES, 0), 1) AS MARGIN_PCT
FROM PROFITABILITY k
CROSS JOIN P
JOIN InventTable i ON i.ItemId = k.ITEM AND i.DataAreaId = P.COMPANY
ORDER BY PROFIT DESC, ITEM_CODE;

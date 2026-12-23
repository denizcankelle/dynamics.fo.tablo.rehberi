-- Purchasing performance: on-time delivery and fill rate by vendor
-- Uses order lines whose due date is in the selected range. A line is on time if the full quantity arrived on or before the due date.
-- The requested delivery date is used when there is no confirmed date. Cancelled lines (4) are left out. Receipts are the vendor packing slip lines.
WITH P AS (
    SELECT 'usmf' AS COMPANY, CAST('2026-01-01' AS date) AS PERIOD_START, CAST(GETDATE() AS date) AS PERIOD_END
), LINES AS (
    SELECT l.VendAccount, l.InventTransId, l.PurchQty,
           CASE WHEN l.ConfirmedDlv > '1900-01-01' THEN l.ConfirmedDlv ELSE l.DeliveryDate END AS DUE
    FROM P
    JOIN PurchLine l ON l.DataAreaId = P.COMPANY
    WHERE l.PurchStatus <> 4 AND l.PurchQty > 0
), ORDER_LINE AS (
    SELECT s.VendAccount AS VENDOR, s.InventTransId AS ID, s.DUE, s.PurchQty AS QTY
    FROM LINES s
    JOIN P ON s.DUE BETWEEN P.PERIOD_START AND P.PERIOD_END
), RECEIPTS AS (
    SELECT t.InventTransId AS ID, t.DeliveryDate AS DOC_DATE, t.Qty AS QTY
    FROM P
    JOIN VendPackingSlipTrans t ON t.DataAreaId = P.COMPANY
), SUMMARY AS (
    SELECT s.VENDOR, s.ID, s.DUE, s.QTY,
           COALESCE(SUM(t.QTY), 0) AS RECEIVED_QTY,
           COALESCE(SUM(CASE WHEN t.DOC_DATE <= s.DUE THEN t.QTY END), 0) AS ON_TIME,
           MAX(t.DOC_DATE) AS LAST_RECEIPT
    FROM ORDER_LINE s
    LEFT JOIN RECEIPTS t ON t.ID = s.ID
    GROUP BY s.VENDOR, s.ID, s.DUE, s.QTY
)
SELECT o.VENDOR AS VENDOR_CODE, d.Name AS VENDOR_NAME,
       COUNT(*) AS ORDER_LINES,
       ROUND(100.0 * SUM(CASE WHEN o.ON_TIME >= o.QTY THEN 1 ELSE 0 END) / COUNT(*), 1) AS ON_TIME_PCT,
       SUM(CASE WHEN o.ON_TIME < o.QTY THEN 1 ELSE 0 END) AS LATE_LINES,
       ROUND(AVG(CASE WHEN o.ON_TIME < o.QTY AND o.LAST_RECEIPT > o.DUE THEN 1.0 * DATEDIFF(day, o.DUE, o.LAST_RECEIPT) END), 1) AS AVG_DELAY_DAYS,
       SUM(o.QTY) AS ORDERED, SUM(o.RECEIVED_QTY) AS RECEIVED,
       ROUND(100.0 * SUM(o.RECEIVED_QTY) / NULLIF(SUM(o.QTY), 0), 1) AS FILL_RATE_PCT
FROM SUMMARY o
CROSS JOIN P
JOIN VendTable v ON v.AccountNum = o.VENDOR AND v.DataAreaId = P.COMPANY
JOIN DirPartyTable d ON d.RecId = v.Party
GROUP BY o.VENDOR, d.Name
ORDER BY ON_TIME_PCT, VENDOR_CODE;

-- Open customer items and aging (by due date)
-- Source: CustTransOpen, items open today. Amounts are in the company currency; payments and credit notes are negative.
WITH p AS (
    SELECT 'usmf' AS company, CAST(GETDATE() AS date) AS as_of
), k AS (
    SELECT o.AccountNum, o.DueDate, o.AmountMST AS amount
    FROM p
    JOIN CustTransOpen o ON o.DataAreaId = p.company
)
SELECT c.AccountNum AS customer, t.Name AS customer_name, c.CustGroup AS customer_group,
       SUM(k.amount) AS total_open,
       SUM(CASE WHEN DATEDIFF(day, k.DueDate, p.as_of) <= 0 THEN k.amount ELSE 0 END) AS not_due,
       SUM(CASE WHEN DATEDIFF(day, k.DueDate, p.as_of) BETWEEN 1 AND 30 THEN k.amount ELSE 0 END) AS days_1_30,
       SUM(CASE WHEN DATEDIFF(day, k.DueDate, p.as_of) BETWEEN 31 AND 60 THEN k.amount ELSE 0 END) AS days_31_60,
       SUM(CASE WHEN DATEDIFF(day, k.DueDate, p.as_of) BETWEEN 61 AND 90 THEN k.amount ELSE 0 END) AS days_61_90,
       SUM(CASE WHEN DATEDIFF(day, k.DueDate, p.as_of) > 90 THEN k.amount ELSE 0 END) AS over_90_days
FROM k
CROSS JOIN p
JOIN CustTable c ON c.AccountNum = k.AccountNum AND c.DataAreaId = p.company
LEFT JOIN DirPartyTable t ON t.RecId = c.Party
GROUP BY c.AccountNum, t.Name, c.CustGroup
HAVING SUM(k.amount) <> 0
ORDER BY total_open DESC, customer;

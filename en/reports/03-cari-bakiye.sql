-- Current balances of customers and vendors
-- A positive balance is owed to you, a negative one is owed by you.
WITH p AS (
    SELECT 'usmf' AS company
)
SELECT 'Customer' AS type, c.AccountNum AS account, t.Name AS name, SUM(o.AmountMST) AS balance
FROM p
JOIN CustTransOpen o ON o.DataAreaId = p.company
JOIN CustTable c ON c.AccountNum = o.AccountNum AND c.DataAreaId = o.DataAreaId
LEFT JOIN DirPartyTable t ON t.RecId = c.Party
GROUP BY c.AccountNum, t.Name
HAVING SUM(o.AmountMST) <> 0
UNION ALL
SELECT 'Vendor', v.AccountNum, t.Name, SUM(o.AmountMST)
FROM p
JOIN VendTransOpen o ON o.DataAreaId = p.company
JOIN VendTable v ON v.AccountNum = o.AccountNum AND v.DataAreaId = o.DataAreaId
LEFT JOIN DirPartyTable t ON t.RecId = v.Party
GROUP BY v.AccountNum, t.Name
HAVING SUM(o.AmountMST) <> 0
ORDER BY type, balance DESC;

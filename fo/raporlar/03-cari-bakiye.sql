-- Müşteri ve satıcıların güncel bakiyesi
-- Artı bakiye size borçlu, eksi bakiye sizden alacaklı demektir.
WITH p AS (
    SELECT 'usmf' AS sirket
)
SELECT 'Müşteri' AS tur, c.AccountNum AS hesap, t.Name AS ad, SUM(o.AmountMST) AS bakiye
FROM p
JOIN CustTransOpen o ON o.DataAreaId = p.sirket
JOIN CustTable c ON c.AccountNum = o.AccountNum AND c.DataAreaId = o.DataAreaId
LEFT JOIN DirPartyTable t ON t.RecId = c.Party
GROUP BY c.AccountNum, t.Name
HAVING SUM(o.AmountMST) <> 0
UNION ALL
SELECT 'Satıcı', v.AccountNum, t.Name, SUM(o.AmountMST)
FROM p
JOIN VendTransOpen o ON o.DataAreaId = p.sirket
JOIN VendTable v ON v.AccountNum = o.AccountNum AND v.DataAreaId = o.DataAreaId
LEFT JOIN DirPartyTable t ON t.RecId = v.Party
GROUP BY v.AccountNum, t.Name
HAVING SUM(o.AmountMST) <> 0
ORDER BY tur, bakiye DESC;

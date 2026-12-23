-- Main address, phone and email of customers
-- Addresses are linked through DirPartyTable and have validity dates.
WITH p AS (
    SELECT 'usmf' AS company, GETDATE() AS now_utc
)
SELECT c.AccountNum AS customer, t.Name AS name, a.City AS city, a.Address AS address,
       e1.Locator AS phone, e2.Locator AS email
FROM p
JOIN CustTable c ON c.DataAreaId = p.company
JOIN DirPartyTable t ON t.RecId = c.Party
LEFT JOIN LogisticsPostalAddress a ON a.Location = t.PrimaryAddressLocation AND p.now_utc BETWEEN a.ValidFrom AND a.ValidTo
LEFT JOIN LogisticsElectronicAddress e1 ON e1.RecId = t.PrimaryContactPhone
LEFT JOIN LogisticsElectronicAddress e2 ON e2.RecId = t.PrimaryContactEmail
ORDER BY c.AccountNum;

-- Müşterilerin ana adresi, telefonu ve e-postası
-- Adresler DirPartyTable üzerinden bağlanır ve geçerlilik tarihi taşır.
WITH p AS (
    SELECT 'usmf' AS sirket, GETDATE() AS simdi
)
SELECT c.AccountNum AS musteri, t.Name AS ad, a.City AS sehir, a.Address AS adres,
       e1.Locator AS telefon, e2.Locator AS eposta
FROM p
JOIN CustTable c ON c.DataAreaId = p.sirket
JOIN DirPartyTable t ON t.RecId = c.Party
LEFT JOIN LogisticsPostalAddress a ON a.Location = t.PrimaryAddressLocation AND p.simdi BETWEEN a.ValidFrom AND a.ValidTo
LEFT JOIN LogisticsElectronicAddress e1 ON e1.RecId = t.PrimaryContactPhone
LEFT JOIN LogisticsElectronicAddress e2 ON e2.RecId = t.PrimaryContactEmail
ORDER BY c.AccountNum;

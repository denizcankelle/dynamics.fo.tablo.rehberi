-- Banka hesaplarının bakiyesi
WITH p AS (
    SELECT 'usmf' AS sirket, CAST(GETDATE() AS date) AS tarih
)
SELECT b.AccountID AS banka_hesabi, b.Name AS ad, b.CurrencyCode AS para_birimi,
       SUM(h.BankTransAmountCur) AS hesap_bakiyesi, SUM(h.AmountMST) AS sirket_bakiyesi, MAX(h.TransDate) AS son_hareket
FROM p
JOIN BankAccountTable b ON b.DataAreaId = p.sirket
JOIN BankAccountTrans h ON h.AccountId = b.AccountID AND h.DataAreaId = b.DataAreaId AND h.TransDate <= p.tarih
GROUP BY b.AccountID, b.Name, b.CurrencyCode
ORDER BY banka_hesabi;

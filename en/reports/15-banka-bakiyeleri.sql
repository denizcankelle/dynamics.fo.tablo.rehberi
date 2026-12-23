-- Balances of bank accounts
WITH p AS (
    SELECT 'usmf' AS company, CAST(GETDATE() AS date) AS as_of
)
SELECT b.AccountID AS bank_account, b.Name AS name, b.CurrencyCode AS currency,
       SUM(h.BankTransAmountCur) AS account_balance, SUM(h.AmountMST) AS company_balance, MAX(h.TransDate) AS last_transaction
FROM p
JOIN BankAccountTable b ON b.DataAreaId = p.company
JOIN BankAccountTrans h ON h.AccountId = b.AccountID AND h.DataAreaId = b.DataAreaId AND h.TransDate <= p.as_of
GROUP BY b.AccountID, b.Name, b.CurrencyCode
ORDER BY bank_account;

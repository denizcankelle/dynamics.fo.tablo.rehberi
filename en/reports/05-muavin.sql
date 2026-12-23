-- Transactions of a main account
WITH p AS (
    SELECT 'usmf' AS company, '110110' AS account, CAST('2026-01-01' AS date) AS date_from, CAST('2026-12-31' AS date) AS date_to
)
SELECT f.AccountingDate AS posting_date, f.SubledgerVoucher AS voucher, f.JournalNumber AS journal_number,
       s.LedgerAccount AS account_and_dimensions, s.Text AS description,
       CASE WHEN s.IsCredit = 0 THEN s.AccountingCurrencyAmount ELSE 0 END AS debit,
       CASE WHEN s.IsCredit = 1 THEN -s.AccountingCurrencyAmount ELSE 0 END AS credit,
       s.TransactionCurrencyCode AS currency, s.TransactionCurrencyAmount AS currency_amount
FROM p
JOIN Ledger d ON d.Name = p.company
JOIN GeneralJournalEntry f ON f.Ledger = d.RecId AND f.AccountingDate BETWEEN p.date_from AND p.date_to
JOIN GeneralJournalAccountEntry s ON s.GeneralJournalEntry = f.RecId
JOIN MainAccount a ON a.RecId = s.MainAccount AND a.MainAccountId = p.account
WHERE f.PostingLayer = 0
ORDER BY f.AccountingDate, f.JournalNumber, s.RecId;

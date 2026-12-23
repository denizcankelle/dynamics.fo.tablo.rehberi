-- Trial balance (by main account, company currency)
-- Ledger entries have no DataAreaId; the company is found through the Ledger table. PostingLayer 0 is the current layer.
-- If a year-end close was run, its closing and opening entries are included.
WITH p AS (
    SELECT 'usmf' AS company, CAST('2026-01-01' AS date) AS date_from, CAST('2026-12-31' AS date) AS date_to
)
SELECT a.MainAccountId AS account_no, a.Name AS account_name,
       SUM(CASE WHEN f.AccountingDate < p.date_from THEN s.AccountingCurrencyAmount ELSE 0 END) AS opening,
       SUM(CASE WHEN f.AccountingDate >= p.date_from AND s.IsCredit = 0 THEN s.AccountingCurrencyAmount ELSE 0 END) AS debit,
       SUM(CASE WHEN f.AccountingDate >= p.date_from AND s.IsCredit = 1 THEN -s.AccountingCurrencyAmount ELSE 0 END) AS credit,
       SUM(s.AccountingCurrencyAmount) AS balance
FROM p
JOIN Ledger d ON d.Name = p.company
JOIN GeneralJournalEntry f ON f.Ledger = d.RecId AND f.AccountingDate <= p.date_to
JOIN GeneralJournalAccountEntry s ON s.GeneralJournalEntry = f.RecId
JOIN MainAccount a ON a.RecId = s.MainAccount
WHERE f.PostingLayer = 0
GROUP BY a.MainAccountId, a.Name
ORDER BY a.MainAccountId;

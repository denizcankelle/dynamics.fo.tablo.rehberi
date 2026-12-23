-- Bir ana hesabın hareketleri
WITH p AS (
    SELECT 'usmf' AS sirket, '110110' AS hesap, CAST('2026-01-01' AS date) AS ilk, CAST('2026-12-31' AS date) AS son
)
SELECT f.AccountingDate AS tarih, f.SubledgerVoucher AS fis, f.JournalNumber AS muhasebe_fisi,
       s.LedgerAccount AS hesap_ve_boyutlar, s.Text AS aciklama,
       CASE WHEN s.IsCredit = 0 THEN s.AccountingCurrencyAmount ELSE 0 END AS borc,
       CASE WHEN s.IsCredit = 1 THEN -s.AccountingCurrencyAmount ELSE 0 END AS alacak,
       s.TransactionCurrencyCode AS doviz, s.TransactionCurrencyAmount AS doviz_tutari
FROM p
JOIN Ledger d ON d.Name = p.sirket
JOIN GeneralJournalEntry f ON f.Ledger = d.RecId AND f.AccountingDate BETWEEN p.ilk AND p.son
JOIN GeneralJournalAccountEntry s ON s.GeneralJournalEntry = f.RecId
JOIN MainAccount a ON a.RecId = s.MainAccount AND a.MainAccountId = p.hesap
WHERE f.PostingLayer = 0
ORDER BY f.AccountingDate, f.JournalNumber, s.RecId;

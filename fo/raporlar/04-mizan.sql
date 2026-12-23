-- Mizan (ana hesap bazında, şirket para birimi)
-- Muhasebe fişlerinde DataAreaId yoktur; şirket Ledger tablosundan bulunur. PostingLayer 0 güncel katmandır.
-- Yıl sonu kapanış fişi yapıldıysa kapanış ve açılış kayıtları da toplama girer.
WITH p AS (
    SELECT 'usmf' AS sirket, CAST('2026-01-01' AS date) AS ilk, CAST('2026-12-31' AS date) AS son
)
SELECT a.MainAccountId AS hesap_no, a.Name AS hesap_adi,
       SUM(CASE WHEN f.AccountingDate < p.ilk THEN s.AccountingCurrencyAmount ELSE 0 END) AS devir,
       SUM(CASE WHEN f.AccountingDate >= p.ilk AND s.IsCredit = 0 THEN s.AccountingCurrencyAmount ELSE 0 END) AS borc,
       SUM(CASE WHEN f.AccountingDate >= p.ilk AND s.IsCredit = 1 THEN -s.AccountingCurrencyAmount ELSE 0 END) AS alacak,
       SUM(s.AccountingCurrencyAmount) AS bakiye
FROM p
JOIN Ledger d ON d.Name = p.sirket
JOIN GeneralJournalEntry f ON f.Ledger = d.RecId AND f.AccountingDate <= p.son
JOIN GeneralJournalAccountEntry s ON s.GeneralJournalEntry = f.RecId
JOIN MainAccount a ON a.RecId = s.MainAccount
WHERE f.PostingLayer = 0
GROUP BY a.MainAccountId, a.Name
ORDER BY a.MainAccountId;

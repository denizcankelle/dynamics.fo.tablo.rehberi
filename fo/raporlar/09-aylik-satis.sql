-- Aylık satış (vergi hariç, şirket para birimi)
-- Kaydedilmiş müşteri faturalarını verir. İade ve alacak dekontu satırlarında tutar eksidir. Serbest metin faturaları da bu tablodadır.
WITH p AS (
    SELECT 'usmf' AS sirket, CAST('2026-01-01' AS date) AS ilk, CAST('2026-12-31' AS date) AS son
)
SELECT YEAR(l.InvoiceDate) AS yil, MONTH(l.InvoiceDate) AS ay,
       SUM(CASE WHEN l.LineAmountMST > 0 THEN l.LineAmountMST ELSE 0 END) AS satis,
       SUM(CASE WHEN l.LineAmountMST < 0 THEN -l.LineAmountMST ELSE 0 END) AS iade,
       SUM(l.LineAmountMST) AS net_satis
FROM p
JOIN CustInvoiceTrans l ON l.DataAreaId = p.sirket AND l.InvoiceDate BETWEEN p.ilk AND p.son
GROUP BY YEAR(l.InvoiceDate), MONTH(l.InvoiceDate)
ORDER BY yil, ay;

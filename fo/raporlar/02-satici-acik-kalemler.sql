-- Satıcı açık kalemleri
-- Satıcı hareketlerinde borcunuz eksi tutulur; burada işareti çevrildi.
WITH p AS (
    SELECT 'usmf' AS sirket, CAST(GETDATE() AS date) AS tarih
)
SELECT v.AccountNum AS satici, t.Name AS satici_adi, h.Invoice AS fatura, h.Voucher AS fis,
       o.TransDate AS hareket_tarihi, o.DueDate AS vade,
       CASE WHEN DATEDIFF(day, o.DueDate, p.tarih) > 0 THEN DATEDIFF(day, o.DueDate, p.tarih) ELSE 0 END AS geciken_gun,
       -o.AmountMST AS kalan
FROM p
JOIN VendTransOpen o ON o.DataAreaId = p.sirket
JOIN VendTrans h ON h.RecId = o.RefRecId
JOIN VendTable v ON v.AccountNum = o.AccountNum AND v.DataAreaId = o.DataAreaId
LEFT JOIN DirPartyTable t ON t.RecId = v.Party
WHERE o.AmountMST <> 0
ORDER BY o.DueDate, satici, fatura;

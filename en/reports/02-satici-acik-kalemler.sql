-- Open vendor items
-- What you owe a vendor is stored as a negative amount; the sign is reversed here.
WITH p AS (
    SELECT 'usmf' AS company, CAST(GETDATE() AS date) AS as_of
)
SELECT v.AccountNum AS vendor, t.Name AS vendor_name, h.Invoice AS invoice, h.Voucher AS voucher,
       o.TransDate AS transaction_date, o.DueDate AS due,
       CASE WHEN DATEDIFF(day, o.DueDate, p.as_of) > 0 THEN DATEDIFF(day, o.DueDate, p.as_of) ELSE 0 END AS days_late,
       -o.AmountMST AS open_amount
FROM p
JOIN VendTransOpen o ON o.DataAreaId = p.company
JOIN VendTrans h ON h.RecId = o.RefRecId
JOIN VendTable v ON v.AccountNum = o.AccountNum AND v.DataAreaId = o.DataAreaId
LEFT JOIN DirPartyTable t ON t.RecId = v.Party
WHERE o.AmountMST <> 0
ORDER BY o.DueDate, vendor, invoice;

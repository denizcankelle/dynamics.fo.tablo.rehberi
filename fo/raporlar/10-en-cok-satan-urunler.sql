-- En çok satan ürünler (iadeler düşülmüş)
WITH p AS (
    SELECT 'usmf' AS sirket, CAST('2026-01-01' AS date) AS ilk, CAST('2026-12-31' AS date) AS son
)
SELECT TOP 50 l.ItemId AS stok_kodu, MAX(l.Name) AS stok_adi,
       SUM(l.InventQty) AS miktar, SUM(l.LineAmountMST) AS tutar
FROM p
JOIN CustInvoiceTrans l ON l.DataAreaId = p.sirket AND l.InvoiceDate BETWEEN p.ilk AND p.son
WHERE l.ItemId <> ''
GROUP BY l.ItemId
ORDER BY tutar DESC, stok_kodu;

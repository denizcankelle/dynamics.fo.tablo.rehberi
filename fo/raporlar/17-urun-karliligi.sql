-- Ürün kârlılığı: net satış, maliyet, kâr ve kâr yüzdesi
-- Satış fatura satırlarından, maliyet stok hareketlerinin mali kaydından gelir; iki tarih de dönem içindedir. Stok kapanışı yapılmadıysa maliyet düzeltmeleri eksik olabilir.
WITH P AS (
    SELECT 'usmf' AS SIRKET, CAST('2026-01-01' AS date) AS BAS, CAST('2026-12-31' AS date) AS BIT
), SATIS AS (
    SELECT l.ItemId, SUM(l.InventQty) AS MIKTAR, SUM(l.LineAmountMST) AS TUTAR
    FROM P
    JOIN CustInvoiceTrans l ON l.DataAreaId = P.SIRKET AND l.InvoiceDate BETWEEN P.BAS AND P.BIT
    WHERE l.ItemId <> ''
    GROUP BY l.ItemId
), GIDER AS (
    SELECT h.ItemId, -SUM(h.CostAmountPosted + h.CostAmountAdjustment) AS MALIYET
    FROM P
    JOIN InventTrans h ON h.DataAreaId = P.SIRKET AND h.DateFinancial BETWEEN P.BAS AND P.BIT
    JOIN InventTransOrigin o ON o.RecId = h.InventTransOrigin AND o.ReferenceCategory = 0
    GROUP BY h.ItemId
), KARLILIK AS (
    SELECT s.ItemId AS STOK, s.MIKTAR, s.TUTAR AS SATIS, COALESCE(g.MALIYET, 0) AS MALIYET
    FROM SATIS s
    LEFT JOIN GIDER g ON g.ItemId = s.ItemId
)
SELECT k.STOK AS STOK_KODU, i.NameAlias AS STOK_ADI,
       k.MIKTAR AS NET_MIKTAR, k.SATIS AS NET_SATIS, k.MALIYET AS MALIYET,
       k.SATIS - k.MALIYET AS KAR,
       ROUND(100.0 * (k.SATIS - k.MALIYET) / NULLIF(k.SATIS, 0), 1) AS KAR_YUZDESI
FROM KARLILIK k
CROSS JOIN P
JOIN InventTable i ON i.ItemId = k.STOK AND i.DataAreaId = P.SIRKET
ORDER BY KAR DESC, STOK_KODU;

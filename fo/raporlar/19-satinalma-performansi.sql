-- Satınalma performansı: satıcı bazında zamanında teslim ve karşılama oranı
-- Teslim tarihi seçilen aralıkta olan sipariş satırları alınır. Miktarın tamamı tarihinde veya önce geldiyse satır zamanında sayılır.
-- Onaylanan teslim tarihi boşsa istenen teslim tarihi alınır. İptal edilen satırlar (4) sayılmaz. Teslim, satıcı irsaliye satırlarıdır.
WITH P AS (
    SELECT 'usmf' AS SIRKET, CAST('2026-01-01' AS date) AS BAS, CAST(GETDATE() AS date) AS BIT
), SATIR AS (
    SELECT l.VendAccount, l.InventTransId, l.PurchQty,
           CASE WHEN l.ConfirmedDlv > '1900-01-01' THEN l.ConfirmedDlv ELSE l.DeliveryDate END AS VADE
    FROM P
    JOIN PurchLine l ON l.DataAreaId = P.SIRKET
    WHERE l.PurchStatus <> 4 AND l.PurchQty > 0
), SIPARIS AS (
    SELECT s.VendAccount AS SATICI, s.InventTransId AS ID, s.VADE, s.PurchQty AS MIKTAR
    FROM SATIR s
    JOIN P ON s.VADE BETWEEN P.BAS AND P.BIT
), GIRIS AS (
    SELECT t.InventTransId AS ID, t.DeliveryDate AS TARIH, t.Qty AS MIKTAR
    FROM P
    JOIN VendPackingSlipTrans t ON t.DataAreaId = P.SIRKET
), OZET AS (
    SELECT s.SATICI, s.ID, s.VADE, s.MIKTAR,
           COALESCE(SUM(t.MIKTAR), 0) AS TESLIM,
           COALESCE(SUM(CASE WHEN t.TARIH <= s.VADE THEN t.MIKTAR END), 0) AS ZAMANINDA,
           MAX(t.TARIH) AS SON
    FROM SIPARIS s
    LEFT JOIN GIRIS t ON t.ID = s.ID
    GROUP BY s.SATICI, s.ID, s.VADE, s.MIKTAR
)
SELECT o.SATICI AS SATICI_KODU, d.Name AS SATICI_ADI,
       COUNT(*) AS SIPARIS_SATIRI,
       ROUND(100.0 * SUM(CASE WHEN o.ZAMANINDA >= o.MIKTAR THEN 1 ELSE 0 END) / COUNT(*), 1) AS ZAMANINDA_YUZDE,
       SUM(CASE WHEN o.ZAMANINDA < o.MIKTAR THEN 1 ELSE 0 END) AS GECIKEN_SATIR,
       ROUND(AVG(CASE WHEN o.ZAMANINDA < o.MIKTAR AND o.SON > o.VADE THEN 1.0 * DATEDIFF(day, o.VADE, o.SON) END), 1) AS ORT_GECIKME_GUN,
       SUM(o.MIKTAR) AS SIPARIS_MIKTARI, SUM(o.TESLIM) AS TESLIM_MIKTARI,
       ROUND(100.0 * SUM(o.TESLIM) / NULLIF(SUM(o.MIKTAR), 0), 1) AS KARSILAMA_YUZDE
FROM OZET o
CROSS JOIN P
JOIN VendTable v ON v.AccountNum = o.SATICI AND v.DataAreaId = P.SIRKET
JOIN DirPartyTable d ON d.RecId = v.Party
GROUP BY o.SATICI, d.Name
ORDER BY ZAMANINDA_YUZDE, SATICI_KODU;

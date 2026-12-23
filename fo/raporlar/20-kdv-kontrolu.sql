-- KDV kontrolü: matrah ve orandan hesaplanan KDV ile kayıtlı KDV'nin farkı
-- Yalnızca farkı TOLERANS değerini aşan satırlar gelir. Sonuç boşsa fark yoktur.
-- Vergi hareketleri işlem para birimiyle karşılaştırılır. Kısmi indirilebilir ve sorumlu sıfatıyla KDV kodlarında fark çıkması olağandır.
WITH P AS (
    SELECT 'usmf' AS SIRKET, CAST('2026-01-01' AS date) AS BAS, CAST('2026-12-31' AS date) AS BIT, 0.05 AS TOLERANS
), VERGI AS (
    SELECT v.Voucher AS BELGE, v.TransDate AS TARIH, v.TaxCode AS CARI, v.TaxValue AS ORAN, v.TaxBaseAmountCur AS MATRAH, v.TaxAmountCur AS KDV
    FROM P
    JOIN TaxTrans v ON v.DataAreaId = P.SIRKET AND v.TransDate BETWEEN P.BAS AND P.BIT
)
SELECT v.BELGE AS FIS_NO, v.TARIH AS BELGE_TARIHI, v.CARI AS VERGI_KODU,
       v.ORAN AS KDV_ORANI, v.MATRAH AS MATRAH, v.KDV AS KAYITLI_KDV,
       ROUND(v.MATRAH * v.ORAN / 100, 2) AS HESAPLANAN_KDV,
       ROUND(v.KDV - v.MATRAH * v.ORAN / 100, 2) AS FARK
FROM VERGI v
CROSS JOIN P
WHERE ABS(v.KDV - v.MATRAH * v.ORAN / 100) > P.TOLERANS
ORDER BY BELGE_TARIHI, FIS_NO;

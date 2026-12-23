-- Sona ermemiş üretim emirleri
WITH p AS (
    SELECT 'usmf' AS sirket, CAST(GETDATE() AS date) AS tarih
)
SELECT u.ProdId AS uretim_emri, u.ItemId AS stok_kodu, u.Name AS ad,
       CASE u.ProdStatus WHEN 0 THEN 'Oluşturuldu' WHEN 1 THEN 'Tahmin edildi' WHEN 2 THEN 'Planlandı'
            WHEN 3 THEN 'Serbest' WHEN 4 THEN 'Başladı' WHEN 5 THEN 'Bitti olarak bildirildi' END AS durum,
       u.QtySched AS planlanan, u.QtyStUp AS baslatilan, u.RemainInventPhysical AS kalan,
       u.DlvDate AS teslim_tarihi,
       CASE WHEN DATEDIFF(day, u.DlvDate, p.tarih) > 0 THEN DATEDIFF(day, u.DlvDate, p.tarih) ELSE 0 END AS geciken_gun
FROM p
JOIN ProdTable u ON u.DataAreaId = p.sirket
WHERE u.ProdStatus < 7
ORDER BY u.DlvDate, u.ProdId;

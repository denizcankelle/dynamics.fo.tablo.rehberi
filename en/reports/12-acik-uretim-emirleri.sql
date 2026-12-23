-- Production orders not yet ended
WITH p AS (
    SELECT 'usmf' AS company, CAST(GETDATE() AS date) AS as_of
)
SELECT u.ProdId AS production_order, u.ItemId AS item, u.Name AS name,
       CASE u.ProdStatus WHEN 0 THEN 'Created' WHEN 1 THEN 'Estimated' WHEN 2 THEN 'Scheduled'
            WHEN 3 THEN 'Released' WHEN 4 THEN 'Started' WHEN 5 THEN 'Reported as finished' END AS status,
       u.QtySched AS scheduled, u.QtyStUp AS started, u.RemainInventPhysical AS remaining,
       u.DlvDate AS delivery_date,
       CASE WHEN DATEDIFF(day, u.DlvDate, p.as_of) > 0 THEN DATEDIFF(day, u.DlvDate, p.as_of) ELSE 0 END AS days_late
FROM p
JOIN ProdTable u ON u.DataAreaId = p.company
WHERE u.ProdStatus < 7
ORDER BY u.DlvDate, u.ProdId;

-- Net book value of fixed assets on the selected date
-- Acquisitions are positive and depreciation is negative, so the total of the transactions is the net value.
WITH p AS (
    SELECT 'usmf' AS company, CAST(GETDATE() AS date) AS as_of
)
SELECT v.AssetGroup AS asset_group, v.AssetId AS asset, v.Name AS asset_name, h.BookId AS book, SUM(h.AmountMST) AS net_value
FROM p
JOIN AssetTrans h ON h.DataAreaId = p.company AND h.TransDate <= p.as_of
JOIN AssetTable v ON v.AssetId = h.AssetId AND v.DataAreaId = h.DataAreaId
GROUP BY v.AssetGroup, v.AssetId, v.Name, h.BookId
HAVING SUM(h.AmountMST) <> 0
ORDER BY asset_group, asset, book;

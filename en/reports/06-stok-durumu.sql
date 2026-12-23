-- On-hand stock by warehouse
-- Source: InventSum. Quantities are in the inventory unit. The value is the sum of financial and physical cost.
WITH p AS (
    SELECT 'usmf' AS company
)
SELECT s.ItemId AS item, i.NameAlias AS search_name, b.InventSiteId AS site, b.InventLocationId AS warehouse,
       SUM(s.PhysicalInvent) AS physical, SUM(s.ReservPhysical) AS reserved, SUM(s.AvailPhysical) AS available,
       SUM(s.Ordered) AS on_order, SUM(s.PostedValue + s.PhysicalValue) AS stock_value
FROM p
JOIN InventSum s ON s.DataAreaId = p.company
JOIN InventDim b ON b.InventDimId = s.InventDimId AND b.DataAreaId = s.DataAreaId
JOIN InventTable i ON i.ItemId = s.ItemId AND i.DataAreaId = s.DataAreaId
WHERE s.Closed = 0
GROUP BY s.ItemId, i.NameAlias, b.InventSiteId, b.InventLocationId
HAVING SUM(s.PhysicalInvent) <> 0 OR SUM(s.Ordered) <> 0
ORDER BY item, warehouse;

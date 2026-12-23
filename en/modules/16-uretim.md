# Production

[← Home](../README.md) · [Türkçe](../../moduller/16-uretim.md) · 48 tables

| Table | Description |
|---|---|
| [`ProdTable`](#prodtable) | Production orders |
| [`ProdBOM`](#prodbom) | Materials of a production order |
| [`ProdRoute`](#prodroute) | Operations of a production order |
| [`ProdRouteJob`](#prodroutejob) | Jobs of a production order |
| [`ProdJournalTable`](#prodjournaltable) | Production journal header |
| [`ProdJournalBOM`](#prodjournalbom) | Material consumption journal lines |
| [`ProdJournalRoute`](#prodjournalroute) | Route journal lines |
| [`ProdJournalProd`](#prodjournalprod) | Report as finished journal lines |
| [`ProdJournalName`](#prodjournalname) | Production journal names |
| [`ProdCalcTrans`](#prodcalctrans) | Estimated and realized cost of a production order |
| [`ProdRouteTrans`](#prodroutetrans) | Production route transactions |
| [`ProdIndirectTrans`](#prodindirecttrans) | Indirect cost transactions of production |
| [`ProdGroup`](#prodgroup) | Production groups |
| [`ProdPool`](#prodpool) | Production pools |
| [`ProdParameters`](#prodparameters) | Production control parameters |
| [`ProdTableJour`](#prodtablejour) | Status history of production orders |
| [`BOMTable`](#bomtable) | Bill of materials header |
| [`BOM`](#bom) | Bill of materials lines |
| [`BOMVersion`](#bomversion) | Bill of materials versions (link to the item) |
| [`BOMCalcTable`](#bomcalctable) | BOM cost calculation |
| [`BOMCalcTrans`](#bomcalctrans) | Lines of a BOM cost calculation |
| [`BOMCostGroup`](#bomcostgroup) | Cost groups |
| [`RouteTable`](#routetable) | Production routes |
| [`Route`](#route) | Operation sequence of a route |
| [`RouteVersion`](#routeversion) | Route versions |
| [`RouteOprTable`](#routeoprtable) | Operation definitions |
| [`RouteOpr`](#routeopr) | Time and resource settings of an operation |
| [`RouteGroup`](#routegroup) | Route groups |
| [`RouteCostCategory`](#routecostcategory) | Route cost categories |
| [`RouteCostCategoryPrice`](#routecostcategoryprice) | Cost category prices |
| [`WrkCtrTable`](#wrkctrtable) | Resources (machines, labor) |
| [`WrkCtrResourceGroup`](#wrkctrresourcegroup) | Resource groups |
| [`WrkCtrResourceGroupResource`](#wrkctrresourcegroupresource) | Resources in a resource group |
| [`WrkCtrCapRes`](#wrkctrcapres) | Capacity reservations |
| [`WrkCtrCapability`](#wrkctrcapability) | Resource capabilities |
| [`WorkCalendarTable`](#workcalendartable) | Working time calendars |
| [`WorkCalendarDate`](#workcalendardate) | Calendar days |
| [`WorkCalendarDateLine`](#workcalendardateline) | Working hours of a day |
| [`WorkTimeTable`](#worktimetable) | Working time templates |
| [`PmfFormulaCoBy`](#pmfformulacoby) | Co-products and by-products of a formula |
| [`PmfProdCoBy`](#pmfprodcoby) | Co-products and by-products of a batch order |
| [`KanbanRule`](#kanbanrule) | Kanban rules |
| [`Kanban`](#kanban) | Kanbans |
| [`KanbanJob`](#kanbanjob) | Kanban jobs |
| [`PlanActivity`](#planactivity) | Lean manufacturing plan activities |
| [`CostSheetTable`](#costsheettable) | Costing sheet |
| [`CostSheetNodeTable`](#costsheetnodetable) | Nodes of the costing sheet |
| [`CostingVersion`](#costingversion) | Costing versions |

## ProdTable

Production orders

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ActivityNumber` | nvarchar |  | Activity number |
| `BackorderStatus` | int |  | Backorder status |
| `BOMDate` | datetime |  | BOM date |
| `BOMId` | nvarchar |  | BOM ID |
| `CalcDate` | datetime |  | Calculation date |
| `CheckRoute` | int |  | Check route |
| `CollectRefLevel` | int |  | Collect reference level |
| `CollectRefProdId` | nvarchar |  | Collect reference production ID |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `Density` | numeric |  | Density |
| `Depth` | numeric |  | Depth |
| `DlvDate` | datetime |  | Delivery date |
| `DlvTime` | int |  | Delivery time |
| `FinishedDate` | datetime |  | To date |
| `GanttColorId` | int |  | Gantt color ID |
| `Height` | numeric |  | Height |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `InventRefId` | nvarchar |  | Inventory reference ID |
| `InventRefTransId` | nvarchar |  | Reference lot ID |
| `InventRefType` | int |  | Inventory reference type |
| `InventTransId` | nvarchar |  | Lot ID (link to inventory transactions) |
| `ItemId` | nvarchar |  | Item number |
| `LatestSchedDate` | datetime |  | Latest scheduled date |
| `LatestSchedDirection` | int |  | Latest scheduled direction |
| `LatestSchedTime` | int |  | Latest scheduled time |
| `Name` | nvarchar |  | Name |
| `PdsCWBatchEst` | numeric |  | Catch weight batch estimated |
| `PdsCWBatchSched` | numeric |  | Catch weight batch scheduled |
| `PdsCWBatchSize` | numeric |  | Catch weight batch size |
| `PdsCWBatchStup` | numeric |  | Catch weight batch started |
| `PdsCWRemainInventPhysical` | numeric |  | Catch weight remaining inventory physical |
| `PmfBulkOrd` | int |  | Bulk ord |
| `PmfCoByVarAllow` | int |  | Co by var allow |
| `PmfConsOrdId` | nvarchar |  | Cons ord ID |
| `PmfReworkBatch` | int |  | Rework batch |
| `PmfTotalCostAllocation` | int |  | Total cost allocation |
| `PmfYieldPct` | numeric |  | Yield percent |
| `ProdGroupId` | nvarchar |  | Production group ID |
| `ProdId` | nvarchar |  | Production ID |
| `ProdLocked` | int |  | Production locked |
| `ProdOrigId` | nvarchar |  | Production original ID |
| `ProdPoolId` | nvarchar |  | Production pool ID |
| `ProdPostingType` | int |  | Production posting type |
| `ProdPrio` | int |  | Production priority |
| `ProdStatus` | int |  | Production status (0 created, 1 estimated, 2 scheduled, 3 released, 4 started, 5 reported as finished, 7 ended) |
| `ProdType` | int |  | Production type |
| `ProfitSet` | int |  | Profit set |
| `ProjCategoryId` | nvarchar |  | Project category ID |
| `ProjCostAmount` | numeric |  | Project cost amount |
| `ProjCostPrice` | numeric |  | Project cost price |
| `ProjId` | nvarchar |  | Project ID |
| `ProjLinePropertyId` | nvarchar |  | Project line property ID |
| `ProjLinkedToOrder` | int |  | Project linked to order |
| `ProjPostingType` | int |  | Project posting type |
| `ProjSalesCurrencyId` | nvarchar |  | Project sales currency ID |
| `ProjSalesPrice` | numeric |  | Project sales price |
| `ProjSalesUnitId` | nvarchar |  | Project sales unit ID |
| `ProjTaxGroupId` | nvarchar |  | Project tax group ID |
| `ProjTaxItemGroupId` | nvarchar |  | Project tax item group ID |
| `ProjTransId` | nvarchar |  | Project transaction ID |
| `PropertyId` | nvarchar |  | Property ID |
| `QtyCalc` | numeric |  | Quantity calculation |
| `QtySched` | numeric |  | Quantity scheduled |
| `QtyStUp` | numeric |  | Started quantity |
| `RealDate` | datetime |  | Real date |
| `RefLookUp` | int |  | Reference look up |
| `ReleasedDate` | datetime |  | Released date |
| `RemainInventPhysical` | numeric |  | Physical remaining quantity (inventory unit) |
| `ReqPlanIdSched` | nvarchar |  | Requirement plan ID scheduled |
| `ReqPOId` | nvarchar |  | Requirement PO ID |
| `Reservation` | int |  | Reservation |
| `RouteId` | nvarchar |  | Route ID |
| `RouteJobs` | int |  | Route jobs |
| `SchedDate` | datetime |  | Scheduled date |
| `SchedEnd` | datetime |  | Scheduled end |
| `SchedFromTime` | int |  | Scheduled from time |
| `SchedStart` | datetime |  | Scheduled start |
| `SchedStatus` | int |  | Scheduled status |
| `SchedToTime` | int |  | Scheduled to time |
| `StUpDate` | datetime |  | Start date |
| `Width` | numeric |  | Width |
| `ProdWHSReleasePolicy` | int |  | Production WHS release policy |
| `SkipCreateBOMLines` | int |  | Skip create BOM lines |
| `SkipCreateRouteOperations` | int |  | Skip create route operations |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BOMId` | [`BOMTable`](#bomtable) | matches BOMId |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `ProjCategoryId` | [`ProjCategory`](18-proje.md#projcategory) | matches CategoryId |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | matches ProjId |
| `ProjLinePropertyId` | [`ProjLineProperty`](18-proje.md#projlineproperty) | matches LinePropertyId |
| `ProjTaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `ProjTaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |
| `RouteId` | [`RouteTable`](#routetable) | matches RouteId |

## ProdBOM

Materials of a production order

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ActivityNumber` | nvarchar |  | Activity number |
| `BackorderStatus` | int |  | Backorder status |
| `BOMConsump` | int |  | BOM consumption |
| `BOMId` | nvarchar |  | BOM ID |
| `BOMQty` | numeric |  | BOM quantity |
| `BOMQtySerie` | numeric |  | BOM quantity serie |
| `BOMRefRecId` | bigint |  | BOM record reference |
| `Calculation` | int |  | Calculation |
| `Constant` | numeric |  | Constant |
| `ConstantReleased` | int |  | Constant released |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `Density` | numeric |  | Density |
| `Depth` | numeric |  | Depth |
| `EndConsump` | int |  | End consumption |
| `EndSchedConsump` | int |  | End scheduled consumption |
| `Formula` | int |  | Formula |
| `Height` | numeric |  | Height |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `InventRefId` | nvarchar |  | Inventory reference ID |
| `InventRefTransId` | nvarchar |  | Reference lot ID |
| `InventRefType` | int |  | Inventory reference type |
| `InventTransId` | nvarchar |  | Lot ID (link to inventory transactions) |
| `ItemBomId` | nvarchar |  | Item BOM ID |
| `ItemId` | nvarchar |  | Item number |
| `ItemRouteId` | nvarchar |  | Item route ID |
| `LineNum` | numeric |  | Line number |
| `OprNum` | int |  | Operation number |
| `PDSBaseValue` | nvarchar |  | Base value |
| `PdsCWInventCalc` | numeric |  | Catch weight inventory calculation |
| `PdsCWInventStup` | numeric |  | Catch weight inventory started |
| `PdsCWQty` | numeric |  | Catch weight quantity |
| `PdsCWRemainFinancial` | numeric |  | Catch weight remaining financial |
| `PdsCWRemainPhysical` | numeric |  | Catch weight remaining physical |
| `PDSIngredientType` | int |  | Ingredient type |
| `PDSInheritCoProductBatchAttrib` | int |  | Inherit co product batch attribute |
| `PDSInheritCoProductShelfLife` | int |  | Inherit co product shelf life |
| `PDSInheritEndItemBatchAttrib` | int |  | Inherit end item batch attribute |
| `PDSInheritEndItemShelfLife` | int |  | Inherit end item shelf life |
| `PmfFormulaPct` | numeric |  | Formula percent |
| `PmfPctEnable` | int |  | Percent enable |
| `PmfQtyWithoutYield` | numeric |  | Quantity without yield |
| `PmfScalable` | int |  | Scalable |
| `Position` | nvarchar |  | Position |
| `ProdFlushingPrincip` | int |  | Production flushing princip |
| `ProdId` | nvarchar |  | Production ID |
| `ProdLineType` | int |  | Production line type |
| `ProjCategoryId` | nvarchar |  | Project category ID |
| `ProjCostAmount` | numeric |  | Project cost amount |
| `ProjCostPrice` | numeric |  | Project cost price |
| `ProjId` | nvarchar |  | Project ID |
| `ProjLinePropertyId` | nvarchar |  | Project line property ID |
| `ProjSalesCurrencyId` | nvarchar |  | Project sales currency ID |
| `ProjSalesPrice` | numeric |  | Project sales price |
| `ProjSetSubProdToConsumed` | int |  | Project set sub production to consumed |
| `ProjTaxGroupId` | nvarchar |  | Project tax group ID |
| `ProjTaxItemGroupId` | nvarchar |  | Project tax item group ID |
| `ProjTransDate` | datetime |  | Project transaction date |
| `ProjTransId` | nvarchar |  | Project transaction ID |
| `QtyBOMCalc` | numeric |  | Quantity BOM calculation |
| `QtyBOMStUp` | numeric |  | Quantity BOM up |
| `QtyInventCalc` | numeric |  | Quantity inventory calculation |
| `QtyInventStUp` | numeric |  | Quantity inventory up |
| `RawMaterialDate` | datetime |  | Raw material date |
| `RawMaterialTime` | int |  | Raw material time |
| `RemainBOMFinancial` | numeric |  | Remaining BOM financial |
| `RemainBOMPhysical` | numeric |  | Remaining BOM physical |
| `RemainInventPhysical` | numeric |  | Physical remaining quantity (inventory unit) |
| `ReqPlanIdSched` | nvarchar |  | Requirement plan ID scheduled |
| `ReqPOId` | nvarchar |  | Requirement PO ID |
| `Reservation` | int |  | Reservation |
| `RoundUp` | int |  | Round up |
| `RoundUpQty` | numeric |  | Round up quantity |
| `ScrapConst` | numeric |  | Scrap const |
| `ScrapVar` | numeric |  | Scrap var |
| `UnitId` | nvarchar |  | Unit ID |
| `VendId` | nvarchar |  | Vendor ID |
| `Width` | numeric |  | Width |
| `WrkCtrConsumption` | int |  | Resource consumption |
| `PDSBatchBalanced` | int |  | Batch balanced |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BOMId` | [`BOMTable`](#bomtable) | matches BOMId |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `ItemRouteId` | [`RouteTable`](#routetable) | matches RouteId |
| `ProdId` | [`ProdTable`](#prodtable) | matches ProdId |
| `ProjCategoryId` | [`ProjCategory`](18-proje.md#projcategory) | matches CategoryId |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | matches ProjId |
| `ProjLinePropertyId` | [`ProjLineProperty`](18-proje.md#projlineproperty) | matches LinePropertyId |
| `ProjTaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `ProjTaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |

## ProdRoute

Operations of a production order

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SetUpCategoryId` | nvarchar |  | Set up category ID |
| `AccError` | numeric |  | Acc error |
| `BackorderStatus` | int |  | Backorder status |
| `CalcProc` | numeric |  | Calculation process |
| `CalcQty` | numeric |  | Calculation quantity |
| `CalcSetUp` | numeric |  | Calculation set up |
| `ConstantReleased` | int |  | Constant released |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `ErrorPct` | numeric |  | Error percent |
| `ExecutedProcess` | numeric |  | Percentage of the process time completed |
| `ExecutedSetup` | numeric |  | Percentage of the setup time completed |
| `Formula` | int |  | Formula |
| `FormulaFactor1` | numeric |  | Formula factor 1 |
| `FromDate` | datetime |  | From date |
| `FromTime` | int |  | From time |
| `JobIdProcess` | nvarchar |  | Process job ID |
| `JobIdSetup` | nvarchar |  | Setup job ID |
| `JobPayType` | int |  | Job pay type |
| `Level` | int |  | Level |
| `LinkType` | int |  | Link type |
| `OprFinished` | int |  | Operation finished |
| `OprId` | nvarchar |  | Operation ID |
| `OprNum` | int |  | Operation number |
| `OprNumNext` | int |  | Operation number next |
| `OprPriority` | int |  | Operation priority |
| `OprStartedUp` | int |  | Operation started |
| `OverlapQty` | numeric |  | Overlap quantity |
| `PhantomBOMFactor` | numeric |  | Phantom BOM factor |
| `ProcessCategoryId` | nvarchar |  | Process category ID |
| `ProcessPerQty` | numeric |  | Process per quantity |
| `ProcessTime` | numeric |  | Process time |
| `ProdId` | nvarchar |  | Production ID |
| `PropertyId` | nvarchar |  | Property ID |
| `QtyCategoryId` | nvarchar |  | Quantity category ID |
| `QueueTimeAfter` | numeric |  | Queue time after |
| `QueueTimeBefore` | numeric |  | Queue time before |
| `RouteGroupId` | nvarchar |  | Route group ID |
| `RouteOprRefRecId` | bigint |  | Route operation it came from |
| `RouteType` | int |  | Route type |
| `SetupTime` | numeric |  | Setup time |
| `ToDate` | datetime |  | To date |
| `ToHours` | numeric |  | To hours |
| `ToTime` | int |  | To time |
| `TransferBatch` | numeric |  | Transfer batch |
| `TranspTime` | numeric |  | Transp time |
| `WrkCtrIdCost` | nvarchar |  | Resource ID cost |
| `SkipJobCreation` | int |  | Do not create jobs |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SetUpCategoryId` | [`RouteCostCategory`](#routecostcategory) | matches CostCategoryId |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `OprId` | [`RouteOprTable`](#routeoprtable) | matches OprId |
| `ProcessCategoryId` | [`RouteCostCategory`](#routecostcategory) | matches CostCategoryId |
| `ProdId` | [`ProdTable`](#prodtable) | matches ProdId |
| `WrkCtrIdCost` | [`WrkCtrTable`](#wrkctrtable) | matches WrkCtrId |

## ProdRouteJob

Jobs of a production order

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `CalcTimeHours`, `JobControl`, `Link`, `NumPrimary`, `NumSecondary`, `NumType`, `RealizedEndTime`, `RealizedStartTime`, `SchedCancelled`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ExecutedPct` | numeric |  | Executed percent |
| `FromDate` | datetime |  | From date |
| `FromTime` | int |  | From time |
| `JobFinished` | int |  | Job finished |
| `JobId` | nvarchar |  | Job ID |
| `JobPayType` | int |  | Job pay type |
| `JobStatus` | int |  | Work status |
| `JobType` | int |  | Job type |
| `LinkType` | int |  | Link type |
| `OprNum` | int |  | Operation number |
| `OprPriority` | int |  | Operation priority |
| `ProdId` | nvarchar |  | Production ID |
| `PropertyId` | nvarchar |  | Property ID |
| `RealizedEndDate` | datetime |  | Realized end date |
| `RealizedStartDate` | datetime |  | Realized start date |
| `SchedTimeHours` | numeric |  | Scheduled time hours |
| `ToDate` | datetime |  | To date |
| `ToTime` | int |  | To time |
| `WrkCtrId` | nvarchar |  | Resource ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ProdId` | [`ProdTable`](#prodtable) | matches ProdId |
| `WrkCtrId` | [`WrkCtrTable`](#wrkctrtable) | matches WrkCtrId |

## ProdJournalTable

Production journal header

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `AcceptError`, `DrawNegative`, `JournalNameIdPickList`, `JournalNameIdReportFinish`, `ReducePhysical`, `RefPurchId`, `WaitCreateLine`, `RFUserId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AutoReportFinished` | int |  | Auto report finished |
| `BlockUserGroupId` | nvarchar |  | Block user group ID |
| `BlockUserId` | nvarchar |  | Block user ID |
| `DeletePostedLines` | int |  | Delete posted lines |
| `Description` | nvarchar |  | Description |
| `DetailSummary` | int |  | Detail summary |
| `EndJob` | int |  | Is the job finished? |
| `InventControlProposal` | int |  | Inventory control proposal |
| `JournalId` | nvarchar |  | Journal ID |
| `JournalIdOriginal` | nvarchar |  | Journal ID original |
| `JournalNameId` | nvarchar |  | Journal name ID |
| `JournalType` | int |  | Journal type (0 material consumption, 1 route consumption, 2 report as finished) |
| `NumOfLines` | int |  | Number of lines |
| `OprNum` | int |  | Operation number |
| `PdsCWBatchErr` | numeric |  | Catch weight batch err |
| `PdsCWBatchGood` | numeric |  | Catch weight batch good |
| `Posted` | int |  | Posted |
| `PostedDateTime` | datetime |  | Posted date time |
| `PostedUserId` | nvarchar |  | Posted user ID |
| `ProdAutoPickList` | int |  | Production auto pick list |
| `ProdId` | nvarchar |  | Production ID |
| `qtyError` | numeric |  | Quantity error |
| `qtyGood` | numeric |  | Quantity good |
| `RouteAutoPickList` | int |  | Route auto pick list |
| `SessionId` | int |  | Session ID |
| `SessionLoginDateTime` | datetime |  | Session login date time |
| `SystemBlocked` | int |  | System blocked |
| `VoucherChange` | int |  | Voucher change |
| `VoucherDraw` | int |  | Voucher draw |
| `VoucherSeqRecId` | bigint |  | Voucher sequence record reference |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ProdId` | [`ProdTable`](#prodtable) | matches ProdId |

## ProdJournalBOM

Material consumption journal lines

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `BOMScrap`, `PdsCWInventConsump`, `PdsCWInventProposal`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ActivityNumber` | nvarchar |  | Activity number |
| `BOMConsump` | numeric |  | BOM consumption |
| `BOMProposal` | numeric |  | Proposed material quantity |
| `BOMUnitId` | nvarchar |  | BOM unit ID |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `EndConsump` | int |  | End consumption |
| `ErrorCause` | int |  | Error cause |
| `InventConsump` | numeric |  | Consumption (inventory unit) |
| `InventControlProposal` | int |  | Inventory control proposal |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `InventProposal` | numeric |  | Proposal (inventory unit) |
| `InventReturnFlag` | int |  | Inventory return flag |
| `InventTransChildRefId` | nvarchar |  | Inventory transaction child reference ID |
| `InventTransChildType` | int |  | Inventory transaction child type |
| `InventTransId` | nvarchar |  | Lot ID (link to inventory transactions) |
| `ItemId` | nvarchar |  | Item number |
| `JournalId` | nvarchar |  | Journal ID |
| `LineNum` | numeric |  | Line number |
| `OprNum` | int |  | Operation number |
| `Position` | nvarchar |  | Position |
| `ProdId` | nvarchar |  | Production ID |
| `ProjCategoryId` | nvarchar |  | Project category ID |
| `ProjCostAmount` | numeric |  | Project cost amount |
| `ProjCostPrice` | numeric |  | Project cost price |
| `ProjId` | nvarchar |  | Project ID |
| `ProjLinePropertyId` | nvarchar |  | Project line property ID |
| `ProjSalesCurrencyId` | nvarchar |  | Project sales currency ID |
| `ProjSalesPrice` | numeric |  | Project sales price |
| `ProjTaxGroupId` | nvarchar |  | Project tax group ID |
| `ProjTaxItemGroupId` | nvarchar |  | Project tax item group ID |
| `ProjTransId` | nvarchar |  | Project transaction ID |
| `TransDate` | datetime |  | Transaction date |
| `Voucher` | nvarchar |  | Voucher number |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `ProdId` | [`ProdTable`](#prodtable) | matches ProdId |
| `ProjCategoryId` | [`ProjCategory`](18-proje.md#projcategory) | matches CategoryId |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | matches ProjId |
| `ProjLinePropertyId` | [`ProjLineProperty`](18-proje.md#projlineproperty) | matches LinePropertyId |
| `ProjTaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `ProjTaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |

## ProdJournalRoute

Route journal lines

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `CategoryHoursId`, `CategoryQtyId`, `ProdInventDimId`, `ProdReportFinished`, `ProdReportFinishedJournalId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Cancelled` | int |  | Cancelled |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `ErrorCause` | int |  | Error cause |
| `ExecutedPct` | numeric |  | Executed percent |
| `FromTime` | int |  | From time |
| `HourPrice` | numeric |  | Hour price |
| `Hours` | numeric |  | Hours |
| `JobFinished` | int |  | Job finished |
| `JobId` | nvarchar |  | Job ID |
| `JobType` | int |  | Job type |
| `JournalId` | nvarchar |  | Journal ID |
| `LineNum` | numeric |  | Line number |
| `OprFinished` | int |  | Operation finished |
| `OprId` | nvarchar |  | Operation ID |
| `OprNum` | int |  | Operation number |
| `OprPriority` | int |  | Operation priority |
| `PdsCWQtyError` | numeric |  | Catch weight quantity error |
| `PdsCWQtyGood` | numeric |  | Catch weight quantity good |
| `ProdId` | nvarchar |  | Production ID |
| `ProdPickList` | int |  | Production pick list |
| `ProdPickListJournalId` | nvarchar |  | Production pick list journal ID |
| `QtyError` | numeric |  | Quantity error |
| `QtyGood` | numeric |  | Quantity good |
| `QtyPrice` | numeric |  | Quantity price |
| `ToTime` | int |  | To time |
| `TransDate` | datetime |  | Transaction date |
| `Voucher` | nvarchar |  | Voucher number |
| `Worker` | bigint |  | Worker |
| `WrkCtrId` | nvarchar |  | Resource ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `OprId` | [`RouteOprTable`](#routeoprtable) | matches OprId |
| `ProdId` | [`ProdTable`](#prodtable) | matches ProdId |
| `WrkCtrId` | [`WrkCtrTable`](#wrkctrtable) | matches WrkCtrId |

## ProdJournalProd

Report as finished journal lines

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `PmfAcceptError`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ErrorCause` | int |  | Error cause |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `InventReturnFlag` | int |  | Inventory return flag |
| `InventTransChildRefId` | nvarchar |  | Inventory transaction child reference ID |
| `InventTransChildType` | int |  | Inventory transaction child type |
| `InventTransId` | nvarchar |  | Lot ID (link to inventory transactions) |
| `ItemId` | nvarchar |  | Item number |
| `JournalId` | nvarchar |  | Journal ID |
| `LineNum` | numeric |  | Line number |
| `PDSBaseValue` | nvarchar |  | Base value |
| `PdsCWBatchErr` | numeric |  | Catch weight batch err |
| `PdsCWBatchGood` | numeric |  | Catch weight batch good |
| `PmfProductType` | int |  | Product type |
| `ProdFinished` | int |  | Is production finished? |
| `ProdId` | nvarchar |  | Production ID |
| `ProdPickList` | int |  | Production pick list |
| `ProdPickListJournalId` | nvarchar |  | Production pick list journal ID |
| `QtyError` | numeric |  | Quantity error |
| `QtyGood` | numeric |  | Quantity good |
| `TransDate` | datetime |  | Transaction date |
| `Voucher` | nvarchar |  | Voucher number |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `ProdId` | [`ProdTable`](#prodtable) | matches ProdId |

## ProdJournalName

Production journal names

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BlockUserGroupId` | nvarchar |  | Block user group ID |
| `DeletePostedLines` | int |  | Delete posted lines |
| `Description` | nvarchar |  | Description |
| `DetailSummary` | int |  | Detail summary |
| `JournalNameId` | nvarchar |  | Journal name ID |
| `JournalType` | int |  | Journal type |
| `VoucherChange` | int |  | Voucher change |
| `VoucherDraw` | int |  | Voucher draw |
| `VoucherSeqRecId` | bigint |  | Voucher sequence record reference |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## ProdCalcTrans

Estimated and realized cost of a production order

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `DerivedReference`, `DerivedRefNum`, `IdRefRecId`, `IdRefTableId`, `PmfCostAllocation`, `PmfCostAllocationPct`, `PmfOverheadAmt`, `PmfOverheadPct`, `Production`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BOM` | int |  | BOM |
| `CalcGroupId` | nvarchar |  | Calculation group ID |
| `CalcType` | int |  | Calculation type |
| `CollectRefLevel` | int |  | Collect reference level |
| `CollectRefProdId` | nvarchar |  | Collect reference production ID |
| `ConsumpConstant` | numeric |  | Constant consumption |
| `ConsumpType` | int |  | Consumption type |
| `ConsumpVariable` | numeric |  | Variable consumption |
| `CostAmount` | numeric |  | Cost amount |
| `CostGroupId` | nvarchar |  | Cost group ID |
| `CostMarkup` | numeric |  | Cost markup |
| `CostPriceModelUsed` | int |  | Cost price model used |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `InventDimStr` | nvarchar |  | Inventory dim str |
| `LineNum` | numeric |  | Line number |
| `OprId` | nvarchar |  | Operation ID |
| `OprNum` | int |  | Operation number |
| `PriceDiscQty` | numeric |  | Price discount quantity |
| `Qty` | numeric |  | Quantity |
| `RealConsump` | numeric |  | Realized consumption |
| `RealCostAdjustment` | numeric |  | Realized cost adjustment |
| `RealCostAmount` | numeric |  | Realized cost amount |
| `RealQty` | numeric |  | Realized quantity |
| `Resource` | nvarchar |  | Resource |
| `SalesAmount` | numeric |  | Sales amount |
| `SalesMarkup` | numeric |  | Sales markup |
| `SalesPriceModelUsed` | int |  | Sales price model used |
| `TransDate` | datetime |  | Transaction date |
| `TransRefId` | nvarchar |  | Transaction reference ID |
| `TransRefType` | int |  | Transaction reference type |
| `UnitId` | nvarchar |  | Unit ID |
| `VendId` | nvarchar |  | Vendor ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CollectRefProdId` | [`ProdTable`](#prodtable) | matches ProdId |
| `CostGroupId` | [`BOMCostGroup`](#bomcostgroup) | matches CostGroupId |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `OprId` | [`RouteOprTable`](#routeoprtable) | matches OprId |

## ProdRouteTrans

Production route transactions

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `DateWIP`, `PostingCalcIssue`, `PostingCalcIssueOffset`, `PostingWIPIssue`, `PostingWIPValuation`, `ServiceInventDimId`, `ServiceItemId`, `VoucherWIP`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ActivityNumber` | nvarchar |  | Activity number |
| `Amount` | numeric |  | Amount |
| `Calculated` | int |  | Calculated |
| `Cancelled` | int |  | Cancelled |
| `CategoryId` | nvarchar |  | Category ID |
| `DateCalc` | datetime |  | Date calculation |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `ErrorCause` | int |  | Error cause |
| `ExecutedPct` | numeric |  | Executed percent |
| `FromTime` | int |  | From time |
| `HourPrice` | numeric |  | Hour price |
| `Hours` | numeric |  | Hours |
| `IssueLedgerDimension` | bigint |  | Issue account |
| `IssueOffsetLedgerDimension` | bigint |  | Issue offset account |
| `JobFinished` | int |  | Job finished |
| `JobId` | nvarchar |  | Job ID |
| `JobType` | int |  | Job type |
| `OprFinished` | int |  | Operation finished |
| `OprId` | nvarchar |  | Operation ID |
| `OprNum` | int |  | Operation number |
| `OprPriority` | int |  | Operation priority |
| `PdsCWQtyError` | numeric |  | Catch weight quantity error |
| `PdsCWQtyGood` | numeric |  | Catch weight quantity good |
| `PeriodDate` | datetime |  | Period date |
| `ProdUnitId` | nvarchar |  | Production unit ID |
| `ProjId` | nvarchar |  | Project ID |
| `ProjLinePropertyId` | nvarchar |  | Project line property ID |
| `ProjSalesCurrencyId` | nvarchar |  | Project sales currency ID |
| `ProjSalesPrice` | numeric |  | Project sales price |
| `ProjTaxGroupId` | nvarchar |  | Project tax group ID |
| `ProjTaxItemGroupId` | nvarchar |  | Project tax item group ID |
| `ProjTransDate` | datetime |  | Project transaction date |
| `ProjTransId` | nvarchar |  | Project transaction ID |
| `QtyError` | numeric |  | Quantity error |
| `QtyGood` | numeric |  | Quantity good |
| `QtyPrice` | numeric |  | Quantity price |
| `ResourceGroup` | bigint |  | Resource group |
| `ToTime` | int |  | To time |
| `TransRefId` | nvarchar |  | Transaction reference ID |
| `TransRefType` | int |  | Transaction reference type |
| `TransType` | int |  | Transaction type |
| `Txt` | nvarchar |  | Description text |
| `VoucherCalc` | nvarchar |  | Voucher calculation |
| `WIPIssueLedgerDimension` | bigint |  | WIP issue account |
| `WIPValuationLedgerDimension` | bigint |  | WIP valuation account |
| `Worker` | bigint |  | Worker |
| `WrkCtrId` | nvarchar |  | Resource ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `OprId` | [`RouteOprTable`](#routeoprtable) | matches OprId |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | matches ProjId |
| `ProjLinePropertyId` | [`ProjLineProperty`](18-proje.md#projlineproperty) | matches LinePropertyId |
| `ProjTaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `ProjTaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |
| `WrkCtrId` | [`WrkCtrTable`](#wrkctrtable) | matches WrkCtrId |

## ProdIndirectTrans

Indirect cost transactions of production

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `Basis`, `DateEstimation`, `PostingEstimatedIndirectAbsorption`, `PostingEstimatedIndirectAbsorptionOffset`, `PostingIndirectAbsorption`, `PostingIndirectAbsorptionOffset`, `RateSubtype`, `SurchargeSubtype`, `UnitBasedSubtype`, `VoucherEstimation`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Amount` | numeric |  | Amount |
| `Calculated` | int |  | Calculated |
| `Canceled` | int |  | Canceled |
| `Code` | nvarchar |  | Code |
| `CostGroupId` | nvarchar |  | Cost group ID |
| `DateCalc` | datetime |  | Date calculation |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `EstimatedIndirectAbsorpLedgerDimension` | bigint |  | Estimated indirect absorp account |
| `EstimIndirectAbsorpOffsetLedgerDimension` | bigint |  | Estim indirect absorp offset account |
| `IndirectAbsorptionLedgerDimension` | bigint |  | Indirect absorption account |
| `IndirectAbsorptionOffsetLedgerDimension` | bigint |  | Indirect absorption offset account |
| `openProdOrder` | int |  | Open production order |
| `Posted` | int |  | Posted |
| `TransRefId` | nvarchar |  | Transaction reference ID |
| `TransRefType` | int |  | Transaction reference type |
| `Type` | int |  | Type |
| `VoucherCalc` | nvarchar |  | Voucher calculation |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CostGroupId` | [`BOMCostGroup`](#bomcostgroup) | matches CostGroupId |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |

## ProdGroup

Production groups

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `LeanWIPServiceClearingLedgerDimension`, `LeanWIPServiceReceiptLedgerDimension`, `PicklistLedgerDimension`, `PickListOffsetLedgerDimension`, `ReceiptLedgerDimension`, `ReceiptOffsetLedgerDimension`, `ReportLedgerDimension`, `ReportOffsetLedgerDimension`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `EstimIndirectAbsorpOffsetLedgerDimension` | bigint |  | Estim indirect absorp offset account |
| `IndirectAbsorptionOffsetLedgerDimension` | bigint |  | Indirect absorption offset account |
| `IssueLedgerDimension` | bigint |  | Issue account |
| `IssueOffsetLedgerDimension` | bigint |  | Issue offset account |
| `Name` | nvarchar |  | Name |
| `ProdGroupId` | nvarchar |  | Production group ID |
| `ResourceIssueLedgerDimension` | bigint |  | Resource issue account |
| `ResourceIssueOffsetLedgerDimension` | bigint |  | Resource issue offset account |
| `WIPIssueLedgerDimension` | bigint |  | WIP issue account |
| `WIPValuationLedgerDimension` | bigint |  | WIP valuation account |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## ProdPool

Production pools

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | nvarchar |  | Name |
| `ProdPoolId` | nvarchar |  | Production pool ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## ProdParameters

Production control parameters

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `BOMJournalDrawNegative`, `BOMJournalReducePhysical`, `InventCostProdRecalcMultiBundleSize`, `ItemReservation`, `JournalAcceptError`, `LeanCostEnableFullBatchParallelization`, `LeanCostingTimeBucketPeriod`, `LeanCostingTimeBucketPeriodUnit`, `LeanCostSplitLedgerVoucherTransactions`, `PmfAlertNonStdVersionUsage`, `PmfBurdenCostCategory`, `ProdAutoPurchCollectPerBuyer`, `ProdAutoPurchCollectPerPurchAgreement`, `ProdAutoPurchCollectPerVendor`, `ProdAutoPurchSearchPurchAgreement`, `ProdParamInventDimLookup`, `ProductionFlowDefaultQuantityUnit`, `ProductionFlowDefaultTimeUnit`, `ProductionInstructionDocumentType`, `SkipUpdateOfProdCalcTransWhenPosting`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AutoReportFinished` | int |  | Auto report finished |
| `InventControlProposal` | int |  | Inventory control proposal |
| `Key` | int |  | Key |
| `ProdAutoPickList` | int |  | Production auto pick list |
| `ProdPostingType` | int |  | Production posting type |
| `ProdWHSReleasePolicy` | int |  | Production WHS release policy |
| `ProfitSet` | int |  | Profit set |
| `RouteAutoPickList` | int |  | Route auto pick list |
| `MachineNotRespondingThresholdMins` | int |  | Machine not responding threshold in minutes |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## ProdTableJour

Status history of production orders

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `Adjustment`, `AmountFinancial`, `AmountPhysical`, `ScrapVoucher`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Canceled` | int |  | Canceled |
| `InventTransId` | nvarchar |  | Lot ID (link to inventory transactions) |
| `ItemId` | nvarchar |  | Item number |
| `JournalType` | int |  | Journal type |
| `openProdOrder` | int |  | Open production order |
| `PdsCWBatchErr` | numeric |  | Catch weight batch err |
| `PdsCWBatchGood` | numeric |  | Catch weight batch good |
| `ProdId` | nvarchar |  | Production ID |
| `QtyError` | numeric |  | Quantity error |
| `QtyGood` | numeric |  | Quantity good |
| `TransDate` | datetime |  | Transaction date |
| `Voucher` | nvarchar |  | Voucher number |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `ProdId` | [`ProdTable`](#prodtable) | matches ProdId |

## BOMTable

Bill of materials header

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Approved` | int |  | Approved |
| `Approver` | bigint |  | Approver |
| `BOMId` | nvarchar |  | BOM ID |
| `CheckBOM` | int |  | Check BOM |
| `ItemGroupId` | nvarchar |  | Item group ID |
| `Name` | nvarchar |  | Name |
| `PmfBOMFormula` | int |  | BOM formula |
| `SiteId` | nvarchar |  | Site ID |
| `EngChgEngineeringBomReference` | nvarchar |  | Eng chg engineering bom reference |
| `EngChgProductItemRecId` | bigint |  | Eng chg product item record reference |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemGroupId` | [`InventItemGroup`](13-urun.md#inventitemgroup) | matches ItemGroupId |
| `SiteId` | [`InventSite`](14-stok.md#inventsite) | matches SiteId |

## BOM

Bill of materials lines

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BOMConsump` | int |  | BOM consumption |
| `BOMId` | nvarchar |  | BOM ID |
| `BOMQty` | numeric |  | BOM quantity |
| `BOMQtySerie` | numeric |  | BOM quantity serie |
| `BOMType` | int |  | BOM type |
| `Calculation` | int |  | Calculation |
| `ConfigGroupId` | nvarchar |  | Config group ID |
| `Constant` | numeric |  | Constant |
| `Density` | numeric |  | Density |
| `Depth` | numeric |  | Depth |
| `EndSchedConsump` | int |  | End scheduled consumption |
| `Formula` | int |  | Formula |
| `FromDate` | datetime |  | From date |
| `Height` | numeric |  | Height |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `ItemBOMId` | nvarchar |  | Item BOM ID |
| `ItemId` | nvarchar |  | Item number |
| `ItemRouteId` | nvarchar |  | Item route ID |
| `LineNum` | numeric |  | Line number |
| `OprNum` | int |  | Operation number |
| `PDSBaseValue` | nvarchar |  | Base value |
| `PdsCWQty` | numeric |  | Catch weight quantity |
| `PDSIngredientType` | int |  | Ingredient type |
| `PDSInheritCoProductBatchAttrib` | int |  | Inherit co product batch attribute |
| `PDSInheritCoProductShelfLife` | int |  | Inherit co product shelf life |
| `PDSInheritEndItemBatchAttrib` | int |  | Inherit end item batch attribute |
| `PDSInheritEndItemShelfLife` | int |  | Inherit end item shelf life |
| `PmfFormulaPct` | numeric |  | Formula percent |
| `PmfPctEnable` | int |  | Percent enable |
| `PmfPlanGroupId` | nvarchar |  | Plan group ID |
| `PmfPlanGroupPriority` | int |  | Plan group priority |
| `PmfScalable` | int |  | Scalable |
| `Position` | nvarchar |  | Position |
| `ProdFlushingPrincip` | int |  | Production flushing princip |
| `ProjSetSubProdToConsumed` | int |  | Project set sub production to consumed |
| `RoundUp` | int |  | Round up |
| `RoundUpQty` | numeric |  | Round up quantity |
| `ScrapConst` | numeric |  | Scrap const |
| `ScrapVar` | numeric |  | Scrap var |
| `ToDate` | datetime |  | To date |
| `UnitId` | nvarchar |  | Unit ID |
| `VendId` | nvarchar |  | Vendor ID |
| `Width` | numeric |  | Width |
| `WrkCtrConsumption` | int |  | Resource consumption |
| `LineCreationSequenceNumber` | int |  | Line creation sequence number |
| `EngChgEngineeringBOMRecId` | bigint |  | Eng chg engineering BOM record reference |
| `EngChgEngineeringBomReference` | nvarchar |  | Eng chg engineering bom reference |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BOMId` | [`BOMTable`](#bomtable) | matches BOMId |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemBOMId` | [`BOMTable`](#bomtable) | matches BOMId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `ItemRouteId` | [`RouteTable`](#routetable) | matches RouteId |

## BOMVersion

Bill of materials versions (link to the item)

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `PdsCWFromQty`, `PdsCWSize`, `PmfBatchSize`, `PmfBulkParent`, `PmfFormulaChangeDate`, `PmfFormulaMultiple`, `PmfFormulaVersionCalculation`, `PmfTypeId`, `EngChgEngineeringBomVersionRecId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Active` | int |  | Active |
| `Approved` | int |  | Approved |
| `Approver` | bigint |  | Approver |
| `BOMId` | nvarchar |  | BOM ID |
| `Construction` | int |  | Construction |
| `FromDate` | datetime |  | From date |
| `FromQty` | numeric |  | From quantity |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `ItemId` | nvarchar |  | Item number |
| `Name` | nvarchar |  | Name |
| `PmfCoByVarAllow` | int |  | Co by var allow |
| `PmfTotalCostAllocation` | int |  | Total cost allocation |
| `PmfYieldPct` | numeric |  | Yield percent |
| `ToDate` | datetime |  | To date |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BOMId` | [`BOMTable`](#bomtable) | matches BOMId |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |

## BOMCalcTable

BOM cost calculation

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `BOMCalcType`, `LeanProductionFlowReference`, `PmfBomVersion`, `PmfParentCalcId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PriceCalcId` | nvarchar |  | Price calculation ID |
| `BOMId` | nvarchar |  | BOM ID |
| `CostCalculationMethod` | int |  | Cost calculation method |
| `CostMarkup` | numeric |  | Cost markup |
| `CostPrice` | numeric |  | Cost price |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `ItemId` | nvarchar |  | Item number |
| `NetWeight` | numeric |  | Net weight |
| `ProfitSet` | int |  | Profit set |
| `Qty` | numeric |  | Quantity |
| `RouteId` | nvarchar |  | Route ID |
| `SalesMarkup` | numeric |  | Sales markup |
| `SalesPrice` | numeric |  | Sales price |
| `TransDate` | datetime |  | Transaction date |
| `UnitId` | nvarchar |  | Unit ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BOMId` | [`BOMTable`](#bomtable) | matches BOMId |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `RouteId` | [`RouteTable`](#routetable) | matches RouteId |

## BOMCalcTrans

Lines of a BOM cost calculation

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ConsistOfPrice`, `ConsumptionConstant`, `ConsumptionInvent`, `ConsumptionVariable`, `CostMarkupQty`, `CostPriceFallBackVersion`, `CostPriceQty`, `CostPriceUnit`, `Infolog`, `NetWeightQty`, `NumOfSeries`, `ParentBOMCalcTrans`, `RouteLevel`, `SalesMarkupQty`, `SalesPriceFallBackVersion`, `SalesPriceQty`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BOM` | int |  | BOM |
| `CalcGroupId` | nvarchar |  | Calculation group ID |
| `CalcType` | int |  | Calculation type |
| `ConsumpType` | int |  | Consumption type |
| `CostGroupId` | nvarchar |  | Cost group ID |
| `CostMarkup` | numeric |  | Cost markup |
| `CostPrice` | numeric |  | Cost price |
| `CostPriceModelUsed` | int |  | Cost price model used |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `InventDimStr` | nvarchar |  | Inventory dim str |
| `Level` | int |  | Level |
| `LineNum` | numeric |  | Line number |
| `OprId` | nvarchar |  | Operation ID |
| `OprNum` | int |  | Operation number |
| `OprNumNext` | int |  | Operation number next |
| `OprPriority` | int |  | Operation priority |
| `PriceCalcId` | nvarchar |  | Price calculation ID |
| `PriceDiscQty` | numeric |  | Price discount quantity |
| `Qty` | numeric |  | Quantity |
| `Resource` | nvarchar |  | Resource |
| `SalesMarkup` | numeric |  | Sales markup |
| `SalesPrice` | numeric |  | Sales price |
| `SalesPriceModelUsed` | int |  | Sales price model used |
| `SalesPriceUnit` | numeric |  | Sales price unit |
| `TransDate` | datetime |  | Transaction date |
| `UnitId` | nvarchar |  | Unit ID |
| `VendId` | nvarchar |  | Vendor ID |
| `CostCalculationMethod` | int |  | Cost calculation method |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CostGroupId` | [`BOMCostGroup`](#bomcostgroup) | matches CostGroupId |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `OprId` | [`RouteOprTable`](#routeoprtable) | matches OprId |

## BOMCostGroup

Cost groups

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `CostGroupBehavior`, `CostGroupType`, `TypeDefault`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CostGroupId` | nvarchar |  | Cost group ID |
| `Name` | nvarchar |  | Name |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## RouteTable

Production routes

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Approved` | int |  | Approved |
| `Approver` | bigint |  | Approver |
| `CheckRoute` | int |  | Check route |
| `ItemGroupId` | nvarchar |  | Item group ID |
| `Name` | nvarchar |  | Name |
| `RouteId` | nvarchar |  | Route ID |
| `EngChgProductItemRecId` | bigint |  | Eng chg product item record reference |
| `EngChgEngineeringReferenceId` | nvarchar |  | Eng chg engineering reference ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemGroupId` | [`InventItemGroup`](13-urun.md#inventitemgroup) | matches ItemGroupId |

## Route

Operation sequence of a route

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `EngChgEngineeringRouteRecId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccError` | numeric |  | Acc error |
| `ErrorPct` | numeric |  | Error percent |
| `JobPayType` | int |  | Job pay type |
| `Level` | int |  | Level |
| `LinkType` | int |  | Link type |
| `OprId` | nvarchar |  | Operation ID |
| `OprNum` | int |  | Operation number |
| `OprNumNext` | int |  | Operation number next |
| `OprPriority` | int |  | Operation priority |
| `RouteId` | nvarchar |  | Route ID |
| `EngChgEngineeringReferenceId` | nvarchar |  | Eng chg engineering reference ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `OprId` | [`RouteOprTable`](#routeoprtable) | matches OprId |
| `RouteId` | [`RouteTable`](#routetable) | matches RouteId |

## RouteVersion

Route versions

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `EngChgEngineeringRouteVersionRecId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Active` | int |  | Active |
| `Approved` | int |  | Approved |
| `Approver` | bigint |  | Approver |
| `Construction` | int |  | Construction |
| `FromDate` | datetime |  | From date |
| `FromQty` | numeric |  | From quantity |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `ItemId` | nvarchar |  | Item number |
| `Name` | nvarchar |  | Name |
| `RouteId` | nvarchar |  | Route ID |
| `ToDate` | datetime |  | To date |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `RouteId` | [`RouteTable`](#routetable) | matches RouteId |

## RouteOprTable

Operation definitions

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | nvarchar |  | Name |
| `OprId` | nvarchar |  | Operation ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## RouteOpr

Time and resource settings of an operation

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SetUpCategoryId` | nvarchar |  | Set up category ID |
| `ConfigId` | nvarchar |  | Config ID |
| `Formula` | int |  | Formula |
| `FormulaFactor1` | numeric |  | Formula factor 1 |
| `ItemCode` | int |  | Item code |
| `ItemRelation` | nvarchar |  | Item relation |
| `OprId` | nvarchar |  | Operation ID |
| `ProcessCategoryId` | nvarchar |  | Process category ID |
| `ProcessPerQty` | numeric |  | Process per quantity |
| `ProcessTime` | numeric |  | Process time |
| `PropertyId` | nvarchar |  | Property ID |
| `QtyCategoryId` | nvarchar |  | Quantity category ID |
| `QueueTimeAfter` | numeric |  | Queue time after |
| `QueueTimeBefore` | numeric |  | Queue time before |
| `RouteCode` | int |  | Route code |
| `RouteGroupId` | nvarchar |  | Route group ID |
| `RouteRelation` | nvarchar |  | Route relation |
| `RouteType` | int |  | Route type |
| `SetupTime` | numeric |  | Setup time |
| `SiteId` | nvarchar |  | Site ID |
| `ToHours` | numeric |  | To hours |
| `TransferBatch` | numeric |  | Transfer batch |
| `TranspTime` | numeric |  | Transp time |
| `WrkCtrIdCost` | nvarchar |  | Resource ID cost |
| `EngChgEngineeringReferenceId` | nvarchar |  | Eng chg engineering reference ID |
| `EngChgEngineeringRouteOprRecId` | bigint |  | Operation in the engineering route |
| `DelayNotificationThresholdPercent` | numeric |  | Delay notification threshold in percent |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SetUpCategoryId` | [`RouteCostCategory`](#routecostcategory) | matches CostCategoryId |
| `OprId` | [`RouteOprTable`](#routeoprtable) | matches OprId |
| `ProcessCategoryId` | [`RouteCostCategory`](#routecostcategory) | matches CostCategoryId |
| `SiteId` | [`InventSite`](14-stok.md#inventsite) | matches SiteId |
| `WrkCtrIdCost` | [`WrkCtrTable`](#wrkctrtable) | matches WrkCtrId |

## RouteGroup

Route groups

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `AutoProcessTime`, `AutoQty`, `AutoSetUpTime`, `ReportFinishOpr`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CalcProc` | int |  | Calculation process |
| `CalcQty` | int |  | Calculation quantity |
| `CalcSetUp` | int |  | Calculation set up |
| `Name` | nvarchar |  | Name |
| `RouteGroupId` | nvarchar |  | Route group ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## RouteCostCategory

Route cost categories

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CostCategoryId` | nvarchar |  | Cost category ID |
| `CostGroupId` | nvarchar |  | Cost group ID |
| `CostPrice` | numeric |  | Cost price |
| `ResourceIssueLedgerDimension` | bigint |  | Resource issue account |
| `ResourceIssueOffsetLedgerDimension` | bigint |  | Resource issue offset account |
| `WIPIssueLedgerDimension` | bigint |  | WIP issue account |
| `WIPValuationLedgerDimension` | bigint |  | WIP valuation account |
| `Worker` | bigint |  | Worker |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CostGroupId` | [`BOMCostGroup`](#bomcostgroup) | matches CostGroupId |

## RouteCostCategoryPrice

Cost category prices

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `CostingVersionStatus`, `LineId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CostCategoryId` | nvarchar |  | Cost category ID |
| `FromDate` | datetime |  | From date |
| `InventSiteId` | nvarchar |  | Site ID |
| `Price` | numeric |  | Price |
| `VersionId` | nvarchar |  | Version ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CostCategoryId` | [`RouteCostCategory`](#routecostcategory) | matches CostCategoryId |
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | matches SiteId |

## WrkCtrTable

Resources (machines, labor)

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SetUpCategoryId` | nvarchar |  | Set up category ID |
| `BottleneckResource` | int |  | Is it a bottleneck resource? |
| `Capacity` | numeric |  | Capacity |
| `CapacityBatch` | numeric |  | Batch capacity |
| `CapLimited` | int |  | Finite capacity |
| `CapUnit` | int |  | Capacity unit |
| `Created` | datetime |  | Created |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `EffectivityPct` | numeric |  | Yield percent |
| `ErrorPct` | numeric |  | Error percent |
| `Exclusive` | int |  | Takes one job at a time? |
| `IsIndividualResource` | int |  | Is it an individual resource? |
| `Name` | nvarchar |  | Name |
| `OperationSchedPct` | numeric |  | Operation scheduling percentage |
| `PMFSequenceGroupId` | nvarchar |  | Sequence group |
| `ProcessCategoryId` | nvarchar |  | Process category ID |
| `ProcessPerQty` | numeric |  | Process per quantity |
| `ProcessTime` | numeric |  | Process time |
| `PropertyLimited` | int |  | Finite property |
| `QtyCategoryId` | nvarchar |  | Quantity category ID |
| `QueueTimeAfter` | numeric |  | Queue time after |
| `QueueTimeBefore` | numeric |  | Queue time before |
| `ResourceIssueLedgerDimension` | bigint |  | Resource issue account |
| `ResourceIssueOffsetLedgerDimension` | bigint |  | Resource issue offset account |
| `RouteGroupId` | nvarchar |  | Route group ID |
| `SetupTime` | numeric |  | Setup time |
| `ToHours` | numeric |  | To hours |
| `TransferBatch` | numeric |  | Transfer batch |
| `TranspTime` | numeric |  | Transp time |
| `VendId` | nvarchar |  | Vendor ID |
| `WIPIssueLedgerDimension` | bigint |  | WIP issue account |
| `WIPValuationLedgerDimension` | bigint |  | WIP valuation account |
| `Worker` | bigint |  | Worker |
| `WrkCtrId` | nvarchar |  | Resource ID |
| `WrkCtrType` | int |  | Resource type (machine, person, tool) |
| `MachineNotRespondingThresholdMins` | int |  | Machine not responding threshold in minutes |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SetUpCategoryId` | [`RouteCostCategory`](#routecostcategory) | matches CostCategoryId |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `ProcessCategoryId` | [`RouteCostCategory`](#routecostcategory) | matches CostCategoryId |

## WrkCtrResourceGroup

Resource groups

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `IsWorkCell`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `InputInventLocationId` | nvarchar |  | Input warehouse ID |
| `InputWMSLocationId` | nvarchar |  | Input WMS location ID |
| `OutputInventLocationId` | nvarchar |  | Output warehouse ID |
| `OutputWMSLocationId` | nvarchar |  | Output WMS location ID |
| `ProdUnitId` | nvarchar |  | Production unit ID |
| `SiteId` | nvarchar |  | Site ID |
| `WrkCtrId` | nvarchar |  | Resource ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `InputInventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | matches InventLocationId |
| `OutputInventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | matches InventLocationId |
| `SiteId` | [`InventSite`](14-stok.md#inventsite) | matches SiteId |
| `WrkCtrId` | [`WrkCtrTable`](#wrkctrtable) | matches WrkCtrId |

## WrkCtrResourceGroupResource

Resources in a resource group

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CalendarId` | nvarchar |  | Calendar ID |
| `InputInventLocationId` | nvarchar |  | Input warehouse ID |
| `InputWMSLocationId` | nvarchar |  | Input WMS location ID |
| `ResourceGroup` | bigint |  | Resource group |
| `ValidFrom` | datetime |  | Valid from |
| `ValidTo` | datetime |  | Valid to |
| `WrkCtrId` | nvarchar |  | Resource ID |
| `OutputInventLocationId` | nvarchar |  | Output warehouse ID |
| `OutputWMSLocationId` | nvarchar |  | Output WMS location ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `InputInventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | matches InventLocationId |
| `WrkCtrId` | [`WrkCtrTable`](#wrkctrtable) | matches WrkCtrId |
| `OutputInventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | matches InventLocationId |

## WrkCtrCapRes

Capacity reservations

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `EndTime`, `LoadType`, `OrigJobRecId`, `Timestamp`, `WrkCtrLoadPct`, `WrkCtrSec`, `RecordState`, `RecordStateSessionId`, `RecordStateSessionLoginDateTime`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `IntvMth` | int |  | Intv mth |
| `IntvQr` | int |  | Intv qr |
| `IntvWk` | int |  | Intv wk |
| `JobId` | nvarchar |  | Job ID |
| `JobType` | int |  | Job type |
| `Locked` | int |  | Locked |
| `OprNum` | int |  | Operation number |
| `OprPriority` | int |  | Operation priority |
| `PlanVersion` | bigint |  | Plan version |
| `PropertyId` | nvarchar |  | Property ID |
| `RefId` | nvarchar |  | Reference number |
| `RefType` | int |  | Reference type |
| `StartTime` | int |  | Start time |
| `TransDate` | datetime |  | Transaction date |
| `WrkCtrId` | nvarchar |  | Resource ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WrkCtrId` | [`WrkCtrTable`](#wrkctrtable) | matches WrkCtrId |

## WrkCtrCapability

Resource capabilities

> Shared by all companies; there is no `DataAreaId` column.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `Name` | nvarchar |  | Name |
| `RecId` | bigint |  | Record ID (primary key) |

## WorkCalendarTable

Working time calendars

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `BasicCalendarId`, `StandardWorkDayHours`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CalendarId` | nvarchar |  | Calendar ID |
| `Name` | nvarchar |  | Name |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## WorkCalendarDate

Calendar days

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ClosedForPickup`, `WorkTimeControl`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CalendarId` | nvarchar |  | Calendar ID |
| `Name` | nvarchar |  | Name |
| `TransDate` | datetime |  | Transaction date |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CalendarId` | [`WorkCalendarTable`](#workcalendartable) | matches CalendarId |

## WorkCalendarDateLine

Working hours of a day

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `Effectivity`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CalendarId` | nvarchar |  | Calendar ID |
| `FromTime` | int |  | From time |
| `PropertyId` | nvarchar |  | Property ID |
| `ToTime` | int |  | To time |
| `TransDate` | datetime |  | Transaction date |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CalendarId` | [`WorkCalendarTable`](#workcalendartable) | matches CalendarId |

## WorkTimeTable

Working time templates

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ClosedForPickupFriday`, `ClosedForPickupMonday`, `ClosedForPickupSaturday`, `ClosedForPickupSunday`, `ClosedForPickupThursday`, `ClosedForPickupTuesday`, `ClosedForPickupWednesday`, `WorkTimeId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | nvarchar |  | Name |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## PmfFormulaCoBy

Co-products and by-products of a formula

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `BOMVersionRefRecId`, `CostAllocationAmt`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BOMId` | nvarchar |  | BOM ID |
| `BurdenType` | int |  | Burden type |
| `CoByQty` | numeric |  | Co by quantity |
| `CoByQtySerie` | numeric |  | Co by quantity serie |
| `CostAllocation` | int |  | Cost allocation |
| `CostAllocationPct` | numeric |  | Cost allocation percent |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `ItemId` | nvarchar |  | Item number |
| `LineNum` | numeric |  | Line number |
| `PdsCWQty` | numeric |  | Catch weight quantity |
| `ProductType` | int |  | Product type |
| `RoundUp` | int |  | Round up |
| `RoundUpQty` | numeric |  | Round up quantity |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BOMId` | [`BOMTable`](#bomtable) | matches BOMId |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |

## PmfProdCoBy

Co-products and by-products of a batch order

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `CoByRefRecId`, `OverheadAmt`, `QtyCoByCalc`, `QtyCoByStUp`, `RemainCoByPhysical`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BackorderStatus` | int |  | Backorder status |
| `BurdenType` | int |  | Burden type |
| `CalcDate` | datetime |  | Calculation date |
| `CoByQty` | numeric |  | Co by quantity |
| `CoByQtySerie` | numeric |  | Co by quantity serie |
| `CostAllocation` | int |  | Cost allocation |
| `CostAllocationPct` | numeric |  | Cost allocation percent |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `EndConsump` | int |  | End consumption |
| `FinishedDate` | datetime |  | To date |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `InventRefId` | nvarchar |  | Inventory reference ID |
| `InventRefTransId` | nvarchar |  | Reference lot ID |
| `InventRefType` | int |  | Inventory reference type |
| `InventTransId` | nvarchar |  | Lot ID (link to inventory transactions) |
| `ItemId` | nvarchar |  | Item number |
| `PdsCWInventCalc` | numeric |  | Catch weight inventory calculation |
| `PdsCWInventStup` | numeric |  | Catch weight inventory started |
| `PdsCWQty` | numeric |  | Catch weight quantity |
| `PdsCWRemainPhysical` | numeric |  | Catch weight remaining physical |
| `ProdId` | nvarchar |  | Production ID |
| `ProductType` | int |  | Product type |
| `RealDate` | datetime |  | Real date |
| `ReqPlanIdSched` | nvarchar |  | Requirement plan ID scheduled |
| `ReqPOId` | nvarchar |  | Requirement PO ID |
| `RoundUp` | int |  | Round up |
| `RoundUpQty` | numeric |  | Round up quantity |
| `StUpDate` | datetime |  | Start date |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `ProdId` | [`ProdTable`](#prodtable) | matches ProdId |

## KanbanRule

Kanban rules

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `AllowDeviatingQuantity`, `CardAssignmentType`, `CardsNumberSequence`, `HandlingUnitEmptyPolicy`, `KanbanFlow`, `KanbanType`, `MaximumAlertLevel`, `MaximumDeviatingQuantity`, `MinimumAlertLevel`, `MinimumDeviatingQuantity`, `PrintCardWithPickingList`, `PrintInstructionsOnCard`, `PrintKanbanAutomatically`, `ReplacingKanbanRule`, `ReplenishmentStrategy`, `TriggerLevel`, `UrgencyLevel`, `UsesCirculatingCards`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LegalEntity` | bigint |  | Legal entity |
| `Quantity` | numeric |  | Quantity |
| `RuleId` | nvarchar |  | Rule ID |
| `RecId` | bigint |  | Record ID (primary key) |

## Kanban

Kanbans

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `BOMDataAreaId`, `CurrentJob`, `EmptiedDateTime`, `Express`, `FirstPlanActivityName`, `KanbanCardId`, `KanbanId`, `KanbanRule`, `LastPlanActivityName`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BOMId` | nvarchar |  | BOM ID |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DueDateTime` | datetime |  | Due date time |
| `ExpectedDateTime` | datetime |  | Expected date time |
| `InventDimDataAreaId` | nvarchar |  | Inventory dim data area ID |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `InventTransDataAreaId` | nvarchar |  | Inventory transaction data area ID |
| `InventTransId` | nvarchar |  | Lot ID (link to inventory transactions) |
| `ItemDataAreaId` | nvarchar |  | Item data area ID |
| `ItemId` | nvarchar |  | Item number |
| `LegalEntity` | bigint |  | Legal entity |
| `Manual` | int |  | Manual |
| `QuantityOrdered` | numeric |  | Quantity ordered |
| `QuantityReceived` | numeric |  | Quantity received |
| `Status` | int |  | Status |
| `Type` | int |  | Type |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BOMId` | [`BOMTable`](#bomtable) | matches BOMId |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |

## KanbanJob

Kanban jobs

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `ActualEndDateTime`, `ActualPreparedDateTime`, `ActualStartDateTime`, `Executable`, `InventLocationDataAreaId`, `IssueInventDimDataAreaId`, `IssueInventDimId`, `IssueInventTransDataAreaId`, `IssueInventTransId`, `Kanban`, `LeanProductionFlowActivity`, `LeanScheduleGroupColor`, `LeanScheduleGroupName`, `LeanScheduleItemRatio`, `PlanActivityName`, `QuantityScrapped`, `WMSLocationDataAreaId`, `WorkCell`, `LoadPercent`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DueDateTime` | datetime |  | Due date time |
| `ExpectedDateTime` | datetime |  | Expected date time |
| `InventDimDataAreaId` | nvarchar |  | Inventory dim data area ID |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `InventLocationId` | nvarchar |  | Warehouse ID |
| `InventTransDataAreaId` | nvarchar |  | Inventory transaction data area ID |
| `InventTransId` | nvarchar |  | Lot ID (link to inventory transactions) |
| `QuantityOrdered` | numeric |  | Quantity ordered |
| `QuantityReceived` | numeric |  | Quantity received |
| `Sequence` | int |  | Sequence |
| `SourceDocumentHeader` | bigint |  | Source document header |
| `Status` | int |  | Status |
| `Type` | int |  | Type |
| `WMSLocationId` | nvarchar |  | Location ID |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `InventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | matches InventLocationId |
| `SourceDocumentHeader` | [`SourceDocumentHeader`](01-genel-muhasebe.md#sourcedocumentheader) | matches RecId |
| `WMSLocationId` | [`WMSLocation`](15-depo.md#wmslocation) | matches wMSLocationId |

## PlanActivity

Lean manufacturing plan activities

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `ActivityTime`, `FreightedBy`, `OnHandUpdate`, `PlanActivityId`, `PlanActivityType`, `AutoCompleteKanban`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LegalEntity` | bigint |  | Legal entity |
| `Name` | nvarchar |  | Name |
| `OperatingUnit` | bigint |  | Operating unit |
| `PlanReference` | bigint |  | Plan reference |
| `RecId` | bigint |  | Record ID (primary key) |

## CostSheetTable

Costing sheet

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SheetId` | nvarchar |  | Sheet ID |
| `SessionId` | int |  | Session ID |
| `SessionLoginDateTime` | datetime |  | Session login date time |
| `UserId` | nvarchar |  | User ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## CostSheetNodeTable

Nodes of the costing sheet

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `CalculationFactorPerItem`, `CalculationRateSubtype`, `CalculationSurchargeSubtype`, `CalculationUnitBasedSubtype`, `NodeId`, `ParentNodeId`, `Total`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | nvarchar |  | Code |
| `CostGroupId` | nvarchar |  | Cost group ID |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `Description` | nvarchar |  | Description |
| `EstimatedIndirectAbsorpLedgerDimension` | bigint |  | Estimated indirect absorp account |
| `EstimIndirectAbsorpOffsetLedgerDimension` | bigint |  | Estim indirect absorp offset account |
| `Header` | int |  | Header |
| `IndirectAbsorptionLedgerDimension` | bigint |  | Indirect absorption account |
| `IndirectAbsorptionOffsetLedgerDimension` | bigint |  | Indirect absorption offset account |
| `Level` | int |  | Level |
| `LineNum` | int |  | Line number |
| `PriceType` | int |  | Price type |
| `SheetId` | nvarchar |  | Sheet ID |
| `Type` | int |  | Type |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CostGroupId` | [`BOMCostGroup`](#bomcostgroup) | matches CostGroupId |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |

## CostingVersion

Costing versions

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `AllowCost`, `AllowPurch`, `AllowSales`, `BlockActivation`, `BOMCalcExplosionMode`, `BOMCalcFallBack`, `BOMCalcRestrict`, `BOMCalcRun`, `BOMCostPriceModel`, `BOMCostProfitSet`, `BOMFallBackVersion`, `DefaultDate`, `LastActivation`, `LastUpdate`, `PurchCalcRun`, `PurchPriceModel`, `RecordRestrict`, `RoundOffCalculation`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Blocked` | int |  | Blocked |
| `CostingType` | int |  | Costing type |
| `InventSiteId` | nvarchar |  | Site ID |
| `Name` | nvarchar |  | Name |
| `PriceAllocateMarkup` | int |  | Price allocate markup |
| `VersionId` | nvarchar |  | Version ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | matches SiteId |

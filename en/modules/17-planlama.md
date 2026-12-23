# Master Planning

[← Home](../README.md) · [Türkçe](../../moduller/17-planlama.md) · 20 tables

| Table | Description |
|---|---|
| [`ReqPlanVersion`](#reqplanversion) | Plan versions |
| [`ReqPlan`](#reqplan) | Master plans |
| [`ReqPO`](#reqpo) | Planned orders |
| [`ReqTrans`](#reqtrans) | Requirement and supply transactions |
| [`ReqTransCov`](#reqtranscov) | Pegging of requirements to supplies |
| [`ReqGroup`](#reqgroup) | Coverage groups |
| [`ReqItemTable`](#reqitemtable) | Item coverage settings |
| [`ReqItemJournalTable`](#reqitemjournaltable) | Safety stock journal header |
| [`ReqItemJournalTrans`](#reqitemjournaltrans) | Safety stock journal lines |
| [`ReqSafetyKey`](#reqsafetykey) | Minimum and maximum keys |
| [`ReqSitePolicy`](#reqsitepolicy) | Planning settings by site |
| [`ReqParameters`](#reqparameters) | Master planning parameters |
| [`ReqDemPlanForecast`](#reqdemplanforecast) | Demand forecast records |
| [`ReqIntercompanyPlanningGroup`](#reqintercompanyplanninggroup) | Intercompany planning groups |
| [`ForecastSales`](#forecastsales) | Sales forecasts |
| [`ForecastPurch`](#forecastpurch) | Purchase forecasts |
| [`ForecastInvent`](#forecastinvent) | Inventory forecasts |
| [`ForecastModel`](#forecastmodel) | Forecast models |
| [`ForecastItemAllocation`](#forecastitemallocation) | Item allocation keys |
| [`ReqPeggingAssignment`](#reqpeggingassignment) | Pegging assignments |

## ReqPlanVersion

Plan versions

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `ReqPlanDataAreaId`, `LastCostCalculationDateTime`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Active` | int |  | Active |
| `ReqPlanId` | nvarchar |  | Requirement plan ID |
| `RecId` | bigint |  | Record ID (primary key) |

## ReqPlan

Master plans

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ForecastReduceType`, `MCRReqPlanIdContinuity`, `UseForecastDemand`, `UseForecastSupply`, `MPSPlanFilter`, `MPSPlanFilterSerialized`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ForecastModelId` | nvarchar |  | Forecast model ID |
| `Name` | nvarchar |  | Name |
| `PlanType` | int |  | Plan type |
| `ReqPlanId` | nvarchar |  | Requirement plan ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ForecastModelId` | [`ForecastModel`](#forecastmodel) | matches ModelId |

## ReqPO

Planned orders

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BOMRouteCreated` | int |  | BOM route created |
| `CalendarDays` | int |  | Calendar days |
| `CostAmount` | numeric |  | Cost amount |
| `CovInventDimId` | nvarchar |  | Coverage inventory dim ID |
| `IntvMth` | int |  | Intv mth |
| `IntvQr` | int |  | Intv qr |
| `IntvWk` | int |  | Intv wk |
| `IsDerivedDirectly` | int |  | Is derived directly? |
| `IsForecastPurch` | int |  | Is forecast purchase? |
| `ItemBomId` | nvarchar |  | Item BOM ID |
| `ItemBuyerGroupId` | nvarchar |  | Item buyer group ID |
| `ItemGroupId` | nvarchar |  | Item group ID |
| `ItemId` | nvarchar |  | Item number |
| `ItemRouteId` | nvarchar |  | Item route ID |
| `LeadTime` | int |  | Lead time |
| `PdsCWReqQty` | numeric |  | Catch weight requirement quantity |
| `PlanVersion` | bigint |  | Plan version |
| `PmfBulkOrd` | int |  | Bulk ord |
| `PmfPlanningItemId` | nvarchar |  | Planning item ID |
| `PMFSequenced` | int |  | Sequenced |
| `PmfYieldPct` | numeric |  | Yield percent |
| `Product` | bigint |  | Product |
| `PurchId` | nvarchar |  | Purchase ID |
| `PurchQty` | numeric |  | Purchase quantity |
| `PurchUnit` | nvarchar |  | Purchase unit |
| `Qty` | numeric |  | Quantity |
| `RefId` | nvarchar |  | Reference number |
| `RefType` | int |  | Reference type |
| `ReqDate` | datetime |  | Requirement date |
| `ReqDateDlv` | datetime |  | Requirement date delivery |
| `ReqDateOrder` | datetime |  | Requirement date order |
| `ReqPOStatus` | int |  | Requirement PO status |
| `ReqTime` | int |  | Requirement time |
| `ReqTimeOrder` | int |  | Requirement time order |
| `RouteJobsUpdated` | int |  | Route jobs updated |
| `SchedFromDate` | datetime |  | Scheduled from date |
| `SchedMethod` | int |  | Scheduled method |
| `SchedToDate` | datetime |  | Scheduled to date |
| `TransferId` | nvarchar |  | Transfer ID |
| `VendGroupId` | nvarchar |  | Vendor group ID |
| `VendId` | nvarchar |  | Vendor ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CovInventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemBuyerGroupId` | [`InventBuyerGroup`](13-urun.md#inventbuyergroup) | matches Group |
| `ItemGroupId` | [`InventItemGroup`](13-urun.md#inventitemgroup) | matches ItemGroupId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `ItemRouteId` | [`RouteTable`](16-uretim.md#routetable) | matches RouteId |
| `PmfPlanningItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `Product` | [`EcoResProduct`](13-urun.md#ecoresproduct) | matches RecId |
| `PurchId` | [`PurchTable`](12-satinalma.md#purchtable) | matches PurchId |
| `TransferId` | [`InventTransferTable`](14-stok.md#inventtransfertable) | matches TransferId |
| `VendGroupId` | [`VendGroup`](05-satici.md#vendgroup) | matches VendGroup |

## ReqTrans

Requirement and supply transactions

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ActionDate` | datetime |  | Action date |
| `ActionDays` | int |  | Action days |
| `ActionMarked` | int |  | Action marked |
| `ActionQtyAdd` | numeric |  | Action quantity add |
| `ActionType` | int |  | Action type |
| `BOMRefRecId` | bigint |  | BOM record reference |
| `BOMType` | int |  | BOM type |
| `CovInventDimId` | nvarchar |  | Coverage inventory dim ID |
| `CovQty` | numeric |  | Coverage quantity |
| `CustAccountId` | nvarchar |  | Customer account ID |
| `CustGroupId` | nvarchar |  | Customer group ID |
| `Direction` | int |  | Direction |
| `FuturesDate` | datetime |  | Futures date |
| `FuturesDays` | int |  | Futures days |
| `FuturesMarked` | int |  | Futures marked |
| `FuturesTime` | int |  | Futures time |
| `IntercompanyPlannedOrder` | bigint |  | Intercompany planned order |
| `InventTransOrigin` | bigint |  | Inventory transaction origin |
| `IsDelayed` | int |  | Is delayed? |
| `IsDerivedDirectly` | int |  | Is derived directly? |
| `IsForecastPurch` | int |  | Is forecast purchase? |
| `ItemBomId` | nvarchar |  | Item BOM ID |
| `ItemId` | nvarchar |  | Item number |
| `ItemRouteId` | nvarchar |  | Item route ID |
| `Keep` | int |  | Keep |
| `LastPlanRecId` | bigint |  | Last plan record reference |
| `Level` | int |  | Level |
| `MarkingRefInventTransOrigin` | bigint |  | Marking reference inventory transaction origin |
| `MCRPriceTimeFence` | int |  | Price time fence |
| `OpenStatus` | int |  | Open status |
| `OprNum` | int |  | Operation number |
| `OriginalQuantity` | numeric |  | Original quantity |
| `PdsExpiryDate` | datetime |  | Expiry date |
| `PdsSellableDays` | int |  | Sellable days |
| `PlanVersion` | bigint |  | Plan version |
| `PmfActionQtyAdd` | numeric |  | Action quantity add |
| `PmfCoByRefRecId` | bigint |  | Co by record reference |
| `PmfPlanGroupId` | nvarchar |  | Plan group ID |
| `PmfPlanGroupPrimaryIssue` | int |  | Plan group primary issue |
| `PmfPlanGroupPriority` | int |  | Plan group priority |
| `PmfPlanningItemId` | nvarchar |  | Planning item ID |
| `PmfPlanPriorityCurrent` | int |  | Plan priority current |
| `Priority` | int |  | Priority |
| `Qty` | numeric |  | Quantity |
| `RefId` | nvarchar |  | Reference number |
| `RefType` | int |  | Reference type |
| `ReqDate` | datetime |  | Requirement date |
| `ReqDateDlvOrig` | datetime |  | Requirement date delivery original |
| `ReqProcessId` | nvarchar |  | Requirement process ID |
| `ReqTime` | int |  | Requirement time |
| `RequisitionLine` | bigint |  | Requisition line |
| `SupplyDemandSubClassification` | int |  | Supply demand sub classification |
| `IsForcedItemBomId` | int |  | Is forced item bom ID? |
| `IsForcedItemRouteId` | int |  | Is forced item route ID? |
| `FuturesCalculated` | int |  | Futures calculated |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CovInventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `CustAccountId` | [`CustTable`](04-musteri.md#custtable) | matches AccountNum |
| `CustGroupId` | [`CustGroup`](04-musteri.md#custgroup) | matches CustGroup |
| `InventTransOrigin` | [`InventTransOrigin`](14-stok.md#inventtransorigin) | matches RecId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `ItemRouteId` | [`RouteTable`](16-uretim.md#routetable) | matches RouteId |
| `PmfPlanningItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |

## ReqTransCov

Pegging of requirements to supplies

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ReceiptRecId`, `IssueRecId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ActionQtyAdd` | numeric |  | Action quantity add |
| `IsDerivedDirectly` | int |  | Is derived directly? |
| `ItemId` | nvarchar |  | Item number |
| `PlanVersion` | bigint |  | Plan version |
| `Qty` | numeric |  | Quantity |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |

## ReqGroup

Coverage groups

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ActionAdvance`, `ActionAdvanceMargin`, `ActionAppreciate`, `ActionBasicDateType`, `ActionCalc`, `ActionDepreciate`, `ActionDerived`, `ActionPostpone`, `ActionPostponeMargin`, `ActionTimeFence`, `AutoProdStatus`, `BOMVersionReq`, `CustForecastIncludedInOverallForecast`, `ForecastReducedBy`, `FuturesCalc`, `FuturesTimeFence`, `IssueMargin`, `MasterPlanTimeFence`, `OrderMargin`, `PeriodTemplate`, `ReceiptMargin`, `ReduceForecastWithIntercompanyOrders`, `ReqReduceKeyId`, `RouteVersionReq`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AuthorizationTimeFence` | int |  | Authorization time fence |
| `CalendarId` | nvarchar |  | Calendar ID |
| `CapacityTimeFence` | int |  | Capacity time fence |
| `CovPeriod` | int |  | Coverage period |
| `CovRule` | int |  | Coverage rule |
| `CovTimeFence` | int |  | Coverage time fence |
| `ExplosionTimeFence` | int |  | Explosion time fence |
| `LockingTimeFence` | int |  | Locking time fence |
| `MaxNegativeDays` | int |  | Max negative days |
| `MaxPositiveDays` | int |  | Max positive days |
| `Name` | nvarchar |  | Name |
| `OnHandConsumptionStrategy` | int |  | On hand consumption strategy |
| `ReqGroupId` | nvarchar |  | Requirement group ID |
| `TimeFenceBackRequisition` | int |  | Time fence back requisition |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CalendarId` | [`WorkCalendarTable`](16-uretim.md#workcalendartable) | matches CalendarId |

## ReqItemTable

Item coverage settings

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `MinSafetyKeyId` | nvarchar |  | Minimum key |
| `AuthorizationTimeFence` | int |  | Authorization time fence |
| `CalendarDaysProduction` | int |  | Production lead time in calendar days |
| `CalendarDaysPurchase` | int |  | Purchase lead time in calendar days |
| `CalendarDaysTransfer` | int |  | Transfer lead time in calendar days |
| `CapacityTimeFence` | int |  | Capacity time fence |
| `CovFieldsActive` | int |  | Coverage fields set here |
| `CovInventDimId` | nvarchar |  | Coverage inventory dim ID |
| `CovPeriod` | int |  | Coverage period |
| `CovRule` | int |  | Coverage rule |
| `CovTimeFence` | int |  | Coverage time fence |
| `ExplosionTimeFence` | int |  | Explosion time fence |
| `InventLocationIdReqMain` | nvarchar |  | Warehouse ID requirement main |
| `ItemCovFieldsActive` | int |  | Item coverage fields set here |
| `ItemId` | nvarchar |  | Item number |
| `LeadTimeProduction` | int |  | Production lead time |
| `LeadTimeProductionActive` | int |  | Production lead time set here |
| `LeadTimePurchase` | int |  | Purchase lead time |
| `LeadTimePurchaseActive` | int |  | Purchase lead time set here |
| `LeadTimeTransfer` | int |  | Transfer lead time |
| `LeadTimeTransferActive` | int |  | Transfer lead time set here |
| `LockingTimeFence` | int |  | Locking time fence |
| `MaxInventOnhand` | numeric |  | Maximum on-hand inventory |
| `MaxNegativeDays` | int |  | Max negative days |
| `MaxPositiveDays` | int |  | Max positive days |
| `MaxSafetyKeyId` | nvarchar |  | Maximum key |
| `MinInventOnhand` | numeric |  | Minimum on-hand inventory |
| `MinSafetyPeriod` | int |  | Minimum period |
| `MinSatisfy` | int |  | Rule for when to fulfill the minimum |
| `PmfPlanningItemId` | nvarchar |  | Planning item ID |
| `PmfPlanPriorityCurrent` | int |  | Plan priority current |
| `PmfPlanPriorityDateChanged` | datetime |  | Date the planning priority changed |
| `PmfPlanPriorityDefault` | int |  | Default planning priority |
| `ReqGroupId` | nvarchar |  | Requirement group ID |
| `ReqPOType` | int |  | Requirement PO type |
| `ReqPOTypeActive` | int |  | Planned order type set here |
| `TimeFenceBackRequisition` | int |  | Time fence back requisition |
| `TimeFenceFieldsActive` | int |  | Time fences set here |
| `VendId` | nvarchar |  | Vendor ID |
| `OnHandActive` | int |  | On-hand settings set here |
| `OnHandConsumptionStrategy` | int |  | On hand consumption strategy |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CovInventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `InventLocationIdReqMain` | [`InventLocation`](14-stok.md#inventlocation) | matches InventLocationId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `PmfPlanningItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |

## ReqItemJournalTable

Safety stock journal header

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `CalcStdDeviation`, `IssuesFromDate`, `IssuesToDate`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BlockUserGroupId` | nvarchar |  | Block user group ID |
| `BlockUserId` | nvarchar |  | Block user ID |
| `DeletePostedLines` | int |  | Delete posted lines |
| `Description` | nvarchar |  | Description |
| `JournalId` | nvarchar |  | Journal ID |
| `JournalIdOriginal` | nvarchar |  | Journal ID original |
| `JournalNameId` | nvarchar |  | Journal name ID |
| `JournalType` | int |  | Journal type |
| `NumOfLines` | int |  | Number of lines |
| `Posted` | int |  | Posted |
| `PostedDateTime` | datetime |  | Posted date time |
| `PostedUserId` | nvarchar |  | Posted user ID |
| `SessionId` | int |  | Session ID |
| `SessionLoginDateTime` | datetime |  | Session login date time |
| `SystemBlocked` | int |  | System blocked |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## ReqItemJournalTrans

Safety stock journal lines

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `InventoryValueCurrent`, `InventoryValueIncrease`, `InventoryValueNewLevel`, `InventQtyAvgIssueMonth`, `LeadTimeCalendarDaysCurrent`, `LeadTimeCurrent`, `MinOnhandCalculated`, `MinOnhandCurrent`, `MinOnhandNewValue`, `StdDeviationIssueMonth`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CostPrice` | numeric |  | Cost price |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `ItemId` | nvarchar |  | Item number |
| `JournalId` | nvarchar |  | Journal ID |
| `LineNum` | numeric |  | Line number |
| `ReqPOType` | int |  | Requirement PO type |
| `TransDate` | datetime |  | Transaction date |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |

## ReqSafetyKey

Minimum and maximum keys

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `FixedDate`, `SafetyKeyId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Fixed` | int |  | Fixed |
| `Name` | nvarchar |  | Name |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## ReqSitePolicy

Planning settings by site

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `UseTransferJournals`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `InventSiteId` | nvarchar |  | Site ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | matches SiteId |

## ReqParameters

Master planning parameters

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `AutoCopyStaticPlan`, `BundleSize`, `CurrentDaySchedFrom`, `CurrentReqPlanIdForecast`, `CurrentReqPlanIdSchedDynamic`, `CurrentReqPlanIdSchedStatic`, `DefaultCollectPerPeriodJournal`, `DefaultCollectPerPeriodPurch`, `DefaultMarkUpdate`, `DynamicNegativeDays`, `MarginCalendarDays`, `MCRCurrentReqPlanIdContinuity`, `ReqAbortFirmIfError`, `ReqPOCollectPerBuyer`, `ReqPOCollectPerPurchAgreement`, `ReqPOCollectPerVendor`, `ReqPOSearchPurchAgreement`, `ReqSearchTradeAgreement`, `ReqSearchTradeMethod`, `ReqTimeFutures`, `ReqTimePoDefault`, `StandardReqGroupId`, `TodaysdateCalendarId`, `UseCache`, `ItemFilterPreUpdate`, `ItemFilterPreCoverage`, `ReqInactive`, `FirmingBundleSize`, `SkipPreallocatingRecIds`, `PreallocatedRecIdBlockSize`, `AccurateOpSchedFiniteCapacity`, `DefaultNumberOfThreads`, `ReqCalcTimeoutInMinutes`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Key` | int |  | Key |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## ReqDemPlanForecast

Demand forecast records

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `AllocationKey`, `Color`, `ForecastDate`, `InsideFreezingHorizon`, `LogisticsAddressStateId`, `LogisticsCountryRegionCode`, `OriginalQty`, `Size`, `StatusId`, `Style`, `ProductVersion`, `Warehouse`, `Sigma`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Configuration` | nvarchar |  | Configuration |
| `CustAccount` | nvarchar |  | Customer account |
| `CustGroupId` | nvarchar |  | Customer group ID |
| `DataSource` | bigint |  | Data source |
| `ItemId` | nvarchar |  | Item number |
| `ModelId` | nvarchar |  | Model ID |
| `Product` | bigint |  | Product |
| `Qty` | numeric |  | Quantity |
| `Site` | nvarchar |  | Site |
| `Version` | bigint |  | Version |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CustAccount` | [`CustTable`](04-musteri.md#custtable) | matches AccountNum |
| `CustGroupId` | [`CustGroup`](04-musteri.md#custgroup) | matches CustGroup |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `Product` | [`EcoResProduct`](13-urun.md#ecoresproduct) | matches RecId |

## ReqIntercompanyPlanningGroup

Intercompany planning groups

> Shared by all companies; there is no `DataAreaId` column.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `Name` | nvarchar |  | Name |
| `RecId` | bigint |  | Record ID (primary key) |

## ForecastSales

Sales forecasts

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ProjForecastCostPaymDate`, `ProjForecastEliminationDate`, `ProjForecastInvoiceDate`, `ProjForecastSalesPaymDate`, `PSARefPurchLine`, `ForecastEntryNumber`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Active` | int |  | Active |
| `ActivityNumber` | nvarchar |  | Activity number |
| `AllocateMethod` | int |  | Allocate method |
| `Amount` | numeric |  | Amount |
| `Comment` | nvarchar |  | Comment |
| `CostPrice` | numeric |  | Cost price |
| `Cov` | int |  | Coverage |
| `CovStatus` | int |  | Coverage status |
| `Currency` | nvarchar |  | Currency |
| `CustAccountId` | nvarchar |  | Customer account ID |
| `CustGroupId` | nvarchar |  | Customer group ID |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DiscAmount` | numeric |  | Discount amount |
| `DiscPercent` | numeric |  | Discount percent |
| `EndDate` | datetime |  | End date |
| `ExpandId` | bigint |  | Expand ID |
| `Freq` | int |  | Freq |
| `FreqCode` | int |  | Freq code |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `InventQty` | numeric |  | Inventory quantity |
| `ItemAllocateId` | nvarchar |  | Item allocate ID |
| `ItemBOMId` | nvarchar |  | Item BOM ID |
| `ItemGroupId` | nvarchar |  | Item group ID |
| `ItemId` | nvarchar |  | Item number |
| `ItemRouteId` | nvarchar |  | Item route ID |
| `KeyId` | nvarchar |  | Key ID |
| `ModelId` | nvarchar |  | Model ID |
| `PdsCWQty` | numeric |  | Catch weight quantity |
| `PdsCWUnitId` | nvarchar |  | Catch weight unit ID |
| `PriceUnit` | numeric |  | Price unit |
| `ProjCategoryId` | nvarchar |  | Project category ID |
| `ProjForecastBudgetType` | int |  | Project forecast budget type |
| `ProjFundingSource` | bigint |  | Project funding source |
| `ProjId` | nvarchar |  | Project ID |
| `ProjLinePropertyId` | nvarchar |  | Project line property ID |
| `ProjTransId` | nvarchar |  | Project transaction ID |
| `Report` | int |  | Report |
| `SalesMarkup` | numeric |  | Sales markup |
| `SalesPrice` | numeric |  | Sales price |
| `SalesQty` | numeric |  | Sales quantity |
| `SalesUnitId` | nvarchar |  | Sales unit ID |
| `StartDate` | datetime |  | Start date |
| `TaxGroupId` | nvarchar |  | Tax group ID |
| `TaxItemGroupId` | nvarchar |  | Tax item group ID |
| `Description` | nvarchar |  | Description |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Currency` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `CustAccountId` | [`CustTable`](04-musteri.md#custtable) | matches AccountNum |
| `CustGroupId` | [`CustGroup`](04-musteri.md#custgroup) | matches CustGroup |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemBOMId` | [`BOMTable`](16-uretim.md#bomtable) | matches BOMId |
| `ItemGroupId` | [`InventItemGroup`](13-urun.md#inventitemgroup) | matches ItemGroupId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `ItemRouteId` | [`RouteTable`](16-uretim.md#routetable) | matches RouteId |
| `ModelId` | [`ForecastModel`](#forecastmodel) | matches ModelId |
| `ProjCategoryId` | [`ProjCategory`](18-proje.md#projcategory) | matches CategoryId |
| `ProjFundingSource` | [`ProjFundingSource`](18-proje.md#projfundingsource) | matches RecId |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | matches ProjId |
| `ProjLinePropertyId` | [`ProjLineProperty`](18-proje.md#projlineproperty) | matches LinePropertyId |
| `TaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `TaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |

## ForecastPurch

Purchase forecasts

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `PurchUnitId`, `VendAccountId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Active` | int |  | Active |
| `AllocateMethod` | int |  | Allocate method |
| `Amount` | numeric |  | Amount |
| `Comment` | nvarchar |  | Comment |
| `Cov` | int |  | Coverage |
| `CovStatus` | int |  | Coverage status |
| `Currency` | nvarchar |  | Currency |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DiscAmount` | numeric |  | Discount amount |
| `DiscPercent` | numeric |  | Discount percent |
| `EndDate` | datetime |  | End date |
| `ExpandId` | bigint |  | Expand ID |
| `Freq` | int |  | Freq |
| `FreqCode` | int |  | Freq code |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `InventQty` | numeric |  | Inventory quantity |
| `ItemAllocateId` | nvarchar |  | Item allocate ID |
| `ItemBOMId` | nvarchar |  | Item BOM ID |
| `ItemGroupId` | nvarchar |  | Item group ID |
| `ItemId` | nvarchar |  | Item number |
| `ItemRouteId` | nvarchar |  | Item route ID |
| `KeyId` | nvarchar |  | Key ID |
| `ModelId` | nvarchar |  | Model ID |
| `PdsCWQty` | numeric |  | Catch weight quantity |
| `PdsCWUnitId` | nvarchar |  | Catch weight unit ID |
| `PriceUnit` | numeric |  | Price unit |
| `PurchMarkup` | numeric |  | Purchase markup |
| `PurchPrice` | numeric |  | Purchase price |
| `PurchQty` | numeric |  | Purchase quantity |
| `Report` | int |  | Report |
| `StartDate` | datetime |  | Start date |
| `TaxGroupId` | nvarchar |  | Tax group ID |
| `TaxItemGroupId` | nvarchar |  | Tax item group ID |
| `VendGroupId` | nvarchar |  | Vendor group ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Currency` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemBOMId` | [`BOMTable`](16-uretim.md#bomtable) | matches BOMId |
| `ItemGroupId` | [`InventItemGroup`](13-urun.md#inventitemgroup) | matches ItemGroupId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `ItemRouteId` | [`RouteTable`](16-uretim.md#routetable) | matches RouteId |
| `ModelId` | [`ForecastModel`](#forecastmodel) | matches ModelId |
| `TaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `TaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |
| `VendGroupId` | [`VendGroup`](05-satici.md#vendgroup) | matches VendGroup |

## ForecastInvent

Inventory forecasts

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `DateBudget`, `QtyInvent`, `TableType`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `ItemBOMId` | nvarchar |  | Item BOM ID |
| `ItemId` | nvarchar |  | Item number |
| `ItemRouteId` | nvarchar |  | Item route ID |
| `ModelId` | nvarchar |  | Model ID |
| `PdsCWQty` | numeric |  | Catch weight quantity |
| `TransRecId` | bigint |  | Transaction record reference |
| `TransTableId` | int |  | Transaction table ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemBOMId` | [`BOMTable`](16-uretim.md#bomtable) | matches BOMId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `ItemRouteId` | [`RouteTable`](16-uretim.md#routetable) | matches RouteId |
| `ModelId` | [`ForecastModel`](#forecastmodel) | matches ModelId |

## ForecastModel

Forecast models

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ProjBudgetType`, `ProjCheckExpenseBudget`, `ProjCheckHourBudget`, `ProjCheckItemBudget`, `ProjExpenseReduction`, `ProjForecastWIPFixedPrice`, `ProjForecastWIPInvestment`, `ProjForecastWIPTimeMaterial`, `ProjHourReduction`, `ProjItemReduction`, `UseProjectDate`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Blocked` | int |  | Blocked |
| `Cov` | int |  | Coverage |
| `ModelId` | nvarchar |  | Model ID |
| `SubModelId` | nvarchar |  | Sub model ID |
| `Txt` | nvarchar |  | Description text |
| `Type` | int |  | Type |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## ForecastItemAllocation

Item allocation keys

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `AllocateId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | nvarchar |  | Name |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## ReqPeggingAssignment

Pegging assignments

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ReqPeggingAssignmentType`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Quantity` | numeric |  | Quantity |
| `SourceDocumentLine` | bigint |  | Source document line |
| `UnitOfMeasure` | bigint |  | Unit of measure |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | matches RecId |

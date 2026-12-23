# Service and Asset Management

[← Home](../README.md) · [Türkçe](../../moduller/19-servis.md) · 10 tables

| Table | Description |
|---|---|
| [`SMAAgreementTable`](#smaagreementtable) | Service agreements |
| [`SMAAgreementLine`](#smaagreementline) | Service agreement lines |
| [`SMAServiceOrderTable`](#smaserviceordertable) | Service orders |
| [`SMAServiceOrderLine`](#smaserviceorderline) | Service order lines |
| [`SMAServiceObjectTable`](#smaserviceobjecttable) | Service objects |
| [`SMAServiceTask`](#smaservicetask) | Service tasks |
| [`SMASubscriptionTable`](#smasubscriptiontable) | Service subscriptions |
| [`SMARepairLine`](#smarepairline) | Repair lines |
| [`SMAServiceBOMTable`](#smaservicebomtable) | Service BOMs |
| [`SMAParameters`](#smaparameters) | Service management parameters |

## SMAAgreementTable

Service agreements

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `AgreementDescription`, `GroupBy`, `ServiceLevelAgreementId`, `WorkerServiceResponsible`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ActivityTypeId` | nvarchar |  | Activity type ID |
| `AgreementGroupId` | nvarchar |  | Agreement group ID |
| `AgreementId` | nvarchar |  | Agreement ID |
| `ContactPersonId` | nvarchar |  | Contact person ID |
| `EndDate` | datetime |  | End date |
| `ProjId` | nvarchar |  | Project ID |
| `StartDate` | datetime |  | Start date |
| `Suspended` | int |  | Suspended |
| `TemplateGroupId` | nvarchar |  | Template group ID |
| `WorkerPreferredTechnician` | bigint |  | Worker preferred technician |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ContactPersonId` | [`ContactPerson`](11-crm.md#contactperson) | matches ContactPersonId |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | matches ProjId |

## SMAAgreementLine

Service agreement lines

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `IntervalId`, `ItemSetupType`, `ProjCurrencyId`, `TimeAgreementId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ActivityNumber` | nvarchar |  | Activity number |
| `AgreementId` | nvarchar |  | Agreement ID |
| `AgreementLineNum` | int |  | Agreement line number |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `Description` | nvarchar |  | Description |
| `DescriptionService` | nvarchar |  | Description service |
| `EndDate` | datetime |  | End date |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `ItemId` | nvarchar |  | Item number |
| `ProjCategoryId` | nvarchar |  | Project category ID |
| `ProjId` | nvarchar |  | Project ID |
| `ProjLinePropertyId` | nvarchar |  | Project line property ID |
| `ProjTaxGroupId` | nvarchar |  | Project tax group ID |
| `ProjTaxItemGroupId` | nvarchar |  | Project tax item group ID |
| `ProjTransTxt` | nvarchar |  | Project transaction text |
| `Qty` | numeric |  | Quantity |
| `ServiceObjectId` | nvarchar |  | Service object ID |
| `ServiceObjectRelationId` | nvarchar |  | Service object relation ID |
| `ServiceTaskId` | nvarchar |  | Service task ID |
| `ServiceTimeEndBefore` | int |  | Service time end before |
| `ServiceTimeStartAfter` | int |  | Service time start after |
| `StartDate` | datetime |  | Start date |
| `Suspended` | int |  | Suspended |
| `TransactionType` | int |  | Transaction type |
| `Unit` | nvarchar |  | Unit |
| `Worker` | bigint |  | Worker |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AgreementId` | [`SMAAgreementTable`](#smaagreementtable) | matches AgreementId |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `ProjCategoryId` | [`ProjCategory`](18-proje.md#projcategory) | matches CategoryId |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | matches ProjId |
| `ProjLinePropertyId` | [`ProjLineProperty`](18-proje.md#projlineproperty) | matches LinePropertyId |
| `ProjTaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `ProjTaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |

## SMAServiceOrderTable

Service orders

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `CalendarConflict`, `Compliance`, `IncomingWebOrder`, `ServiceAddressName`, `ServiceLevelAgreement`, `ServiceLevelAgreementStatus`, `ServicePostalAddress`, `SignOffDateTime`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ActivityNumber` | nvarchar |  | Activity number |
| `ActivityTypeId` | nvarchar |  | Activity type ID |
| `AddressRefRecId` | bigint |  | Address record reference |
| `AddressRefTableId` | int |  | Address reference table ID |
| `AgreementId` | nvarchar |  | Agreement ID |
| `CertifiedPayroll` | int |  | Certified payroll |
| `ContactPersonId` | nvarchar |  | Contact person ID |
| `CustAccount` | nvarchar |  | Customer account |
| `Description` | nvarchar |  | Description |
| `Origin` | int |  | Origin |
| `Priority` | int |  | Priority |
| `Progress` | int |  | Progress |
| `ProjId` | nvarchar |  | Project ID |
| `ServiceDateTime` | datetime |  | Service date and time |
| `ServiceOrderId` | nvarchar |  | Service order ID |
| `SignOff` | int |  | Sign off |
| `StageId` | nvarchar |  | Stage ID |
| `WorkerPreferredTechnician` | bigint |  | Worker preferred technician |
| `WorkerResponsible` | bigint |  | Worker responsible |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AgreementId` | [`SMAAgreementTable`](#smaagreementtable) | matches AgreementId |
| `ContactPersonId` | [`ContactPerson`](11-crm.md#contactperson) | matches ContactPersonId |
| `CustAccount` | [`CustTable`](04-musteri.md#custtable) | matches AccountNum |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | matches ProjId |

## SMAServiceOrderLine

Service order lines

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ProjCurrencyCode`, `DateCalculated`, `DateRangeFrom`, `DateRangeTo`, `IsSalesPriceModified`, `OffsetAccountTypeExpense`, `ProjTaxGroup`, `ProjTaxItemGroup`, `TaxGroupExpense`, `TaxItemGroupExpense`, `TimeSheetEndTime`, `TimeSheetStartTime`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ActivityId` | nvarchar |  | Activity ID |
| `ActivityNumber` | nvarchar |  | Activity number |
| `AgreementId` | nvarchar |  | Agreement ID |
| `AgreementLineNum` | int |  | Agreement line number |
| `CurrencyIdCost` | nvarchar |  | Currency ID cost |
| `DateExecution` | datetime |  | Execution date |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `Description` | nvarchar |  | Description |
| `DescriptionService` | nvarchar |  | Description service |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `InvoiceId` | nvarchar |  | Invoice ID |
| `ItemId` | nvarchar |  | Item number |
| `LedgerDimension` | bigint |  | Account and dimension combination (LedgerDimension) |
| `Origin` | int |  | Origin |
| `ProjCategoryId` | nvarchar |  | Project category ID |
| `ProjCostPrice` | numeric |  | Project cost price |
| `ProjId` | nvarchar |  | Project ID |
| `ProjLinePropertyId` | nvarchar |  | Project line property ID |
| `ProjSalesPrice` | numeric |  | Project sales price |
| `ProjTransId` | nvarchar |  | Project transaction ID |
| `ProjTransTxt` | nvarchar |  | Project transaction text |
| `Qty` | numeric |  | Quantity |
| `ServiceObjectId` | nvarchar |  | Service object ID |
| `ServiceObjectRelationId` | nvarchar |  | Service object relation ID |
| `ServiceOrderId` | nvarchar |  | Service order ID |
| `ServiceOrderLineNum` | numeric |  | Service order line number |
| `ServiceOrderStatus` | int |  | Service order status |
| `ServiceTaskId` | nvarchar |  | Service task ID |
| `ServiceTimeEndBefore` | int |  | Service time end before |
| `ServiceTimeStartAfter` | int |  | Service time start after |
| `SignOff` | int |  | Sign off |
| `TransactionType` | int |  | Transaction type |
| `Unit` | nvarchar |  | Unit |
| `Worker` | bigint |  | Worker |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AgreementId` | [`SMAAgreementTable`](#smaagreementtable) | matches AgreementId |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |
| `ProjCategoryId` | [`ProjCategory`](18-proje.md#projcategory) | matches CategoryId |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | matches ProjId |
| `ProjLinePropertyId` | [`ProjLineProperty`](18-proje.md#projlineproperty) | matches LinePropertyId |

## SMAServiceObjectTable

Service objects

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ServiceObjectGroup`, `TemplateBOMId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `ItemId` | nvarchar |  | Item number |
| `ServiceObjectId` | nvarchar |  | Service object ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |

## SMAServiceTask

Service tasks

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `ServiceTaskId` | nvarchar |  | Service task ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## SMASubscriptionTable

Service subscriptions

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `BasePrice`, `LatestEnddate`, `SubscriptionIndex`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Active` | int |  | Active |
| `CurrencyCode` | nvarchar |  | Currency code |
| `GroupId` | nvarchar |  | Group ID |
| `Name` | nvarchar |  | Name |
| `ProjCategoryId` | nvarchar |  | Project category ID |
| `ProjId` | nvarchar |  | Project ID |
| `StartDate` | datetime |  | Start date |
| `SubscriptionId` | nvarchar |  | Subscription ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `ProjCategoryId` | [`ProjCategory`](18-proje.md#projcategory) | matches CategoryId |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | matches ProjId |

## SMARepairLine

Repair lines

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ConditionId`, `DateTimeFinished`, `DiagnosisAreaId`, `DiagnosisCodeId`, `RepairLineId`, `RepairStageId`, `ResolutionId`, `SymptomAreaId`, `SymptomCodeId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `Name` | nvarchar |  | Name |
| `ServiceObjectId` | nvarchar |  | Service object ID |
| `ServiceObjectRelationId` | nvarchar |  | Service object relation ID |
| `ServiceOrderId` | nvarchar |  | Service order ID |
| `Worker` | bigint |  | Worker |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## SMAServiceBOMTable

Service BOMs

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `BOMCopyRefId`, `BOMCopyRefParentLineId`, `BOMCopyRefType`, `BOMVersionDate`, `ObjectId`, `OrigLine`, `ServiceBOMId`, `ServiceBOMLineId`, `ServiceBOMParentLineId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BOMQty` | numeric |  | BOM quantity |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `ItemId` | nvarchar |  | Item number |
| `ItemType` | int |  | Item type |
| `LineNum` | numeric |  | Line number |
| `ServiceObjectRelationId` | nvarchar |  | Service object relation ID |
| `UnitID` | nvarchar |  | Unit ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |

## SMAParameters

Service management parameters

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ServiceOrderActivityType`, `AgreementDefaultActivityType`, `AllowIdenticalItemsAsObjects`, `DefaultProjGroupId`, `DispatchColorHigh`, `DispatchColorLow`, `DispatchColorNormal`, `DispatchDaysAfter`, `DispatchDaysBefore`, `ProjJournalExpense`, `ProjJournalFee`, `ProjJournalHour`, `ProjJournalMaterial`, `ReasonOnCancel`, `ReasonOnExceedTime`, `ServiceLineActivityStage`, `ServiceOrderActivityCategory`, `ServiceOrderActivityPurpose`, `ServiceOrderCreateActivity`, `UnattachedServiceOrder`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AgreementGroupId` | nvarchar |  | Agreement group ID |
| `CalendarId` | nvarchar |  | Calendar ID |
| `Key` | int |  | Key |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CalendarId` | [`WorkCalendarTable`](16-uretim.md#workcalendartable) | matches CalendarId |

# Inventory Management

[← Home](../README.md) · [Türkçe](../../moduller/14-stok.md) · 39 tables

| Table | Description |
|---|---|
| [`InventTrans`](#inventtrans) | Inventory transactions |
| [`InventTransOrigin`](#inventtransorigin) | Origin of an inventory transaction (document and lot ID) |
| [`InventTransPosting`](#inventtransposting) | Ledger postings of inventory transactions |
| [`InventDim`](#inventdim) | Inventory dimensions (site, warehouse, location, batch, serial) |
| [`InventSum`](#inventsum) | On-hand inventory (by item and dimension) |
| [`InventSite`](#inventsite) | Sites |
| [`InventLocation`](#inventlocation) | Warehouses |
| [`InventBatch`](#inventbatch) | Batches |
| [`InventSerial`](#inventserial) | Serial numbers |
| [`InventSettlement`](#inventsettlement) | Inventory closing and value adjustments |
| [`InventClosing`](#inventclosing) | Inventory closing and recalculation runs |
| [`InventPosting`](#inventposting) | Inventory posting accounts |
| [`InventJournalTable`](#inventjournaltable) | Inventory journal header (counting, movement, transfer) |
| [`InventJournalTrans`](#inventjournaltrans) | Inventory journal lines |
| [`InventJournalName`](#inventjournalname) | Inventory journal names |
| [`InventTransferTable`](#inventtransfertable) | Transfer order header |
| [`InventTransferLine`](#inventtransferline) | Transfer order lines |
| [`InventTransferJour`](#inventtransferjour) | Shipment and receipt records of a transfer order |
| [`InventTransferJourLine`](#inventtransferjourline) | Lines of a transfer shipment or receipt |
| [`InventCountGroup`](#inventcountgroup) | Counting groups |
| [`InventBlocking`](#inventblocking) | Inventory blocking records |
| [`InventQuarantineOrder`](#inventquarantineorder) | Quarantine orders |
| [`InventDimCombination`](#inventdimcombination) | Released product variants |
| [`InventParameters`](#inventparameters) | Inventory parameters |
| [`InventValueReport`](#inventvaluereport) | Inventory value report definitions |
| [`InventFiscalLIFOGroup`](#inventfiscallifogroup) | Fiscal LIFO groups |
| [`PdsBatchAttrib`](#pdsbatchattrib) | Batch attributes |
| [`PdsBatchAttributes`](#pdsbatchattributes) | Attributes assigned to batches |
| [`PdsDispositionMaster`](#pdsdispositionmaster) | Batch disposition codes |
| [`CustVendTransportCalendarSetup`](#custvendtransportcalendarsetup) | Transport calendar settings |
| [`InventNonConformanceTable`](#inventnonconformancetable) | Nonconformance records |
| [`InventQualityOrderTable`](#inventqualityordertable) | Quality order header |
| [`InventQualityOrderLine`](#inventqualityorderline) | Tests of a quality order |
| [`InventQualityOrderLineResults`](#inventqualityorderlineresults) | Results of quality tests |
| [`InventTestTable`](#inventtesttable) | Quality tests |
| [`InventTestGroup`](#inventtestgroup) | Test groups |
| [`InventTestGroupMember`](#inventtestgroupmember) | Tests in a test group |
| [`InventTestAssociationTable`](#inventtestassociationtable) | Quality associations (which documents create tests) |
| [`InventTestCorrection`](#inventtestcorrection) | Corrections |

## InventTrans

Inventory transactions

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ActivityNumber` | nvarchar |  | Activity number |
| `CostAmountAdjustment` | numeric |  | Cost amount adjustment |
| `CostAmountOperations` | numeric |  | Cost amount operations |
| `CostAmountPhysical` | numeric |  | Cost amount physical |
| `CostAmountPosted` | numeric |  | Cost amount posted |
| `CostAmountSettled` | numeric |  | Cost amount settled |
| `CostAmountStd` | numeric |  | Cost amount standard |
| `CurrencyCode` | nvarchar |  | Currency code |
| `DateClosed` | datetime |  | Date closed |
| `DateExpected` | datetime |  | Date expected |
| `DateFinancial` | datetime |  | Date financial |
| `DateInvent` | datetime |  | Date inventory |
| `DatePhysical` | datetime |  | Date physical |
| `DateStatus` | datetime |  | Date status |
| `InterCompanyInventDimTransferred` | int |  | Intercompany inventory dim transferred |
| `inventDimFixed` | int |  | Inventory dim fixed |
| `inventDimId` | nvarchar |  | Inventory dimension ID |
| `InventTransOrigin` | bigint |  | Inventory transaction origin |
| `InvoiceId` | nvarchar |  | Invoice ID |
| `InvoiceReturned` | int |  | Invoice returned |
| `ItemId` | nvarchar |  | Item number |
| `MarkingRefInventTransOrigin` | bigint |  | Marking reference inventory transaction origin |
| `PackingSlipId` | nvarchar |  | Packing slip ID |
| `PackingSlipReturned` | int |  | Packing slip returned |
| `PdsCWQty` | numeric |  | Catch weight quantity |
| `PdsCWSettled` | numeric |  | Catch weight settled |
| `PickingRouteID` | nvarchar |  | Picking route ID |
| `ProjAdjustRefId` | nvarchar |  | Project adjust reference ID |
| `ProjCategoryId` | nvarchar |  | Project category ID |
| `ProjId` | nvarchar |  | Project ID |
| `Qty` | numeric |  | Quantity |
| `QtySettled` | numeric |  | Quantity settled |
| `ReturnInventTransOrigin` | bigint |  | Return inventory transaction origin |
| `RevenueAmountPhysical` | numeric |  | Revenue amount physical |
| `ShippingDateConfirmed` | datetime |  | Shipping date confirmed |
| `ShippingDateRequested` | datetime |  | Shipping date requested |
| `StatusIssue` | int |  | Issue status (0 none (receipt), 1 sold, 2 deducted, 3 picked, 4 reserved physical, 5 reserved ordered, 6 on order, 7 quotation issue) * |
| `StatusReceipt` | int |  | Receipt status (0 none (issue), 1 purchased, 2 received, 3 registered, 4 arrived, 5 ordered, 6 quotation receipt) * |
| `TaxAmountPhysical` | numeric |  | Tax amount physical |
| `TimeExpected` | int |  | Time expected |
| `TransChildRefId` | nvarchar |  | Transaction child reference ID |
| `TransChildType` | int |  | Transaction child type |
| `ValueOpen` | int |  | Value open |
| `Voucher` | nvarchar |  | Voucher number |
| `VoucherPhysical` | nvarchar |  | Voucher physical |
| `NonFinancialTransferInventClosing` | bigint |  | Non financial transfer inventory closing |
| `LoadId` | nvarchar |  | Load ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `inventDimId` | [`InventDim`](#inventdim) | matches inventDimId |
| `InventTransOrigin` | [`InventTransOrigin`](#inventtransorigin) | matches RecId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `ProjCategoryId` | [`ProjCategory`](18-proje.md#projcategory) | matches CategoryId |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | matches ProjId |
| `LoadId` | [`WHSLoadTable`](15-depo.md#whsloadtable) | matches LoadId |

## InventTransOrigin

Origin of an inventory transaction (document and lot ID)

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `InventTransId` | nvarchar |  | Lot ID (link to inventory transactions) |
| `ItemId` | nvarchar |  | Item number |
| `ItemInventDimId` | nvarchar |  | Default dimensions of the item |
| `Party` | bigint |  | Party (person or organization record) |
| `ReferenceCategory` | int |  | Reference category (0 sales order, 2 production, 3 purchase order, 4 inventory transaction, 5 inventory adjustment, 6 transfer journal, 7 weighted average closing, 8 production line, 9 BOM line, 10 BOM, 12 project, 13 counting, 15 quarantine order, 20 fixed assets, 21 transfer order shipment) |
| `ReferenceId` | nvarchar |  | Reference number of the source document |
| `IsExcludedFromInventoryValue` | int |  | Is excluded from inventory value? |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `Party` | [`DirPartyTable`](22-kurulus-adres.md#dirpartytable) | matches RecId |

## InventTransPosting

Ledger postings of inventory transactions

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `InventTransPostingType`, `IsPosted`, `PostingTypeOffset`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `InventTransOrigin` | bigint |  | Inventory transaction origin |
| `ItemId` | nvarchar |  | Item number |
| `LedgerDimension` | bigint |  | Account and dimension combination (LedgerDimension) |
| `OffsetLedgerDimension` | bigint |  | Offset account |
| `PostingType` | int |  | Posting type |
| `ProjId` | nvarchar |  | Project ID |
| `TransBeginTime` | datetime |  | Transaction begin time |
| `TransDate` | datetime |  | Transaction date |
| `Voucher` | nvarchar |  | Voucher number |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `InventTransOrigin` | [`InventTransOrigin`](#inventtransorigin) | matches RecId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |
| `OffsetLedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | matches ProjId |

## InventDim

Inventory dimensions (site, warehouse, location, batch, serial)

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `configId` | nvarchar |  | Config ID |
| `inventBatchId` | nvarchar |  | Batch ID |
| `InventColorId` | nvarchar |  | Color ID |
| `inventDimId` | nvarchar |  | Inventory dimension ID |
| `InventLocationId` | nvarchar |  | Warehouse ID |
| `inventSerialId` | nvarchar |  | Serial number ID |
| `InventSiteId` | nvarchar |  | Site ID |
| `InventSizeId` | nvarchar |  | Size ID |
| `InventStatusId` | nvarchar |  | Inventory status ID |
| `InventStyleId` | nvarchar |  | Style ID |
| `InventVersionId` | nvarchar |  | Inventory version ID |
| `LicensePlateId` | nvarchar |  | License plate ID |
| `wMSLocationId` | nvarchar |  | Location ID |
| `SHA1HashHex` | nvarchar |  | SHA-1 hash of the dimension combination |
| `InventDimension1` | nvarchar |  | Flexible inventory dimension 1 |
| `InventDimension2` | nvarchar |  | Flexible inventory dimension 2 |
| `InventDimension3` | nvarchar |  | Flexible inventory dimension 3 |
| `InventDimension4` | nvarchar |  | Flexible inventory dimension 4 |
| `InventDimension5` | nvarchar |  | Flexible inventory dimension 5 |
| `InventDimension6` | nvarchar |  | Flexible inventory dimension 6 |
| `InventDimension7` | nvarchar |  | Flexible inventory dimension 7 |
| `InventDimension8` | nvarchar |  | Flexible inventory dimension 8 |
| `InventDimension9` | datetime |  | Flexible inventory dimension 9 (date and time) |
| `InventDimension10` | numeric |  | Flexible inventory dimension 10 (number) |
| `InventDimension11` | nvarchar |  | Flexible inventory dimension 11 |
| `InventDimension12` | nvarchar |  | Flexible inventory dimension 12 |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `inventBatchId` | [`InventBatch`](#inventbatch) | matches inventBatchId |
| `InventLocationId` | [`InventLocation`](#inventlocation) | matches InventLocationId |
| `inventSerialId` | [`InventSerial`](#inventserial) | matches InventSerialId |
| `InventSiteId` | [`InventSite`](#inventsite) | matches SiteId |
| `LicensePlateId` | [`WHSLicensePlate`](15-depo.md#whslicenseplate) | matches LicensePlateId |
| `wMSLocationId` | [`WMSLocation`](15-depo.md#wmslocation) | matches wMSLocationId |

## InventSum

On-hand inventory (by item and dimension)

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Arrived` | numeric |  | Arrived |
| `AvailOrdered` | numeric |  | Avail ordered |
| `AvailPhysical` | numeric |  | Avail physical |
| `Closed` | int |  | Closed (date or flag) |
| `ClosedQty` | int |  | Closed (all quantities settled) |
| `Deducted` | numeric |  | Deducted |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `ItemId` | nvarchar |  | Item number |
| `LastUpdDateExpected` | datetime |  | Last updated date expected |
| `LastUpdDatePhysical` | datetime |  | Last updated date physical |
| `OnOrder` | numeric |  | On order |
| `Ordered` | numeric |  | Ordered |
| `PdsCWArrived` | numeric |  | Catch weight arrived |
| `PdsCWAvailOrdered` | numeric |  | Catch weight avail ordered |
| `PdsCWAvailPhysical` | numeric |  | Catch weight avail physical |
| `PdsCWDeducted` | numeric |  | Catch weight deducted |
| `PdsCWOnOrder` | numeric |  | Catch weight on order |
| `PdsCWOrdered` | numeric |  | Catch weight ordered |
| `PdsCWPhysicalInvent` | numeric |  | Catch weight physical inventory |
| `PdsCWPicked` | numeric |  | Catch weight picked |
| `PdsCWPostedQty` | numeric |  | Catch weight posted quantity |
| `PdsCWQuotationIssue` | numeric |  | Catch weight quotation issue |
| `PdsCWQuotationReceipt` | numeric |  | Catch weight quotation receipt |
| `PdsCWReceived` | numeric |  | Catch weight received |
| `PdsCWRegistered` | numeric |  | Catch weight registered |
| `PdsCWReservOrdered` | numeric |  | Catch weight reserved ordered |
| `PdsCWReservPhysical` | numeric |  | Catch weight reserved physical |
| `PhysicalInvent` | numeric |  | Physical inventory |
| `PhysicalValue` | numeric |  | Physical value |
| `Picked` | numeric |  | Picked |
| `PostedQty` | numeric |  | Posted quantity |
| `PostedValue` | numeric |  | Posted value |
| `QuotationIssue` | numeric |  | Quotation issue |
| `QuotationReceipt` | numeric |  | Quotation receipt |
| `Received` | numeric |  | Received |
| `Registered` | numeric |  | Registered |
| `ReservOrdered` | numeric |  | Reserved ordered |
| `ReservPhysical` | numeric |  | Reserved physical |
| `IsExcludedFromInventoryValue` | int |  | Is excluded from inventory value? |
| `configId` | nvarchar |  | Config ID |
| `InventBatchId` | nvarchar |  | Batch ID |
| `InventColorId` | nvarchar |  | Color ID |
| `InventLocationId` | nvarchar |  | Warehouse ID |
| `InventSerialId` | nvarchar |  | Serial number ID |
| `InventSiteId` | nvarchar |  | Site ID |
| `InventSizeId` | nvarchar |  | Size ID |
| `InventStatusId` | nvarchar |  | Inventory status ID |
| `InventStyleId` | nvarchar |  | Style ID |
| `InventVersionId` | nvarchar |  | Inventory version ID |
| `LicensePlateId` | nvarchar |  | License plate ID |
| `wMSLocationId` | nvarchar |  | Location ID |
| `InventDimension1` | nvarchar |  | Flexible inventory dimension 1 |
| `InventDimension2` | nvarchar |  | Flexible inventory dimension 2 |
| `InventDimension3` | nvarchar |  | Flexible inventory dimension 3 |
| `InventDimension4` | nvarchar |  | Flexible inventory dimension 4 |
| `InventDimension5` | nvarchar |  | Flexible inventory dimension 5 |
| `InventDimension6` | nvarchar |  | Flexible inventory dimension 6 |
| `InventDimension7` | nvarchar |  | Flexible inventory dimension 7 |
| `InventDimension8` | nvarchar |  | Flexible inventory dimension 8 |
| `InventDimension9` | datetime |  | Flexible inventory dimension 9 (date and time) |
| `InventDimension10` | numeric |  | Flexible inventory dimension 10 (number) |
| `InventDimension11` | nvarchar |  | Flexible inventory dimension 11 |
| `InventDimension12` | nvarchar |  | Flexible inventory dimension 12 |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `InventDimId` | [`InventDim`](#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |

## InventSite

Sites

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `TaxBranchRefRecId`, `IsReceivingWarehouseOverrideAllowed`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DefaultInventStatusId` | nvarchar |  | Default inventory status ID |
| `Name` | nvarchar |  | Name |
| `OrderEntryDeadlineGroupId` | nvarchar |  | Order entry deadline group ID |
| `SiteId` | nvarchar |  | Site ID |
| `Timezone` | int |  | Timezone |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |

## InventLocation

Warehouses

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `RetailInventNegFinancial`, `RetailInventNegPhysical`, `RetailWeightEx1`, `RetailWMSLocationIdDefaultReturn`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AllowLaborStandards` | int |  | Allow labor standards |
| `AllowMarkingReservationRemoval` | int |  | Allow removal of marking and reservation |
| `BranchNumber` | nvarchar |  | Branch number |
| `ConsolidateShipAtRTW` | int |  | Consolidate shipments at release to warehouse |
| `CycleCountAllowPalletMove` | int |  | Allow pallet moves during cycle counting |
| `DecrementLoadLine` | int |  | Decrease the load line when picking short |
| `DefaultKanbanFinishedGoodsLocation` | nvarchar |  | Default kanban finished goods location |
| `DefaultProductionFinishGoodsLocation` | nvarchar |  | Default production finished goods location |
| `DefaultShipMaintenanceLoc` | nvarchar |  | Default shipping maintenance location |
| `DefaultStatusId` | nvarchar |  | Default status ID |
| `FSHStore` | int |  | Store warehouse |
| `InventLocationId` | nvarchar |  | Warehouse ID |
| `InventLocationIdQuarantine` | nvarchar |  | Quarantine warehouse |
| `InventLocationIdReqMain` | nvarchar |  | Warehouse ID requirement main |
| `InventLocationIdTransit` | nvarchar |  | Warehouse ID transit |
| `InventLocationLevel` | int |  | Level of the warehouse in refilling |
| `InventLocationType` | int |  | Warehouse type (default, quarantine, transit) |
| `InventSiteId` | nvarchar |  | Site ID |
| `Manual` | int |  | Manual |
| `Name` | nvarchar |  | Name |
| `PrintBOLBeforeShipConfirm` | int |  | Print the bill of lading before ship confirmation |
| `ProdReserveOnlyWhse` | int |  | Reserve production at warehouse level only |
| `RBODefaultWMSLocationId` | nvarchar |  | Default location for the store |
| `RemoveInventBlockingOnStatusChange` | int |  | Remove inventory blocking on status change |
| `ReqCalendarId` | nvarchar |  | Planning calendar |
| `ReqRefill` | int |  | Refill from the main warehouse |
| `ReserveAtLoadPost` | int |  | Reserve when the load is posted |
| `UniqueCheckDigits` | int |  | Unique check digits for locations |
| `VendAccount` | nvarchar |  | Vendor account |
| `WHSEnabled` | int |  | Is advanced warehouse management enabled? |
| `WHSRawMaterialPolicy` | int |  | Raw material picking policy |
| `WMSAisleNameActive` | int |  | Include the aisle in the location name |
| `WMSLevelFormat` | nvarchar |  | Level number format |
| `WMSLevelNameActive` | int |  | Include the level in the location name |
| `WMSlocationIdDefaultIssue` | nvarchar |  | Location ID default issue |
| `WMSLocationIdDefaultReceipt` | nvarchar |  | Location ID default receipt |
| `WMSPositionFormat` | nvarchar |  | Bin number format |
| `WMSPositionNameActive` | int |  | Include the bin in the location name |
| `WMSRackFormat` | nvarchar |  | Rack number format |
| `WMSRackNameActive` | int |  | Include the rack in the location name |
| `WarehouseAutoReleaseReservation` | int |  | Release reservations to the warehouse automatically |
| `DefaultProductionInputLocation` | nvarchar |  | Default production input location |
| `DefaultReturnCreditOnlyLocation` | nvarchar |  | Default location for credit-only returns |
| `DefaultContainerTypeCode` | nvarchar |  | Default container type code |
| `ReleaseToWarehouseRule` | int |  | Release to warehouse rule |
| `WorkProcessingPolicyName` | nvarchar |  | Work processing policy name |
| `AutoUpdateShipment` | int |  | Update the shipment automatically |
| `DefaultQualityMaintenanceLocation` | nvarchar |  | Default quality maintenance location |
| `EnableQualityManagement` | int |  | Quality management enabled |
| `RejectOrderFulfillment` | nvarchar |  | The store can reject order fulfillment |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `InventSiteId` | [`InventSite`](#inventsite) | matches SiteId |
| `VendAccount` | [`VendTable`](05-satici.md#vendtable) | matches AccountNum |

## InventBatch

Batches

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `description` | nvarchar |  | Description |
| `expDate` | datetime |  | Expense date |
| `inventBatchId` | nvarchar |  | Batch ID |
| `itemId` | nvarchar |  | Item number |
| `PdsBestBeforeDate` | datetime |  | Best before date |
| `PdsCountryOfOrigin1` | nvarchar |  | Country of origin 1 |
| `PdsCountryOfOrigin2` | nvarchar |  | Country of origin 2 |
| `PdsDispositionCode` | nvarchar |  | Disposition code |
| `PdsFinishedGoodsDateTested` | datetime |  | Finished goods date tested |
| `PDSInheritBatchAttrib` | int |  | Inherit batch attribute |
| `PDSInheritedShelfLife` | int |  | Inherited shelf life |
| `PdsSameLot` | int |  | Same lot |
| `PdsShelfAdviceDate` | datetime |  | Shelf advice date |
| `PdsUseVendBatchDate` | int |  | Use vendor batch date |
| `PdsUseVendBatchExp` | int |  | Use vendor batch expense |
| `PdsVendBatchDate` | datetime |  | Vendor batch date |
| `PdsVendBatchId` | nvarchar |  | Vendor batch ID |
| `PdsVendExpiryDate` | datetime |  | Vendor expiry date |
| `prodDate` | datetime |  | Production date |
| `ManufacturerId` | bigint |  | Manufacturer ID |
| `OriginManufacturerId` | bigint |  | Origin manufacturer ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## InventSerial

Serial numbers

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `InventSerialId` | nvarchar |  | Serial number ID |
| `ItemId` | nvarchar |  | Item number |
| `ProdDate` | datetime |  | Production date |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |

## InventSettlement

Inventory closing and value adjustments

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `BalanceSheetLedgerDimension`, `BalanceSheetPosting`, `OperationsLedgerDimension`, `OperationsPosting`, `SettleModel`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Cancelled` | int |  | Cancelled |
| `CostAmountAdjustment` | numeric |  | Cost amount adjustment |
| `CostAmountSettled` | numeric |  | Cost amount settled |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `InventTransId` | nvarchar |  | Lot ID (link to inventory transactions) |
| `ItemGroupId` | nvarchar |  | Item group ID |
| `ItemId` | nvarchar |  | Item number |
| `PdsCWSettled` | numeric |  | Catch weight settled |
| `Posted` | int |  | Posted |
| `QtySettled` | numeric |  | Quantity settled |
| `SettleTransId` | nvarchar |  | Settlement ID |
| `SettleType` | int |  | Settle type |
| `TransBeginTime` | datetime |  | Transaction begin time |
| `TransDate` | datetime |  | Transaction date |
| `TransRecId` | bigint |  | Transaction record reference |
| `Voucher` | nvarchar |  | Voucher number |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `ItemGroupId` | [`InventItemGroup`](13-urun.md#inventitemgroup) | matches ItemGroupId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |

## InventClosing

Inventory closing and recalculation runs

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `AdjustmentSpec`, `CancelClosingRefRecId`, `Cancellation`, `CancelRecalculation`, `End`, `Executed`, `HelpersCreated`, `InventCostStatus`, `LedgerCorrection`, `MaxIterations`, `MinTransferValue`, `NextRunNum`, `NumOfIteration`, `ProdJournal`, `RunNum`, `RunRecalculation`, `Start`, `StopRunning`, `LedgerPostingBatch`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Active` | int |  | Active |
| `AdjustmentType` | int |  | Adjustment type |
| `BOMLevel` | int |  | BOM level |
| `Ledger` | int |  | Ledger |
| `Notes` | nvarchar |  | Notes |
| `PeriodCode` | nvarchar |  | Period code |
| `TransDate` | datetime |  | Transaction date |
| `Voucher` | nvarchar |  | Voucher number |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## InventPosting

Inventory posting accounts

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `CategoryRelation`, `CostCode`, `CostRelation`, `CustVendCode`, `InventAccountType`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CustVendRelation` | nvarchar |  | Customer vendor relation |
| `ItemCode` | int |  | Item code |
| `ItemRelation` | nvarchar |  | Item relation |
| `LedgerDimension` | bigint |  | Account and dimension combination (LedgerDimension) |
| `TaxGroupId` | nvarchar |  | Tax group ID |
| `SHA256Hash` | nvarchar |  | SHA-256 hash used to find the record quickly |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |
| `TaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |

## InventJournalTable

Inventory journal header (counting, movement, transfer)

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `FSHReplenishmentRef`, `JournalIdOrignal`, `RetailReplenishmentType`, `IsRetailCommitted`, `JournalOriginType`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BlockUserGroupId` | nvarchar |  | Block user group ID |
| `BlockUserId` | nvarchar |  | Block user ID |
| `DeletePostedLines` | int |  | Delete posted lines |
| `Description` | nvarchar |  | Description |
| `DetailSummary` | int |  | Detail summary |
| `InventDimFixed` | int |  | Inventory dim fixed |
| `InventLocationId` | nvarchar |  | Warehouse ID |
| `InventSiteId` | nvarchar |  | Site ID |
| `JournalId` | nvarchar |  | Journal ID |
| `JournalNameId` | nvarchar |  | Journal name ID |
| `JournalType` | int |  | Journal type |
| `LedgerDimension` | bigint |  | Account and dimension combination (LedgerDimension) |
| `NumOfLines` | int |  | Number of lines |
| `Posted` | int |  | Posted |
| `PostedDateTime` | datetime |  | Posted date time |
| `PostedUserId` | nvarchar |  | Posted user ID |
| `Reservation` | int |  | Reservation |
| `RetailRetailStatusType` | int |  | Retail retail status type |
| `SessionId` | int |  | Session ID |
| `SessionLoginDateTime` | datetime |  | Session login date time |
| `Source` | nvarchar |  | Source |
| `SystemBlocked` | int |  | System blocked |
| `VoucherChange` | int |  | Voucher change |
| `VoucherDraw` | int |  | Voucher draw |
| `VoucherNumberSequenceTable` | bigint |  | Voucher number sequence table |
| `Worker` | bigint |  | Worker |
| `CountingStatusRegistrationPolicy` | int |  | Counting status registration policy |
| `WorkflowApprovalStatus` | int |  | Workflow approval status |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `InventLocationId` | [`InventLocation`](#inventlocation) | matches InventLocationId |
| `InventSiteId` | [`InventSite`](#inventsite) | matches SiteId |
| `JournalNameId` | [`InventJournalName`](#inventjournalname) | matches JournalNameId |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |

## InventJournalTrans

Inventory journal lines

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `AssetTransType`, `BOMLine`, `InventTransIdFather`, `PdsCopyBatchAttrib`, `PdsCWInventOnHand`, `PdsCWInventQtyCounted`, `ProjUnitID`, `RetailInfocodeIdEx2`, `RetailInformationSubcodeIdEx2`, `CountingReasonCode`, `UnitQty`, `EntAssetWorkOrderLine`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ActivityNumber` | nvarchar |  | Activity number |
| `AssetBookId` | nvarchar |  | Asset book ID |
| `AssetId` | nvarchar |  | Asset ID |
| `CostAmount` | numeric |  | Cost amount |
| `CostMarkup` | numeric |  | Cost markup |
| `CostPrice` | numeric |  | Cost price |
| `Counted` | numeric |  | Counted quantity |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `InventOnHand` | numeric |  | On-hand quantity |
| `InventRefId` | nvarchar |  | Inventory reference ID |
| `InventRefTransId` | nvarchar |  | Reference lot ID |
| `InventRefType` | int |  | Inventory reference type |
| `InventTransId` | nvarchar |  | Lot ID (link to inventory transactions) |
| `InventTransIdReturn` | nvarchar |  | Lot ID return |
| `ItemId` | nvarchar |  | Item number |
| `JournalId` | nvarchar |  | Journal ID |
| `JournalType` | int |  | Journal type |
| `LedgerDimension` | bigint |  | Account and dimension combination (LedgerDimension) |
| `LineNum` | numeric |  | Line number |
| `PdsCWQty` | numeric |  | Catch weight quantity |
| `PriceUnit` | numeric |  | Price unit |
| `ProfitSet` | int |  | Profit set |
| `ProjCategoryId` | nvarchar |  | Project category ID |
| `ProjId` | nvarchar |  | Project ID |
| `ProjLinePropertyId` | nvarchar |  | Project line property ID |
| `ProjSalesCurrencyId` | nvarchar |  | Project sales currency ID |
| `ProjSalesPrice` | numeric |  | Project sales price |
| `ProjTaxGroupId` | nvarchar |  | Project tax group ID |
| `ProjTaxItemGroupId` | nvarchar |  | Project tax item group ID |
| `ProjTransId` | nvarchar |  | Project transaction ID |
| `Qty` | numeric |  | Quantity |
| `ReasonRefRecId` | bigint |  | Reason record reference |
| `ReleaseDate` | datetime |  | Release date |
| `ReqPOId` | nvarchar |  | Requirement PO ID |
| `SalesAmount` | numeric |  | Sales amount |
| `ToInventDimId` | nvarchar |  | To inventory dim ID |
| `ToInventTransId` | nvarchar |  | To lot ID |
| `TransDate` | datetime |  | Transaction date |
| `Voucher` | nvarchar |  | Voucher number |
| `Worker` | bigint |  | Worker |
| `Unit` | nvarchar |  | Unit |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AssetBookId` | [`AssetBookTable`](08-duran-varlik.md#assetbooktable) | matches BookId |
| `AssetId` | [`AssetTable`](08-duran-varlik.md#assettable) | matches AssetId |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `InventDimId` | [`InventDim`](#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `JournalId` | [`InventJournalTable`](#inventjournaltable) | matches JournalId |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |
| `ProjCategoryId` | [`ProjCategory`](18-proje.md#projcategory) | matches CategoryId |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | matches ProjId |
| `ProjLinePropertyId` | [`ProjLineProperty`](18-proje.md#projlineproperty) | matches LinePropertyId |
| `ProjTaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `ProjTaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |
| `ToInventDimId` | [`InventDim`](#inventdim) | matches inventDimId |

## InventJournalName

Inventory journal names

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
| `LedgerDimension` | bigint |  | Account and dimension combination (LedgerDimension) |
| `Reservation` | int |  | Reservation |
| `VoucherChange` | int |  | Voucher change |
| `VoucherDraw` | int |  | Voucher draw |
| `VoucherNumberSequenceTable` | bigint |  | Voucher number sequence table |
| `CountingStatusRegistrationPolicy` | int |  | Counting status registration policy |
| `WorkflowApproval` | int |  | Workflow approval |
| `Configuration` | nvarchar |  | Configuration |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |

## InventTransferTable

Transfer order header

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ATPApplyDemandTimeFence` | int |  | ATP delayed demand offset in days |
| `ATPApplySupplyTimeFence` | int |  | ATP delayed supply offset in days |
| `ATPBackwardDemandTimeFence` | int |  | ATP backward demand time fence in days |
| `ATPBackwardSupplyTimeFence` | int |  | ATP backward supply time fence in days |
| `ATPInclPlannedOrders` | int |  | Include planned orders in ATP |
| `ATPTimeFence` | int |  | Available-to-promise (ATP) time fence in days |
| `AutoReservation` | int |  | Auto reservation |
| `DeliveryDateControlType` | int |  | Delivery date control type |
| `DlvModeId` | nvarchar |  | Mode of delivery ID |
| `DlvTermId` | nvarchar |  | Delivery terms ID |
| `FreightSlipType` | int |  | Freight slip type |
| `FreightZoneId` | nvarchar |  | Freight zone ID |
| `FromAddressName` | nvarchar |  | From address name |
| `FromContactPerson` | bigint |  | From contact person |
| `FromPostalAddress` | bigint |  | From postal address |
| `InventLocationIdFrom` | nvarchar |  | Warehouse ID from |
| `InventLocationIdTo` | nvarchar |  | Warehouse ID to |
| `InventLocationIdTransit` | nvarchar |  | Warehouse ID transit |
| `PdsOverrideFEFO` | int |  | Override FEFO |
| `Port` | nvarchar |  | Port |
| `ReceiveDate` | datetime |  | Receive date |
| `RetailReplenishRefRecId` | bigint |  | Retail replenish record reference |
| `RetailReplenishRefTableId` | int |  | Retail replenish reference table ID |
| `RetailRetailStatusType` | int |  | Retail retail status type |
| `ShipDate` | datetime |  | Ship date |
| `StatProcId` | nvarchar |  | Statistics process ID |
| `ToAddressName` | nvarchar |  | To address name |
| `ToContactPerson` | bigint |  | To contact person |
| `ToPostalAddress` | bigint |  | To postal address |
| `TransactionCode` | nvarchar |  | Transaction code |
| `TransferId` | nvarchar |  | Transfer ID |
| `TransferStatus` | int |  | Transfer status (0 created, 1 shipped, 2 received) |
| `Transport` | nvarchar |  | Transport |
| `TransportationDocument` | bigint |  | Transportation document |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DlvModeId` | [`DlvMode`](09-satis.md#dlvmode) | matches Code |
| `DlvTermId` | [`DlvTerm`](09-satis.md#dlvterm) | matches Code |
| `InventLocationIdFrom` | [`InventLocation`](#inventlocation) | matches InventLocationId |
| `InventLocationIdTo` | [`InventLocation`](#inventlocation) | matches InventLocationId |
| `InventLocationIdTransit` | [`InventLocation`](#inventlocation) | matches InventLocationId |

## InventTransferLine

Transfer order lines

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `CombinedTransferOrderLineDelivery`, `HHTHandheldUserId`, `HHTTransDate`, `HHTTransTime`, `InventTransIdScrap`, `PdsCWQtyReceiveNow`, `PdsCWQtyRemainReceive`, `PdsCWQtyRemainShip`, `PdsCWQtyShipNow`, `PdsCWQtyTransfer`, `RetailAreaId`, `RetailInfocodeIdEx2`, `RetailInformationSubcodeIdEx2`, `DimensionDefaultShipFrom`, `DimensionDefaultShipTo`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AmountValue` | numeric |  | Amount value |
| `ATPApplyDemandTimeFence` | int |  | ATP delayed demand offset in days |
| `ATPApplySupplyTimeFence` | int |  | ATP delayed supply offset in days |
| `ATPBackwardDemandTimeFence` | int |  | ATP backward demand time fence in days |
| `ATPBackwardSupplyTimeFence` | int |  | ATP backward supply time fence in days |
| `ATPInclPlannedOrders` | int |  | Include planned orders in ATP |
| `ATPTimeFence` | int |  | Available-to-promise (ATP) time fence in days |
| `AutoReservation` | int |  | Auto reservation |
| `DeliveryDateControlType` | int |  | Delivery date control type |
| `IntrastatCommodity` | bigint |  | Intrastat commodity code record |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `InventTransId` | nvarchar |  | Lot ID (link to inventory transactions) |
| `InventTransIdReceive` | nvarchar |  | Receipt lot ID |
| `InventTransIdTransitFrom` | nvarchar |  | Transit issue lot ID |
| `InventTransIdTransitTo` | nvarchar |  | Transit receipt lot ID |
| `ItemId` | nvarchar |  | Item number |
| `LineNum` | numeric |  | Line number |
| `OrigCountryRegionId` | nvarchar |  | Original country/region ID |
| `OrigCountyId` | nvarchar |  | Original county ID |
| `OrigStateId` | nvarchar |  | Original state ID |
| `OverDeliveryPct` | numeric |  | Over delivery percent |
| `PdsCWQtyReceived` | numeric |  | Catch weight quantity received |
| `PdsCWQtyScrapped` | numeric |  | Catch weight quantity scrapped |
| `PdsCWQtyShipped` | numeric |  | Catch weight quantity shipped |
| `PdsOverrideFEFO` | int |  | Override FEFO |
| `Port` | nvarchar |  | Port |
| `QtyReceived` | numeric |  | Quantity received |
| `QtyReceiveNow` | numeric |  | Quantity to receive now |
| `QtyRemainReceive` | numeric |  | Quantity remaining to receive |
| `QtyRemainShip` | numeric |  | Quantity remaining to ship |
| `QtyScrapped` | numeric |  | Quantity scrapped |
| `QtyShipNow` | numeric |  | Quantity to ship now |
| `QtyShipped` | numeric |  | Quantity shipped |
| `QtyTransfer` | numeric |  | Quantity transfer |
| `ReceiveDate` | datetime |  | Receive date |
| `RemainStatus` | int |  | Remaining status |
| `RetailReplenishRefRecId` | bigint |  | Retail replenish record reference |
| `RetailReplenishRefTableId` | int |  | Retail replenish reference table ID |
| `ShipDate` | datetime |  | Ship date |
| `StatisticalValue` | numeric |  | Statistical value |
| `StatProcId` | nvarchar |  | Statistics process ID |
| `TransactionCode` | nvarchar |  | Transaction code |
| `TransferId` | nvarchar |  | Transfer ID |
| `Transport` | nvarchar |  | Transport |
| `UnderDeliveryPct` | numeric |  | Under delivery percent |
| `UnitId` | nvarchar |  | Unit ID |
| `Intracode` | nvarchar |  | Intra-EU commodity code |
| `NetAmount` | numeric |  | Net amount |
| `UnitPrice` | numeric |  | Unit price |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `InventDimId` | [`InventDim`](#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `OrigCountryRegionId` | [`LogisticsAddressCountryRegion`](22-kurulus-adres.md#logisticsaddresscountryregion) | matches CountryRegionId |
| `TransferId` | [`InventTransferTable`](#inventtransfertable) | matches TransferId |

## InventTransferJour

Shipment and receipt records of a transfer order

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `AutoReceiveQty`, `UpdatedByWorker`, `UpdateType`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DlvModeId` | nvarchar |  | Mode of delivery ID |
| `DlvTermId` | nvarchar |  | Delivery terms ID |
| `FreightSlipType` | int |  | Freight slip type |
| `FreightZoneId` | nvarchar |  | Freight zone ID |
| `FromAddressName` | nvarchar |  | From address name |
| `FromContactPerson` | bigint |  | From contact person |
| `FromPostalAddress` | bigint |  | From postal address |
| `IntrastatDispatch` | nvarchar |  | Intrastat dispatch number |
| `InventLocationIdFrom` | nvarchar |  | Warehouse ID from |
| `InventLocationIdTo` | nvarchar |  | Warehouse ID to |
| `InventLocationIdTransit` | nvarchar |  | Warehouse ID transit |
| `ToAddressName` | nvarchar |  | To address name |
| `ToContactPerson` | bigint |  | To contact person |
| `ToPostalAddress` | bigint |  | To postal address |
| `TrackingId` | nvarchar |  | Tracking ID |
| `TransDate` | datetime |  | Transaction date |
| `TransferId` | nvarchar |  | Transfer ID |
| `VoucherId` | nvarchar |  | Voucher ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DlvModeId` | [`DlvMode`](09-satis.md#dlvmode) | matches Code |
| `DlvTermId` | [`DlvTerm`](09-satis.md#dlvterm) | matches Code |
| `InventLocationIdFrom` | [`InventLocation`](#inventlocation) | matches InventLocationId |
| `InventLocationIdTo` | [`InventLocation`](#inventlocation) | matches InventLocationId |
| `InventLocationIdTransit` | [`InventLocation`](#inventlocation) | matches InventLocationId |
| `TransferId` | [`InventTransferTable`](#inventtransfertable) | matches TransferId |

## InventTransferJourLine

Lines of a transfer shipment or receipt

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `InventTransIdTransit`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AmountValue` | numeric |  | Amount value |
| `IntrastatCommodity` | bigint |  | Intrastat commodity code record |
| `IntrastatDispatch` | nvarchar |  | Intrastat dispatch number |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `InventTransId` | nvarchar |  | Lot ID (link to inventory transactions) |
| `ItemId` | nvarchar |  | Item number |
| `LineNum` | numeric |  | Line number |
| `OrigCountryRegionId` | nvarchar |  | Original country/region ID |
| `OrigCountyId` | nvarchar |  | Original county ID |
| `OrigStateId` | nvarchar |  | Original state ID |
| `PdsCWQtyReceived` | numeric |  | Catch weight quantity received |
| `PdsCWQtyScrapped` | numeric |  | Catch weight quantity scrapped |
| `PdsCWQtyShipped` | numeric |  | Catch weight quantity shipped |
| `Port` | nvarchar |  | Port |
| `QtyReceived` | numeric |  | Quantity received |
| `QtyScrapped` | numeric |  | Quantity scrapped |
| `QtyShipped` | numeric |  | Quantity shipped |
| `StatisticalValue` | numeric |  | Statistical value |
| `StatProcId` | nvarchar |  | Statistics process ID |
| `TransactionCode` | nvarchar |  | Transaction code |
| `TransDate` | datetime |  | Transaction date |
| `TransferId` | nvarchar |  | Transfer ID |
| `Transport` | nvarchar |  | Transport |
| `UnitId` | nvarchar |  | Unit ID |
| `VoucherId` | nvarchar |  | Voucher ID |
| `ParmId` | nvarchar |  | Parm ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `InventDimId` | [`InventDim`](#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `OrigCountryRegionId` | [`LogisticsAddressCountryRegion`](22-kurulus-adres.md#logisticsaddresscountryregion) | matches CountryRegionId |
| `TransferId` | [`InventTransferTable`](#inventtransfertable) | matches TransferId |

## InventCountGroup

Counting groups

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `CountCode`, `CountPeriod`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CountGroupId` | nvarchar |  | Count group ID |
| `Name` | nvarchar |  | Name |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## InventBlocking

Inventory blocking records

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `BlockingType`, `ExpectedReceiptDate`, `ExpectReceipt`, `InventTransIdIssue`, `InventTransIdReceipt`, `SkipUnreservation`, `SkipRereservation`, `OnlyUnreservePhysicalReserved`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `ItemId` | nvarchar |  | Item number |
| `PdsCWQty` | numeric |  | Catch weight quantity |
| `Qty` | numeric |  | Quantity |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `InventDimId` | [`InventDim`](#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |

## InventQuarantineOrder

Quarantine orders

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `InventDimIdQuarantine`, `PdsCWRemainQty`, `QuarantineDate`, `QuarantineId`, `RemainQty`, `QuantityThatHasSplitIntoOtherQuarantineOrders`, `PdsCWQuantityThatHasSplitIntoOtherQuarantineOrders`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `InventTransId` | nvarchar |  | Lot ID (link to inventory transactions) |
| `InventTransIdRef` | nvarchar |  | Lot ID reference |
| `ItemId` | nvarchar |  | Item number |
| `Name` | nvarchar |  | Name |
| `PdsCWQty` | numeric |  | Catch weight quantity |
| `Qty` | numeric |  | Quantity |
| `ReturnDispositionCodeId` | nvarchar |  | Return disposition code ID |
| `Status` | int |  | Status |
| `TransRefId` | nvarchar |  | Transaction reference ID |
| `TransType` | int |  | Transaction type |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `InventDimId` | [`InventDim`](#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `ReturnDispositionCodeId` | [`ReturnDispositionCode`](09-satis.md#returndispositioncode) | matches DispositionCodeId |

## InventDimCombination

Released product variants

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `DistinctProductVariant`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `ItemId` | nvarchar |  | Item number |
| `RetailVariantId` | nvarchar |  | Retail variant ID |
| `ProductLifecycleStateId` | nvarchar |  | Product lifecycle state ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `InventDimId` | [`InventDim`](#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |

## InventParameters

Inventory parameters

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `MultiSiteDefaultInventLocationId`, `AddTransact`, `AutoEndOrderPick`, `BarcodeSetupIdPick`, `BatchMergeJournalNameId`, `BOMJournalNameId`, `CloseBatchGroupId`, `CloseBatchHelpers`, `CloseBundleSize`, `CostBreakdown`, `CostPricePcsMaxValue`, `CountJournalNameId`, `DefaultUnitId`, `EnableLedgerAcctSites`, `FallbackInventLocationId`, `FiscalLIFOCalcPeriod`, `FiscalLIFODeviationPercent`, `FiscalLIFOJournalNameIdFinal`, `FiscalLIFOJournalNameIdInternal`, `FiscalLIFOWIPPeriod`, `InventAdjustCorrection`, `InventItemPriceActivationBundleSize`, `InventTransferAutoReservation`, `InventTransferOverDelivery`, `InventTransferUnderDelivery`, `LastPriceHistory`, `LockCounting`, `LossProfitJournalNameId`, `MCRUseBoxingLogic`, `MovementJournalNameId`, `MultiSiteDefaultInventSiteId`, `MultiSiteDimensionLink`, `MustCheckInventUpdateBlockedItem`, `PackingMaterialEnabled`, `PdsCWInventJournalNameId`, `PostPhysicalTax`, `ProdStandardCostVariance`, `ReserveOnOrdered`, `ShipCarrierReturnTo`, `SiteDimensionAttribute`, `StornoAdjPosting`, `TagCountingJournalNameId`, `TestHourlyRate`, `TransferJournalNameId`, `TransferOrderPickRouteStatusOnUpdate`, `UseAdjRoundingAccounts`, `UseQualityManagement`, `ProductVariantFeaturesReady`, `OwnershipChangeJournalNameId`, `ProductVariantSpecificOrderSettings`, `AllowEmptyAttributeValues`, `MassUnitSymbol`, `LengthUnitSymbol`, `VolumeUnitSymbol`, `CostMovingAverageFallbackSequence`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DoPrintTransportationDocument` | int |  | Do print transportation document |
| `Key` | int |  | Key |
| `MandatoryItemTaxGroup` | int |  | Mandatory item tax group |
| `PdsOverrideFEFO` | int |  | Override FEFO |
| `PdsUpdateInvBatchAttributes` | int |  | Update batch attributes |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## InventValueReport

Inventory value report definitions

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `CalcAvgUnitCost`, `COGSLedgerDimension`, `DefaultDateInterval`, `DeferredCOGSLedgerDimension`, `DetailLevel`, `DimensionFocus`, `IncludeBeginningBalance`, `IncludeNotPostedValue`, `InventoryLedgerDimension`, `PrintLedgerValue`, `PrintTotalQtyValue`, `ReportId`, `SelectDateRange`, `SummarizePhysFinValues`, `ViewCOGS`, `ViewDeferredCOGS`, `ViewDirectOutsourcing`, `ViewIndirect`, `ViewInventory`, `ViewLabor`, `ViewMaterial`, `ViewProfitLoss`, `ViewResourceGroup`, `ViewResourceGroupTotal`, `ViewResourceId`, `ViewResourceIdTotal`, `ViewWIP`, `WIPLedgerDimension`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | nvarchar |  | Name |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## InventFiscalLIFOGroup

Fiscal LIFO groups

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `Individual`, `NormalValue`, `ValueCalc`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GroupId` | nvarchar |  | Group ID |
| `Name` | nvarchar |  | Name |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## PdsBatchAttrib

Batch attributes

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `PdsBatchAttribMax`, `PdsBatchAttribMin`, `PdsBatchAttribMultiple`, `PdsBatchAttribTarget`, `PdsBatchAttribToleranceAction`, `PdsBatchAttribType`, `PdsMandatory`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `PdsBatchAttribId` | nvarchar |  | Batch attribute ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## PdsBatchAttributes

Attributes assigned to batches

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `PdsBatchAttribQualityOrderId`, `PdsBatchAttribValue`, `PDSInherited`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `InventBatchId` | nvarchar |  | Batch ID |
| `ItemId` | nvarchar |  | Item number |
| `PdsBatchAttribId` | nvarchar |  | Batch attribute ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `InventBatchId` | [`InventBatch`](#inventbatch) | matches inventBatchId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |

## PdsDispositionMaster

Batch disposition codes

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `PdsNettable`, `PdsProdBlockPick`, `PdsProdBlockProductionPickingJournal`, `PdsProdBlockReserve`, `PdsSalesBlockPick`, `PdsSalesBlockReserve`, `PdsSalesBlockShip`, `PdsTransBlockPick`, `PdsTransBlockReserve`, `PdsTransBlockShip`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `DispositionCode` | nvarchar |  | Disposition code |
| `Status` | int |  | Status |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## CustVendTransportCalendarSetup

Transport calendar settings

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `Calendar`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DlvMode` | nvarchar |  | Mode of delivery |
| `InventLocation` | nvarchar |  | Warehouse |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DlvMode` | [`DlvMode`](09-satis.md#dlvmode) | matches Code |

## InventNonConformanceTable

Nonconformance records

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `InventNonConformanceApproval`, `InventTestInfoStat`, `InventTestInfoStatRef`, `InventTestProblemTypeId`, `InventTestQuarantineType`, `PdsCWTestDefectQty`, `QuarantineZoneId`, `Rush`, `TestResponsibleWorker`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Closed` | int |  | Closed (date or flag) |
| `CustAccount` | nvarchar |  | Customer account |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `InventNonConformanceID` | nvarchar |  | Inventory non conformance ID |
| `InventNonConformanceType` | int |  | Inventory non conformance type |
| `InventRefId` | nvarchar |  | Inventory reference ID |
| `InventTransIdRef` | nvarchar |  | Lot ID reference |
| `InventTransType` | int |  | Inventory transaction type |
| `ItemId` | nvarchar |  | Item number |
| `NonConformanceDate` | datetime |  | Non conformance date |
| `TestDefectQty` | numeric |  | Defect quantity |
| `UnitId` | nvarchar |  | Unit ID |
| `VendAccount` | nvarchar |  | Vendor account |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CustAccount` | [`CustTable`](04-musteri.md#custtable) | matches AccountNum |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `InventDimId` | [`InventDim`](#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `VendAccount` | [`VendTable`](05-satici.md#vendtable) | matches AccountNum |

## InventQualityOrderTable

Quality order header

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `BlockingQty`, `CompleteBlocking`, `PdsCWBlockingQty`, `RouteOprId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AcceptableQualityLevel` | numeric |  | Acceptable quality level |
| `AccountRelation` | nvarchar |  | Account relation |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `FailedInventStatusId` | nvarchar |  | Failed inventory status ID |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `InventRefId` | nvarchar |  | Inventory reference ID |
| `InventRefTransId` | nvarchar |  | Reference lot ID |
| `InventTransId` | nvarchar |  | Lot ID (link to inventory transactions) |
| `ItemId` | nvarchar |  | Item number |
| `ItemName` | nvarchar |  | Item name |
| `ItemSamplingId` | nvarchar |  | Item sampling ID |
| `OprNum` | int |  | Operation number |
| `OrderStatus` | int |  | Quality order status |
| `PassedInventStatusId` | nvarchar |  | Passed inventory status ID |
| `PdsCWQty` | numeric |  | Catch weight quantity |
| `PdsFailedQualityDispositionCode` | nvarchar |  | Failed quality disposition code |
| `PdsPassQualityDispositionCode` | nvarchar |  | Pass quality disposition code |
| `PdsUpdateBatchDisp` | int |  | Update batch disp |
| `PdsUpdateInvBatchAttributes` | int |  | Update batch attributes |
| `Qty` | numeric |  | Quantity |
| `QualityOrderId` | nvarchar |  | Quality order ID |
| `QuarantineOnFailure` | int |  | Quarantine on failure |
| `ReferenceType` | int |  | Type of source document |
| `RouteId` | nvarchar |  | Route ID |
| `TestDestructive` | int |  | Test destructive |
| `TestGroupId` | nvarchar |  | Test group ID |
| `UpdateInventStatus` | int |  | Update inventory status |
| `ValidatedByWorker` | bigint |  | Validated by |
| `ValidatedDateTime` | datetime |  | Validated date and time |
| `WrkCtrId` | nvarchar |  | Resource ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `InventDimId` | [`InventDim`](#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `RouteId` | [`RouteTable`](16-uretim.md#routetable) | matches RouteId |
| `WrkCtrId` | [`WrkCtrTable`](16-uretim.md#wrkctrtable) | matches WrkCtrId |

## InventQualityOrderLine

Tests of a quality order

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `CertificateOfAnalysisReport`, `PdsAttribValue`, `PdsBatchAttribOverride`, `PdsOrderLineResult`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AcceptableQualityLevel` | numeric |  | Acceptable quality level |
| `ActionOnFailure` | int |  | Action on failure |
| `IncludeResults` | int |  | Include results |
| `LowerLimit` | numeric |  | Lower limit |
| `LowerTolerance` | numeric |  | Lower tolerance |
| `PdsBatchAttribId` | nvarchar |  | Batch attribute ID |
| `PdsCWTestResultQuantity` | numeric |  | Catch weight test result quantity |
| `PdsUpdateBatchAttributes` | int |  | Update batch attributes |
| `QualityOrderId` | nvarchar |  | Quality order ID |
| `StandardValue` | numeric |  | Standard value |
| `TestId` | nvarchar |  | Test ID |
| `TestInstrumentId` | nvarchar |  | Test instrument ID |
| `TestResult` | int |  | Test result |
| `TestSequence` | int |  | Test sequence |
| `TestUnitId` | nvarchar |  | Test unit ID |
| `UpperLimit` | numeric |  | Upper limit |
| `UpperTolerance` | numeric |  | Upper tolerance |
| `VariableId` | nvarchar |  | Variable ID |
| `VariableOutcomeIdStandard` | nvarchar |  | Variable outcome ID standard |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `QualityOrderId` | [`InventQualityOrderTable`](#inventqualityordertable) | matches QualityOrderId |

## InventQualityOrderLineResults

Results of quality tests

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `TestResultValueOutcome`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `IncludeResults` | int |  | Include results |
| `LineNum` | numeric |  | Line number |
| `PdsCWTestResultQuantity` | numeric |  | Catch weight test result quantity |
| `QualityOrderId` | nvarchar |  | Quality order ID |
| `TestId` | nvarchar |  | Test ID |
| `TestResult` | int |  | Test result |
| `TestResultQuantity` | numeric |  | Test result quantity |
| `TestResultValueReal` | numeric |  | Test result value |
| `TestSequence` | int |  | Test sequence |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `QualityOrderId` | [`InventQualityOrderTable`](#inventqualityordertable) | matches QualityOrderId |

## InventTestTable

Quality tests

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `TestId` | nvarchar |  | Test ID |
| `TestInstrumentId` | nvarchar |  | Test instrument ID |
| `TestType` | int |  | Test type |
| `TestUnitId` | nvarchar |  | Test unit ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## InventTestGroup

Test groups

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AcceptableQualityLevel` | numeric |  | Acceptable quality level |
| `Description` | nvarchar |  | Description |
| `FailedInventStatusId` | nvarchar |  | Failed inventory status ID |
| `ItemSamplingId` | nvarchar |  | Item sampling ID |
| `PassedInventStatusId` | nvarchar |  | Passed inventory status ID |
| `PdsFailedQualityDispositionCode` | nvarchar |  | Failed quality disposition code |
| `PdsPassQualityDispositionCode` | nvarchar |  | Pass quality disposition code |
| `PdsUpdateBatchAttributes` | int |  | Update batch attributes |
| `PdsUpdateBatchDisp` | int |  | Update batch disp |
| `TestDestructive` | int |  | Test destructive |
| `TestGroupId` | nvarchar |  | Test group ID |
| `UpdateInventStatus` | int |  | Update inventory status |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## InventTestGroupMember

Tests in a test group

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `CertificateOfAnalysis`, `PdsTestResultValueDerivation`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AcceptableQualityLevel` | numeric |  | Acceptable quality level |
| `ActionOnFailure` | int |  | Action on failure |
| `LowerLimit` | numeric |  | Lower limit |
| `LowerTolerance` | numeric |  | Lower tolerance |
| `PdsBatchAttribId` | nvarchar |  | Batch attribute ID |
| `PdsUpdateBatchAttributes` | int |  | Update batch attributes |
| `StandardValue` | numeric |  | Standard value |
| `TestGroupId` | nvarchar |  | Test group ID |
| `TestId` | nvarchar |  | Test ID |
| `TestInstrumentId` | nvarchar |  | Test instrument ID |
| `TestSequence` | int |  | Test sequence |
| `TestUnitId` | nvarchar |  | Test unit ID |
| `UpperLimit` | numeric |  | Upper limit |
| `UpperTolerance` | numeric |  | Upper tolerance |
| `ValidFromDateTime` | datetime |  | Valid from date time |
| `ValidToDateTime` | datetime |  | Valid to date time |
| `VariableId` | nvarchar |  | Variable ID |
| `VariableOutcomeIdStandard` | nvarchar |  | Variable outcome ID standard |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## InventTestAssociationTable

Quality associations (which documents create tests)

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `BlockProcess`, `showInfoOnCreate`, `TestExecution`, `WrkCtrCode`, `WrkCtrRelation`, `AssociationCreationSequenceNumber`, `ApplicableWarehouseType`, `QualityProcessingPolicy`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AcceptableQualityLevel` | numeric |  | Acceptable quality level |
| `AccountCode` | int |  | Account code |
| `AccountRelation` | nvarchar |  | Account relation |
| `DocumentType` | int |  | Document type |
| `InventSiteId` | nvarchar |  | Site ID |
| `ItemCode` | int |  | Item code |
| `ItemRelation` | nvarchar |  | Item relation |
| `ItemSamplingId` | nvarchar |  | Item sampling ID |
| `OrderType` | int |  | Order type |
| `QuarantineOnFailure` | int |  | Quarantine on failure |
| `TestGroupId` | nvarchar |  | Test group ID |
| `ValidFromDateTime` | datetime |  | Valid from date time |
| `ValidToDateTime` | datetime |  | Valid to date time |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `InventSiteId` | [`InventSite`](#inventsite) | matches SiteId |

## InventTestCorrection

Corrections

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `CorrectionCompleted`, `CorrectionCompletedDateTime`, `CorrectionResponsibleWorker`, `DiagnosticTypeId`, `PlannedDate`, `RequestedDate`, `ShortTermCorrection`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `InventNonConformanceID` | nvarchar |  | Inventory non conformance ID |
| `Priority` | int |  | Priority |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

# Prices and Discounts

[← Home](../README.md) · [Türkçe](../../moduller/10-fiyat.md) · 13 tables

| Table | Description |
|---|---|
| [`PriceDiscTable`](#pricedisctable) | Active trade agreements (prices and discounts) |
| [`PriceDiscGroup`](#pricediscgroup) | Price and discount groups |
| [`PriceDiscAdmTable`](#pricediscadmtable) | Trade agreement journal header |
| [`PriceDiscAdmTrans`](#pricediscadmtrans) | Trade agreement journal lines |
| [`PriceDiscAdmName`](#pricediscadmname) | Trade agreement journal names |
| [`PriceParameters`](#priceparameters) | Price parameters |
| [`AgreementHeader`](#agreementheader) | Sales and purchase agreement header |
| [`AgreementLine`](#agreementline) | Agreement lines |
| [`AgreementLineReleasedLine`](#agreementlinereleasedline) | Order lines released from an agreement |
| [`AgreementClassification`](#agreementclassification) | Agreement classifications |
| [`SuppItemTable`](#suppitemtable) | Supplementary item rules |
| [`PdsRebateAgreement`](#pdsrebateagreement) | Customer rebate agreements |
| [`PdsRebateTable`](#pdsrebatetable) | Customer rebate transactions |

## PriceDiscTable

Active trade agreements (prices and discounts)

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `MCRFixedAmountCur`, `MCRMerchandisingEventID`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountCode` | int |  | Account code |
| `AccountRelation` | nvarchar |  | Account relation |
| `Agreement` | nvarchar |  | Agreement |
| `AllocateMarkup` | int |  | Allocate markup |
| `Amount` | numeric |  | Amount |
| `CalendarDays` | int |  | Calendar days |
| `Currency` | nvarchar |  | Currency |
| `DeliveryTime` | int |  | Delivery time |
| `DisregardLeadTime` | int |  | Disregard lead time |
| `FromDate` | datetime |  | From date |
| `GenericCurrency` | int |  | Generic currency |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `ItemCode` | int |  | Item code |
| `ItemRelation` | nvarchar |  | Item relation |
| `Markup` | numeric |  | Markup |
| `MCRPriceDiscGroupType` | int |  | Price discount group type |
| `Module` | int |  | Module |
| `OriginalPriceDiscAdmTransRecId` | bigint |  | Trade agreement journal line it came from |
| `PDSCalculationId` | nvarchar |  | Calculation ID |
| `Percent1` | numeric |  | Percent 1 |
| `Percent2` | numeric |  | Percent 2 |
| `PriceUnit` | numeric |  | Price unit |
| `QuantityAmountFrom` | numeric |  | Quantity amount from |
| `QuantityAmountTo` | numeric |  | Quantity amount to |
| `relation` | int |  | Relation |
| `SearchAgain` | int |  | Search again |
| `ToDate` | datetime |  | To date |
| `UnitId` | nvarchar |  | Unit ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Currency` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |

## PriceDiscGroup

Price and discount groups

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `RetailCheckSalesPriceStatus`, `RetailPricingPriorityNumber`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GroupId` | nvarchar |  | Group ID |
| `MCRPriceDiscGroupType` | int |  | Price discount group type |
| `Module` | int |  | Module |
| `Name` | nvarchar |  | Name |
| `Type` | int |  | Type |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## PriceDiscAdmTable

Trade agreement journal header

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ExportCurrentPrice`, `LockedForDeletion`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DefaultRelation` | int |  | Default relation |
| `JournalName` | nvarchar |  | Journal name |
| `JournalNum` | nvarchar |  | Journal number |
| `Name` | nvarchar |  | Name |
| `Posted` | int |  | Posted |
| `PostedDate` | datetime |  | Posted date |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## PriceDiscAdmTrans

Trade agreement journal lines

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `DifferentFromPosted`, `MustBeDeleted`, `PriceDiscTableRef`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountCode` | int |  | Account code |
| `AccountRelation` | nvarchar |  | Account relation |
| `Agreement` | nvarchar |  | Agreement |
| `AllocateMarkup` | int |  | Allocate markup |
| `Amount` | numeric |  | Amount |
| `CalendarDays` | int |  | Calendar days |
| `Currency` | nvarchar |  | Currency |
| `DeliveryTime` | int |  | Delivery time |
| `DisregardLeadTime` | int |  | Disregard lead time |
| `FromDate` | datetime |  | From date |
| `GenericCurrency` | int |  | Generic currency |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `ItemCode` | int |  | Item code |
| `ItemRelation` | nvarchar |  | Item relation |
| `JournalNum` | nvarchar |  | Journal number |
| `LineNum` | numeric |  | Line number |
| `Log` | nvarchar |  | Log |
| `Markup` | numeric |  | Markup |
| `Module` | int |  | Module |
| `PDSCalculationId` | nvarchar |  | Calculation ID |
| `Percent1` | numeric |  | Percent 1 |
| `Percent2` | numeric |  | Percent 2 |
| `PriceUnit` | numeric |  | Price unit |
| `QuantityAmountFrom` | numeric |  | Quantity amount from |
| `QuantityAmountTo` | numeric |  | Quantity amount to |
| `relation` | int |  | Relation |
| `SearchAgain` | int |  | Search again |
| `ToDate` | datetime |  | To date |
| `UnitId` | nvarchar |  | Unit ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Currency` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |

## PriceDiscAdmName

Trade agreement journal names

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DefaultRelation` | int |  | Default relation |
| `JournalName` | nvarchar |  | Journal name |
| `Name` | nvarchar |  | Name |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## PriceParameters

Price parameters

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `PurchEndAccountAll`, `PurchEndAllAll`, `PurchEndGroupAll`, `PurchLineAccountAll`, `PurchLineAccountGroup`, `PurchLineAccountItem`, `PurchLineAllAll`, `PurchLineAllGroup`, `PurchLineAllItem`, `PurchLineGroupAll`, `PurchLineGroupGroup`, `PurchLineGroupItem`, `PurchMultiLnAccountAll`, `PurchMultiLnAccountGroup`, `PurchMultiLnAllAll`, `PurchMultiLnAllGroup`, `PurchMultiLnGroupAll`, `PurchMultiLnGroupGroup`, `PurchPriceAccountItem`, `PurchPriceAllItem`, `PurchPriceGroupItem`, `SalesEndAccountAll`, `SalesEndAllAll`, `SalesEndGroupAll`, `SalesLineAccountAll`, `SalesLineAccountGroup`, `SalesLineAccountItem`, `SalesLineAllAll`, `SalesLineAllGroup`, `SalesLineAllItem`, `SalesLineGroupAll`, `SalesLineGroupGroup`, `SalesLineGroupItem`, `SalesMultiLnAccountAll`, `SalesMultiLnAccountGroup`, `SalesMultiLnAllAll`, `SalesMultiLnAllGroup`, `SalesMultiLnGroupAll`, `SalesMultiLnGroupGroup`, `SalesPriceAccountItem`, `SalesPriceAllItem`, `SalesPriceGroupItem`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Key` | int |  | Key |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## AgreementHeader

Sales and purchase agreement header

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `AgreementState`, `DefaultAgreementLineEffectiveDate`, `DefaultAgreementLineExpirationDate`, `DefaultAgreementLineType`, `DocumentExternalReference`, `DocumentTitle`, `EarliestLineEffectiveDate`, `LatestLineExpirationDate`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AgreementClassification` | bigint |  | Agreement classification |
| `Currency` | nvarchar |  | Currency |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `InstanceRelationType` | bigint |  | Table number of the actual (derived) record |
| `InterCompanySkipUpdate` | int |  | Intercompany skip update |
| `IsDeleted` | int |  | Is deleted? |
| `Language` | nvarchar |  | Language |
| `Originator` | bigint |  | Originator |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AgreementClassification` | [`AgreementClassification`](#agreementclassification) | matches RecId |
| `Currency` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |

## AgreementLine

Agreement lines

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `AgreedReleaseLineMaxAmount`, `AgreedReleaseLineMinAmount`, `AgreementLineProduct`, `AgreementLineType`, `IsMaxEnforced`, `IsPriceInformationMandatory`, `LineDiscountPercent`, `ProjectProjId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Agreement` | bigint |  | Agreement |
| `Category` | bigint |  | Category |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `EffectiveDate` | datetime |  | Effective date |
| `ExpirationDate` | datetime |  | Expiration date |
| `InstanceRelationType` | bigint |  | Table number of the actual (derived) record |
| `InterCompanySkipUpdate` | int |  | Intercompany skip update |
| `InventDimDataAreaId` | nvarchar |  | Inventory dim data area ID |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `IsDeleted` | int |  | Is deleted? |
| `IsModified` | int |  | Is modified? |
| `ItemDataAreaId` | nvarchar |  | Item data area ID |
| `ItemId` | nvarchar |  | Item number |
| `LineNumber` | numeric |  | Line number |
| `ProjectDataAreaId` | nvarchar |  | Project data area ID |
| `Currency` | nvarchar |  | Currency |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `Currency` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |

## AgreementLineReleasedLine

Order lines released from an agreement

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `AgreementLine`, `CustInvoiceTrans`, `ProjInvoiceItem`, `PurchLineDataAreaId`, `PurchLineInventTransId`, `ReferenceRelationType`, `SalesLineDataAreaId`, `SalesLineInventTransId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `IsDeleted` | int |  | Is deleted? |
| `IsModified` | int |  | Is modified? |
| `VendInvoiceTrans` | bigint |  | Vendor invoice transaction |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `VendInvoiceTrans` | [`VendInvoiceTrans`](05-satici.md#vendinvoicetrans) | matches RecId |

## AgreementClassification

Agreement classifications

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `AgreementRelationType`, `ClassificationCategory`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `IsImmutable` | int |  | Is immutable? |
| `Name` | nvarchar |  | Name |
| `PrimaryResponsibleWorker` | bigint |  | Primary responsible worker |
| `SecondaryResponsibleWorker` | bigint |  | Secondary responsible worker |
| `MatchingPolicy` | int |  | Matching policy |
| `RecId` | bigint |  | Record ID (primary key) |

## SuppItemTable

Supplementary item rules

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `SuppItemInventDimId`, `MinimumQty`, `SuppItemFree`, `SuppItemId`, `SuppItemOnlyOnce`, `SuppItemOptional`, `SuppItemQty`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountCode` | int |  | Account code |
| `AccountRelation` | nvarchar |  | Account relation |
| `FromDate` | datetime |  | From date |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `ItemCode` | int |  | Item code |
| `ItemRelation` | nvarchar |  | Item relation |
| `Module` | int |  | Module |
| `MultipleQty` | numeric |  | Multiple quantity |
| `ToDate` | datetime |  | To date |
| `UnitId` | nvarchar |  | Unit ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |

## PdsRebateAgreement

Customer rebate agreements

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `IsTaxable`, `PdsApprovalRequired`, `PdsCumulateSalesBy`, `PdsCustRebateCode`, `PdsCustRebateRelation`, `pdsFindNext`, `PdsItemRebateCode`, `PdsItemRebateRelation`, `PdsRebateLineBreakType`, `PdsRebateMinAmt`, `PdsRebateMinQty`, `PdsRebateProgramType`, `PdsRebateTakenFrom`, `PdsRebateUnit`, `PdsUnitType`, `RebateCalcDateType`, `RebateCurrency`, `RebateCustomizedPeriodType`, `RebateGenericCurrency`, `RebateUOMOption`, `TAMCustRebateApprovalStatus`, `TAMMerchandisingEventID`, `TAMPaymentType`, `TAMVendPayTo`, `Validated`, `Verifier`, `RebateAgreementId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `LedgerDimension` | bigint |  | Account and dimension combination (LedgerDimension) |
| `Note` | nvarchar |  | Note |
| `OffsetLedgerDimension` | bigint |  | Offset account |
| `PdsPaymtType` | int |  | Paymt type |
| `PdsRebateType` | nvarchar |  | Rebate type |
| `ValidFrom` | datetime |  | Valid from |
| `ValidTo` | datetime |  | Valid to |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |
| `OffsetLedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |

## PdsRebateTable

Customer rebate transactions

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `custInvoiceTransRefRecId`, `PdsCorrectedRebateAmt`, `PdsCustInvoiceJourRefRecId`, `PdsCustomerRef`, `PdsCWSalesInvoicedQty`, `PdsMarkForCredit`, `PdsProcessDate`, `PdsRebateAdjustmentDate`, `PdsRebateAgreementRefRecId`, `PdsRebateAmt`, `PdsRebateAmtType`, `PdsRebateBalance`, `PdsRebateId`, `PdsRebateJournalRefNum`, `PdsRebatePayTo`, `PdsRebateStatus`, `PdsRebateValue`, `PdsStartingRebateAmt`, `RebateAgreementLineRefRecId`, `RebateCalcDate`, `SalesInvoiceDate`, `SalesInvoicedQty`, `SalesInvoiceId`, `SalesLineRefRecId`, `SalesNetExtendedPrice`, `SalesTableRefRecId`, `TAMMerchandisingEventID`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CurrencyCode` | nvarchar |  | Currency code |
| `CustAccount` | nvarchar |  | Customer account |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `InventTransId` | nvarchar |  | Lot ID (link to inventory transactions) |
| `ItemId` | nvarchar |  | Item number |
| `LedgerDimension` | bigint |  | Account and dimension combination (LedgerDimension) |
| `OffsetDefaultDimension` | bigint |  | Offset default dimension |
| `OffsetLedgerDimension` | bigint |  | Offset account |
| `PdsCustRebateGroupId` | nvarchar |  | Customer rebate group ID |
| `PdsItemRebateGroupId` | nvarchar |  | Item rebate group ID |
| `PdsPaymtType` | int |  | Paymt type |
| `PdsRebateType` | nvarchar |  | Rebate type |
| `SalesAmount` | numeric |  | Sales amount |
| `SalesId` | nvarchar |  | Sales ID |
| `SalesPriceUnit` | numeric |  | Sales price unit |
| `TaxGroup` | nvarchar |  | Tax group |
| `TaxItemGroup` | nvarchar |  | Tax item group |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `CustAccount` | [`CustTable`](04-musteri.md#custtable) | matches AccountNum |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |
| `OffsetLedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |
| `SalesId` | [`SalesTable`](09-satis.md#salestable) | matches SalesId |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |

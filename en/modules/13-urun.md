# Product Information

[← Home](../README.md) · [Türkçe](../../moduller/13-urun.md) · 43 tables

| Table | Description |
|---|---|
| [`EcoResProduct`](#ecoresproduct) | Product master (shared by all companies) |
| [`EcoResProductTranslation`](#ecoresproducttranslation) | Product name and description (by language) |
| [`EcoResDistinctProductVariant`](#ecoresdistinctproductvariant) | Product variants |
| [`EcoResProductMaster`](#ecoresproductmaster) | Product masters with variants |
| [`EcoResProductIdentifier`](#ecoresproductidentifier) | Product number |
| [`EcoResCategory`](#ecorescategory) | Product categories |
| [`EcoResCategoryHierarchy`](#ecorescategoryhierarchy) | Category hierarchies |
| [`EcoResCategoryHierarchyRole`](#ecorescategoryhierarchyrole) | Role of a hierarchy (sales, procurement) |
| [`EcoResProductCategory`](#ecoresproductcategory) | Categories of a product |
| [`EcoResCategoryTranslation`](#ecorescategorytranslation) | Translations of category names |
| [`EcoResAttribute`](#ecoresattribute) | Product attributes |
| [`EcoResAttributeType`](#ecoresattributetype) | Attribute types |
| [`EcoResAttributeValue`](#ecoresattributevalue) | Attribute values of a product |
| [`EcoResColor`](#ecorescolor) | Colors |
| [`EcoResSize`](#ecoressize) | Sizes |
| [`EcoResStyle`](#ecoresstyle) | Styles |
| [`EcoResConfiguration`](#ecoresconfiguration) | Configurations |
| [`EcoResProductDimensionGroup`](#ecoresproductdimensiongroup) | Product dimension groups |
| [`EcoResStorageDimensionGroup`](#ecoresstoragedimensiongroup) | Storage dimension groups |
| [`EcoResTrackingDimensionGroup`](#ecorestrackingdimensiongroup) | Tracking dimension groups |
| [`EcoResStorageDimensionGroupItem`](#ecoresstoragedimensiongroupitem) | Storage dimension group of an item |
| [`EcoResTrackingDimensionGroupItem`](#ecorestrackingdimensiongroupitem) | Tracking dimension group of an item |
| [`EcoResProductImage`](#ecoresproductimage) | Product images |
| [`EcoResProductLifecycleState`](#ecoresproductlifecyclestate) | Product lifecycle states |
| [`EcoResProductRelationTable`](#ecoresproductrelationtable) | Related products |
| [`InventTable`](#inventtable) | Released product (item master by company) |
| [`InventTableModule`](#inventtablemodule) | Purchase, inventory and sales price and unit of an item |
| [`InventItemGroup`](#inventitemgroup) | Item groups |
| [`InventItemGroupItem`](#inventitemgroupitem) | Item group of an item |
| [`InventModelGroup`](#inventmodelgroup) | Item model (valuation) groups |
| [`InventModelGroupItem`](#inventmodelgroupitem) | Item model group of an item |
| [`InventItemBarcode`](#inventitembarcode) | Item barcodes |
| [`InventItemGTIN`](#inventitemgtin) | Item GTIN codes |
| [`InventItemPrice`](#inventitemprice) | Active item costs and prices |
| [`InventItemPriceSim`](#inventitempricesim) | Pending item costs and prices |
| [`InventItemSalesSetup`](#inventitemsalessetup) | Sales order settings of an item |
| [`InventItemPurchSetup`](#inventitempurchsetup) | Purchase order settings of an item |
| [`InventItemInventSetup`](#inventiteminventsetup) | Inventory order settings of an item |
| [`InventItemLocation`](#inventitemlocation) | Warehouse settings of an item |
| [`InventBuyerGroup`](#inventbuyergroup) | Buyer groups |
| [`BarcodeSetup`](#barcodesetup) | Barcode setup |
| [`UnitOfMeasure`](#unitofmeasure) | Units of measure |
| [`UnitOfMeasureConversion`](#unitofmeasureconversion) | Unit of measure conversions |

## EcoResProduct

Product master (shared by all companies)

> Shared by all companies; there is no `DataAreaId` column.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DisplayProductNumber` | nvarchar |  | Product number |
| `InstanceRelationType` | bigint |  | Table number of the actual (derived) record |
| `PdsCWProduct` | int |  | Catch weight product |
| `ProductType` | int |  | Product type |
| `SearchName` | nvarchar |  | Name alias |
| `ServiceType` | int |  | Service type |
| `EngChgProductOwnerId` | nvarchar |  | Engineering product owner |
| `EngChgProductType` | bigint |  | Engineering product type |
| `RecId` | bigint |  | Record ID (primary key) |

## EcoResProductTranslation

Product name and description (by language)

> Shared by all companies; there is no `DataAreaId` column.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `LanguageId` | nvarchar |  | Language ID |
| `Name` | nvarchar |  | Name |
| `Product` | bigint |  | Product |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Product` | [`EcoResProduct`](#ecoresproduct) | matches RecId |

## EcoResDistinctProductVariant

Product variants

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `ProductMaster`, `RetaiTotalWeight`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RecId` | bigint |  | Record ID (primary key) |

## EcoResProductMaster

Product masters with variants

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `RetailColorGroupId`, `RetailSizeGroupId`, `RetailStyleGroupId`, `VariantConfigurationTechnology`, `IsProductVariantUnitConversionEnabled`, `RetailFlavorGroupId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RecId` | bigint |  | Record ID (primary key) |

## EcoResProductIdentifier

Product number

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `ProductNumber`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Product` | bigint |  | Product |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Product` | [`EcoResProduct`](#ecoresproduct) | matches RecId |

## EcoResCategory

Product categories

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `ChangeStatus`, `IsCategoryAttributesInherited`, `IsTangible`, `NestedSetLeft`, `NestedSetRight`, `PKWiUCode`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CategoryHierarchy` | bigint |  | Category hierarchy |
| `Code` | nvarchar |  | Code |
| `DefaultProjectGlobalCategory` | bigint |  | Default project category |
| `InstanceRelationType` | bigint |  | Table number of the actual (derived) record |
| `IsActive` | int |  | Is active? |
| `Level` | bigint |  | Level |
| `Name` | nvarchar |  | Name |
| `ParentCategory` | bigint |  | Parent category |
| `DisplayOrder` | numeric |  | Display order |
| `RecId` | bigint |  | Record ID (primary key) |

## EcoResCategoryHierarchy

Category hierarchies

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `HierarchyModifier`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | nvarchar |  | Name |
| `RecId` | bigint |  | Record ID (primary key) |

## EcoResCategoryHierarchyRole

Role of a hierarchy (sales, procurement)

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `NamedCategoryHierarchyRole`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CategoryHierarchy` | bigint |  | Category hierarchy |
| `RecId` | bigint |  | Record ID (primary key) |

## EcoResProductCategory

Categories of a product

> Shared by all companies; there is no `DataAreaId` column.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Category` | bigint |  | Category |
| `CategoryHierarchy` | bigint |  | Category hierarchy |
| `Product` | bigint |  | Product |
| `DisplayOrder` | numeric |  | Display order |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Product` | [`EcoResProduct`](#ecoresproduct) | matches RecId |

## EcoResCategoryTranslation

Translations of category names

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `FriendlyName`, `SearchText`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Category` | bigint |  | Category |
| `Description` | nvarchar |  | Description |
| `LanguageId` | nvarchar |  | Language ID |
| `RecId` | bigint |  | Record ID (primary key) |

## EcoResAttribute

Product attributes

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `AttributeModifier`, `AttributeType`, `EngChgAttribMax`, `EngChgAttribMin`, `EngChgAttribMultiple`, `EngChgAttribToleranceAction`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | nvarchar |  | Name |
| `RecId` | bigint |  | Record ID (primary key) |

## EcoResAttributeType

Attribute types

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `DataType`, `IsEnumeration`, `IsHidden`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | nvarchar |  | Name |
| `RecId` | bigint |  | Record ID (primary key) |

## EcoResAttributeValue

Attribute values of a product

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `Attribute`, `InstanceValue`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Value` | bigint |  | Value |
| `RecId` | bigint |  | Record ID (primary key) |

## EcoResColor

Colors

> Shared by all companies; there is no `DataAreaId` column.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | nvarchar |  | Name |
| `DisplayOrder` | numeric |  | Display order |
| `RecId` | bigint |  | Record ID (primary key) |

## EcoResSize

Sizes

> Shared by all companies; there is no `DataAreaId` column.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | nvarchar |  | Name |
| `DisplayOrder` | numeric |  | Display order |
| `RecId` | bigint |  | Record ID (primary key) |

## EcoResStyle

Styles

> Shared by all companies; there is no `DataAreaId` column.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | nvarchar |  | Name |
| `DisplayOrder` | numeric |  | Display order |
| `RecId` | bigint |  | Record ID (primary key) |

## EcoResConfiguration

Configurations

> Shared by all companies; there is no `DataAreaId` column.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | nvarchar |  | Name |
| `RecId` | bigint |  | Record ID (primary key) |

## EcoResProductDimensionGroup

Product dimension groups

> Shared by all companies; there is no `DataAreaId` column.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `Name` | nvarchar |  | Name |
| `RecId` | bigint |  | Record ID (primary key) |

## EcoResStorageDimensionGroup

Storage dimension groups

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `IsWarehouseMandatoryEnabled`, `IsWarehousePrimaryStockingEnabled`, `IsWarehouseWHSEnabled`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `Name` | nvarchar |  | Name |
| `RecId` | bigint |  | Record ID (primary key) |

## EcoResTrackingDimensionGroup

Tracking dimension groups

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `CaptureSerial`, `IsSerialAtConsumptionEnabled`, `IsSerialNumberControlEnabled`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `Name` | nvarchar |  | Name |
| `RecId` | bigint |  | Record ID (primary key) |

## EcoResStorageDimensionGroupItem

Storage dimension group of an item

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `StorageDimensionGroup`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ItemDataAreaId` | nvarchar |  | Item data area ID |
| `ItemId` | nvarchar |  | Item number |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemId` | [`InventTable`](#inventtable) | matches ItemId |

## EcoResTrackingDimensionGroupItem

Tracking dimension group of an item

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `TrackingDimensionGroup`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ItemDataAreaId` | nvarchar |  | Item data area ID |
| `ItemId` | nvarchar |  | Item number |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemId` | [`InventTable`](#inventtable) | matches ItemId |

## EcoResProductImage

Product images

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `DefaultImage`, `ImageFormat`, `MediumSize`, `RefRecord`, `ThumbnailSize`, `Usage`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FileName` | nvarchar |  | File name |
| `RefRecId` | bigint |  | Record reference |
| `RecId` | bigint |  | Record ID (primary key) |

## EcoResProductLifecycleState

Product lifecycle states

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `IsActiveForPlanning`, `IsDefaultOnProductRelease`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `StateId` | nvarchar |  | State ID |
| `Description` | nvarchar |  | Description |
| `RecId` | bigint |  | Record ID (primary key) |

## EcoResProductRelationTable

Related products

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `Product1`, `Product2`, `ProductRelationType`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DisplayOrder` | numeric |  | Display order |
| `RecId` | bigint |  | Record ID (primary key) |

## InventTable

Released product (item master by company)

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `IntrastatExclude`, `IntrastatChargePerKg`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ItemId` | nvarchar |  | Item number |
| `ABCContributionMargin` | int |  | ABC contribution margin |
| `ABCRevenue` | int |  | ABC revenue |
| `ABCTieUp` | int |  | ABC tie up |
| `ABCValue` | int |  | ABC value |
| `AltConfigId` | nvarchar |  | Alt config ID |
| `AltInventColorId` | nvarchar |  | Alt color ID |
| `AltInventSizeId` | nvarchar |  | Alt size ID |
| `AltInventStyleId` | nvarchar |  | Alt style ID |
| `AltInventVersionId` | nvarchar |  | Alt inventory version ID |
| `AltItemId` | nvarchar |  | Alt item ID |
| `AutoReportFinished` | int |  | Auto report finished |
| `BatchMergeDateCalculationMethod` | int |  | Batch merge date calculation method |
| `BatchNumGroupId` | nvarchar |  | Batch number group ID |
| `BOMCalcGroupId` | nvarchar |  | BOM calculation group ID |
| `BOMLevel` | int |  | BOM level |
| `BOMManualReceipt` | int |  | BOM manual receipt |
| `BOMUnitId` | nvarchar |  | BOM unit ID |
| `CommissionGroupId` | nvarchar |  | Commission group ID |
| `CostGroupId` | nvarchar |  | Cost group ID |
| `CostModel` | int |  | Cost model |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `Density` | numeric |  | Density |
| `Depth` | numeric |  | Depth |
| `FiscalLIFOAvoidCalc` | int |  | Leave out of the fiscal LIFO calculation |
| `FiscalLIFONormalValue` | numeric |  | Fiscal LIFO normal value |
| `FiscalLIFONormalValueCalc` | int |  | Fiscal LIFO normal value calculation |
| `ForecastDMPInclude` | int |  | Forecast DMP include |
| `grossDepth` | numeric |  | Gross depth |
| `grossHeight` | numeric |  | Gross height |
| `grossWidth` | numeric |  | Gross width |
| `Height` | numeric |  | Height |
| `IntrastatCommodity` | bigint |  | Intrastat commodity code record |
| `InventFiscalLIFOGroup` | bigint |  | Inventory fiscal LIFO group |
| `ItemBuyerGroupId` | nvarchar |  | Item buyer group ID |
| `ItemDimCostPrice` | int |  | Item dim cost price |
| `ItemPriceToleranceGroupId` | nvarchar |  | Item price tolerance group ID |
| `ItemType` | int |  | Item type |
| `MatchingPolicy` | int |  | Matching policy |
| `MCRPackedExtensions` | varbinary |  | Call center extension data (packed) |
| `NameAlias` | nvarchar |  | Name alias |
| `NetWeight` | numeric |  | Net weight |
| `OrigCountryRegionId` | nvarchar |  | Original country/region ID |
| `OrigCountyId` | nvarchar |  | Original county ID |
| `OrigStateId` | nvarchar |  | Original state ID |
| `PackagingGroupId` | nvarchar |  | Packaging group ID |
| `PDSBaseAttributeId` | nvarchar |  | Base attribute ID |
| `PdsBestBefore` | int |  | Best before |
| `PdsFreightAllocationGroupId` | nvarchar |  | Freight allocation group ID |
| `PdsItemRebateGroupId` | nvarchar |  | Item rebate group ID |
| `PDSPotencyAttribRecording` | int |  | Potency attribute recording |
| `PdsShelfAdvice` | int |  | Shelf advice |
| `PdsShelfLife` | int |  | Shelf life |
| `PDSTargetFactor` | numeric |  | Target factor |
| `PdsVendorCheckItem` | int |  | Vendor check item |
| `Phantom` | int |  | Phantom |
| `PmfPlanningItemId` | nvarchar |  | Planning item ID |
| `PmfProductType` | int |  | Product type |
| `PmfYieldPct` | numeric |  | Yield percent |
| `PrimaryVendorId` | nvarchar |  | Primary vendor ID |
| `ProdFlushingPrincip` | int |  | Production flushing princip |
| `ProdGroupId` | nvarchar |  | Production group ID |
| `ProdPoolId` | nvarchar |  | Production pool ID |
| `Product` | bigint |  | Product |
| `projCategoryId` | nvarchar |  | Project category ID |
| `PropertyId` | nvarchar |  | Property ID |
| `PurchModel` | int |  | Purchase model |
| `ReqGroupId` | nvarchar |  | Requirement group ID |
| `SalesContributionRatio` | numeric |  | Sales contribution ratio |
| `SalesModel` | int |  | Sales model |
| `SalesPercentMarkup` | numeric |  | Sales percent markup |
| `SalesPriceModelBasic` | int |  | Sales price model basic |
| `ScrapConst` | numeric |  | Scrap const |
| `ScrapVar` | numeric |  | Scrap var |
| `SerialNumGroupId` | nvarchar |  | Serial number group ID |
| `sortCode` | int |  | Sort code |
| `StandardConfigId` | nvarchar |  | Standard config ID |
| `StandardInventColorId` | nvarchar |  | Standard color ID |
| `StandardInventSizeId` | nvarchar |  | Standard size ID |
| `StandardInventStyleId` | nvarchar |  | Standard style ID |
| `StandardInventVersionId` | nvarchar |  | Standard inventory version ID |
| `StatisticsFactor` | numeric |  | Statistics factor |
| `TaraWeight` | numeric |  | Tara weight |
| `TaxPackagingQty` | numeric |  | Packaging quantity for tax |
| `UnitVolume` | numeric |  | Unit volume |
| `UseAltItemId` | int |  | Use alt item ID |
| `Width` | numeric |  | Width |
| `WMSArrivalHandlingTime` | int |  | Arrival handling time |
| `Intracode` | nvarchar |  | Intra-EU commodity code |
| `ProductLifecycleStateId` | nvarchar |  | Product lifecycle state ID |
| `TaxRateType` | bigint |  | Tax rate type |
| `HMIMIndicator` | int |  | Hazardous material |
| `COODualUseProduct` | int |  | Dual-use product |
| `COODualUseCode` | nvarchar |  | Dual-use code |
| `PreventPhysicalDimensionSync` | int |  | Prevent synchronization of physical dimensions |
| `CostBOMLevel` | int |  | Cost BOM level |
| `EngChgStandardVersionId` | nvarchar |  | Eng chg standard version ID |
| `EngChgAltVersionId` | nvarchar |  | Eng chg alt version ID |
| `StandardInventFlavorId` | nvarchar |  | Standard inventory flavor ID |
| `AltInventFlavorId` | nvarchar |  | Alt inventory flavor ID |
| `RevRecDefaultRevenueRecognitionSchedule` | nvarchar |  | Revenue recognition default revenue recognition schedule |
| `RevRecExcludeFromCarveOut` | int |  | Revenue recognition exclude from carve out |
| `RevRecMedianPrice` | int |  | Revenue recognition median price |
| `RevRecMedianPriceMaximumTolerance` | numeric |  | Revenue recognition median price maximum tolerance |
| `RevRecMedianPriceMinimumTolerance` | numeric |  | Revenue recognition median price minimum tolerance |
| `RevRecRevenueRecognitionEnabled` | int |  | Revenue recognition revenue recognition enabled |
| `RevRecRevenueType` | int |  | Revenue recognition revenue type |
| `RevRecBundle` | int |  | Revenue recognition bundle |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CostGroupId` | [`BOMCostGroup`](16-uretim.md#bomcostgroup) | matches CostGroupId |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `InventFiscalLIFOGroup` | [`InventFiscalLIFOGroup`](14-stok.md#inventfiscallifogroup) | matches RecId |
| `ItemBuyerGroupId` | [`InventBuyerGroup`](#inventbuyergroup) | matches Group |
| `OrigCountryRegionId` | [`LogisticsAddressCountryRegion`](22-kurulus-adres.md#logisticsaddresscountryregion) | matches CountryRegionId |
| `PrimaryVendorId` | [`VendTable`](05-satici.md#vendtable) | matches AccountNum |
| `Product` | [`EcoResProduct`](#ecoresproduct) | matches RecId |

## InventTableModule

Purchase, inventory and sales price and unit of an item

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `EmptyString`, `RetailInventoryAvailabilityBuffer`, `RetailInventoryAvailabilityLevelProfile`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AllocateMarkup` | int |  | Allocate markup |
| `EndDisc` | int |  | End discount |
| `InterCompanyBlocked` | int |  | Blocked for intercompany |
| `ItemId` | nvarchar |  | Item number |
| `LineDisc` | nvarchar |  | Line discount |
| `Markup` | numeric |  | Markup |
| `MarkupGroupId` | nvarchar |  | Markup group |
| `ModuleType` | int |  | Module type |
| `MultiLineDisc` | nvarchar |  | Multi line discount |
| `OverDeliveryPct` | numeric |  | Over delivery percent |
| `PDSPricingPrecision` | int |  | Decimal places of the price |
| `Price` | numeric |  | Price |
| `PriceDate` | datetime |  | Price date |
| `PriceQty` | numeric |  | Price quantity |
| `PriceUnit` | numeric |  | Price unit |
| `SuppItemGroupId` | nvarchar |  | Supp item group ID |
| `TaxItemGroupId` | nvarchar |  | Tax item group ID |
| `UnderDeliveryPct` | numeric |  | Under delivery percent |
| `UnitId` | nvarchar |  | Unit ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemId` | [`InventTable`](#inventtable) | matches ItemId |
| `TaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |

## InventItemGroup

Item groups

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `RetailSAFTStandardVATCode`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TaxItemGroupIdSales` | nvarchar |  | Item sales tax group for sales |
| `ItemGroupId` | nvarchar |  | Item group ID |
| `LoadTemplateId` | nvarchar |  | Load template ID |
| `Name` | nvarchar |  | Name |
| `StandardItemAllocateId` | nvarchar |  | Default allocation key |
| `TaxItemGroupIdPurch` | nvarchar |  | Item sales tax group for purchasing |
| `RevRecDefaultRevenueRecognitionSchedule` | nvarchar |  | Revenue recognition default revenue recognition schedule |
| `RevRecExcludeFromCarveOut` | int |  | Revenue recognition exclude from carve out |
| `RevRecMedianPrice` | int |  | Revenue recognition median price |
| `RevRecMedianPriceMaximumTolerance` | numeric |  | Revenue recognition median price maximum tolerance |
| `RevRecMedianPriceMinimumTolerance` | numeric |  | Revenue recognition median price minimum tolerance |
| `RevRecRevenueRecognitionEnabled` | int |  | Revenue recognition revenue recognition enabled |
| `RevRecRevenueType` | int |  | Revenue recognition revenue type |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## InventItemGroupItem

Item group of an item

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `ItemGroupDataAreaId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ItemDataAreaId` | nvarchar |  | Item data area ID |
| `ItemGroupId` | nvarchar |  | Item group ID |
| `ItemId` | nvarchar |  | Item number |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemGroupId` | [`InventItemGroup`](#inventitemgroup) | matches ItemGroupId |
| `ItemId` | [`InventTable`](#inventtable) | matches ItemId |

## InventModelGroup

Item model (valuation) groups

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `InclPhysicalValueInCost`, `MandatoryDeduct`, `MandatoryPick`, `MandatoryReceive`, `MandatoryRegister`, `MCRReservation`, `PdsCheck`, `PdsConsReq`, `PdsPickCriteria`, `PdsReqVendBatchDetail`, `PostOnhandFinancial`, `PostOnhandPhysical`, `PostPhysicalPurchase`, `PostPhysicalRevenue`, `ReserveByDate`, `ReserveReversed`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `InventModel` | int |  | Inventory model (FIFO, LIFO, average, standard) |
| `ModelGroupId` | nvarchar |  | Model group ID |
| `Name` | nvarchar |  | Name |
| `NegativeFinancial` | int |  | Is negative financial inventory allowed? |
| `NegativePhysical` | int |  | Is negative physical inventory allowed? |
| `PdsDispositionCode` | nvarchar |  | Disposition code |
| `PdsSameLot` | int |  | Same lot |
| `PdsVendorCheckItem` | int |  | Vendor check item |
| `QuarantineControl` | int |  | Quarantine control |
| `StandardCost` | int |  | Is it standard cost? |
| `StockedProduct` | int |  | Stocked product |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## InventModelGroupItem

Item model group of an item

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `ModelGroupDataAreaId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ItemDataAreaId` | nvarchar |  | Item data area ID |
| `ItemId` | nvarchar |  | Item number |
| `ModelGroupId` | nvarchar |  | Model group ID |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemId` | [`InventTable`](#inventtable) | matches ItemId |
| `ModelGroupId` | [`InventModelGroup`](#inventmodelgroup) | matches ModelGroupId |

## InventItemBarcode

Item barcodes

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `RetailShowForItem`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `barcodeSetupId` | nvarchar |  | Barcode setup ID |
| `Blocked` | int |  | Blocked |
| `description` | nvarchar |  | Description |
| `inventDimId` | nvarchar |  | Inventory dimension ID |
| `itemBarCode` | nvarchar |  | Barcode |
| `itemId` | nvarchar |  | Item number |
| `qty` | numeric |  | Quantity |
| `RetailVariantId` | nvarchar |  | Retail variant ID |
| `UnitID` | nvarchar |  | Unit ID |
| `useForInput` | int |  | Used for scanning? |
| `useForPrinting` | int |  | Used for printing? |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `barcodeSetupId` | [`BarcodeSetup`](#barcodesetup) | matches barcodeSetupId |
| `inventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |

## InventItemGTIN

Item GTIN codes

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `GlobalTradeItemNumber`, `GTINSetup`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `description` | nvarchar |  | Description |
| `inventDimId` | nvarchar |  | Inventory dimension ID |
| `itemId` | nvarchar |  | Item number |
| `UnitId` | nvarchar |  | Unit ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `inventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |

## InventItemPrice

Active item costs and prices

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ActivationDate`, `StdCostTransDate`, `StdCostVoucher`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CostingType` | int |  | Costing type |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `ItemId` | nvarchar |  | Item number |
| `Markup` | numeric |  | Markup |
| `Price` | numeric |  | Price |
| `PriceAllocateMarkup` | int |  | Price allocate markup |
| `PriceCalcId` | nvarchar |  | Price calculation ID |
| `PriceQty` | numeric |  | Price quantity |
| `PriceType` | int |  | Price type |
| `PriceUnit` | numeric |  | Price unit |
| `UnitID` | nvarchar |  | Unit ID |
| `VersionId` | nvarchar |  | Version ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](#inventtable) | matches ItemId |

## InventItemPriceSim

Pending item costs and prices

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FromDate` | datetime |  | From date |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `ItemId` | nvarchar |  | Item number |
| `Markup` | numeric |  | Markup |
| `Price` | numeric |  | Price |
| `PriceAllocateMarkup` | int |  | Price allocate markup |
| `PriceCalcId` | nvarchar |  | Price calculation ID |
| `PriceQty` | numeric |  | Price quantity |
| `PriceType` | int |  | Price type |
| `PriceUnit` | numeric |  | Price unit |
| `UnitID` | nvarchar |  | Unit ID |
| `VersionId` | nvarchar |  | Version ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](#inventtable) | matches ItemId |

## InventItemSalesSetup

Sales order settings of an item

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `OverrideSalesLeadTime`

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
| `DeliveryDateControlType` | int |  | Delivery date control type |
| `HighestQty` | numeric |  | Highest quantity |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `InventDimIdDefault` | nvarchar |  | Inventory dim ID default |
| `ItemId` | nvarchar |  | Item number |
| `LeadTime` | int |  | Lead time |
| `LowestQty` | numeric |  | Lowest quantity |
| `MandatoryInventLocation` | int |  | Mandatory warehouse |
| `MandatoryInventSite` | int |  | Mandatory site |
| `MultipleQty` | numeric |  | Multiple quantity |
| `Override` | int |  | Override |
| `StandardQty` | numeric |  | Standard quantity |
| `Stopped` | int |  | Stopped |
| `Sequence` | bigint |  | Sequence |
| `OverrideDefaultStorageDimensions` | int |  | Override default storage dimensions |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `InventDimIdDefault` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](#inventtable) | matches ItemId |

## InventItemPurchSetup

Purchase order settings of an item

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CalendarDays` | int |  | Calendar days |
| `HighestQty` | numeric |  | Highest quantity |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `InventDimIdDefault` | nvarchar |  | Inventory dim ID default |
| `ItemId` | nvarchar |  | Item number |
| `LeadTime` | int |  | Lead time |
| `LowestQty` | numeric |  | Lowest quantity |
| `MandatoryInventLocation` | int |  | Mandatory warehouse |
| `MandatoryInventSite` | int |  | Mandatory site |
| `MultipleQty` | numeric |  | Multiple quantity |
| `Override` | int |  | Override |
| `StandardQty` | numeric |  | Standard quantity |
| `Stopped` | int |  | Stopped |
| `Sequence` | bigint |  | Sequence |
| `OverrideDefaultStorageDimensions` | int |  | Override default storage dimensions |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `InventDimIdDefault` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](#inventtable) | matches ItemId |

## InventItemInventSetup

Inventory order settings of an item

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
| `CalendarDays` | int |  | Calendar days |
| `DeliveryDateControlType` | int |  | Delivery date control type |
| `HighestQty` | numeric |  | Highest quantity |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `InventDimIdDefault` | nvarchar |  | Inventory dim ID default |
| `ItemId` | nvarchar |  | Item number |
| `LeadTime` | int |  | Lead time |
| `LowestQty` | numeric |  | Lowest quantity |
| `MandatoryInventLocation` | int |  | Mandatory warehouse |
| `MandatoryInventSite` | int |  | Mandatory site |
| `MultipleQty` | numeric |  | Multiple quantity |
| `Override` | int |  | Override |
| `StandardQty` | numeric |  | Standard quantity |
| `Stopped` | int |  | Stopped |
| `Sequence` | bigint |  | Sequence |
| `OverrideDefaultStorageDimensions` | int |  | Override default storage dimensions |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `InventDimIdDefault` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](#inventtable) | matches ItemId |

## InventItemLocation

Warehouse settings of an item

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `wMSPickingLocation`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CountGroupId` | nvarchar |  | Count group ID |
| `inventDimId` | nvarchar |  | Inventory dimension ID |
| `ItemId` | nvarchar |  | Item number |
| `WMSLocationIdDefaultIssue` | nvarchar |  | Location ID default issue |
| `WMSLocationIdDefaultReceipt` | nvarchar |  | Location ID default receipt |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `inventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](#inventtable) | matches ItemId |

## InventBuyerGroup

Buyer groups

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `Group` | nvarchar |  | Group |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## BarcodeSetup

Barcode setup

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `fontName`, `fontSize`, `RetailBarcodeMask`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `barcodeSetupId` | nvarchar |  | Barcode setup ID |
| `barcodeType` | int |  | Barcode type |
| `description` | nvarchar |  | Description |
| `maximumLength` | int |  | Maximum length |
| `minimumLength` | int |  | Minimum length |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## UnitOfMeasure

Units of measure

> This table was not found in the source; only its well-known fields are listed.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Symbol` | nvarchar |  | Unit symbol (unit code used on documents) * |
| `RecId` | bigint |  | Record ID (primary key) |

## UnitOfMeasureConversion

Unit of measure conversions

> This table was not found in the source; only its well-known fields are listed.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FromUnitOfMeasure` | bigint |  | From unit (UnitOfMeasure.RecId) * |
| `ToUnitOfMeasure` | bigint |  | To unit (UnitOfMeasure.RecId) * |
| `Factor` | numeric |  | Conversion factor * |
| `Numerator` | int |  | Numerator * |
| `Denominator` | int |  | Denominator * |
| `Product` | bigint |  | Product, for product-specific conversions * |
| `RecId` | bigint |  | Record ID (primary key) |

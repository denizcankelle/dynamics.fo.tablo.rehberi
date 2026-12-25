# Fixed Assets

[← Home](../README.md) · [Türkçe](../../moduller/08-duran-varlik.md) · 19 tables

| Table | Description |
|---|---|
| [`AssetTable`](#assettable) | Fixed asset master |
| [`AssetGroup`](#assetgroup) | Fixed asset groups |
| [`AssetBook`](#assetbook) | Books and depreciation data of an asset |
| [`AssetBookTable`](#assetbooktable) | Fixed asset book definitions |
| [`AssetGroupBookSetup`](#assetgroupbooksetup) | Book setup of an asset group |
| [`AssetTrans`](#assettrans) | Fixed asset transactions (acquisition, depreciation, disposal) |
| [`AssetDepreciationProfile`](#assetdepreciationprofile) | Depreciation profiles |
| [`AssetDepreciationProfileSpec`](#assetdepreciationprofilespec) | Manual depreciation schedule |
| [`AssetLedger`](#assetledger) | Fixed asset posting profiles |
| [`AssetLedgerAccounts`](#assetledgeraccounts) | Accounts of a fixed asset posting profile |
| [`AssetLocation`](#assetlocation) | Asset locations |
| [`AssetMajorType`](#assetmajortype) | Asset major types |
| [`AssetCondition`](#assetcondition) | Asset conditions |
| [`AssetLending`](#assetlending) | Assets on loan |
| [`AssetAddition`](#assetaddition) | Fixed asset additions |
| [`AssetTransferHistory`](#assettransferhistory) | History of asset transfers |
| [`AssetBudget`](#assetbudget) | Fixed asset budget |
| [`AssetParameters`](#assetparameters) | Fixed asset parameters |
| [`AssetDisposalParameters`](#assetdisposalparameters) | Disposal accounts |

## AssetTable

Fixed asset master

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `AssessmentNO`, `AssessmentTaxNO`, `ReturnOnInvestmentsNO`, `SubventionNO`, `SubventionTaxFreeNO`, `TaxCountyNO`, `ValueAt19840101NO`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AcquisitionValueNO` | numeric |  | Acquisition value (Norway) |
| `AssetActivityCode` | bigint |  | Asset activity code |
| `AssetGroup` | nvarchar |  | Asset group |
| `AssetId` | nvarchar |  | Asset ID |
| `AssetPropertyGroup` | bigint |  | Asset property group |
| `AssetReplaceCost` | numeric |  | Asset replace cost |
| `AssetType` | int |  | Asset type |
| `Barcode` | nvarchar |  | Barcode |
| `Condition` | nvarchar |  | Condition |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `Department` | bigint |  | Department |
| `DisposalRestriction` | nvarchar |  | Disposal restriction |
| `Documents` | nvarchar |  | Documents |
| `GISReferenceNumber` | nvarchar |  | Geographic information system reference |
| `GuaranteeDate` | datetime |  | Guarantee date |
| `InsuranceAgent` | nvarchar |  | Insurance agent |
| `InsuranceDate1` | datetime |  | Insurance date 1 |
| `InsuranceDate2` | datetime |  | Insurance date 2 |
| `InsurancePolicyNum` | nvarchar |  | Insurance policy number |
| `InsuranceVendor` | nvarchar |  | Insurance vendor |
| `InsuredAtMarketValue` | int |  | Insured at market value |
| `InsuredValue` | numeric |  | Insured value |
| `IsMissing` | int |  | Is missing? |
| `LastFactorUpdateDate` | datetime |  | Last factor update date |
| `LastMaintenance` | datetime |  | Last maintenance |
| `Lease` | nvarchar |  | Lease |
| `Location` | nvarchar |  | Location |
| `LocationMemo` | nvarchar |  | Location memo |
| `MainAssetId` | nvarchar |  | Main asset ID |
| `MaintenanceInfo1` | nvarchar |  | Maintenance info 1 |
| `MaintenanceInfo2` | nvarchar |  | Maintenance info 2 |
| `MaintenanceInfo3` | nvarchar |  | Maintenance info 3 |
| `MajorType` | nvarchar |  | Major type |
| `Make` | nvarchar |  | Make |
| `Model` | nvarchar |  | Model |
| `ModelYear` | nvarchar |  | Model year |
| `Name` | nvarchar |  | Name |
| `NameAlias` | nvarchar |  | Name alias |
| `NextMaintenance` | datetime |  | Next maintenance date |
| `Notes` | nvarchar |  | Notes |
| `ParcelId` | nvarchar |  | Parcel ID |
| `PhysicalInventory` | datetime |  | Date of the last physical inventory |
| `PolicyAmount` | numeric |  | Policy amount |
| `PolicyExpiration` | datetime |  | Policy expiration |
| `PropertyType` | int |  | Property type |
| `PurchLineRecId` | bigint |  | Purchase line record reference |
| `Quantity` | numeric |  | Quantity |
| `Reference` | nvarchar |  | Reference |
| `RoomNumber` | nvarchar |  | Room number |
| `SerialNum` | nvarchar |  | Serial number |
| `SortingId` | nvarchar |  | Sorting ID |
| `SortingId2` | nvarchar |  | Sorting ID 2 |
| `SortingId3` | nvarchar |  | Sorting ID 3 |
| `TechInfo1` | nvarchar |  | Tech info 1 |
| `TechInfo2` | nvarchar |  | Tech info 2 |
| `TechInfo3` | nvarchar |  | Tech info 3 |
| `TitleHolder` | nvarchar |  | Title holder |
| `UnitCost` | numeric |  | Unit cost |
| `UnitOfMeasure` | nvarchar |  | Unit of measure |
| `WorkerContactName` | bigint |  | Worker contact name |
| `WorkerResponsible` | bigint |  | Worker responsible |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AssetGroup` | [`AssetGroup`](#assetgroup) | matches GroupId |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |

## AssetGroup

Fixed asset groups

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `AutoNumberBarcode`, `AutoNumberSequenceTable`, `BarcodeNumberSequenceTable`, `GISLayerId`, `InsuredValueFactor`, `ReplacementCostFactor`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AssetType` | int |  | Asset type |
| `AutoNumber` | int |  | Auto number |
| `CapitalizationThreshold` | numeric |  | Capitalization threshold |
| `GroupId` | nvarchar |  | Group ID |
| `Location` | nvarchar |  | Location |
| `MajorType` | nvarchar |  | Major type |
| `Name` | nvarchar |  | Name |
| `PropertyType` | int |  | Property type |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## AssetBook

Books and depreciation data of an asset

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AcquisitionDate` | datetime |  | Acquisition date |
| `AcquisitionMethod` | nvarchar |  | Acquisition method |
| `AcquisitionPrice` | numeric |  | Acquisition price |
| `AssetFairValue` | numeric |  | Fair value of the asset |
| `AssetGroup` | nvarchar |  | Asset group |
| `AssetId` | nvarchar |  | Asset ID |
| `BookId` | nvarchar |  | Book ID |
| `CheckMaxPercentRB` | int |  | Check max percent RB |
| `ConsumptionFactorId` | nvarchar |  | Consumption factor code |
| `ConsumptionQtyEstimated` | numeric |  | Estimated consumption quantity |
| `ConsumptionUnitId` | nvarchar |  | Consumption unit |
| `CustAccount` | nvarchar |  | Customer account |
| `CustInvoiceId` | nvarchar |  | Customer invoice ID |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `Depreciation` | int |  | Depreciation |
| `DepreciationAmountUnit` | numeric |  | Depreciation per unit |
| `DepreciationConvention` | int |  | Depreciation convention |
| `DepreciationStartDate` | datetime |  | Depreciation start date |
| `DisposalDate` | datetime |  | Disposal date |
| `ExceedingNetBookValue` | int |  | Exceeding net book value |
| `IsDisposalSameYear` | int |  | Is disposal same year? |
| `IsTrueUpDepreciation` | int |  | Is true up depreciation? |
| `LastDepreciationDate` | datetime |  | Last depreciation date |
| `LastDepreciationDateExtraOrd` | datetime |  | Last extraordinary depreciation date |
| `LifeTime` | int |  | Life time |
| `LifeTimeRest` | numeric |  | Remaining lifetime (periods) |
| `MaxPercentRB` | numeric |  | Maximum percentage for reducing balance |
| `NegativeNetBookValue` | int |  | Negative net book value |
| `PostingProfile` | nvarchar |  | Posting profile |
| `PurchId` | nvarchar |  | Purchase ID |
| `RBSLFactor` | numeric |  | Reducing balance factor of the straight-line rate |
| `ReplacementDate` | datetime |  | Replacement date |
| `ReserveTypeId` | nvarchar |  | Reserve type |
| `RevaluationGroupId` | nvarchar |  | Revaluation group ID |
| `SaleValue` | numeric |  | Sale value |
| `ScrapValue` | numeric |  | Scrap value |
| `ServiceLife` | numeric |  | Service life |
| `SortingId` | nvarchar |  | Sorting ID |
| `SortingId2` | nvarchar |  | Sorting ID 2 |
| `SortingId3` | nvarchar |  | Sorting ID 3 |
| `Status` | int |  | Status |
| `UsedFromDate` | datetime |  | Used from date |
| `VendAccount` | nvarchar |  | Vendor account |
| `VendInvoiceId` | nvarchar |  | Vendor invoice number |
| `DepreciationProfile` | nvarchar |  | Depreciation profile |
| `DepreciationAltProfile` | nvarchar |  | Depreciation alt profile |
| `DepreciationExtProfile` | nvarchar |  | Depreciation ext profile |
| `AcquisitionPriceReportingCurrency` | numeric |  | Acquisition price (reporting currency) |
| `ScrapValueReportingCurrency` | numeric |  | Scrap value in the reporting currency |
| `DepreciationAmountUnitReportingCurrency` | numeric |  | Depreciation per unit in the reporting currency |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AssetGroup` | [`AssetGroup`](#assetgroup) | matches GroupId |
| `AssetId` | [`AssetTable`](#assettable) | matches AssetId |
| `BookId` | [`AssetBookTable`](#assetbooktable) | matches BookId |
| `CustAccount` | [`CustTable`](04-musteri.md#custtable) | matches AccountNum |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `PostingProfile` | [`AssetLedger`](#assetledger) | matches PostingProfile |
| `PurchId` | [`PurchTable`](12-satinalma.md#purchtable) | matches PurchId |
| `VendAccount` | [`VendTable`](05-satici.md#vendtable) | matches AccountNum |

## AssetBookTable

Fixed asset book definitions

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `NetBookValueRest`, `RoundOffDepreciation`, `RoundOffDepreciationReportingCurrency`, `NetBookValueRestReportingCurrency`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BookId` | nvarchar |  | Book ID |
| `CurrentOperationsTax` | int |  | Posting layer of the journal (current, operations, tax) |
| `Depreciation` | int |  | Depreciation |
| `DepreciationProfile` | nvarchar |  | Depreciation profile |
| `DepreciationAltProfile` | nvarchar |  | Depreciation alt profile |
| `DepreciationExtProfile` | nvarchar |  | Depreciation ext profile |
| `Description` | nvarchar |  | Description |
| `ExceedingNetBookValue` | int |  | Exceeding net book value |
| `FiscalCalendar` | bigint |  | Fiscal calendar |
| `IsTrueUpDepreciation` | int |  | Is true up depreciation? |
| `NegativeNetBookValue` | int |  | Negative net book value |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FiscalCalendar` | [`FiscalCalendar`](01-genel-muhasebe.md#fiscalcalendar) | matches RecId |

## AssetGroupBookSetup

Book setup of an asset group

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `DepreciationGroupId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AssetGroup` | nvarchar |  | Asset group |
| `BookId` | nvarchar |  | Book ID |
| `Depreciation` | int |  | Depreciation |
| `DepreciationConvention` | int |  | Depreciation convention |
| `DepreciationProfile` | nvarchar |  | Depreciation profile |
| `DepreciationAltProfile` | nvarchar |  | Depreciation alt profile |
| `DepreciationExtProfile` | nvarchar |  | Depreciation ext profile |
| `LifeTime` | int |  | Life time |
| `ServiceLife` | numeric |  | Service life |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AssetGroup` | [`AssetGroup`](#assetgroup) | matches GroupId |
| `BookId` | [`AssetBookTable`](#assetbooktable) | matches BookId |

## AssetTrans

Fixed asset transactions (acquisition, depreciation, disposal)

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AmountCur` | numeric |  | Amount in transaction currency |
| `AmountMST` | numeric |  | Amount in company currency |
| `Approver` | bigint |  | Approver |
| `AssetGroup` | nvarchar |  | Asset group |
| `AssetId` | nvarchar |  | Asset ID |
| `BookId` | nvarchar |  | Book ID |
| `ConsumptionQty` | numeric |  | Consumption quantity |
| `CurrencyCode` | nvarchar |  | Currency code |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `IsPriorYear` | int |  | Is prior year? |
| `LedgerDimension` | bigint |  | Account and dimension combination (LedgerDimension) |
| `PostingProfile` | nvarchar |  | Posting profile |
| `ReasonRefRecId` | bigint |  | Reason record reference |
| `Reclassification` | int |  | Reclassification |
| `ReserveTransferDone` | int |  | Reserve transfer done |
| `ReserveTransId` | bigint |  | Reserve transaction ID |
| `RevaluationAmount` | numeric |  | Revaluation amount |
| `RevaluationDone` | int |  | Revaluation done |
| `RevaluationTrans` | int |  | Revaluation transaction |
| `RevaluedTransID` | bigint |  | Revalued transaction ID |
| `TransDate` | datetime |  | Transaction date |
| `TransType` | int |  | Transaction type |
| `Txt` | nvarchar |  | Description text |
| `Voucher` | nvarchar |  | Voucher number |
| `CashDiscBaseTransId` | bigint |  | Cash discount base transaction ID |
| `CashDiscBaseAmountMST` | numeric |  | Cash discount base amount (company currency) |
| `DisposalTransaction` | int |  | Disposal transaction |
| `InterestAmount` | numeric |  | Interest amount |
| `ReportingCurrencyAmount` | numeric |  | Reporting currency amount |
| `IsReportingCurrencyAmountUpdated` | int |  | Is reporting currency amount updated? |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AssetGroup` | [`AssetGroup`](#assetgroup) | matches GroupId |
| `AssetId` | [`AssetTable`](#assettable) | matches AssetId |
| `BookId` | [`AssetBookTable`](#assetbooktable) | matches BookId |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |
| `PostingProfile` | [`AssetLedger`](#assetledger) | matches PostingProfile |

## AssetDepreciationProfile

Depreciation profiles

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `Accrual`, `AssetEndDependOnServiceLife`, `CalculationBase`, `DepreciationYear`, `Method`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Interval` | int |  | Interval |
| `Name` | nvarchar |  | Name |
| `Percentage` | numeric |  | Percentage |
| `Profile` | nvarchar |  | Profile |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## AssetDepreciationProfileSpec

Manual depreciation schedule

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Interval` | int |  | Interval |
| `Percentage` | numeric |  | Percentage |
| `Profile` | nvarchar |  | Profile |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## AssetLedger

Fixed asset posting profiles

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | nvarchar |  | Name |
| `PostingProfile` | nvarchar |  | Posting profile |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## AssetLedgerAccounts

Accounts of a fixed asset posting profile

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `AssetAllocationRule`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountCode` | int |  | Account code |
| `AccountRelation` | nvarchar |  | Account relation |
| `BookId` | nvarchar |  | Book ID |
| `LedgerDimension` | bigint |  | Account and dimension combination (LedgerDimension) |
| `OffsetLedgerDimension` | bigint |  | Offset account |
| `PostingProfile` | nvarchar |  | Posting profile |
| `TransType` | int |  | Transaction type |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BookId` | [`AssetBookTable`](#assetbooktable) | matches BookId |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |
| `OffsetLedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |
| `PostingProfile` | [`AssetLedger`](#assetledger) | matches PostingProfile |

## AssetLocation

Asset locations

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Location` | nvarchar |  | Location |
| `LogisticsLocation` | bigint |  | Logistics location |
| `Name` | nvarchar |  | Name |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `LogisticsLocation` | [`LogisticsLocation`](22-kurulus-adres.md#logisticslocation) | matches RecId |

## AssetMajorType

Asset major types

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `MajorType` | nvarchar |  | Major type |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## AssetCondition

Asset conditions

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Condition` | nvarchar |  | Condition |
| `Description` | nvarchar |  | Description |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## AssetLending

Assets on loan

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ActualReturn`, `ExpectedReturn`, `LendingDate`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AssetId` | nvarchar |  | Asset ID |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `LocationId` | nvarchar |  | Location ID |
| `PostingProfile` | nvarchar |  | Posting profile |
| `Worker` | bigint |  | Worker |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AssetId` | [`AssetTable`](#assettable) | matches AssetId |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `PostingProfile` | [`AssetLedger`](#assetledger) | matches PostingProfile |

## AssetAddition

Fixed asset additions

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `AdditionNumber`, `AdditionRecNumber`, `Comments`, `IncreaseServiceLife`, `PaymentId`, `PODate`, `Serial`, `TechnicalInfo`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AcquisitionDate` | datetime |  | Acquisition date |
| `AssetId` | nvarchar |  | Asset ID |
| `BarCode` | nvarchar |  | Barcode |
| `Date` | datetime |  | Date |
| `Invoice` | nvarchar |  | Invoice |
| `InvoiceDate` | datetime |  | Invoice date |
| `Make` | nvarchar |  | Make |
| `Model` | nvarchar |  | Model |
| `ModelYear` | nvarchar |  | Model year |
| `Name` | nvarchar |  | Name |
| `PaymentDate` | datetime |  | Payment date |
| `PhysicalInventory` | datetime |  | Date of the last physical inventory |
| `PurchaseOrder` | nvarchar |  | Purchase order |
| `Quantity` | numeric |  | Quantity |
| `UnitCost` | numeric |  | Unit cost |
| `UOM` | nvarchar |  | UOM |
| `Voucher` | nvarchar |  | Voucher number |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AssetId` | [`AssetTable`](#assettable) | matches AssetId |

## AssetTransferHistory

History of asset transfers

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `FromDimension`, `ToDimension`, `TransferComment`, `TransferDate`, `TransferSequenceNumber`, `TransferValue`, `TransferValueReportingCurrency`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AssetId` | nvarchar |  | Asset ID |
| `BookId` | nvarchar |  | Book ID |
| `Voucher` | nvarchar |  | Voucher number |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AssetId` | [`AssetTable`](#assettable) | matches AssetId |
| `BookId` | [`AssetBookTable`](#assetbooktable) | matches BookId |

## AssetBudget

Fixed asset budget

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AmountCur` | numeric |  | Amount in transaction currency |
| `AssetId` | nvarchar |  | Asset ID |
| `BookId` | nvarchar |  | Book ID |
| `BudgetModel` | nvarchar |  | Budget model |
| `BudgetPostingStatus` | int |  | Budget posting status |
| `ConsumptionQty` | numeric |  | Consumption quantity |
| `CurrencyCode` | nvarchar |  | Currency code |
| `LedgerDimension` | bigint |  | Account and dimension combination (LedgerDimension) |
| `OffsetLedgerDimension` | bigint |  | Offset account |
| `TransDate` | datetime |  | Transaction date |
| `TransType` | int |  | Transaction type |
| `txt` | nvarchar |  | Description text |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AssetId` | [`AssetTable`](#assettable) | matches AssetId |
| `BookId` | [`AssetBookTable`](#assetbooktable) | matches BookId |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |
| `OffsetLedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |

## AssetParameters

Fixed asset parameters

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `Acquisition`, `AcquisitionAdj`, `AssetAllowAcqPostingPO`, `AssetAllowAutoCreate`, `AssetAllowCreate`, `AssetChanges`, `AssetUserGroupIdPostPO`, `BarcodeEqualsAssetNumber`, `BookIdDefault`, `CapitalReserve`, `CapitalReserveTransfer`, `ConsiderCapitalizationThreshold`, `DeductCashDisc`, `DepreciationAdj`, `DepreciationMin`, `DerogatoryDecrease`, `DerogatoryIncrease`, `DisposalSale`, `DisposalScrap`, `EnableDepreciationMethods`, `EnableDepreciationPolicy`, `ExtraOrdinaryDepreciation`, `InventJournalNameId`, `IsAutomaticPosting`, `IsProratedDepreciation`, `MultiAcquisition`, `Revaluation`, `WriteDownAdj`, `WriteUpAdj`, `DepreciationMinReportingCurrency`, `ReportingCurrencyAmountUpdatesComplete`, `DefaultMaintenanceFunctionalLocation`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AutoNumber` | int |  | Auto number |
| `CapitalizationThreshold` | numeric |  | Capitalization threshold |
| `CheckMaxPercentRB` | int |  | Check max percent RB |
| `Depreciation` | int |  | Depreciation |
| `IsDisposalSameYear` | int |  | Is disposal same year? |
| `Key` | int |  | Key |
| `LedgerDimension` | bigint |  | Account and dimension combination (LedgerDimension) |
| `PostingProfile` | nvarchar |  | Posting profile |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |
| `PostingProfile` | [`AssetLedger`](#assetledger) | matches PostingProfile |

## AssetDisposalParameters

Disposal accounts

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `AssetCode`, `AssetRelation`, `PostValue`, `SoldScrap`, `ValueType`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BookId` | nvarchar |  | Book ID |
| `LedgerDimension` | bigint |  | Account and dimension combination (LedgerDimension) |
| `OffsetLedgerDimension` | bigint |  | Offset account |
| `PostingProfile` | nvarchar |  | Posting profile |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BookId` | [`AssetBookTable`](#assetbooktable) | matches BookId |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |
| `OffsetLedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |
| `PostingProfile` | [`AssetLedger`](#assetledger) | matches PostingProfile |

# Project Management

[← Home](../README.md) · [Türkçe](../../moduller/18-proje.md) · 37 tables

| Table | Description |
|---|---|
| [`ProjTable`](#projtable) | Projects |
| [`ProjGroup`](#projgroup) | Project groups |
| [`ProjInvoiceTable`](#projinvoicetable) | Project contracts |
| [`ProjFundingSource`](#projfundingsource) | Project funding sources |
| [`ProjCategory`](#projcategory) | Project categories |
| [`ProjCategoryGroup`](#projcategorygroup) | Project category groups |
| [`ProjJournalTable`](#projjournaltable) | Project journal header |
| [`ProjJournalTrans`](#projjournaltrans) | Project journal lines |
| [`ProjEmplTrans`](#projempltrans) | Hour transactions |
| [`ProjCostTrans`](#projcosttrans) | Expense transactions |
| [`ProjItemTrans`](#projitemtrans) | Item transactions |
| [`ProjRevenueTrans`](#projrevenuetrans) | Fee transactions |
| [`ProjOnAccTrans`](#projonacctrans) | On-account transactions |
| [`ProjTransPosting`](#projtransposting) | Ledger postings of project transactions |
| [`ProjEmplTransSale`](#projempltranssale) | Sales values of hour transactions |
| [`ProjCostTransSale`](#projcosttranssale) | Sales values of expense transactions |
| [`ProjInvoiceJour`](#projinvoicejour) | Project invoice header |
| [`ProjInvoiceEmpl`](#projinvoiceempl) | Hours on a project invoice |
| [`ProjInvoiceCost`](#projinvoicecost) | Expenses on a project invoice |
| [`ProjInvoiceItem`](#projinvoiceitem) | Items on a project invoice |
| [`ProjInvoiceRevenue`](#projinvoicerevenue) | Fees on a project invoice |
| [`ProjInvoiceOnAcc`](#projinvoiceonacc) | On-account amounts on a project invoice |
| [`ProjProposalJour`](#projproposaljour) | Invoice proposal header |
| [`ProjForecastEmpl`](#projforecastempl) | Hour forecasts |
| [`ProjForecastCost`](#projforecastcost) | Expense forecasts |
| [`ProjForecastRevenue`](#projforecastrevenue) | Fee forecasts |
| [`ProjForecastOnAcc`](#projforecastonacc) | On-account forecasts |
| [`ProjBudget`](#projbudget) | Project budget |
| [`ProjBudgetLine`](#projbudgetline) | Project budget lines |
| [`ProjParameters`](#projparameters) | Project parameters |
| [`ProjLineProperty`](#projlineproperty) | Line properties (chargeability) |
| [`ProjHourCostPrice`](#projhourcostprice) | Hour cost prices |
| [`ProjHourSalesPrice`](#projhoursalesprice) | Hour sales prices |
| [`ProjWIPTable`](#projwiptable) | Project estimates |
| [`TSTimesheetTable`](#tstimesheettable) | Timesheet header |
| [`TSTimesheetLine`](#tstimesheetline) | Timesheet lines |
| [`TSTimesheetLineWeek`](#tstimesheetlineweek) | Weekly hours of a timesheet line |

## ProjTable

Projects

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `PSADoInvoiceCost`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ProjId` | nvarchar |  | Project ID |
| `AlternateBudgetProject` | nvarchar |  | Alternate budget project |
| `AssetId` | nvarchar |  | Asset ID |
| `BankDocumentType` | int |  | Bank document type |
| `CertifiedPayroll` | int |  | Certified payroll |
| `CheckBudget` | int |  | Check budget |
| `CompleteScheduled` | int |  | Complete scheduled |
| `Created` | datetime |  | Created |
| `CustAccount` | nvarchar |  | Customer account |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DeliveryLocation` | bigint |  | Delivery location |
| `DlvName` | nvarchar |  | Delivery name |
| `Email` | nvarchar |  | Email |
| `EndDate` | datetime |  | End date |
| `ExtensionDate` | datetime |  | Extension date |
| `Format` | nvarchar |  | Format |
| `Header` | int |  | Header |
| `JobId` | nvarchar |  | Job ID |
| `JobPayType` | int |  | Job pay type |
| `MinTimeIncrement` | numeric |  | Min time increment |
| `Name` | nvarchar |  | Name |
| `OCIP` | int |  | Owner controlled insurance program |
| `OCIPGL` | int |  | Owner controlled insurance covers general liability |
| `ParentId` | nvarchar |  | Parent ID |
| `ProjBudgetaryControlOn` | int |  | Project budgetary control on |
| `ProjBudgetInterval` | int |  | Project budget interval |
| `ProjBudgetManagement` | int |  | Project budget management |
| `ProjBudgetOverrunOption` | int |  | Project budget overrun option |
| `ProjCarryForwardNegativeBudget` | int |  | Project carry forward negative budget |
| `ProjCarryForwardRemainingBudget` | int |  | Project carry forward remaining budget |
| `ProjectedEndDate` | datetime |  | Projected end date |
| `ProjectedStartDate` | datetime |  | Projected start date |
| `ProjGroupId` | nvarchar |  | Project group ID |
| `ProjInvoiceProjId` | nvarchar |  | Project invoice project ID |
| `ProjLedgerPosting` | int |  | Project ledger posting |
| `ProjLinePropertySearch` | int |  | Project line property search |
| `ProjPriceGroup` | nvarchar |  | Project price group |
| `PSAForecastModelId` | nvarchar |  | Forecast model ID |
| `PSAForecastModelIdExternal` | nvarchar |  | Forecast model ID external |
| `PSAInvoiceMethod` | int |  | Invoice method |
| `PSAProjStatus` | int |  | Project status |
| `PSAResSchedStatus` | int |  | Res scheduled status |
| `PSASchedCalendarId` | nvarchar |  | Scheduled calendar ID |
| `PSASchedDuration` | numeric |  | Scheduled duration |
| `PSASchedEffort` | numeric |  | Scheduled effort |
| `PSASchedEndDate` | datetime |  | Scheduled end date |
| `PSASchedFromTime` | int |  | Scheduled from time |
| `PSASchedIgnoreCalendar` | int |  | Scheduled ignore calendar |
| `PSASchedScheduled` | int |  | Scheduled scheduled |
| `PSASchedStartDate` | datetime |  | Scheduled start date |
| `PSASchedToTime` | int |  | Scheduled to time |
| `PSASchedUseDuration` | int |  | Scheduled use duration |
| `RequireActivityExpenseForecast` | int |  | Require activity expense forecast |
| `RequireActivityExpenseTrx` | int |  | Require activity expense trx |
| `RequireActivityHourForecast` | int |  | Require activity hour forecast |
| `RequireActivityHourTrx` | int |  | Require activity hour trx |
| `RequireActivityItemForecast` | int |  | Require activity item forecast |
| `RequireActivityItemTrx` | int |  | Require activity item trx |
| `sortingId` | nvarchar |  | Sorting ID |
| `StartDate` | datetime |  | Start date |
| `Status` | int |  | Status |
| `TaxGroupId` | nvarchar |  | Tax group ID |
| `Template` | int |  | Template |
| `TimePostDetailSummary` | int |  | Time post detail summary |
| `Type` | int |  | Type |
| `UseAlternateProject` | int |  | Use alternate project |
| `UseBudgeting` | int |  | Use budgeting |
| `ValidateProjCategory` | int |  | Validate project category |
| `WIPProject` | nvarchar |  | WIP project |
| `WorkerPSAArchitect` | bigint |  | Worker PSA architect |
| `WorkerResponsible` | bigint |  | Worker responsible |
| `WorkerResponsibleFinancial` | bigint |  | Worker responsible financial |
| `WorkerResponsibleSales` | bigint |  | Worker responsible sales |
| `Description` | nvarchar |  | Description |
| `TemplateApplied` | int |  | Template applied |
| `AlertTimeFrameWeeks` | int |  | Alert time frame weeks |
| `ProjDataSource` | bigint |  | Project data source |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AssetId` | [`AssetTable`](08-duran-varlik.md#assettable) | matches AssetId |
| `CustAccount` | [`CustTable`](04-musteri.md#custtable) | matches AccountNum |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `ProjGroupId` | [`ProjGroup`](#projgroup) | matches ProjGroupId |
| `ProjInvoiceProjId` | [`ProjInvoiceTable`](#projinvoicetable) | matches ProjInvoiceProjId |
| `TaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |

## ProjGroup

Project groups

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `AccruedCostCategoryId`, `CompletePrincip`, `costTransCost`, `CostTransTurnover`, `EmplTransCost`, `EmplTransTurnover`, `ForeseablesLosses`, `InvoicePosting`, `ItemTransCost`, `ItemTransTurnover`, `LedgerPosting`, `MatchingPrincip`, `ProductionCategoryId`, `ProfitCategoryId`, `RevenueTransTurnover`, `SalesPriceMatchingPrincip`, `SalesvalueCategoryId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CheckBudget` | int |  | Check budget |
| `ControlId` | nvarchar |  | Control ID |
| `Name` | nvarchar |  | Name |
| `PeriodId` | nvarchar |  | Period ID |
| `ProjGroupId` | nvarchar |  | Project group ID |
| `ProjLinePropertySearch` | int |  | Project line property search |
| `projType` | int |  | Project type (time and material, fixed price, internal) |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## ProjInvoiceTable

Project contracts

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `EInvoiceLineSpec`, `ForecastInvoiceFrequency`, `ProjEnableAdvancedFunding`, `ProjLockSalesCurrency`, `PSAContractDate`, `PSAContractLines`, `PSAProgressInvoicing`, `PSARetainPercent`, `TransactionCodeId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BankAccount` | nvarchar |  | Bank account |
| `BankCentralBankPurposeCode` | nvarchar |  | Bank central bank purpose code |
| `bankcentralBankPurposeText` | nvarchar |  | Bank central bank purpose text |
| `CashDisc` | nvarchar |  | Cash discount |
| `CurrencyId` | nvarchar |  | Currency ID |
| `CustPurchaseOrder` | nvarchar |  | Customer purchase order |
| `CustRef` | nvarchar |  | Customer reference |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `Description` | nvarchar |  | Description |
| `EInvoiceAccountCode` | nvarchar |  | E-invoice account code |
| `GiroType` | int |  | Giro type |
| `IndividualBuffer` | nvarchar |  | Individual buffer |
| `InvoiceLocation` | bigint |  | Invoice location |
| `ListCodeId` | int |  | List code ID |
| `MinTimeIncrement` | numeric |  | Min time increment |
| `Name` | nvarchar |  | Name |
| `NumberSequenceGroupId` | nvarchar |  | Number sequence group ID |
| `Payment` | nvarchar |  | Terms of payment |
| `Paymentsched` | nvarchar |  | Payment scheduled |
| `PostingProfile` | nvarchar |  | Posting profile |
| `ProjInvoiceProjId` | nvarchar |  | Project invoice project ID |
| `ProjPriceGroup` | nvarchar |  | Project price group |
| `PSARetainScheduleId` | nvarchar |  | Retain schedule ID |
| `SalesResponsible` | bigint |  | Worker responsible sales |
| `TaxGroupId` | nvarchar |  | Tax group ID |
| `TimePostDetailSummary` | int |  | Time post detail summary |
| `ProjDataSource` | bigint |  | Project data source |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CashDisc` | [`CashDisc`](05-satici.md#cashdisc) | matches CashDiscCode |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `Payment` | [`PaymTerm`](05-satici.md#paymterm) | matches PaymTermId |
| `PostingProfile` | [`CustLedger`](04-musteri.md#custledger) | matches PostingProfile |
| `TaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |

## ProjFundingSource

Project funding sources

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `CashDiscountId`, `ContractId`, `EInvoiceLineSpec`, `InvoiceName`, `PaymentscheduleId`, `PaymentTermsId`, `ProjGrant`, `PSACustRetentionTermId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ContactPersonId` | nvarchar |  | Contact person ID |
| `CustAccount` | nvarchar |  | Customer account |
| `CustPurchaseOrder` | nvarchar |  | Customer purchase order |
| `CustRef` | nvarchar |  | Customer reference |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `EInvoiceAccountCode` | nvarchar |  | E-invoice account code |
| `FundingSourceId` | nvarchar |  | Funding source |
| `FundingType` | int |  | Funding type |
| `GiroType` | int |  | Giro type |
| `IndividualBuffer` | nvarchar |  | Individual buffer |
| `InvoiceLocation` | bigint |  | Invoice location |
| `LanguageId` | nvarchar |  | Language ID |
| `NumberSequenceGroupId` | nvarchar |  | Number sequence group ID |
| `Party` | bigint |  | Party (person or organization record) |
| `PostingProfile` | nvarchar |  | Posting profile |
| `PSAInvoiceFormats` | int |  | Invoice formats |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ContactPersonId` | [`ContactPerson`](11-crm.md#contactperson) | matches ContactPersonId |
| `CustAccount` | [`CustTable`](04-musteri.md#custtable) | matches AccountNum |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `Party` | [`DirPartyTable`](22-kurulus-adres.md#dirpartytable) | matches RecId |
| `PostingProfile` | [`CustLedger`](04-musteri.md#custledger) | matches PostingProfile |

## ProjCategory

Project categories

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ProjCategoryEmplOption`, `PSACustPaymentRetention`, `PSAIndirectComponent`, `SetupEstimate`, `SetupSubscription`, `TsAbsence`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Active` | int |  | Active |
| `CategoryGroupId` | nvarchar |  | Category group ID |
| `CategoryId` | nvarchar |  | Category ID |
| `CategoryType` | int |  | Category type |
| `Name` | nvarchar |  | Name |
| `TaxItemGroupId` | nvarchar |  | Tax item group ID |
| `TaxRateType` | bigint |  | Tax rate type |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |

## ProjCategoryGroup

Project category groups

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CategoryGroupId` | nvarchar |  | Category group ID |
| `CategoryType` | int |  | Category type |
| `Name` | nvarchar |  | Name |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## ProjJournalTable

Project journal header

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `PostPayroll`, `PostPL`, `PostWIP`, `ProjQty`, `PSAPeriodEnd`, `PSAPeriodStart`, `StatusNameId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BlockUserGroupId` | nvarchar |  | Block user group ID |
| `BlockUserId` | nvarchar |  | Block user ID |
| `CategoryId` | nvarchar |  | Category ID |
| `DeletePostedLines` | int |  | Delete posted lines |
| `Description` | nvarchar |  | Description |
| `DetailSummary` | int |  | Detail summary |
| `JournalId` | nvarchar |  | Journal ID |
| `JournalIdOriginal` | nvarchar |  | Journal ID original |
| `JournalNameId` | nvarchar |  | Journal name ID |
| `JournalType` | int |  | Journal type |
| `LinePropertyId` | nvarchar |  | Line property ID |
| `NumOfLines` | int |  | Number of lines |
| `Posted` | int |  | Posted |
| `PostedDateTime` | datetime |  | Posted date time |
| `PostedUserId` | nvarchar |  | Posted user ID |
| `ProjId` | nvarchar |  | Project ID |
| `ProjTransDate` | datetime |  | Project transaction date |
| `Resource` | bigint |  | Resource |
| `SalesPrice` | numeric |  | Sales price |
| `SessionId` | int |  | Session ID |
| `SessionLoginDateTime` | datetime |  | Session login date time |
| `Status` | nvarchar |  | Status |
| `SystemBlocked` | int |  | System blocked |
| `TimesheetNbr` | nvarchar |  | Timesheet number |
| `Txt` | nvarchar |  | Description text |
| `VoucherChange` | int |  | Voucher change |
| `VoucherDateChange` | int |  | Voucher date change |
| `VoucherDraw` | int |  | Voucher draw |
| `VoucherNumberSequenceTable` | bigint |  | Voucher number sequence table |
| `Worker` | bigint |  | Worker |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `LinePropertyId` | [`ProjLineProperty`](#projlineproperty) | matches LinePropertyId |
| `ProjId` | [`ProjTable`](#projtable) | matches ProjId |

## ProjJournalTrans

Project journal lines

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ProjPriceGroupID`, `EntAssetWorkOrderLine`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ActivityNumber` | nvarchar |  | Activity number |
| `CategoryId` | nvarchar |  | Category ID |
| `CostPrice` | numeric |  | Cost price |
| `CurrencyId` | nvarchar |  | Currency ID |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `FromTime` | int |  | From time |
| `JournalId` | nvarchar |  | Journal ID |
| `LineNum` | numeric |  | Line number |
| `LinePropertyId` | nvarchar |  | Line property ID |
| `PeriodDate` | datetime |  | Period date |
| `ProjId` | nvarchar |  | Project ID |
| `ProjTransDate` | datetime |  | Project transaction date |
| `PSAIndirectComponentGroup` | nvarchar |  | Indirect component group |
| `PSAPercentCompl` | numeric |  | Percent compl |
| `PSAProjOrigTransId` | nvarchar |  | Project original transaction ID |
| `PSAWrkCtrId` | nvarchar |  | Resource ID |
| `Qty` | numeric |  | Quantity |
| `Resource` | bigint |  | Resource |
| `ResourceCategory` | bigint |  | Resource category |
| `ReverseDate` | datetime |  | Reverse date |
| `ReverseEntry` | int |  | Reverse entry |
| `RevRecId` | bigint |  | Revenue recognition ID |
| `SalesPrice` | numeric |  | Sales price |
| `TaxGroupId` | nvarchar |  | Tax group ID |
| `TaxItemGroupId` | nvarchar |  | Tax item group ID |
| `ToTime` | int |  | To time |
| `TransDate` | datetime |  | Transaction date |
| `TransId` | nvarchar |  | Transaction ID |
| `Txt` | nvarchar |  | Description text |
| `Voucher` | nvarchar |  | Voucher number |
| `WebTransaction` | int |  | Web transaction |
| `Worker` | bigint |  | Worker |
| `FundingSource` | bigint |  | Funding source |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `LinePropertyId` | [`ProjLineProperty`](#projlineproperty) | matches LinePropertyId |
| `ProjId` | [`ProjTable`](#projtable) | matches ProjId |
| `TaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `TaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |

## ProjEmplTrans

Hour transactions

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TransId` | nvarchar |  | Transaction ID |
| `ActivityNumber` | nvarchar |  | Activity number |
| `AdjRefTransId` | nvarchar |  | Adjustment reference transaction ID |
| `CategoryId` | nvarchar |  | Category ID |
| `CurrencyId` | nvarchar |  | Currency ID |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `FromTime` | int |  | From time |
| `IsCorrection` | int |  | Is correction? |
| `LinePropertyId` | nvarchar |  | Line property ID |
| `ProjId` | nvarchar |  | Project ID |
| `PSAContractLineNum` | nvarchar |  | Project contract line number |
| `PSAIndirectComponentGroup` | nvarchar |  | Indirect component group |
| `PSAPercentCompl` | numeric |  | Percent compl |
| `PSAProjOrigTransId` | nvarchar |  | Project original transaction ID |
| `PSAWrkCtrId` | nvarchar |  | Resource ID |
| `Qty` | numeric |  | Quantity |
| `Resource` | bigint |  | Resource |
| `ResourceCategory` | bigint |  | Resource category |
| `TaxGroupId` | nvarchar |  | Tax group ID |
| `TaxItemGroupId` | nvarchar |  | Tax item group ID |
| `TotalCostAmountCur` | numeric |  | Total cost amount (transaction currency) |
| `TotalSalesAmountCur` | numeric |  | Total sales amount (transaction currency) |
| `ToTime` | int |  | To time |
| `TransactionOrigin` | int |  | Transaction origin |
| `TransDate` | datetime |  | Transaction date |
| `TransIdRef` | nvarchar |  | Transaction ID reference |
| `Txt` | nvarchar |  | Description text |
| `VoucherJournal` | nvarchar |  | Voucher journal |
| `Worker` | bigint |  | Worker |
| `WorkerLegalEntity` | bigint |  | Worker legal entity |
| `VendInvoiceTrans` | bigint |  | Vendor invoice transaction |
| `BookableResourceName` | nvarchar |  | Bookable resource name |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `LinePropertyId` | [`ProjLineProperty`](#projlineproperty) | matches LinePropertyId |
| `ProjId` | [`ProjTable`](#projtable) | matches ProjId |
| `TaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `TaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |
| `VendInvoiceTrans` | [`VendInvoiceTrans`](05-satici.md#vendinvoicetrans) | matches RecId |

## ProjCostTrans

Expense transactions

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `InvestmentTaxAmountMST`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TransId` | nvarchar |  | Transaction ID |
| `ActivityNumber` | nvarchar |  | Activity number |
| `AdjRefTransId` | nvarchar |  | Adjustment reference transaction ID |
| `CategoryId` | nvarchar |  | Category ID |
| `CurrencyId` | nvarchar |  | Currency ID |
| `CurrencyIdCost` | nvarchar |  | Currency ID cost |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `IsCorrection` | int |  | Is correction? |
| `LinePropertyId` | nvarchar |  | Line property ID |
| `ProjId` | nvarchar |  | Project ID |
| `PSAContractLineNum` | nvarchar |  | Project contract line number |
| `PSAProjOrigTransId` | nvarchar |  | Project original transaction ID |
| `Qty` | numeric |  | Quantity |
| `Resource` | bigint |  | Resource |
| `ResourceCategory` | bigint |  | Resource category |
| `TaxGroupId` | nvarchar |  | Tax group ID |
| `TaxItemGroupId` | nvarchar |  | Tax item group ID |
| `TotalCostAmountCur` | numeric |  | Total cost amount (transaction currency) |
| `TotalSalesAmountCur` | numeric |  | Total sales amount (transaction currency) |
| `TransactionOrigin` | int |  | Transaction origin |
| `TransDate` | datetime |  | Transaction date |
| `TransIdRef` | nvarchar |  | Transaction ID reference |
| `Txt` | nvarchar |  | Description text |
| `VoucherJournal` | nvarchar |  | Voucher journal |
| `Worker` | bigint |  | Worker |
| `WorkerLegalEntity` | bigint |  | Worker legal entity |
| `LedgerJournalTrans` | bigint |  | Ledger journal transaction |
| `VendInvoiceTrans` | bigint |  | Vendor invoice transaction |
| `VendorAccount` | nvarchar |  | Vendor account |
| `VendorName` | nvarchar |  | Vendor name |
| `BookableResourceName` | nvarchar |  | Bookable resource name |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `LinePropertyId` | [`ProjLineProperty`](#projlineproperty) | matches LinePropertyId |
| `ProjId` | [`ProjTable`](#projtable) | matches ProjId |
| `TaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `TaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |
| `LedgerJournalTrans` | [`LedgerJournalTrans`](01-genel-muhasebe.md#ledgerjournaltrans) | matches RecId |
| `VendInvoiceTrans` | [`VendInvoiceTrans`](05-satici.md#vendinvoicetrans) | matches RecId |
| `VendorAccount` | [`VendTable`](05-satici.md#vendtable) | matches AccountNum |

## ProjItemTrans

Item transactions

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ProjTransIdRef`, `VendInvoiceTransRecId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ProjTransId` | nvarchar |  | Project transaction ID |
| `ActivityNumber` | nvarchar |  | Activity number |
| `AdjRefTransId` | nvarchar |  | Adjustment reference transaction ID |
| `CategoryId` | nvarchar |  | Category ID |
| `CurrencyId` | nvarchar |  | Currency ID |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `InventTransId` | nvarchar |  | Lot ID (link to inventory transactions) |
| `IsCorrection` | int |  | Is correction? |
| `ItemId` | nvarchar |  | Item number |
| `LedgerDimension` | bigint |  | Account and dimension combination (LedgerDimension) |
| `LinePropertyId` | nvarchar |  | Line property ID |
| `PackingSlipId` | nvarchar |  | Packing slip ID |
| `ProjAdjustRefId` | nvarchar |  | Project adjust reference ID |
| `ProjId` | nvarchar |  | Project ID |
| `PSAContractLineNum` | nvarchar |  | Project contract line number |
| `PSAProjOrigTransId` | nvarchar |  | Project original transaction ID |
| `Qty` | numeric |  | Quantity |
| `SalesUnit` | nvarchar |  | Sales unit |
| `TaxGroupId` | nvarchar |  | Tax group ID |
| `TaxItemGroupId` | nvarchar |  | Tax item group ID |
| `TotalCostAmountCur` | numeric |  | Total cost amount (transaction currency) |
| `TotalSalesAmountCur` | numeric |  | Total sales amount (transaction currency) |
| `TransactionOrigin` | int |  | Transaction origin |
| `TransDate` | datetime |  | Transaction date |
| `Txt` | nvarchar |  | Description text |
| `VoucherPackingSlip` | nvarchar |  | Packing slip voucher |
| `SalesQty` | numeric |  | Sales quantity |
| `VendorAccount` | nvarchar |  | Vendor account |
| `VendorName` | nvarchar |  | Vendor name |
| `BookableResourceName` | nvarchar |  | Bookable resource name |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |
| `LinePropertyId` | [`ProjLineProperty`](#projlineproperty) | matches LinePropertyId |
| `ProjId` | [`ProjTable`](#projtable) | matches ProjId |
| `TaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `TaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |
| `VendorAccount` | [`VendTable`](05-satici.md#vendtable) | matches AccountNum |

## ProjRevenueTrans

Fee transactions

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `SMASubscriptionPeriodType`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TransId` | nvarchar |  | Transaction ID |
| `AdjRefTransId` | nvarchar |  | Adjustment reference transaction ID |
| `CategoryId` | nvarchar |  | Category ID |
| `CurrencyId` | nvarchar |  | Currency ID |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `IsCorrection` | int |  | Is correction? |
| `IsReleased` | int |  | Is released? |
| `IsRetained` | int |  | Is retained? |
| `LinePropertyId` | nvarchar |  | Line property ID |
| `Price` | numeric |  | Price |
| `ProjId` | nvarchar |  | Project ID |
| `PSAContractLineNum` | nvarchar |  | Project contract line number |
| `PSAProjOrigTransId` | nvarchar |  | Project original transaction ID |
| `Qty` | numeric |  | Quantity |
| `Resource` | bigint |  | Resource |
| `ResourceCategory` | bigint |  | Resource category |
| `SMABasePrice` | numeric |  | Service base price |
| `SMAEnddate` | datetime |  | Service enddate |
| `SMAIndex` | numeric |  | Service index |
| `SMAStartDate` | datetime |  | Service start date |
| `SMASubscriptionId` | nvarchar |  | Service subscription ID |
| `TaxGroupId` | nvarchar |  | Tax group ID |
| `TaxItemGroupId` | nvarchar |  | Tax item group ID |
| `TotalSalesAmountCur` | numeric |  | Total sales amount (transaction currency) |
| `TransactionOrigin` | int |  | Transaction origin |
| `TransDate` | datetime |  | Transaction date |
| `TransIdRef` | nvarchar |  | Transaction ID reference |
| `Txt` | nvarchar |  | Description text |
| `VoucherJournal` | nvarchar |  | Voucher journal |
| `Worker` | bigint |  | Worker |
| `ActivityNumber` | nvarchar |  | Activity number |
| `BookableResourceName` | nvarchar |  | Bookable resource name |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `LinePropertyId` | [`ProjLineProperty`](#projlineproperty) | matches LinePropertyId |
| `ProjId` | [`ProjTable`](#projtable) | matches ProjId |
| `TaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `TaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |

## ProjOnAccTrans

On-account transactions

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `PSAProjProgressInvoice`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ActivityNumber` | nvarchar |  | Activity number |
| `CurrencyId` | nvarchar |  | Currency ID |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `Description` | nvarchar |  | Description |
| `IsMilestoneComplete` | int |  | Is the milestone complete? |
| `ProjID` | nvarchar |  | Project ID |
| `PSAContractLineNum` | nvarchar |  | Project contract line number |
| `PSAIsOnAccount` | int |  | Is on account? |
| `PSARefRecId` | bigint |  | Record reference |
| `PSARefRecIdBudgetTrans` | bigint |  | Reference record ID budget transaction |
| `PSARefTableIdBudgetTrans` | int |  | Reference table ID budget transaction |
| `Qty` | numeric |  | Quantity |
| `TaxGroupId` | nvarchar |  | Tax group ID |
| `TaxItemGroupId` | nvarchar |  | Tax item group ID |
| `TotalSalesAmountCur` | numeric |  | Total sales amount (transaction currency) |
| `TransactionOrigin` | int |  | Transaction origin |
| `TransDate` | datetime |  | Transaction date |
| `TransId` | nvarchar |  | Transaction ID |
| `AdjRefTransId` | nvarchar |  | Adjustment reference transaction ID |
| `TransIdRef` | nvarchar |  | Transaction ID reference |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `TaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `TaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |

## ProjTransPosting

Ledger postings of project transactions

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `EmplItemId`, `LedgerOrigin`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ActivityNumber` | nvarchar |  | Activity number |
| `AmountMst` | numeric |  | Amount in company currency |
| `CategoryId` | nvarchar |  | Category ID |
| `costSales` | int |  | Cost or sales? |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `InventTransId` | nvarchar |  | Lot ID (link to inventory transactions) |
| `LedgerDimension` | bigint |  | Account and dimension combination (LedgerDimension) |
| `LedgerTransDate` | datetime |  | Ledger transaction date |
| `PaymentDate` | datetime |  | Payment date |
| `PaymentStatus` | int |  | Payment status |
| `PostingType` | int |  | Posting type |
| `ProjAdjustRefId` | nvarchar |  | Project adjust reference ID |
| `ProjFundingSource` | bigint |  | Project funding source |
| `ProjId` | nvarchar |  | Project ID |
| `ProjTransDate` | datetime |  | Project transaction date |
| `ProjTransType` | int |  | Project transaction type |
| `ProjType` | int |  | Project type (time and material, fixed price, internal) |
| `Qty` | numeric |  | Quantity |
| `Resource` | bigint |  | Resource |
| `ResourceCategory` | bigint |  | Resource category |
| `SubscriptionId` | nvarchar |  | Subscription ID |
| `TransactionOrigin` | int |  | Transaction origin |
| `TransId` | nvarchar |  | Transaction ID |
| `Voucher` | nvarchar |  | Voucher number |
| `Worker` | bigint |  | Worker |
| `WorkerLegalEntity` | bigint |  | Worker legal entity |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |
| `ProjFundingSource` | [`ProjFundingSource`](#projfundingsource) | matches RecId |
| `ProjId` | [`ProjTable`](#projtable) | matches ProjId |

## ProjEmplTransSale

Sales values of hour transactions

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `PSAIndirectInvoice`, `PSAIndirectRevenue`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ControlId` | nvarchar |  | Control ID |
| `ControlVersion` | int |  | Control version |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `FundingSource` | bigint |  | Funding source |
| `LedgerSalesAmount` | numeric |  | Ledger sales amount |
| `LedgerSalesPosted` | int |  | Ledger sales posted |
| `LedgerTransdate` | datetime |  | Ledger transaction date |
| `LineAmount` | numeric |  | Line amount |
| `SalesPrice` | numeric |  | Sales price |
| `TransId` | nvarchar |  | Transaction ID |
| `TransStatus` | int |  | Transaction status |
| `WIPPeriod` | datetime |  | WIP period |
| `WIPType` | int |  | WIP type |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |

## ProjCostTransSale

Sales values of expense transactions

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ControlId` | nvarchar |  | Control ID |
| `ControlVersion` | int |  | Control version |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `FundingSource` | bigint |  | Funding source |
| `LedgerSalesAmount` | numeric |  | Ledger sales amount |
| `LedgerSalesPosted` | int |  | Ledger sales posted |
| `LedgerTransdate` | datetime |  | Ledger transaction date |
| `LineAmount` | numeric |  | Line amount |
| `SalesPrice` | numeric |  | Sales price |
| `TransId` | nvarchar |  | Transaction ID |
| `TransStatus` | int |  | Transaction status |
| `WIPPeriod` | datetime |  | WIP period |
| `WIPType` | int |  | WIP type |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |

## ProjInvoiceJour

Project invoice header

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `EInvoiceLineSpecific`, `PostingJournalId`, `ProjInvoiceType`, `PSAEndDateMaxInvoiceId`, `SMASpecIndexCalc`, `IsProforma`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OrderAccount` | nvarchar |  | Order account (the party that ordered) |
| `CashDisc` | numeric |  | Cash discount |
| `CashDiscCode` | nvarchar |  | Cash discount code |
| `CashDiscDate` | datetime |  | Cash discount date |
| `CashDiscPercent` | numeric |  | Cash discount percent |
| `CostValue` | numeric |  | Cost value |
| `CurrencyId` | nvarchar |  | Currency ID |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DeliveryName` | nvarchar |  | Delivery name |
| `DeliveryPostalAddress` | bigint |  | Delivery postal address |
| `Description` | nvarchar |  | Description |
| `DirectDebitMandate` | bigint |  | Direct debit mandate |
| `DlvMode` | nvarchar |  | Mode of delivery |
| `DlvTerm` | nvarchar |  | Delivery terms |
| `DueDate` | datetime |  | Due date |
| `EInvoiceAccountCode` | nvarchar |  | E-invoice account code |
| `EndDisc` | numeric |  | End discount |
| `EnterpriseNumber` | nvarchar |  | Enterprise number |
| `EUSalesList` | nvarchar |  | EU sales list |
| `ExchRate` | numeric |  | Exchange rate |
| `ExchrateSecondary` | numeric |  | Exchange rate secondary |
| `GiroType` | int |  | Giro type |
| `InterCompanyPosted` | int |  | Intercompany posted |
| `IntrastatDispatchId` | nvarchar |  | Intrastat dispatch number |
| `InvoiceAccount` | nvarchar |  | Invoice account (the party being invoiced) |
| `InvoiceAmount` | numeric |  | Invoice amount |
| `InvoiceDate` | datetime |  | Invoice date |
| `InvoiceRoundOff` | numeric |  | Invoice round off |
| `LanguageId` | nvarchar |  | Language ID |
| `LedgerVoucher` | nvarchar |  | Ledger voucher |
| `ListCodeId` | int |  | List code ID |
| `NumberSequenceGroupId` | nvarchar |  | Number sequence group ID |
| `OnAccountAmount` | numeric |  | On account amount |
| `ParmId` | nvarchar |  | Parm ID |
| `PaymDayId` | nvarchar |  | Payment day ID |
| `Payment` | nvarchar |  | Terms of payment |
| `PaymentSched` | nvarchar |  | Payment scheduled |
| `PaymId` | nvarchar |  | Payment ID |
| `Port` | nvarchar |  | Port |
| `PostingProfile` | nvarchar |  | Posting profile |
| `PrintedOriginals` | int |  | Printed originals |
| `ProjGroupId` | nvarchar |  | Project group ID |
| `ProjInvoiceId` | nvarchar |  | Project invoice ID |
| `ProjInvoiceProjId` | nvarchar |  | Project invoice project ID |
| `ProposalId` | nvarchar |  | Proposal ID |
| `PSAInvoiceFormats` | int |  | Invoice formats |
| `qty` | numeric |  | Quantity |
| `ReasonTableRef` | bigint |  | Reason table reference |
| `SalesOrderbalance` | numeric |  | Sales orderbalance |
| `SourceDocumentHeader` | bigint |  | Source document header |
| `SumLineDisc` | numeric |  | Sum line discount |
| `SumMarkup` | numeric |  | Sum markup |
| `SumTax` | numeric |  | Sum tax |
| `TaxGroupId` | nvarchar |  | Tax group ID |
| `TaxPrintOnInvoice` | int |  | Tax print on invoice |
| `TaxSpecifyByLine` | int |  | Tax specify by line |
| `TaxSpecifyTotal` | int |  | Tax specify total |
| `TransportationDocument` | bigint |  | Transportation document |
| `Triangulation` | int |  | Triangulation |
| `VATNum` | nvarchar |  | VAT number |
| `Volume` | numeric |  | Volume |
| `VoucherNumberSequenceTable` | bigint |  | Voucher number sequence table |
| `Weight` | numeric |  | Weight |
| `SentElectronically` | int |  | Sent electronically |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CashDisc` | [`CashDisc`](05-satici.md#cashdisc) | matches CashDiscCode |
| `CashDiscCode` | [`CashDisc`](05-satici.md#cashdisc) | matches CashDiscCode |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | matches RecId |
| `DlvMode` | [`DlvMode`](09-satis.md#dlvmode) | matches Code |
| `DlvTerm` | [`DlvTerm`](09-satis.md#dlvterm) | matches Code |
| `Payment` | [`PaymTerm`](05-satici.md#paymterm) | matches PaymTermId |
| `PaymentSched` | [`PaymSched`](05-satici.md#paymsched) | matches Name |
| `PostingProfile` | [`CustLedger`](04-musteri.md#custledger) | matches PostingProfile |
| `ProjGroupId` | [`ProjGroup`](#projgroup) | matches ProjGroupId |
| `ProjInvoiceProjId` | [`ProjInvoiceTable`](#projinvoicetable) | matches ProjInvoiceProjId |
| `ReasonTableRef` | [`ReasonTableRef`](01-genel-muhasebe.md#reasontableref) | matches RecId |
| `SourceDocumentHeader` | [`SourceDocumentHeader`](01-genel-muhasebe.md#sourcedocumentheader) | matches RecId |
| `TaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |

## ProjInvoiceEmpl

Hours on a project invoice

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ActivityNumber` | nvarchar |  | Activity number |
| `CategoryId` | nvarchar |  | Category ID |
| `CurrencyId` | nvarchar |  | Currency ID |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `EInvoiceAccountCode` | nvarchar |  | E-invoice account code |
| `InvoiceDate` | datetime |  | Invoice date |
| `LineAmount` | numeric |  | Line amount |
| `ProjId` | nvarchar |  | Project ID |
| `ProjInvoiceId` | nvarchar |  | Project invoice ID |
| `PSAContractLineNum` | nvarchar |  | Project contract line number |
| `Qty` | numeric |  | Quantity |
| `Resource` | bigint |  | Resource |
| `ResourceCategory` | bigint |  | Resource category |
| `TaxAmount` | numeric |  | Tax amount |
| `TaxGroupId` | nvarchar |  | Tax group ID |
| `TaxItemGroupId` | nvarchar |  | Tax item group ID |
| `TaxWriteCode` | nvarchar |  | Tax write code |
| `TransDate` | datetime |  | Transaction date |
| `TransId` | nvarchar |  | Transaction ID |
| `Txt` | nvarchar |  | Description text |
| `Worker` | bigint |  | Worker |
| `WorkerLegalEntity` | bigint |  | Worker legal entity |
| `BookableResourceName` | nvarchar |  | Bookable resource name |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `ProjId` | [`ProjTable`](#projtable) | matches ProjId |
| `TaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `TaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |

## ProjInvoiceCost

Expenses on a project invoice

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ActivityNumber` | nvarchar |  | Activity number |
| `CategoryId` | nvarchar |  | Category ID |
| `CurrencyId` | nvarchar |  | Currency ID |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `EInvoiceAccountCode` | nvarchar |  | E-invoice account code |
| `InvoiceDate` | datetime |  | Invoice date |
| `LineAmount` | numeric |  | Line amount |
| `ProjId` | nvarchar |  | Project ID |
| `ProjInvoiceId` | nvarchar |  | Project invoice ID |
| `PSAContractLineNum` | nvarchar |  | Project contract line number |
| `Qty` | numeric |  | Quantity |
| `Resource` | bigint |  | Resource |
| `ResourceCategory` | bigint |  | Resource category |
| `TaxAmount` | numeric |  | Tax amount |
| `TaxGroupId` | nvarchar |  | Tax group ID |
| `TaxItemGroupId` | nvarchar |  | Tax item group ID |
| `TaxWriteCode` | nvarchar |  | Tax write code |
| `TransDate` | datetime |  | Transaction date |
| `TransId` | nvarchar |  | Transaction ID |
| `Txt` | nvarchar |  | Description text |
| `Worker` | bigint |  | Worker |
| `WorkerLegalEntity` | bigint |  | Worker legal entity |
| `BookableResourceName` | nvarchar |  | Bookable resource name |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `ProjId` | [`ProjTable`](#projtable) | matches ProjId |
| `TaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `TaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |

## ProjInvoiceItem

Items on a project invoice

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `LedgerStatusCost`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TransactionCode` | nvarchar |  | Transaction code |
| `ActivityNumber` | nvarchar |  | Activity number |
| `CategoryId` | nvarchar |  | Category ID |
| `CommissAmountCur` | numeric |  | Commission amount (transaction currency) |
| `CommissCalc` | int |  | Commission calculation |
| `CurrencyId` | nvarchar |  | Currency ID |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DlvDate` | datetime |  | Delivery date |
| `EInvoiceAccountCode` | nvarchar |  | E-invoice account code |
| `ExternalItemId` | nvarchar |  | External item ID |
| `IntrastatDispatchId` | nvarchar |  | Intrastat dispatch number |
| `inventDimId` | nvarchar |  | Inventory dimension ID |
| `InventTransId` | nvarchar |  | Lot ID (link to inventory transactions) |
| `InvoiceDate` | datetime |  | Invoice date |
| `IntrastatCommodity` | bigint |  | Intrastat commodity code record |
| `ItemId` | nvarchar |  | Item number |
| `ItemType` | int |  | Item type |
| `LineAmount` | numeric |  | Line amount |
| `LineDisc` | numeric |  | Line discount |
| `LinePercent` | numeric |  | Line percent |
| `OrigCountryRegionId` | nvarchar |  | Original country/region ID |
| `OrigState` | nvarchar |  | Original state |
| `PackingSlipId` | nvarchar |  | Packing slip ID |
| `Port` | nvarchar |  | Port |
| `PriceUnit` | numeric |  | Price unit |
| `ProjAdjustRefId` | nvarchar |  | Project adjust reference ID |
| `ProjId` | nvarchar |  | Project ID |
| `ProjInvoiceId` | nvarchar |  | Project invoice ID |
| `ProjTransId` | nvarchar |  | Project transaction ID |
| `PSAContractLineNum` | nvarchar |  | Project contract line number |
| `Qty` | numeric |  | Quantity |
| `QtyPhysical` | numeric |  | Quantity physical |
| `Remain` | numeric |  | Remaining |
| `SalesGroup` | nvarchar |  | Sales group |
| `SalesId` | nvarchar |  | Sales ID |
| `SalesMarkup` | numeric |  | Sales markup |
| `SalesUnit` | nvarchar |  | Sales unit |
| `SourceDocumentLine` | bigint |  | Source document line |
| `statProcId` | nvarchar |  | Statistics process ID |
| `TaxAmount` | numeric |  | Tax amount |
| `TaxGroupId` | nvarchar |  | Tax group ID |
| `TaxItemGroupId` | nvarchar |  | Tax item group ID |
| `TaxWriteCode` | nvarchar |  | Tax write code |
| `TransDate` | datetime |  | Transaction date |
| `Transport` | nvarchar |  | Transport |
| `Txt` | nvarchar |  | Description text |
| `Weight` | numeric |  | Weight |
| `ItemCodeId` | nvarchar |  | Item code ID |
| `BookableResourceName` | nvarchar |  | Bookable resource name |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `inventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `OrigCountryRegionId` | [`LogisticsAddressCountryRegion`](22-kurulus-adres.md#logisticsaddresscountryregion) | matches CountryRegionId |
| `ProjId` | [`ProjTable`](#projtable) | matches ProjId |
| `SalesGroup` | [`CommissionSalesGroup`](09-satis.md#commissionsalesgroup) | matches GroupId |
| `SalesId` | [`SalesTable`](09-satis.md#salestable) | matches SalesId |
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | matches RecId |
| `TaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `TaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |

## ProjInvoiceRevenue

Fees on a project invoice

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CategoryId` | nvarchar |  | Category ID |
| `CurrencyId` | nvarchar |  | Currency ID |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `EInvoiceAccountCode` | nvarchar |  | E-invoice account code |
| `InvoiceDate` | datetime |  | Invoice date |
| `IsReleased` | int |  | Is released? |
| `IsRetained` | int |  | Is retained? |
| `LineAmount` | numeric |  | Line amount |
| `ProjId` | nvarchar |  | Project ID |
| `ProjInvoiceId` | nvarchar |  | Project invoice ID |
| `PSAContractLineNum` | nvarchar |  | Project contract line number |
| `Qty` | numeric |  | Quantity |
| `Resource` | bigint |  | Resource |
| `ResourceCategory` | bigint |  | Resource category |
| `SMABasePrice` | numeric |  | Service base price |
| `SMAEnddate` | datetime |  | Service enddate |
| `SMAIndex` | numeric |  | Service index |
| `SMAStartDate` | datetime |  | Service start date |
| `SMASubscriptionId` | nvarchar |  | Service subscription ID |
| `TaxAmount` | numeric |  | Tax amount |
| `TaxGroupId` | nvarchar |  | Tax group ID |
| `TaxItemGroupId` | nvarchar |  | Tax item group ID |
| `TaxWriteCode` | nvarchar |  | Tax write code |
| `TransDate` | datetime |  | Transaction date |
| `TransId` | nvarchar |  | Transaction ID |
| `Txt` | nvarchar |  | Description text |
| `Worker` | bigint |  | Worker |
| `BookableResourceName` | nvarchar |  | Bookable resource name |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `ProjId` | [`ProjTable`](#projtable) | matches ProjId |
| `TaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `TaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |

## ProjInvoiceOnAcc

On-account amounts on a project invoice

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Amount` | numeric |  | Amount |
| `AmountMST` | numeric |  | Amount in company currency |
| `CurrencyId` | nvarchar |  | Currency ID |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `EInvoiceAccountCode` | nvarchar |  | E-invoice account code |
| `InvoiceDate` | datetime |  | Invoice date |
| `ProjId` | nvarchar |  | Project ID |
| `ProjInvoiceId` | nvarchar |  | Project invoice ID |
| `PSAContractLineNum` | nvarchar |  | Project contract line number |
| `PSAIsOnAccount` | int |  | Is on account? |
| `PSARefRecIdBudgetTrans` | bigint |  | Reference record ID budget transaction |
| `PSARefTableIdBudgetTrans` | int |  | Reference table ID budget transaction |
| `Qty` | numeric |  | Quantity |
| `TaxAmount` | numeric |  | Tax amount |
| `TaxGroupId` | nvarchar |  | Tax group ID |
| `TaxItemGroupId` | nvarchar |  | Tax item group ID |
| `TaxWriteCode` | nvarchar |  | Tax write code |
| `TransDate` | datetime |  | Transaction date |
| `TransId` | nvarchar |  | Transaction ID |
| `Txt` | nvarchar |  | Description text |
| `BookableResourceName` | nvarchar |  | Bookable resource name |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `ProjId` | [`ProjTable`](#projtable) | matches ProjId |
| `TaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `TaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |

## ProjProposalJour

Invoice proposal header

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `EInvoiceLineSpecific`, `LineProperty`, `PSAEndDate`, `PSAInvoiceTxtPost`, `PSAInvoiceTxtPre`, `PSAnfRefProjId`, `PSAWorkerSubmittedBy`, `VATInvoiceDescTable`, `WorkerApprovedBy`, `HashedListOfBillableSalesActualIds`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OrderAccount` | nvarchar |  | Order account (the party that ordered) |
| `BOLCarrierName` | nvarchar |  | BOL carrier name |
| `CanceledBy` | nvarchar |  | Canceled by |
| `CashDisc` | numeric |  | Cash discount |
| `CashDiscCode` | nvarchar |  | Cash discount code |
| `CashDiscDate` | datetime |  | Cash discount date |
| `CostValue` | numeric |  | Cost value |
| `CurrencyId` | nvarchar |  | Currency ID |
| `CustBankAccountId` | nvarchar |  | Customer bank account ID |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DeliveryName` | nvarchar |  | Delivery name |
| `DeliveryPostalAddress` | bigint |  | Delivery postal address |
| `Description` | nvarchar |  | Description |
| `DiscPercent` | numeric |  | Discount percent |
| `DlvMode` | nvarchar |  | Mode of delivery |
| `DlvTerm` | nvarchar |  | Delivery terms |
| `DueDate` | datetime |  | Due date |
| `EInvoiceAccountCode` | nvarchar |  | E-invoice account code |
| `EndDisc` | numeric |  | End discount |
| `exchRate` | numeric |  | Exchange rate |
| `ExchrateSecondary` | numeric |  | Exchange rate secondary |
| `FundingSource` | bigint |  | Funding source |
| `GiroType` | int |  | Giro type |
| `InterCompanyPosted` | int |  | Intercompany posted |
| `IntrastatDispatchId` | nvarchar |  | Intrastat dispatch number |
| `InvoiceAccount` | nvarchar |  | Invoice account (the party being invoiced) |
| `InvoiceAmount` | numeric |  | Invoice amount |
| `InvoiceDate` | datetime |  | Invoice date |
| `InvoiceRoundOff` | numeric |  | Invoice round off |
| `InvoiceType` | int |  | Invoice type |
| `LanguageId` | nvarchar |  | Language ID |
| `LedgerVoucher` | nvarchar |  | Ledger voucher |
| `ListCodeId` | int |  | List code ID |
| `NumberSequenceGroupId` | nvarchar |  | Number sequence group ID |
| `OnAccountAmount` | numeric |  | On account amount |
| `PaymDayId` | nvarchar |  | Payment day ID |
| `Payment` | nvarchar |  | Terms of payment |
| `PaymentSched` | nvarchar |  | Payment scheduled |
| `Port` | nvarchar |  | Port |
| `PostingProfile` | nvarchar |  | Posting profile |
| `ProjGroupId` | nvarchar |  | Project group ID |
| `ProjInvoiceId` | nvarchar |  | Project invoice ID |
| `ProjInvoiceProjId` | nvarchar |  | Project invoice project ID |
| `ProposalId` | nvarchar |  | Proposal ID |
| `PSAInvoiceFormats` | int |  | Invoice formats |
| `PSAInvoiceMethod` | int |  | Invoice method |
| `ReasonTableRef` | bigint |  | Reason table reference |
| `SalesOrderbalance` | numeric |  | Sales orderbalance |
| `SumLineDisc` | numeric |  | Sum line discount |
| `SumTax` | numeric |  | Sum tax |
| `TaxGroupId` | nvarchar |  | Tax group ID |
| `TaxPrintOnInvoice` | int |  | Tax print on invoice |
| `TaxSpecifyByLine` | int |  | Tax specify by line |
| `TaxSpecifyTotal` | int |  | Tax specify total |
| `TransportationDocument` | bigint |  | Transportation document |
| `Triangulation` | int |  | Triangulation |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CashDisc` | [`CashDisc`](05-satici.md#cashdisc) | matches CashDiscCode |
| `CashDiscCode` | [`CashDisc`](05-satici.md#cashdisc) | matches CashDiscCode |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | matches RecId |
| `DlvMode` | [`DlvMode`](09-satis.md#dlvmode) | matches Code |
| `DlvTerm` | [`DlvTerm`](09-satis.md#dlvterm) | matches Code |
| `Payment` | [`PaymTerm`](05-satici.md#paymterm) | matches PaymTermId |
| `PaymentSched` | [`PaymSched`](05-satici.md#paymsched) | matches Name |
| `PostingProfile` | [`CustLedger`](04-musteri.md#custledger) | matches PostingProfile |
| `ProjGroupId` | [`ProjGroup`](#projgroup) | matches ProjGroupId |
| `ProjInvoiceProjId` | [`ProjInvoiceTable`](#projinvoicetable) | matches ProjInvoiceProjId |
| `ReasonTableRef` | [`ReasonTableRef`](01-genel-muhasebe.md#reasontableref) | matches RecId |
| `TaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |

## ProjForecastEmpl

Hour forecasts

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `SchedCapacity`, `SchedLink`, `SchedLinkType`, `SchedWorkTime`, `SchedWrkCtrId`, `ResourceValidationSkipped`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Active` | int |  | Active |
| `ActivityNumber` | nvarchar |  | Activity number |
| `CategoryId` | nvarchar |  | Category ID |
| `CostPaymDate` | datetime |  | Cost payment date |
| `CostPrice` | numeric |  | Cost price |
| `CovStatus` | int |  | Coverage status |
| `CurrencyId` | nvarchar |  | Currency ID |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `EliminationDate` | datetime |  | Elimination date |
| `ExchRate` | numeric |  | Exchange rate |
| `InvoiceDate` | datetime |  | Invoice date |
| `JobId` | nvarchar |  | Job ID |
| `LineNum` | numeric |  | Line number |
| `LinePropertyId` | nvarchar |  | Line property ID |
| `ModelId` | nvarchar |  | Model ID |
| `ProjForecastBudgetType` | int |  | Project forecast budget type |
| `ProjFundingSource` | bigint |  | Project funding source |
| `ProjId` | nvarchar |  | Project ID |
| `Qty` | numeric |  | Quantity |
| `Report` | int |  | Report |
| `SalesPaymDate` | datetime |  | Sales payment date |
| `SalesPrice` | numeric |  | Sales price |
| `SchedFromDate` | datetime |  | Scheduled from date |
| `SchedFromTime` | int |  | Scheduled from time |
| `SchedTimeHours` | numeric |  | Scheduled time hours |
| `SchedToDate` | datetime |  | Scheduled to date |
| `SchedToTime` | int |  | Scheduled to time |
| `TaxGroupId` | nvarchar |  | Tax group ID |
| `TransId` | nvarchar |  | Transaction ID |
| `Txt` | nvarchar |  | Description text |
| `Worker` | bigint |  | Worker |
| `Resource` | bigint |  | Resource |
| `ResourceCategory` | bigint |  | Resource category |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `LinePropertyId` | [`ProjLineProperty`](#projlineproperty) | matches LinePropertyId |
| `ModelId` | [`ForecastModel`](17-planlama.md#forecastmodel) | matches ModelId |
| `ProjFundingSource` | [`ProjFundingSource`](#projfundingsource) | matches RecId |
| `ProjId` | [`ProjTable`](#projtable) | matches ProjId |
| `TaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |

## ProjForecastCost

Expense forecasts

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ProjAllocateId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Active` | int |  | Active |
| `ActivityNumber` | nvarchar |  | Activity number |
| `AllocateMethod` | int |  | Allocate method |
| `CategoryId` | nvarchar |  | Category ID |
| `CostPaymDate` | datetime |  | Cost payment date |
| `CostPrice` | numeric |  | Cost price |
| `CovStatus` | int |  | Coverage status |
| `CurrencyId` | nvarchar |  | Currency ID |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `EliminationDate` | datetime |  | Elimination date |
| `EndDate` | datetime |  | End date |
| `ExchRate` | numeric |  | Exchange rate |
| `ExpandId` | bigint |  | Expand ID |
| `Freq` | int |  | Freq |
| `FreqCode` | int |  | Freq code |
| `InvoiceDate` | datetime |  | Invoice date |
| `LinePropertyId` | nvarchar |  | Line property ID |
| `ModelId` | nvarchar |  | Model ID |
| `PeriodAllocateId` | nvarchar |  | Period allocate ID |
| `ProjForecastBudgetType` | int |  | Project forecast budget type |
| `ProjFundingSource` | bigint |  | Project funding source |
| `ProjId` | nvarchar |  | Project ID |
| `Qty` | numeric |  | Quantity |
| `Report` | int |  | Report |
| `Resource` | bigint |  | Resource |
| `ResourceCategory` | bigint |  | Resource category |
| `SalesPaymDate` | datetime |  | Sales payment date |
| `SalesPrice` | numeric |  | Sales price |
| `StartDate` | datetime |  | Start date |
| `Stop` | int |  | Stop |
| `TaxGroupId` | nvarchar |  | Tax group ID |
| `TransId` | nvarchar |  | Transaction ID |
| `Txt` | nvarchar |  | Description text |
| `Worker` | bigint |  | Worker |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `LinePropertyId` | [`ProjLineProperty`](#projlineproperty) | matches LinePropertyId |
| `ModelId` | [`ForecastModel`](17-planlama.md#forecastmodel) | matches ModelId |
| `ProjFundingSource` | [`ProjFundingSource`](#projfundingsource) | matches RecId |
| `ProjId` | [`ProjTable`](#projtable) | matches ProjId |
| `TaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |

## ProjForecastRevenue

Fee forecasts

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Active` | int |  | Active |
| `ActivityNumber` | nvarchar |  | Activity number |
| `AllocateMethod` | int |  | Allocate method |
| `CategoryId` | nvarchar |  | Category ID |
| `CovStatus` | int |  | Coverage status |
| `CurrencyId` | nvarchar |  | Currency ID |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `EliminationDate` | datetime |  | Elimination date |
| `EndDate` | datetime |  | End date |
| `ExchRate` | numeric |  | Exchange rate |
| `ExpandId` | bigint |  | Expand ID |
| `Freq` | int |  | Freq |
| `FreqCode` | int |  | Freq code |
| `InvoiceDate` | datetime |  | Invoice date |
| `LinePropertyId` | nvarchar |  | Line property ID |
| `ModelId` | nvarchar |  | Model ID |
| `PeriodAllocateId` | nvarchar |  | Period allocate ID |
| `ProjForecastBudgetType` | int |  | Project forecast budget type |
| `ProjFundingSource` | bigint |  | Project funding source |
| `ProjId` | nvarchar |  | Project ID |
| `Qty` | numeric |  | Quantity |
| `Report` | int |  | Report |
| `Resource` | bigint |  | Resource |
| `ResourceCategory` | bigint |  | Resource category |
| `SalesPaymDate` | datetime |  | Sales payment date |
| `SalesPrice` | numeric |  | Sales price |
| `StartDate` | datetime |  | Start date |
| `Stop` | int |  | Stop |
| `TaxGroupId` | nvarchar |  | Tax group ID |
| `TransId` | nvarchar |  | Transaction ID |
| `Txt` | nvarchar |  | Description text |
| `Worker` | bigint |  | Worker |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `LinePropertyId` | [`ProjLineProperty`](#projlineproperty) | matches LinePropertyId |
| `ModelId` | [`ForecastModel`](17-planlama.md#forecastmodel) | matches ModelId |
| `ProjFundingSource` | [`ProjFundingSource`](#projfundingsource) | matches RecId |
| `ProjId` | [`ProjTable`](#projtable) | matches ProjId |
| `TaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |

## ProjForecastOnAcc

On-account forecasts

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CurrencyId` | nvarchar |  | Currency ID |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `EliminationDate` | datetime |  | Elimination date |
| `ExchRate` | numeric |  | Exchange rate |
| `InvoiceDate` | datetime |  | Invoice date |
| `ModelId` | nvarchar |  | Model ID |
| `ProjForecastBudgetType` | int |  | Project forecast budget type |
| `ProjFundingSource` | bigint |  | Project funding source |
| `ProjId` | nvarchar |  | Project ID |
| `Qty` | numeric |  | Quantity |
| `SalesPaymDate` | datetime |  | Sales payment date |
| `SalesPrice` | numeric |  | Sales price |
| `TransDate` | datetime |  | Transaction date |
| `TransId` | nvarchar |  | Transaction ID |
| `Txt` | nvarchar |  | Description text |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `ModelId` | [`ForecastModel`](17-planlama.md#forecastmodel) | matches ModelId |
| `ProjFundingSource` | [`ProjFundingSource`](#projfundingsource) | matches RecId |
| `ProjId` | [`ProjTable`](#projtable) | matches ProjId |

## ProjBudget

Project budget

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `BudgetWorkflowStatus`, `OriginalBudgetForecastModel`, `RemainingBudgetForecastModel`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BudgetId` | nvarchar |  | Budget ID |
| `BudgetState` | int |  | Budget state |
| `Description` | nvarchar |  | Description |
| `RootProjId` | nvarchar |  | Root project ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## ProjBudgetLine

Project budget lines

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ProjAllocationMethod`, `ProjBudgetLineType`, `UncommittedRevisions`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ActivityNumber` | nvarchar |  | Activity number |
| `CategoryId` | nvarchar |  | Category ID |
| `CommittedRevisions` | numeric |  | Committed revisions |
| `OriginalBudget` | numeric |  | Original budget |
| `ProjBudget` | bigint |  | Project budget header |
| `ProjId` | nvarchar |  | Project ID |
| `ProjTransType` | int |  | Project transaction type |
| `TotalBudget` | numeric |  | Total budget |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ProjBudget` | [`ProjBudget`](#projbudget) | matches RecId |
| `ProjId` | [`ProjTable`](#projtable) | matches ProjId |

## ProjParameters

Project parameters

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ItemLumpSumAllocationKey`, `ForecastPaymHour`, `AddActualPeriodEndToCTC`, `AddCommittedPeriodEndToCTC`, `AddCommittedToCTC`, `AdjustAutoFieldUpdate`, `AllowBudgetOutSideHierarchy`, `AllowDateCorrection`, `AllowEliminationWithoutEstimate`, `AlwaysRegulationTrans`, `Amount1000000Decimals`, `Amount1000Decimals`, `AutomaticItemConsumption`, `BegBalJournalNameId`, `CommittedEliminationTolerance`, `ContractLineFeeJournalNameId`, `CostCategory`, `CostTemplate`, `CreateItemReqForPO`, `DefaultCostPriceAsSalesPrice`, `DefaultForecastItemAllocation`, `DefaultICProcurCategory`, `DisplayFormat`, `DisplayPriceAmount`, `DisplayProjectType`, `EliminatedStatus`, `EmplCategory`, `EmplJournalNameId`, `EnableBudgetCheckOnLineSave`, `EnableIntercompanyTimesheet`, `EnableInvoiceProposalWorkflow`, `EstimatedStatus`, `ExpenseDeleteZero`, `ExpenseJournalNameId`, `ExpenseLumpSumAllocationKey`, `ExpenseReduceCostPriority1`, `ExpenseReduceCostPriority2`, `ExpenseReduceCostPriority3`, `ExpenseReduceCostPriority4`, `ExpenseReduceCostPriority5`, `ExpenseReduceMinimumRequirement`, `ForecastBufferDays`, `ForecastPaymExpenses`, `ForecastPaymItem`, `FundingAllocationSettingsLocked`, `FundingPriorityPosition`, `GrossMarginDecimals`, `GrossMarginDisplay`, `HideTimesheetActivity`, `HideTimesheetCategory`, `HideTimesheetExtComments`, `HideTimesheetLineProperty`, `HourDeleteZero`, `HourQtyDecimals`, `HourReduceCostPriority1`, `HourReduceCostPriority2`, `HourReduceCostPriority3`, `HourReduceCostPriority4`, `HourReduceCostPriority5`, `HourReduceMinimumRequirement`, `inventJournalNameId`, `InvoicedStatus`, `InvoiceProposalStatus`, `ItemCategory`, `ItemDeleteZero`, `ItemNeverLedgerConsum`, `ItemNeverLedgerPL`, `ItemReduceCostPriority1`, `ItemReduceCostPriority2`, `ItemReduceCostPriority3`, `ItemReduceCostPriority4`, `ItemReduceCostPriority5`, `ItemReduceMinimumRequirement`, `LineTotalAccrueRevenue`, `LineTotalAdjustment`, `LineTotalEstimate`, `LineTotalInvoice`, `LineTotalPostCost`, `LineTotalSubscription`, `ManualAutomatic`, `MaxTimesheets`, `MCRPaymMode`, `MissingTimesheetsEmailId`, `MSPClientIntegrationSyncPath`, `MSPIntegrationType`, `NegativeTransCorrection`, `OnAccountPaymentCriteria`, `OneTimeCustOnInvoice`, `OriginalForecastModel`, `PostDetailSummary`, `PostedStatus`, `ProjCostControlMethod`, `ProjectLedgerCorrection`, `PromptTransferCustOnProject`, `RemainingForecastModel`, `RequireStartStopTime`, `RevenueCategory`, `RevenueJournalNameId`, `ShowClosedProjectsInLookup`, `ShowInactiveCategories`, `ShowInactiveEmployees`, `SplitServiceCodeInvoice`, `StatementConsumpHourCost`, `StatementConsumpHourQty`, `StatementPLHourCost`, `StatementPLHourQty`, `TaxCalcDateType`, `TaxGroupMethod`, `TaxItemGroupMethod`, `TaxItemGroupOnAcc`, `TimeJournalNameId`, `TimeOverlap`, `TimeRegistration`, `TimesheetAbsenceProjId`, `TimesheetAuditTrail`, `TimesheetBlockFutureEntries`, `TimesheetChangeReason`, `TimesheetChangeReasonMandatory`, `TimesheetValidateAbsence`, `TotalEstimatePostingTolerance`, `TotalForecastModel`, `TrackCommittedCostAdvancedJournal`, `TrackCommittedCostExpenseManagement`, `TrackCommittedCostHourJournal`, `TrackCommittedCostItemJournal`, `TrackCommittedCostItemRequirement`, `TrackCommittedCostProduction`, `TrackCommittedCostPurchaseOrder`, `TrackCommittedCostPurchaseRequisition`, `TrackCommittedCostSalesOrder`, `TrackCommittedCostTimesheets`, `TrackCommittedCostTravelRequisition`, `TrackCommittedCostVendInvoice`, `TransAfterEliminationTolerance`, `TransBeforeEliminationTolerance`, `UseAdjustmentDate`, `UseFavorites`, `UtilRateDecimals`, `ValidationEmplCategory`, `ValidationEmplProj`, `ValidationProjCategory`, `ValueAddedDecimals`, `ValueAddedDisplay`, `WeekStart`, `IsAccountingDateUpdateAllowed`, `BlockParentActivitySelection`, `DefaultInvoiceLayout`, `HideTimesheetIntComments`, `TimesheetDelegateUpdatedToUser`, `PostPrepaymentCostToProject`, `MaxBundlesForInvoiceProposalCreation`, `AllowClosedActivitiesInAdjustments`, `TimesheetServiceEnableService`, `TimesheetServiceVisibilityCustomer`, `TimesheetServiceVisibilityCategory`, `TimesheetServiceVisibilityActivity`, `TimesheetServiceVisibilityLineProperty`, `TimesheetServiceVisibilityInternalComment`, `TimesheetServiceVisibilityExternalComment`, `TimesheetServiceVisibilitySalesTaxGroup`, `TimesheetServiceVisibilityItemSalesTaxGroup`, `TimesheetServiceEnableDefaultLineProperty`, `AllowWBSBatchPublishing`, `PreventProjectClosure`, `AllowSalesOrdersForMultipleFundingSources`, `DisplayWorkflowInstructions`, `PostIndirectAmountToParentProjectCategory`, `AllowUpdateOfChargeableCategoriesWithUninvoicedTransactions`, `AdvancedResourceValidation`, `EnableUniversalResourceScheduling`, `DisableExpenseCategoryResourceCheckProcurement`, `DefaultSalesOrderCustomerAccount`, `SkipPOAndItemReqSync`, `MultipleContractLinesFeatureStatus`, `ProjectOperationsIntegrationFeatureStatus`, `ProjectOperationsForecastModelId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ApproveActive` | int |  | Approve active |
| `ApproveGroupId` | nvarchar |  | Approve group ID |
| `CreditLineError` | int |  | Credit line error |
| `DoPrintTransportationDocument` | int |  | Do print transportation document |
| `Key` | int |  | Key |
| `MinTimeIncrement` | numeric |  | Min time increment |
| `ModelId` | nvarchar |  | Model ID |
| `ProdPostingType` | int |  | Production posting type |
| `ProjBudgetaryControlOn` | int |  | Project budgetary control on |
| `ProjBudgetInterval` | int |  | Project budget interval |
| `ProjBudgetManagement` | int |  | Project budget management |
| `ProjBudgetOverrunOption` | int |  | Project budget overrun option |
| `ProjCarryForwardNegativeBudget` | int |  | Project carry forward negative budget |
| `ProjCarryForwardRemainingBudget` | int |  | Project carry forward remaining budget |
| `ProjSetSubProdToConsumed` | int |  | Project set sub production to consumed |
| `PromptTransfer` | int |  | Prompt transfer |
| `RequireActivityExpenseForecast` | int |  | Require activity expense forecast |
| `RequireActivityExpenseTrx` | int |  | Require activity expense trx |
| `RequireActivityHourForecast` | int |  | Require activity hour forecast |
| `RequireActivityHourTrx` | int |  | Require activity hour trx |
| `RequireActivityItemForecast` | int |  | Require activity item forecast |
| `RequireActivityItemTrx` | int |  | Require activity item trx |
| `UseBudgeting` | int |  | Use budgeting |
| `VoucherDateChange` | int |  | Voucher date change |
| `EnableCancelPostingProfiles` | int |  | Enable cancel posting profiles |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ModelId` | [`ForecastModel`](17-planlama.md#forecastmodel) | matches ModelId |

## ProjLineProperty

Line properties (chargeability)

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `isEfficiency`, `NormBillable`, `NormEfficiency`, `OnInvoice`, `OnQuotation`, `ToBeAccrued`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CostMarkup` | numeric |  | Cost markup |
| `LinePropertyId` | nvarchar |  | Line property ID |
| `Name` | nvarchar |  | Name |
| `SalesMarkup` | numeric |  | Sales markup |
| `ToBeCapitalize` | int |  | Is it to be capitalized? |
| `ToBeInvoiced` | int |  | Is it to be invoiced? |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## ProjHourCostPrice

Hour cost prices

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ELR`, `IsResourceRate`, `PSAPriceGroupId`, `ExtensionHash`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CategoryId` | nvarchar |  | Category ID |
| `CostPrice` | numeric |  | Cost price |
| `ProjId` | nvarchar |  | Project ID |
| `PSACustAccount` | nvarchar |  | Customer account |
| `PSAProjInvoiceProjId` | nvarchar |  | Project invoice project ID |
| `Resource` | bigint |  | Resource |
| `ResourceCategory` | bigint |  | Resource category |
| `TransDate` | datetime |  | Transaction date |
| `Worker` | bigint |  | Worker |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ProjId` | [`ProjTable`](#projtable) | matches ProjId |
| `PSACustAccount` | [`CustTable`](04-musteri.md#custtable) | matches AccountNum |

## ProjHourSalesPrice

Hour sales prices

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ProjSalesPriceModel`, `ProjSalesPricing`, `ProjValidFor`, `ExtensionHash`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CategoryId` | nvarchar |  | Category ID |
| `CurrencyId` | nvarchar |  | Currency ID |
| `ProjId` | nvarchar |  | Project ID |
| `ProjPriceGroup` | nvarchar |  | Project price group |
| `PSACustAccount` | nvarchar |  | Customer account |
| `PSAProjInvoiceProjId` | nvarchar |  | Project invoice project ID |
| `Resource` | bigint |  | Resource |
| `ResourceCategory` | bigint |  | Resource category |
| `TransDate` | datetime |  | Transaction date |
| `EndDate` | datetime |  | End date |
| `Worker` | bigint |  | Worker |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ProjId` | [`ProjTable`](#projtable) | matches ProjId |
| `PSACustAccount` | [`CustTable`](04-musteri.md#custtable) | matches AccountNum |

## ProjWIPTable

Project estimates

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `WIPEliminated`, `ProjRevenueProfileId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ControlId` | nvarchar |  | Control ID |
| `Description` | nvarchar |  | Description |
| `PeriodId` | nvarchar |  | Period ID |
| `ProjId` | nvarchar |  | Project ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ProjId` | [`ProjTable`](#projtable) | matches ProjId |

## TSTimesheetTable

Timesheet header

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `TestHeaderReal`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ApprovalStatus` | int |  | Approval status |
| `IsWorkflowToBeResubmitted` | int |  | Is workflow to be resubmitted? |
| `PeriodFrom` | datetime |  | Period from |
| `PeriodTo` | datetime |  | Period to |
| `PostStatus` | int |  | Post status |
| `ProjPeriodId` | nvarchar |  | Project period ID |
| `ProjPeriodTimesheetWeek` | bigint |  | Project period timesheet week |
| `SourceDocumentHeader` | bigint |  | Source document header |
| `TimesheetNbr` | nvarchar |  | Timesheet number |
| `Resource` | bigint |  | Resource |
| `Worker` | bigint |  | Worker |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SourceDocumentHeader` | [`SourceDocumentHeader`](01-genel-muhasebe.md#sourcedocumentheader) | matches RecId |

## TSTimesheetLine

Timesheet lines

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ActivityComplete`, `ActivityRemaining`, `ApproverList`, `ProjCompanySalesCurrency`, `TSFavorites`, `TestLineString`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ActivityNumber` | nvarchar |  | Activity number |
| `ApplyAction` | int |  | Apply action |
| `ApprovalStatus` | int |  | Approval status |
| `CategoryId` | nvarchar |  | Category ID |
| `CurrencyCode` | nvarchar |  | Currency code |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `LineNum` | numeric |  | Line number |
| `LinePropertyId` | nvarchar |  | Line property ID |
| `ProjectDataAreaId` | nvarchar |  | Project data area ID |
| `ProjId` | nvarchar |  | Project ID |
| `ProjPeriodTimesheetWeek` | bigint |  | Project period timesheet week |
| `TaxGroupId` | nvarchar |  | Tax group ID |
| `TaxItemGroup` | nvarchar |  | Tax item group |
| `TimesheetNbr` | nvarchar |  | Timesheet number |
| `WebTransaction` | int |  | Web transaction |
| `WrkCtrId` | nvarchar |  | Resource ID |
| `Resource` | bigint |  | Resource |
| `Worker` | bigint |  | Worker |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `LinePropertyId` | [`ProjLineProperty`](#projlineproperty) | matches LinePropertyId |
| `ProjId` | [`ProjTable`](#projtable) | matches ProjId |
| `TaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |
| `WrkCtrId` | [`WrkCtrTable`](16-uretim.md#wrkctrtable) | matches WrkCtrId |

## TSTimesheetLineWeek

Weekly hours of a timesheet line

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `DayFrom`, `DayTo`, `ExternalComments`, `InternalComments`, `TSTimesheetLine`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Hours` | numeric |  | Hours |
| `JournalId` | nvarchar |  | Journal ID |
| `LineNum` | numeric |  | Line number |
| `PeriodDate` | datetime |  | Period date |
| `PostStatus` | int |  | Post status |
| `ProjPeriodId` | nvarchar |  | Project period ID |
| `ProjTransDate` | datetime |  | Project transaction date |
| `SalesPrice` | numeric |  | Sales price |
| `TimesheetNbr` | nvarchar |  | Timesheet number |
| `TransDate` | datetime |  | Transaction date |
| `TransId` | nvarchar |  | Transaction ID |
| `Voucher` | nvarchar |  | Voucher number |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

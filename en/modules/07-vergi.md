# Tax

[← Home](../README.md) · [Türkçe](../../moduller/07-vergi.md) · 24 tables

| Table | Description |
|---|---|
| [`TaxTable`](#taxtable) | Sales tax codes |
| [`TaxData`](#taxdata) | Sales tax rates |
| [`TaxTrans`](#taxtrans) | Posted sales tax transactions |
| [`TaxUncommitted`](#taxuncommitted) | Taxes of unposted documents |
| [`TaxGroupHeading`](#taxgroupheading) | Sales tax groups |
| [`TaxGroupData`](#taxgroupdata) | Tax codes in a sales tax group |
| [`TaxItemGroupHeading`](#taxitemgroupheading) | Item sales tax groups |
| [`TaxOnItem`](#taxonitem) | Tax codes in an item sales tax group |
| [`TaxLedgerAccountGroup`](#taxledgeraccountgroup) | Ledger posting groups for tax |
| [`TaxPeriodHead`](#taxperiodhead) | Sales tax settlement periods |
| [`TaxReportPeriod`](#taxreportperiod) | Tax reporting periods |
| [`TaxReportVoucher`](#taxreportvoucher) | Tax settlement vouchers |
| [`TaxAuthorityAddress`](#taxauthorityaddress) | Sales tax authorities |
| [`TaxExemptCodeTable`](#taxexemptcodetable) | Tax exempt codes |
| [`TaxVATNumTable`](#taxvatnumtable) | Tax exempt (VAT) numbers |
| [`TaxReportCollection`](#taxreportcollection) | Sales tax reporting codes |
| [`TaxCollectLimit`](#taxcollectlimit) | Lower and upper limits of tax amounts |
| [`TaxParameters`](#taxparameters) | Tax parameters |
| [`TaxTransGeneralJournalAccountEntry`](#taxtransgeneraljournalaccountentry) | Link between a tax transaction and a ledger line |
| [`TaxWithholdTable`](#taxwithholdtable) | Withholding tax codes |
| [`TaxWithholdData`](#taxwithholddata) | Withholding tax rates |
| [`TaxWithholdGroupHeading`](#taxwithholdgroupheading) | Withholding tax groups |
| [`TaxWithholdGroupData`](#taxwithholdgroupdata) | Codes in a withholding tax group |
| [`TaxWithholdTrans`](#taxwithholdtrans) | Withholding tax transactions |

## TaxTable

Sales tax codes

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `TaxPackagingSort`, `RetailSAFTStandardVATCode`, `RetailPrintCode`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TaxCode` | nvarchar |  | Tax code |
| `ExcludeFromInvoice` | int |  | Exclude from the invoice |
| `NegativeTax` | int |  | Negative tax |
| `NotEUSalesList` | int |  | Exclude from the EU sales list |
| `PaymentTaxCode` | nvarchar |  | Tax code used at payment |
| `PrintCode` | nvarchar |  | Print code |
| `RepFieldBaseIncoming` | int |  | Report code: taxable purchases |
| `RepFieldBaseIncomingCreditNote` | int |  | Report code: taxable purchases, credit note |
| `RepFieldBaseOutgoing` | int |  | Report code: taxable sales |
| `RepFieldBaseOutgoingCreditNote` | int |  | Report code: taxable sales, credit note |
| `RepFieldBaseUseTax` | int |  | Report code: use tax base |
| `RepFieldBaseUseTaxCreditNote` | int |  | Report code: use tax base, credit note |
| `RepFieldBaseUseTaxOffset` | int |  | Report code: offset use tax base |
| `RepFieldBaseUseTaxOffsetCreditNote` | int |  | Report code: offset use tax base, credit note |
| `RepFieldTaxFreeBuy` | int |  | Report code: tax-free purchases |
| `RepFieldTaxFreeBuyCreditNote` | int |  | Report code: tax-free purchases, credit note |
| `RepFieldTaxFreeSales` | int |  | Report code: tax-free sales |
| `RepFieldTaxFreeSalesCreditNote` | int |  | Report code: tax-free sales, credit note |
| `RepFieldTaxIncoming` | int |  | Report code: sales tax receivable |
| `RepFieldTaxIncomingCreditNote` | int |  | Report code: sales tax receivable, credit note |
| `RepFieldTaxOutgoing` | int |  | Report code: sales tax payable |
| `RepFieldTaxOutgoingCreditNote` | int |  | Report code: sales tax payable, credit note |
| `RepFieldUseTax` | int |  | Report code: use tax |
| `RepFieldUseTaxCreditNote` | int |  | Report code: use tax, credit note |
| `RepFieldUseTaxOffset` | int |  | Report code: offset use tax |
| `RepFieldUseTaxOffsetCreditNote` | int |  | Report code: offset use tax, credit note |
| `TaxAccountGroup` | nvarchar |  | Tax account group |
| `TaxBase` | int |  | Tax base |
| `TaxCalcMethod` | int |  | Tax calculation method |
| `TaxCountryRegionType` | int |  | Country type (domestic, EU, other) |
| `TaxCurrencyCode` | nvarchar |  | Tax currency code |
| `TaxIncludeInTax` | int |  | Include in the base of another tax |
| `TaxJurisdictionCode` | nvarchar |  | Tax jurisdiction code |
| `TaxLimitBase` | int |  | Amount the tax limit is based on |
| `TaxName` | nvarchar |  | Tax name |
| `TaxOnTax` | nvarchar |  | Tax on tax |
| `TaxPackagingTax` | int |  | Packaging duty |
| `TaxPeriod` | nvarchar |  | Tax period |
| `TaxPurchaseTax` | int |  | Purchase tax |
| `TaxRoundOff` | numeric |  | Tax round off |
| `TaxRoundOffType` | int |  | Rounding method |
| `TaxUnit` | nvarchar |  | Tax unit |
| `TaxWriteSelection` | int |  | How it is printed on documents |
| `UnrealizedTax` | int |  | Unrealized tax |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## TaxData

Sales tax rates

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `TaxSubstitutionMarkupValue`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PrintCode` | nvarchar |  | Print code |
| `TaxCode` | nvarchar |  | Tax code |
| `TaxFromDate` | datetime |  | Tax from date |
| `TaxLimitMax` | numeric |  | Upper tax limit |
| `TaxLimitMin` | numeric |  | Lower tax limit |
| `TaxToDate` | datetime |  | Tax to date |
| `TaxValue` | numeric |  | Tax value |
| `VATExemptPct` | numeric |  | VAT exempt percent |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TaxCode` | [`TaxTable`](#taxtable) | matches TaxCode |

## TaxTrans

Posted sales tax transactions

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CurrencyCode` | nvarchar |  | Currency code |
| `EUROTriangulation` | int |  | EURO triangulation |
| `ExemptCode` | nvarchar |  | Exempt code |
| `ExemptTax` | int |  | Exempt tax |
| `HeadingTableId` | int |  | Heading table ID |
| `IntracomVAT` | int |  | Intracom VAT |
| `InventTransId` | nvarchar |  | Lot ID (link to inventory transactions) |
| `InvoiceId` | nvarchar |  | Invoice ID |
| `JournalNum` | nvarchar |  | Journal number |
| `PostponeVAT` | int |  | Postpone VAT |
| `PrintCode` | nvarchar |  | Print code |
| `RealizedDate` | datetime |  | Realized date |
| `Source` | int |  | Source |
| `SourceBaseAmountCur` | numeric |  | Source base amount (transaction currency) |
| `SourceBaseAmountCurRegulated` | numeric |  | Source base amount (transaction currency) regulated |
| `SourceCurrencyCode` | nvarchar |  | Source currency code |
| `SourceDocumentLine` | bigint |  | Source document line |
| `SourceRecId` | bigint |  | Source record reference |
| `SourceRegulateAmountCur` | numeric |  | Source regulate amount (transaction currency) |
| `SourceTableId` | int |  | Source table ID |
| `SourceTaxAmountCur` | numeric |  | Source tax amount (transaction currency) |
| `statementId` | nvarchar |  | Statement ID |
| `TaxAmount` | numeric |  | Tax amount |
| `TaxAmountCur` | numeric |  | Tax amount (transaction currency) |
| `TaxAmountRep` | numeric |  | Tax amount reporting currency |
| `TaxAutogenerated` | int |  | Tax generated automatically |
| `TaxBaseAmount` | numeric |  | Tax base amount |
| `TaxBaseAmountCur` | numeric |  | Source base amount (transaction currency) |
| `TaxBaseAmountRep` | numeric |  | Tax base amount reporting currency |
| `TaxBaseQty` | numeric |  | Tax base quantity |
| `TaxBook` | bigint |  | Tax book |
| `TaxBookSection` | bigint |  | Tax book section |
| `TaxCode` | nvarchar |  | Tax code |
| `TaxDirection` | int |  | Tax direction |
| `TaxGroup` | nvarchar |  | Tax group |
| `TaxInCostPrice` | numeric |  | Tax in cost price |
| `TaxInCostPriceCur` | numeric |  | Tax in cost price (transaction currency) |
| `TaxInCostPriceRep` | numeric |  | Tax in cost price reporting currency |
| `TaxInCostPriceMST` | numeric |  | Tax in cost price (company currency) |
| `TaxInCostPriceRegulated` | numeric |  | Tax in cost price regulated |
| `TaxItemGroup` | nvarchar |  | Tax item group |
| `TaxJurisdictionCode` | nvarchar |  | Tax jurisdiction code |
| `TaxObligationCompany` | int |  | Tax obligation company |
| `TaxOrigin` | int |  | Tax origin |
| `TaxPeriod` | nvarchar |  | Tax period |
| `TaxPrintDetail` | int |  | Tax print detail |
| `TaxRepCounter` | int |  | Tax reporting currency counter |
| `TaxTransRefRecId` | bigint |  | Tax transaction record reference |
| `TaxValue` | numeric |  | Tax value |
| `TransDate` | datetime |  | Transaction date |
| `UnrealizedTax` | int |  | Unrealized tax |
| `UnrealizedTaxExt` | int |  | Unrealized tax extension |
| `Voucher` | nvarchar |  | Voucher number |
| `TaxAccountType` | int |  | Tax account type |
| `TaxID` | bigint |  | Tax ID |
| `VATExemptPct` | numeric |  | VAT exempt percent |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `JournalNum` | [`LedgerJournalTable`](01-genel-muhasebe.md#ledgerjournaltable) | matches JournalNum |
| `SourceCurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | matches RecId |
| `TaxCode` | [`TaxTable`](#taxtable) | matches TaxCode |
| `TaxGroup` | [`TaxGroupHeading`](#taxgroupheading) | matches TaxGroup |
| `TaxItemGroup` | [`TaxItemGroupHeading`](#taxitemgroupheading) | matches TaxItemGroup |

## TaxUncommitted

Taxes of unposted documents

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `CalculationDate`, `ExchangeRateSourceBaseAmountRegulated`, `ExchangeRateSourceRegulateAmount`, `ExchangeRateTaxAmount`, `ExchangeRateTaxBaseAmount`, `HeadingRecId`, `IsOffset`, `ManualInsertedTax`, `OperationLedgerDimension`, `OperationPostingType`, `SourceBaseAmountCurCalculated`, `SourceBaseAmountCurRaw`, `SourceTaxAmountCurReal`, `TaxBaseAmountOrig`, `TaxBaseAmountRaw`, `TaxCodeCombinationId`, `TaxLimitReached`, `TaxReports`, `Warning`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SourceCurrencyCode` | nvarchar |  | Source currency code |
| `Company` | nvarchar |  | Company |
| `CurrencyCode` | nvarchar |  | Currency code |
| `EUROTriangulation` | int |  | EURO triangulation |
| `ExchRate` | numeric |  | Exchange rate |
| `ExchRateSecond` | numeric |  | Exchange rate second |
| `ExemptTax` | int |  | Exempt tax |
| `HeadingTableId` | int |  | Heading table ID |
| `IntracomVAT` | int |  | Intracom VAT |
| `InventTransId` | nvarchar |  | Lot ID (link to inventory transactions) |
| `InvoiceId` | nvarchar |  | Invoice ID |
| `InvoiceRecId` | bigint |  | Invoice record reference |
| `IsDeleted` | int |  | Is deleted? |
| `LedgerDimension` | bigint |  | Account and dimension combination (LedgerDimension) |
| `NegativeTax` | int |  | Negative tax |
| `Posted` | int |  | Posted |
| `PostponeVAT` | int |  | Postpone VAT |
| `Prepayment` | int |  | Prepayment |
| `Source` | int |  | Source |
| `SourceBaseAmountCur` | numeric |  | Source base amount (transaction currency) |
| `SourceBaseAmountCurRegulated` | numeric |  | Source base amount (transaction currency) regulated |
| `SourceDocumentLine` | bigint |  | Source document line |
| `SourceRecId` | bigint |  | Source record reference |
| `SourceRegulateAmountCur` | numeric |  | Source regulate amount (transaction currency) |
| `SourceTableId` | int |  | Source table ID |
| `SourceTaxAmountCur` | numeric |  | Source tax amount (transaction currency) |
| `TaxAmount` | numeric |  | Tax amount |
| `TaxAmountCur` | numeric |  | Tax amount (transaction currency) |
| `TaxAmountRep` | numeric |  | Tax amount reporting currency |
| `TaxAutogenerated` | int |  | Tax generated automatically |
| `TaxBaseAmount` | numeric |  | Tax base amount |
| `TaxBaseAmountCur` | numeric |  | Source base amount (transaction currency) |
| `TaxBaseAmountRep` | numeric |  | Tax base amount reporting currency |
| `TaxBaseQty` | numeric |  | Tax base quantity |
| `TaxCode` | nvarchar |  | Tax code |
| `TaxDirection` | int |  | Tax direction |
| `TaxGroup` | nvarchar |  | Tax group |
| `TaxInCostPrice` | numeric |  | Tax in cost price |
| `TaxInCostPriceCur` | numeric |  | Tax in cost price (transaction currency) |
| `TaxInCostPriceRep` | numeric |  | Tax in cost price reporting currency |
| `TaxInCostPriceMST` | numeric |  | Tax in cost price (company currency) |
| `TaxInCostPriceRegulated` | numeric |  | Tax in cost price regulated |
| `TaxItemGroup` | nvarchar |  | Tax item group |
| `TaxOffsetUseTaxLedgerDimension` | bigint |  | Tax offset use tax account |
| `TaxOrigin` | int |  | Tax origin |
| `TransDate` | datetime |  | Transaction date |
| `Txt` | nvarchar |  | Description text |
| `UnrealizedTax` | int |  | Unrealized tax |
| `Voucher` | nvarchar |  | Voucher number |
| `ReportingCurrencyExchRateSecondary` | numeric |  | Reporting currency exchange rate secondary |
| `ReportingCurrencyExchRate` | numeric |  | Reporting currency exchange rate |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SourceCurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | matches RecId |
| `TaxCode` | [`TaxTable`](#taxtable) | matches TaxCode |
| `TaxGroup` | [`TaxGroupHeading`](#taxgroupheading) | matches TaxGroup |
| `TaxItemGroup` | [`TaxItemGroupHeading`](#taxitemgroupheading) | matches TaxItemGroup |

## TaxGroupHeading

Sales tax groups

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `MCRCity`, `MCRCountry`, `MCRCounty`, `MCRState`, `MCRZipCode`, `SearchField1`, `SearchField2`, `TaxGroupRounding`, `TaxGroupSetup`, `TaxReverseOnCashDisc`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TaxGroup` | nvarchar |  | Tax group |
| `TaxGroupName` | nvarchar |  | Tax group name |
| `TaxPrintDetail` | int |  | Tax print detail |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## TaxGroupData

Tax codes in a sales tax group

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ExemptTax` | int |  | Exempt tax |
| `IntracomVAT` | int |  | Intracom VAT |
| `TaxCode` | nvarchar |  | Tax code |
| `TaxExemptCode` | nvarchar |  | Tax exempt code |
| `TaxGroup` | nvarchar |  | Tax group |
| `UseTax` | int |  | Is it use tax? |
| `ReverseCharge` | int |  | Is it reverse charge? |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TaxCode` | [`TaxTable`](#taxtable) | matches TaxCode |
| `TaxGroup` | [`TaxGroupHeading`](#taxgroupheading) | matches TaxGroup |

## TaxItemGroupHeading

Item sales tax groups

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `EUSalesListType`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | nvarchar |  | Name |
| `TaxItemGroup` | nvarchar |  | Tax item group |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## TaxOnItem

Tax codes in an item sales tax group

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TaxCode` | nvarchar |  | Tax code |
| `TaxExemptCode` | nvarchar |  | Tax exempt code |
| `TaxItemGroup` | nvarchar |  | Tax item group |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TaxCode` | [`TaxTable`](#taxtable) | matches TaxCode |
| `TaxItemGroup` | [`TaxItemGroupHeading`](#taxitemgroupheading) | matches TaxItemGroup |

## TaxLedgerAccountGroup

Ledger posting groups for tax

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `CashDiscountIncomingLedgerDimension`, `CashDiscountOutgoingLedgerDimension`, `PennyDifferenceCustomerLedgerDimension`, `PennyDifferenceVendorLedgerDimension`, `TaxFreePercentLedgerDimension`, `TaxIncomingDifferenceLedgerDimension`, `TaxIncomingDiffOffsetLedgerDimension`, `TaxOutgoingDifferenceLedgerDimension`, `TaxOutgoingDiffOffsetLedgerDimension`, `TaxUnrealizedPayablesLedgerDimension`, `TaxUnrealizedReceivablesLedgerDimension`, `TaxUseTaxLedgerDimension`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | nvarchar |  | Name |
| `TaxAccountGroup` | nvarchar |  | Tax account group |
| `TaxIncomingLedgerDimension` | bigint |  | Sales tax receivable account |
| `TaxOffsetUseTaxLedgerDimension` | bigint |  | Tax offset use tax account |
| `TaxOutgoingLedgerDimension` | bigint |  | Sales tax payable account |
| `TaxReportLedgerDimension` | bigint |  | Tax report account |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## TaxPeriodHead

Sales tax settlement periods

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `PaymentCode`, `UseBatch`, `NotGenerateOffsetTaxTrans`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | nvarchar |  | Name |
| `PeriodUnit` | int |  | Period unit |
| `QtyUnit` | int |  | Quantity unit |
| `TaxAuthority` | nvarchar |  | Tax authority |
| `TaxCode` | nvarchar |  | Tax code |
| `TaxPeriod` | nvarchar |  | Tax period |
| `TaxID` | bigint |  | Tax ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## TaxReportPeriod

Tax reporting periods

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `LastPageNumPurch`, `LastPageNumSales`, `LastPeriod`, `VersionNum`, `SettlementPeriodInProcessBy`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Closed` | int |  | Closed (date or flag) |
| `FromDate` | datetime |  | From date |
| `TaxPeriod` | nvarchar |  | Tax period |
| `ToDate` | datetime |  | To date |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## TaxReportVoucher

Tax settlement vouchers

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `Corrections`, `TaxRepVersion`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FromDate` | datetime |  | From date |
| `Reversed` | int |  | Reversed |
| `TaxPeriod` | nvarchar |  | Tax period |
| `TaxRepCounter` | int |  | Tax reporting currency counter |
| `ToDate` | datetime |  | To date |
| `TraceNum` | nvarchar |  | Trace number |
| `TransDate` | datetime |  | Transaction date |
| `Voucher` | nvarchar |  | Voucher number |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## TaxAuthorityAddress

Sales tax authorities

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `PrintBlankPage`, `RoundOffGainLedgerDimension`, `RoundOffLossLedgerDimension`, `RoundOffType`, `SeparateTaxSummary`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountNum` | nvarchar |  | Account number (customer, vendor or account code) |
| `CellularPhone` | nvarchar |  | Cellular phone |
| `Email` | nvarchar |  | Email |
| `Location` | bigint |  | Location |
| `Name` | nvarchar |  | Name |
| `Pager` | nvarchar |  | Pager |
| `Phone` | nvarchar |  | Phone |
| `PhoneLocal` | nvarchar |  | Phone local |
| `RoundOff` | numeric |  | Round off |
| `SMS` | nvarchar |  | SMS |
| `TaxAuthority` | nvarchar |  | Tax authority |
| `TaxAuthorityId` | nvarchar |  | Tax authority |
| `TaxReportLayout` | int |  | Tax report layout |
| `TeleFax` | nvarchar |  | Fax |
| `Telex` | nvarchar |  | Telex |
| `URL` | nvarchar |  | URL |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## TaxExemptCodeTable

Tax exempt codes

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `ExemptCode` | nvarchar |  | Exempt code |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## TaxVATNumTable

Tax exempt (VAT) numbers

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CountryRegionId` | nvarchar |  | Country/region ID |
| `Name` | nvarchar |  | Name |
| `VATNum` | nvarchar |  | VAT number |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CountryRegionId` | [`LogisticsAddressCountryRegion`](22-kurulus-adres.md#logisticsaddresscountryregion) | matches CountryRegionId |

## TaxReportCollection

Sales tax reporting codes

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `TaxCorrections`, `TaxReportField`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `Name` | nvarchar |  | Name |
| `TaxReportLayout` | int |  | Tax report layout |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## TaxCollectLimit

Lower and upper limits of tax amounts

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `TaxMax`, `TaxMin`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TaxCode` | nvarchar |  | Tax code |
| `TaxFromDate` | datetime |  | Tax from date |
| `TaxToDate` | datetime |  | Tax to date |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TaxCode` | [`TaxTable`](#taxtable) | matches TaxCode |

## TaxParameters

Tax parameters

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `AllowDuplicates`, `CalculatePrinciple`, `CashDiscOnInvoice`, `CheckIntersection`, `ConditionalTax`, `JournalInclTax`, `MandatoryTaxDirection`, `MCRAutoTaxSearch`, `PurchTaxOnOperations`, `ReportAdjustment`, `ReverseOnCashDisc`, `SalesTaxPayableExchangeRateType`, `SalesTaxReceivableExchangeRateType`, `TaxBranchEnabled`, `TaxCalculationDateType`, `TaxLessCashDisc`, `TaxOnOverpayment`, `TaxSpecifyLine`, `FactureJournalFormatMappingID`, `TaxCurConvPath`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Key` | int |  | Key |
| `TaxGroup` | nvarchar |  | Tax group |
| `TaxItemGroup` | nvarchar |  | Tax item group |
| `TaxObligationCompany` | int |  | Tax obligation company |
| `ValidateTaxCode` | int |  | Validate tax code |
| `DelayTaxCalculation` | int |  | Delay tax calculation |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TaxGroup` | [`TaxGroupHeading`](#taxgroupheading) | matches TaxGroup |
| `TaxItemGroup` | [`TaxItemGroupHeading`](#taxitemgroupheading) | matches TaxItemGroup |

## TaxTransGeneralJournalAccountEntry

Link between a tax transaction and a ledger line

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `TaxTrans`, `TaxTransRelationship`, `TaxUncommitted`, `MonetaryAmountType`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GeneralJournalAccountEntry` | bigint |  | General journal account entry |
| `LedgerDimension` | bigint |  | Account and dimension combination (LedgerDimension) |
| `AccountingCurrencyAmount` | numeric |  | Amount in company currency |
| `SubledgerJournalAccountEntry` | bigint |  | Subledger journal account entry |
| `TransactionCurrency` | nvarchar |  | Transaction currency |
| `TransactionCurrencyAmount` | numeric |  | Transaction currency amount |
| `AllocationFactor` | numeric |  | Allocation factor |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `GeneralJournalAccountEntry` | [`GeneralJournalAccountEntry`](01-genel-muhasebe.md#generaljournalaccountentry) | matches RecId |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |
| `SubledgerJournalAccountEntry` | [`SubledgerJournalAccountEntry`](01-genel-muhasebe.md#subledgerjournalaccountentry) | matches RecId |
| `TransactionCurrency` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |

## TaxWithholdTable

Withholding tax codes

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `TaxWithhold770Form`, `TaxWithholdBaseType`, `TaxWithholdReasonCode`, `TaxWithholdRecipient`, `TaxWithholdRoundOff`, `TaxWithholdRoundOffType`, `TaxWithholdServiceType`, `TaxWithholdSource`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CurrencyCode` | nvarchar |  | Currency code |
| `LedgerDimension` | bigint |  | Account and dimension combination (LedgerDimension) |
| `TaxReportLedgerDimension` | bigint |  | Tax report account |
| `TaxWithholdCode` | nvarchar |  | Tax withholding code |
| `TaxWithholdName` | nvarchar |  | Withholding tax name |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |

## TaxWithholdData

Withholding tax rates

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `TaxWithholdExclude`, `TaxWithholdLimitMax`, `TaxWithholdLimitMin`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TaxWithholdCode` | nvarchar |  | Tax withholding code |
| `TaxWithholdFromDate` | datetime |  | Withholding tax from date |
| `TaxWithholdToDate` | datetime |  | Withholding tax to date |
| `TaxWithholdValue` | numeric |  | Withholding tax rate |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## TaxWithholdGroupHeading

Withholding tax groups

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `TaxWithholdGroupName`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TaxWithholdGroup` | nvarchar |  | Tax withholding group |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## TaxWithholdGroupData

Codes in a withholding tax group

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TaxWithholdCode` | nvarchar |  | Tax withholding code |
| `TaxWithholdGroup` | nvarchar |  | Tax withholding group |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## TaxWithholdTrans

Withholding tax transactions

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `CompetenceDate`, `CustTransInvoiceId`, `CustTransPaymId`, `ExemptedAmount`, `InvoiceBaseAmount`, `InvoiceCurrency`, `InvoiceExemptedAmount`, `InvoiceNotTaxableByTreaty`, `InvoiceNotTaxableExpenses`, `InvoiceTaxAmount`, `InvoiceTaxWithholdAmount`, `InvoiceWithholdBaseAmount`, `NotTaxableByTreaty`, `NotTaxableExpenses`, `PaymCompany`, `PaymCurrency`, `PaymExemptedAmount`, `PaymNotTaxableByTreaty`, `PaymNotTaxableExpenses`, `PaymTaxWithholdAmount`, `PaymVendor`, `PaymWithholdBaseAmount`, `Settled`, `SpecTransId`, `TaxExemptedAmount`, `TaxNotTaxableByTreaty`, `TaxNotTaxableExpenses`, `TaxTaxWithholdAmount`, `TaxWithholdCurrency`, `VendTransInvoiceId`, `VendTransPaymId`, `VoucherInvoice`, `WithholdBaseAmount`, `TaxWithholdAccumulatedBaseAmount`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `VendAccount` | nvarchar |  | Vendor account |
| `CustAccount` | nvarchar |  | Customer account |
| `Invoice` | nvarchar |  | Invoice |
| `InvoiceAmount` | numeric |  | Invoice amount |
| `JournalNum` | nvarchar |  | Journal number |
| `LedgerDimension` | bigint |  | Account and dimension combination (LedgerDimension) |
| `Posted` | int |  | Posted |
| `SettlementVoucher` | nvarchar |  | Settlement voucher |
| `TaxWithholdAmount` | numeric |  | Withholding tax amount |
| `TaxWithholdBaseAmount` | numeric |  | Withholding tax base amount |
| `TaxWithholdCode` | nvarchar |  | Tax withholding code |
| `TaxWithholdGroup` | nvarchar |  | Tax withholding group |
| `TransDate` | datetime |  | Transaction date |
| `Voucher` | nvarchar |  | Voucher number |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `VendAccount` | [`VendTable`](05-satici.md#vendtable) | matches AccountNum |
| `CustAccount` | [`CustTable`](04-musteri.md#custtable) | matches AccountNum |
| `JournalNum` | [`LedgerJournalTable`](01-genel-muhasebe.md#ledgerjournaltable) | matches JournalNum |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |

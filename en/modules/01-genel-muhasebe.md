# General Ledger

[← Home](../README.md) · [Türkçe](../../moduller/01-genel-muhasebe.md) · 57 tables

| Table | Description |
|---|---|
| [`MainAccount`](#mainaccount) | Main accounts (chart of accounts) |
| [`MainAccountCategory`](#mainaccountcategory) | Main account categories |
| [`MainAccountTranslation`](#mainaccounttranslation) | Translations of main account names |
| [`MainAccountLegalEntity`](#mainaccountlegalentity) | Company-specific settings of a main account |
| [`LedgerChartOfAccounts`](#ledgerchartofaccounts) | Chart of accounts definitions |
| [`Ledger`](#ledger) | Ledger of a company: chart of accounts, currency, fiscal calendar |
| [`GeneralJournalEntry`](#generaljournalentry) | General journal entry header (posted) |
| [`GeneralJournalAccountEntry`](#generaljournalaccountentry) | General journal entry lines: account, amount, debit or credit |
| [`GeneralJournalAccountEntryDimension`](#generaljournalaccountentrydimension) | Dimension data of a ledger entry line |
| [`LedgerEntryJournal`](#ledgerentryjournal) | Journal link of a ledger entry |
| [`LedgerEntryJournalizing`](#ledgerentryjournalizing) | Journalizing record of a ledger line |
| [`LedgerEntry`](#ledgerentry) | Extra data of a ledger line (bank, asset, payment) |
| [`LedgerJournalTable`](#ledgerjournaltable) | Journal header (general, payment and invoice journals) |
| [`LedgerJournalTrans`](#ledgerjournaltrans) | Journal lines |
| [`LedgerJournalName`](#ledgerjournalname) | Journal names and types |
| [`LedgerJournalTrans_Asset`](#ledgerjournaltrans_asset) | Fixed asset data of a journal line |
| [`LedgerJournalTransTaxExtensionIN`](#ledgerjournaltranstaxextensionin) | Extra tax data of a journal line |
| [`LedgerJournalTxt`](#ledgerjournaltxt) | Standard texts used in journals |
| [`LedgerJournalControlHeader`](#ledgerjournalcontrolheader) | Journal control rules |
| [`LedgerParameters`](#ledgerparameters) | General ledger parameters |
| [`LedgerSystemAccounts`](#ledgersystemaccounts) | Accounts used for automatic transactions |
| [`LedgerInterCompany`](#ledgerintercompany) | Intercompany accounting setup |
| [`LedgerTransSettlement`](#ledgertranssettlement) | Settlement of ledger lines |
| [`LedgerTransVoucherLink`](#ledgertransvoucherlink) | Linked vouchers |
| [`LedgerClosingSheet`](#ledgerclosingsheet) | Closing sheet header |
| [`LedgerClosingTable`](#ledgerclosingtable) | Accounts of a closing sheet |
| [`LedgerClosingTrans`](#ledgerclosingtrans) | Transactions of a closing sheet |
| [`LedgerAccrualTable`](#ledgeraccrualtable) | Accrual schemes |
| [`LedgerAllocationRule`](#ledgerallocationrule) | Ledger allocation rules |
| [`LedgerAllocationRuleSource`](#ledgerallocationrulesource) | Source of an allocation rule |
| [`LedgerAllocationRuleDestination`](#ledgerallocationruledestination) | Destination of an allocation rule |
| [`LedgerAllocateKey`](#ledgerallocatekey) | Period allocation keys |
| [`LedgerAllocateTrans`](#ledgerallocatetrans) | Lines of a period allocation key |
| [`LedgerEliminationRule`](#ledgereliminationrule) | Elimination rules for consolidation |
| [`LedgerEliminationRuleLine`](#ledgereliminationruleline) | Lines of an elimination rule |
| [`LedgerConsolidateHist`](#ledgerconsolidatehist) | History of consolidations |
| [`LedgerConsolidateHistRef`](#ledgerconsolidatehistref) | Links to consolidated entries |
| [`LedgerExchAdjHist`](#ledgerexchadjhist) | History of ledger foreign currency revaluations |
| [`LedgerPostingJournal`](#ledgerpostingjournal) | Posting journal definitions |
| [`LedgerPeriodModuleAccessControl`](#ledgerperiodmoduleaccesscontrol) | Period access by module |
| [`TransactionReversalTrans`](#transactionreversaltrans) | Reversed transactions |
| [`ReasonTable`](#reasontable) | Reason codes |
| [`ReasonTableRef`](#reasontableref) | Reasons entered on records |
| [`TransactTxt`](#transacttxt) | Default texts written on transactions |
| [`SubledgerJournalEntry`](#subledgerjournalentry) | Subledger journal entry header |
| [`SubledgerJournalAccountEntry`](#subledgerjournalaccountentry) | Subledger journal entry lines |
| [`SubledgerVoucherGeneralJournalEntry`](#subledgervouchergeneraljournalentry) | Link between subledger voucher and general journal entry |
| [`SubledgerJournalAccountEntryDistribution`](#subledgerjournalaccountentrydistribution) | Accounting distribution link of a subledger line |
| [`AccountingDistribution`](#accountingdistribution) | Accounting distribution of a document line |
| [`AccountingEvent`](#accountingevent) | Accounting events |
| [`SourceDocumentHeader`](#sourcedocumentheader) | Source document header |
| [`SourceDocumentLine`](#sourcedocumentline) | Source document line |
| [`JournalizingDefinition`](#journalizingdefinition) | Posting definitions |
| [`FiscalCalendar`](#fiscalcalendar) | Fiscal calendars |
| [`FiscalCalendarYear`](#fiscalcalendaryear) | Fiscal years |
| [`FiscalCalendarPeriod`](#fiscalcalendarperiod) | Fiscal periods |
| [`LedgerFiscalCalendarPeriod`](#ledgerfiscalcalendarperiod) | Open or closed status of a period by company |

## MainAccount

Main accounts (chart of accounts)

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `SRUCode`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountCategoryRef` | int |  | Account category reference |
| `CloseType` | int |  | Close type |
| `Closing` | int |  | Closing |
| `ConsolidationMainAccount` | nvarchar |  | Consolidation main account |
| `CurrencyCode` | nvarchar |  | Currency code |
| `DebitCreditBalanceDemand` | int |  | Debit credit balance demand |
| `DebitCreditCheck` | int |  | Debit credit check |
| `DebitCreditProposal` | int |  | Debit credit proposal |
| `ExchangeAdjusted` | int |  | Exchange adjusted |
| `ExchangeAdjustmentRateType` | bigint |  | Exchange adjustment rate type |
| `FinancialReportingExchangeRateType` | bigint |  | Financial reporting exchange rate type |
| `FinancialReportingTranslationType` | int |  | Financial reporting translation type |
| `LedgerChartOfAccounts` | bigint |  | Ledger chart of accounts |
| `MainAccountId` | nvarchar |  | Main account ID |
| `MainAccountTemplate` | bigint |  | Main account template |
| `MandatoryPaymentReference` | int |  | Mandatory payment reference |
| `Monetary` | int |  | Monetary |
| `Name` | nvarchar |  | Name |
| `OffsetLedgerDimension` | bigint |  | Offset account |
| `OpeningAccount` | bigint |  | Opening account |
| `ParentMainAccount` | bigint |  | Parent main account |
| `PostingType` | int |  | Posting type |
| `ReportingAccountType` | int |  | Reporting account type |
| `Type` | int |  | Type |
| `UnitOfMeasure` | bigint |  | Unit of measure |
| `UserInfoId` | nvarchar |  | User info ID |
| `ValidateCurrency` | int |  | Validate currency |
| `ValidatePosting` | int |  | Validate posting |
| `ValidateUser` | int |  | Validate user |
| `ReportingExchangeAdjustmentRateType` | bigint |  | Reporting exchange adjustment rate type |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `LedgerChartOfAccounts` | [`LedgerChartOfAccounts`](#ledgerchartofaccounts) | matches RecId |
| `OffsetLedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |

## MainAccountCategory

Main account categories

> Shared by all companies; there is no `DataAreaId` column.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountCategory` | nvarchar |  | Account category reference |
| `AccountCategoryRef` | int |  | Account category reference |
| `AccountCategoryDisplayOrder` | int |  | Category display order |
| `AccountType` | int |  | Account type |
| `Closed` | int |  | Closed (date or flag) |
| `Description` | nvarchar |  | Description |
| `RecId` | bigint |  | Record ID (primary key) |

## MainAccountTranslation

Translations of main account names

> Shared by all companies; there is no `DataAreaId` column.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LanguageId` | nvarchar |  | Language ID |
| `MainAccount` | bigint |  | Main account |
| `Name` | nvarchar |  | Name |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `MainAccount` | [`MainAccount`](#mainaccount) | matches RecId |

## MainAccountLegalEntity

Company-specific settings of a main account

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `AutoAllocate`, `FixedDimensions`, `TaxFree`, `TaxItemGroupHeadingDataAreaId`, `TaxTableDataAreaId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `LegalEntity` | bigint |  | Legal entity |
| `ExchangeAdjustmentRateType` | bigint |  | Exchange adjustment rate type |
| `MainAccount` | bigint |  | Main account |
| `ReportingExchangeAdjustmentRateType` | bigint |  | Reporting exchange adjustment rate type |
| `TaxCode` | nvarchar |  | Tax code |
| `TaxDirection` | int |  | Tax direction |
| `TaxGroup` | nvarchar |  | Tax group |
| `TaxItemGroup` | nvarchar |  | Tax item group |
| `ValidateTaxCode` | int |  | Validate tax code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `MainAccount` | [`MainAccount`](#mainaccount) | matches RecId |

## LedgerChartOfAccounts

Chart of accounts definitions

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `MainAccountFormatMask`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `Name` | nvarchar |  | Name |
| `RecId` | bigint |  | Record ID (primary key) |

## Ledger

Ledger of a company: chart of accounts, currency, fiscal calendar

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `MostRecentYearEndClose`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountingCurrency` | nvarchar |  | Accounting currency |
| `BudgetExchangeRateType` | bigint |  | Budget exchange rate type |
| `ChartOfAccounts` | bigint |  | Ledger chart of accounts |
| `DefaultExchangeRateType` | bigint |  | Default exchange rate type |
| `Description` | nvarchar |  | Description |
| `FiscalCalendar` | bigint |  | Fiscal calendar |
| `IsBudgetControlEnabled` | int |  | Is budget control enabled? |
| `Name` | nvarchar |  | Name |
| `PrimaryForLegalEntity` | bigint |  | Legal entity of the ledger |
| `ReportingCurrency` | nvarchar |  | Reporting currency |
| `ReportingCurrencyExchangeRateType` | bigint |  | Reporting currency exchange rate type |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AccountingCurrency` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `ChartOfAccounts` | [`LedgerChartOfAccounts`](#ledgerchartofaccounts) | matches RecId |
| `FiscalCalendar` | [`FiscalCalendar`](#fiscalcalendar) | matches RecId |
| `PrimaryForLegalEntity` | [`CompanyInfo`](22-kurulus-adres.md#companyinfo) | matches RecId |
| `ReportingCurrency` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |

## GeneralJournalEntry

General journal entry header (posted)

> Shared by all companies; there is no `DataAreaId` column.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountingDate` | datetime |  | Accounting date |
| `AcknowledgementDate` | datetime |  | Acknowledgement date |
| `DocumentDate` | datetime |  | Document date |
| `DocumentNumber` | nvarchar |  | Document number |
| `FiscalCalendarPeriod` | bigint |  | Fiscal calendar period |
| `FiscalCalendarYear` | bigint |  | Fiscal calendar year |
| `JournalCategory` | int |  | Journal category |
| `JournalNumber` | nvarchar |  | Journal number |
| `Ledger` | bigint |  | Ledger |
| `PostingLayer` | int |  | Posting layer (0 current, 1 operations, 2 tax) * |
| `SubledgerJournalEntry` | bigint |  | Subledger journal entry |
| `TransferId` | bigint |  | Transfer ID |
| `SubledgerVoucher` | nvarchar |  | Subledger voucher |
| `SubledgerVoucherDataAreaId` | nvarchar |  | Subledger voucher data area ID |
| `LedgerEntryJournal` | bigint |  | Ledger entry journal |
| `LedgerPostingJournal` | nvarchar |  | Ledger posting journal |
| `LedgerPostingJournalDataAreaId` | nvarchar |  | Ledger posting journal data area ID |
| `BudgetSourceLedgerEntryPosted` | bigint |  | Budget source ledger entry posted |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FiscalCalendarPeriod` | [`FiscalCalendarPeriod`](#fiscalcalendarperiod) | matches RecId |
| `FiscalCalendarYear` | [`FiscalCalendarYear`](#fiscalcalendaryear) | matches RecId |
| `Ledger` | [`Ledger`](#ledger) | matches RecId |
| `LedgerEntryJournal` | [`LedgerEntryJournal`](#ledgerentryjournal) | matches RecId |

## GeneralJournalAccountEntry

General journal entry lines: account, amount, debit or credit

> Shared by all companies; there is no `DataAreaId` column.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountingCurrencyAmount` | numeric |  | Amount in company currency |
| `AllocationLevel` | int |  | Allocation level |
| `GeneralJournalEntry` | bigint |  | General journal entry |
| `HistoricalExchangeRateDate` | datetime |  | Historical exchange rate date |
| `IsCorrection` | int |  | Is correction? |
| `IsCredit` | int |  | Is credit? |
| `LedgerAccount` | nvarchar |  | Ledger account |
| `LedgerDimension` | bigint |  | Account and dimension combination (LedgerDimension) |
| `PostingType` | int |  | Posting type |
| `Quantity` | numeric |  | Quantity |
| `ReportingCurrencyAmount` | numeric |  | Reporting currency amount |
| `SkipCreditCalculation` | int |  | Skip credit calculation |
| `SubledgerJournalEntry` | bigint |  | Subledger journal entry |
| `Text` | nvarchar |  | Text |
| `TransactionCurrencyAmount` | numeric |  | Transaction currency amount |
| `TransactionCurrencyCode` | nvarchar |  | Transaction currency code |
| `MainAccount` | bigint |  | Main account |
| `ProjTableDataAreaId` | nvarchar |  | Project table data area ID |
| `ReasonRef` | bigint |  | Reason reference |
| `PaymentReference` | nvarchar |  | Payment reference |
| `AssetLeasePostingTypes` | int |  | Asset lease posting types |
| `AssetLeaseTransactionType` | int |  | Asset lease transaction type |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `GeneralJournalEntry` | [`GeneralJournalEntry`](#generaljournalentry) | matches RecId |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |
| `TransactionCurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `MainAccount` | [`MainAccount`](#mainaccount) | matches RecId |

## GeneralJournalAccountEntryDimension

Dimension data of a ledger entry line

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `CurrentSessionId`, `GeneralJournalAccountEntryHash`, `UTCTimestamp`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GeneralJournalAccountEntry` | bigint |  | General journal account entry |
| `MainAccount` | bigint |  | Main account |
| `PostingLayer` | int |  | Posting layer (0 current, 1 operations, 2 tax) * |
| `SessionId` | int |  | Session ID |
| `Type` | int |  | Type |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `GeneralJournalAccountEntry` | [`GeneralJournalAccountEntry`](#generaljournalaccountentry) | matches RecId |
| `MainAccount` | [`MainAccount`](#mainaccount) | matches RecId |

## LedgerEntryJournal

Journal link of a ledger entry

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `LedgerJournalTableDataAreaId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `JournalNumber` | nvarchar |  | Journal number |
| `RecId` | bigint |  | Record ID (primary key) |

## LedgerEntryJournalizing

Journalizing record of a ledger line

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `Journal`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GeneralJournalAccountEntry` | bigint |  | General journal account entry |
| `SequenceNumber` | int |  | Sequence number |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `GeneralJournalAccountEntry` | [`GeneralJournalAccountEntry`](#generaljournalaccountentry) | matches RecId |

## LedgerEntry

Extra data of a ledger line (bank, asset, payment)

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `ConsolidatedCompany`, `BankDataAreaId`, `CompanyBankAccount`, `IsBridgingPosting`, `IsExchangeAdjustment`, `ThirdPartyBankAccount`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ExchangeRateDate` | datetime |  | Exchange rate date |
| `GeneralJournalAccountEntry` | bigint |  | General journal account entry |
| `PaymentMode` | nvarchar |  | Payment mode |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `GeneralJournalAccountEntry` | [`GeneralJournalAccountEntry`](#generaljournalaccountentry) | matches RecId |

## LedgerJournalTable

Journal header (general, payment and invoice journals)

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `UserBlockId` | nvarchar |  | User block ID |
| `Approver` | bigint |  | Approver |
| `BankAccountId` | nvarchar |  | Bank account ID |
| `BankRemittanceType` | int |  | Bank remittance type |
| `CurrencyCode` | nvarchar |  | Currency code |
| `CurrentOperationsTax` | int |  | Posting layer of the journal (current, operations, tax) |
| `CustVendNegInstProtestProcess` | int |  | Customer vendor negotiable instrument protest process |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DetailSummaryPosting` | int |  | Detail summary posting |
| `DocumentNum` | nvarchar |  | Document number |
| `EndBalance` | numeric |  | End balance |
| `EUROTriangulation` | int |  | EURO triangulation |
| `ExchRate` | numeric |  | Exchange rate |
| `ExchrateSecondary` | numeric |  | Exchange rate secondary |
| `FixedExchRate` | int |  | Fixed exchange rate |
| `FixedOffsetAccount` | int |  | Fixed offset account |
| `GroupBlockId` | nvarchar |  | Group block ID |
| `InUseBy` | nvarchar |  | In use by |
| `JournalBalance` | numeric |  | Journal balance |
| `JournalName` | nvarchar |  | Journal name |
| `JournalNum` | nvarchar |  | Journal number |
| `JournalTotalCredit` | numeric |  | Journal total credit |
| `JournalTotalDebit` | numeric |  | Journal total debit |
| `journalTotalOffsetBalance` | numeric |  | Journal total offset balance |
| `JournalType` | int |  | Journal type (0 daily, 2 invoice register, 3 approval, 4 vendor disbursement, 7 customer payment, 10 vendor invoice recording, 13 fixed assets) |
| `LedgerJournalInclTax` | int |  | Ledger journal incl tax |
| `LinesLimitBeforeDistribution` | int |  | Lines limit before distribution |
| `Log` | nvarchar |  | Log |
| `Name` | nvarchar |  | Name |
| `NumberSequenceTable` | bigint |  | Number sequence table |
| `NumOfLines` | int |  | Number of lines |
| `OffsetAccountType` | int |  | Offset account type |
| `OffsetLedgerDimension` | bigint |  | Offset account |
| `OriginalCompany` | nvarchar |  | Original company |
| `OriginalJournalNum` | nvarchar |  | Original journal number |
| `Posted` | int |  | Posted |
| `PostedDateTime` | datetime |  | Posted date time |
| `ProtestSettledBill` | int |  | Protest settled bill |
| `RejectedBy` | nvarchar |  | Rejected by |
| `ReportedAsReadyBy` | nvarchar |  | Reported as ready by |
| `RetailStatementId` | nvarchar |  | Retail statement ID |
| `ReverseDate` | datetime |  | Reverse date |
| `ReverseEntry` | int |  | Reverse entry |
| `SessionId` | int |  | Session ID |
| `SessionLoginDateTime` | datetime |  | Session login date time |
| `SystemBlocked` | int |  | System blocked |
| `TaxObligationCompany` | int |  | Tax obligation company |
| `VoucherAllocatedAtPosting` | int |  | Voucher allocated at posting |
| `WorkflowApprovalStatus` | int |  | Workflow approval status |
| `IsLedgerDimensionNameUpdated` | int |  | Is account name updated? |
| `ReportingCurrencyExchRate` | numeric |  | Reporting currency exchange rate |
| `ReportingCurrencyExchRateSecondary` | numeric |  | Reporting currency exchange rate secondary |
| `ReportingCurrencyFixedExchRate` | int |  | Reporting currency fixed exchange rate |
| `JournalTotalCreditReportingCurrency` | numeric |  | Journal total credit reporting currency |
| `JournalTotalDebitReportingCurrency` | numeric |  | Journal total debit reporting currency |
| `IntegrationKey` | nvarchar |  | Integration key |
| `DelayTaxCalculation` | int |  | Delay tax calculation |
| `AssetLeaseProcessId` | uniqueidentifier |  | Asset lease process ID |
| `RevRecReallocationId` | nvarchar |  | Revenue recognition reallocation ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BankAccountId` | [`BankAccountTable`](06-banka.md#bankaccounttable) | matches AccountID |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `JournalName` | [`LedgerJournalName`](#ledgerjournalname) | matches JournalName |
| `NumberSequenceTable` | [`NumberSequenceTable`](23-sistem.md#numbersequencetable) | matches RecId |
| `OffsetLedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |

## LedgerJournalTrans

Journal lines

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `CustEinvoicePaymDeliveryNum`, `CustEinvoicePaymSectionNum`, `CustEinvoicePaymTransNum`, `MCRCCGeneralLedgerId`, `RCashPayTransType`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PoolRecId` | bigint |  | Pool record reference |
| `PaymentAccount` | nvarchar |  | Payment account |
| `Company` | nvarchar |  | Company |
| `AccountType` | int |  | Account type (0 ledger, 1 customer, 2 vendor, 3 project, 5 fixed assets, 6 bank) |
| `AcknowledgementDate` | datetime |  | Acknowledgement date |
| `AmountCurCredit` | numeric |  | Amount (transaction currency) credit |
| `AmountCurDebit` | numeric |  | Amount (transaction currency) debit |
| `Approved` | int |  | Approved |
| `Approver` | bigint |  | Approver |
| `BankAccountId` | nvarchar |  | Bank account ID |
| `BankBillOfExchangeNum` | nvarchar |  | Bank bill of exchange number |
| `BankCentralBankPurposeCode` | nvarchar |  | Bank central bank purpose code |
| `BankCentralBankPurposeText` | nvarchar |  | Bank central bank purpose text |
| `BankChequeDepositTransRefRecID` | bigint |  | Bank cheque deposit transaction record reference |
| `BankChequeNum` | nvarchar |  | Bank cheque number |
| `BankCurrency` | nvarchar |  | Bank currency |
| `BankCurrencyAmount` | numeric |  | Bank currency amount |
| `BankDepositNum` | nvarchar |  | Bank deposit number |
| `BankDepositVoucher` | int |  | Bank deposit voucher |
| `BankNegInstRecipientName` | nvarchar |  | Bank negotiable instrument recipient name |
| `BankPromissoryNoteNum` | nvarchar |  | Bank promissory note number |
| `BankReconcileAccountAtPost` | int |  | Reconcile the bank account when posting |
| `BankRemittanceFileId` | nvarchar |  | Bank remittance file ID |
| `BankRemittanceType` | int |  | Bank remittance type |
| `BankTransType` | nvarchar |  | Bank transaction type |
| `BudgetSourceLedgerEntryUnposted` | bigint |  | Budget source ledger entry unposted |
| `Cancel` | int |  | Cancel |
| `CashDiscAmount` | numeric |  | Cash discount amount |
| `CashDiscBaseDate` | datetime |  | Cash discount base date |
| `CashDiscBaseDays` | int |  | Cash discount base days |
| `CashDiscCode` | nvarchar |  | Cash discount code |
| `CashDiscPercent` | numeric |  | Cash discount percent |
| `CurrencyCode` | nvarchar |  | Currency code |
| `CustBankAccount` | bigint |  | Customer bank account |
| `CustTransId` | bigint |  | Customer transaction ID |
| `CustVendBankAccountId` | nvarchar |  | Customer vendor bank account ID |
| `CustVendNegInstProtestReason` | int |  | Customer vendor negotiable instrument protest reason |
| `DateCashDisc` | datetime |  | Date cash discount |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DocumentDate` | datetime |  | Document date |
| `DocumentNum` | nvarchar |  | Document number |
| `Due` | datetime |  | Due |
| `EnterpriseNumber` | nvarchar |  | Enterprise number |
| `ErrorCodePayment` | nvarchar |  | Error code payment |
| `EUSalesList` | nvarchar |  | EU sales list |
| `ExchRate` | numeric |  | Exchange rate |
| `ExchRateSecond` | numeric |  | Exchange rate second |
| `FileCreated` | datetime |  | Date the file was created |
| `ForeignCompany` | nvarchar |  | Foreign company |
| `ForeignVoucher` | nvarchar |  | Foreign voucher |
| `FreqCode` | int |  | Freq code |
| `FreqValue` | int |  | Freq value |
| `FurtherPostingRecId` | bigint |  | Further posting record reference |
| `FurtherPostingType` | int |  | Further posting type |
| `ImportDate` | datetime |  | Import date |
| `Invisible` | int |  | Invisible |
| `Invoice` | nvarchar |  | Invoice |
| `InvoiceReleaseDate` | datetime |  | Invoice release date |
| `JournalNum` | nvarchar |  | Journal number |
| `LastTransferred` | datetime |  | Last transferred |
| `LedgerDimension` | bigint |  | Account and dimension combination (LedgerDimension) |
| `LineNum` | numeric |  | Line number |
| `Listcode` | int |  | EU sales list code |
| `LoadingDate` | datetime |  | Loading date |
| `MainAccountType` | varbinary |  | Main account type |
| `MarkedInvoice` | nvarchar |  | Marked invoice |
| `MarkedInvoiceCompany` | nvarchar |  | Marked invoice company |
| `MarkedInvoiceRecId` | bigint |  | Marked invoice record reference |
| `MCRPaymOrderID` | nvarchar |  | Payment order ID |
| `MCRPrintTxtOnCheck` | int |  | Print text on check |
| `MCRRefPaymID` | bigint |  | Reference payment ID |
| `NegInstId` | nvarchar |  | Negotiable instrument ID |
| `NoEdit` | int |  | No edit |
| `OffsetAccountType` | int |  | Offset account type (0 ledger, 1 customer, 2 vendor, 3 project, 5 fixed assets, 6 bank) |
| `OffsetCompany` | nvarchar |  | Offset company |
| `OffsetDefaultDimension` | bigint |  | Offset default dimension |
| `OffsetLedgerDimension` | bigint |  | Offset account |
| `OffsetTxt` | nvarchar |  | Offset text |
| `Payment` | nvarchar |  | Terms of payment |
| `PaymentNotes` | nvarchar |  | Payment notes |
| `PaymentSequenceNum` | int |  | Payment sequence number |
| `PaymentStatus` | int |  | Payment status |
| `PaymId` | nvarchar |  | Payment ID |
| `PaymInstruction1` | bigint |  | Payment instruction 1 |
| `PaymInstruction2` | bigint |  | Payment instruction 2 |
| `PaymInstruction3` | bigint |  | Payment instruction 3 |
| `PaymInstruction4` | bigint |  | Payment instruction 4 |
| `PaymMode` | nvarchar |  | Payment mode |
| `PaymReference` | nvarchar |  | Payment reference |
| `PaymSpec` | nvarchar |  | Payment spec |
| `PostingProfile` | nvarchar |  | Posting profile |
| `Prepayment` | int |  | Prepayment |
| `Price` | numeric |  | Price |
| `PurchIdRange` | nvarchar |  | Purchase ID range |
| `PurchLedgerPosting` | int |  | Purchase ledger posting |
| `Qty` | numeric |  | Quantity |
| `RCashDocRepresPersonId` | nvarchar |  | Representative on the cash document |
| `RCashDocRepresType` | int |  | Type of the representative on the cash document |
| `ReasonRefRecID` | bigint |  | Reason record reference |
| `ReleaseDate` | datetime |  | Release date |
| `ReleaseDateComment` | nvarchar |  | Release date comment |
| `RemainAmount` | numeric |  | Remaining amount |
| `RemittanceAddress` | bigint |  | Remittance address |
| `RemittanceLocation` | bigint |  | Remittance location |
| `RemitteeCurrency` | nvarchar |  | Remittee currency |
| `ReverseDate` | datetime |  | Reverse date |
| `ReverseEntry` | int |  | Reverse entry |
| `RevRecId` | bigint |  | Revenue recognition ID |
| `SettleVoucher` | int |  | Settle voucher |
| `SkipBlockedForManualEntryCheck` | int |  | Skip blocked for manual entry check |
| `Tax1099Amount` | numeric |  | Amount to report on the 1099 form (US) |
| `Tax1099Fields` | bigint |  | Box on the 1099 form (US) |
| `Tax1099RecId` | bigint |  | 1099 box definition record (US) |
| `Tax1099State` | nvarchar |  | 1099 state (US) |
| `Tax1099StateAmount` | numeric |  | 1099 state amount (US) |
| `TaxCode` | nvarchar |  | Tax code |
| `TaxDirectionControl` | int |  | Tax direction control |
| `TaxGroup` | nvarchar |  | Tax group |
| `TaxItemGroup` | nvarchar |  | Tax item group |
| `TaxWithholdGroup` | nvarchar |  | Tax withholding group |
| `TransactionType` | int |  | Transaction type |
| `TransDate` | datetime |  | Transaction date |
| `Transfer` | int |  | Transfer |
| `Transferred` | int |  | Transferred |
| `TransferredBy` | nvarchar |  | Transferred by |
| `TransferredOn` | datetime |  | Transferred on |
| `TransferredTo` | nvarchar |  | Transferred to |
| `Triangulation` | int |  | Triangulation |
| `Txt` | nvarchar |  | Description text |
| `VATNumJournal` | nvarchar |  | VAT number journal |
| `VendBankAccount` | bigint |  | Vendor bank account |
| `VendTransId` | bigint |  | Vendor transaction ID |
| `Voucher` | nvarchar |  | Voucher number |
| `DelayTaxCalculation` | int |  | Delay tax calculation |
| `DirectDebitMandate` | bigint |  | Direct debit mandate |
| `OldLineNum` | numeric |  | Old line number |
| `LedgerDimensionName` | nvarchar |  | Account name |
| `ReportingCurrencyExchRate` | numeric |  | Reporting currency exchange rate |
| `ReportingCurrencyExchRateSecondary` | numeric |  | Reporting currency exchange rate secondary |
| `ElectronicPaymentNumber` | nvarchar |  | Electronic payment number |
| `SalesOrderId` | nvarchar |  | Sales order ID |
| `CreditCardAuthTransRefId` | bigint |  | Credit card auth transaction reference ID |
| `AssetLeaseStatus` | int |  | Asset lease status |
| `AssetLeasePostingTypes` | int |  | Asset lease posting types |
| `RevRecDeferredLine` | bigint |  | Revenue recognition deferred line |
| `RevRecDeferredRecognizedQty` | numeric |  | Revenue recognition deferred recognized quantity |
| `RevRecDeferredType` | int |  | Revenue recognition deferred type |
| `RevRecLedgerPostingType` | int |  | Revenue recognition ledger posting type |
| `RevRecNewValuesFromReallocation` | int |  | Values come from revenue reallocation |
| `RevRecSalesId` | nvarchar |  | Revenue recognition sales ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BankAccountId` | [`BankAccountTable`](06-banka.md#bankaccounttable) | matches AccountID |
| `CashDiscCode` | [`CashDisc`](05-satici.md#cashdisc) | matches CashDiscCode |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `CustBankAccount` | [`CustBankAccount`](04-musteri.md#custbankaccount) | matches RecId |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `JournalNum` | [`LedgerJournalTable`](#ledgerjournaltable) | matches JournalNum |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |
| `OffsetLedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |
| `Payment` | [`PaymTerm`](05-satici.md#paymterm) | matches PaymTermId |
| `PaymMode` | [`CustPaymModeTable`](04-musteri.md#custpaymmodetable) | matches PaymMode |
| `PostingProfile` | [`CustLedger`](04-musteri.md#custledger) | matches PostingProfile |
| `ReasonRefRecID` | [`ReasonTableRef`](#reasontableref) | matches RecId |
| `TaxCode` | [`TaxTable`](07-vergi.md#taxtable) | matches TaxCode |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |
| `VendBankAccount` | [`VendBankAccount`](05-satici.md#vendbankaccount) | matches RecId |

## LedgerJournalName

Journal names and types

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `EndBalanceControl`, `LedgerJournalFeePosting`, `NewVoucher`, `TaxBookTypeJournal`, `TaxHideAmountFields`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ApproveActive` | int |  | Approve active |
| `ApproveGroupId` | nvarchar |  | Approve group ID |
| `BlockUserGroupId` | nvarchar |  | Block user group ID |
| `Configuration` | nvarchar |  | Configuration |
| `CurrencyCode` | nvarchar |  | Currency code |
| `CurrentOperationsTax` | int |  | Posting layer of the journal (current, operations, tax) |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DetailSummary` | int |  | Detail summary |
| `DocumentNum` | nvarchar |  | Document number |
| `FixedExchRate` | int |  | Fixed exchange rate |
| `FixedOffsetAccount` | int |  | Fixed offset account |
| `JournalName` | nvarchar |  | Journal name |
| `JournalType` | int |  | Journal type (0 daily, 2 invoice register, 3 approval, 4 vendor disbursement, 7 customer payment, 10 vendor invoice recording, 13 fixed assets) |
| `LedgerJournalInclTax` | int |  | Ledger journal incl tax |
| `LinesLimitBeforeDistribution` | int |  | Lines limit before distribution |
| `Name` | nvarchar |  | Name |
| `NumberSequenceTable` | bigint |  | Number sequence table |
| `OffsetAccountType` | int |  | Offset account type |
| `OffsetLedgerDimension` | bigint |  | Offset account |
| `VoucherAllocatedAtPosting` | int |  | Voucher allocated at posting |
| `WorkflowApproval` | int |  | Workflow approval |
| `DelayTaxCalculation` | int |  | Delay tax calculation |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `NumberSequenceTable` | [`NumberSequenceTable`](23-sistem.md#numbersequencetable) | matches RecId |
| `OffsetLedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |

## LedgerJournalTrans_Asset

Fixed asset data of a journal line

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ConsumptionQuantity`, `DepreciationTime`, `IsAdjustedDepreciation`, `RefAssetID`, `AmountCreditReportingCurrency`, `AmountDebitReportingCurrency`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AssetId` | nvarchar |  | Asset ID |
| `BookId` | nvarchar |  | Book ID |
| `BudgetModel` | nvarchar |  | Budget model |
| `BudgetPostingStatus` | int |  | Budget posting status |
| `Company` | nvarchar |  | Company |
| `DepreciationStartDate` | datetime |  | Depreciation start date |
| `IsPriorYear` | int |  | Is prior year? |
| `RefRecId` | bigint |  | Record reference |
| `ReserveTransId` | bigint |  | Reserve transaction ID |
| `RevaluationAmount` | numeric |  | Revaluation amount |
| `RevaluationTrans` | int |  | Revaluation transaction |
| `TransType` | int |  | Transaction type |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AssetId` | [`AssetTable`](08-duran-varlik.md#assettable) | matches AssetId |
| `BookId` | [`AssetBookTable`](08-duran-varlik.md#assetbooktable) | matches BookId |

## LedgerJournalTransTaxExtensionIN

Extra tax data of a journal line

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ServiceEventGroup`, `AssessableValueTransactionCurrency`, `CustomsDuty`, `MaximumRetailPrice`, `TaxSetoffVoucher`, `TCSGroup`, `TDSGroup`, `ProvisionalAssessment`, `InvoiceIdentification`, `OriginalTransactionDate`, `OriginalTransactionID`, `RefPurchInvoiceDate`, `RefPurchInvoiceId`, `RefSalesInvoiceDate`, `RefSalesInvoiceId`, `TaxWithholdNatureOfRemittance`, `TaxWithholdCountryRegionToRemittance`, `TaxWithholdAcknowledgementNumber`, `TaxInventVATCommodityCodeId`, `DirectSettlement`, `CENVATCreditAvailed`, `ExcludedGSTAmountCur`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LedgerJournalTrans` | bigint |  | Ledger journal transaction |
| `TaxWithholdCode` | nvarchar |  | Tax withholding code |
| `LedgerJournalInclTax` | int |  | Ledger journal incl tax |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `LedgerJournalTrans` | [`LedgerJournalTrans`](#ledgerjournaltrans) | matches RecId |

## LedgerJournalTxt

Standard texts used in journals

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `IdAlias`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Id` | nvarchar |  | ID |
| `Txt` | nvarchar |  | Description text |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## LedgerJournalControlHeader

Journal control rules

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `JournalLegalEntity`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountType` | int |  | Account type |
| `JournalName` | nvarchar |  | Journal name |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `JournalName` | [`LedgerJournalName`](#ledgerjournalname) | matches JournalName |

## LedgerParameters

General ledger parameters

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `AbortErrorAccount`, `CheckContinuous`, `CheckJournalizing`, `CheckVoucher`, `DeleteOpening`, `DimensionValuesUsedForSummaryAccount`, `IsBudgetAppropriationEnabled`, `IsEncumbranceProcessEnabled`, `IsPreEncumbranceProcessEnabled`, `JournalizePageOrder`, `JournalizeSortorder`, `JournalizingDefinitionEnableValue`, `LimitedOpenFiscalPeriods`, `MaxRoundingDifferenceMST`, `MaxRoundingDifferenceMSTSecond`, `MCRUploadJournalName`, `OpeningVoucher`, `OpeningWithoutBudget`, `PeriodClosingPosting`, `ReverseOppositeSignAmounts`, `TaxImportAlandTax`, `TransactionReversalCorrection`, `TransactionReversalNumberOfBatchTasks`, `TransactionReversalNumberLinesToForceBatch`, `TransactionReversalNumberOfHoursBeforeReRunProcessingStatus`, `YearClosed`, `AdvancedLedgerSettlement`, `ERFormatMappingCIS_GB`, `ELedgerAccountingAuxiliaryLedgerFormatMapping`, `ELedgerAccountingLedgerEntriesFormatMapping`, `ELedgerAccountingChartOfAccountsFormatMapping`, `ELedgerAccountingBalanceSheetFormatMapping`, `AllowMultipleTransactionsWithinOneVoucher`, `RevRecJournalNameId`, `RevRecEnableReallocation`, `RevRecDisableContractTerms`, `RevRecHeaderDiscounts`, `RevRecPostToAccountsReceivable`, `BillSchRevRecAccruedRevenueJournalNameId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `key` | int |  | Key |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## LedgerSystemAccounts

Accounts used for automatic transactions

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | int |  | Code |
| `LedgerDimension` | bigint |  | Account and dimension combination (LedgerDimension) |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |

## LedgerInterCompany

Intercompany accounting setup

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `OriginatingCompany`, `OriginatingCreditLedgerDimension`, `OriginatingDebitLedgerDimension`, `DestinationCreditLedgerDimension`, `DestinationDebitLedgerDimension`, `CustCashDiscPostOption`, `CustCurrencyExchPostOption`, `VendCashDiscPostOption`, `VendCurrencyExchPostOption`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DestinationCompany` | nvarchar |  | Destination company |
| `JournalName` | nvarchar |  | Journal name |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `JournalName` | [`LedgerJournalName`](#ledgerjournalname) | matches JournalName |

## LedgerTransSettlement

Settlement of ledger lines

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `SettleId`, `SettleDate`, `DateProcessed`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TransRecId` | bigint |  | Transaction record reference |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## LedgerTransVoucherLink

Linked vouchers

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `VoucherGroupId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TransDate` | datetime |  | Transaction date |
| `Voucher` | nvarchar |  | Voucher number |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## LedgerClosingSheet

Closing sheet header

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `PostDate`, `SumBalanceSheet`, `SumCapital`, `SumResult`, `SumTransfer`, `SumTrialBalanceSheet`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AcknowledgementDate` | datetime |  | Acknowledgement date |
| `CurrentOperationsTax` | int |  | Posting layer of the journal (current, operations, tax) |
| `FiscalCalendarPeriod` | bigint |  | Fiscal calendar period |
| `FromDate` | datetime |  | From date |
| `Name` | nvarchar |  | Name |
| `PeriodCode` | int |  | Period code |
| `Sheet` | nvarchar |  | Sheet |
| `ToDate` | datetime |  | To date |
| `Voucher` | nvarchar |  | Voucher number |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FiscalCalendarPeriod` | [`FiscalCalendarPeriod`](#fiscalcalendarperiod) | matches RecId |

## LedgerClosingTable

Accounts of a closing sheet

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `BalanceSheet`, `Capital`, `Result`, `TrialBalanceSheet`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountType` | int |  | Account type |
| `MainAccount` | bigint |  | Main account |
| `Reconciled` | int |  | Reconciled |
| `Sheet` | nvarchar |  | Sheet |
| `Transfer` | numeric |  | Transfer |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `MainAccount` | [`MainAccount`](#mainaccount) | matches RecId |

## LedgerClosingTrans

Transactions of a closing sheet

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `OffsetAccountRecId`, `OperationsTax`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Amount` | numeric |  | Amount |
| `LedgerDimension` | bigint |  | Account and dimension combination (LedgerDimension) |
| `LineNum` | numeric |  | Line number |
| `MainAccount` | bigint |  | Main account |
| `OffsetLedgerDimension` | bigint |  | Offset account |
| `Sheet` | nvarchar |  | Sheet |
| `Txt` | nvarchar |  | Description text |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |
| `OffsetLedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |

## LedgerAccrualTable

Accrual schemes

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `AllocateKeyId`, `Period`, `PeriodLength`, `PeriodType`, `PostingFreq`, `ValuePosted`, `PostingDate`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CreditLedgerDimension` | bigint |  | Credit account |
| `DebitLedgerDimension` | bigint |  | Debit account |
| `Description` | nvarchar |  | Description |
| `Id` | nvarchar |  | ID |
| `NumberSequenceTable` | bigint |  | Number sequence table |
| `TransTxt` | nvarchar |  | Transaction text |
| `Voucher` | int |  | Voucher number |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `NumberSequenceTable` | [`NumberSequenceTable`](23-sistem.md#numbersequencetable) | matches RecId |

## LedgerAllocationRule

Ledger allocation rules

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `AllocationActive`, `AllocationDescription`, `AllocationMethod`, `CalculationType`, `DateInterval`, `DestinationAccountFrom`, `DestinationDimensionFrom`, `FixedValue`, `IntercompanyRule`, `OffsetAccountFrom`, `OffsetDimensionFrom`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CalculationAmount` | numeric |  | Calculation amount |
| `DataSource` | int |  | Data source |
| `DateLastRun` | datetime |  | Date last run |
| `EffectiveEndDate` | datetime |  | Effective end date |
| `EffectiveStartDate` | datetime |  | Effective start date |
| `OffsetDefaultDimension` | bigint |  | Offset default dimension |
| `OffsetLedgerDimension` | bigint |  | Offset account |
| `RuleId` | nvarchar |  | Rule ID |
| `JournalName` | nvarchar |  | Journal name |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `OffsetLedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |
| `JournalName` | [`LedgerJournalName`](#ledgerjournalname) | matches JournalName |

## LedgerAllocationRuleSource

Source of an allocation rule

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `FieldSetting`, `SourceCriteria`, `SourceDimensionAttribute`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LineNum` | numeric |  | Line number |
| `RuleID` | nvarchar |  | Rule ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## LedgerAllocationRuleDestination

Destination of an allocation rule

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `BasisId`, `FixedPercent`, `FixedWeight`, `ToCompany`, `ToDefaultDimension`, `ToLedgerDimension`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LineNum` | numeric |  | Line number |
| `RuleID` | nvarchar |  | Rule ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## LedgerAllocateKey

Period allocation keys

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Fixed` | int |  | Fixed |
| `Key` | nvarchar |  | Key |
| `Txt` | nvarchar |  | Description text |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## LedgerAllocateTrans

Lines of a period allocation key

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `PctProportion`, `Sort1980`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `Freq` | int |  | Freq |
| `FreqCode` | int |  | Freq code |
| `Key` | nvarchar |  | Key |
| `LineNum` | numeric |  | Line number |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |

## LedgerEliminationRule

Elimination rules for consolidation

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `SourceCompany`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Active` | int |  | Active |
| `DateLastRun` | datetime |  | Date last run |
| `Description` | nvarchar |  | Description |
| `DestinationCompany` | nvarchar |  | Destination company |
| `EffectiveEndDate` | datetime |  | Effective end date |
| `EffectiveStartDate` | datetime |  | Effective start date |
| `JournalName` | nvarchar |  | Journal name |
| `RuleId` | nvarchar |  | Rule ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `JournalName` | [`LedgerJournalName`](#ledgerjournalname) | matches JournalName |

## LedgerEliminationRuleLine

Lines of an elimination rule

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `DestinationAccount`, `DestinationDimension`, `EliminationMethod`, `SourceAccount`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Amount` | numeric |  | Amount |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `LedgerDimension` | bigint |  | Account and dimension combination (LedgerDimension) |
| `LineNum` | numeric |  | Line number |
| `RuleId` | nvarchar |  | Rule ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |

## LedgerConsolidateHist

History of consolidations

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `CompanyIdOrigin`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## LedgerConsolidateHistRef

Links to consolidated entries

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RefRecId` | bigint |  | Record reference |
| `TransRecid` | bigint |  | Transaction record reference |
| `TransTableId` | int |  | Transaction table ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## LedgerExchAdjHist

History of ledger foreign currency revaluations

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `MainAccountOptions`, `CurrencySelection`, `Reviewed`, `Reversal`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FromDate` | datetime |  | From date |
| `ToDate` | datetime |  | To date |
| `LegalEntity` | nvarchar |  | Legal entity |
| `Notes` | nvarchar |  | Notes |
| `QueryPacked` | varbinary |  | Query packed |
| `Ledger` | bigint |  | Ledger |
| `AccountingDate` | datetime |  | Accounting date |
| `SubledgerVoucher` | nvarchar |  | Subledger voucher |
| `ExchangeRateDate` | datetime |  | Exchange rate date |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Ledger` | [`Ledger`](#ledger) | matches RecId |

## LedgerPostingJournal

Posting journal definitions

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `LedgerPostingJournalId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | nvarchar |  | Name |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## LedgerPeriodModuleAccessControl

Period access by module

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `AccessLevel`, `LedgerFiscalCalendarPeriod`, `ModuleName`, `LedgerAccessLevel`, `LedgerUserGroupInfo`, `TaxAccessLevel`, `TaxUserGroupInfo`, `BankAccessLevel`, `BankUserGroupInfo`, `CustAccessLevel`, `CustUserGroupInfo`, `VendAccessLevel`, `VendUserGroupInfo`, `SalesAccessLevel`, `SalesUserGroupInfo`, `PurchAccessLevel`, `PurchUserGroupInfo`, `InventAccessLevel`, `InventUserGroupInfo`, `ProdAccessLevel`, `ProdUserGroupInfo`, `ProjectAccessLevel`, `ProjectUserGroupInfo`, `FixedAssetsAccessLevel`, `FixedAssetsUserGroupInfo`, `PayrollAccessLevel`, `PayrollUserGroupInfo`, `ExpenseAccessLevel`, `ExpenseUserGroupInfo`, `RetailAccessLevel`, `RetailUserGroupInfo`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `UserGroupInfo` | nvarchar |  | User group info |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `UserGroupInfo` | [`UserGroupInfo`](23-sistem.md#usergroupinfo) | matches Id |

## TransactionReversalTrans

Reversed transactions

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `Last`, `Original`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RefRecId` | bigint |  | Record reference |
| `RefTableId` | int |  | Reference table ID |
| `Reversed` | int |  | Reversed |
| `TraceNum` | nvarchar |  | Trace number |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## ReasonTable

Reason codes

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `Asset`, `BankLGCancellationReason`, `BankLGPurposeCode`, `Cust`, `RAsset`, `RCash`, `Vend`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `Ledger` | int |  | Ledger |
| `Reason` | nvarchar |  | Reason |
| `Bank` | int |  | Bank |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## ReasonTableRef

Reasons entered on records

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ReasonComment`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Reason` | nvarchar |  | Reason |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## TransactTxt

Default texts written on transactions

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LanguageId` | nvarchar |  | Language ID |
| `TransactionType` | int |  | Transaction type |
| `Txt` | nvarchar |  | Description text |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## SubledgerJournalEntry

Subledger journal entry header

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `ReferenceIdentityTransferStatus`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountingEvent` | bigint |  | Accounting event |
| `FiscalCalendarPeriod` | bigint |  | Fiscal calendar period |
| `JournalNumber` | nvarchar |  | Journal number |
| `Ledger` | bigint |  | Ledger |
| `PostingLayer` | int |  | Posting layer (0 current, 1 operations, 2 tax) * |
| `Status` | int |  | Status |
| `TransferId` | bigint |  | Transfer ID |
| `Type` | int |  | Type |
| `Voucher` | nvarchar |  | Voucher number |
| `VoucherDataAreaId` | nvarchar |  | Voucher data area ID |
| `TransTxt` | nvarchar |  | Transaction text |
| `DocumentDate` | datetime |  | Document date |
| `DocumentNumber` | nvarchar |  | Document number |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AccountingEvent` | [`AccountingEvent`](#accountingevent) | matches RecId |
| `FiscalCalendarPeriod` | [`FiscalCalendarPeriod`](#fiscalcalendarperiod) | matches RecId |
| `Ledger` | [`Ledger`](#ledger) | matches RecId |

## SubledgerJournalAccountEntry

Subledger journal entry lines

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `ExchangeRate1`, `ExchangeRate2`, `IsTransferredInDetail`, `OriginalTransferPolicy`, `ReportingExchangeRate1`, `ReportingExchangeRate2`, `AccountEntryEventRole`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountingCurrencyAmount` | numeric |  | Amount in company currency |
| `ExchangeRateDate` | datetime |  | Exchange rate date |
| `HistoricalExchangeRateDate` | datetime |  | Historical exchange rate date |
| `IsCorrection` | int |  | Is correction? |
| `LedgerDimension` | bigint |  | Account and dimension combination (LedgerDimension) |
| `PostingType` | int |  | Posting type |
| `ReportingCurrencyAmount` | numeric |  | Reporting currency amount |
| `Side` | int |  | Debit or credit side |
| `SubledgerJournalEntry` | bigint |  | Subledger journal entry |
| `TransactionCurrency` | nvarchar |  | Transaction currency |
| `TransactionCurrencyAmount` | numeric |  | Transaction currency amount |
| `GeneralJournalAccountEntry` | bigint |  | General journal account entry |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |
| `SubledgerJournalEntry` | [`SubledgerJournalEntry`](#subledgerjournalentry) | matches RecId |
| `TransactionCurrency` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `GeneralJournalAccountEntry` | [`GeneralJournalAccountEntry`](#generaljournalaccountentry) | matches RecId |

## SubledgerVoucherGeneralJournalEntry

Link between subledger voucher and general journal entry

> Shared by all companies; there is no `DataAreaId` column.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountingDate` | datetime |  | Accounting date |
| `GeneralJournalEntry` | bigint |  | General journal entry |
| `Voucher` | nvarchar |  | Voucher number |
| `VoucherDataAreaId` | nvarchar |  | Voucher data area ID |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `GeneralJournalEntry` | [`GeneralJournalEntry`](#generaljournalentry) | matches RecId |

## SubledgerJournalAccountEntryDistribution

Accounting distribution link of a subledger line

> Shared by all companies; there is no `DataAreaId` column.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountingCurrencyAmount` | numeric |  | Amount in company currency |
| `AccountingDistribution` | bigint |  | Accounting distribution |
| `ParentDistribution` | bigint |  | Parent distribution |
| `ReportingCurrencyAmount` | numeric |  | Reporting currency amount |
| `SubledgerJournalAccountEntry` | bigint |  | Subledger journal account entry |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AccountingDistribution` | [`AccountingDistribution`](#accountingdistribution) | matches RecId |
| `SubledgerJournalAccountEntry` | [`SubledgerJournalAccountEntry`](#subledgerjournalaccountentry) | matches RecId |

## AccountingDistribution

Accounting distribution of a document line

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `FinalizeAccountingEvent`, `Number`, `ReferenceDistribution`, `ReferenceRole`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountingDate` | datetime |  | Accounting date |
| `AccountingEvent` | bigint |  | Accounting event |
| `AccountingLegalEntity` | bigint |  | Accounting legal entity |
| `AllocationFactor` | numeric |  | Allocation factor |
| `AmountSource` | int |  | Amount source |
| `LedgerDimension` | bigint |  | Account and dimension combination (LedgerDimension) |
| `MonetaryAmount` | int |  | Monetary amount type |
| `ParentDistribution` | bigint |  | Parent distribution |
| `SourceDocumentHeader` | bigint |  | Source document header |
| `SourceDocumentLine` | bigint |  | Source document line |
| `TransactionCurrency` | nvarchar |  | Transaction currency |
| `TransactionCurrencyAmount` | numeric |  | Transaction currency amount |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AccountingEvent` | [`AccountingEvent`](#accountingevent) | matches RecId |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |
| `SourceDocumentHeader` | [`SourceDocumentHeader`](#sourcedocumentheader) | matches RecId |
| `SourceDocumentLine` | [`SourceDocumentLine`](#sourcedocumentline) | matches RecId |
| `TransactionCurrency` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |

## AccountingEvent

Accounting events

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `EventDateTime`, `IsAccountingRequired`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountingDate` | datetime |  | Accounting date |
| `SourceDocumentHeader` | bigint |  | Source document header |
| `State` | int |  | State |
| `Type` | int |  | Type |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SourceDocumentHeader` | [`SourceDocumentHeader`](#sourcedocumentheader) | matches RecId |

## SourceDocumentHeader

Source document header

> Shared by all companies; there is no `DataAreaId` column.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountingStatus` | int |  | Accounting status |
| `SourceRelationType` | int |  | Source relation type |
| `TypeEnumName` | nvarchar |  | Type enum name |
| `TypeEnumValue` | int |  | Type enum value |
| `RecId` | bigint |  | Record ID (primary key) |

## SourceDocumentLine

Source document line

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `IsFinal`, `StateContainer`, `TermQuantity`, `DraftVersion`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountingStatus` | int |  | Accounting status |
| `ExchangeRateDate` | datetime |  | Exchange rate date |
| `ParentSourceDocumentLine` | bigint |  | Parent source document line |
| `SourceDocumentHeader` | bigint |  | Source document header |
| `SourceRelationType` | int |  | Source relation type |
| `TypeEnumName` | nvarchar |  | Type enum name |
| `TypeEnumValue` | int |  | Type enum value |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SourceDocumentHeader` | [`SourceDocumentHeader`](#sourcedocumentheader) | matches RecId |

## JournalizingDefinition

Posting definitions

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `JournalizingDefinitionCode`, `JournalizingDefinitionDesc`, `JournalizingDefinitionModuleValue`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## FiscalCalendar

Fiscal calendars

> Shared by all companies; there is no `DataAreaId` column.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CalendarId` | nvarchar |  | Calendar ID |
| `Description` | nvarchar |  | Description |
| `RecId` | bigint |  | Record ID (primary key) |

## FiscalCalendarYear

Fiscal years

> Shared by all companies; there is no `DataAreaId` column.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `EndDate` | datetime |  | End date |
| `FiscalCalendar` | bigint |  | Fiscal calendar |
| `Name` | nvarchar |  | Name |
| `StartDate` | datetime |  | Start date |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FiscalCalendar` | [`FiscalCalendar`](#fiscalcalendar) | matches RecId |

## FiscalCalendarPeriod

Fiscal periods

> Shared by all companies; there is no `DataAreaId` column.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `EndDate` | datetime |  | End date |
| `FiscalCalendar` | bigint |  | Fiscal calendar |
| `FiscalCalendarYear` | bigint |  | Fiscal calendar year |
| `Month` | int |  | Month |
| `Name` | nvarchar |  | Name |
| `Quarter` | int |  | Quarter |
| `ShortName` | nvarchar |  | Short name |
| `StartDate` | datetime |  | Start date |
| `Type` | int |  | Type |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FiscalCalendar` | [`FiscalCalendar`](#fiscalcalendar) | matches RecId |
| `FiscalCalendarYear` | [`FiscalCalendarYear`](#fiscalcalendaryear) | matches RecId |

## LedgerFiscalCalendarPeriod

Open or closed status of a period by company

> Shared by all companies; there is no `DataAreaId` column.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FiscalCalendarPeriod` | bigint |  | Fiscal calendar period |
| `Ledger` | bigint |  | Ledger |
| `Status` | int |  | Status |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FiscalCalendarPeriod` | [`FiscalCalendarPeriod`](#fiscalcalendarperiod) | matches RecId |
| `Ledger` | [`Ledger`](#ledger) | matches RecId |

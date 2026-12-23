# Cash and Bank

[← Home](../README.md) · [Türkçe](../../moduller/06-banka.md) · 18 tables

| Table | Description |
|---|---|
| [`BankAccountTable`](#bankaccounttable) | Company bank accounts |
| [`BankAccountTrans`](#bankaccounttrans) | Bank transactions |
| [`BankAccountStatement`](#bankaccountstatement) | Bank account statements for reconciliation |
| [`BankGroup`](#bankgroup) | Bank groups |
| [`BankTransType`](#banktranstype) | Bank transaction types |
| [`BankChequeTable`](#bankchequetable) | Checks |
| [`BankChequePaymTrans`](#bankchequepaymtrans) | Transactions paid by a check |
| [`BankDeposit`](#bankdeposit) | Bank deposit slips |
| [`BankStmtISOAccountStatement`](#bankstmtisoaccountstatement) | Imported bank statements |
| [`BankStmtISOReportEntry`](#bankstmtisoreportentry) | Bank statement lines |
| [`BankReconciliationHeader`](#bankreconciliationheader) | Advanced bank reconciliation header |
| [`BankReconciliationMatchRule`](#bankreconciliationmatchrule) | Bank reconciliation matching rules |
| [`BankLC`](#banklc) | Letters of credit |
| [`BankLCLine`](#banklcline) | Letter of credit lines |
| [`BankLGGuarantee`](#banklgguarantee) | Letters of guarantee |
| [`BankParameters`](#bankparameters) | Cash and bank parameters |
| [`LedgerCov`](#ledgercov) | Cash flow forecast transactions |
| [`LedgerLiquidity`](#ledgerliquidity) | Liquidity accounts for cash flow forecasts |

## BankAccountTable

Company bank accounts

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `BankCIN`, `LvDefaultBank`, `LvPayOrderType`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `NsfLedgerJournalName` | nvarchar |  | Nsf ledger journal name |
| `AccountID` | nvarchar |  | Account ID |
| `AccountNum` | nvarchar |  | Account number (customer, vendor or account code) |
| `ActiveFrom` | datetime |  | Active from |
| `ActiveTo` | datetime |  | Active to |
| `BankAccountStatus` | int |  | Bank account status |
| `BankClearingCode` | nvarchar |  | Bank clearing code |
| `BankCodeType` | int |  | Bank code type |
| `BankCompanyStatementName` | nvarchar |  | Bank company statement name |
| `BankConstantSymbol` | bigint |  | Constant symbol (Czech Republic) |
| `BankContractAccount` | nvarchar |  | Bank contract account |
| `BankDestinationName` | nvarchar |  | Bank destination name |
| `BankGroupId` | nvarchar |  | Bank group ID |
| `BankMultiCurrency` | int |  | Bank multi currency |
| `BankPositivePayFormatName` | nvarchar |  | Bank positive pay format name |
| `BankPositivePayStartDate` | datetime |  | Bank positive pay start date |
| `BankReconAllowedPennyDifference` | numeric |  | Penny difference allowed in bank reconciliation |
| `BankReconciliationEnabled` | int |  | Advanced bank reconciliation enabled |
| `BankReconciliationMatchRuleSet` | bigint |  | Reconciliation matching rule set |
| `BankReconciliationStmtAsPaymConfirm` | int |  | Use the bank statement as payment confirmation |
| `BankReconMatchAutoAfterImport` | int |  | Match automatically after the statement import |
| `BankReconMatchRuleManualMatch` | bigint |  | Rule used for manual matching |
| `BankReconMatchRuleManualReversal` | bigint |  | Rule used for manual reversal |
| `BankSortCode` | nvarchar |  | Bank sort code |
| `BankStatementFormat` | bigint |  | Bank statement format |
| `BankStatementName` | nvarchar |  | Bank statement name |
| `BankSuffix` | nvarchar |  | Bank suffix |
| `BankTransferCode` | nvarchar |  | Bank transfer code |
| `CellularPhone` | nvarchar |  | Cellular phone |
| `CompanyPaymId` | nvarchar |  | Company payment ID |
| `ContactPerson` | nvarchar |  | Contact person |
| `CurrencyCode` | nvarchar |  | Currency code |
| `CustomerPaymentFeeLedgerDimension` | bigint |  | Customer payment fee account |
| `CustPaymFeePost` | int |  | Customer payment fee post |
| `DebitDirectId` | nvarchar |  | Debit direct ID |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DiscCreditMaxMST` | numeric |  | Discount credit max (company currency) |
| `DivisionPaymId` | nvarchar |  | Division payment ID |
| `Email` | nvarchar |  | Email |
| `FeeContractAccount` | nvarchar |  | Fee contract account |
| `GiroContract` | nvarchar |  | Giro contract number |
| `GiroContractAccount` | nvarchar |  | Giro contract account |
| `IBAN` | nvarchar |  | IBAN |
| `InvoiceRemitAmount` | numeric |  | Invoice remit amount |
| `InvoiceRemittanceLedgerDimension` | bigint |  | Invoice remittance account |
| `isBankPrenote` | int |  | Validate the account with a prenote |
| `LedgerDimension` | bigint |  | Account and dimension combination (LedgerDimension) |
| `LedgerJournalNameId` | nvarchar |  | Ledger journal name ID |
| `Location` | bigint |  | Location |
| `Name` | nvarchar |  | Name |
| `NsfFeeMarkupGroupId` | nvarchar |  | Nsf fee markup group ID |
| `NsfFeeMarkupGroupModule` | int |  | Nsf fee markup group module |
| `OverDraftLimit` | numeric |  | Over draft limit |
| `Pager` | nvarchar |  | Pager |
| `Phone` | nvarchar |  | Phone |
| `PhoneLocal` | nvarchar |  | Phone local |
| `PrenoteResponseDays` | int |  | Prenote response days |
| `RegistrationNum` | nvarchar |  | Registration number |
| `RemitCollectionAmount` | numeric |  | Remit collection amount |
| `RemitDiscountAmount` | numeric |  | Remit discount amount |
| `RemittanceCollectionLedgerDimension` | bigint |  | Remittance collection account |
| `RemittanceDiscountLedgerDimension` | bigint |  | Remittance discount account |
| `SMS` | nvarchar |  | SMS |
| `SpecificSymbol` | nvarchar |  | Specific symbol (Czech Republic) |
| `SWIFTNo` | nvarchar |  | SWIFT no |
| `TeleFax` | nvarchar |  | Fax |
| `Telex` | nvarchar |  | Telex |
| `URL` | nvarchar |  | URL |
| `BankPositivePayFormat` | bigint |  | Bank positive pay format |
| `IsNACHAFileBlocked` | int |  | Block the NACHA file (US) |
| `CFMBankBalanceMinimum` | numeric |  | Minimum bank balance |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BankGroupId` | [`BankGroup`](#bankgroup) | matches BankGroupId |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |

## BankAccountTrans

Bank transactions

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CurrencyCode` | nvarchar |  | Currency code |
| `AccountId` | nvarchar |  | Account ID |
| `AccountStatement` | nvarchar |  | Account statement |
| `AccountStatementDate` | datetime |  | Account statement date |
| `AcknowledgementDate` | datetime |  | Acknowledgement date |
| `AmountCorrect` | numeric |  | Amount correct |
| `AmountCur` | numeric |  | Amount in transaction currency |
| `AmountMST` | numeric |  | Amount in company currency |
| `BankTransAmountCur` | numeric |  | Bank transaction amount (transaction currency) |
| `BankTransCurrencyCode` | nvarchar |  | Bank transaction currency code |
| `BankTransType` | nvarchar |  | Bank transaction type |
| `Cancel` | int |  | Cancel |
| `CancelPending` | int |  | Cancel pending |
| `ChequeNum` | nvarchar |  | Cheque number |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DepositNum` | nvarchar |  | Deposit number |
| `Included` | int |  | Included |
| `LedgerDimension` | bigint |  | Account and dimension combination (LedgerDimension) |
| `LedgerTransType` | int |  | Ledger transaction type (1 transfer, 2 sales order, 3 purchase order, 4 inventory, 5 production, 6 project, 7 interest, 8 customer, 9 currency revaluation, 12 fixed assets, 13 collection letter, 14 vendor, 15 payment, 16 sales tax, 17 bank) |
| `Manual` | int |  | Manual |
| `PaymentMode` | nvarchar |  | Payment mode |
| `PaymReference` | nvarchar |  | Payment reference |
| `ReasonRefRecID` | bigint |  | Reason record reference |
| `Reconciled` | int |  | Reconciled |
| `SourceRecId` | bigint |  | Source record reference |
| `SourceTableId` | int |  | Source table ID |
| `TaxGroup` | nvarchar |  | Tax group |
| `TaxItemGroup` | nvarchar |  | Tax item group |
| `TransDate` | datetime |  | Transaction date |
| `Txt` | nvarchar |  | Description text |
| `Voucher` | nvarchar |  | Voucher number |
| `AmountReportingCurrency` | numeric |  | Amount reporting currency |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `AccountId` | [`BankAccountTable`](#bankaccounttable) | matches AccountID |
| `BankTransCurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |
| `ReasonRefRecID` | [`ReasonTableRef`](01-genel-muhasebe.md#reasontableref) | matches RecId |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |

## BankAccountStatement

Bank account statements for reconciliation

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `CancelDate`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountId` | nvarchar |  | Account ID |
| `AccountStatementDate` | datetime |  | Account statement date |
| `AccountStatementNum` | nvarchar |  | Statement number |
| `CurrencyCode` | nvarchar |  | Currency code |
| `EndingBalance` | numeric |  | End balance |
| `ReconcileDate` | datetime |  | Reconciliation date |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AccountId` | [`BankAccountTable`](#bankaccounttable) | matches AccountID |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |

## BankGroup

Bank groups

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `TemplateRefRecId`, `CurrencyTemplateRefRecId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BankCodeType` | int |  | Bank code type |
| `BankContractAccount` | nvarchar |  | Bank contract account |
| `BankGroupId` | nvarchar |  | Bank group ID |
| `BankStatementFormat` | bigint |  | Bank statement format |
| `BankStatementName` | nvarchar |  | Bank statement name |
| `BankSuffix` | nvarchar |  | Bank suffix |
| `BankTransferCode` | nvarchar |  | Bank transfer code |
| `CellularPhone` | nvarchar |  | Cellular phone |
| `CompanyPaymId` | nvarchar |  | Company payment ID |
| `ContactPerson` | nvarchar |  | Contact person |
| `CurrencyCode` | nvarchar |  | Currency code |
| `Email` | nvarchar |  | Email |
| `Location` | bigint |  | Location |
| `Name` | nvarchar |  | Name |
| `Pager` | nvarchar |  | Pager |
| `Phone` | nvarchar |  | Phone |
| `PhoneLocal` | nvarchar |  | Phone local |
| `RegistrationNum` | nvarchar |  | Registration number |
| `SMS` | nvarchar |  | SMS |
| `Telefax` | nvarchar |  | Fax |
| `Telex` | nvarchar |  | Telex |
| `URL` | nvarchar |  | URL |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |

## BankTransType

Bank transaction types

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BankTransType` | nvarchar |  | Bank transaction type |
| `LedgerDimension` | bigint |  | Account and dimension combination (LedgerDimension) |
| `Name` | nvarchar |  | Name |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |

## BankChequeTable

Checks

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ProcessedByPositivePay`, `RecipientTransVoucher`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountID` | nvarchar |  | Account ID |
| `AmountCur` | numeric |  | Amount in transaction currency |
| `BankCurrency` | nvarchar |  | Bank currency |
| `BankCurrencyAmount` | numeric |  | Bank currency amount |
| `BankNegInstRecipientName` | nvarchar |  | Bank negotiable instrument recipient name |
| `ChequeNum` | nvarchar |  | Cheque number |
| `ChequeStatus` | int |  | Check status |
| `CurrencyCode` | nvarchar |  | Currency code |
| `ReasonRefRecID` | bigint |  | Reason record reference |
| `RecipientAccountNum` | nvarchar |  | Recipient account number |
| `RecipientCompany` | nvarchar |  | Recipient company |
| `RecipientType` | int |  | Recipient type |
| `RemittanceAddress` | bigint |  | Remittance address |
| `ReversalRecId` | bigint |  | Reversal record reference |
| `ReversalTableId` | int |  | Reversal table ID |
| `SourceRecId` | bigint |  | Source record reference |
| `SourceTableId` | int |  | Source table ID |
| `TransDate` | datetime |  | Transaction date |
| `Voucher` | nvarchar |  | Voucher number |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `ReasonRefRecID` | [`ReasonTableRef`](01-genel-muhasebe.md#reasontableref) | matches RecId |

## BankChequePaymTrans

Transactions paid by a check

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `CashDiscAmountCur`, `InvoiceAccountNum`, `InvoiceCompany`, `InvoiceTransDate`, `InvoiceVoucher`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountId` | nvarchar |  | Account ID |
| `ChequeNum` | nvarchar |  | Cheque number |
| `CurrencyCode` | nvarchar |  | Currency code |
| `InvoiceAmountCur` | numeric |  | Invoice amount (transaction currency) |
| `InvoiceDate` | datetime |  | Invoice date |
| `InvoiceId` | nvarchar |  | Invoice ID |
| `PaymentAmountCur` | numeric |  | Payment amount (transaction currency) |
| `RecipientAccountNum` | nvarchar |  | Recipient account number |
| `RecipientCompany` | nvarchar |  | Recipient company |
| `RecipientType` | int |  | Recipient type |
| `RemittanceAddress` | bigint |  | Remittance address |
| `TransDate` | datetime |  | Transaction date |
| `VendPaymentGroup` | nvarchar |  | Vendor payment group |
| `Voucher` | nvarchar |  | Voucher number |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AccountId` | [`BankAccountTable`](#bankaccounttable) | matches AccountID |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |

## BankDeposit

Bank deposit slips

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `BankDepositDocument`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CurrencyCode` | nvarchar |  | Currency code |
| `AccountId` | nvarchar |  | Account ID |
| `AmountCur` | numeric |  | Amount in transaction currency |
| `AmountMST` | numeric |  | Amount in company currency |
| `BankTransAmountCur` | numeric |  | Bank transaction amount (transaction currency) |
| `BankTransCurrencyCode` | nvarchar |  | Bank transaction currency code |
| `BankTransType` | nvarchar |  | Bank transaction type |
| `Canceled` | int |  | Canceled |
| `CancelPending` | int |  | Cancel pending |
| `CustAccount` | nvarchar |  | Customer account |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DepositNum` | nvarchar |  | Deposit number |
| `LedgerTransType` | int |  | Ledger transaction type |
| `PaymMode` | nvarchar |  | Payment mode |
| `PaymReference` | nvarchar |  | Payment reference |
| `ReasonRefRecID` | bigint |  | Reason record reference |
| `RefCompany` | nvarchar |  | Reference company |
| `RefRecId` | bigint |  | Record reference |
| `ReversalRecId` | bigint |  | Reversal record reference |
| `ReversalTableId` | int |  | Reversal table ID |
| `SourceRecId` | bigint |  | Source record reference |
| `SourceTableId` | int |  | Source table ID |
| `TransDate` | datetime |  | Transaction date |
| `Txt` | nvarchar |  | Description text |
| `Voucher` | nvarchar |  | Voucher number |
| `AmountReportingCurrency` | numeric |  | Amount reporting currency |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `AccountId` | [`BankAccountTable`](#bankaccounttable) | matches AccountID |
| `BankTransCurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `CustAccount` | [`CustTable`](04-musteri.md#custtable) | matches AccountNum |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `ReasonRefRecID` | [`ReasonTableRef`](01-genel-muhasebe.md#reasontableref) | matches RecId |

## BankStmtISOAccountStatement

Imported bank statements

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `AccountIdOtherId`, `AdditionalStatementInfo`, `AsOfDateModifier`, `BankAccountTable`, `BankStatementType`, `BankStmtISODocument`, `GroupControlTotal`, `GroupStatus`, `OriginatorId`, `RegistrationId`, `TotalAccountsInGroup`, `TotalEntriesNumberOfEntries`, `TotalRecordsInGroup`, `UltimateReceiverId`, `ValidatedBy`, `ValidatedDate`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountCurrency` | nvarchar |  | Account currency |
| `AccountingDate` | datetime |  | Accounting date |
| `AccountingDistributionTemplate` | bigint |  | Accounting distribution template |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `FromDateTime` | datetime |  | From date and time |
| `IBAN` | nvarchar |  | IBAN |
| `Identification` | nvarchar |  | Identification |
| `Manual` | int |  | Manual |
| `Posted` | int |  | Posted |
| `SequenceNumber` | nvarchar |  | Sequence number |
| `SourceDocumentHeader` | bigint |  | Source document header |
| `Status` | int |  | Status |
| `SwiftNo` | nvarchar |  | SWIFT no |
| `ToDateTime` | datetime |  | To date and time |
| `Voucher` | nvarchar |  | Voucher number |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `SourceDocumentHeader` | [`SourceDocumentHeader`](01-genel-muhasebe.md#sourcedocumentheader) | matches RecId |

## BankStmtISOReportEntry

Bank statement lines

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `AccountServicerReference`, `AdditionalEntryInformation`, `BankDocumentNumber`, `BankStatementCounterCurrency`, `BankStatementCounterCurrencyAmount`, `BankStatementCounterExchangeRate`, `BankStatementLineStatus`, `BankStmtISOAccountStatement`, `ChargeRate`, `InterestRate`, `IsNewBankDocument`, `ParentBankStmtISOReportEntry`, `ProprietaryBankTransactionCode`, `RelatedBankAccount`, `RelatedBankName`, `ReversalIndicator`, `TaxRate`, `TradingParty`, `BankStatementInstructedCurrency`, `BankStatementInstructedCurrencyAmt`, `BankStatementInstructedExchangeRate`, `CreditorReferenceInformation`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Amount` | numeric |  | Amount |
| `AmountCreditDebitIndicator` | int |  | Credit/debit indicator |
| `BookingDateTime` | datetime |  | Booking date and time |
| `EntryReference` | nvarchar |  | Entry reference |
| `Reconciled` | int |  | Reconciled |
| `ReferenceNumber` | nvarchar |  | Reference number |
| `SourceDocumentLine` | bigint |  | Source document line |
| `TaxAmount` | numeric |  | Tax amount |
| `TaxId` | nvarchar |  | Tax ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | matches RecId |

## BankReconciliationHeader

Advanced bank reconciliation header

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `BankReconciliationApprovalWFStatus`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountId` | nvarchar |  | Account ID |
| `CutOffDate` | datetime |  | Cut off date |
| `Description` | nvarchar |  | Description |
| `InUseBy` | nvarchar |  | In use by |
| `IsReconciled` | int |  | Is it reconciled? |
| `Log` | nvarchar |  | Log |
| `ReconciledDate` | datetime |  | Reconciled date |
| `ReconciliationId` | nvarchar |  | Reconciliation ID |
| `SessionId` | int |  | Session ID |
| `SessionLoginDateTime` | datetime |  | Session login date time |
| `SystemBlocked` | int |  | System blocked |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AccountId` | [`BankAccountTable`](#bankaccounttable) | matches AccountID |

## BankReconciliationMatchRule

Bank reconciliation matching rules

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `MatchActionType`, `SearchMatchingEntry`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `IsActive` | int |  | Is active? |
| `Name` | nvarchar |  | Name |
| `RuleId` | nvarchar |  | Rule ID |
| `RecId` | bigint |  | Record ID (primary key) |

## BankLC

Letters of credit

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `DocumentaryCreditNature`, `DocumentaryCreditType`, `IssueDateTime`, `PlaceOfExpiry`, `ToleranceAmountCur`, `TolerancePercentage`, `ToleranceType`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BankLCNumber` | nvarchar |  | Letter of credit number |
| `ExpiryDateTime` | datetime |  | Expiry date time |
| `InstanceRelationType` | bigint |  | Table number of the actual (derived) record |
| `Version` | int |  | Version |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## BankLCLine

Letter of credit lines

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ActualMaturityDateTime`, `BankLC`, `ShipmentAmountCur`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `InstanceRelationType` | bigint |  | Table number of the actual (derived) record |
| `LineNum` | int |  | Line number |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## BankLGGuarantee

Letters of guarantee

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `BankAccountCurrencyExpenseAmount`, `BankAccountCurrencyGuaranteeAmount`, `BankAccountCurrencyMarginAmount`, `BankNum`, `CancellationReason`, `CurrentAction`, `FacilityAgreementLine`, `FacilityStatus`, `LastExecutionAction`, `Number`, `OriginType`, `PreFacilityStatus`, `PreStatus`, `RequestReason`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ExpiryDateTime` | datetime |  | Expiry date time |
| `Status` | int |  | Status |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |

## BankParameters

Cash and bank parameters

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `AllowBankLedgerCheck`, `AllowCheckReuse`, `AllowedReconciliationMatchingMaxDiffDays`, `AllowInactiveBankPrenote`, `BankLCExportEnable`, `BankLCImportEnable`, `BankLGEnable`, `BankLGJournalName`, `BankStatementShowDrCrAmount`, `CheckReconciliationMatchingDiffDays`, `CheckReconciliationMatchingTransType`, `CreditLimitTolerance`, `EnablePDC`, `GeneralJournalNamePDC`, `IssueClearingPDC`, `NSFTransactionType`, `PostTransPDC`, `ReceiptClearingPDC`, `RequireChequeReversalJour`, `RequireChequeReversalReason`, `RequireDepositCancelJour`, `RequireDepositCancelReason`, `VendPaymentJournalPDC`, `WHTClearingPDC`, `LoadReconciliationWorksheetExtensible`, `ERModelMappingID`, `TaxEnablePDCConditionalTax`, `AllowBankCurrencyReval`, `AllowEditBankAccountStatement`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AllowPaymentCopies` | int |  | Allow payment copies |
| `Key` | int |  | Key |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## LedgerCov

Cash flow forecast transactions

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `Crediting`, `Posting`, `EnterpriseCurrencyAmount`, `IsBeginningBalance`, `BankAccountCurrencyAmount`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AmountCur` | numeric |  | Amount in transaction currency |
| `AmountMST` | numeric |  | Amount in company currency |
| `CurrencyCode` | nvarchar |  | Currency code |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `MainAccount` | bigint |  | Main account |
| `TransDate` | datetime |  | Transaction date |
| `TransRecId` | bigint |  | Transaction record reference |
| `TransTableId` | int |  | Transaction table ID |
| `BankAccount` | nvarchar |  | Bank account |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `MainAccount` | [`MainAccount`](01-genel-muhasebe.md#mainaccount) | matches RecId |

## LedgerLiquidity

Liquidity accounts for cash flow forecasts

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `CFMRemittanceEnRouteAccountType`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `MainAccount` | bigint |  | Main account |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `MainAccount` | [`MainAccount`](01-genel-muhasebe.md#mainaccount) | matches RecId |

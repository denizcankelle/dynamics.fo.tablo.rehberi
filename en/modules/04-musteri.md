# Accounts Receivable

[← Home](../README.md) · [Türkçe](../../moduller/04-musteri.md) · 47 tables

| Table | Description |
|---|---|
| [`CustTable`](#custtable) | Customer master |
| [`CustGroup`](#custgroup) | Customer groups |
| [`CustTrans`](#custtrans) | Customer transactions |
| [`CustTransOpen`](#custtransopen) | Open customer items and due dates |
| [`CustSettlement`](#custsettlement) | Settlement of customer transactions |
| [`CustTransCashDisc`](#custtranscashdisc) | Cash discounts on open customer items |
| [`CustLedger`](#custledger) | Customer posting profiles |
| [`CustLedgerAccounts`](#custledgeraccounts) | Accounts of a customer posting profile |
| [`CustInvoiceJour`](#custinvoicejour) | Customer invoice header (posted) |
| [`CustInvoiceTrans`](#custinvoicetrans) | Customer invoice lines |
| [`CustInvoiceSalesLink`](#custinvoicesaleslink) | Link between invoice and sales order |
| [`CustInvoiceTable`](#custinvoicetable) | Free text invoice header |
| [`CustInvoiceLine`](#custinvoiceline) | Free text invoice lines |
| [`CustInvoiceTemplate`](#custinvoicetemplate) | Recurring free text invoice templates |
| [`CustBankAccount`](#custbankaccount) | Bank accounts of a customer |
| [`CustDefaultLocation`](#custdefaultlocation) | Default addresses of a customer |
| [`CustPaymModeTable`](#custpaymmodetable) | Customer methods of payment |
| [`CustPaymSched`](#custpaymsched) | Customer payment schedules |
| [`CustPaymSchedLine`](#custpaymschedline) | Lines of a customer payment schedule |
| [`CustAging`](#custaging) | Customer aging snapshot |
| [`CustAgingLegalEntity`](#custaginglegalentity) | Aging totals by legal entity |
| [`CustAgingLine`](#custagingline) | Amounts by aging bucket |
| [`CustCollectionLetterTable`](#custcollectionlettertable) | Collection letter definitions |
| [`CustCollectionLetterLine`](#custcollectionletterline) | Collection letter stages |
| [`CustCollectionLetterJour`](#custcollectionletterjour) | Collection letters sent |
| [`CustCollectionLetterTrans`](#custcollectionlettertrans) | Transactions in a collection letter |
| [`CustCollectionsAgent`](#custcollectionsagent) | Collections agents |
| [`CustCollectionsPool`](#custcollectionspool) | Collections customer pools |
| [`CustInterest`](#custinterest) | Interest codes |
| [`CustInterestVersion`](#custinterestversion) | Effective versions of an interest code |
| [`CustInterestJour`](#custinterestjour) | Interest note header |
| [`CustInterestTrans`](#custinteresttrans) | Interest note lines |
| [`CustBillOfExchangeJour`](#custbillofexchangejour) | Bills of exchange receivable |
| [`CustBillOfExchangeTrans`](#custbillofexchangetrans) | Transactions of bills of exchange |
| [`CustDirectDebitMandate`](#custdirectdebitmandate) | Direct debit mandates |
| [`CustDispute`](#custdispute) | Customer disputes |
| [`CustStatisticsGroup`](#custstatisticsgroup) | Customer statistics groups |
| [`CustVendExternalItem`](#custvendexternalitem) | Item numbers used by customers and vendors |
| [`CustVendItemGroup`](#custvenditemgroup) | External item number groups |
| [`CustParameters`](#custparameters) | Accounts receivable parameters |
| [`CustBillingCode`](#custbillingcode) | Billing codes for free text invoices |
| [`CustWriteOffFinancialReasonsSetup`](#custwriteofffinancialreasonssetup) | Write-off reasons |
| [`CredManCreditLimitCustGroup`](#credmancreditlimitcustgroup) | Credit management customer credit groups |
| [`CredManCustRiskScore`](#credmancustriskscore) | Customer risk scores |
| [`CredManAccountStatusTable`](#credmanaccountstatustable) | Credit management account statuses |
| [`CredManCreditLimitAdjTable`](#credmancreditlimitadjtable) | Credit limit adjustment header |
| [`CredManCreditLimitAdjTrans`](#credmancreditlimitadjtrans) | Credit limit adjustment lines |

## CustTable

Customer master

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `EInvoice`, `EInvoiceAttachment`, `IRS1099CIndicator`, `LvPaymTransCodes`, `BlockFloorLimitUseInChannel`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PaymTermId` | nvarchar |  | Payment term ID |
| `LineDisc` | nvarchar |  | Line discount |
| `PartyCountry` | nvarchar |  | Party country |
| `AccountNum` | nvarchar |  | Account number (customer, vendor or account code) |
| `AccountStatement` | int |  | Account statement |
| `AgencyLocationCode` | nvarchar |  | Agency location code (US) |
| `BankAccount` | nvarchar |  | Bank account |
| `BankCentralBankPurposeCode` | nvarchar |  | Bank central bank purpose code |
| `BankCentralBankPurposeText` | nvarchar |  | Bank central bank purpose text |
| `BankCustPaymIdTable` | bigint |  | Customer payment ID setup |
| `Blocked` | int |  | Blocked |
| `CashDisc` | nvarchar |  | Cash discount |
| `CashDiscBaseDays` | int |  | Cash discount base days |
| `ClearingPeriod` | nvarchar |  | Clearing period |
| `CommissionGroup` | nvarchar |  | Commission group |
| `CompanyChainId` | nvarchar |  | Company chain ID |
| `CompanyIdSiret` | nvarchar |  | SIRET establishment number (France) |
| `CompanyNAFCode` | bigint |  | Company NAF activity code (France) |
| `ContactPersonId` | nvarchar |  | Contact person ID |
| `CreditCardAddressVerification` | int |  | Credit card address verification |
| `CreditCardAddressVerificationLevel` | int |  | Credit card address verification level |
| `CreditCardAddressVerificationVoid` | int |  | Credit card address verification void |
| `CreditCardCVC` | int |  | Credit card CVC |
| `CreditMax` | numeric |  | Credit max |
| `CreditRating` | nvarchar |  | Credit rating |
| `Currency` | nvarchar |  | Currency |
| `CustClassificationId` | nvarchar |  | Customer classification ID |
| `CustExcludeCollectionFee` | int |  | Customer exclude collection fee |
| `CustExcludeInterestCharges` | int |  | Customer exclude interest charges |
| `CustGroup` | nvarchar |  | Customer group |
| `CustItemGroupId` | nvarchar |  | Customer item group ID |
| `CustTradingPartnerCode` | bigint |  | Customer trading partner code |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DefaultDirectDebitMandate` | bigint |  | Default direct debit mandate |
| `DefaultInventStatusId` | nvarchar |  | Default inventory status ID |
| `DestinationCodeId` | nvarchar |  | Destination code ID |
| `DlvMode` | nvarchar |  | Mode of delivery |
| `DlvReason` | nvarchar |  | Delivery reason |
| `DlvTerm` | nvarchar |  | Delivery terms |
| `EinvoiceEANNum` | nvarchar |  | E-invoice EAN number |
| `EndDisc` | nvarchar |  | End discount |
| `ExpressBillOfLading` | int |  | Express bill of lading |
| `FactoringAccount` | nvarchar |  | Factoring account |
| `FederalComments` | nvarchar |  | Federal comments (US) |
| `FedNonFedIndicator` | int |  | Federal or non-federal (US) |
| `FiscalCode` | nvarchar |  | Fiscal code |
| `ForecastDMPInclude` | int |  | Forecast DMP include |
| `FreightZone` | nvarchar |  | Freight zone |
| `GiroType` | int |  | Giro type |
| `GiroTypeAccountStatement` | int |  | Giro type account statement |
| `GiroTypeCollectionletter` | int |  | Giro type collection letter |
| `GiroTypeFreeTextInvoice` | int |  | Giro type free text invoice |
| `GiroTypeInterestNote` | int |  | Giro type interest note |
| `GiroTypeProjInvoice` | int |  | Giro type project invoice |
| `IdentificationNumber` | nvarchar |  | Identification number |
| `InclTax` | int |  | Incl tax |
| `InterCompanyAllowIndirectCreation` | int |  | Intercompany allow indirect creation |
| `InterCompanyAutoCreateOrders` | int |  | Intercompany auto create orders |
| `InterCompanyDirectDelivery` | int |  | Intercompany direct delivery |
| `InventLocation` | nvarchar |  | Warehouse |
| `InventSiteId` | nvarchar |  | Site ID |
| `InvoiceAccount` | nvarchar |  | Invoice account (the party being invoiced) |
| `InvoiceAddress` | int |  | Invoice address |
| `LineOfBusinessId` | nvarchar |  | Line of business ID |
| `MainContactWorker` | bigint |  | Main contact worker |
| `MandatoryCreditLimit` | int |  | Mandatory credit limit |
| `MarkupGroup` | nvarchar |  | Markup group |
| `MCRMergedParent` | nvarchar |  | Merged parent |
| `MCRMergedRoot` | nvarchar |  | Merged root |
| `Memo` | nvarchar |  | Memo |
| `MultiLineDisc` | nvarchar |  | Multi line discount |
| `numberSequenceGroup` | nvarchar |  | Number sequence group |
| `OneTimeCustomer` | int |  | One time customer |
| `OrderEntryDeadlineGroupId` | nvarchar |  | Order entry deadline group ID |
| `OrgId` | nvarchar |  | Org ID |
| `OurAccountNum` | nvarchar |  | Our account number |
| `PackMaterialFeeLicenseNum` | nvarchar |  | - |
| `Party` | bigint |  | Party (person or organization record) |
| `PartyState` | nvarchar |  | Party state |
| `PaymDayId` | nvarchar |  | Payment day ID |
| `PaymIdType` | nvarchar |  | Payment ID type |
| `PaymMode` | nvarchar |  | Payment mode |
| `PaymSched` | nvarchar |  | Payment scheduled |
| `PaymSpec` | nvarchar |  | Payment spec |
| `PdsCustRebateGroupId` | nvarchar |  | Customer rebate group ID |
| `PdsFreightAccrued` | int |  | Freight accrued |
| `PdsRebateTMAGroup` | nvarchar |  | Rebate customer group |
| `PriceGroup` | nvarchar |  | Price group |
| `SalesCalendarId` | nvarchar |  | Sales calendar ID |
| `SalesDistrictId` | nvarchar |  | Sales district ID |
| `SalesGroup` | nvarchar |  | Sales group |
| `SalesPoolId` | nvarchar |  | Sales pool ID |
| `SegmentId` | nvarchar |  | Segment ID |
| `ShipCarrierAccount` | nvarchar |  | Carrier account |
| `ShipCarrierAccountCode` | nvarchar |  | Carrier account code |
| `ShipCarrierBlindShipment` | int |  | Carrier blind shipment |
| `ShipCarrierFuelSurcharge` | int |  | Carrier fuel surcharge |
| `ShipCarrierId` | nvarchar |  | Carrier ID |
| `StatisticsGroup` | nvarchar |  | Statistics group |
| `SubsegmentId` | nvarchar |  | Subsegment ID |
| `SuppItemGroupId` | nvarchar |  | Supp item group ID |
| `TaxGroup` | nvarchar |  | Tax group |
| `TaxLicenseNum` | nvarchar |  | Tax license number |
| `UseCashDisc` | int |  | Use cash discount |
| `usePurchRequest` | int |  | Use purchase request |
| `VATNum` | nvarchar |  | VAT number |
| `VendAccount` | nvarchar |  | Vendor account |
| `WebSalesOrderDisplay` | int |  | Web sales order display |
| `CustWriteOffRefRecId` | bigint |  | Customer write off record reference |
| `EnterpriseCode` | nvarchar |  | Enterprise code |
| `IsExternallyMaintained` | int |  | Is externally maintained? |
| `WorkflowState` | int |  | Workflow state |
| `CollectionLetterCode` | int |  | Collection letter code |
| `CredManEligibleCreditLimitDate` | datetime |  | Credit management eligible credit limit date |
| `CredManGroupId` | nvarchar |  | Credit management group ID |
| `CredManExclude` | int |  | Exclude the customer from credit management |
| `CredManNotes` | nvarchar |  | Credit management notes |
| `CredManAccountStatusId` | nvarchar |  | Credit management account status ID |
| `CredManEligibleCreditMax` | numeric |  | Credit management eligible credit max |
| `CredManBusinessStarted` | datetime |  | Date the business started |
| `CredManTitleHeld` | int |  | Property title held |
| `CredManCustCreditMaxAlt` | numeric |  | Credit limit in another currency |
| `CredManEligibleCreditLimitCurrency` | nvarchar |  | Credit management eligible credit limit currency |
| `CredManCustomerSince` | datetime |  | Customer since |
| `CredManWithAgency` | int |  | Handed over to a collection agency |
| `CredManStatusReasonId` | nvarchar |  | Credit management status reason ID |
| `CredManCollectionGroupId` | nvarchar |  | Credit management collection group ID |
| `CredManCreditLimitExpiryDate` | datetime |  | Credit management credit limit expiry date |
| `CredManCreditLimitDate` | datetime |  | Credit management credit limit date |
| `CredManLastReviewDate` | datetime |  | Last credit review date |
| `CredManNextSchedReviewDate` | datetime |  | Next scheduled credit review date |
| `CredManCustUnlimitedCredit` | int |  | Unlimited credit |
| `RevRecDisableIntercompany` | int |  | Disable intercompany revenue recognition |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PaymTermId` | [`PaymTerm`](05-satici.md#paymterm) | matches PaymTermId |
| `CashDisc` | [`CashDisc`](05-satici.md#cashdisc) | matches CashDiscCode |
| `ContactPersonId` | [`ContactPerson`](11-crm.md#contactperson) | matches ContactPersonId |
| `Currency` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `CustGroup` | [`CustGroup`](#custgroup) | matches CustGroup |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `DlvMode` | [`DlvMode`](09-satis.md#dlvmode) | matches Code |
| `DlvTerm` | [`DlvTerm`](09-satis.md#dlvterm) | matches Code |
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | matches SiteId |
| `MarkupGroup` | [`MarkupGroup`](05-satici.md#markupgroup) | matches GroupId |
| `Party` | [`DirPartyTable`](22-kurulus-adres.md#dirpartytable) | matches RecId |
| `PaymMode` | [`CustPaymModeTable`](#custpaymmodetable) | matches PaymMode |
| `PaymSched` | [`PaymSched`](05-satici.md#paymsched) | matches Name |
| `PriceGroup` | [`PriceDiscGroup`](10-fiyat.md#pricediscgroup) | matches GroupId |
| `SalesCalendarId` | [`WorkCalendarTable`](16-uretim.md#workcalendartable) | matches CalendarId |
| `SalesGroup` | [`CommissionSalesGroup`](09-satis.md#commissionsalesgroup) | matches GroupId |
| `SalesPoolId` | [`SalesPool`](09-satis.md#salespool) | matches SalesPoolId |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `VendAccount` | [`VendTable`](05-satici.md#vendtable) | matches AccountNum |

## CustGroup

Customer groups

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BankCustPaymIdTable` | bigint |  | Customer payment ID setup |
| `ClearingPeriod` | nvarchar |  | Clearing period |
| `CustGroup` | nvarchar |  | Customer group |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `Name` | nvarchar |  | Name |
| `PaymTermId` | nvarchar |  | Payment term ID |
| `PriceIncludeSalesTax` | int |  | Do prices include sales tax? |
| `TaxGroupId` | nvarchar |  | Tax group ID |
| `CustWriteOffRefRecId` | bigint |  | Customer write off record reference |
| `CustAccountNumSeq` | bigint |  | Customer number sequence |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `PaymTermId` | [`PaymTerm`](05-satici.md#paymterm) | matches PaymTermId |
| `TaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |

## CustTrans

Customer transactions

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PostingProfileClose` | nvarchar |  | Posting profile close |
| `AccountingEvent` | bigint |  | Accounting event |
| `AccountNum` | nvarchar |  | Account number (customer, vendor or account code) |
| `AmountCur` | numeric |  | Amount in transaction currency |
| `AmountMST` | numeric |  | Amount in company currency |
| `Approved` | int |  | Approved |
| `Approver` | bigint |  | Approver |
| `BankCentralBankPurposeCode` | nvarchar |  | Bank central bank purpose code |
| `BankCentralBankPurposeText` | nvarchar |  | Bank central bank purpose text |
| `BankLCExportLine` | bigint |  | Bank LC export line |
| `BankRemittanceFileId` | nvarchar |  | Bank remittance file ID |
| `BillOfExchangeID` | nvarchar |  | Bill of exchange ID |
| `BillOfExchangeSeqNum` | int |  | Bill of exchange sequence number |
| `BillOfExchangeStatus` | int |  | Bill of exchange status |
| `CancelledPayment` | int |  | Cancelled payment |
| `CashDiscCode` | nvarchar |  | Cash discount code |
| `CashDiscBaseDate` | datetime |  | Cash discount base date |
| `CashPayment` | int |  | Cash payment |
| `Closed` | datetime |  | Closed date |
| `CollectionLetter` | int |  | Collection letter |
| `CollectionLetterCode` | int |  | Collection letter code |
| `CompanyBankAccountId` | nvarchar |  | Company bank account ID |
| `ControlNum` | nvarchar |  | Control number |
| `Correct` | int |  | Correct |
| `CurrencyCode` | nvarchar |  | Currency code |
| `CustBillingClassification` | bigint |  | Customer billing classification |
| `CustExchAdjustmentRealized` | numeric |  | Customer exchange adjustment realized |
| `CustExchAdjustmentUnrealized` | numeric |  | Customer exchange adjustment unrealized |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DeliveryMode` | nvarchar |  | Mode of delivery |
| `DirectDebitMandate` | bigint |  | Direct debit mandate |
| `DocumentDate` | datetime |  | Document date |
| `DocumentNum` | nvarchar |  | Document number |
| `DueDate` | datetime |  | Due date |
| `EUROTriangulation` | int |  | EURO triangulation |
| `ExchAdjustment` | numeric |  | Exchange adjustment |
| `ExchAdjustmentReporting` | numeric |  | Exchange adjustment reporting |
| `ExchRate` | numeric |  | Exchange rate |
| `ExchRateSecond` | numeric |  | Exchange rate second |
| `FixedExchRate` | int |  | Fixed exchange rate |
| `Interest` | int |  | Interest |
| `Invoice` | nvarchar |  | Invoice |
| `InvoiceProject` | int |  | Invoice project |
| `LastExchAdj` | datetime |  | Last exchange adjustment |
| `LastExchAdjRate` | numeric |  | Last exchange adjustment rate |
| `LastExchAdjRateReporting` | numeric |  | Last exchange adjustment rate reporting |
| `LastExchAdjVoucher` | nvarchar |  | Last exchange adjustment voucher |
| `LastSettleAccountNum` | nvarchar |  | Last settle account number |
| `LastSettleCompany` | nvarchar |  | Last settle company |
| `LastSettleDate` | datetime |  | Last settle date |
| `LastSettleVoucher` | nvarchar |  | Last settle voucher |
| `MCRPaymOrderID` | nvarchar |  | Payment order ID |
| `OffsetRecid` | bigint |  | Offset recid |
| `OrderAccount` | nvarchar |  | Order account (the party that ordered) |
| `PaymId` | nvarchar |  | Payment ID |
| `PaymMethod` | int |  | Payment method |
| `PaymMode` | nvarchar |  | Payment mode |
| `PaymReference` | nvarchar |  | Payment reference |
| `PaymSpec` | nvarchar |  | Payment spec |
| `PostingProfile` | nvarchar |  | Posting profile |
| `Prepayment` | int |  | Prepayment |
| `ReasonRefRecId` | bigint |  | Reason record reference |
| `ReportingCurrencyAmount` | numeric |  | Reporting currency amount |
| `ReportingCurrencyExchRate` | numeric |  | Reporting currency exchange rate |
| `ReportingCurrencyExchRateSecondary` | numeric |  | Reporting currency exchange rate secondary |
| `ReportingCurrencyCrossRate` | numeric |  | Reporting currency cross rate |
| `ReportingExchAdjustmentRealized` | numeric |  | Reporting exchange adjustment realized |
| `ReportingExchAdjustmentUnrealized` | numeric |  | Reporting exchange adjustment unrealized |
| `RetailCustTrans` | int |  | Retail customer transaction |
| `RetailStoreId` | nvarchar |  | Retail store ID |
| `RetailTerminalId` | nvarchar |  | Retail terminal ID |
| `RetailTransactionId` | nvarchar |  | Retail transaction ID |
| `SettleAmountCur` | numeric |  | Settle amount (transaction currency) |
| `SettleAmountMST` | numeric |  | Settle amount (company currency) |
| `SettleAmountReporting` | numeric |  | Settle amount reporting |
| `Settlement` | int |  | Settlement |
| `TaxInvoiceSalesId` | nvarchar |  | Tax invoice number |
| `ThirdPartyBankAccountId` | nvarchar |  | Third party bank account ID |
| `TransDate` | datetime |  | Transaction date |
| `TransType` | int |  | Transaction type (1 transfer, 2 sales order, 3 purchase order, 4 inventory, 5 production, 6 project, 7 interest, 8 customer, 9 currency revaluation, 12 fixed assets, 13 collection letter, 14 vendor, 15 payment, 16 sales tax, 17 bank) |
| `Txt` | nvarchar |  | Description text |
| `Voucher` | nvarchar |  | Voucher number |
| `PaymSchedId` | nvarchar |  | Payment scheduled ID |
| `PaymTermId` | nvarchar |  | Payment term ID |
| `CredManExcludeFromCreditControl` | int |  | Exclude from credit control |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AccountingEvent` | [`AccountingEvent`](01-genel-muhasebe.md#accountingevent) | matches RecId |
| `AccountNum` | [`CustTable`](#custtable) | matches AccountNum |
| `CashDiscCode` | [`CashDisc`](05-satici.md#cashdisc) | matches CashDiscCode |
| `CompanyBankAccountId` | [`BankAccountTable`](06-banka.md#bankaccounttable) | matches AccountID |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `PaymMode` | [`CustPaymModeTable`](#custpaymmodetable) | matches PaymMode |
| `PostingProfile` | [`CustLedger`](#custledger) | matches PostingProfile |
| `PaymSchedId` | [`PaymSched`](05-satici.md#paymsched) | matches Name |
| `PaymTermId` | [`PaymTerm`](05-satici.md#paymterm) | matches PaymTermId |

## CustTransOpen

Open customer items and due dates

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `BankDiscNoticeDeadline`, `SettlementPriorityCashDiscDate`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountNum` | nvarchar |  | Account number (customer, vendor or account code) |
| `AmountCur` | numeric |  | Amount in transaction currency |
| `AmountMST` | numeric |  | Amount in company currency |
| `BankLCExportLine` | bigint |  | Bank LC export line |
| `CashDiscDate` | datetime |  | Cash discount date |
| `CashDiscountLedgerDimension` | bigint |  | Cash discount account |
| `DueDate` | datetime |  | Due date |
| `ExchAdjUnrealized` | numeric |  | Exchange adjustment unrealized |
| `ExchAdjUnrealizedReporting` | numeric |  | Exchange adjustment unrealized reporting |
| `LastInterestDate` | datetime |  | Last interest date |
| `PossibleCashDisc` | numeric |  | Possible cash discount |
| `RefRecId` | bigint |  | Record reference |
| `ReportingCurrencyAmount` | numeric |  | Reporting currency amount |
| `TransDate` | datetime |  | Transaction date |
| `UseCashDisc` | int |  | Use cash discount |
| `CollectionLetter` | int |  | Collection letter |
| `CollectionLetterCode` | int |  | Collection letter code |
| `CovStatus` | int |  | Coverage status |
| `TaxDistribution` | int |  | Tax distribution |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AccountNum` | [`CustTable`](#custtable) | matches AccountNum |
| `RefRecId` | [`CustTrans`](#custtrans) | matches RecId |

## CustSettlement

Settlement of customer transactions

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TransRecId` | bigint |  | Transaction record reference |
| `AccountNum` | nvarchar |  | Account number (customer, vendor or account code) |
| `CanBeReversed` | int |  | Can be reversed |
| `CashDiscountLedgerDimension` | bigint |  | Cash discount account |
| `CustCashDiscDate` | datetime |  | Customer cash discount date |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DueDate` | datetime |  | Due date |
| `EUSalesList` | nvarchar |  | EU sales list |
| `ExchAdjustment` | numeric |  | Exchange adjustment |
| `ExchAdjustmentReporting` | numeric |  | Exchange adjustment reporting |
| `LastInterestDate` | datetime |  | Last interest date |
| `OffsetAccountNum` | nvarchar |  | Offset account number |
| `OffsetCompany` | nvarchar |  | Offset company |
| `OffsetRecid` | bigint |  | Offset recid |
| `OffsetTransVoucher` | nvarchar |  | Offset transaction voucher |
| `PennyDiff` | numeric |  | Penny diff |
| `SettleAmountCur` | numeric |  | Settle amount (transaction currency) |
| `SettleAmountMST` | numeric |  | Settle amount (company currency) |
| `SettleAmountReporting` | numeric |  | Settle amount reporting |
| `SettlementGroup` | bigint |  | Settlement group |
| `SettlementVoucher` | nvarchar |  | Settlement voucher |
| `SettleTax1099Amount` | numeric |  | 1099 amount of the settlement (US) |
| `SettleTax1099StateAmount` | numeric |  | 1099 state amount of the settlement (US) |
| `TransCompany` | nvarchar |  | Transaction company |
| `TransDate` | datetime |  | Transaction date |
| `UtilizedCashDisc` | numeric |  | Utilized cash discount |
| `ClosedDate` | datetime |  | Closed date |
| `TransOpen` | bigint |  | Transaction open |
| `TransType` | int |  | Transaction type |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |

## CustTransCashDisc

Cash discounts on open customer items

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CashDiscAmount` | numeric |  | Cash discount amount |
| `CashDiscCode` | nvarchar |  | Cash discount code |
| `CashDiscdate` | datetime |  | Cash discount date |
| `CashDiscDue` | int |  | Cash discount due |
| `CashDiscPercent` | numeric |  | Cash discount percent |
| `Manual` | int |  | Manual |
| `RefRecId` | bigint |  | Record reference |
| `RefTableId` | int |  | Reference table ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CashDiscCode` | [`CashDisc`](05-satici.md#cashdisc) | matches CashDiscCode |

## CustLedger

Customer posting profiles

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CollectionLetter` | int |  | Collection letter |
| `Interest` | int |  | Interest |
| `Name` | nvarchar |  | Name |
| `PostingProfile` | nvarchar |  | Posting profile |
| `PostingProfileClose` | nvarchar |  | Posting profile close |
| `Settlement` | int |  | Settlement |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## CustLedgerAccounts

Accounts of a customer posting profile

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `DepositLedgerDimension`, `EndorseLedgerDimension`, `ExportSalesLedgerDimension`, `LiabilitiesForDiscountLedgerDimension`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountCode` | int |  | Account code |
| `ClearingLedgerDimension` | bigint |  | Clearing account |
| `CollectionLetterCourse` | nvarchar |  | Collection letter course |
| `CustInterest` | bigint |  | Customer interest |
| `Num` | nvarchar |  | Number |
| `PostingProfile` | nvarchar |  | Posting profile |
| `SummaryLedgerDimension` | bigint |  | Summary account |
| `VATPrepaymentsLedgerDimension` | bigint |  | VAT prepayments account |
| `WriteOffLedgerDimension` | bigint |  | Write off account |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CustInterest` | [`CustInterest`](#custinterest) | matches RecId |
| `PostingProfile` | [`CustLedger`](#custledger) | matches PostingProfile |

## CustInvoiceJour

Customer invoice header (posted)

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `EInvoiceLineSpecific`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OrderAccount` | nvarchar |  | Order account (the party that ordered) |
| `InvoiceId` | nvarchar |  | Invoice ID |
| `Backorder` | int |  | Backorder |
| `BankLCExportLine` | bigint |  | Bank LC export line |
| `BillOfLadingId` | nvarchar |  | Bill of lading ID |
| `CashDisc` | numeric |  | Cash discount |
| `CashDiscBaseDate` | datetime |  | Cash discount base date |
| `CashDiscCode` | nvarchar |  | Cash discount code |
| `CashDiscDate` | datetime |  | Cash discount date |
| `CashDiscPercent` | numeric |  | Cash discount percent |
| `ContactPersonId` | nvarchar |  | Contact person ID |
| `CovStatus` | int |  | Coverage status |
| `CurrencyCode` | nvarchar |  | Currency code |
| `CustGroup` | nvarchar |  | Customer group |
| `CustomerRef` | nvarchar |  | Customer reference |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DeliveryName` | nvarchar |  | Delivery name |
| `DeliveryPostalAddress` | bigint |  | Delivery postal address |
| `DirectDebitMandate` | bigint |  | Direct debit mandate |
| `DlvMode` | nvarchar |  | Mode of delivery |
| `DlvTerm` | nvarchar |  | Delivery terms |
| `DocumentDate` | datetime |  | Document date |
| `DocumentNum` | nvarchar |  | Document number |
| `DueDate` | datetime |  | Due date |
| `EInvoiceAccountCode` | nvarchar |  | E-invoice account code |
| `EndDisc` | numeric |  | End discount |
| `EndDiscMST` | numeric |  | End discount (company currency) |
| `EnterpriseNumber` | nvarchar |  | Enterprise number |
| `EUSalesList` | nvarchar |  | EU sales list |
| `ExchRate` | numeric |  | Exchange rate |
| `ExchRateSecondary` | numeric |  | Exchange rate secondary |
| `FixedDueDate` | datetime |  | Fixed due date |
| `GiroType` | int |  | Giro type |
| `InclTax` | int |  | Incl tax |
| `InterCompanyCompanyId` | nvarchar |  | Intercompany company ID |
| `InterCompanyPosted` | int |  | Intercompany posted |
| `InterCompanyPurchId` | nvarchar |  | Intercompany purchase ID |
| `IntrastatDispatch` | nvarchar |  | Intrastat dispatch number |
| `inventLocationId` | nvarchar |  | Warehouse ID |
| `InvoiceAccount` | nvarchar |  | Invoice account (the party being invoiced) |
| `InvoiceAmount` | numeric |  | Invoice amount |
| `InvoiceAmountMST` | numeric |  | Invoice amount (company currency) |
| `InvoiceDate` | datetime |  | Invoice date |
| `InvoicePostalAddress` | bigint |  | Invoice postal address |
| `InvoiceRoundOff` | numeric |  | Invoice round off |
| `InvoiceRoundOffMST` | numeric |  | Invoice round off (company currency) |
| `InvoicingName` | nvarchar |  | Invoicing name |
| `IsCorrection` | int |  | Is correction? |
| `LanguageId` | nvarchar |  | Language ID |
| `LedgerVoucher` | nvarchar |  | Ledger voucher |
| `Listcode` | int |  | EU sales list code |
| `Log` | nvarchar |  | Log |
| `MCRDueAmount` | numeric |  | Due amount |
| `MCREmail` | nvarchar |  | Email |
| `MCRPaymAmount` | numeric |  | Payment amount |
| `numberSequenceGroup` | nvarchar |  | Number sequence group |
| `OLAPCostValue` | numeric |  | Cost value for analysis |
| `OnAccountAmount` | numeric |  | On account amount |
| `OneTimeCustomer` | int |  | One time customer |
| `ParmId` | nvarchar |  | Parm ID |
| `PaymDayId` | nvarchar |  | Payment day ID |
| `Payment` | nvarchar |  | Terms of payment |
| `PaymentSched` | nvarchar |  | Payment scheduled |
| `PaymId` | nvarchar |  | Payment ID |
| `PostingProfile` | nvarchar |  | Posting profile |
| `Prepayment` | int |  | Prepayment |
| `PrintedOriginals` | int |  | Printed originals |
| `PrintMgmtSiteId` | nvarchar |  | Print mgmt site ID |
| `Proforma` | int |  | Proforma |
| `PurchaseOrder` | nvarchar |  | Purchase order |
| `Qty` | numeric |  | Quantity |
| `ReasonTableRef` | bigint |  | Reason table reference |
| `RefNum` | int |  | Reference number |
| `ReturnItemNum` | nvarchar |  | Return item number |
| `ReturnReasonCodeId` | nvarchar |  | Return reason code ID |
| `ReturnStatus` | int |  | Return status |
| `ReverseChargeAmount` | numeric |  | Reverse charge amount |
| `ReversedRecId` | bigint |  | Reversed record reference |
| `SalesBalance` | numeric |  | Sales balance |
| `SalesBalanceMST` | numeric |  | Sales balance (company currency) |
| `SalesId` | nvarchar |  | Sales ID |
| `SalesOriginId` | nvarchar |  | Sales origin ID |
| `SalesType` | int |  | Sales type (0 journal, 2 subscription, 3 sales order, 4 returned order, 6 item requirements) |
| `ShipCarrierBlindShipment` | int |  | Carrier blind shipment |
| `SourceDocumentHeader` | bigint |  | Source document header |
| `SourceDocumentLine` | bigint |  | Source document line |
| `SumLineDisc` | numeric |  | Sum line discount |
| `SumLineDiscMST` | numeric |  | Sum line discount (company currency) |
| `SumMarkup` | numeric |  | Sum markup |
| `SumMarkupMST` | numeric |  | Sum markup (company currency) |
| `SumTax` | numeric |  | Sum tax |
| `SumTaxMST` | numeric |  | Sum tax (company currency) |
| `TaxGroup` | nvarchar |  | Tax group |
| `TaxInvoiceSalesId` | nvarchar |  | Tax invoice number |
| `TaxItemGroup` | nvarchar |  | Tax item group |
| `TaxPrintOnInvoice` | int |  | Tax print on invoice |
| `TaxSpecifyByLine` | int |  | Tax specify by line |
| `TransportationDocument` | bigint |  | Transportation document |
| `Triangulation` | int |  | Triangulation |
| `Updated` | int |  | Updated |
| `VATNum` | nvarchar |  | VAT number |
| `Volume` | numeric |  | Volume |
| `Weight` | numeric |  | Weight |
| `WorkerSalesTaker` | bigint |  | Worker sales taker |
| `SentElectronically` | int |  | Sent electronically |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `OrderAccount` | [`CustTable`](#custtable) | matches AccountNum |
| `CashDisc` | [`CashDisc`](05-satici.md#cashdisc) | matches CashDiscCode |
| `CashDiscCode` | [`CashDisc`](05-satici.md#cashdisc) | matches CashDiscCode |
| `ContactPersonId` | [`ContactPerson`](11-crm.md#contactperson) | matches ContactPersonId |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `CustGroup` | [`CustGroup`](#custgroup) | matches CustGroup |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | matches RecId |
| `DlvMode` | [`DlvMode`](09-satis.md#dlvmode) | matches Code |
| `DlvTerm` | [`DlvTerm`](09-satis.md#dlvterm) | matches Code |
| `inventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | matches InventLocationId |
| `InvoiceAccount` | [`CustTable`](#custtable) | matches AccountNum |
| `Payment` | [`PaymTerm`](05-satici.md#paymterm) | matches PaymTermId |
| `PaymentSched` | [`PaymSched`](05-satici.md#paymsched) | matches Name |
| `PostingProfile` | [`CustLedger`](#custledger) | matches PostingProfile |
| `ReasonTableRef` | [`ReasonTableRef`](01-genel-muhasebe.md#reasontableref) | matches RecId |
| `ReturnReasonCodeId` | [`ReturnReasonCode`](09-satis.md#returnreasoncode) | matches ReasonCodeId |
| `SalesId` | [`SalesTable`](09-satis.md#salestable) | matches SalesId |
| `SalesOriginId` | [`SalesOrigin`](09-satis.md#salesorigin) | matches OriginId |
| `SourceDocumentHeader` | [`SourceDocumentHeader`](01-genel-muhasebe.md#sourcedocumentheader) | matches RecId |
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | matches RecId |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |

## CustInvoiceTrans

Customer invoice lines

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SalesId` | nvarchar |  | Sales ID |
| `TaxGroup` | nvarchar |  | Tax group |
| `InterCompanyInventTransId` | nvarchar |  | Intercompany lot ID |
| `AssetBookId` | nvarchar |  | Asset book ID |
| `AssetId` | nvarchar |  | Asset ID |
| `BillingCode` | nvarchar |  | Billing code |
| `CommissAmountCur` | numeric |  | Commission amount (transaction currency) |
| `CommissAmountMST` | numeric |  | Commission amount (company currency) |
| `CommissCalc` | int |  | Commission calculation |
| `CountryRegionOfShipment` | nvarchar |  | Country/region of shipment |
| `CurrencyCode` | nvarchar |  | Currency code |
| `CustInvoiceLineIdRef` | bigint |  | Customer invoice line ID reference |
| `CustomerLineNum` | int |  | Customer line number |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DeliveryPostalAddress` | bigint |  | Delivery postal address |
| `DeliveryType` | int |  | Delivery type |
| `DiscAmount` | numeric |  | Discount amount |
| `DiscPercent` | numeric |  | Discount percent |
| `DlvDate` | datetime |  | Delivery date |
| `EInvoiceAccountCode` | nvarchar |  | E-invoice account code |
| `ExternalItemId` | nvarchar |  | External item ID |
| `IntrastatDispatchId` | nvarchar |  | Intrastat dispatch number |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `InventQty` | numeric |  | Inventory quantity |
| `InventRefId` | nvarchar |  | Inventory reference ID |
| `InventRefTransId` | nvarchar |  | Reference lot ID |
| `InventRefType` | int |  | Inventory reference type |
| `InventTransId` | nvarchar |  | Lot ID (link to inventory transactions) |
| `InvoiceDate` | datetime |  | Invoice date |
| `InvoiceId` | nvarchar |  | Invoice ID |
| `IntrastatCommodity` | bigint |  | Intrastat commodity code record |
| `ItemId` | nvarchar |  | Item number |
| `LedgerDimension` | bigint |  | Account and dimension combination (LedgerDimension) |
| `LineAmount` | numeric |  | Line amount |
| `LineAmountMST` | numeric |  | Line amount (company currency) |
| `LineAmountTax` | numeric |  | Line amount tax |
| `LineAmountTaxMST` | numeric |  | Line amount tax (company currency) |
| `LineDisc` | numeric |  | Line discount |
| `LineHeader` | nvarchar |  | Line header |
| `LineNum` | numeric |  | Line number |
| `LinePercent` | numeric |  | Line percent |
| `MCRDeliveryName` | nvarchar |  | Delivery name |
| `MCRDlvMode` | nvarchar |  | Mode of delivery |
| `MultiLnDisc` | numeric |  | Multi line discount |
| `MultiLnPercent` | numeric |  | Multi line percent |
| `Name` | nvarchar |  | Name |
| `numberSequenceGroup` | nvarchar |  | Number sequence group |
| `OLAPCostValue` | numeric |  | Cost value for analysis |
| `OrigCountryRegionId` | nvarchar |  | Original country/region ID |
| `OrigSalesId` | nvarchar |  | Original sales ID |
| `OrigState` | nvarchar |  | Original state |
| `ParentRecId` | bigint |  | Parent record reference |
| `PartDelivery` | int |  | Part delivery |
| `PdsCWQty` | numeric |  | Catch weight quantity |
| `PdsCWQtyPhysical` | numeric |  | Catch weight quantity physical |
| `PdsCWRemain` | numeric |  | Catch weight remaining |
| `Port` | nvarchar |  | Port |
| `PriceUnit` | numeric |  | Price unit |
| `Qty` | numeric |  | Quantity |
| `QtyPhysical` | numeric |  | Quantity physical |
| `ReasonRefRecId` | bigint |  | Reason record reference |
| `Remain` | numeric |  | Remaining |
| `RemainBefore` | numeric |  | Remaining before |
| `RetailCategory` | bigint |  | Retail category |
| `ReturnArrivalDate` | datetime |  | Return arrival date |
| `ReturnClosedDate` | datetime |  | Return closed date |
| `ReturnDispositionCodeId` | nvarchar |  | Return disposition code ID |
| `ReversedRecId` | bigint |  | Reversed record reference |
| `SalesCategory` | bigint |  | Sales category |
| `SalesGroup` | nvarchar |  | Sales group |
| `SalesMarkup` | numeric |  | Sales markup |
| `SalesPrice` | numeric |  | Sales price |
| `SalesUnit` | nvarchar |  | Sales unit |
| `SourceDocumentLine` | bigint |  | Source document line |
| `StatLineAmountMST` | numeric |  | Statistics line amount (company currency) |
| `StatProcId` | nvarchar |  | Statistics process ID |
| `StockedProduct` | int |  | Stocked product |
| `SumLineDisc` | numeric |  | Sum line discount |
| `SumLineDiscMST` | numeric |  | Sum line discount (company currency) |
| `TaxAmount` | numeric |  | Tax amount |
| `TaxAmountMST` | numeric |  | Tax amount (company currency) |
| `TaxAutogenerated` | int |  | Tax generated automatically |
| `TaxItemGroup` | nvarchar |  | Tax item group |
| `TaxWriteCode` | nvarchar |  | Tax write code |
| `TransactionCode` | nvarchar |  | Transaction code |
| `Transport` | nvarchar |  | Transport |
| `Weight` | numeric |  | Weight |
| `ReverseChargeSalesList` | int |  | Reverse charge sales list |
| `ItemCodeId` | nvarchar |  | Item code ID |
| `LineCreationSequenceNumber` | int |  | Line creation sequence number |
| `RevRecRevenueScheduleId` | nvarchar |  | Revenue recognition revenue schedule ID |
| `RevRecDeferred` | int |  | Revenue recognition deferred |
| `RevRecDeferredProcessed` | int |  | Revenue recognition deferred processed |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SalesId` | [`SalesTable`](09-satis.md#salestable) | matches SalesId |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `AssetBookId` | [`AssetBookTable`](08-duran-varlik.md#assetbooktable) | matches BookId |
| `AssetId` | [`AssetTable`](08-duran-varlik.md#assettable) | matches AssetId |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | matches RecId |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |
| `MCRDlvMode` | [`DlvMode`](09-satis.md#dlvmode) | matches Code |
| `OrigCountryRegionId` | [`LogisticsAddressCountryRegion`](22-kurulus-adres.md#logisticsaddresscountryregion) | matches CountryRegionId |
| `ReturnDispositionCodeId` | [`ReturnDispositionCode`](09-satis.md#returndispositioncode) | matches DispositionCodeId |
| `SalesGroup` | [`CommissionSalesGroup`](09-satis.md#commissionsalesgroup) | matches GroupId |
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | matches RecId |
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |

## CustInvoiceSalesLink

Link between invoice and sales order

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `salesId` | nvarchar |  | Sales ID |
| `CustomerRef` | nvarchar |  | Customer reference |
| `deliveryName` | nvarchar |  | Delivery name |
| `DeliveryPostalAddress` | bigint |  | Delivery postal address |
| `invoiceAccount` | nvarchar |  | Invoice account (the party being invoiced) |
| `invoiceDate` | datetime |  | Invoice date |
| `invoiceId` | nvarchar |  | Invoice ID |
| `InvoicePostalAddress` | bigint |  | Invoice postal address |
| `invoicingName` | nvarchar |  | Invoicing name |
| `orderAccount` | nvarchar |  | Order account (the party that ordered) |
| `origSalesId` | nvarchar |  | Original sales ID |
| `parmId` | nvarchar |  | Parm ID |
| `PurchaseOrder` | nvarchar |  | Purchase order |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | matches RecId |

## CustInvoiceTable

Free text invoice header

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `AdjustingInvoiceDate`, `ComplementedInvoiceId`, `CorrectionReasonCode`, `EInvoiceLineSpec`, `ForInterestAdjustment`, `InvoiceComplementaryType`, `MCRGiftCard`, `MCRLedgerVoucher`, `MCRNumberSequenceCode`, `MCRSalesID`, `ProjIntercompany`, `SubLedgerJournalStatus`, `OrderAccountRefRecId`, `CustomerInvoiceOriginId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OrderAccount` | nvarchar |  | Order account (the party that ordered) |
| `AccountingDistributionTemplate` | bigint |  | Accounting distribution template |
| `BankCentralBankPurposeCode` | nvarchar |  | Bank central bank purpose code |
| `BankCentralBankPurposeText` | nvarchar |  | Bank central bank purpose text |
| `CashDiscBaseDate` | datetime |  | Cash discount base date |
| `CashDiscBaseDays` | int |  | Cash discount base days |
| `CashDiscCode` | nvarchar |  | Cash discount code |
| `CashDiscDate` | datetime |  | Cash discount date |
| `CashDiscPercent` | numeric |  | Cash discount percent |
| `ContactPersonId` | nvarchar |  | Contact person ID |
| `CovStatus` | int |  | Coverage status |
| `CurrencyCode` | nvarchar |  | Currency code |
| `CustBankAccountId` | nvarchar |  | Customer bank account ID |
| `CustBillingClassification` | bigint |  | Customer billing classification |
| `CustGroup` | nvarchar |  | Customer group |
| `CustomerRef` | nvarchar |  | Customer reference |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DeliveryPostalAddress` | bigint |  | Delivery postal address |
| `DeliveryLocation` | bigint |  | Delivery location |
| `DirectDebitMandate` | bigint |  | Direct debit mandate |
| `DlvTerm` | nvarchar |  | Delivery terms |
| `DocumentDate` | datetime |  | Document date |
| `DueDate` | datetime |  | Due date |
| `EInvoiceAccountCode` | nvarchar |  | E-invoice account code |
| `EnterpriseNumber` | nvarchar |  | Enterprise number |
| `GiroType` | int |  | Giro type |
| `InclTax` | int |  | Incl tax |
| `InterCompanyPosted` | int |  | Intercompany posted |
| `InvoiceAccount` | nvarchar |  | Invoice account (the party being invoiced) |
| `InvoiceDate` | datetime |  | Invoice date |
| `InvoiceId` | nvarchar |  | Invoice ID |
| `LanguageId` | nvarchar |  | Language ID |
| `Listcode` | int |  | EU sales list code |
| `Log` | nvarchar |  | Log |
| `Name` | nvarchar |  | Name |
| `numberSequenceGroup` | nvarchar |  | Number sequence group |
| `OneTimeCustomer` | int |  | One time customer |
| `Payment` | nvarchar |  | Terms of payment |
| `PaymentSched` | nvarchar |  | Payment scheduled |
| `PaymMode` | nvarchar |  | Payment mode |
| `PaymSpec` | nvarchar |  | Payment spec |
| `Port` | nvarchar |  | Port |
| `PostalAddress` | bigint |  | Postal address |
| `Posted` | int |  | Posted |
| `PostingProfile` | nvarchar |  | Posting profile |
| `PostponeVAT` | int |  | Postpone VAT |
| `PurchOrderFormNum` | nvarchar |  | Purchase order form number |
| `ReleaseDate` | datetime |  | Release date |
| `SalesId` | nvarchar |  | Sales ID |
| `SourceDocumentHeader` | bigint |  | Source document header |
| `SourceDocumentLine` | bigint |  | Source document line |
| `StatProcId` | nvarchar |  | Statistics process ID |
| `TaxGroup` | nvarchar |  | Tax group |
| `TaxItemGroup` | nvarchar |  | Tax item group |
| `TaxWithholdCalculate` | int |  | Tax withholding calculate |
| `Touched` | int |  | Touched |
| `TransactionCode` | nvarchar |  | Transaction code |
| `TransportationDocument` | bigint |  | Transportation document |
| `Transport` | nvarchar |  | Transport |
| `VATNum` | nvarchar |  | VAT number |
| `WorkerSalesTaker` | bigint |  | Worker sales taker |
| `WorkflowApprovalState` | int |  | Workflow approval status |
| `WorkflowApprovalStatus` | int |  | Workflow approval status |
| `ExternalInvoiceId` | nvarchar |  | External invoice ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CashDiscCode` | [`CashDisc`](05-satici.md#cashdisc) | matches CashDiscCode |
| `ContactPersonId` | [`ContactPerson`](11-crm.md#contactperson) | matches ContactPersonId |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `CustGroup` | [`CustGroup`](#custgroup) | matches CustGroup |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | matches RecId |
| `DlvTerm` | [`DlvTerm`](09-satis.md#dlvterm) | matches Code |
| `Payment` | [`PaymTerm`](05-satici.md#paymterm) | matches PaymTermId |
| `PaymentSched` | [`PaymSched`](05-satici.md#paymsched) | matches Name |
| `PaymMode` | [`CustPaymModeTable`](#custpaymmodetable) | matches PaymMode |
| `PostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | matches RecId |
| `PostingProfile` | [`CustLedger`](#custledger) | matches PostingProfile |
| `SalesId` | [`SalesTable`](09-satis.md#salestable) | matches SalesId |
| `SourceDocumentHeader` | [`SourceDocumentHeader`](01-genel-muhasebe.md#sourcedocumentheader) | matches RecId |
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | matches RecId |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |

## CustInvoiceLine

Free text invoice lines

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `AmountDetails`, `CustBillingCode`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OrigCountryRegionId` | nvarchar |  | Original country/region ID |
| `AccountingDistributionTemplate` | bigint |  | Accounting distribution template |
| `AmountCur` | numeric |  | Amount in transaction currency |
| `AssetBookId` | nvarchar |  | Asset book ID |
| `AssetId` | nvarchar |  | Asset ID |
| `BillingCode` | nvarchar |  | Billing code |
| `CorrectedCustInvoiceLine` | bigint |  | Corrected invoice line |
| `CurrencyCode` | nvarchar |  | Currency code |
| `CustInvoiceLineTemplate` | bigint |  | Customer invoice line template |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DeliveryLocation` | bigint |  | Delivery location |
| `Description` | nvarchar |  | Description |
| `EInvoiceAccountCode` | nvarchar |  | E-invoice account code |
| `InvoiceTxt` | nvarchar |  | Invoice text |
| `IntrastatCommodity` | bigint |  | Intrastat commodity code record |
| `LedgerDimension` | bigint |  | Account and dimension combination (LedgerDimension) |
| `LineNum` | numeric |  | Line number |
| `OrigState` | nvarchar |  | Original state |
| `ParentRecId` | bigint |  | Parent record reference |
| `Port` | nvarchar |  | Port |
| `ProjCategoryId` | nvarchar |  | Project category ID |
| `ProjFundingSource` | bigint |  | Project funding source |
| `ProjId` | nvarchar |  | Project ID |
| `ProjTransId` | nvarchar |  | Project transaction ID |
| `Quantity` | numeric |  | Quantity |
| `ReasonRefRecId` | bigint |  | Reason record reference |
| `SourceDocumentLine` | bigint |  | Source document line |
| `StatProcId` | nvarchar |  | Statistics process ID |
| `TaxAmount` | numeric |  | Tax amount |
| `TaxAutogenerated` | int |  | Tax generated automatically |
| `TaxGroup` | nvarchar |  | Tax group |
| `TaxItemGroup` | nvarchar |  | Tax item group |
| `TaxWithholdGroup` | nvarchar |  | Tax withholding group |
| `TaxWriteCode` | nvarchar |  | Tax write code |
| `TransactionCode` | nvarchar |  | Transaction code |
| `Transport` | nvarchar |  | Transport |
| `UnitPrice` | numeric |  | Unit price |
| `Weight` | numeric |  | Weight |
| `ItemCodeId` | nvarchar |  | Item code ID |
| `ExternalInvoiceId` | nvarchar |  | External invoice ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `OrigCountryRegionId` | [`LogisticsAddressCountryRegion`](22-kurulus-adres.md#logisticsaddresscountryregion) | matches CountryRegionId |
| `AssetBookId` | [`AssetBookTable`](08-duran-varlik.md#assetbooktable) | matches BookId |
| `AssetId` | [`AssetTable`](08-duran-varlik.md#assettable) | matches AssetId |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |
| `ProjCategoryId` | [`ProjCategory`](18-proje.md#projcategory) | matches CategoryId |
| `ProjFundingSource` | [`ProjFundingSource`](18-proje.md#projfundingsource) | matches RecId |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | matches ProjId |
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | matches RecId |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |

## CustInvoiceTemplate

Recurring free text invoice templates

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `BillingClassification`, `TemplateDescription`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountingDistributionTemplate` | bigint |  | Accounting distribution template |
| `CashDiscCode` | nvarchar |  | Cash discount code |
| `CashDiscPercent` | numeric |  | Cash discount percent |
| `CurrencyCode` | nvarchar |  | Currency code |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DlvTerm` | nvarchar |  | Delivery terms |
| `GiroType` | int |  | Giro type |
| `InclTax` | int |  | Incl tax |
| `LanguageId` | nvarchar |  | Language ID |
| `Listcode` | int |  | EU sales list code |
| `Payment` | nvarchar |  | Terms of payment |
| `PaymentSched` | nvarchar |  | Payment scheduled |
| `PaymMode` | nvarchar |  | Payment mode |
| `PaymSpec` | nvarchar |  | Payment spec |
| `PostingProfile` | nvarchar |  | Posting profile |
| `TaxGroup` | nvarchar |  | Tax group |
| `TaxItemGroup` | nvarchar |  | Tax item group |
| `TemplateName` | nvarchar |  | Template name |
| `WorkerSalesTaker` | bigint |  | Worker sales taker |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CashDiscCode` | [`CashDisc`](05-satici.md#cashdisc) | matches CashDiscCode |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `DlvTerm` | [`DlvTerm`](09-satis.md#dlvterm) | matches Code |
| `Payment` | [`PaymTerm`](05-satici.md#paymterm) | matches PaymTermId |
| `PaymentSched` | [`PaymSched`](05-satici.md#paymsched) | matches Name |
| `PaymMode` | [`CustPaymModeTable`](#custpaymmodetable) | matches PaymMode |
| `PostingProfile` | [`CustLedger`](#custledger) | matches PostingProfile |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |

## CustBankAccount

Bank accounts of a customer

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `BankCIN`, `CustPaymentTextCode`, `LvDefaultBank`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountID` | nvarchar |  | Account ID |
| `AccountNum` | nvarchar |  | Account number (customer, vendor or account code) |
| `BankAccountType` | int |  | Bank account type |
| `BankCodeType` | int |  | Bank code type |
| `BankConstantSymbol` | bigint |  | Constant symbol (Czech Republic) |
| `BankContractAccount` | nvarchar |  | Bank contract account |
| `BankGroupId` | nvarchar |  | Bank group ID |
| `BankIBAN` | nvarchar |  | Bank IBAN |
| `CellularPhone` | nvarchar |  | Cellular phone |
| `ContactPerson` | nvarchar |  | Contact person |
| `CurrencyCode` | nvarchar |  | Currency code |
| `CustAccount` | nvarchar |  | Customer account |
| `Email` | nvarchar |  | Email |
| `ExchRate` | numeric |  | Exchange rate |
| `ExchRateRef` | nvarchar |  | Exchange rate reference |
| `Location` | bigint |  | Location |
| `MsgToBank` | nvarchar |  | Msg to bank |
| `Name` | nvarchar |  | Name |
| `Pager` | nvarchar |  | Pager |
| `Phone` | nvarchar |  | Phone |
| `PhoneLocal` | nvarchar |  | Phone local |
| `RegistrationNum` | nvarchar |  | Registration number |
| `SMS` | nvarchar |  | SMS |
| `SpecificSymbol` | nvarchar |  | Specific symbol (Czech Republic) |
| `SWIFTNo` | nvarchar |  | SWIFT no |
| `TeleFax` | nvarchar |  | Fax |
| `Telex` | nvarchar |  | Telex |
| `URL` | nvarchar |  | URL |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BankGroupId` | [`BankGroup`](06-banka.md#bankgroup) | matches BankGroupId |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `CustAccount` | [`CustTable`](#custtable) | matches AccountNum |

## CustDefaultLocation

Default addresses of a customer

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountNum` | nvarchar |  | Account number (customer, vendor or account code) |
| `PartyLocationRole` | bigint |  | Party location role |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## CustPaymModeTable

Customer methods of payment

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ClassIdIn`, `ERFormatMappingID`, `UseGERConfiguration`, `ERModelMappingTable`, `UseGERImport`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountType` | int |  | Account type |
| `BankCustPaymIdTable` | bigint |  | Customer payment ID setup |
| `BankTransType` | nvarchar |  | Bank transaction type |
| `ClassId` | int |  | Class ID |
| `ClassIdFileAnalyze` | int |  | Class ID file analyze |
| `ClassIdRemittance` | int |  | Class ID remittance |
| `ClassIdReturn` | int |  | Class ID return |
| `DimCtrl` | int |  | Dim ctrl |
| `DimensionAttributeSet` | bigint |  | Dimension attribute set |
| `DimUse` | int |  | Dim use |
| `DiscGraceDays` | int |  | Discount grace days |
| `ExportOnInvoice` | int |  | Export on invoice |
| `FurtherPosting` | int |  | Further posting |
| `InterCompanyLedgerDimension` | bigint |  | Intercompany account |
| `IsSEPA` | int |  | Is it a SEPA payment? |
| `LastSequenceNumber` | int |  | Last sequence number |
| `LastSequenceNumDate` | datetime |  | Last sequence number date |
| `LastSequenceNumToday` | int |  | Last sequence number today |
| `Name` | nvarchar |  | Name |
| `PaymentLedgerDimension` | bigint |  | Payment account |
| `PaymentType` | int |  | Payment type |
| `PaymJournalNameId` | nvarchar |  | Payment journal name ID |
| `PaymMode` | nvarchar |  | Payment mode |
| `PaymOnInvoice` | int |  | Payment on invoice |
| `PaymStatus` | int |  | Payment status |
| `PaymSumBy` | int |  | Payment sum by |
| `PDCClearingPosting` | int |  | Postdated check clearing posting |
| `TypeOfDraft` | int |  | Type of draft |
| `DirectDebit` | int |  | Direct debit |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DimensionAttributeSet` | [`DimensionAttributeSet`](02-boyut.md#dimensionattributeset) | matches RecId |
| `PaymJournalNameId` | [`LedgerJournalName`](01-genel-muhasebe.md#ledgerjournalname) | matches JournalName |

## CustPaymSched

Customer payment schedules

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `MCRMiscchargeDist`, `MCRRefRecID`, `MCRRefTableID`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `ExtRecId` | bigint |  | Ext record reference |
| `ExtTableId` | int |  | Ext table ID |
| `LowestAmount` | numeric |  | Lowest amount |
| `Name` | nvarchar |  | Name |
| `Notes` | nvarchar |  | Notes |
| `NumOfPayment` | int |  | Number of payment |
| `PaymentAmount` | numeric |  | Payment amount |
| `PaymSchedBy` | int |  | Payment scheduled by |
| `PeriodUnit` | int |  | Period unit |
| `QtyUnit` | int |  | Quantity unit |
| `TaxDistribution` | int |  | Tax distribution |
| `CopyPreciselyToInvoice` | int |  | Copy precisely to invoice |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## CustPaymSchedLine

Lines of a customer payment schedule

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `MCRAmountDueChanged`, `MCRContinuityPaymRecID`, `MCRInstallmentPaymRecID`, `MCRPercentChange`, `MCRRetAmount`, `CFMPrepayment`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DiscAmount` | numeric |  | Discount amount |
| `DiscDate` | datetime |  | Discount date |
| `DueAmount` | numeric |  | Due amount |
| `DueDate` | datetime |  | Due date |
| `LineNum` | numeric |  | Line number |
| `MCRShipping` | int |  | Shipping |
| `ParentRecID` | bigint |  | Parent record reference |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## CustAging

Customer aging snapshot

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `AgingPeriod1`, `AgingPeriod2`, `AgingPeriod3`, `AgingPeriod4`, `AgingPeriod5`, `AgingPeriod6`, `CustTable`, `FirstNonzeroBalancePeriod`, `StatRepInterval`, `AgingPeriod1ReportingCurrency`, `AgingPeriod2ReportingCurrency`, `AgingPeriod3ReportingCurrency`, `AgingPeriod4ReportingCurrency`, `AgingPeriod5ReportingCurrency`, `AgingPeriod6ReportingCurrency`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AgedBy` | int |  | Aging basis |
| `AgingDate` | datetime |  | Aging date |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## CustAgingLegalEntity

Aging totals by legal entity

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `CustAging`, `DisputedTransactionBalanceMst`, `DisputedTransactionCount`, `SourceLegalEntity`, `MSTCurrency`, `AmountDueMstSecondary`, `MSTSecondaryCurrency`, `CredManOldestDebt`, `CredManOverdueAmount`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AmountDueMst` | numeric |  | Amount due (company currency) |
| `CreditLimitMst` | numeric |  | Credit limit (company currency) |
| `CreditRemainingMst` | numeric |  | Remaining credit (company currency) |
| `OpenOrderBalanceMst` | numeric |  | Open order balance (company currency) |
| `PackingSlipBalanceMst` | numeric |  | Packing slip balance (company currency) |
| `NumOpenInvoices` | int |  | Number of open invoices |
| `LastPaymentDate` | datetime |  | Last payment date |
| `LastPaymentAmount` | numeric |  | Last payment amount |
| `CredManInCreditControl` | int |  | Held in credit control |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## CustAgingLine

Amounts by aging bucket

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `CustAgingLegalEntity`, `StatRepIntervalLineName`, `StatRepIntervalLineNum`, `OpenBalanceMstSecondary`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OpenBalanceMst` | numeric |  | Open balance (company currency) |
| `Position` | int |  | Position |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## CustCollectionLetterTable

Collection letter definitions

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CollectionLetterCourse` | nvarchar |  | Collection letter course |
| `Name` | nvarchar |  | Name |
| `PaymTermId` | nvarchar |  | Payment term ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PaymTermId` | [`PaymTerm`](05-satici.md#paymterm) | matches PaymTermId |

## CustCollectionLetterLine

Collection letter stages

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Block` | int |  | Block |
| `CollectionLetterCode` | int |  | Collection letter code |
| `CollectionLetterCourse` | nvarchar |  | Collection letter course |
| `CurrencyCode` | nvarchar |  | Currency code |
| `Fee` | numeric |  | Fee |
| `LedgerDimension` | bigint |  | Account and dimension combination (LedgerDimension) |
| `MinAmount` | numeric |  | Lowest amount |
| `Notes` | nvarchar |  | Notes |
| `NumOfDays` | int |  | Number of days |
| `TaxItemGroup` | nvarchar |  | Tax item group |
| `Txt` | nvarchar |  | Description text |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |

## CustCollectionLetterJour

Collection letters sent

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `JournalPrinted`, `PrintDate`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountNum` | nvarchar |  | Account number (customer, vendor or account code) |
| `Block` | int |  | Block |
| `Canceled` | datetime |  | Cancellation date |
| `CollectionLetterCode` | int |  | Collection letter code |
| `CollectionLetterDate` | datetime |  | Collection letter date |
| `CollectionLetterNum` | nvarchar |  | Collection letter number |
| `CurrencyCode` | nvarchar |  | Currency code |
| `CustBillingClassification` | bigint |  | Customer billing classification |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DueDate` | datetime |  | Due date |
| `Fee` | numeric |  | Fee |
| `GiroType` | int |  | Giro type |
| `LanguageId` | nvarchar |  | Language ID |
| `LedgerVoucher` | nvarchar |  | Ledger voucher |
| `Name` | nvarchar |  | Name |
| `Notes` | nvarchar |  | Notes |
| `NumberSequenceTable` | bigint |  | Number sequence table |
| `PaymId` | nvarchar |  | Payment ID |
| `PaymTermId` | nvarchar |  | Payment term ID |
| `PostalAddress` | bigint |  | Postal address |
| `PostingProfile` | nvarchar |  | Posting profile |
| `SentElectronically` | int |  | Sent electronically |
| `Status` | int |  | Status |
| `TaxAmount` | numeric |  | Tax amount |
| `TaxGroup` | nvarchar |  | Tax group |
| `TaxItemGroup` | nvarchar |  | Tax item group |
| `TaxWriteCode` | nvarchar |  | Tax write code |
| `Updated` | datetime |  | Updated |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `NumberSequenceTable` | [`NumberSequenceTable`](23-sistem.md#numbersequencetable) | matches RecId |
| `PaymTermId` | [`PaymTerm`](05-satici.md#paymterm) | matches PaymTermId |
| `PostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | matches RecId |
| `PostingProfile` | [`CustLedger`](#custledger) | matches PostingProfile |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |

## CustCollectionLetterTrans

Transactions in a collection letter

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `CollectionLetterIssued`, `CustTransOpenRecId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountNum` | nvarchar |  | Account number (customer, vendor or account code) |
| `CalculationAmount` | numeric |  | Calculation amount |
| `CollectionLetterCode` | int |  | Collection letter code |
| `CollectionLetterNum` | nvarchar |  | Collection letter number |
| `CurrencyCode` | nvarchar |  | Currency code |
| `CustTransId` | bigint |  | Customer transaction ID |
| `DueDate` | datetime |  | Due date |
| `Fee` | int |  | Fee |
| `Invoice` | nvarchar |  | Invoice |
| `RemainAmount` | numeric |  | Remaining amount |
| `TransDate` | datetime |  | Transaction date |
| `Txt` | nvarchar |  | Description text |
| `Voucher` | nvarchar |  | Voucher number |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |

## CustCollectionsAgent

Collections agents

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `AllowShowAllPools`, `DefaultCustomerPool`, `DirPartyRelationship`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## CustCollectionsPool

Collections customer pools

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `Name` | nvarchar |  | Name |
| `QueryPacked` | varbinary |  | Query packed |
| `Type` | int |  | Type |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## CustInterest

Interest codes

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `CustInterestType`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `InterestCode` | nvarchar |  | Interest code |
| `Txt` | nvarchar |  | Description text |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## CustInterestVersion

Effective versions of an interest code

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CustInterest` | bigint |  | Customer interest |
| `GraceDays` | int |  | Grace days |
| `ValidFrom` | datetime |  | Valid from |
| `ValidTo` | datetime |  | Valid to |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CustInterest` | [`CustInterest`](#custinterest) | matches RecId |

## CustInterestJour

Interest note header

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `FeeAdjustmentStatus`, `FeeLastAdjustmentInvoice`, `FeeVoucher`, `FeeWriteOffAmount`, `GiroAccountId`, `InterestCalcAccountChoice`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountNum` | nvarchar |  | Account number (customer, vendor or account code) |
| `Block` | int |  | Block |
| `Canceled` | datetime |  | Cancellation date |
| `CurrencyCode` | nvarchar |  | Currency code |
| `CustBillingClassification` | bigint |  | Customer billing classification |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `Fee` | numeric |  | Fee |
| `FromDate` | datetime |  | From date |
| `GiroType` | int |  | Giro type |
| `InterestNote` | nvarchar |  | Interest note |
| `LanguageId` | nvarchar |  | Language ID |
| `Name` | nvarchar |  | Name |
| `Notes` | nvarchar |  | Notes |
| `NumberSequenceTable` | bigint |  | Number sequence table |
| `PaymId` | nvarchar |  | Payment ID |
| `PostalAddress` | bigint |  | Postal address |
| `PostingProfile` | nvarchar |  | Posting profile |
| `Printed` | int |  | Printed |
| `Status` | int |  | Status |
| `TaxAmount` | numeric |  | Tax amount |
| `TaxGroup` | nvarchar |  | Tax group |
| `TaxItemGroup` | nvarchar |  | Tax item group |
| `TaxWriteCode` | nvarchar |  | Tax write code |
| `ToDate` | datetime |  | To date |
| `Updated` | datetime |  | Updated |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `NumberSequenceTable` | [`NumberSequenceTable`](23-sistem.md#numbersequencetable) | matches RecId |
| `PostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | matches RecId |
| `PostingProfile` | [`CustLedger`](#custledger) | matches PostingProfile |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |

## CustInterestTrans

Interest note lines

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `AdjustmentStatus`, `CalcFrom`, `InterestCalculate`, `LastAdjustmentInvoice`, `WriteOffAmount`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CurrencyCode` | nvarchar |  | Currency code |
| `CustInvoiceLineIdRef` | bigint |  | Customer invoice line ID reference |
| `CustTransId` | bigint |  | Customer transaction ID |
| `DueDate` | datetime |  | Due date |
| `GeneralJournalEntry` | bigint |  | General journal entry |
| `InterestAmount` | numeric |  | Interest amount |
| `InterestDays` | int |  | Interest days |
| `InterestNote` | nvarchar |  | Interest note |
| `InterestPercent` | numeric |  | Interest percentage |
| `Invoice` | nvarchar |  | Invoice |
| `InvoiceAmount` | numeric |  | Invoice amount |
| `LineNum` | numeric |  | Line number |
| `Notes` | nvarchar |  | Notes |
| `RemainAmount` | numeric |  | Remaining amount |
| `TransDate` | datetime |  | Transaction date |
| `Txt` | nvarchar |  | Description text |
| `Voucher` | nvarchar |  | Voucher number |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `GeneralJournalEntry` | [`GeneralJournalEntry`](01-genel-muhasebe.md#generaljournalentry) | matches RecId |

## CustBillOfExchangeJour

Bills of exchange receivable

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ApprovalDate` | datetime |  | Approval date |
| `BillOfExchangeId` | nvarchar |  | Bill of exchange ID |
| `BillOfExchangeSeqNum` | int |  | Bill of exchange sequence number |
| `CustAccount` | nvarchar |  | Customer account |
| `DocumentDate` | datetime |  | Document date |
| `DocumentNum` | nvarchar |  | Document number |
| `DueDate` | datetime |  | Due date |
| `LedgerJournalTransRecId` | bigint |  | Ledger journal transaction record reference |
| `Open` | int |  | Open |
| `RemittanceDate` | datetime |  | Remittance date |
| `Status` | int |  | Status |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CustAccount` | [`CustTable`](#custtable) | matches AccountNum |

## CustBillOfExchangeTrans

Transactions of bills of exchange

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ProtestReason`, `RemittedToBankAccountId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AmountCur` | numeric |  | Amount in transaction currency |
| `BankRemittanceType` | int |  | Bank remittance type |
| `BillOfExchangeId` | nvarchar |  | Bill of exchange ID |
| `CurrencyCode` | nvarchar |  | Currency code |
| `CustAccount` | nvarchar |  | Customer account |
| `DueDate` | datetime |  | Due date |
| `SeqNum` | int |  | Sequence number |
| `Status` | int |  | Status |
| `TransDate` | datetime |  | Transaction date |
| `Voucher` | nvarchar |  | Voucher number |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `CustAccount` | [`CustTable`](#custtable) | matches AccountNum |

## CustDirectDebitMandate

Direct debit mandates

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `BankSubmissionDaysFirst`, `BankSubmissionDaysRecurring`, `CustomerAddress`, `ExpectedUsageCount`, `IsFirst`, `MandatePaymentType`, `MandateScheme`, `PreviousIBAN`, `SignatureLocation`, `UsageCount`, `LastLogNum`, `CreditorBankAccount`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BankAccount` | nvarchar |  | Bank account |
| `CancellationDate` | datetime |  | Cancellation date |
| `CustAccount` | nvarchar |  | Customer account |
| `ExpirationDate` | datetime |  | Expiration date |
| `MandateReference` | nvarchar |  | Mandate reference |
| `PrenotificationDaysFirst` | int |  | Prenotification days first |
| `PrenotificationDaysRecurring` | int |  | Prenotification days recurring |
| `SignatureDate` | datetime |  | Signature date |
| `Status` | int |  | Status |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CustAccount` | [`CustTable`](#custtable) | matches AccountNum |

## CustDispute

Customer disputes

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `CustTrans`, `TransactionBalance`, `IsAutomaticUpdate`, `LastPayment`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ReasonTableRef` | bigint |  | Reason table reference |
| `Status` | int |  | Status |
| `StatusChangedDate` | datetime |  | Status change date |
| `FollowUpDate` | datetime |  | Follow up date |
| `AmountCur` | numeric |  | Amount in transaction currency |
| `TransactionCurrency` | nvarchar |  | Transaction currency |
| `Note` | nvarchar |  | Note |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ReasonTableRef` | [`ReasonTableRef`](01-genel-muhasebe.md#reasontableref) | matches RecId |

## CustStatisticsGroup

Customer statistics groups

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `CustStatisticsGroup`, `StatGroupName`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## CustVendExternalItem

Item numbers used by customers and vendors

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ABCCategory`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CustVendRelation` | nvarchar |  | Customer vendor relation |
| `Description` | nvarchar |  | Description |
| `ExternalItemId` | nvarchar |  | External item ID |
| `ExternalItemTxt` | nvarchar |  | External item description |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `ItemId` | nvarchar |  | Item number |
| `ModuleType` | int |  | Module type |
| `SHA256Hash` | nvarchar |  | SHA-256 hash used to find the record quickly |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |

## CustVendItemGroup

External item number groups

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GroupId` | nvarchar |  | Group ID |
| `Module` | int |  | Module |
| `Name` | nvarchar |  | Name |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## CustParameters

Accounts receivable parameters

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `AccountConsumption`, `AccountPositions`, `AccountRevenue`, `AdjustmentDateToUse`, `B2BSchemeBankSubmissionDaysFirst`, `B2BSchemeBankSubmissionDaysRecurring`, `BillsJournalsValidations`, `CancelPaymentReasonReq`, `CollectionLetterCodeUpdate`, `CollectionLetterIgnoreCreditTransactionCodes`, `CollectionLetterGenerationLevel`, `CollectionsExcludeDisputedTransactions`, `CollectionsGeneralSysEmailId`, `CollectionsOMTeam`, `CollectionsSalespersonSysEmailId`, `CollectionsStatementSysEmailId`, `CollectionsStatRepInterval`, `CollectionsWriteOffLedgerJournalName`, `CollectionsWriteOffReasonTable`, `CollectionsWriteOffSeparateSalesTax`, `Cor1SchemeBankSubmissionDaysFirst`, `Cor1SchemeBankSubmissionDaysRecurring`, `CoreSchemeBankSubmissionDaysFirst`, `CoreSchemeBankSubmissionDaysRecurring`, `CreditCardCostCenterDimensionAttribute`, `CreditCardEstShippingChargeMax`, `CreditCardEstShippingChargeType`, `CreditCardEstShippingChargeValue`, `CreditCardNotes`, `CreditCardPostingAccountType`, `CreditCardPostingBankTransactionType`, `CreditCardPostingLedgerDimension`, `CreditCardPreapprovalLastNoOfDays`, `CreditCardPreAuthorization`, `CreditLimitCheckFreeInvoice`, `CreditLimitCheckSales`, `CreditNoteReasonReq`, `CustInterestCalc`, `CustNameFromVATNum`, `DefaultCust`, `EnableProject`, `InvoiceLinePriority`, `InvoiceReferenceNumberSequenceTable`, `MandateDefaultExpirationMonths`, `MarkOpenInvoiceLine`, `MaximumWaiveDays`, `MCRDefaultDimensionHierarchy`, `MinimumWaiveDays`, `MinRefund`, `PackagingWeightOnInvoice`, `PKWiUCodeRequirement`, `PostingProfileBills`, `PostingProfileBillsEndorsed`, `PostingProfileBillsProtested`, `PostingProfileBillsRemitCollection`, `PostingProfileBillsRemitDiscount`, `ProjLedgerAllowEdit`, `ProrationType`, `ReturnOrdersReasonReq`, `RTax25BadDebtReserveLedgerDimension`, `RTax25ProfitTable`, `RTax25ReceiptPct`, `RTax25UnrealisedExpenseLedgerDimension`, `SalesCycle`, `SpanBillingCodeAcrossInvoices`, `TAMDeductionRequireFullSettle`, `TAMDeductionType`, `TAMRebatePosting`, `TransReversalReasonReq`, `UsePriorityOnAutoSettlement`, `UseSettlementPriority`, `FreeTextInvoiceTimezonePreference`, `EnableReturnPostingProfiles`, `CustAgingSnapshotBatchLimit`, `CustTableChangeProposalIsEnabled`, `CustTableChangeProposalDataEntityBehavior`, `DefaultFilterForCustomerTransactions`, `SalesBookFormatMappingID`, `SalesBookAdditionalListFormatMappingID`, `RTax25DebtModel`, `RTax25DebtModelTax`, `EnableSingleLineTaxAdjustment`, `SuppressDepreciationOfPaymentSection`, `CheckForOverlapsAndGaps`, `CustCollectionManagerEnablePerfImprove`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PostingProfile` | nvarchar |  | Posting profile |
| `InvoicePeriod` | nvarchar |  | Invoice period |
| `AccountDisc` | int |  | Account discount |
| `AutomaticTotalDiscount` | int |  | Automatic total discount |
| `AutoSettle` | int |  | Auto settle |
| `BankCustPaymIdTable` | bigint |  | Customer payment ID setup |
| `BudgetSettle` | nvarchar |  | Budget settle |
| `CashDisc` | int |  | Cash discount |
| `CashDiscForCreditNote` | int |  | Cash discount for credit note |
| `CashDiscForPartialPaym` | int |  | Cash discount for partial payment |
| `CashDiscVAT` | int |  | Cash discount VAT |
| `ClearingLedgerDimension` | bigint |  | Clearing account |
| `CreditError` | int |  | Credit error |
| `CreditInvoicingReport` | int |  | Credit invoicing report |
| `CreditLineError` | int |  | Credit line error |
| `CreditMaxCheck` | int |  | Credit max check |
| `DoPrintTransportationDocument` | int |  | Do print transportation document |
| `Due2Payment` | nvarchar |  | Due 2 payment |
| `DueToTransDate` | int |  | Due to transaction date |
| `Invoice2Due` | nvarchar |  | Invoice 2 due |
| `Key` | int |  | Key |
| `MandatoryInvoiceVATNum` | int |  | Mandatory invoice VAT number |
| `MandatoryItemTaxGroup` | int |  | Mandatory item tax group |
| `MandatoryTaxGroup` | int |  | Mandatory tax group |
| `MandatoryVATNum` | int |  | Mandatory VAT number |
| `MatchedPackingSlipsInquiry` | int |  | Matched packing slips inquiry |
| `MaxMSTDiff` | numeric |  | Max (company currency) diff |
| `MaxMSTOverUnder` | numeric |  | Max (company currency) over under |
| `MixedPayment` | int |  | Mixed payment |
| `PrenotificationDaysFirst` | int |  | Prenotification days first |
| `PrenotificationDaysRecurring` | int |  | Prenotification days recurring |
| `PrepaymentPostingProfile` | nvarchar |  | Prepayment posting profile |
| `TaxOnPrepayment` | int |  | Tax on prepayment |
| `UseFiscalInvoiceAccount` | int |  | Use the fiscal invoice account |
| `MCREnablePriceDetails` | int |  | Enable price details |
| `EnableCancelPostingProfiles` | int |  | Enable cancel posting profiles |
| `EditCashDiscountsWhenDueDateChanged` | int |  | Edit cash discounts when due date changed |
| `SettlementWriteOffEnabled` | int |  | Settlement write off enabled |
| `SettlementWriteOffLedgerDimension` | bigint |  | Settlement write off account |
| `SettlementWriteOffReasonCode` | nvarchar |  | Settlement write off reason code |
| `SettlementWriteOffJournalName` | nvarchar |  | Settlement write off journal name |
| `BypassValidationOfAccountingDistributions` | int |  | Bypass validation of accounting distributions |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PostingProfile` | [`CustLedger`](#custledger) | matches PostingProfile |

## CustBillingCode

Billing codes for free text invoices

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BillingCode` | nvarchar |  | Billing code |
| `Description` | nvarchar |  | Description |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## CustWriteOffFinancialReasonsSetup

Write-off reasons

> Shared by all companies; there is no `DataAreaId` column.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Company` | nvarchar |  | Company |
| `Reason` | nvarchar |  | Reason |
| `Description` | nvarchar |  | Description |
| `IsDefault` | int |  | Is default? |
| `WriteOffLedgerDimension` | bigint |  | Write off account |
| `RecId` | bigint |  | Record ID (primary key) |

## CredManCreditLimitCustGroup

Credit management customer credit groups

> Shared by all companies; there is no `DataAreaId` column.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CreditLimitId` | nvarchar |  | Credit limit ID |
| `CreditMax` | numeric |  | Credit max |
| `CurrencyCode` | nvarchar |  | Currency code |
| `Description` | nvarchar |  | Description |
| `ExpiryDate` | datetime |  | Expiry date |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |

## CredManCustRiskScore

Customer risk scores

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `RiskScoreGroupId`, `NumericValue`, `IsNumericValue`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CustAccount` | nvarchar |  | Customer account |
| `Value` | nvarchar |  | Value |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CustAccount` | [`CustTable`](#custtable) | matches AccountNum |

## CredManAccountStatusTable

Credit management account statuses

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `CustAccountStatusDescription`, `CustAccountStatusId`, `CustBlocked`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## CredManCreditLimitAdjTable

Credit limit adjustment header

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `AdjustmentType` | int |  | Adjustment type |
| `JournalId` | nvarchar |  | Journal ID |
| `Posted` | int |  | Posted |
| `PostedDate` | datetime |  | Posted date |
| `Status` | int |  | Status |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## CredManCreditLimitAdjTrans

Credit limit adjustment lines

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `CreditMaxNew`, `CreditLimitAdvanced`, `CustCreditMaxAltNew`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CreditLimitId` | nvarchar |  | Credit limit ID |
| `CreditMax` | numeric |  | Credit max |
| `CustAccount` | nvarchar |  | Customer account |
| `ExpiryDate` | datetime |  | Expiry date |
| `FromDate` | datetime |  | From date |
| `JournalId` | nvarchar |  | Journal ID |
| `LineNum` | numeric |  | Line number |
| `Status` | int |  | Status |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CustAccount` | [`CustTable`](#custtable) | matches AccountNum |

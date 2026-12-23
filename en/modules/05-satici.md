# Accounts Payable

[← Home](../README.md) · [Türkçe](../../moduller/05-satici.md) · 37 tables

| Table | Description |
|---|---|
| [`VendTable`](#vendtable) | Vendor master |
| [`VendGroup`](#vendgroup) | Vendor groups |
| [`VendTrans`](#vendtrans) | Vendor transactions |
| [`VendTransOpen`](#vendtransopen) | Open vendor items and due dates |
| [`VendSettlement`](#vendsettlement) | Settlement of vendor transactions |
| [`VendTransCashDisc`](#vendtranscashdisc) | Cash discounts on open vendor items |
| [`VendLedger`](#vendledger) | Vendor posting profiles |
| [`VendLedgerAccounts`](#vendledgeraccounts) | Accounts of a vendor posting profile |
| [`VendInvoiceJour`](#vendinvoicejour) | Vendor invoice header (posted) |
| [`VendInvoiceTrans`](#vendinvoicetrans) | Vendor invoice lines |
| [`VendInvoicePurchLink`](#vendinvoicepurchlink) | Link between invoice and purchase order |
| [`VendInvoiceInfoTable`](#vendinvoiceinfotable) | Pending vendor invoice header |
| [`VendInvoiceInfoLine`](#vendinvoiceinfoline) | Pending vendor invoice lines |
| [`VendInvoiceInfoSubTable`](#vendinvoiceinfosubtable) | Orders linked to a pending invoice |
| [`VendInvoiceMatching`](#vendinvoicematching) | Invoice matching result |
| [`VendInvoiceMatchingLine`](#vendinvoicematchingline) | Invoice matching result lines |
| [`VendInvoicePackingSlipQuantityMatch`](#vendinvoicepackingslipquantitymatch) | Matching of invoice and packing slip quantities |
| [`VendBankAccount`](#vendbankaccount) | Bank accounts of a vendor |
| [`VendDefaultLocation`](#venddefaultlocation) | Default addresses of a vendor |
| [`VendPaymModeTable`](#vendpaymmodetable) | Vendor methods of payment |
| [`VendPaymSched`](#vendpaymsched) | Vendor payment schedules |
| [`VendPaymSchedLine`](#vendpaymschedline) | Lines of a vendor payment schedule |
| [`VendPromissoryNoteJour`](#vendpromissorynotejour) | Promissory notes payable |
| [`VendPromissoryNoteTrans`](#vendpromissorynotetrans) | Transactions of promissory notes |
| [`VendParameters`](#vendparameters) | Accounts payable parameters |
| [`PurchPrepayTable`](#purchprepaytable) | Purchase prepayment definition |
| [`PaymTerm`](#paymterm) | Terms of payment |
| [`CashDisc`](#cashdisc) | Cash discount codes |
| [`PaymSched`](#paymsched) | Payment schedule definitions |
| [`PaymDay`](#paymday) | Payment day definitions |
| [`PaymDayLine`](#paymdayline) | Payment day lines |
| [`MarkupTable`](#markuptable) | Charges codes |
| [`MarkupTrans`](#markuptrans) | Charges added to documents |
| [`MarkupGroup`](#markupgroup) | Charges groups |
| [`MarkupAutoTable`](#markupautotable) | Automatic charges rules |
| [`MarkupAutoLine`](#markupautoline) | Lines of an automatic charges rule |
| [`SpecTrans`](#spectrans) | Items marked for settlement |

## VendTable

Vendor master

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `LvPaymTransCodes`, `SecondTIN`, `Tax1099NameChoice`, `Tax1099RegNum`, `Tax1099Reports`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TaxWithholdGroup` | nvarchar |  | Tax withholding group |
| `ResidenceForeignCountryRegionId` | nvarchar |  | Foreign country of residence |
| `PaymTermId` | nvarchar |  | Payment term ID |
| `LineDisc` | nvarchar |  | Line discount |
| `AccountNum` | nvarchar |  | Account number (customer, vendor or account code) |
| `BankAccount` | nvarchar |  | Bank account |
| `BankCentralBankPurposeCode` | nvarchar |  | Bank central bank purpose code |
| `BankCentralBankPurposeText` | nvarchar |  | Bank central bank purpose text |
| `BidOnly` | int |  | Bid only |
| `BirthPlace` | nvarchar |  | Birth place |
| `Blocked` | int |  | Blocked |
| `BlockedReleaseDate` | datetime |  | Blocked release date |
| `CashDisc` | nvarchar |  | Cash discount |
| `ChangeRequestAllowOverride` | int |  | Change request allow override |
| `ChangeRequestEnabled` | int |  | Change request enabled |
| `ChangeRequestOverride` | int |  | Change request override |
| `CISCompanyRegNum` | nvarchar |  | Construction Industry Scheme company number (United Kingdom) |
| `CISNationalInsuranceNum` | nvarchar |  | Construction Industry Scheme national insurance number (United Kingdom) |
| `CISStatus` | int |  | Construction Industry Scheme status (United Kingdom) |
| `CISUniqueTaxPayerRef` | nvarchar |  | Construction Industry Scheme taxpayer reference (United Kingdom) |
| `CISVerificationDate` | datetime |  | Construction Industry Scheme verification date (United Kingdom) |
| `CISVerificationNum` | nvarchar |  | Construction Industry Scheme verification number (United Kingdom) |
| `ClearingPeriod` | nvarchar |  | Clearing period |
| `CompanyChainId` | nvarchar |  | Company chain ID |
| `CompanyIdSiret` | nvarchar |  | SIRET establishment number (France) |
| `CompanyNAFCode` | bigint |  | Company NAF activity code (France) |
| `ContactPersonId` | nvarchar |  | Contact person ID |
| `CreditMax` | numeric |  | Credit max |
| `CreditRating` | nvarchar |  | Credit rating |
| `Currency` | nvarchar |  | Currency |
| `DBA` | nvarchar |  | Trading name (DBA) |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DefaultInventStatusId` | nvarchar |  | Default inventory status ID |
| `DestinationCodeId` | nvarchar |  | Destination code ID |
| `DisabledOwned` | int |  | Disabled owned (US) |
| `DlvMode` | nvarchar |  | Mode of delivery |
| `DlvTerm` | nvarchar |  | Delivery terms |
| `EndDisc` | nvarchar |  | End discount |
| `EthnicOriginId` | nvarchar |  | Ethnic origin (US) |
| `FactoringAccount` | nvarchar |  | Factoring account |
| `FATCAFilingRequirement` | int |  | FATCA filing requirement (US) |
| `FemaleOwned` | int |  | Female owned (US) |
| `FiscalCode` | nvarchar |  | Fiscal code |
| `ForeignEntityIndicator` | int |  | Foreign entity |
| `FreightZone` | nvarchar |  | Freight zone |
| `HUBZone` | int |  | HUBZone business (US) |
| `InclTax` | int |  | Incl tax |
| `InventLocation` | nvarchar |  | Warehouse |
| `InventSiteId` | nvarchar |  | Site ID |
| `InvoiceAccount` | nvarchar |  | Invoice account (the party being invoiced) |
| `ItemBuyerGroupId` | nvarchar |  | Item buyer group ID |
| `LineOfBusinessId` | nvarchar |  | Line of business ID |
| `LocallyOwned` | int |  | Locally owned (US) |
| `MainContactWorker` | bigint |  | Main contact worker |
| `MarkupGroup` | nvarchar |  | Markup group |
| `MatchingPolicy` | int |  | Matching policy |
| `Memo` | nvarchar |  | Memo |
| `MinorityOwned` | int |  | Minority owned (US) |
| `MultiLineDisc` | nvarchar |  | Multi line discount |
| `NameControl` | nvarchar |  | IRS name control (US) |
| `numberSequenceGroup` | nvarchar |  | Number sequence group |
| `OffsetAccountType` | int |  | Offset account type |
| `OffsetLedgerDimension` | bigint |  | Offset account |
| `OneTimeVendor` | int |  | One time vendor |
| `OrganizationNumber` | nvarchar |  | Organization number |
| `OrgId` | nvarchar |  | Org ID |
| `Party` | bigint |  | Party (person or organization record) |
| `PaymDayId` | nvarchar |  | Payment day ID |
| `PaymId` | nvarchar |  | Payment ID |
| `PaymMode` | nvarchar |  | Payment mode |
| `PaymSched` | nvarchar |  | Payment scheduled |
| `PaymSpec` | nvarchar |  | Payment spec |
| `PriceGroup` | nvarchar |  | Price group |
| `PurchAmountPurchaseOrder` | int |  | Purchase order amount |
| `PurchCalendarId` | nvarchar |  | Purchase calendar ID |
| `PurchPoolId` | nvarchar |  | Purchase pool ID |
| `SegmentId` | nvarchar |  | Segment ID |
| `SmallBusiness` | int |  | Small business |
| `SubsegmentId` | nvarchar |  | Subsegment ID |
| `SuppItemGroupId` | nvarchar |  | Supp item group ID |
| `TAMRebateGroupID` | nvarchar |  | Vendor rebate group |
| `Tax1099Fields` | bigint |  | Box on the 1099 form (US) |
| `TaxGroup` | nvarchar |  | Tax group |
| `TaxIDType` | int |  | Tax ID type |
| `TaxWithholdCalculate` | int |  | Tax withholding calculate |
| `UseCashDisc` | int |  | Use cash discount |
| `VATNum` | nvarchar |  | VAT number |
| `VendExceptionGroup` | bigint |  | Vendor exception group |
| `VendGroup` | nvarchar |  | Vendor group |
| `VendItemGroupId` | nvarchar |  | Vendor item group ID |
| `VendPriceToleranceGroupId` | nvarchar |  | Vendor price tolerance group ID |
| `VeteranOwned` | int |  | Veteran owned (US) |
| `W9` | int |  | W-9 form received (US) |
| `W9Included` | int |  | Check for the W-9 form (US) |
| `YourAccountNum` | nvarchar |  | Your account number |
| `VendVendorCollaborationType` | int |  | Vendor vendor collaboration type |
| `BirthDate` | datetime |  | Birth date |
| `EnterpriseCode` | nvarchar |  | Enterprise code |
| `WorkflowState` | int |  | Workflow state |
| `CXMLOrderEnable` | int |  | Send orders by cXML |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PaymTermId` | [`PaymTerm`](#paymterm) | matches PaymTermId |
| `CashDisc` | [`CashDisc`](#cashdisc) | matches CashDiscCode |
| `ContactPersonId` | [`ContactPerson`](11-crm.md#contactperson) | matches ContactPersonId |
| `Currency` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `DlvMode` | [`DlvMode`](09-satis.md#dlvmode) | matches Code |
| `DlvTerm` | [`DlvTerm`](09-satis.md#dlvterm) | matches Code |
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | matches SiteId |
| `ItemBuyerGroupId` | [`InventBuyerGroup`](13-urun.md#inventbuyergroup) | matches Group |
| `MarkupGroup` | [`MarkupGroup`](#markupgroup) | matches GroupId |
| `OffsetLedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |
| `Party` | [`DirPartyTable`](22-kurulus-adres.md#dirpartytable) | matches RecId |
| `PaymMode` | [`VendPaymModeTable`](#vendpaymmodetable) | matches PaymMode |
| `PaymSched` | [`PaymSched`](#paymsched) | matches Name |
| `PriceGroup` | [`PriceDiscGroup`](10-fiyat.md#pricediscgroup) | matches GroupId |
| `PurchCalendarId` | [`WorkCalendarTable`](16-uretim.md#workcalendartable) | matches CalendarId |
| `PurchPoolId` | [`PurchPool`](12-satinalma.md#purchpool) | matches PurchPoolId |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `VendGroup` | [`VendGroup`](#vendgroup) | matches VendGroup |

## VendGroup

Vendor groups

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ClearingPeriod` | nvarchar |  | Clearing period |
| `Name` | nvarchar |  | Name |
| `PaymTermId` | nvarchar |  | Payment term ID |
| `TaxGroupId` | nvarchar |  | Tax group ID |
| `VendGroup` | nvarchar |  | Vendor group |
| `VendAccountNumSeq` | bigint |  | Vendor number sequence |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PaymTermId` | [`PaymTerm`](#paymterm) | matches PaymTermId |
| `TaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |

## VendTrans

Vendor transactions

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PostingProfile` | nvarchar |  | Posting profile |
| `AccountingEvent` | bigint |  | Accounting event |
| `AccountNum` | nvarchar |  | Account number (customer, vendor or account code) |
| `AmountCur` | numeric |  | Amount in transaction currency |
| `AmountMST` | numeric |  | Amount in company currency |
| `Approved` | int |  | Approved |
| `ApprovedDate` | datetime |  | Approved date |
| `Approver` | bigint |  | Approver |
| `Arrival` | int |  | Arrival |
| `BankCentralBankPurposeCode` | nvarchar |  | Bank central bank purpose code |
| `BankCentralBankPurposeText` | nvarchar |  | Bank central bank purpose text |
| `BankLCImportLine` | bigint |  | Bank LC import line |
| `BankRemittanceFileId` | nvarchar |  | Bank remittance file ID |
| `Cancel` | int |  | Cancel |
| `CashDiscBaseDate` | datetime |  | Cash discount base date |
| `CashDiscCode` | nvarchar |  | Cash discount code |
| `Closed` | datetime |  | Closed (date or flag) |
| `CompanyBankAccountId` | nvarchar |  | Company bank account ID |
| `Correct` | int |  | Correct |
| `CurrencyCode` | nvarchar |  | Currency code |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DocumentDate` | datetime |  | Document date |
| `DocumentNum` | nvarchar |  | Document number |
| `DueDate` | datetime |  | Due date |
| `EUROTriangulation` | int |  | EURO triangulation |
| `ExchAdjustment` | numeric |  | Exchange adjustment |
| `ExchAdjustmentReporting` | numeric |  | Exchange adjustment reporting |
| `ExchRate` | numeric |  | Exchange rate |
| `ExchRateSecond` | numeric |  | Exchange rate second |
| `FixedExchRate` | int |  | Fixed exchange rate |
| `Invoice` | nvarchar |  | Invoice |
| `InvoiceProject` | int |  | Invoice project |
| `InvoiceReleaseDate` | datetime |  | Invoice release date |
| `JournalNum` | nvarchar |  | Journal number |
| `LastExchAdj` | datetime |  | Last exchange adjustment |
| `LastExchAdjRate` | numeric |  | Last exchange adjustment rate |
| `LastExchAdjRateReporting` | numeric |  | Last exchange adjustment rate reporting |
| `LastExchAdjVoucher` | nvarchar |  | Last exchange adjustment voucher |
| `LastSettleAccountNum` | nvarchar |  | Last settle account number |
| `LastSettleCompany` | nvarchar |  | Last settle company |
| `LastSettleDate` | datetime |  | Last settle date |
| `LastSettleVoucher` | nvarchar |  | Last settle voucher |
| `OffsetRecid` | bigint |  | Offset recid |
| `PaymId` | nvarchar |  | Payment ID |
| `PaymMode` | nvarchar |  | Payment mode |
| `PaymReference` | nvarchar |  | Payment reference |
| `PaymSpec` | nvarchar |  | Payment spec |
| `PaymTermId` | nvarchar |  | Payment term ID |
| `PostingChangeVoucher` | nvarchar |  | Posting change voucher |
| `PostingProfileApprove` | nvarchar |  | Posting profile approve |
| `PostingProfileCancel` | nvarchar |  | Posting profile cancel |
| `PostingProfileClose` | nvarchar |  | Posting profile close |
| `PostingProfileReOpen` | nvarchar |  | Posting profile re open |
| `Prepayment` | int |  | Prepayment |
| `PromissoryNoteID` | nvarchar |  | Promissory note ID |
| `PromissoryNoteSeqNum` | int |  | Promissory note sequence number |
| `PromissoryNoteStatus` | int |  | Promissory note status |
| `RBOVendTrans` | int |  | Vendor transaction from a store |
| `ReasonRefRecId` | bigint |  | Reason record reference |
| `ReleaseDateComment` | nvarchar |  | Release date comment |
| `RemittanceAddress` | bigint |  | Remittance address |
| `RemittanceLocation` | bigint |  | Remittance location |
| `ReportingCurrencyAmount` | numeric |  | Reporting currency amount |
| `ReportingCurrencyCrossRate` | numeric |  | Reporting currency cross rate |
| `ReportingExchAdjustmentRealized` | numeric |  | Reporting exchange adjustment realized |
| `ReportingExchAdjustmentUnrealized` | numeric |  | Reporting exchange adjustment unrealized |
| `SettleAmountCur` | numeric |  | Settle amount (transaction currency) |
| `SettleAmountMST` | numeric |  | Settle amount (company currency) |
| `SettleAmountReporting` | numeric |  | Settle amount reporting |
| `Settlement` | int |  | Settlement |
| `SettleTax1099Amount` | numeric |  | 1099 amount of the settlement (US) |
| `SettleTax1099StateAmount` | numeric |  | 1099 state amount of the settlement (US) |
| `Tax1099Amount` | numeric |  | Amount to report on the 1099 form (US) |
| `Tax1099Date` | datetime |  | 1099 date (US) |
| `Tax1099Fields` | bigint |  | Box on the 1099 form (US) |
| `Tax1099Num` | nvarchar |  | 1099 number (US) |
| `Tax1099RecId` | bigint |  | 1099 box definition record (US) |
| `Tax1099State` | nvarchar |  | 1099 state (US) |
| `Tax1099StateAmount` | numeric |  | 1099 state amount (US) |
| `TaxInvoicePurchId` | nvarchar |  | Purchase tax invoice number |
| `ThirdPartyBankAccountId` | nvarchar |  | Third party bank account ID |
| `TransDate` | datetime |  | Transaction date |
| `TransType` | int |  | Transaction type (1 transfer, 2 sales order, 3 purchase order, 4 inventory, 5 production, 6 project, 7 interest, 8 customer, 9 currency revaluation, 12 fixed assets, 13 collection letter, 14 vendor, 15 payment, 16 sales tax, 17 bank) |
| `Txt` | nvarchar |  | Description text |
| `VendExchAdjustmentRealized` | numeric |  | Vendor exchange adjustment realized |
| `VendExchAdjustmentUnrealized` | numeric |  | Vendor exchange adjustment unrealized |
| `VendPaymentGroup` | nvarchar |  | Vendor payment group |
| `Voucher` | nvarchar |  | Voucher number |
| `ReportingCurrencyExchRate` | numeric |  | Reporting currency exchange rate |
| `ReportingCurrencyExchRateSecondary` | numeric |  | Reporting currency exchange rate secondary |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PostingProfile` | [`VendLedger`](#vendledger) | matches PostingProfile |
| `AccountingEvent` | [`AccountingEvent`](01-genel-muhasebe.md#accountingevent) | matches RecId |
| `AccountNum` | [`VendTable`](#vendtable) | matches AccountNum |
| `CashDiscCode` | [`CashDisc`](#cashdisc) | matches CashDiscCode |
| `CompanyBankAccountId` | [`BankAccountTable`](06-banka.md#bankaccounttable) | matches AccountID |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `JournalNum` | [`LedgerJournalTable`](01-genel-muhasebe.md#ledgerjournaltable) | matches JournalNum |
| `PaymMode` | [`VendPaymModeTable`](#vendpaymmodetable) | matches PaymMode |
| `PaymTermId` | [`PaymTerm`](#paymterm) | matches PaymTermId |

## VendTransOpen

Open vendor items and due dates

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `BankDiscNoticeDeadline`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountNum` | nvarchar |  | Account number (customer, vendor or account code) |
| `AmountCur` | numeric |  | Amount in transaction currency |
| `AmountMST` | numeric |  | Amount in company currency |
| `BankLCImportLine` | bigint |  | Bank LC import line |
| `CashDiscDate` | datetime |  | Cash discount date |
| `CashDiscountLedgerDimension` | bigint |  | Cash discount account |
| `DueDate` | datetime |  | Due date |
| `ExchAdjUnrealized` | numeric |  | Exchange adjustment unrealized |
| `ExchAdjUnrealizedReporting` | numeric |  | Exchange adjustment unrealized reporting |
| `LastInterestDateDummy` | datetime |  | Last interest date dummy |
| `PossibleCashDisc` | numeric |  | Possible cash discount |
| `RefRecId` | bigint |  | Record reference |
| `ReportingCurrencyAmount` | numeric |  | Reporting currency amount |
| `Tax1099Amount` | numeric |  | Amount to report on the 1099 form (US) |
| `Tax1099StateAmount` | numeric |  | 1099 state amount (US) |
| `ThirdPartyBankAccountId` | nvarchar |  | Third party bank account ID |
| `TransDate` | datetime |  | Transaction date |
| `UseCashDisc` | int |  | Use cash discount |
| `CovStatus` | int |  | Coverage status |
| `TaxDistribution` | int |  | Tax distribution |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AccountNum` | [`VendTable`](#vendtable) | matches AccountNum |
| `RefRecId` | [`VendTrans`](#vendtrans) | matches RecId |

## VendSettlement

Settlement of vendor transactions

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountNum` | nvarchar |  | Account number (customer, vendor or account code) |
| `CanBeReversed` | int |  | Can be reversed |
| `CashDiscountLedgerDimension` | bigint |  | Cash discount account |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DueDate` | datetime |  | Due date |
| `EUSalesList` | nvarchar |  | EU sales list |
| `ExchAdjustment` | numeric |  | Exchange adjustment |
| `ExchAdjustmentReporting` | numeric |  | Exchange adjustment reporting |
| `LastInterestDateDummy` | datetime |  | Last interest date dummy |
| `OffsetAccountNum` | nvarchar |  | Offset account number |
| `OffsetCompany` | nvarchar |  | Offset company |
| `OffsetRecid` | bigint |  | Offset recid |
| `OffsetTransVoucher` | nvarchar |  | Offset transaction voucher |
| `PennyDiff` | numeric |  | Penny diff |
| `RemittanceAddress` | bigint |  | Remittance address |
| `SettleAmountCur` | numeric |  | Settle amount (transaction currency) |
| `SettleAmountMST` | numeric |  | Settle amount (company currency) |
| `SettleAmountReporting` | numeric |  | Settle amount reporting |
| `SettlementGroup` | bigint |  | Settlement group |
| `SettlementVoucher` | nvarchar |  | Settlement voucher |
| `SettleTax1099Amount` | numeric |  | 1099 amount of the settlement (US) |
| `SettleTax1099StateAmount` | numeric |  | 1099 state amount of the settlement (US) |
| `StatusVoucher` | nvarchar |  | Status of the voucher |
| `ThirdPartyBankAccountId` | nvarchar |  | Third party bank account ID |
| `TransCompany` | nvarchar |  | Transaction company |
| `TransDate` | datetime |  | Transaction date |
| `TransRecId` | bigint |  | Transaction record reference |
| `UtilizedCashDisc` | numeric |  | Utilized cash discount |
| `VendCashDiscDate` | datetime |  | Vendor cash discount date |
| `VendPaymentGroup` | nvarchar |  | Vendor payment group |
| `ClosedDate` | datetime |  | Closed date |
| `TransOpen` | bigint |  | Transaction open |
| `TransType` | int |  | Transaction type |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |

## VendTransCashDisc

Cash discounts on open vendor items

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
| `CashDiscCode` | [`CashDisc`](#cashdisc) | matches CashDiscCode |

## VendLedger

Vendor posting profiles

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Cancel` | int |  | Cancel |
| `Name` | nvarchar |  | Name |
| `PostingProfile` | nvarchar |  | Posting profile |
| `PostingProfileClose` | nvarchar |  | Posting profile close |
| `Settlement` | int |  | Settlement |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## VendLedgerAccounts

Accounts of a vendor posting profile

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `PurchasingLedgerDimension`, `PurchasingOffsetLedgerDimension`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountCode` | int |  | Account code |
| `ClearingLedgerDimension` | bigint |  | Clearing account |
| `Num` | nvarchar |  | Number |
| `PostingProfile` | nvarchar |  | Posting profile |
| `SummaryLedgerDimension` | bigint |  | Summary account |
| `VATPrepaymentsLedgerDimension` | bigint |  | VAT prepayments account |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PostingProfile` | [`VendLedger`](#vendledger) | matches PostingProfile |

## VendInvoiceJour

Vendor invoice header (posted)

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OrderAccount` | nvarchar |  | Order account (the party that ordered) |
| `BankLCImportLine` | bigint |  | Bank LC import line |
| `CashDisc` | numeric |  | Cash discount |
| `CashDiscCode` | nvarchar |  | Cash discount code |
| `CashDiscDate` | datetime |  | Cash discount date |
| `CashDiscPercent` | numeric |  | Cash discount percent |
| `CostLedgerVoucher` | nvarchar |  | Cost ledger voucher |
| `CountryRegionId` | nvarchar |  | Country/region ID |
| `CurrencyCode` | nvarchar |  | Currency code |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DeliveryName` | nvarchar |  | Delivery name |
| `DeliveryPostalAddress` | bigint |  | Delivery postal address |
| `Description` | nvarchar |  | Description |
| `DlvMode` | nvarchar |  | Mode of delivery |
| `DlvTerm` | nvarchar |  | Delivery terms |
| `DocumentDate` | datetime |  | Document date |
| `DocumentNum` | nvarchar |  | Document number |
| `DocumentOrigin` | int |  | Document origin |
| `DueDate` | datetime |  | Due date |
| `EndDisc` | numeric |  | End discount |
| `EndDiscMST` | numeric |  | End discount (company currency) |
| `EnterpriseNumber` | nvarchar |  | Enterprise number |
| `EUSalesList` | nvarchar |  | EU sales list |
| `ExchRate` | numeric |  | Exchange rate |
| `ExchRateSecondary` | numeric |  | Exchange rate secondary |
| `FixedDueDate` | datetime |  | Fixed due date |
| `InclTax` | int |  | Incl tax |
| `InterCompanyCompanyId` | nvarchar |  | Intercompany company ID |
| `InterCompanyLedgerVoucher` | nvarchar |  | Intercompany ledger voucher |
| `InterCompanyPosted` | int |  | Intercompany posted |
| `InterCompanySalesId` | nvarchar |  | Intercompany sales ID |
| `InternalInvoiceId` | nvarchar |  | Internal invoice ID |
| `IntrastatDispatch` | nvarchar |  | Intrastat dispatch number |
| `InvoiceAccount` | nvarchar |  | Invoice account (the party being invoiced) |
| `InvoiceAmount` | numeric |  | Invoice amount |
| `InvoiceAmountMST` | numeric |  | Invoice amount (company currency) |
| `InvoiceDate` | datetime |  | Invoice date |
| `InvoiceId` | nvarchar |  | Invoice ID |
| `InvoiceRoundOff` | numeric |  | Invoice round off |
| `InvoiceType` | int |  | Invoice type |
| `ItemBuyerGroupId` | nvarchar |  | Item buyer group ID |
| `LanguageId` | nvarchar |  | Language ID |
| `LedgerVoucher` | nvarchar |  | Ledger voucher |
| `Listcode` | int |  | EU sales list code |
| `LogisticsElectronicAddress` | bigint |  | Logistics electronic address |
| `numberSequenceGroup` | nvarchar |  | Number sequence group |
| `ParmId` | nvarchar |  | Parm ID |
| `PaymDayId` | nvarchar |  | Payment day ID |
| `Payment` | nvarchar |  | Terms of payment |
| `PaymentSched` | nvarchar |  | Payment scheduled |
| `PaymId` | nvarchar |  | Payment ID |
| `PostingProfile` | nvarchar |  | Posting profile |
| `Prepayment` | int |  | Prepayment |
| `Proforma` | int |  | Proforma |
| `PurchaseType` | int |  | Purchase type |
| `PurchId` | nvarchar |  | Purchase ID |
| `Qty` | numeric |  | Quantity |
| `RemittanceAddress` | bigint |  | Remittance address |
| `ReturnItemNum` | nvarchar |  | Return item number |
| `ReverseChargeAmount` | numeric |  | Reverse charge amount |
| `SalesBalance` | numeric |  | Sales balance |
| `SourceDocumentHeader` | bigint |  | Source document header |
| `SourceDocumentLine` | bigint |  | Source document line |
| `SumLineDisc` | numeric |  | Sum line discount |
| `SumMarkup` | numeric |  | Sum markup |
| `SumMarkupMST` | numeric |  | Sum markup (company currency) |
| `SumTax` | numeric |  | Sum tax |
| `TaxGroup` | nvarchar |  | Tax group |
| `TaxInvoicePurchId` | nvarchar |  | Purchase tax invoice number |
| `TaxPrintOnInvoice` | int |  | Tax print on invoice |
| `TaxRoundOff` | numeric |  | Tax round off |
| `TaxSpecifyByLine` | int |  | Tax specify by line |
| `TransportationDocument` | bigint |  | Transportation document |
| `Triangulation` | int |  | Triangulation |
| `VATNum` | nvarchar |  | VAT number |
| `VendGroup` | nvarchar |  | Vendor group |
| `VendInvoiceGroup` | nvarchar |  | Vendor invoice group |
| `VendorRequestedWorkerEmail` | nvarchar |  | Vendor requested worker email |
| `VendPaymentGroup` | nvarchar |  | Vendor payment group |
| `Volume` | numeric |  | Volume |
| `Weight` | numeric |  | Weight |
| `ReportingCurrencyExchangeRate` | numeric |  | Reporting currency exchange rate |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `OrderAccount` | [`VendTable`](#vendtable) | matches AccountNum |
| `CashDisc` | [`CashDisc`](#cashdisc) | matches CashDiscCode |
| `CashDiscCode` | [`CashDisc`](#cashdisc) | matches CashDiscCode |
| `CountryRegionId` | [`LogisticsAddressCountryRegion`](22-kurulus-adres.md#logisticsaddresscountryregion) | matches CountryRegionId |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | matches RecId |
| `DlvMode` | [`DlvMode`](09-satis.md#dlvmode) | matches Code |
| `DlvTerm` | [`DlvTerm`](09-satis.md#dlvterm) | matches Code |
| `InvoiceAccount` | [`VendTable`](#vendtable) | matches AccountNum |
| `ItemBuyerGroupId` | [`InventBuyerGroup`](13-urun.md#inventbuyergroup) | matches Group |
| `LogisticsElectronicAddress` | [`LogisticsElectronicAddress`](22-kurulus-adres.md#logisticselectronicaddress) | matches RecId |
| `Payment` | [`PaymTerm`](#paymterm) | matches PaymTermId |
| `PaymentSched` | [`PaymSched`](#paymsched) | matches Name |
| `PostingProfile` | [`VendLedger`](#vendledger) | matches PostingProfile |
| `PurchId` | [`PurchTable`](12-satinalma.md#purchtable) | matches PurchId |
| `SourceDocumentHeader` | [`SourceDocumentHeader`](01-genel-muhasebe.md#sourcedocumentheader) | matches RecId |
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | matches RecId |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `VendGroup` | [`VendGroup`](#vendgroup) | matches VendGroup |

## VendInvoiceTrans

Vendor invoice lines

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PurchID` | nvarchar |  | Purchase ID |
| `DestCountryRegionId` | nvarchar |  | Destination country/region ID |
| `AdvanceApplicationId` | bigint |  | Advance application ID |
| `CurrencyCode` | nvarchar |  | Currency code |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DeliveryName` | nvarchar |  | Delivery name |
| `DeliveryPostalAddress` | bigint |  | Delivery postal address |
| `Description` | nvarchar |  | Description |
| `DestCounty` | nvarchar |  | Destination county |
| `DestState` | nvarchar |  | Destination state |
| `DiscAmount` | numeric |  | Discount amount |
| `DiscPercent` | numeric |  | Discount percent |
| `ExternalItemId` | nvarchar |  | External item ID |
| `InterCompanyInventTransId` | nvarchar |  | Intercompany lot ID |
| `InternalInvoiceId` | nvarchar |  | Internal invoice ID |
| `IntrastatDispatchId` | nvarchar |  | Intrastat dispatch number |
| `InventDate` | datetime |  | Inventory date |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `InventQty` | numeric |  | Inventory quantity |
| `InventRefId` | nvarchar |  | Inventory reference ID |
| `InventRefTransId` | nvarchar |  | Reference lot ID |
| `InventRefType` | int |  | Inventory reference type |
| `InventTransId` | nvarchar |  | Lot ID (link to inventory transactions) |
| `InvoiceDate` | datetime |  | Invoice date |
| `InvoiceId` | nvarchar |  | Invoice ID |
| `IsPwp` | int |  | Pay when paid |
| `IntrastatCommodity` | bigint |  | Intrastat commodity code record |
| `ItemId` | nvarchar |  | Item number |
| `LedgerDimension` | bigint |  | Account and dimension combination (LedgerDimension) |
| `LineAmount` | numeric |  | Line amount |
| `LineAmountMST` | numeric |  | Line amount (company currency) |
| `LineAmountTax` | numeric |  | Line amount tax |
| `LineDisc` | numeric |  | Line discount |
| `LineNum` | numeric |  | Line number |
| `LinePercent` | numeric |  | Line percent |
| `LineType` | int |  | Line type |
| `MultiLnDisc` | numeric |  | Multi line discount |
| `MultiLnPercent` | numeric |  | Multi line percent |
| `Name` | nvarchar |  | Name |
| `numberSequenceGroup` | nvarchar |  | Number sequence group |
| `OrigCountryRegionId` | nvarchar |  | Original country/region ID |
| `OrigPurchId` | nvarchar |  | Original purchase ID |
| `OrigStateId` | nvarchar |  | Original state ID |
| `PartDelivery` | int |  | Part delivery |
| `PdsCWQty` | numeric |  | Catch weight quantity |
| `PdsCWQtyPhysical` | numeric |  | Catch weight quantity physical |
| `Port` | nvarchar |  | Port |
| `PriceUnit` | numeric |  | Price unit |
| `ProcurementCategory` | bigint |  | Procurement category |
| `PSAReleaseAmount` | numeric |  | Release amount |
| `PSARetainageAmount` | numeric |  | Retainage amount |
| `PurchaseLineLineNumber` | bigint |  | Purchase line line number |
| `PurchMarkup` | numeric |  | Purchase markup |
| `PurchPrice` | numeric |  | Purchase price |
| `PurchUnit` | nvarchar |  | Purchase unit |
| `Qty` | numeric |  | Quantity |
| `QtyPhysical` | numeric |  | Quantity physical |
| `RBOPackageLineNum` | numeric |  | Package line number |
| `ReadyForPayment` | int |  | Ready for payment |
| `ReasonTableRef` | bigint |  | Reason table reference |
| `RetailPackageId` | nvarchar |  | Retail package ID |
| `SettleTax1099Amount` | numeric |  | 1099 amount of the settlement (US) |
| `SettleTax1099StateAmount` | numeric |  | 1099 state amount of the settlement (US) |
| `SourceDocumentLine` | bigint |  | Source document line |
| `StatProcId` | nvarchar |  | Statistics process ID |
| `StockedProduct` | int |  | Stocked product |
| `Tax1099Amount` | numeric |  | Amount to report on the 1099 form (US) |
| `Tax1099Date` | datetime |  | 1099 date (US) |
| `Tax1099Fields` | bigint |  | Box on the 1099 form (US) |
| `Tax1099Num` | nvarchar |  | 1099 number (US) |
| `Tax1099RecId` | bigint |  | 1099 box definition record (US) |
| `Tax1099State` | nvarchar |  | 1099 state (US) |
| `Tax1099StateAmount` | numeric |  | 1099 state amount (US) |
| `TaxAmount` | numeric |  | Tax amount |
| `TaxAutogenerated` | int |  | Tax generated automatically |
| `TaxGroup` | nvarchar |  | Tax group |
| `TaxItemGroup` | nvarchar |  | Tax item group |
| `TaxWriteCode` | nvarchar |  | Tax write code |
| `TransactionCode` | nvarchar |  | Transaction code |
| `Transport` | nvarchar |  | Transport |
| `Weight` | numeric |  | Weight |
| `ItemCodeId` | nvarchar |  | Item code ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DestCountryRegionId` | [`LogisticsAddressCountryRegion`](22-kurulus-adres.md#logisticsaddresscountryregion) | matches CountryRegionId |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | matches RecId |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |
| `OrigCountryRegionId` | [`LogisticsAddressCountryRegion`](22-kurulus-adres.md#logisticsaddresscountryregion) | matches CountryRegionId |
| `ReasonTableRef` | [`ReasonTableRef`](01-genel-muhasebe.md#reasontableref) | matches RecId |
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | matches RecId |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |

## VendInvoicePurchLink

Link between invoice and purchase order

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `purchId` | nvarchar |  | Purchase ID |
| `internalInvoiceId` | nvarchar |  | Internal invoice ID |
| `invoiceAccount` | nvarchar |  | Invoice account (the party being invoiced) |
| `invoiceDate` | datetime |  | Invoice date |
| `invoiceId` | nvarchar |  | Invoice ID |
| `orderAccount` | nvarchar |  | Order account (the party that ordered) |
| `origPurchId` | nvarchar |  | Original purchase ID |
| `parmId` | nvarchar |  | Parm ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## VendInvoiceInfoTable

Pending vendor invoice header

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ErrorInvalidDistribution`, `VarianceApprover`, `ProcessingAdvanced`, `CreditCorrection`, `PerformFullInvoiceMatching`, `MobileWorkflowStatus`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PostingProfile` | nvarchar |  | Posting profile |
| `OrderAccount` | nvarchar |  | Order account (the party that ordered) |
| `AccountingDistributionTemplate` | bigint |  | Accounting distribution template |
| `AddressRefRecId` | bigint |  | Address record reference |
| `AddressRefTableId` | int |  | Address reference table ID |
| `Approved` | int |  | Approved |
| `Approver` | bigint |  | Approver |
| `BankLCImportLine` | bigint |  | Bank LC import line |
| `BatchAdministration` | int |  | Batch administration |
| `CashDisc` | numeric |  | Cash discount |
| `CashDiscCode` | nvarchar |  | Cash discount code |
| `CashDiscDate` | datetime |  | Cash discount date |
| `CashDiscPercent` | numeric |  | Cash discount percent |
| `CountyOrigDest` | nvarchar |  | County original destination |
| `CurrencyCode` | nvarchar |  | Currency code |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DeliveryName` | nvarchar |  | Delivery name |
| `DeliveryPostalAddress` | bigint |  | Delivery postal address |
| `Description` | nvarchar |  | Description |
| `DocumentDate` | datetime |  | Document date |
| `DocumentNum` | nvarchar |  | Document number |
| `DocumentOrigin` | int |  | Document origin |
| `EndDateTime` | datetime |  | End date time |
| `EndDisc` | numeric |  | End discount |
| `EnterpriseNumber` | nvarchar |  | Enterprise number |
| `EUROTriangulation` | int |  | EURO triangulation |
| `ExchRate` | numeric |  | Exchange rate |
| `ExchRateSecondary` | numeric |  | Exchange rate secondary |
| `FixedDueDate` | datetime |  | Fixed due date |
| `FixedExchRate` | int |  | Fixed exchange rate |
| `Hold` | int |  | Hold |
| `IgnoreCalculatedSalesTax` | int |  | Ignore calculated sales tax |
| `InclTax` | int |  | Incl tax |
| `InventLocationId` | nvarchar |  | Warehouse ID |
| `InventSiteId` | nvarchar |  | Site ID |
| `InvoiceAccount` | nvarchar |  | Invoice account (the party being invoiced) |
| `InvoiceReleaseDate` | datetime |  | Invoice release date |
| `InvoiceRoundOff` | numeric |  | Invoice round off |
| `InvoiceType` | int |  | Invoice type |
| `LastMatchVariance` | int |  | Last match variance |
| `ListCode` | int |  | EU sales list code |
| `Log` | nvarchar |  | Log |
| `LogisticsElectronicAddress` | bigint |  | Logistics electronic address |
| `MarkupGroup` | nvarchar |  | Markup group |
| `MatchStatus` | int |  | Match status |
| `Num` | nvarchar |  | Number |
| `NumberSequenceGroup` | nvarchar |  | Number sequence group |
| `Ordering` | int |  | Ordering |
| `ParmId` | nvarchar |  | Parm ID |
| `ParmJobStatus` | int |  | Parm job status |
| `Payment` | nvarchar |  | Terms of payment |
| `PaymentSched` | nvarchar |  | Payment scheduled |
| `PaymId` | nvarchar |  | Payment ID |
| `PaymMode` | nvarchar |  | Payment mode |
| `PaymSpec` | nvarchar |  | Payment spec |
| `PoolRecId` | bigint |  | Pool record reference |
| `Port` | nvarchar |  | Port |
| `PurchId` | nvarchar |  | Purchase ID |
| `PurchName` | nvarchar |  | Purchase name |
| `ReCalculate` | int |  | Re calculate |
| `ReleaseDateComment` | nvarchar |  | Release date comment |
| `RemittanceLocation` | bigint |  | Remittance location |
| `RequestStatus` | int |  | Request status |
| `SettleVoucher` | int |  | Settle voucher |
| `SourceDocumentHeader` | bigint |  | Source document header |
| `SourceDocumentLine` | bigint |  | Source document line |
| `StartDateTime` | datetime |  | Start date time |
| `StatProcId` | nvarchar |  | Statistics process ID |
| `Storno` | int |  | Storno |
| `TableRefId` | nvarchar |  | Table reference ID |
| `TaxGroup` | nvarchar |  | Tax group |
| `TaxRoundOff` | numeric |  | Tax round off |
| `TransactionCode` | nvarchar |  | Transaction code |
| `TransDate` | datetime |  | Transaction date |
| `Transport` | nvarchar |  | Transport |
| `TransportationDocument` | bigint |  | Transportation document |
| `VarianceApproved` | int |  | Variance approved |
| `VarianceApprovedDateTime` | datetime |  | Variance approved date time |
| `VarianceComment` | nvarchar |  | Variance comment |
| `VATNum` | nvarchar |  | VAT number |
| `VendBankAccountID` | nvarchar |  | Vendor bank account ID |
| `VendInvoiceGroup` | nvarchar |  | Vendor invoice group |
| `VendInvoiceSaveStatus` | int |  | Vendor invoice save status |
| `VendorRequestedWorkerEmail` | nvarchar |  | Vendor requested worker email |
| `VendPaymentGroup` | nvarchar |  | Vendor payment group |
| `ReportingCurrencyExchangeRate` | numeric |  | Reporting currency exchange rate |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PostingProfile` | [`VendLedger`](#vendledger) | matches PostingProfile |
| `CashDisc` | [`CashDisc`](#cashdisc) | matches CashDiscCode |
| `CashDiscCode` | [`CashDisc`](#cashdisc) | matches CashDiscCode |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | matches RecId |
| `InventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | matches InventLocationId |
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | matches SiteId |
| `LogisticsElectronicAddress` | [`LogisticsElectronicAddress`](22-kurulus-adres.md#logisticselectronicaddress) | matches RecId |
| `MarkupGroup` | [`MarkupGroup`](#markupgroup) | matches GroupId |
| `Payment` | [`PaymTerm`](#paymterm) | matches PaymTermId |
| `PaymentSched` | [`PaymSched`](#paymsched) | matches Name |
| `PaymMode` | [`VendPaymModeTable`](#vendpaymmodetable) | matches PaymMode |
| `PurchId` | [`PurchTable`](12-satinalma.md#purchtable) | matches PurchId |
| `SourceDocumentHeader` | [`SourceDocumentHeader`](01-genel-muhasebe.md#sourcedocumentheader) | matches RecId |
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | matches RecId |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |

## VendInvoiceInfoLine

Pending vendor invoice lines

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `PayrollLedgerDimension`, `PDSCalculatedUnitPrice`, `PdsCWRemainAfter`, `PSAIsFinal`, `PSAReleasePercent`, `PSARetainageBalance`, `PSARetainagePercent`, `Tax1099BoxDetail`, `TaxWithholdItemGroupHeadingId`, `InvoiceLineNum`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OrderAccount` | nvarchar |  | Order account (the party that ordered) |
| `AccountingDistributionTemplate` | bigint |  | Accounting distribution template |
| `AdvanceApplicationId` | bigint |  | Advance application ID |
| `AddressRefRecId` | bigint |  | Address record reference |
| `AddressRefTableId` | int |  | Address reference table ID |
| `changedManually` | int |  | Changed manually |
| `closed` | int |  | Closed (date or flag) |
| `CountyOrigDest` | nvarchar |  | County original destination |
| `currencyCode` | nvarchar |  | Currency code |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DeliveryName` | nvarchar |  | Delivery name |
| `DeliveryPostalAddress` | bigint |  | Delivery postal address |
| `Description` | nvarchar |  | Description |
| `DocumentOrigin` | int |  | Document origin |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `InventNow` | numeric |  | Inventory now |
| `InventTransId` | nvarchar |  | Lot ID (link to inventory transactions) |
| `InvoiceAccount` | nvarchar |  | Invoice account (the party being invoiced) |
| `ItemId` | nvarchar |  | Item number |
| `LineAmount` | numeric |  | Line amount |
| `LineDisc` | numeric |  | Line discount |
| `LineNum` | numeric |  | Line number |
| `LinePercent` | numeric |  | Line percent |
| `LineType` | int |  | Line type |
| `MultiLnDisc` | numeric |  | Multi line discount |
| `MultiLnPercent` | numeric |  | Multi line percent |
| `Ordering` | int |  | Ordering |
| `OrigPurchId` | nvarchar |  | Original purchase ID |
| `ParmId` | nvarchar |  | Parm ID |
| `PDSCalculationId` | nvarchar |  | Calculation ID |
| `PdsCWReceiveNow` | numeric |  | Catch weight receive now |
| `PdsCWRemainBefore` | numeric |  | Catch weight remaining before |
| `Port` | nvarchar |  | Port |
| `PriceUnit` | numeric |  | Price unit |
| `ProcurementCategory` | bigint |  | Procurement category |
| `PSAReleaseAmount` | numeric |  | Release amount |
| `PSARetainageAmount` | numeric |  | Retainage amount |
| `PurchaseLineLineNumber` | bigint |  | Purchase line line number |
| `PurchLineRecId` | bigint |  | Purchase line record reference |
| `PurchMarkup` | numeric |  | Purchase markup |
| `PurchPrice` | numeric |  | Purchase price |
| `PurchUnit` | nvarchar |  | Purchase unit |
| `ReasonTableRef` | bigint |  | Reason table reference |
| `ReceiveNow` | numeric |  | Receive now |
| `RemainAfter` | numeric |  | Remaining after |
| `RemainAfterInvent` | numeric |  | Remaining after inventory |
| `RemainBefore` | numeric |  | Remaining before |
| `RemainBeforeInvent` | numeric |  | Remaining before inventory |
| `RemainBeforeInventPhysical` | numeric |  | Remaining before inventory physical |
| `RequestStatus` | int |  | Request status |
| `SourceDocumentLine` | bigint |  | Source document line |
| `StatProcId` | nvarchar |  | Statistics process ID |
| `TableRefId` | nvarchar |  | Table reference ID |
| `Tax1099Amount` | numeric |  | Amount to report on the 1099 form (US) |
| `Tax1099Fields` | bigint |  | Box on the 1099 form (US) |
| `Tax1099State` | nvarchar |  | 1099 state (US) |
| `Tax1099StateAmount` | numeric |  | 1099 state amount (US) |
| `TaxGroup` | nvarchar |  | Tax group |
| `TaxItemGroup` | nvarchar |  | Tax item group |
| `TaxWithholdGroup` | nvarchar |  | Tax withholding group |
| `TransactionCode` | nvarchar |  | Transaction code |
| `Transport` | nvarchar |  | Transport |
| `IntrastatCommodity` | bigint |  | Intrastat commodity code record |
| `OrigCountryRegionId` | nvarchar |  | Original country/region ID |
| `OrigStateId` | nvarchar |  | Original state ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | matches RecId |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `ReasonTableRef` | [`ReasonTableRef`](01-genel-muhasebe.md#reasontableref) | matches RecId |
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | matches RecId |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |
| `OrigCountryRegionId` | [`LogisticsAddressCountryRegion`](22-kurulus-adres.md#logisticsaddresscountryregion) | matches CountryRegionId |

## VendInvoiceInfoSubTable

Orders linked to a pending invoice

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `SourceAccountingEvent`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OrigPurchId` | nvarchar |  | Original purchase ID |
| `ParmId` | nvarchar |  | Parm ID |
| `PurchName` | nvarchar |  | Purchase name |
| `TableRefId` | nvarchar |  | Table reference ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## VendInvoiceMatching

Invoice matching result

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ExpectedBalance`, `ExpectedDocumentAmount`, `ExpectedRoundOff`, `ExpectedSalesTax`, `ExpectedTotalDiscount`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ExpectedMarkup` | numeric |  | Expected markup |
| `ParmId` | nvarchar |  | Parm ID |
| `TableRefId` | nvarchar |  | Table reference ID |
| `TotalPriceTolerancePercentage` | numeric |  | Total price tolerance percentage |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## VendInvoiceMatchingLine

Invoice matching result lines

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ExpectedCurrencyCode`, `ExpectedLineDisc`, `ExpectedLinePercent`, `ExpectedMultiLnDisc`, `ExpectedMultiLnPercent`, `ExpectedPriceUnit`, `ExtendedPriceVarianceAmount`, `ExtendedPriceVarianceAmountMST`, `PriceTolerancePercentage`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ExpectedLineAmount` | numeric |  | Expected line amount |
| `ExpectedMarkup` | numeric |  | Expected markup |
| `ExpectedPrice` | numeric |  | Expected price |
| `ExpectedQty` | numeric |  | Expected quantity |
| `ExtendedPriceToleranceAmount` | numeric |  | Extended price tolerance amount |
| `ExtendedPriceTolerancePercentage` | numeric |  | Extended price tolerance percentage |
| `MatchingPolicy` | int |  | Matching policy |
| `RefRecId` | bigint |  | Record reference |
| `RefTableId` | int |  | Reference table ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## VendInvoicePackingSlipQuantityMatch

Matching of invoice and packing slip quantities

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `InventQuantity`, `InvoiceSourceDocumentLIne`, `PackingSlipSourceDocumentLine`, `PdsCWQuantity`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Quantity` | numeric |  | Quantity |
| `RecId` | bigint |  | Record ID (primary key) |

## VendBankAccount

Bank accounts of a vendor

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ActiveDate`, `BankCIN`, `DirDunsNumber`, `IntermBankAccountId`, `LvDefaultBank`, `VendDuns4Number`, `VendPaymentTextCode`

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
| `BankGroupID` | nvarchar |  | Bank group ID |
| `BankIBAN` | nvarchar |  | Bank IBAN |
| `CellularPhone` | nvarchar |  | Cellular phone |
| `ContactPerson` | nvarchar |  | Contact person |
| `CurrencyCode` | nvarchar |  | Currency code |
| `Email` | nvarchar |  | Email |
| `ExchRate` | numeric |  | Exchange rate |
| `ExchRateRef` | nvarchar |  | Exchange rate reference |
| `ExpiryDate` | datetime |  | Expiry date |
| `Location` | bigint |  | Location |
| `LogisticsLocation` | bigint |  | Logistics location |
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
| `VendAccount` | nvarchar |  | Vendor account |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `LogisticsLocation` | [`LogisticsLocation`](22-kurulus-adres.md#logisticslocation) | matches RecId |
| `VendAccount` | [`VendTable`](#vendtable) | matches AccountNum |

## VendDefaultLocation

Default addresses of a vendor

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountNum` | nvarchar |  | Account number (customer, vendor or account code) |
| `PartyLocationRole` | bigint |  | Party location role |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## VendPaymModeTable

Vendor methods of payment

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `IsabelpaymentReference`, `ERFormatMappingID`, `UseGERConfiguration`, `ERModelMappingTable`, `UseGERConfigurationForReturn`, `ERReturnConfiguration`, `ERReturnConfigurationSecondary`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountType` | int |  | Account type |
| `AllowPaymentCopies` | int |  | Allow payment copies |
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

## VendPaymSched

Vendor payment schedules

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AmountCur` | numeric |  | Amount in transaction currency |
| `Description` | nvarchar |  | Description |
| `ExtRecId` | bigint |  | Ext record reference |
| `ExtTableId` | int |  | Ext table ID |
| `IsDeleted` | int |  | Is deleted? |
| `IsModified` | int |  | Is modified? |
| `LowestAmount` | numeric |  | Lowest amount |
| `Name` | nvarchar |  | Name |
| `Notes` | nvarchar |  | Notes |
| `NumOfPayment` | int |  | Number of payment |
| `PaymSchedBy` | int |  | Payment scheduled by |
| `PeriodUnit` | int |  | Period unit |
| `QtyUnit` | int |  | Quantity unit |
| `TaxDistribution` | int |  | Tax distribution |
| `CopyPreciselyToInvoice` | int |  | Copy precisely to invoice |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## VendPaymSchedLine

Lines of a vendor payment schedule

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `FatherRecID`, `CFMPrepayment`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DiscAmount` | numeric |  | Discount amount |
| `DiscDate` | datetime |  | Discount date |
| `DueAmount` | numeric |  | Due amount |
| `DueDate` | datetime |  | Due date |
| `IsDeleted` | int |  | Is deleted? |
| `IsModified` | int |  | Is modified? |
| `LineNum` | numeric |  | Line number |
| `MCRShipping` | int |  | Shipping |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## VendPromissoryNoteJour

Promissory notes payable

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ApprovalDate` | datetime |  | Approval date |
| `DocumentDate` | datetime |  | Document date |
| `DocumentNum` | nvarchar |  | Document number |
| `DueDate` | datetime |  | Due date |
| `LedgerJournalTransRecId` | bigint |  | Ledger journal transaction record reference |
| `Open` | int |  | Open |
| `PromissoryNoteId` | nvarchar |  | Promissory note ID |
| `PromissoryNoteSeqNum` | int |  | Promissory note sequence number |
| `RemittanceDate` | datetime |  | Remittance date |
| `Status` | int |  | Status |
| `VendAccount` | nvarchar |  | Vendor account |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `VendAccount` | [`VendTable`](#vendtable) | matches AccountNum |

## VendPromissoryNoteTrans

Transactions of promissory notes

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `RemittedtoBankAccountId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AmountCur` | numeric |  | Amount in transaction currency |
| `BankPromissoryNoteNum` | nvarchar |  | Bank promissory note number |
| `CurrencyCode` | nvarchar |  | Currency code |
| `DueDate` | datetime |  | Due date |
| `PromissoryNoteId` | nvarchar |  | Promissory note ID |
| `SeqNum` | int |  | Sequence number |
| `Status` | int |  | Status |
| `TransDate` | datetime |  | Transaction date |
| `VendAccount` | nvarchar |  | Vendor account |
| `Voucher` | nvarchar |  | Voucher number |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `VendAccount` | [`VendTable`](#vendtable) | matches AccountNum |

## VendParameters

Accounts payable parameters

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `MCRRoyaltyJournalName`, `AccountReceipt`, `AdvancePostingProfile`, `CheckInvoice`, `CheckTaxInvoice`, `ConfirmingInvoices`, `CreditNoteSettlementType`, `DefaultVend`, `DisplayExtendedPriceToleranceIcon`, `DisplayMiscChargeToleranceIcon`, `DisplayPriceMatchIcon`, `DisplayTotalPriceMatchIcon`, `KeepSalesTaxAdjustmentsForPO`, `MatchingPolicyAllowOverride`, `MCRBrokerDifferentialJournal`, `MCRBrokerExpenseJournal`, `MCRBrokerManualJourPost`, `MCRProcurementCategory`, `MCRRoyaltyLedgerDimension`, `MCRRoyaltyOffsetLedgerDimension`, `MCRStartingDayOfWeekPeriod`, `MiscChargeTolerancePercentage`, `NotesJournalsValidations`, `PolicyViolationAction`, `PostChargeAccount`, `PostingProfileInvoiceRemit`, `PostingProfileNotes`, `PostingProfileRemitNotes`, `PostInvoiceMatchDiscrepancies`, `RTax25ProfitTable`, `RTax25UnrealisedRevenueLedgerDimension`, `UseDocumentDate`, `UseExtendedPriceMatching`, `UseInvoiceMatching`, `UseMiscChargeMatching`, `UseTotalPriceMatching`, `VendDiscountOffsetMethod_psn`, `VendInvoiceDefaultGroupType`, `VendInvoiceDocDate`, `VendInvoiceGroupingEnable`, `VendInvoiceInternalDefaultGroup`, `VendInvoicePolicy`, `VendInvoiceWebServiceDefaultGroup`, `VendNameFromVATNum`, `VendPaymentGroupingEnable`, `VendTaxRegisterApproval`, `W9Validation`, `MCRBrokerProcurementCategory`, `AutomaticHeaderMatching`, `PurchPrepayApplicationPolicy`, `CalculateInvoiceTotal`, `VendTableChangeProposalIsEnabled`, `ChangeProposalDataEntityBehavior`, `EnableElectronicPaymentNumber`, `DefaultFilterForVendorTransactions`, `PurchBookFormatMappingID`, `PurchBookAdditionalListFormatMappingID`, `VendInvoiceInUseRecoverEnable`, `MaxInvoicesPerBatch`, `MaxWaitTimeForInvoiceScheduledStatus_Hours`, `PollingInterval_Minutes`, `PreventDuplicateTaxId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `InvoicePeriod` | nvarchar |  | Invoice period |
| `PostingProfile` | nvarchar |  | Posting profile |
| `AccountDisc` | int |  | Account discount |
| `AutoSettle` | int |  | Auto settle |
| `BudgetSettle` | nvarchar |  | Budget settle |
| `CashDisc` | int |  | Cash discount |
| `CashDiscForCreditNote` | int |  | Cash discount for credit note |
| `CashDiscForPartialPaym` | int |  | Cash discount for partial payment |
| `CashDiscVAT` | int |  | Cash discount VAT |
| `ClearingLedgerDimension` | bigint |  | Clearing account |
| `CreditError` | int |  | Credit error |
| `CreditInvoicingReport` | int |  | Credit invoicing report |
| `CreditMaxCheck` | int |  | Credit max check |
| `DoPrintTransportationDocument` | int |  | Do print transportation document |
| `Due2Payment` | nvarchar |  | Due 2 payment |
| `DueToTransDate` | int |  | Due to transaction date |
| `ExtendedPriceToleranceAmount` | numeric |  | Extended price tolerance amount |
| `ExtendedPriceTolerancePercentage` | numeric |  | Extended price tolerance percentage |
| `IntracomVAT` | int |  | Intracom VAT |
| `Invoice2Due` | nvarchar |  | Invoice 2 due |
| `Key` | int |  | Key |
| `MandatoryInvoiceVATNum` | int |  | Mandatory invoice VAT number |
| `MandatoryTaxGroup` | int |  | Mandatory tax group |
| `MandatoryVATNum` | int |  | Mandatory VAT number |
| `MatchedPackingSlipsInquiry` | int |  | Matched packing slips inquiry |
| `MatchingPolicy` | int |  | Matching policy |
| `MaxMSTDiff` | numeric |  | Max (company currency) diff |
| `MaxMSTOverUnder` | numeric |  | Max (company currency) over under |
| `MixedPayment` | int |  | Mixed payment |
| `PostPackingSlip` | int |  | Post packing slip |
| `PrepaymentPostingProfile` | nvarchar |  | Prepayment posting profile |
| `TaxOnPrepayment` | int |  | Tax on prepayment |
| `TotalPriceTolerancePercentage` | numeric |  | Total price tolerance percentage |
| `UseFiscalInvoiceAccount` | int |  | Use the fiscal invoice account |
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
| `PostingProfile` | [`VendLedger`](#vendledger) | matches PostingProfile |

## PurchPrepayTable

Purchase prepayment definition

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `PrepayApplicationRemaining`, `PrepayCategoryId`, `PurchTable`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Currency` | nvarchar |  | Currency |
| `Description` | nvarchar |  | Description |
| `IsDeleted` | int |  | Is deleted? |
| `IsModified` | int |  | Is modified? |
| `PrepayAvailable` | numeric |  | Available prepayment |
| `PrepayLimit` | numeric |  | Prepayment limit |
| `Type` | int |  | Type |
| `Value` | numeric |  | Value |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Currency` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |

## PaymTerm

Terms of payment

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AdditionalMonths` | int |  | Additional months |
| `Cash` | int |  | Is it a cash payment? |
| `CashLedgerDimension` | bigint |  | Cash account |
| `CreditCardCreditCheck` | int |  | Credit card credit check |
| `CreditCardPaymentType` | int |  | Credit card payment type |
| `CustomerUpdateDueDate` | int |  | Update the customer due date |
| `CutOffDay` | int |  | Cut off day |
| `Description` | nvarchar |  | Description |
| `NumOfDays` | int |  | Number of days |
| `NumOfMonths` | int |  | Number of months |
| `PaymDayId` | nvarchar |  | Payment day ID |
| `PaymMethod` | int |  | Payment method |
| `PaymSched` | nvarchar |  | Payment scheduled |
| `PaymTermId` | nvarchar |  | Payment term ID |
| `PostOffsettingAR` | int |  | Post the offset to accounts receivable |
| `ShipCarrierAncillaryCharge` | int |  | Carrier ancillary charge |
| `ShipCarrierCertifiedCheck` | int |  | Certified check required by the carrier |
| `VendorUpdateDueDate` | int |  | Update the vendor due date |
| `CFMPaymentRequestTypePayment` | bigint |  | Payment request type: payment |
| `CFMPaymentRequestTypePrepayment` | bigint |  | Payment request type: prepayment |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PaymSched` | [`PaymSched`](#paymsched) | matches Name |

## CashDisc

Cash discount codes

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `DiscMethod`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CashDiscCode` | nvarchar |  | Cash discount code |
| `CashDiscCodeNext` | nvarchar |  | Next cash discount code |
| `Description` | nvarchar |  | Description |
| `NumOfDays` | int |  | Number of days |
| `NumOfMonths` | int |  | Number of months |
| `PaidLedgerDimension` | bigint |  | Account for discounts given |
| `Percent` | numeric |  | Percentage |
| `ReceivedLedgerDimension` | bigint |  | Account for discounts received |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## PaymSched

Payment schedule definitions

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `MCRFlexiblePlan`, `MCRMaxNumInstallments`, `MCRMaxOrderValue`, `MCRMinNumInstallments`, `MCRMinOrderValue`, `MCRMiscChargeDist`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AmountCur` | numeric |  | Amount in transaction currency |
| `Description` | nvarchar |  | Description |
| `LowestAmount` | numeric |  | Lowest amount |
| `Name` | nvarchar |  | Name |
| `Notes` | nvarchar |  | Notes |
| `NumOfPayment` | int |  | Number of payment |
| `PaymBy` | int |  | Installment split method |
| `PeriodUnit` | int |  | Period unit |
| `QtyUnit` | int |  | Quantity unit |
| `TaxDistribution` | int |  | Tax distribution |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## PaymDay

Payment day definitions

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `PaymDayId` | nvarchar |  | Payment day ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## PaymDayLine

Payment day lines

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `WeekMonth`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `MonthDay` | int |  | Day of month |
| `PaymDayId` | nvarchar |  | Payment day ID |
| `WeekDay` | int |  | Day of week |
| `LineNumber` | numeric |  | Line number |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## MarkupTable

Charges codes

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `CustPosting`, `MCRProRate`, `UseInMatching`, `VendPosting`, `IncludeIntoIntrastatInvoiceValue`, `IncludeIntoIntrastatStatisticalValue`, `IsShipping`, `Refundable`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CustomerLedgerDimension` | bigint |  | Customer side account |
| `CustType` | int |  | Customer side type |
| `MarkupCode` | nvarchar |  | Markup code |
| `MaxAmount` | numeric |  | Maximum amount |
| `MCRBrokerContractFee` | int |  | Broker contract fee |
| `ModuleType` | int |  | Module type |
| `TaxItemGroup` | nvarchar |  | Tax item group |
| `Txt` | nvarchar |  | Description text |
| `VendorLedgerDimension` | bigint |  | Vendor side account |
| `VendType` | int |  | Vendor side type |
| `TaxRateType` | bigint |  | Tax rate type |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |

## MarkupTrans

Charges added to documents

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `CorrectedMarkupTrans`, `InterCompanyInvoiceId`, `InterCompanyMarkupUseValue`, `InterCompanyMarkupValue`, `InterCompanyRefRecId`, `IsAutoCharge`, `IsTieredCharge`, `MCRCouponMarkup`, `MCRInstallmentEligible`, `MCRMarkupTransCreatedBy`, `MCRMiscChargeOverride`, `MCROriginalMiscChargeValue`, `MCRRetailInfocodeId`, `MCRSavedRecID`, `MCRSavedTableID`, `OrigRecId`, `OrigTableId`, `MarkupAutoTableRecId`, `RetailShippingPromotionDiscount`, `IsAdvancedLineProrated`, `IsOverriddenProratedLine`, `MarkupAutoLineRecId`, `IsOverriddenLine`, `PreviousValue`, `PreviousOverriddenFieldValue`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CalculatedAmount` | numeric |  | Calculation amount |
| `CurrencyCode` | nvarchar |  | Currency code |
| `CustInvoiceLineIdRef` | bigint |  | Customer invoice line ID reference |
| `CustInvoiceLineTemplate` | bigint |  | Customer invoice line template |
| `DocumentStatus` | int |  | Document status |
| `FromAmount` | numeric |  | From amount |
| `InterCompanyCompanyId` | nvarchar |  | Intercompany company ID |
| `InterCompanySkipUpdate` | int |  | Intercompany skip update |
| `IsDeleted` | int |  | Is deleted? |
| `IsModified` | int |  | Is modified? |
| `Keep` | int |  | Keep |
| `LineNum` | numeric |  | Line number |
| `MarkupCategory` | int |  | Markup category |
| `MarkupCode` | nvarchar |  | Markup code |
| `MCRBrokerContractFee` | int |  | Broker contract fee |
| `MCRReasonCode` | nvarchar |  | Reason code |
| `ModuleCategory` | int |  | Module category |
| `ModuleType` | int |  | Module type |
| `Posted` | numeric |  | Posted |
| `SourceDocumentLine` | bigint |  | Source document line |
| `TaxAmount` | numeric |  | Tax amount |
| `TaxAutogenerated` | int |  | Tax generated automatically |
| `TaxGroup` | nvarchar |  | Tax group |
| `TaxItemGroup` | nvarchar |  | Tax item group |
| `TaxWriteCode` | nvarchar |  | Tax write code |
| `ToAmount` | numeric |  | To amount |
| `TransDate` | datetime |  | Transaction date |
| `TransRecId` | bigint |  | Transaction record reference |
| `TransTableId` | int |  | Transaction table ID |
| `Txt` | nvarchar |  | Description text |
| `Value` | numeric |  | Value |
| `Voucher` | nvarchar |  | Voucher number |
| `TaxExemptPriceInclusiveOriginalPrice` | numeric |  | Tax exempt price inclusive original price |
| `TaxExemptPriceInclusiveReductionAmount` | numeric |  | Tax exempt price inclusive reduction amount |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | matches RecId |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |

## MarkupGroup

Charges groups

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GroupId` | nvarchar |  | Group ID |
| `Module` | int |  | Module |
| `Txt` | nvarchar |  | Description text |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## MarkupAutoTable

Automatic charges rules

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `DlvModeCode`, `DlvModeRelation`, `MarkupReturn`, `ReturnRelation`, `RetailConcessionFeeLegacy`, `RetailConcessionFee`, `RetailAdvancedChargesDeliveryProrate`, `RetailChannelCode`, `RetailChannelRelation`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountCode` | int |  | Account code |
| `AccountRelation` | nvarchar |  | Account relation |
| `ItemCode` | int |  | Item code |
| `ItemRelation` | nvarchar |  | Item relation |
| `ModuleCategory` | int |  | Module category |
| `ModuleType` | int |  | Module type |
| `SHA256Hash` | nvarchar |  | SHA-256 hash used to find the record quickly |
| `Description` | nvarchar |  | Description |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## MarkupAutoLine

Lines of an automatic charges rule

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `MarkupCurrencyCode`, `MCRReturnMarkup`, `TableRecId`, `TableTableId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CurrencyCode` | nvarchar |  | Currency code |
| `FromAmount` | numeric |  | From amount |
| `Keep` | int |  | Keep |
| `LineNum` | numeric |  | Line number |
| `MarkupCategory` | int |  | Markup category |
| `MarkupCode` | nvarchar |  | Markup code |
| `ModuleCategory` | int |  | Module category |
| `ModuleType` | int |  | Module type |
| `TaxGroup` | nvarchar |  | Tax group |
| `TaxItemGroup` | nvarchar |  | Tax item group |
| `ToAmount` | numeric |  | To amount |
| `Txt` | nvarchar |  | Description text |
| `Value` | numeric |  | Value |
| `InventSiteId` | nvarchar |  | Site ID |
| `InventLocationId` | nvarchar |  | Warehouse ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | matches SiteId |
| `InventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | matches InventLocationId |

## SpecTrans

Items marked for settlement

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `CashDiscToTake`, `CrossRate`, `FullSettlement`, `SelectedDateUsedToCalcCashDisc`, `SpecCompany`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Balance01` | numeric |  | Amount to settle |
| `Code` | nvarchar |  | Code |
| `ErrorCodePayment` | nvarchar |  | Error code payment |
| `Payment` | int |  | Terms of payment |
| `PaymentStatus` | int |  | Payment status |
| `RefCompany` | nvarchar |  | Reference company |
| `RefRecId` | bigint |  | Record reference |
| `RefTableId` | int |  | Reference table ID |
| `SpecRecId` | bigint |  | Selected transaction record |
| `SpecTableId` | int |  | Selected transaction table |
| `RecId` | bigint |  | Record ID (primary key) |

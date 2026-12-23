# Retail and Commerce

[← Home](../README.md) · [Türkçe](../../moduller/21-perakende.md) · 32 tables

| Table | Description |
|---|---|
| [`RetailTransactionTable`](#retailtransactiontable) | Store transaction header |
| [`RetailTransactionSalesTrans`](#retailtransactionsalestrans) | Item lines of a store transaction |
| [`RetailTransactionPaymentTrans`](#retailtransactionpaymenttrans) | Payments of a store transaction |
| [`RetailTransactionDiscountTrans`](#retailtransactiondiscounttrans) | Discounts of a store transaction |
| [`RetailTransactionTaxTrans`](#retailtransactiontaxtrans) | Taxes of a store transaction |
| [`RetailTransactionIncomeExpenseTrans`](#retailtransactionincomeexpensetrans) | Store income and expense transactions |
| [`RetailTransactionTenderDeclarationTrans`](#retailtransactiontenderdeclarationtrans) | Tender declarations |
| [`RetailTransactionBankedTenderTrans`](#retailtransactionbankedtendertrans) | Tenders sent to the bank |
| [`RetailTransactionLoyaltyRewardPointTrans`](#retailtransactionloyaltyrewardpointtrans) | Loyalty points earned or used in a transaction |
| [`RetailStatementTable`](#retailstatementtable) | Store statement |
| [`RetailStatementTrans`](#retailstatementtrans) | Store statement transactions |
| [`RetailStoreTable`](#retailstoretable) | Stores |
| [`RetailChannelTable`](#retailchanneltable) | Commerce channels |
| [`RetailTerminalTable`](#retailterminaltable) | Registers (POS terminals) |
| [`RetailStaffTable`](#retailstafftable) | Store staff |
| [`RetailStoreTenderTypeTable`](#retailstoretendertypetable) | Payment methods of a store |
| [`RetailTenderTypeTable`](#retailtendertypetable) | Payment methods |
| [`RetailPeriodicDiscount`](#retailperiodicdiscount) | Discounts and promotions |
| [`RetailPeriodicDiscountLine`](#retailperiodicdiscountline) | Products in a discount |
| [`RetailGiftCardTable`](#retailgiftcardtable) | Gift cards |
| [`RetailGiftCardTransactions`](#retailgiftcardtransactions) | Gift card transactions |
| [`RetailLoyaltyCard`](#retailloyaltycard) | Loyalty cards |
| [`RetailLoyaltyScheme`](#retailloyaltyscheme) | Loyalty schemes |
| [`RetailLoyaltyCardRewardPointTrans`](#retailloyaltycardrewardpointtrans) | Loyalty point transactions |
| [`RetailAssortmentTable`](#retailassortmenttable) | Assortments |
| [`RetailInventTable`](#retailinventtable) | Commerce settings of an item |
| [`RetailInfocodeTable`](#retailinfocodetable) | Info codes |
| [`RetailParameters`](#retailparameters) | Commerce parameters |
| [`RetailPosBatchTable`](#retailposbatchtable) | POS shifts |
| [`RetailCategoryPriceRuleGroup`](#retailcategorypricerulegroup) | Category price rule groups |
| [`MCRCoupon`](#mcrcoupon) | Coupons |
| [`MCRSalesTable`](#mcrsalestable) | Call center order data |

## RetailTransactionTable

Store transaction header

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `amountToAccount`, `BatchTerminalId`, `ChannelReferenceId`, `CreatedOffline`, `createdOnPosTerminal`, `FiscalDocumentId`, `FiscalSerialId`, `includedInStatistics`, `incomeExpenseAmount`, `infocodeDiscGroup`, `InvoiceComment`, `itemsPosted`, `numberOfInvoices`, `numberOfItemLines`, `numberOfPaymentLines`, `postAsShipment`, `receiptEmailSent`, `replicated`, `replicationCounterFromOrigin`, `retrievedFromReceiptId`, `roundedAmount`, `salesInvoiceAmount`, `salesOrderAmount`, `salesPaymentDifference`, `sellToContactId`, `SkipAggregation`, `timeWhenTotalPressed`, `timeWhenTransClosed`, `toAccount`, `TotalManualDiscountAmount`, `TotalManualDiscountPercentage`, `transCode`, `wrongShift`, `CustAccountAsync`, `FTCExempt`, `OutOfBalanceReleaseType`, `PaymOutOfBalanceType`, `InstallmentBillingPrompt`, `AllocationPriority`, `TaxCalculationType`, `ValidationStatus`, `ValidationDateTime`, `IsTaxIncludedInPrice`, `SuspendedTransactionId`, `GiftCardActiveFrom`, `GiftCardExpireDate`, `GiftCardIssueAmount`, `GiftCardHistoryDetails`, `GiftCardIdMasked`, `RetailTransactionAggregationFieldList`, `TransactionOrderType`, `BeginDateTime`, `DefaultDimensionStamped`, `IsTaxExemptedForPriceInclusive`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `terminal` | nvarchar |  | Terminal |
| `BatchID` | bigint |  | Batch ID |
| `businessDate` | datetime |  | Business date |
| `Channel` | bigint |  | Channel |
| `comment` | nvarchar |  | Comment |
| `costAmount` | numeric |  | Cost amount |
| `counter` | int |  | Counter |
| `currency` | nvarchar |  | Currency |
| `custAccount` | nvarchar |  | Customer account |
| `custDiscAmount` | numeric |  | Customer discount amount |
| `CustPurchaseOrder` | nvarchar |  | Customer purchase order |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `Description` | nvarchar |  | Description |
| `discAmount` | numeric |  | Discount amount |
| `discAmountWithoutTax` | numeric |  | Discount amount without tax |
| `DlvMode` | nvarchar |  | Mode of delivery |
| `entryStatus` | int |  | Entry status (valid, voided) |
| `exchRate` | numeric |  | Exchange rate |
| `grossAmount` | numeric |  | Gross amount |
| `InventLocationId` | nvarchar |  | Warehouse ID |
| `InventSiteId` | nvarchar |  | Site ID |
| `invoiceId` | nvarchar |  | Invoice ID |
| `LogisticsPostalAddress` | bigint |  | Logistics postal address |
| `loyaltyCardId` | nvarchar |  | Loyalty card ID |
| `netAmount` | numeric |  | Net amount |
| `netPrice` | numeric |  | Net price |
| `numberOfItems` | numeric |  | Number of items |
| `openDrawer` | int |  | Open drawer |
| `Origin` | nvarchar |  | Origin |
| `paymentAmount` | numeric |  | Payment amount |
| `ReceiptDateRequested` | datetime |  | Receipt date requested |
| `receiptEmail` | nvarchar |  | Receipt email |
| `receiptId` | nvarchar |  | Receipt ID |
| `refundReceiptId` | nvarchar |  | Refund receipt ID |
| `saleIsReturnSale` | int |  | Is it a return? |
| `salesOrderId` | nvarchar |  | Sales order ID |
| `shift` | nvarchar |  | Shift |
| `shiftDate` | datetime |  | Shift date |
| `ShippingDateRequested` | datetime |  | Shipping date requested |
| `staff` | nvarchar |  | Staff |
| `statementCode` | nvarchar |  | Statement code |
| `statementId` | nvarchar |  | Statement ID |
| `store` | nvarchar |  | Store |
| `totalDiscAmount` | numeric |  | Total discount amount |
| `transactionId` | nvarchar |  | Transaction ID |
| `transDate` | datetime |  | Transaction date |
| `transTableId` | int |  | Transaction table ID |
| `transTime` | int |  | Transaction time |
| `type` | int |  | Type |
| `SourceId` | nvarchar |  | Source ID |
| `PriceOverride` | int |  | Price override |
| `CatalogUpSellShown` | int |  | Catalog up sell shown |
| `ContinuityOrder` | int |  | Continuity order |
| `ContinuityChild` | int |  | Continuity child |
| `ContinuityLineEval` | int |  | Continuity line eval |
| `InstallmentOrderSubmitted` | int |  | Installment order submitted |
| `SalesGroup` | nvarchar |  | Sales group |
| `GiftCardBalance` | numeric |  | Gift card balance |
| `InvoiceRecId` | bigint |  | Invoice record reference |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `terminal` | [`RetailTerminalTable`](#retailterminaltable) | matches terminalId |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `LogisticsPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | matches RecId |
| `store` | [`RetailStoreTable`](#retailstoretable) | matches StoreNumber |
| `SalesGroup` | [`CommissionSalesGroup`](09-satis.md#commissionsalesgroup) | matches GroupId |

## RetailTransactionSalesTrans

Item lines of a store transaction

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `BlockQty`, `Catalog`, `custInvoiceDiscAmount`, `discAmountFromStdPrice`, `discGroupId`, `discOfferId`, `DiscountAmountForPrinting`, `ElectronicDeliveryEmail`, `ElectronicDeliveryEmailContent`, `giftcard`, `infocodeDiscAmount`, `inventStatusSales`, `itemCorrectedLine`, `itemIdScanned`, `itemPostingGroup`, `keyboardItemEntry`, `lineDscAmount`, `LineManualDiscountAmount`, `LineManualDiscountPercentage`, `lineWasDiscounted`, `linkedItemNotOriginal`, `ListingId`, `originalOfLinkedItemList`, `OriginalTaxGroup`, `OriginalTaxItemGroup`, `periodicDiscGroup`, `periodicDiscType`, `PeriodicPercentageDiscount`, `prescriptionId`, `priceChange`, `priceInBarcode`, `pumpId`, `replicated`, `replicationCounterFromOrigin`, `returnLineNum`, `returnNoSale`, `returnStore`, `returnTerminalId`, `section`, `shelf`, `stdNetPrice`, `totalDiscInfoCodeLineNum`, `totalDiscPct`, `totalRoundedAmount`, `unitQty`, `weightItem`, `weightManuallyEntered`, `CustAccountAsync`, `FulfillmentStoreId`, `GiftCardNumber`, `ContinuityScheduleId`, `CustInvoiceTransRecId`, `InstallmentEligible`, `UpSellOrigin`, `UpSellOriginOfferId`, `ParentInventTransId`, `WarehouseLocation`, `LicensePlate`, `InventStatus`, `LinePercentageDiscount`, `ReturnInventDimId`, `PostingCalculatedWMSLocationId`, `TaxOverrideCode`, `IsTaxExemptByTaxOverride`, `GiftCardOperation`, `GiftCardType`, `TenderDiscountAmount`, `TenderDiscountPercentage`, `TaxRatePercent`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `taxGroup` | nvarchar |  | Tax group |
| `TaxItemGroup` | nvarchar |  | Tax item group |
| `terminalId` | nvarchar |  | Terminal ID |
| `transactionId` | nvarchar |  | Transaction ID |
| `store` | nvarchar |  | Store |
| `barcode` | nvarchar |  | Barcode |
| `businessDate` | datetime |  | Business date |
| `CategoryId` | bigint |  | Category ID |
| `Channel` | bigint |  | Channel |
| `comment` | nvarchar |  | Comment |
| `costAmount` | numeric |  | Cost amount |
| `counter` | int |  | Counter |
| `currency` | nvarchar |  | Currency |
| `custAccount` | nvarchar |  | Customer account |
| `custDiscAmount` | numeric |  | Customer discount amount |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `discAmount` | numeric |  | Discount amount |
| `discAmountWithoutTax` | numeric |  | Discount amount without tax |
| `DlvMode` | nvarchar |  | Mode of delivery |
| `InventBatchId` | nvarchar |  | Batch ID |
| `inventDimId` | nvarchar |  | Inventory dimension ID |
| `InventLocationId` | nvarchar |  | Warehouse ID |
| `InventSerialId` | nvarchar |  | Serial number ID |
| `InventSiteId` | nvarchar |  | Site ID |
| `inventTransId` | nvarchar |  | Lot ID (link to inventory transactions) |
| `itemId` | nvarchar |  | Item number |
| `lineNum` | numeric |  | Line number |
| `LogisticsPostalAddress` | bigint |  | Logistics postal address |
| `netAmount` | numeric |  | Net amount |
| `netAmountInclTax` | numeric |  | Net amount including tax |
| `netPrice` | numeric |  | Net price |
| `Origin` | nvarchar |  | Origin |
| `originalPrice` | numeric |  | Original price |
| `periodicDiscAmount` | numeric |  | Periodic discount amount |
| `price` | numeric |  | Price |
| `purchId` | nvarchar |  | Purchase ID |
| `qty` | numeric |  | Quantity |
| `ReceiptDateRequested` | datetime |  | Receipt date requested |
| `receiptId` | nvarchar |  | Receipt ID |
| `returnQty` | numeric |  | Return quantity |
| `returnTransactionId` | nvarchar |  | Return transaction ID |
| `scaleItem` | int |  | Scale item |
| `shift` | nvarchar |  | Shift |
| `shiftDate` | datetime |  | Shift date |
| `ShippingDateRequested` | datetime |  | Shipping date requested |
| `staffId` | nvarchar |  | Staff ID |
| `statementCode` | nvarchar |  | Statement code |
| `statementId` | nvarchar |  | Statement ID |
| `taxAmount` | numeric |  | Tax amount |
| `totalDiscAmount` | numeric |  | Total discount amount |
| `transactionCode` | int |  | Transaction code |
| `transactionStatus` | int |  | Transaction status |
| `transDate` | datetime |  | Transaction date |
| `transTime` | int |  | Transaction time |
| `unit` | nvarchar |  | Unit |
| `unitPrice` | numeric |  | Unit price |
| `variantId` | nvarchar |  | Variant ID |
| `SourceId` | nvarchar |  | Source ID |
| `LineType` | int |  | Line type |
| `SalesGroup` | nvarchar |  | Sales group |
| `GiftCardBalance` | numeric |  | Gift card balance |
| `TaxRateType` | nvarchar |  | Tax rate type |
| `TaxExemptPriceInclusiveReductionAmount` | numeric |  | Tax exempt price inclusive reduction amount |
| `TaxExemptPriceInclusiveOriginalPrice` | numeric |  | Tax exempt price inclusive original price |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |
| `terminalId` | [`RetailTerminalTable`](#retailterminaltable) | matches terminalId |
| `store` | [`RetailStoreTable`](#retailstoretable) | matches StoreNumber |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `InventBatchId` | [`InventBatch`](14-stok.md#inventbatch) | matches inventBatchId |
| `inventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `InventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | matches InventLocationId |
| `InventSerialId` | [`InventSerial`](14-stok.md#inventserial) | matches InventSerialId |
| `LogisticsPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | matches RecId |
| `SalesGroup` | [`CommissionSalesGroup`](09-satis.md#commissionsalesgroup) | matches GroupId |

## RetailTransactionPaymentTrans

Payments of a store transaction

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `authenticationCode`, `changeLine`, `creditVoucherId`, `managerKeyLive`, `messageNum`, `paymentAuthorization`, `replicated`, `replicationCounterFromOrigin`, `sigCapData`, `IsCaptureFailed`, `paymentCardToken`, `IsPaymentCaptured`, `VoidStatus`, `AuthorizedAmount`, `PaymentRefRecId`, `CardPaymentAccountId`, `CreditCardProcessorStatus`, `IsCustomerAccountFloorLimitUsed`, `IsLinkedRefund`, `LinkedPaymentStore`, `LinkedPaymentTerminalId`, `LinkedPaymentTransactionId`, `LinkedPaymentLineNumber`, `LinkedPaymentCurrency`, `RefundableAmount`, `PaymentCaptureToken`, `LinkedPaymentRefRecId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `amountCur` | numeric |  | Amount in transaction currency |
| `amountMST` | numeric |  | Amount in company currency |
| `amountTendered` | numeric |  | Amount tendered |
| `businessDate` | datetime |  | Business date |
| `cardOrAccount` | nvarchar |  | Card or account number (masked) |
| `cardTypeId` | nvarchar |  | Card type ID |
| `Channel` | bigint |  | Channel |
| `counter` | int |  | Counter |
| `currency` | nvarchar |  | Currency |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `exchRate` | numeric |  | Exchange rate |
| `exchRateMST` | numeric |  | Exchange rate (company currency) |
| `giftCardId` | nvarchar |  | Gift card ID |
| `isPrepayment` | int |  | Prepayment |
| `lineNum` | numeric |  | Line number |
| `loyaltyCardId` | nvarchar |  | Loyalty card ID |
| `Origin` | nvarchar |  | Origin |
| `qty` | numeric |  | Quantity |
| `receiptId` | nvarchar |  | Receipt ID |
| `shift` | nvarchar |  | Shift |
| `shiftDate` | datetime |  | Shift date |
| `staff` | nvarchar |  | Staff |
| `statementCode` | nvarchar |  | Statement code |
| `statementId` | nvarchar |  | Statement ID |
| `store` | nvarchar |  | Store |
| `tenderType` | nvarchar |  | Tender type |
| `terminal` | nvarchar |  | Terminal |
| `transactionId` | nvarchar |  | Transaction ID |
| `transactionStatus` | int |  | Transaction status |
| `transDate` | datetime |  | Transaction date |
| `transTime` | int |  | Transaction time |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `store` | [`RetailStoreTable`](#retailstoretable) | matches StoreNumber |
| `terminal` | [`RetailTerminalTable`](#retailterminaltable) | matches terminalId |

## RetailTransactionDiscountTrans

Discounts of a store transaction

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `CustomerDiscountType`, `DealPrice`, `DiscountAmount`, `DiscountCost`, `DiscountOriginType`, `ManualDiscountType`, `PeriodicDiscountOfferId`, `ReplicationCounterFromOrigin`, `BundleId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Amount` | numeric |  | Amount |
| `Channel` | bigint |  | Channel |
| `DiscountCode` | nvarchar |  | Discount code |
| `LineNum` | numeric |  | Line number |
| `Origin` | nvarchar |  | Origin |
| `Percentage` | numeric |  | Percentage |
| `SaleLineNum` | numeric |  | Sale line number |
| `StoreId` | nvarchar |  | Store ID |
| `TerminalId` | nvarchar |  | Terminal ID |
| `TransactionId` | nvarchar |  | Transaction ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `StoreId` | [`RetailStoreTable`](#retailstoretable) | matches StoreNumber |
| `TerminalId` | [`RetailTerminalTable`](#retailterminaltable) | matches terminalId |

## RetailTransactionTaxTrans

Taxes of a store transaction

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `IsIncludedInPrice`, `replicationCounterFromOrigin`, `TaxPercentage`, `IsExempt`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Amount` | numeric |  | Amount |
| `Channel` | bigint |  | Channel |
| `Origin` | nvarchar |  | Origin |
| `SaleLineNum` | numeric |  | Sale line number |
| `StoreId` | nvarchar |  | Store ID |
| `TaxCode` | nvarchar |  | Tax code |
| `TerminalId` | nvarchar |  | Terminal ID |
| `TransactionId` | nvarchar |  | Transaction ID |
| `TaxBaseAmount` | numeric |  | Tax base amount |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `StoreId` | [`RetailStoreTable`](#retailstoretable) | matches StoreNumber |
| `TaxCode` | [`TaxTable`](07-vergi.md#taxtable) | matches TaxCode |
| `TerminalId` | [`RetailTerminalTable`](#retailterminaltable) | matches terminalId |

## RetailTransactionIncomeExpenseTrans

Store income and expense transactions

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `incomeExepenseAccount`, `replicated`, `replicationCounterFromOrigin`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `accountType` | int |  | Account type |
| `amount` | numeric |  | Amount |
| `businessDate` | datetime |  | Business date |
| `Channel` | bigint |  | Channel |
| `counter` | int |  | Counter |
| `lineNum` | numeric |  | Line number |
| `Origin` | nvarchar |  | Origin |
| `receiptId` | nvarchar |  | Receipt ID |
| `shift` | nvarchar |  | Shift |
| `shiftDate` | datetime |  | Shift date |
| `staff` | nvarchar |  | Staff |
| `statementCode` | nvarchar |  | Statement code |
| `statementId` | nvarchar |  | Statement ID |
| `store` | nvarchar |  | Store |
| `terminal` | nvarchar |  | Terminal |
| `transactionId` | nvarchar |  | Transaction ID |
| `transactionStatus` | int |  | Transaction status |
| `transDate` | datetime |  | Transaction date |
| `transTime` | int |  | Transaction time |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `store` | [`RetailStoreTable`](#retailstoretable) | matches StoreNumber |
| `terminal` | [`RetailTerminalTable`](#retailterminaltable) | matches terminalId |

## RetailTransactionTenderDeclarationTrans

Tender declarations

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `POSCurrency`, `cardId`, `replicated`, `replicationCounterFromOrigin`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `amountCur` | numeric |  | Amount in transaction currency |
| `amountMST` | numeric |  | Amount in company currency |
| `amountTendered` | numeric |  | Amount tendered |
| `businessDate` | datetime |  | Business date |
| `Channel` | bigint |  | Channel |
| `currency` | nvarchar |  | Currency |
| `exchRate` | numeric |  | Exchange rate |
| `exchRateMST` | numeric |  | Exchange rate (company currency) |
| `lineNum` | numeric |  | Line number |
| `Origin` | nvarchar |  | Origin |
| `qty` | numeric |  | Quantity |
| `receiptId` | nvarchar |  | Receipt ID |
| `shift` | nvarchar |  | Shift |
| `shiftDate` | datetime |  | Shift date |
| `staff` | nvarchar |  | Staff |
| `statementCode` | nvarchar |  | Statement code |
| `statementId` | nvarchar |  | Statement ID |
| `store` | nvarchar |  | Store |
| `tenderType` | nvarchar |  | Tender type |
| `terminal` | nvarchar |  | Terminal |
| `transactionId` | nvarchar |  | Transaction ID |
| `transactionStatus` | int |  | Transaction status |
| `transDate` | datetime |  | Transaction date |
| `transTime` | int |  | Transaction time |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `store` | [`RetailStoreTable`](#retailstoretable) | matches StoreNumber |
| `terminal` | [`RetailTerminalTable`](#retailterminaltable) | matches terminalId |

## RetailTransactionBankedTenderTrans

Tenders sent to the bank

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `amountCurPOS`, `amountMSTPOS`, `amountTenderedPOS`, `BankBagNo`, `ChangeLine`, `ManagersKeyLive`, `MessageNum`, `Replicated`, `replicationCounterFromOrigin`, `statusType`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AmountCur` | numeric |  | Amount in transaction currency |
| `amountMST` | numeric |  | Amount in company currency |
| `AmountTendered` | numeric |  | Amount tendered |
| `businessDate` | datetime |  | Business date |
| `CardorAccount` | nvarchar |  | Card or account number (masked) |
| `CardTypeId` | nvarchar |  | Card type ID |
| `Channel` | bigint |  | Channel |
| `Counter` | numeric |  | Counter |
| `Currency` | nvarchar |  | Currency |
| `ExchRate` | numeric |  | Exchange rate |
| `exchRateMST` | numeric |  | Exchange rate (company currency) |
| `LineNum` | numeric |  | Line number |
| `Origin` | nvarchar |  | Origin |
| `Qty` | numeric |  | Quantity |
| `Shift` | nvarchar |  | Shift |
| `ShiftDate` | datetime |  | Shift date |
| `Staff` | nvarchar |  | Staff |
| `StatementCode` | nvarchar |  | Statement code |
| `StatementId` | nvarchar |  | Statement ID |
| `Store` | nvarchar |  | Store |
| `TenderType` | nvarchar |  | Tender type |
| `Terminal` | nvarchar |  | Terminal |
| `TransactionId` | nvarchar |  | Transaction ID |
| `TransactionStatus` | int |  | Transaction status |
| `TransDate` | datetime |  | Transaction date |
| `TransTime` | int |  | Transaction time |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Currency` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `Store` | [`RetailStoreTable`](#retailstoretable) | matches StoreNumber |
| `Terminal` | [`RetailTerminalTable`](#retailterminaltable) | matches terminalId |

## RetailTransactionLoyaltyRewardPointTrans

Loyalty points earned or used in a transaction

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `replicationCounterFromOrigin`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Affiliation` | bigint |  | Affiliation |
| `CardNumber` | nvarchar |  | Card number |
| `Channel` | bigint |  | Channel |
| `CustAccount` | nvarchar |  | Customer account |
| `EntryDate` | datetime |  | Entry date |
| `EntryTime` | int |  | Entry time |
| `EntryType` | int |  | Posting type |
| `ExpirationDate` | datetime |  | Expiration date |
| `LineNum` | numeric |  | Line number |
| `LoyaltyTier` | bigint |  | Loyalty tier |
| `ReceiptId` | nvarchar |  | Receipt ID |
| `RewardPoint` | bigint |  | Reward point |
| `RewardPointAmountQty` | numeric |  | Reward point amount quantity |
| `StaffId` | nvarchar |  | Staff ID |
| `storeId` | nvarchar |  | Store ID |
| `terminalId` | nvarchar |  | Terminal ID |
| `transactionId` | nvarchar |  | Transaction ID |
| `RetailTransactionSalesTransLineNum` | numeric |  | Retail transaction sales transaction line number |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CustAccount` | [`CustTable`](04-musteri.md#custtable) | matches AccountNum |
| `storeId` | [`RetailStoreTable`](#retailstoretable) | matches StoreNumber |
| `terminalId` | [`RetailTerminalTable`](#retailterminaltable) | matches terminalId |

## RetailStatementTable

Store statement

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `calculatedDate`, `CalculatedLines`, `calculatedTime`, `debugMode`, `postedTime`, `postingDate`, `replicationCounter`, `shiftId`, `skipConfirmation`, `staffOrTerminal`, `statementDate`, `stmtCalcInfoLog`, `stmtPostInfoLog`, `transFromDate`, `transFromTime`, `transToDate`, `transToTime`, `PostingStatus`, `PostingErrorCode`, `PostingErrorMessage`, `PostingErrorStatus`, `EodCodeVersion`, `PostingBatchJobId`, `StatementType`, `AggregateBeforePosting`, `CreationVersionIndicator`, `stmtCalcBatchEndTime`, `DisableCountingRequired`, `DisableTransactionConsistencyChecker`, `MaxNumberOfThreadsCustomerOrder`, `AggregatedTransactionsBundleSize`, `StmtAutoSettleCustomerDeposit`, `UseChannelCashManagementReconciliation`, `LastAttemptToClear`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `closingMethod` | int |  | Closing method |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `postedDate` | datetime |  | Posted date |
| `recalculate` | int |  | Re calculate |
| `shiftDate` | datetime |  | Shift date |
| `statementId` | nvarchar |  | Statement ID |
| `statementMethod` | int |  | Statement method |
| `storeId` | nvarchar |  | Store ID |
| `PaymentStatus` | int |  | Payment status |
| `IgnoreReturnLink` | int |  | Ignore return link |
| `startAmountCalculation` | int |  | Start amount calculation |
| `oneStatementPerDay` | int |  | One statement per day |
| `bankDropCalculation` | int |  | Bank drop calculation |
| `tenderDeclarationCalculation` | int |  | Tender declaration calculation |
| `ReserveInventoryDuringStatementCalculation` | int |  | Reserve inventory during statement calculation |
| `SkipAggregationForReturns` | int |  | Skip aggregation for returns |
| `RecalculateDimensionsOnPostingError` | int |  | Recalculate dimensions on posting error |
| `OfferLedgerDimension` | bigint |  | Offer account |
| `MixMatchLedgerDimension` | bigint |  | Mix match account |
| `MultiBuyLedgerDimension` | bigint |  | Multi buy account |
| `ThresholdLedgerDimension` | bigint |  | Threshold account |
| `autosettle` | int |  | Auto settle |
| `PrepaymentLedgerDimension` | bigint |  | Prepayment account |
| `PrePaymentLedgerJournalName` | nvarchar |  | Pre payment ledger journal name |
| `GiftcardItem` | nvarchar |  | Giftcard item |
| `TaxOnGiftCards` | int |  | Tax on gift cards |
| `UseFinancialDimensionFromReturnStore` | int |  | Use the financial dimensions of the return store |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `storeId` | [`RetailStoreTable`](#retailstoretable) | matches StoreNumber |

## RetailStatementTrans

Store statement transactions

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `addedToDrawer`, `bankedAmount`, `bankedAmountMST`, `bankedAmountStore`, `cardFeeAmount`, `changeTender`, `countedAmount`, `countedAmountMST`, `countedAmountStore`, `differenceAmount`, `differenceAmountMST`, `differenceAmountStore`, `inDrawerAtEndOfDay`, `orderInvoiceAmount`, `orderInvoiceAmountMST`, `realExchRate`, `removedFromDrawer`, `replicationCounter`, `safeAmount`, `safeAmountMST`, `safeAmountStore`, `storeExchRate`, `transAmount`, `transAmountInMST`, `transAmountStore`, `uniqueShiftId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `cardTypeId` | nvarchar |  | Card type ID |
| `currency` | nvarchar |  | Currency |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `lineNum` | numeric |  | Line number |
| `postedDate` | datetime |  | Posted date |
| `staffId` | nvarchar |  | Staff ID |
| `statementCode` | nvarchar |  | Statement code |
| `statementId` | nvarchar |  | Statement ID |
| `storeId` | nvarchar |  | Store ID |
| `tenderTypeId` | nvarchar |  | Tender type ID |
| `terminalId` | nvarchar |  | Terminal ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `storeId` | [`RetailStoreTable`](#retailstoretable) | matches StoreNumber |
| `terminalId` | [`RetailTerminalTable`](#retailterminaltable) | matches terminalId |

## RetailStoreTable

Stores

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `createLabelsForZeroPrice`, `DatabaseName`, `functionalityProfile`, `generatesItemLabels`, `generatesShelfLabels`, `hideTrainingMode`, `InventLocationIdForCustomerOrder`, `inventoryLookup`, `maximumPostingDifference`, `maximumTextLengthOnReceipt`, `maxRoundingAmount`, `maxRoundingTaxAmount`, `maxShiftDifferenceAmount`, `maxTransactionDifferenceAmount`, `numberOfTopOrBottomLines`, `OfflineProfile`, `Password`, `poItemFilter`, `removeAddTender`, `replicationCounter`, `RetailReqPlanIdSched`, `RoundingAccountLedgerDimension`, `roundingTaxAccount`, `separateStmtPerStaffTerminal`, `serviceChargePct`, `serviceChargePrompt`, `SQLServerName`, `stmtCalcBatchEndTime`, `stmtPostAsBusinessDay`, `TaxGroupDataAreaId`, `TaxOverrideGroup`, `UseCustomerBasedTax`, `UseDefaultCustAccount`, `UseDestinationBasedTax`, `EFTStoreNumber`, `IsCallCenter`, `LinkedCallCenter`, `UseCustomerBasedTaxExemption`, `IsSpokeChannel`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `taxGroup` | nvarchar |  | Tax group |
| `closingMethod` | int |  | Closing method |
| `cultureName` | nvarchar |  | Culture name |
| `itemIdOnReceipt` | int |  | Item ID on receipt |
| `oneStatementPerDay` | int |  | One statement per day |
| `openFrom` | int |  | Open from time |
| `openTo` | int |  | Open to time |
| `phone` | nvarchar |  | Phone |
| `statementMethod` | int |  | Statement method |
| `StoreNumber` | nvarchar |  | Store number |
| `TaxIdentificationNumber` | nvarchar |  | Tax identification number |
| `tenderDeclarationCalculation` | int |  | Tender declaration calculation |
| `UserName` | nvarchar |  | User name |
| `layoutId` | nvarchar |  | Layout ID |
| `startAmountCalculation` | int |  | Start amount calculation |
| `bankDropCalculation` | int |  | Bank drop calculation |
| `RecId` | bigint |  | Record ID (primary key) |

## RetailChannelTable

Commerce channels

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `ChannelTimeZone`, `ChannelTimeZoneInfoId`, `ChannelType`, `DefaultCustAccount`, `DefaultCustDataAreaId`, `EventNotificationProfileId`, `inventLocationDataAreaId`, `OMOperatingUnitID`, `PriceIncludesSalesTax`, `StoreArea`, `TransactionServiceProfile`, `DisplayTaxPerTaxComponent`, `RetailChannelId`, `ManualAccept`, `RetailReturnPolicyChannel`, `CalcExemptTaxesForPriceInclusive`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CategoryHierarchy` | bigint |  | Category hierarchy |
| `Currency` | nvarchar |  | Currency |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `InstanceRelationType` | bigint |  | Table number of the actual (derived) record |
| `inventLocation` | nvarchar |  | Warehouse |
| `Payment` | nvarchar |  | Terms of payment |
| `PaymMode` | nvarchar |  | Payment mode |
| `InventSiteId` | nvarchar |  | Site ID |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Currency` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `Payment` | [`PaymTerm`](05-satici.md#paymterm) | matches PaymTermId |
| `PaymMode` | [`CustPaymModeTable`](04-musteri.md#custpaymmodetable) | matches PaymMode |
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | matches SiteId |

## RetailTerminalTable

Registers (POS terminals)

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `autoLogoffTimeout`, `closingStatus`, `ConcessionVendaccount`, `ConcessionVendaccountDataAreaId`, `customerDisplayText1`, `customerDisplayText2`, `EFTStoreRecId`, `EFTTenderTypeIdDefault`, `EFTTerminalId`, `exitAfterEachTransaction`, `hardwareProfile`, `ipAddress`, `managerKeyOnReturn`, `maxDisplayTextLength`, `maxReceiptTextLength`, `notActive`, `numberOfTopBottomLines`, `onlyTotalInSuspendedTransaction`, `openDrawerAtLILO`, `printVATRefundChecks`, `receiptBarcode`, `receiptPrintingDefaultOff`, `receiptSetupLocation`, `returnInTransaction`, `slipIfReturn`, `standAlone`, `StoreRecId`, `terminalStatement`, `updateServicePort`, `visualProfile`, `FiscalDocumentSeries`, `RetailTerminalOperationMode`, `SelectHardwareStationOnTendering`, `OfflineDatabaseProfile`, `SupportOffline`, `EftTestMode`, `CreateRecording`, `PlaybackRecording`, `autoExitMethod`, `RunFullSyncOnTerminalUpgrade`, `CardNotPresentProcessingConfiguration`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `itemIdOnReceipt` | int |  | Item ID on receipt |
| `layoutId` | nvarchar |  | Layout ID |
| `location` | nvarchar |  | Location |
| `name` | nvarchar |  | Name |
| `numberSequenceGroupId` | nvarchar |  | Number sequence group ID |
| `terminalId` | nvarchar |  | Terminal ID |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |

## RetailStaffTable

Store staff

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `changePassword`, `continueOnTSErrors`, `employmentType`, `Image`, `nameOnReceipt`, `password`, `passwordData`, `ExternalIdentityName`, `ExternalIdentityId`, `ExternalIdentitySubId`, `passwordSalt`, `PasswordHashAlgorithm`, `PasswordLastChangedDateTime`, `ExternalIdentityAlias`, `tmpExternalIdentityPassword`, `tmpExternalIdentityAlias`, `PasswordLastUpdatedOperation`, `LegacyLocalContext`, `LegacyRegKeyData2Value`, `LegacyPasswordData`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `blocked` | int |  | Blocked |
| `cultureName` | nvarchar |  | Culture name |
| `staffId` | nvarchar |  | Staff ID |
| `layoutId` | nvarchar |  | Layout ID |
| `RecId` | bigint |  | Record ID (primary key) |

## RetailStoreTenderTypeTable

Payment methods of a store

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `changeTenderId`, `aboveMinimumTenderId`, `AccountTypeGiftCardCompany`, `ActiveAccount`, `allowFloat`, `allowOvertender`, `allowReturnNegative`, `allowUndertender`, `askForDate`, `BankBagAccountType`, `BankBagLedgerDimension`, `changeLineOnReceipt`, `checkPayee`, `compressPaymentEntries`, `ConnectorName`, `countingRequired`, `DiffAccBigDiffLedgerDimension`, `DifferenceAccLedgerDimension`, `endorseCheck`, `endorsmentLine1`, `endorsmentLine2`, `frontOfCheck`, `function`, `GiftCardItemId`, `GiftCardCashOutThreshold`, `HideCardInputDetailsInPOS`, `LedgerDimensionGiftCardCompany`, `lineNumInTransaction`, `maxCountingDifference`, `maximumAmountAllowed`, `maximumAmountEntered`, `maximumOvertenderAmount`, `maxNormalDifferenceAmount`, `maxRecount`, `minimumAmountAllowed`, `minimumAmountEntered`, `minimumChangeAmount`, `multiplyInTenderOperations`, `payAccountBill`, `posCountEntries`, `posOperation`, `rounding`, `roundingMethod`, `SafeAccLedgerDimension`, `safeAccountType`, `safeActiveAccount`, `seekAuthorization`, `sigCapEnabled`, `sigCapMinAmount`, `slipBackInPrinter`, `slipFrontInPrinter`, `takenToBank`, `takenToSafe`, `undertenderAmount`, `bankTransactionType`, `LegacyConnectorName`, `CashDrawerLimitEnabled`, `CashDrawerLimit`, `RestrictReturnsWithoutReceipt`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `accountType` | int |  | Account type |
| `Channel` | bigint |  | Channel |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `GiftCardCompany` | nvarchar |  | Gift card company |
| `LedgerDimension` | bigint |  | Account and dimension combination (LedgerDimension) |
| `name` | nvarchar |  | Name |
| `openDrawer` | int |  | Open drawer |
| `PaymTermId` | nvarchar |  | Payment term ID |
| `tenderTypeId` | nvarchar |  | Tender type ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |
| `PaymTermId` | [`PaymTerm`](05-satici.md#paymterm) | matches PaymTermId |

## RetailTenderTypeTable

Payment methods

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `defaultFunction`, `SAFTStandardVATCode`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | nvarchar |  | Name |
| `tenderTypeId` | nvarchar |  | Tender type ID |
| `RecId` | bigint |  | Record ID (primary key) |

## RetailPeriodicDiscount

Discounts and promotions

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ConcurrencyMode`, `DateValidationType`, `Disclaimer`, `DiscountLedgerDimension`, `DiscountPercentValue`, `PeriodicDiscountType`, `ValidationPeriodId`, `PricingPriorityNumber`, `PrintDescriptionOnFiscalReceipt`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CurrencyCode` | nvarchar |  | Currency code |
| `Description` | nvarchar |  | Description |
| `DiscountCode` | bigint |  | Discount code |
| `InstanceRelationType` | bigint |  | Table number of the actual (derived) record |
| `IsDiscountCodeRequired` | int |  | Is discount code required? |
| `Name` | nvarchar |  | Name |
| `OfferId` | nvarchar |  | Offer ID |
| `Status` | int |  | Status |
| `ValidFrom` | datetime |  | Valid from |
| `ValidTo` | datetime |  | Valid to |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |

## RetailPeriodicDiscountLine

Products in a discount

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `DiscountPercentOrValue`, `RetailGroupMemberLine`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `InstanceRelationType` | bigint |  | Table number of the actual (derived) record |
| `IsDiscountCodeRequired` | int |  | Is discount code required? |
| `LineNum` | numeric |  | Line number |
| `Name` | nvarchar |  | Name |
| `OfferId` | nvarchar |  | Offer ID |
| `Status` | int |  | Status |
| `UnitOfMeasure` | bigint |  | Unit of measure |
| `LineType` | int |  | Line type |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## RetailGiftCardTable

Gift cards

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `entryId`, `MCRGiftCardType`, `replicationCounter`, `reserved`, `reservedByChannel`, `reservedByTerminalId`, `FaceValue`, `MaxBalanceMST`, `MinReloadMST`, `NonReloadable`, `OneTimeRedemption`, `ReservedByTransactionId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `currencyCode` | nvarchar |  | Currency code |
| `ActiveFrom` | datetime |  | Active from |
| `ExpiryDate` | datetime |  | Expiry date |
| `Status` | int |  | Status |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## RetailGiftCardTransactions

Gift card transactions

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `MCRInventTransId`, `MCRInvoiceAccount`, `MCRSalesId`, `operation`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `amount` | numeric |  | Amount |
| `cardNumber` | nvarchar |  | Card number |
| `Channel` | bigint |  | Channel |
| `receiptId` | nvarchar |  | Receipt ID |
| `staffId` | nvarchar |  | Staff ID |
| `terminalId` | nvarchar |  | Terminal ID |
| `transactionId` | nvarchar |  | Transaction ID |
| `transDate` | datetime |  | Transaction date |
| `transTime` | int |  | Transaction time |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `terminalId` | [`RetailTerminalTable`](#retailterminaltable) | matches terminalId |

## RetailLoyaltyCard

Loyalty cards

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `ReplacementCard`, `OMOperatingUnitId`, `LoyaltyEnrollmentDate`, `LoyaltyBlockedDate`, `LoyaltyEnrollmentTime`, `LoyaltyEnrollmentDateLocal`, `LoyaltyEnrollmentTimeLocal`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CardNumber` | nvarchar |  | Card number |
| `CardTenderType` | int |  | Card tender type |
| `Party` | bigint |  | Party (person or organization record) |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Party` | [`DirPartyTable`](22-kurulus-adres.md#dirpartytable) | matches RecId |

## RetailLoyaltyScheme

Loyalty schemes

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `LoyaltySchemeId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Affiliation` | bigint |  | Affiliation |
| `Description` | nvarchar |  | Description |
| `RecId` | bigint |  | Record ID (primary key) |

## RetailLoyaltyCardRewardPointTrans

Loyalty point transactions

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `AdjustmentId`, `CustAccountDataAreaId`, `LoyaltyTransactionType`, `loyaltyTransDataAreaId`, `LoyaltyTransLineNum`, `Remaining`, `SalesLineLineNum`, `NonTransactionalActivityId`, `LoyaltyOtherActivityTypeId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Affiliation` | bigint |  | Affiliation |
| `CardNumber` | nvarchar |  | Card number |
| `Channel` | bigint |  | Channel |
| `CustAccount` | nvarchar |  | Customer account |
| `EntryDate` | datetime |  | Entry date |
| `EntryTime` | int |  | Entry time |
| `EntryType` | int |  | Posting type |
| `ExpirationDate` | datetime |  | Expiration date |
| `LoyaltyTier` | bigint |  | Loyalty tier |
| `ReceiptId` | nvarchar |  | Receipt ID |
| `RewardPoint` | bigint |  | Reward point |
| `RewardPointAmountQty` | numeric |  | Reward point amount quantity |
| `SalesId` | nvarchar |  | Sales ID |
| `StaffId` | nvarchar |  | Staff ID |
| `storeId` | nvarchar |  | Store ID |
| `terminalId` | nvarchar |  | Terminal ID |
| `transactionId` | nvarchar |  | Transaction ID |
| `RetailTransactionSalesTransLineNum` | numeric |  | Retail transaction sales transaction line number |
| `StartDate` | datetime |  | Start date |
| `CardTenderType` | int |  | Card tender type |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CustAccount` | [`CustTable`](04-musteri.md#custtable) | matches AccountNum |
| `SalesId` | [`SalesTable`](09-satis.md#salestable) | matches SalesId |
| `storeId` | [`RetailStoreTable`](#retailstoretable) | matches StoreNumber |
| `terminalId` | [`RetailTerminalTable`](#retailterminaltable) | matches terminalId |

## RetailAssortmentTable

Assortments

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `AssortmentID`, `PublishedDateTime`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `name` | nvarchar |  | Name |
| `Status` | int |  | Status |
| `ValidFrom` | datetime |  | Valid from |
| `ValidTo` | datetime |  | Valid to |
| `RecId` | bigint |  | Record ID (primary key) |

## RetailInventTable

Commerce settings of an item

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `baseComparisonUnitCode`, `blockedOnPOS`, `dateBlocked`, `dateToActivateItem`, `dateToBeBlocked`, `keyingInPrice`, `keyingInQty`, `lifeFrom`, `lifeTo`, `mustKeyInComment`, `noDiscountAllowed`, `PrintVariantsShelfLabels`, `qtyBecomesNegative`, `seasonCode`, `useEanStandardBarcode`, `zeroPriceValid`, `LabelAttribute1`, `LabelAttribute2`, `LabelAttribute3`, `LabelAttribute4`, `LabelAttribute5`, `noManualDiscountAllowed`, `noPeriodicDiscountAllowed`, `noTenderDiscountsAllowed`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BarcodeSetupId` | nvarchar |  | Barcode setup ID |
| `itemId` | nvarchar |  | Item number |
| `scaleItem` | int |  | Scale item |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## RetailInfocodeTable

Info codes

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `infocodeId`, `inputRequired`, `inputType`, `linkedInfocodeId`, `maximumValue`, `minimumValue`, `oncePerTransaction`, `printInputNameOnReceipt`, `printInputOnReceipt`, `printPromptOnReceipt`, `prompt`, `randomCounter`, `randomFactor`, `RetailUseInfocode`, `PrintDescriptionOnReceipt`, `isMultiLineText`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `description` | nvarchar |  | Description |
| `maximumLength` | int |  | Maximum length |
| `minimumLength` | int |  | Minimum length |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## RetailParameters

Commerce parameters

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `mixAndMatchActivityType`, `AccountExportProfile`, `aggregateBeforePosting`, `ApplyDiscountsToPriceKeyedIn`, `ApplyDiscountsToPriceOverrides`, `BuyersPushRespectAssortments`, `CancellationCharge`, `CancellationChargeCode`, `CrossDockingRespectAssortments`, `defaultCustomerPosting`, `defaultInventJournalName`, `DefaultJournalName4CategoryPrice`, `DefaultOrdertype`, `DefaultRCashJournalName`, `DiscountAccountLedgerDimension`, `DiscountAlgorithmMode`, `discountOfferActivityType`, `EANLicenseNo`, `ElectronicDeliveryModeCode`, `EventNotificationProfileId`, `GiftCardLedgerJournalName`, `InventLocationIdForInventory`, `InventLocationIdForPurchaseOrder`, `InventLocationIdForSalesOrder`, `ItemLabelLastAction`, `ItemLabelsForNegativeStock`, `itemSalesStatisticsOn`, `JournalNameForKitPricing`, `ledgerAccountType`, `MaxBestDealStepCount`, `maxSalesOrdersPerTask`, `MCRGiftCardVoidJournalName`, `MinimumDepositForSalesOrder`, `MinimumPasswordLength`, `multibuyActivityType`, `NumberOfPasswordsRemembered`, `OverRideSystemLookup`, `parallelSOPosting`, `paymentStatistics`, `PickUpDeliveryModeCode`, `postBankedSum`, `postCustDisc`, `postInfocodeDisc`, `postLineDisc`, `postPeriodicDisc`, `PostSafeSum`, `postSalesOrderWhenPaid`, `postTotalDisc`, `receiptEmailFilename`, `receiptEmailSubject`, `receiptEmailText`, `receiptOption`, `ReplenishmentAssortmentsCoverageDays`, `RequireNumericChar`, `RequireSpecialChar`, `RequireUppercase`, `ShelfLabelLastAction`, `ShippingChargeCode`, `staffStatistics`, `systemInUse`, `terminalStatistics`, `TotalDiscountLedgerDimension`, `UseDefaultLedgerAccount`, `WishListInvitationEmailId`, `GiftCardClosingLedgerDimension`, `ItemLabelSetupMissingAction`, `UseGiftCardPolicies`, `LockoutThreshold`, `LockoutDuration`, `LoginCounterResetDuration`, `PasswordExpiryInterval`, `PasswordExpiryNotificationThreshold`, `RefundShippingAmtWithoutAppr`, `RefundShippingCharges`, `RecommendationsModelId`, `RecommendationsModelName`, `EnableProductRecommendations`, `RecommendationsActiveBuildType`, `RecommendationsActiveBuildCreatedDate`, `FbtModelId`, `FbtModelName`, `FbtActiveBuildType`, `FbtActiveBuildCreatedDate`, `HoldTogetherForDiscountRounding`, `CarryOutDeliveryModeCode`, `CustomerAttributeGroup`, `ClientBookAttributeGroup`, `CouponBarcodeSetupId`, `SAFTERFileFormatMappingId`, `DisableCountingRequired`, `GrandTotalJournalArchiveERFileFormatMappingId`, `MaxNumberOfStatementsPostInParallel`, `MaxNumberOfThreadsCustomerOrder`, `AggregatedTransactionsBundleSize`, `AllowExchangeOnReturnOrders`, `AllowConcludeGiftCardTransactionsWhenOffline`, `TaxCalculationBehavior`, `UseAdvancedAutoCharges`, `GiftCardInquiryPrintHistoryCount`, `DisableTransactionConsistencyChecker`, `EnableReturnsForMultipleOrderInvoices`, `MaxNumberOfThreadsConsistencyChecker`, `ChargeOverrideReasonCode`, `PostPeriodicDiscountForOrders`, `UseRTSForOnlineOrderCreation`, `UseSessionDateForCalculatingPricesAndDiscounts`, `DefaultBatchIdOnSaleForCustomerOrder`, `UseDefaultBatchIdOnSaleForCustomerOrder`, `UseDefaultBatchIdOnSaleForCashAndCarrySales`, `DefaultBatchIdOnSaleForCashAndCarrySales`, `DisablePostRoundingDifference`, `ShowOnlyCarrierOptionsForShipOrders`, `AsyncOrdersEditHoldCode`, `TenderLedgerDimension`, `EnableChannelReturnPolicies`, `StmtAutoSettleCustomerDeposit`, `CustomerOrderTaxCalculationBehavior`, `AllowConcludeCreditMemoTransactionsWhenOffline`, `StmtUseChannelCashManagementReconciliation`, `InventoryAvailabilityQuantityReturnType`, `UseSalesStoreDimensions`, `InventoryEnableAutomaticValidation`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PrePaymentLedgerJournalName` | nvarchar |  | Pre payment ledger journal name |
| `autoSettle` | int |  | Auto settle |
| `detailSummary` | int |  | Detail summary |
| `ExpirationDate` | int |  | Expiration date |
| `GiftCardCompany` | nvarchar |  | Gift card company |
| `GiftcardItem` | nvarchar |  | Giftcard item |
| `key` | int |  | Key |
| `MixMatchLedgerDimension` | bigint |  | Mix match account |
| `MultiBuyLedgerDimension` | bigint |  | Multi buy account |
| `OfferLedgerDimension` | bigint |  | Offer account |
| `Payment` | nvarchar |  | Terms of payment |
| `PaymMode` | nvarchar |  | Payment mode |
| `PrepaymentLedgerDimension` | bigint |  | Prepayment account |
| `ReturnDispositionCodeId` | nvarchar |  | Return disposition code ID |
| `ThresholdLedgerDimension` | bigint |  | Threshold account |
| `DlvMode` | bigint |  | Mode of delivery |
| `ReserveInventoryDuringStatementCalculation` | int |  | Reserve inventory during statement calculation |
| `TaxOnGiftCards` | int |  | Tax on gift cards |
| `RecalculateDimensionsOnPostingError` | int |  | Recalculate dimensions on posting error |
| `SkipAggregationForReturns` | int |  | Skip aggregation for returns |
| `UseFinancialDimensionFromReturnStore` | int |  | Use the financial dimensions of the return store |
| `IgnoreReturnLink` | int |  | Ignore return link |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Payment` | [`PaymTerm`](05-satici.md#paymterm) | matches PaymTermId |
| `PaymMode` | [`CustPaymModeTable`](04-musteri.md#custpaymmodetable) | matches PaymMode |
| `ReturnDispositionCodeId` | [`ReturnDispositionCode`](09-satis.md#returndispositioncode) | matches DispositionCodeId |
| `DlvMode` | [`DlvMode`](09-satis.md#dlvmode) | matches Code |

## RetailPosBatchTable

POS shifts

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `CancellationCharges`, `CloseDate`, `CloseDateTimeUtc`, `ClosedAtTerminal`, `CloseTime`, `CustomersCount`, `CustomerOrdersCanceled`, `CustomerOrdersEdited`, `CustomerOrdersPlaced`, `CustomerOrdersVoidedLines`, `DepositCollected`, `DepositRedeemed`, `DepositRefunded`, `DiscountTotal`, `LogonsCount`, `NoSaleCount`, `PaidToAccountTotal`, `ReplicationCounter`, `ReturnsTotal`, `RoundedAmountTotal`, `SalesCount`, `SalesTotal`, `StartDateTimeUtc`, `TaxTotal`, `TransactionsCount`, `VoidsCount`, `GoodsSoldQty`, `PriceOverrideTotal`, `ReceiptCopiesCount`, `ReceiptCopiesTotal`, `ReturnsCount`, `ReturnsGrandTotal`, `SalesGrandTotal`, `ServicesSoldQty`, `SuspendedCount`, `SuspendedTotal`, `TrainingCount`, `TrainingTotal`, `GiftCardsTotal`, `GiftCardCashOutTotal`, `ReceiptsCount`, `SalesTotalIncludingTax`, `SalesTotalExcludingTax`, `VoidedSalesTotal`, `ShiftReturnsTotal`, `ShiftSalesTotal`, `ChargeTotal`, `ZeroSalesCount`, `HasPendingOfflineTransactions`, `Error`, `ErrorCode`, `ErrorCodeDateTime`, `ErrorCodeEditUser`, `MarkForFinancialStatement`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TerminalId` | nvarchar |  | Terminal ID |
| `BatchID` | bigint |  | Batch ID |
| `Channel` | bigint |  | Channel |
| `Origin` | nvarchar |  | Origin |
| `Posted` | int |  | Posted |
| `StaffId` | nvarchar |  | Staff ID |
| `StartDate` | datetime |  | Start date |
| `StartTime` | int |  | Start time |
| `StatementId` | nvarchar |  | Statement ID |
| `Status` | int |  | Status |
| `StoreId` | nvarchar |  | Store ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TerminalId` | [`RetailTerminalTable`](#retailterminaltable) | matches terminalId |
| `StoreId` | [`RetailStoreTable`](#retailstoretable) | matches StoreNumber |

## RetailCategoryPriceRuleGroup

Category price rule groups

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `EcoResCategoryHierarchy`, `SaveAddData`, `SaveBasePrice`, `SaveInventCost`, `SaveOtherGroupPrice`, `SaveSalesPrice`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | nvarchar |  | Code |
| `Description` | nvarchar |  | Description |
| `PriceGroupId` | nvarchar |  | Price group ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PriceGroupId` | [`PriceDiscGroup`](10-fiyat.md#pricediscgroup) | matches GroupId |

## MCRCoupon

Coupons

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `MCRCouponDesc`, `MCRCouponExpDate`, `MCRCouponId`, `MCRCouponNumber`, `MCRCouponOrign`, `MCRCouponParentId`, `MCRCouponRedemptionRate`, `MCRCouponVoided`, `MCRCustomerSpecific`, `MCREnabled`, `MCRExclusive`, `MCRFromDate`, `MCRIncludeExcludeCatalog`, `MCRIncludeExcludeItem`, `MCRManufacturerCoupon`, `MCROneTimeUse`, `MCRReissue`, `MCRToDate`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## MCRSalesTable

Call center order data

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `FTCExempt`, `OutOfBalanceReleased`, `PaymOutOfBalance`, `PostageGroupID`, `PromptedForInstBillingOption`, `ReceiptDate`, `SmmTMCallListId`, `SOAllocPriority`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CatalogUpSellShown` | int |  | Catalog up sell shown |
| `ContinuityChild` | int |  | Continuity child |
| `ContinuityLineEval` | int |  | Continuity line eval |
| `ContinuityOrder` | int |  | Continuity order |
| `InstallmentOrderSubmitted` | int |  | Installment order submitted |
| `PriceOverride` | int |  | Price override |
| `SalesTable` | bigint |  | Sales table |
| `SourceId` | nvarchar |  | Source ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SalesTable` | [`SalesTable`](09-satis.md#salestable) | matches RecId |

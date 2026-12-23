# Perakende ve Ticaret Modülü

[← Ana sayfa](../README.md) · 32 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`RetailTransactionTable`](#retailtransactiontable) | Mağaza satış işlemi başlığı | 61 |
| [`RetailTransactionSalesTrans`](#retailtransactionsalestrans) | Mağaza satış işleminin ürün satırları | 66 |
| [`RetailTransactionPaymentTrans`](#retailtransactionpaymenttrans) | Mağaza satış işleminin ödemeleri | 33 |
| [`RetailTransactionDiscountTrans`](#retailtransactiondiscounttrans) | Mağaza satış işleminin iskontoları | 12 |
| [`RetailTransactionTaxTrans`](#retailtransactiontaxtrans) | Mağaza satış işleminin vergileri | 11 |
| [`RetailTransactionIncomeExpenseTrans`](#retailtransactionincomeexpensetrans) | Mağaza gelir ve gider işlemleri | 21 |
| [`RetailTransactionTenderDeclarationTrans`](#retailtransactiontenderdeclarationtrans) | Kasa sayım beyanları | 26 |
| [`RetailTransactionBankedTenderTrans`](#retailtransactionbankedtendertrans) | Bankaya yatırılan tutarlar | 28 |
| [`RetailTransactionLoyaltyRewardPointTrans`](#retailtransactionloyaltyrewardpointtrans) | İşlemde kazanılan veya kullanılan puanlar | 20 |
| [`RetailStatementTable`](#retailstatementtable) | Mağaza hesap özeti (ekstre) | 29 |
| [`RetailStatementTrans`](#retailstatementtrans) | Mağaza hesap özetinin satırları | 13 |
| [`RetailStoreTable`](#retailstoretable) | Mağazalar | 17 |
| [`RetailChannelTable`](#retailchanneltable) | Satış kanalları | 9 |
| [`RetailTerminalTable`](#retailterminaltable) | Kasalar (POS terminalleri) | 8 |
| [`RetailStaffTable`](#retailstafftable) | Mağaza çalışanları | 5 |
| [`RetailStoreTenderTypeTable`](#retailstoretendertypetable) | Mağazanın ödeme yöntemleri | 11 |
| [`RetailTenderTypeTable`](#retailtendertypetable) | Ödeme yöntemleri | 3 |
| [`RetailPeriodicDiscount`](#retailperiodicdiscount) | İskontolar ve kampanyalar | 12 |
| [`RetailPeriodicDiscountLine`](#retailperiodicdiscountline) | Kampanyadaki ürünler | 11 |
| [`RetailGiftCardTable`](#retailgiftcardtable) | Hediye kartları | 6 |
| [`RetailGiftCardTransactions`](#retailgiftcardtransactions) | Hediye kartı hareketleri | 11 |
| [`RetailLoyaltyCard`](#retailloyaltycard) | Sadakat kartları | 4 |
| [`RetailLoyaltyScheme`](#retailloyaltyscheme) | Sadakat şemaları | 3 |
| [`RetailLoyaltyCardRewardPointTrans`](#retailloyaltycardrewardpointtrans) | Sadakat puanı hareketleri | 21 |
| [`RetailAssortmentTable`](#retailassortmenttable) | Ürün çeşitleri (assortment) | 5 |
| [`RetailInventTable`](#retailinventtable) | Stokun perakende ayarları | 5 |
| [`RetailInfocodeTable`](#retailinfocodetable) | Bilgi kodları | 5 |
| [`RetailParameters`](#retailparameters) | Perakende parametreleri | 24 |
| [`RetailPosBatchTable`](#retailposbatchtable) | POS vardiyaları | 13 |
| [`RetailCategoryPriceRuleGroup`](#retailcategorypricerulegroup) | Kategori fiyat kuralı grupları | 5 |
| [`MCRCoupon`](#mcrcoupon) | Kuponlar | 2 |
| [`MCRSalesTable`](#mcrsalestable) | Çağrı merkezi sipariş bilgileri | 10 |

## RetailTransactionTable

Mağaza satış işlemi başlığı

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `amountToAccount`, `BatchTerminalId`, `ChannelReferenceId`, `CreatedOffline`, `createdOnPosTerminal`, `FiscalDocumentId`, `FiscalSerialId`, `includedInStatistics`, `incomeExpenseAmount`, `infocodeDiscGroup`, `InvoiceComment`, `itemsPosted`, `numberOfInvoices`, `numberOfItemLines`, `numberOfPaymentLines`, `postAsShipment`, `receiptEmailSent`, `replicated`, `replicationCounterFromOrigin`, `retrievedFromReceiptId`, `roundedAmount`, `salesInvoiceAmount`, `salesOrderAmount`, `salesPaymentDifference`, `sellToContactId`, `SkipAggregation`, `timeWhenTotalPressed`, `timeWhenTransClosed`, `toAccount`, `TotalManualDiscountAmount`, `TotalManualDiscountPercentage`, `transCode`, `wrongShift`, `CustAccountAsync`, `FTCExempt`, `OutOfBalanceReleaseType`, `PaymOutOfBalanceType`, `InstallmentBillingPrompt`, `AllocationPriority`, `TaxCalculationType`, `ValidationStatus`, `ValidationDateTime`, `IsTaxIncludedInPrice`, `SuspendedTransactionId`, `GiftCardActiveFrom`, `GiftCardExpireDate`, `GiftCardIssueAmount`, `GiftCardHistoryDetails`, `GiftCardIdMasked`, `RetailTransactionAggregationFieldList`, `TransactionOrderType`, `BeginDateTime`, `DefaultDimensionStamped`, `IsTaxExemptedForPriceInclusive`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `terminal` | nvarchar |  | Kasa terminali |
| `BatchID` | bigint |  | Parti kimliği |
| `businessDate` | datetime |  | İş günü tarihi |
| `Channel` | bigint |  | Satış kanalı |
| `comment` | nvarchar |  | Yorum |
| `costAmount` | numeric |  | Maliyet tutarı |
| `counter` | int |  | Sayaç |
| `currency` | nvarchar |  | Para birimi |
| `custAccount` | nvarchar |  | Müşteri hesabı |
| `custDiscAmount` | numeric |  | Müşteriye verilen indirim tutarı |
| `CustPurchaseOrder` | nvarchar |  | Müşterinin satınalma siparişi |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `Description` | nvarchar |  | Açıklama |
| `discAmount` | numeric |  | İndirim tutarı |
| `discAmountWithoutTax` | numeric |  | Vergisiz indirim tutarı |
| `DlvMode` | nvarchar |  | Teslim şekli |
| `entryStatus` | int |  | Kayıt durumu (geçerli, iptal) |
| `exchRate` | numeric |  | Döviz kuru |
| `grossAmount` | numeric |  | Brüt tutar |
| `InventLocationId` | nvarchar |  | Depo |
| `InventSiteId` | nvarchar |  | Site (tesis) |
| `invoiceId` | nvarchar |  | Fatura numarası |
| `LogisticsPostalAddress` | bigint |  | Posta adresi |
| `loyaltyCardId` | nvarchar |  | Sadakat kartı |
| `netAmount` | numeric |  | Net tutar |
| `netPrice` | numeric |  | Net fiyat |
| `numberOfItems` | numeric |  | Ürün adedi |
| `openDrawer` | int |  | Kasa çekmecesini aç |
| `Origin` | nvarchar |  | Kaynak |
| `paymentAmount` | numeric |  | Ödeme tutarı |
| `ReceiptDateRequested` | datetime |  | İstenen teslim alma tarihi |
| `receiptEmail` | nvarchar |  | Fişin gönderildiği e-posta |
| `receiptId` | nvarchar |  | Fiş numarası (mağaza) |
| `refundReceiptId` | nvarchar |  | İade edilen fiş |
| `saleIsReturnSale` | int |  | İade mi? |
| `salesOrderId` | nvarchar |  | Satış siparişi kimliği |
| `shift` | nvarchar |  | Vardiya |
| `shiftDate` | datetime |  | Vardiya tarihi |
| `ShippingDateRequested` | datetime |  | İstenen sevk tarihi |
| `staff` | nvarchar |  | Mağaza personeli |
| `statementCode` | nvarchar |  | Hesap özeti kodu |
| `statementId` | nvarchar |  | Hesap özeti numarası |
| `store` | nvarchar |  | Mağaza bilgisi |
| `totalDiscAmount` | numeric |  | Toplam indirim tutarı |
| `transactionId` | nvarchar |  | İşlem numarası |
| `transDate` | datetime |  | Hareket tarihi |
| `transTableId` | int |  | Hareketin tablosu |
| `transTime` | int |  | İşlem saati |
| `type` | int |  | Tür |
| `SourceId` | nvarchar |  | Kaynak kimliği |
| `PriceOverride` | int |  | Fiyat elle değiştirildi |
| `CatalogUpSellShown` | int |  | Katalogda ek satış gösterildi |
| `ContinuityOrder` | int |  | Süreklilik siparişi |
| `ContinuityChild` | int |  | Süreklilik alt siparişi |
| `ContinuityLineEval` | int |  | Süreklilik satırı değerlendirildi |
| `InstallmentOrderSubmitted` | int |  | Taksitli sipariş gönderildi |
| `SalesGroup` | nvarchar |  | Komisyon satış grubu |
| `GiftCardBalance` | numeric |  | Hediye kartı bakiyesi |
| `InvoiceRecId` | bigint |  | Fatura kaydı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `terminal` | [`RetailTerminalTable`](#retailterminaltable) | terminalId ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `LogisticsPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | RecId ile eşleşir |
| `store` | [`RetailStoreTable`](#retailstoretable) | StoreNumber ile eşleşir |
| `SalesGroup` | [`CommissionSalesGroup`](09-satis.md#commissionsalesgroup) | GroupId ile eşleşir |

## RetailTransactionSalesTrans

Mağaza satış işleminin ürün satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `BlockQty`, `Catalog`, `custInvoiceDiscAmount`, `discAmountFromStdPrice`, `discGroupId`, `discOfferId`, `DiscountAmountForPrinting`, `ElectronicDeliveryEmail`, `ElectronicDeliveryEmailContent`, `giftcard`, `infocodeDiscAmount`, `inventStatusSales`, `itemCorrectedLine`, `itemIdScanned`, `itemPostingGroup`, `keyboardItemEntry`, `lineDscAmount`, `LineManualDiscountAmount`, `LineManualDiscountPercentage`, `lineWasDiscounted`, `linkedItemNotOriginal`, `ListingId`, `originalOfLinkedItemList`, `OriginalTaxGroup`, `OriginalTaxItemGroup`, `periodicDiscGroup`, `periodicDiscType`, `PeriodicPercentageDiscount`, `prescriptionId`, `priceChange`, `priceInBarcode`, `pumpId`, `replicated`, `replicationCounterFromOrigin`, `returnLineNum`, `returnNoSale`, `returnStore`, `returnTerminalId`, `section`, `shelf`, `stdNetPrice`, `totalDiscInfoCodeLineNum`, `totalDiscPct`, `totalRoundedAmount`, `unitQty`, `weightItem`, `weightManuallyEntered`, `CustAccountAsync`, `FulfillmentStoreId`, `GiftCardNumber`, `ContinuityScheduleId`, `CustInvoiceTransRecId`, `InstallmentEligible`, `UpSellOrigin`, `UpSellOriginOfferId`, `ParentInventTransId`, `WarehouseLocation`, `LicensePlate`, `InventStatus`, `LinePercentageDiscount`, `ReturnInventDimId`, `PostingCalculatedWMSLocationId`, `TaxOverrideCode`, `IsTaxExemptByTaxOverride`, `GiftCardOperation`, `GiftCardType`, `TenderDiscountAmount`, `TenderDiscountPercentage`, `TaxRatePercent`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `taxGroup` | nvarchar |  | Vergi grubu |
| `TaxItemGroup` | nvarchar |  | Stok vergi grubu |
| `terminalId` | nvarchar |  | Kasa terminali kodu |
| `transactionId` | nvarchar |  | İşlem numarası |
| `store` | nvarchar |  | Mağaza bilgisi |
| `barcode` | nvarchar |  | Barkod |
| `businessDate` | datetime |  | İş günü tarihi |
| `CategoryId` | bigint |  | Kategori kodu |
| `Channel` | bigint |  | Satış kanalı |
| `comment` | nvarchar |  | Yorum |
| `costAmount` | numeric |  | Maliyet tutarı |
| `counter` | int |  | Sayaç |
| `currency` | nvarchar |  | Para birimi |
| `custAccount` | nvarchar |  | Müşteri hesabı |
| `custDiscAmount` | numeric |  | Müşteriye verilen indirim tutarı |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `discAmount` | numeric |  | İndirim tutarı |
| `discAmountWithoutTax` | numeric |  | Vergisiz indirim tutarı |
| `DlvMode` | nvarchar |  | Teslim şekli |
| `InventBatchId` | nvarchar |  | Parti numarası |
| `inventDimId` | nvarchar |  | Stok boyutu kimliği |
| `InventLocationId` | nvarchar |  | Depo |
| `InventSerialId` | nvarchar |  | Seri numarası |
| `InventSiteId` | nvarchar |  | Site (tesis) |
| `inventTransId` | nvarchar |  | Lot kimliği (stok hareketi bağlantısı) |
| `itemId` | nvarchar |  | Stok kodu |
| `lineNum` | numeric |  | Satır numarası |
| `LogisticsPostalAddress` | bigint |  | Posta adresi |
| `netAmount` | numeric |  | Net tutar |
| `netAmountInclTax` | numeric |  | Vergi dahil net tutar |
| `netPrice` | numeric |  | Net fiyat |
| `Origin` | nvarchar |  | Kaynak |
| `originalPrice` | numeric |  | İlk fiyat |
| `periodicDiscAmount` | numeric |  | Kampanya indirimi |
| `price` | numeric |  | Fiyat |
| `purchId` | nvarchar |  | Satınalma siparişi numarası |
| `qty` | numeric |  | Miktar |
| `ReceiptDateRequested` | datetime |  | İstenen teslim alma tarihi |
| `receiptId` | nvarchar |  | Fiş numarası (mağaza) |
| `returnQty` | numeric |  | İade miktarı |
| `returnTransactionId` | nvarchar |  | İade edilen işlem |
| `scaleItem` | int |  | Tartılan ürün |
| `shift` | nvarchar |  | Vardiya |
| `shiftDate` | datetime |  | Vardiya tarihi |
| `ShippingDateRequested` | datetime |  | İstenen sevk tarihi |
| `staffId` | nvarchar |  | Mağaza personeli kodu |
| `statementCode` | nvarchar |  | Hesap özeti kodu |
| `statementId` | nvarchar |  | Hesap özeti numarası |
| `taxAmount` | numeric |  | Vergi tutarı |
| `totalDiscAmount` | numeric |  | Toplam indirim tutarı |
| `transactionCode` | int |  | İşlem kodu |
| `transactionStatus` | int |  | İşlem durumu |
| `transDate` | datetime |  | Hareket tarihi |
| `transTime` | int |  | İşlem saati |
| `unit` | nvarchar |  | Birim |
| `unitPrice` | numeric |  | Birim fiyat |
| `variantId` | nvarchar |  | Varyant numarası |
| `SourceId` | nvarchar |  | Kaynak kimliği |
| `LineType` | int |  | Satır türü |
| `SalesGroup` | nvarchar |  | Komisyon satış grubu |
| `GiftCardBalance` | numeric |  | Hediye kartı bakiyesi |
| `TaxRateType` | nvarchar |  | Vergi oranı türü |
| `TaxExemptPriceInclusiveReductionAmount` | numeric |  | Muafiyette düşülen vergi tutarı |
| `TaxExemptPriceInclusiveOriginalPrice` | numeric |  | Muafiyette ilk vergi dahil fiyat |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |
| `terminalId` | [`RetailTerminalTable`](#retailterminaltable) | terminalId ile eşleşir |
| `store` | [`RetailStoreTable`](#retailstoretable) | StoreNumber ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `InventBatchId` | [`InventBatch`](14-stok.md#inventbatch) | inventBatchId ile eşleşir |
| `inventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `InventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | InventLocationId ile eşleşir |
| `InventSerialId` | [`InventSerial`](14-stok.md#inventserial) | InventSerialId ile eşleşir |
| `LogisticsPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | RecId ile eşleşir |
| `SalesGroup` | [`CommissionSalesGroup`](09-satis.md#commissionsalesgroup) | GroupId ile eşleşir |

## RetailTransactionPaymentTrans

Mağaza satış işleminin ödemeleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `authenticationCode`, `changeLine`, `creditVoucherId`, `managerKeyLive`, `messageNum`, `paymentAuthorization`, `replicated`, `replicationCounterFromOrigin`, `sigCapData`, `IsCaptureFailed`, `paymentCardToken`, `IsPaymentCaptured`, `VoidStatus`, `AuthorizedAmount`, `PaymentRefRecId`, `CardPaymentAccountId`, `CreditCardProcessorStatus`, `IsCustomerAccountFloorLimitUsed`, `IsLinkedRefund`, `LinkedPaymentStore`, `LinkedPaymentTerminalId`, `LinkedPaymentTransactionId`, `LinkedPaymentLineNumber`, `LinkedPaymentCurrency`, `RefundableAmount`, `PaymentCaptureToken`, `LinkedPaymentRefRecId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `amountCur` | numeric |  | İşlem para birimiyle tutar |
| `amountMST` | numeric |  | Şirket para birimiyle tutar |
| `amountTendered` | numeric |  | Alınan ödeme tutarı |
| `businessDate` | datetime |  | İş günü tarihi |
| `cardOrAccount` | nvarchar |  | Kart veya hesap numarası (maskeli) |
| `cardTypeId` | nvarchar |  | Kart türü |
| `Channel` | bigint |  | Satış kanalı |
| `counter` | int |  | Sayaç |
| `currency` | nvarchar |  | Para birimi |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `exchRate` | numeric |  | Döviz kuru |
| `exchRateMST` | numeric |  | Şirket para birimi kuru |
| `giftCardId` | nvarchar |  | Hediye kartı numarası |
| `isPrepayment` | int |  | Avans mı? |
| `lineNum` | numeric |  | Satır numarası |
| `loyaltyCardId` | nvarchar |  | Sadakat kartı |
| `Origin` | nvarchar |  | Kaynak |
| `qty` | numeric |  | Miktar |
| `receiptId` | nvarchar |  | Fiş numarası (mağaza) |
| `shift` | nvarchar |  | Vardiya |
| `shiftDate` | datetime |  | Vardiya tarihi |
| `staff` | nvarchar |  | Mağaza personeli |
| `statementCode` | nvarchar |  | Hesap özeti kodu |
| `statementId` | nvarchar |  | Hesap özeti numarası |
| `store` | nvarchar |  | Mağaza bilgisi |
| `tenderType` | nvarchar |  | Ödeme yöntemi türü |
| `terminal` | nvarchar |  | Kasa terminali |
| `transactionId` | nvarchar |  | İşlem numarası |
| `transactionStatus` | int |  | İşlem durumu |
| `transDate` | datetime |  | Hareket tarihi |
| `transTime` | int |  | İşlem saati |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `store` | [`RetailStoreTable`](#retailstoretable) | StoreNumber ile eşleşir |
| `terminal` | [`RetailTerminalTable`](#retailterminaltable) | terminalId ile eşleşir |

## RetailTransactionDiscountTrans

Mağaza satış işleminin iskontoları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `CustomerDiscountType`, `DealPrice`, `DiscountAmount`, `DiscountCost`, `DiscountOriginType`, `ManualDiscountType`, `PeriodicDiscountOfferId`, `ReplicationCounterFromOrigin`, `BundleId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Amount` | numeric |  | Tutar |
| `Channel` | bigint |  | Satış kanalı |
| `DiscountCode` | nvarchar |  | İndirim kodu |
| `LineNum` | numeric |  | Satır numarası |
| `Origin` | nvarchar |  | Kaynak |
| `Percentage` | numeric |  | Yüzde |
| `SaleLineNum` | numeric |  | Satış satırı numarası |
| `StoreId` | nvarchar |  | Mağaza kodu |
| `TerminalId` | nvarchar |  | Kasa terminali kodu |
| `TransactionId` | nvarchar |  | İşlem numarası |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `StoreId` | [`RetailStoreTable`](#retailstoretable) | StoreNumber ile eşleşir |
| `TerminalId` | [`RetailTerminalTable`](#retailterminaltable) | terminalId ile eşleşir |

## RetailTransactionTaxTrans

Mağaza satış işleminin vergileri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `IsIncludedInPrice`, `replicationCounterFromOrigin`, `TaxPercentage`, `IsExempt`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Amount` | numeric |  | Tutar |
| `Channel` | bigint |  | Satış kanalı |
| `Origin` | nvarchar |  | Kaynak |
| `SaleLineNum` | numeric |  | Satış satırı numarası |
| `StoreId` | nvarchar |  | Mağaza kodu |
| `TaxCode` | nvarchar |  | Vergi kodu |
| `TerminalId` | nvarchar |  | Kasa terminali kodu |
| `TransactionId` | nvarchar |  | İşlem numarası |
| `TaxBaseAmount` | numeric |  | Vergi matrahı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `StoreId` | [`RetailStoreTable`](#retailstoretable) | StoreNumber ile eşleşir |
| `TaxCode` | [`TaxTable`](07-vergi.md#taxtable) | TaxCode ile eşleşir |
| `TerminalId` | [`RetailTerminalTable`](#retailterminaltable) | terminalId ile eşleşir |

## RetailTransactionIncomeExpenseTrans

Mağaza gelir ve gider işlemleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `incomeExepenseAccount`, `replicated`, `replicationCounterFromOrigin`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `accountType` | int |  | Hesap türü |
| `amount` | numeric |  | Tutar |
| `businessDate` | datetime |  | İş günü tarihi |
| `Channel` | bigint |  | Satış kanalı |
| `counter` | int |  | Sayaç |
| `lineNum` | numeric |  | Satır numarası |
| `Origin` | nvarchar |  | Kaynak |
| `receiptId` | nvarchar |  | Fiş numarası (mağaza) |
| `shift` | nvarchar |  | Vardiya |
| `shiftDate` | datetime |  | Vardiya tarihi |
| `staff` | nvarchar |  | Mağaza personeli |
| `statementCode` | nvarchar |  | Hesap özeti kodu |
| `statementId` | nvarchar |  | Hesap özeti numarası |
| `store` | nvarchar |  | Mağaza bilgisi |
| `terminal` | nvarchar |  | Kasa terminali |
| `transactionId` | nvarchar |  | İşlem numarası |
| `transactionStatus` | int |  | İşlem durumu |
| `transDate` | datetime |  | Hareket tarihi |
| `transTime` | int |  | İşlem saati |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `store` | [`RetailStoreTable`](#retailstoretable) | StoreNumber ile eşleşir |
| `terminal` | [`RetailTerminalTable`](#retailterminaltable) | terminalId ile eşleşir |

## RetailTransactionTenderDeclarationTrans

Kasa sayım beyanları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `POSCurrency`, `cardId`, `replicated`, `replicationCounterFromOrigin`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `amountCur` | numeric |  | İşlem para birimiyle tutar |
| `amountMST` | numeric |  | Şirket para birimiyle tutar |
| `amountTendered` | numeric |  | Alınan ödeme tutarı |
| `businessDate` | datetime |  | İş günü tarihi |
| `Channel` | bigint |  | Satış kanalı |
| `currency` | nvarchar |  | Para birimi |
| `exchRate` | numeric |  | Döviz kuru |
| `exchRateMST` | numeric |  | Şirket para birimi kuru |
| `lineNum` | numeric |  | Satır numarası |
| `Origin` | nvarchar |  | Kaynak |
| `qty` | numeric |  | Miktar |
| `receiptId` | nvarchar |  | Fiş numarası (mağaza) |
| `shift` | nvarchar |  | Vardiya |
| `shiftDate` | datetime |  | Vardiya tarihi |
| `staff` | nvarchar |  | Mağaza personeli |
| `statementCode` | nvarchar |  | Hesap özeti kodu |
| `statementId` | nvarchar |  | Hesap özeti numarası |
| `store` | nvarchar |  | Mağaza bilgisi |
| `tenderType` | nvarchar |  | Ödeme yöntemi türü |
| `terminal` | nvarchar |  | Kasa terminali |
| `transactionId` | nvarchar |  | İşlem numarası |
| `transactionStatus` | int |  | İşlem durumu |
| `transDate` | datetime |  | Hareket tarihi |
| `transTime` | int |  | İşlem saati |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `store` | [`RetailStoreTable`](#retailstoretable) | StoreNumber ile eşleşir |
| `terminal` | [`RetailTerminalTable`](#retailterminaltable) | terminalId ile eşleşir |

## RetailTransactionBankedTenderTrans

Bankaya yatırılan tutarlar

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `amountCurPOS`, `amountMSTPOS`, `amountTenderedPOS`, `BankBagNo`, `ChangeLine`, `ManagersKeyLive`, `MessageNum`, `Replicated`, `replicationCounterFromOrigin`, `statusType`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AmountCur` | numeric |  | İşlem para birimiyle tutar |
| `amountMST` | numeric |  | Şirket para birimiyle tutar |
| `AmountTendered` | numeric |  | Alınan ödeme tutarı |
| `businessDate` | datetime |  | İş günü tarihi |
| `CardorAccount` | nvarchar |  | Kart veya hesap numarası (maskeli) |
| `CardTypeId` | nvarchar |  | Kart türü |
| `Channel` | bigint |  | Satış kanalı |
| `Counter` | numeric |  | Sayaç |
| `Currency` | nvarchar |  | Para birimi |
| `ExchRate` | numeric |  | Döviz kuru |
| `exchRateMST` | numeric |  | Şirket para birimi kuru |
| `LineNum` | numeric |  | Satır numarası |
| `Origin` | nvarchar |  | Kaynak |
| `Qty` | numeric |  | Miktar |
| `Shift` | nvarchar |  | Vardiya |
| `ShiftDate` | datetime |  | Vardiya tarihi |
| `Staff` | nvarchar |  | Mağaza personeli |
| `StatementCode` | nvarchar |  | Hesap özeti kodu |
| `StatementId` | nvarchar |  | Hesap özeti numarası |
| `Store` | nvarchar |  | Mağaza bilgisi |
| `TenderType` | nvarchar |  | Ödeme yöntemi türü |
| `Terminal` | nvarchar |  | Kasa terminali |
| `TransactionId` | nvarchar |  | İşlem numarası |
| `TransactionStatus` | int |  | İşlem durumu |
| `TransDate` | datetime |  | Hareket tarihi |
| `TransTime` | int |  | İşlem saati |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `Currency` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `Store` | [`RetailStoreTable`](#retailstoretable) | StoreNumber ile eşleşir |
| `Terminal` | [`RetailTerminalTable`](#retailterminaltable) | terminalId ile eşleşir |

## RetailTransactionLoyaltyRewardPointTrans

İşlemde kazanılan veya kullanılan puanlar

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `replicationCounterFromOrigin`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Affiliation` | bigint |  | Bağlı üyelik grubu |
| `CardNumber` | nvarchar |  | Kart numarası |
| `Channel` | bigint |  | Satış kanalı |
| `CustAccount` | nvarchar |  | Müşteri hesabı |
| `EntryDate` | datetime |  | Giriş tarihi |
| `EntryTime` | int |  | Giriş saati |
| `EntryType` | int |  | Kayıt türü |
| `ExpirationDate` | datetime |  | Geçerlilik bitiş tarihi |
| `LineNum` | numeric |  | Satır numarası |
| `LoyaltyTier` | bigint |  | Sadakat seviyesi |
| `ReceiptId` | nvarchar |  | Fiş numarası (mağaza) |
| `RewardPoint` | bigint |  | Sadakat puanı |
| `RewardPointAmountQty` | numeric |  | Sadakat puanı veya tutarı |
| `StaffId` | nvarchar |  | Mağaza personeli kodu |
| `storeId` | nvarchar |  | Mağaza kodu |
| `terminalId` | nvarchar |  | Kasa terminali kodu |
| `transactionId` | nvarchar |  | İşlem numarası |
| `RetailTransactionSalesTransLineNum` | numeric |  | Mağaza işleminin satır numarası |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CustAccount` | [`CustTable`](04-musteri.md#custtable) | AccountNum ile eşleşir |
| `storeId` | [`RetailStoreTable`](#retailstoretable) | StoreNumber ile eşleşir |
| `terminalId` | [`RetailTerminalTable`](#retailterminaltable) | terminalId ile eşleşir |

## RetailStatementTable

Mağaza hesap özeti (ekstre)

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `calculatedDate`, `CalculatedLines`, `calculatedTime`, `debugMode`, `postedTime`, `postingDate`, `replicationCounter`, `shiftId`, `skipConfirmation`, `staffOrTerminal`, `statementDate`, `stmtCalcInfoLog`, `stmtPostInfoLog`, `transFromDate`, `transFromTime`, `transToDate`, `transToTime`, `PostingStatus`, `PostingErrorCode`, `PostingErrorMessage`, `PostingErrorStatus`, `EodCodeVersion`, `PostingBatchJobId`, `StatementType`, `AggregateBeforePosting`, `CreationVersionIndicator`, `stmtCalcBatchEndTime`, `DisableCountingRequired`, `DisableTransactionConsistencyChecker`, `MaxNumberOfThreadsCustomerOrder`, `AggregatedTransactionsBundleSize`, `StmtAutoSettleCustomerDeposit`, `UseChannelCashManagementReconciliation`, `LastAttemptToClear`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `closingMethod` | int |  | Kapatma yöntemi |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `postedDate` | datetime |  | Kaydetme tarihi |
| `recalculate` | int |  | Yeniden hesapla |
| `shiftDate` | datetime |  | Vardiya tarihi |
| `statementId` | nvarchar |  | Hesap özeti numarası |
| `statementMethod` | int |  | Hesap özeti yöntemi |
| `storeId` | nvarchar |  | Mağaza kodu |
| `PaymentStatus` | int |  | Ödeme durumu |
| `IgnoreReturnLink` | int |  | İade bağlantısını yok say |
| `startAmountCalculation` | int |  | Açılış kasa tutarı |
| `oneStatementPerDay` | int |  | Günde tek hesap özeti |
| `bankDropCalculation` | int |  | Kasa açığını bankaya yatırma hesabı |
| `tenderDeclarationCalculation` | int |  | Ödeme beyanı hesaplama |
| `ReserveInventoryDuringStatementCalculation` | int |  | Hesap özeti hesaplanırken stoku rezerve et |
| `SkipAggregationForReturns` | int |  | İadelerde toplulaştırmayı atla |
| `RecalculateDimensionsOnPostingError` | int |  | Kayıt hatasında boyutları yeniden hesapla |
| `OfferLedgerDimension` | bigint |  | Kampanya indirimi hesabı |
| `MixMatchLedgerDimension` | bigint |  | Karma kampanya hesabı |
| `MultiBuyLedgerDimension` | bigint |  | Çoklu alım indirimi hesabı |
| `ThresholdLedgerDimension` | bigint |  | Alt sınır hesabı |
| `autosettle` | int |  | Otomatik kapatma |
| `PrepaymentLedgerDimension` | bigint |  | Avans hesabı |
| `PrePaymentLedgerJournalName` | nvarchar |  | Avans günlüğü adı |
| `GiftcardItem` | nvarchar |  | Hediye kartı ürünü |
| `TaxOnGiftCards` | int |  | Hediye kartında vergi |
| `UseFinancialDimensionFromReturnStore` | int |  | İadede iade mağazasının mali boyutu mu kullanılsın? |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `storeId` | [`RetailStoreTable`](#retailstoretable) | StoreNumber ile eşleşir |

## RetailStatementTrans

Mağaza hesap özetinin satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `addedToDrawer`, `bankedAmount`, `bankedAmountMST`, `bankedAmountStore`, `cardFeeAmount`, `changeTender`, `countedAmount`, `countedAmountMST`, `countedAmountStore`, `differenceAmount`, `differenceAmountMST`, `differenceAmountStore`, `inDrawerAtEndOfDay`, `orderInvoiceAmount`, `orderInvoiceAmountMST`, `realExchRate`, `removedFromDrawer`, `replicationCounter`, `safeAmount`, `safeAmountMST`, `safeAmountStore`, `storeExchRate`, `transAmount`, `transAmountInMST`, `transAmountStore`, `uniqueShiftId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `cardTypeId` | nvarchar |  | Kart türü |
| `currency` | nvarchar |  | Para birimi |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `lineNum` | numeric |  | Satır numarası |
| `postedDate` | datetime |  | Kaydetme tarihi |
| `staffId` | nvarchar |  | Mağaza personeli kodu |
| `statementCode` | nvarchar |  | Hesap özeti kodu |
| `statementId` | nvarchar |  | Hesap özeti numarası |
| `storeId` | nvarchar |  | Mağaza kodu |
| `tenderTypeId` | nvarchar |  | Ödeme yöntemi kodu |
| `terminalId` | nvarchar |  | Kasa terminali kodu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `storeId` | [`RetailStoreTable`](#retailstoretable) | StoreNumber ile eşleşir |
| `terminalId` | [`RetailTerminalTable`](#retailterminaltable) | terminalId ile eşleşir |

## RetailStoreTable

Mağazalar

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `createLabelsForZeroPrice`, `DatabaseName`, `functionalityProfile`, `generatesItemLabels`, `generatesShelfLabels`, `hideTrainingMode`, `InventLocationIdForCustomerOrder`, `inventoryLookup`, `maximumPostingDifference`, `maximumTextLengthOnReceipt`, `maxRoundingAmount`, `maxRoundingTaxAmount`, `maxShiftDifferenceAmount`, `maxTransactionDifferenceAmount`, `numberOfTopOrBottomLines`, `OfflineProfile`, `Password`, `poItemFilter`, `removeAddTender`, `replicationCounter`, `RetailReqPlanIdSched`, `RoundingAccountLedgerDimension`, `roundingTaxAccount`, `separateStmtPerStaffTerminal`, `serviceChargePct`, `serviceChargePrompt`, `SQLServerName`, `stmtCalcBatchEndTime`, `stmtPostAsBusinessDay`, `TaxGroupDataAreaId`, `TaxOverrideGroup`, `UseCustomerBasedTax`, `UseDefaultCustAccount`, `UseDestinationBasedTax`, `EFTStoreNumber`, `IsCallCenter`, `LinkedCallCenter`, `UseCustomerBasedTaxExemption`, `IsSpokeChannel`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `taxGroup` | nvarchar |  | Vergi grubu |
| `closingMethod` | int |  | Kapatma yöntemi |
| `cultureName` | nvarchar |  | Dil ve bölge ayarı |
| `itemIdOnReceipt` | int |  | Fişteki stok kodu |
| `oneStatementPerDay` | int |  | Günde tek hesap özeti |
| `openFrom` | int |  | Açılış saati |
| `openTo` | int |  | Kapanış saati |
| `phone` | nvarchar |  | Telefon |
| `statementMethod` | int |  | Hesap özeti yöntemi |
| `StoreNumber` | nvarchar |  | Mağaza numarası |
| `TaxIdentificationNumber` | nvarchar |  | Vergi kimlik numarası (mağaza) |
| `tenderDeclarationCalculation` | int |  | Ödeme beyanı hesaplama |
| `UserName` | nvarchar |  | Kullanıcı adı |
| `layoutId` | nvarchar |  | Yerleşim kimliği |
| `startAmountCalculation` | int |  | Açılış kasa tutarı |
| `bankDropCalculation` | int |  | Kasa açığını bankaya yatırma hesabı |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## RetailChannelTable

Satış kanalları

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `ChannelTimeZone`, `ChannelTimeZoneInfoId`, `ChannelType`, `DefaultCustAccount`, `DefaultCustDataAreaId`, `EventNotificationProfileId`, `inventLocationDataAreaId`, `OMOperatingUnitID`, `PriceIncludesSalesTax`, `StoreArea`, `TransactionServiceProfile`, `DisplayTaxPerTaxComponent`, `RetailChannelId`, `ManualAccept`, `RetailReturnPolicyChannel`, `CalcExemptTaxesForPriceInclusive`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CategoryHierarchy` | bigint |  | Kategori hiyerarşisi |
| `Currency` | nvarchar |  | Para birimi |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `InstanceRelationType` | bigint |  | Kaydın gerçek (alt) tablo numarası |
| `inventLocation` | nvarchar |  | Depo kaydı |
| `Payment` | nvarchar |  | Ödeme koşulu |
| `PaymMode` | nvarchar |  | Ödeme yöntemi |
| `InventSiteId` | nvarchar |  | Site (tesis) |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `Currency` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `Payment` | [`PaymTerm`](05-satici.md#paymterm) | PaymTermId ile eşleşir |
| `PaymMode` | [`CustPaymModeTable`](04-musteri.md#custpaymmodetable) | PaymMode ile eşleşir |
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | SiteId ile eşleşir |

## RetailTerminalTable

Kasalar (POS terminalleri)

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `autoLogoffTimeout`, `closingStatus`, `ConcessionVendaccount`, `ConcessionVendaccountDataAreaId`, `customerDisplayText1`, `customerDisplayText2`, `EFTStoreRecId`, `EFTTenderTypeIdDefault`, `EFTTerminalId`, `exitAfterEachTransaction`, `hardwareProfile`, `ipAddress`, `managerKeyOnReturn`, `maxDisplayTextLength`, `maxReceiptTextLength`, `notActive`, `numberOfTopBottomLines`, `onlyTotalInSuspendedTransaction`, `openDrawerAtLILO`, `printVATRefundChecks`, `receiptBarcode`, `receiptPrintingDefaultOff`, `receiptSetupLocation`, `returnInTransaction`, `slipIfReturn`, `standAlone`, `StoreRecId`, `terminalStatement`, `updateServicePort`, `visualProfile`, `FiscalDocumentSeries`, `RetailTerminalOperationMode`, `SelectHardwareStationOnTendering`, `OfflineDatabaseProfile`, `SupportOffline`, `EftTestMode`, `CreateRecording`, `PlaybackRecording`, `autoExitMethod`, `RunFullSyncOnTerminalUpgrade`, `CardNotPresentProcessingConfiguration`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `itemIdOnReceipt` | int |  | Fişteki stok kodu |
| `layoutId` | nvarchar |  | Yerleşim kimliği |
| `location` | nvarchar |  | Konum |
| `name` | nvarchar |  | Ad |
| `numberSequenceGroupId` | nvarchar |  | Numara serisi grubu kodu |
| `terminalId` | nvarchar |  | Kasa terminali kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |

## RetailStaffTable

Mağaza çalışanları

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `changePassword`, `continueOnTSErrors`, `employmentType`, `Image`, `nameOnReceipt`, `password`, `passwordData`, `ExternalIdentityName`, `ExternalIdentityId`, `ExternalIdentitySubId`, `passwordSalt`, `PasswordHashAlgorithm`, `PasswordLastChangedDateTime`, `ExternalIdentityAlias`, `tmpExternalIdentityPassword`, `tmpExternalIdentityAlias`, `PasswordLastUpdatedOperation`, `LegacyLocalContext`, `LegacyRegKeyData2Value`, `LegacyPasswordData`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `blocked` | int |  | Bloke durumu |
| `cultureName` | nvarchar |  | Dil ve bölge ayarı |
| `staffId` | nvarchar |  | Mağaza personeli kodu |
| `layoutId` | nvarchar |  | Yerleşim kimliği |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## RetailStoreTenderTypeTable

Mağazanın ödeme yöntemleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `changeTenderId`, `aboveMinimumTenderId`, `AccountTypeGiftCardCompany`, `ActiveAccount`, `allowFloat`, `allowOvertender`, `allowReturnNegative`, `allowUndertender`, `askForDate`, `BankBagAccountType`, `BankBagLedgerDimension`, `changeLineOnReceipt`, `checkPayee`, `compressPaymentEntries`, `ConnectorName`, `countingRequired`, `DiffAccBigDiffLedgerDimension`, `DifferenceAccLedgerDimension`, `endorseCheck`, `endorsmentLine1`, `endorsmentLine2`, `frontOfCheck`, `function`, `GiftCardItemId`, `GiftCardCashOutThreshold`, `HideCardInputDetailsInPOS`, `LedgerDimensionGiftCardCompany`, `lineNumInTransaction`, `maxCountingDifference`, `maximumAmountAllowed`, `maximumAmountEntered`, `maximumOvertenderAmount`, `maxNormalDifferenceAmount`, `maxRecount`, `minimumAmountAllowed`, `minimumAmountEntered`, `minimumChangeAmount`, `multiplyInTenderOperations`, `payAccountBill`, `posCountEntries`, `posOperation`, `rounding`, `roundingMethod`, `SafeAccLedgerDimension`, `safeAccountType`, `safeActiveAccount`, `seekAuthorization`, `sigCapEnabled`, `sigCapMinAmount`, `slipBackInPrinter`, `slipFrontInPrinter`, `takenToBank`, `takenToSafe`, `undertenderAmount`, `bankTransactionType`, `LegacyConnectorName`, `CashDrawerLimitEnabled`, `CashDrawerLimit`, `RestrictReturnsWithoutReceipt`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `accountType` | int |  | Hesap türü |
| `Channel` | bigint |  | Satış kanalı |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `GiftCardCompany` | nvarchar |  | Hediye kartının şirketi |
| `LedgerDimension` | bigint |  | Hesap ve boyut birleşimi (LedgerDimension) |
| `name` | nvarchar |  | Ad |
| `openDrawer` | int |  | Kasa çekmecesini aç |
| `PaymTermId` | nvarchar |  | Ödeme koşulu kodu |
| `tenderTypeId` | nvarchar |  | Ödeme yöntemi kodu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |
| `PaymTermId` | [`PaymTerm`](05-satici.md#paymterm) | PaymTermId ile eşleşir |

## RetailTenderTypeTable

Ödeme yöntemleri

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `defaultFunction`, `SAFTStandardVATCode`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | nvarchar |  | Ad |
| `tenderTypeId` | nvarchar |  | Ödeme yöntemi kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## RetailPeriodicDiscount

İskontolar ve kampanyalar

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ConcurrencyMode`, `DateValidationType`, `Disclaimer`, `DiscountLedgerDimension`, `DiscountPercentValue`, `PeriodicDiscountType`, `ValidationPeriodId`, `PricingPriorityNumber`, `PrintDescriptionOnFiscalReceipt`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `Description` | nvarchar |  | Açıklama |
| `DiscountCode` | bigint |  | İndirim kodu |
| `InstanceRelationType` | bigint |  | Kaydın gerçek (alt) tablo numarası |
| `IsDiscountCodeRequired` | int |  | İndirim kodu gerekli mi? |
| `Name` | nvarchar |  | Ad |
| `OfferId` | nvarchar |  | Kampanya kimliği |
| `Status` | int |  | Durum |
| `ValidFrom` | datetime |  | Geçerlilik başlangıcı |
| `ValidTo` | datetime |  | Geçerlilik sonu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |

## RetailPeriodicDiscountLine

Kampanyadaki ürünler

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `DiscountPercentOrValue`, `RetailGroupMemberLine`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `InstanceRelationType` | bigint |  | Kaydın gerçek (alt) tablo numarası |
| `IsDiscountCodeRequired` | int |  | İndirim kodu gerekli mi? |
| `LineNum` | numeric |  | Satır numarası |
| `Name` | nvarchar |  | Ad |
| `OfferId` | nvarchar |  | Kampanya kimliği |
| `Status` | int |  | Durum |
| `UnitOfMeasure` | bigint |  | Ölçü birimi |
| `LineType` | int |  | Satır türü |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## RetailGiftCardTable

Hediye kartları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `entryId`, `MCRGiftCardType`, `replicationCounter`, `reserved`, `reservedByChannel`, `reservedByTerminalId`, `FaceValue`, `MaxBalanceMST`, `MinReloadMST`, `NonReloadable`, `OneTimeRedemption`, `ReservedByTransactionId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `currencyCode` | nvarchar |  | Para birimi kodu |
| `ActiveFrom` | datetime |  | Etkinlik başlangıcı |
| `ExpiryDate` | datetime |  | Son kullanma tarihi |
| `Status` | int |  | Durum |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## RetailGiftCardTransactions

Hediye kartı hareketleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `MCRInventTransId`, `MCRInvoiceAccount`, `MCRSalesId`, `operation`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `amount` | numeric |  | Tutar |
| `cardNumber` | nvarchar |  | Kart numarası |
| `Channel` | bigint |  | Satış kanalı |
| `receiptId` | nvarchar |  | Fiş numarası (mağaza) |
| `staffId` | nvarchar |  | Mağaza personeli kodu |
| `terminalId` | nvarchar |  | Kasa terminali kodu |
| `transactionId` | nvarchar |  | İşlem numarası |
| `transDate` | datetime |  | Hareket tarihi |
| `transTime` | int |  | İşlem saati |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `terminalId` | [`RetailTerminalTable`](#retailterminaltable) | terminalId ile eşleşir |

## RetailLoyaltyCard

Sadakat kartları

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `ReplacementCard`, `OMOperatingUnitId`, `LoyaltyEnrollmentDate`, `LoyaltyBlockedDate`, `LoyaltyEnrollmentTime`, `LoyaltyEnrollmentDateLocal`, `LoyaltyEnrollmentTimeLocal`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CardNumber` | nvarchar |  | Kart numarası |
| `CardTenderType` | int |  | Kart ödeme türü |
| `Party` | bigint |  | Taraf (kişi veya kuruluş kaydı) |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `Party` | [`DirPartyTable`](22-kurulus-adres.md#dirpartytable) | RecId ile eşleşir |

## RetailLoyaltyScheme

Sadakat şemaları

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `LoyaltySchemeId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Affiliation` | bigint |  | Bağlı üyelik grubu |
| `Description` | nvarchar |  | Açıklama |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## RetailLoyaltyCardRewardPointTrans

Sadakat puanı hareketleri

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `AdjustmentId`, `CustAccountDataAreaId`, `LoyaltyTransactionType`, `loyaltyTransDataAreaId`, `LoyaltyTransLineNum`, `Remaining`, `SalesLineLineNum`, `NonTransactionalActivityId`, `LoyaltyOtherActivityTypeId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Affiliation` | bigint |  | Bağlı üyelik grubu |
| `CardNumber` | nvarchar |  | Kart numarası |
| `Channel` | bigint |  | Satış kanalı |
| `CustAccount` | nvarchar |  | Müşteri hesabı |
| `EntryDate` | datetime |  | Giriş tarihi |
| `EntryTime` | int |  | Giriş saati |
| `EntryType` | int |  | Kayıt türü |
| `ExpirationDate` | datetime |  | Geçerlilik bitiş tarihi |
| `LoyaltyTier` | bigint |  | Sadakat seviyesi |
| `ReceiptId` | nvarchar |  | Fiş numarası (mağaza) |
| `RewardPoint` | bigint |  | Sadakat puanı |
| `RewardPointAmountQty` | numeric |  | Sadakat puanı veya tutarı |
| `SalesId` | nvarchar |  | Satış siparişi numarası |
| `StaffId` | nvarchar |  | Mağaza personeli kodu |
| `storeId` | nvarchar |  | Mağaza kodu |
| `terminalId` | nvarchar |  | Kasa terminali kodu |
| `transactionId` | nvarchar |  | İşlem numarası |
| `RetailTransactionSalesTransLineNum` | numeric |  | Mağaza işleminin satır numarası |
| `StartDate` | datetime |  | Başlangıç tarihi |
| `CardTenderType` | int |  | Kart ödeme türü |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CustAccount` | [`CustTable`](04-musteri.md#custtable) | AccountNum ile eşleşir |
| `SalesId` | [`SalesTable`](09-satis.md#salestable) | SalesId ile eşleşir |
| `storeId` | [`RetailStoreTable`](#retailstoretable) | StoreNumber ile eşleşir |
| `terminalId` | [`RetailTerminalTable`](#retailterminaltable) | terminalId ile eşleşir |

## RetailAssortmentTable

Ürün çeşitleri (assortment)

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `AssortmentID`, `PublishedDateTime`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `name` | nvarchar |  | Ad |
| `Status` | int |  | Durum |
| `ValidFrom` | datetime |  | Geçerlilik başlangıcı |
| `ValidTo` | datetime |  | Geçerlilik sonu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## RetailInventTable

Stokun perakende ayarları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `baseComparisonUnitCode`, `blockedOnPOS`, `dateBlocked`, `dateToActivateItem`, `dateToBeBlocked`, `keyingInPrice`, `keyingInQty`, `lifeFrom`, `lifeTo`, `mustKeyInComment`, `noDiscountAllowed`, `PrintVariantsShelfLabels`, `qtyBecomesNegative`, `seasonCode`, `useEanStandardBarcode`, `zeroPriceValid`, `LabelAttribute1`, `LabelAttribute2`, `LabelAttribute3`, `LabelAttribute4`, `LabelAttribute5`, `noManualDiscountAllowed`, `noPeriodicDiscountAllowed`, `noTenderDiscountsAllowed`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BarcodeSetupId` | nvarchar |  | Barkod ayarı |
| `itemId` | nvarchar |  | Stok kodu |
| `scaleItem` | int |  | Tartılan ürün |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## RetailInfocodeTable

Bilgi kodları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `infocodeId`, `inputRequired`, `inputType`, `linkedInfocodeId`, `maximumValue`, `minimumValue`, `oncePerTransaction`, `printInputNameOnReceipt`, `printInputOnReceipt`, `printPromptOnReceipt`, `prompt`, `randomCounter`, `randomFactor`, `RetailUseInfocode`, `PrintDescriptionOnReceipt`, `isMultiLineText`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `description` | nvarchar |  | Açıklama |
| `maximumLength` | int |  | En fazla uzunluk |
| `minimumLength` | int |  | En az uzunluk |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## RetailParameters

Perakende parametreleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `mixAndMatchActivityType`, `AccountExportProfile`, `aggregateBeforePosting`, `ApplyDiscountsToPriceKeyedIn`, `ApplyDiscountsToPriceOverrides`, `BuyersPushRespectAssortments`, `CancellationCharge`, `CancellationChargeCode`, `CrossDockingRespectAssortments`, `defaultCustomerPosting`, `defaultInventJournalName`, `DefaultJournalName4CategoryPrice`, `DefaultOrdertype`, `DefaultRCashJournalName`, `DiscountAccountLedgerDimension`, `DiscountAlgorithmMode`, `discountOfferActivityType`, `EANLicenseNo`, `ElectronicDeliveryModeCode`, `EventNotificationProfileId`, `GiftCardLedgerJournalName`, `InventLocationIdForInventory`, `InventLocationIdForPurchaseOrder`, `InventLocationIdForSalesOrder`, `ItemLabelLastAction`, `ItemLabelsForNegativeStock`, `itemSalesStatisticsOn`, `JournalNameForKitPricing`, `ledgerAccountType`, `MaxBestDealStepCount`, `maxSalesOrdersPerTask`, `MCRGiftCardVoidJournalName`, `MinimumDepositForSalesOrder`, `MinimumPasswordLength`, `multibuyActivityType`, `NumberOfPasswordsRemembered`, `OverRideSystemLookup`, `parallelSOPosting`, `paymentStatistics`, `PickUpDeliveryModeCode`, `postBankedSum`, `postCustDisc`, `postInfocodeDisc`, `postLineDisc`, `postPeriodicDisc`, `PostSafeSum`, `postSalesOrderWhenPaid`, `postTotalDisc`, `receiptEmailFilename`, `receiptEmailSubject`, `receiptEmailText`, `receiptOption`, `ReplenishmentAssortmentsCoverageDays`, `RequireNumericChar`, `RequireSpecialChar`, `RequireUppercase`, `ShelfLabelLastAction`, `ShippingChargeCode`, `staffStatistics`, `systemInUse`, `terminalStatistics`, `TotalDiscountLedgerDimension`, `UseDefaultLedgerAccount`, `WishListInvitationEmailId`, `GiftCardClosingLedgerDimension`, `ItemLabelSetupMissingAction`, `UseGiftCardPolicies`, `LockoutThreshold`, `LockoutDuration`, `LoginCounterResetDuration`, `PasswordExpiryInterval`, `PasswordExpiryNotificationThreshold`, `RefundShippingAmtWithoutAppr`, `RefundShippingCharges`, `RecommendationsModelId`, `RecommendationsModelName`, `EnableProductRecommendations`, `RecommendationsActiveBuildType`, `RecommendationsActiveBuildCreatedDate`, `FbtModelId`, `FbtModelName`, `FbtActiveBuildType`, `FbtActiveBuildCreatedDate`, `HoldTogetherForDiscountRounding`, `CarryOutDeliveryModeCode`, `CustomerAttributeGroup`, `ClientBookAttributeGroup`, `CouponBarcodeSetupId`, `SAFTERFileFormatMappingId`, `DisableCountingRequired`, `GrandTotalJournalArchiveERFileFormatMappingId`, `MaxNumberOfStatementsPostInParallel`, `MaxNumberOfThreadsCustomerOrder`, `AggregatedTransactionsBundleSize`, `AllowExchangeOnReturnOrders`, `AllowConcludeGiftCardTransactionsWhenOffline`, `TaxCalculationBehavior`, `UseAdvancedAutoCharges`, `GiftCardInquiryPrintHistoryCount`, `DisableTransactionConsistencyChecker`, `EnableReturnsForMultipleOrderInvoices`, `MaxNumberOfThreadsConsistencyChecker`, `ChargeOverrideReasonCode`, `PostPeriodicDiscountForOrders`, `UseRTSForOnlineOrderCreation`, `UseSessionDateForCalculatingPricesAndDiscounts`, `DefaultBatchIdOnSaleForCustomerOrder`, `UseDefaultBatchIdOnSaleForCustomerOrder`, `UseDefaultBatchIdOnSaleForCashAndCarrySales`, `DefaultBatchIdOnSaleForCashAndCarrySales`, `DisablePostRoundingDifference`, `ShowOnlyCarrierOptionsForShipOrders`, `AsyncOrdersEditHoldCode`, `TenderLedgerDimension`, `EnableChannelReturnPolicies`, `StmtAutoSettleCustomerDeposit`, `CustomerOrderTaxCalculationBehavior`, `AllowConcludeCreditMemoTransactionsWhenOffline`, `StmtUseChannelCashManagementReconciliation`, `InventoryAvailabilityQuantityReturnType`, `UseSalesStoreDimensions`, `InventoryEnableAutomaticValidation`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PrePaymentLedgerJournalName` | nvarchar |  | Avans günlüğü adı |
| `autoSettle` | int |  | Otomatik kapatma |
| `detailSummary` | int |  | Ayrıntı veya özet |
| `ExpirationDate` | int |  | Geçerlilik bitiş tarihi |
| `GiftCardCompany` | nvarchar |  | Hediye kartının şirketi |
| `GiftcardItem` | nvarchar |  | Hediye kartı ürünü |
| `key` | int |  | Anahtar |
| `MixMatchLedgerDimension` | bigint |  | Karma kampanya hesabı |
| `MultiBuyLedgerDimension` | bigint |  | Çoklu alım indirimi hesabı |
| `OfferLedgerDimension` | bigint |  | Kampanya indirimi hesabı |
| `Payment` | nvarchar |  | Ödeme koşulu |
| `PaymMode` | nvarchar |  | Ödeme yöntemi |
| `PrepaymentLedgerDimension` | bigint |  | Avans hesabı |
| `ReturnDispositionCodeId` | nvarchar |  | İade değerlendirme kodu (satır) |
| `ThresholdLedgerDimension` | bigint |  | Alt sınır hesabı |
| `DlvMode` | bigint |  | Teslim şekli |
| `ReserveInventoryDuringStatementCalculation` | int |  | Hesap özeti hesaplanırken stoku rezerve et |
| `TaxOnGiftCards` | int |  | Hediye kartında vergi |
| `RecalculateDimensionsOnPostingError` | int |  | Kayıt hatasında boyutları yeniden hesapla |
| `SkipAggregationForReturns` | int |  | İadelerde toplulaştırmayı atla |
| `UseFinancialDimensionFromReturnStore` | int |  | İadede iade mağazasının mali boyutu mu kullanılsın? |
| `IgnoreReturnLink` | int |  | İade bağlantısını yok say |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `Payment` | [`PaymTerm`](05-satici.md#paymterm) | PaymTermId ile eşleşir |
| `PaymMode` | [`CustPaymModeTable`](04-musteri.md#custpaymmodetable) | PaymMode ile eşleşir |
| `ReturnDispositionCodeId` | [`ReturnDispositionCode`](09-satis.md#returndispositioncode) | DispositionCodeId ile eşleşir |
| `DlvMode` | [`DlvMode`](09-satis.md#dlvmode) | Code ile eşleşir |

## RetailPosBatchTable

POS vardiyaları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `CancellationCharges`, `CloseDate`, `CloseDateTimeUtc`, `ClosedAtTerminal`, `CloseTime`, `CustomersCount`, `CustomerOrdersCanceled`, `CustomerOrdersEdited`, `CustomerOrdersPlaced`, `CustomerOrdersVoidedLines`, `DepositCollected`, `DepositRedeemed`, `DepositRefunded`, `DiscountTotal`, `LogonsCount`, `NoSaleCount`, `PaidToAccountTotal`, `ReplicationCounter`, `ReturnsTotal`, `RoundedAmountTotal`, `SalesCount`, `SalesTotal`, `StartDateTimeUtc`, `TaxTotal`, `TransactionsCount`, `VoidsCount`, `GoodsSoldQty`, `PriceOverrideTotal`, `ReceiptCopiesCount`, `ReceiptCopiesTotal`, `ReturnsCount`, `ReturnsGrandTotal`, `SalesGrandTotal`, `ServicesSoldQty`, `SuspendedCount`, `SuspendedTotal`, `TrainingCount`, `TrainingTotal`, `GiftCardsTotal`, `GiftCardCashOutTotal`, `ReceiptsCount`, `SalesTotalIncludingTax`, `SalesTotalExcludingTax`, `VoidedSalesTotal`, `ShiftReturnsTotal`, `ShiftSalesTotal`, `ChargeTotal`, `ZeroSalesCount`, `HasPendingOfflineTransactions`, `Error`, `ErrorCode`, `ErrorCodeDateTime`, `ErrorCodeEditUser`, `MarkForFinancialStatement`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TerminalId` | nvarchar |  | Kasa terminali kodu |
| `BatchID` | bigint |  | Parti kimliği |
| `Channel` | bigint |  | Satış kanalı |
| `Origin` | nvarchar |  | Kaynak |
| `Posted` | int |  | Kaydedildi |
| `StaffId` | nvarchar |  | Mağaza personeli kodu |
| `StartDate` | datetime |  | Başlangıç tarihi |
| `StartTime` | int |  | Başlama saati |
| `StatementId` | nvarchar |  | Hesap özeti numarası |
| `Status` | int |  | Durum |
| `StoreId` | nvarchar |  | Mağaza kodu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `TerminalId` | [`RetailTerminalTable`](#retailterminaltable) | terminalId ile eşleşir |
| `StoreId` | [`RetailStoreTable`](#retailstoretable) | StoreNumber ile eşleşir |

## RetailCategoryPriceRuleGroup

Kategori fiyat kuralı grupları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `EcoResCategoryHierarchy`, `SaveAddData`, `SaveBasePrice`, `SaveInventCost`, `SaveOtherGroupPrice`, `SaveSalesPrice`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar |  | Kod |
| `Description` | nvarchar |  | Açıklama |
| `PriceGroupId` | nvarchar |  | Fiyat grubu kodu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PriceGroupId` | [`PriceDiscGroup`](10-fiyat.md#pricediscgroup) | GroupId ile eşleşir |

## MCRCoupon

Kuponlar

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `MCRCouponDesc`, `MCRCouponExpDate`, `MCRCouponId`, `MCRCouponNumber`, `MCRCouponOrign`, `MCRCouponParentId`, `MCRCouponRedemptionRate`, `MCRCouponVoided`, `MCRCustomerSpecific`, `MCREnabled`, `MCRExclusive`, `MCRFromDate`, `MCRIncludeExcludeCatalog`, `MCRIncludeExcludeItem`, `MCRManufacturerCoupon`, `MCROneTimeUse`, `MCRReissue`, `MCRToDate`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## MCRSalesTable

Çağrı merkezi sipariş bilgileri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `FTCExempt`, `OutOfBalanceReleased`, `PaymOutOfBalance`, `PostageGroupID`, `PromptedForInstBillingOption`, `ReceiptDate`, `SmmTMCallListId`, `SOAllocPriority`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CatalogUpSellShown` | int |  | Katalogda ek satış gösterildi |
| `ContinuityChild` | int |  | Süreklilik alt siparişi |
| `ContinuityLineEval` | int |  | Süreklilik satırı değerlendirildi |
| `ContinuityOrder` | int |  | Süreklilik siparişi |
| `InstallmentOrderSubmitted` | int |  | Taksitli sipariş gönderildi |
| `PriceOverride` | int |  | Fiyat elle değiştirildi |
| `SalesTable` | bigint |  | Satış siparişi kaydı |
| `SourceId` | nvarchar |  | Kaynak kimliği |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SalesTable` | [`SalesTable`](09-satis.md#salestable) | RecId ile eşleşir |

# Vergi Modülü

[← Ana sayfa](../README.md) · 24 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`TaxTable`](#taxtable) | Vergi kodları | 46 |
| [`TaxData`](#taxdata) | Vergi oranları | 10 |
| [`TaxTrans`](#taxtrans) | Kaydedilmiş vergi hareketleri | 58 |
| [`TaxUncommitted`](#taxuncommitted) | Henüz kaydedilmemiş belge vergileri | 53 |
| [`TaxGroupHeading`](#taxgroupheading) | Müşteri ve satıcı vergi grupları | 5 |
| [`TaxGroupData`](#taxgroupdata) | Vergi grubundaki vergi kodları | 9 |
| [`TaxItemGroupHeading`](#taxitemgroupheading) | Stok vergi grupları | 4 |
| [`TaxOnItem`](#taxonitem) | Stok vergi grubundaki vergi kodları | 5 |
| [`TaxLedgerAccountGroup`](#taxledgeraccountgroup) | Vergi muhasebe kayıt grupları | 8 |
| [`TaxPeriodHead`](#taxperiodhead) | Vergi dönemleri | 9 |
| [`TaxReportPeriod`](#taxreportperiod) | Vergi beyan dönemleri | 6 |
| [`TaxReportVoucher`](#taxreportvoucher) | Vergi mahsup fişleri | 10 |
| [`TaxAuthorityAddress`](#taxauthorityaddress) | Vergi daireleri | 18 |
| [`TaxExemptCodeTable`](#taxexemptcodetable) | Vergi muafiyet kodları | 4 |
| [`TaxVATNumTable`](#taxvatnumtable) | Vergi muafiyet (KDV) numaraları | 5 |
| [`TaxReportCollection`](#taxreportcollection) | Vergi beyan kodları | 5 |
| [`TaxCollectLimit`](#taxcollectlimit) | Vergi tutarı alt ve üst sınırları | 5 |
| [`TaxParameters`](#taxparameters) | Vergi parametreleri | 8 |
| [`TaxTransGeneralJournalAccountEntry`](#taxtransgeneraljournalaccountentry) | Vergi hareketi ile muhasebe satırı bağlantısı | 9 |
| [`TaxWithholdTable`](#taxwithholdtable) | Stopaj kodları | 7 |
| [`TaxWithholdData`](#taxwithholddata) | Stopaj oranları | 6 |
| [`TaxWithholdGroupHeading`](#taxwithholdgroupheading) | Stopaj grupları | 3 |
| [`TaxWithholdGroupData`](#taxwithholdgroupdata) | Stopaj grubundaki kodlar | 4 |
| [`TaxWithholdTrans`](#taxwithholdtrans) | Stopaj hareketleri | 16 |

## TaxTable

Vergi kodları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `TaxPackagingSort`, `RetailSAFTStandardVATCode`, `RetailPrintCode`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TaxCode` | nvarchar |  | Vergi kodu |
| `ExcludeFromInvoice` | int |  | Faturada gösterilmesin mi? |
| `NegativeTax` | int |  | Eksi vergi |
| `NotEUSalesList` | int |  | AB satış listesine girmesin mi? |
| `PaymentTaxCode` | nvarchar |  | Ödemede kullanılacak vergi kodu |
| `PrintCode` | nvarchar |  | Yazdırma kodu |
| `RepFieldBaseIncoming` | int |  | Rapor kodu: vergili alış matrahı |
| `RepFieldBaseIncomingCreditNote` | int |  | Rapor kodu: vergili alış matrahı, iade |
| `RepFieldBaseOutgoing` | int |  | Rapor kodu: vergili satış matrahı |
| `RepFieldBaseOutgoingCreditNote` | int |  | Rapor kodu: vergili satış matrahı, iade |
| `RepFieldBaseUseTax` | int |  | Rapor kodu: sorumlu sıfatıyla KDV matrahı |
| `RepFieldBaseUseTaxCreditNote` | int |  | Rapor kodu: sorumlu sıfatıyla KDV matrahı, iade |
| `RepFieldBaseUseTaxOffset` | int |  | Rapor kodu: sorumlu sıfatıyla KDV matrahı karşılığı |
| `RepFieldBaseUseTaxOffsetCreditNote` | int |  | Rapor kodu: sorumlu sıfatıyla KDV matrahı karşılığı, iade |
| `RepFieldTaxFreeBuy` | int |  | Rapor kodu: vergisiz alış |
| `RepFieldTaxFreeBuyCreditNote` | int |  | Rapor kodu: vergisiz alış, iade |
| `RepFieldTaxFreeSales` | int |  | Rapor kodu: vergisiz satış |
| `RepFieldTaxFreeSalesCreditNote` | int |  | Rapor kodu: vergisiz satış, iade |
| `RepFieldTaxIncoming` | int |  | Rapor kodu: indirilecek KDV |
| `RepFieldTaxIncomingCreditNote` | int |  | Rapor kodu: indirilecek KDV, iade |
| `RepFieldTaxOutgoing` | int |  | Rapor kodu: hesaplanan KDV |
| `RepFieldTaxOutgoingCreditNote` | int |  | Rapor kodu: hesaplanan KDV, iade |
| `RepFieldUseTax` | int |  | Rapor kodu: sorumlu sıfatıyla KDV |
| `RepFieldUseTaxCreditNote` | int |  | Rapor kodu: sorumlu sıfatıyla KDV, iade |
| `RepFieldUseTaxOffset` | int |  | Rapor kodu: sorumlu sıfatıyla KDV karşılığı |
| `RepFieldUseTaxOffsetCreditNote` | int |  | Rapor kodu: sorumlu sıfatıyla KDV karşılığı, iade |
| `TaxAccountGroup` | nvarchar |  | Vergi hesap grubu |
| `TaxBase` | int |  | Vergi esası |
| `TaxCalcMethod` | int |  | Vergi hesaplama yöntemi |
| `TaxCountryRegionType` | int |  | Ülke türü (yurt içi, AB, diğer) |
| `TaxCurrencyCode` | nvarchar |  | Vergi para birimi |
| `TaxIncludeInTax` | int |  | Başka verginin matrahına girsin mi? |
| `TaxJurisdictionCode` | nvarchar |  | Vergi yetki alanı |
| `TaxLimitBase` | int |  | Vergi sınırının hangi tutara göre uygulanacağı |
| `TaxName` | nvarchar |  | Vergi adı |
| `TaxOnTax` | nvarchar |  | Vergi üzerinden vergi |
| `TaxPackagingTax` | int |  | Ambalaj vergisi mi? |
| `TaxPeriod` | nvarchar |  | Vergi dönemi |
| `TaxPurchaseTax` | int |  | Satınalma vergisi mi? |
| `TaxRoundOff` | numeric |  | Vergi yuvarlaması |
| `TaxRoundOffType` | int |  | Yuvarlama yöntemi |
| `TaxUnit` | nvarchar |  | Vergi birimi |
| `TaxWriteSelection` | int |  | Belgelerde nasıl yazılacağı |
| `UnrealizedTax` | int |  | Gerçekleşmemiş vergi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## TaxData

Vergi oranları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `TaxSubstitutionMarkupValue`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PrintCode` | nvarchar |  | Yazdırma kodu |
| `TaxCode` | nvarchar |  | Vergi kodu |
| `TaxFromDate` | datetime |  | Verginin başlangıç tarihi |
| `TaxLimitMax` | numeric |  | Vergi üst sınırı |
| `TaxLimitMin` | numeric |  | Vergi alt sınırı |
| `TaxToDate` | datetime |  | Verginin bitiş tarihi |
| `TaxValue` | numeric |  | Vergi oranı |
| `VATExemptPct` | numeric |  | Vergi muafiyet yüzdesi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `TaxCode` | [`TaxTable`](#taxtable) | TaxCode ile eşleşir |

## TaxTrans

Kaydedilmiş vergi hareketleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `EUROTriangulation` | int |  | Euro üzerinden çapraz kur |
| `ExemptCode` | nvarchar |  | Muafiyet kodu |
| `ExemptTax` | int |  | Vergiden muaf |
| `HeadingTableId` | int |  | Üst kaydın tablosu |
| `IntracomVAT` | int |  | AB içi KDV |
| `InventTransId` | nvarchar |  | Lot kimliği (stok hareketi bağlantısı) |
| `InvoiceId` | nvarchar |  | Fatura numarası |
| `JournalNum` | nvarchar |  | Günlük numarası |
| `PostponeVAT` | int |  | Vergiyi ertele |
| `PrintCode` | nvarchar |  | Yazdırma kodu |
| `RealizedDate` | datetime |  | Gerçekleşen tarih |
| `Source` | int |  | Kaynağı |
| `SourceBaseAmountCur` | numeric |  | Vergi matrahı (işlem para birimi) |
| `SourceBaseAmountCurRegulated` | numeric |  | Düzenlenen vergi matrahı (işlem para birimi) |
| `SourceCurrencyCode` | nvarchar |  | Kaynak para birimi |
| `SourceDocumentLine` | bigint |  | Kaynak belge satırı kaydı |
| `SourceRecId` | bigint |  | Kaynak kayıt |
| `SourceRegulateAmountCur` | numeric |  | Düzenlenen kaynak vergi tutarı |
| `SourceTableId` | int |  | Kaynak tablo |
| `SourceTaxAmountCur` | numeric |  | Kaynak vergi tutarı (işlem para birimi) |
| `statementId` | nvarchar |  | Hesap özeti numarası |
| `TaxAmount` | numeric |  | Vergi tutarı |
| `TaxAmountCur` | numeric |  | Vergi tutarı (işlem para birimi) |
| `TaxAmountRep` | numeric |  | Vergi tutarı (raporlama) |
| `TaxAutogenerated` | int |  | Vergi otomatik oluştu |
| `TaxBaseAmount` | numeric |  | Vergi matrahı |
| `TaxBaseAmountCur` | numeric |  | Vergi matrahı (işlem para birimi) |
| `TaxBaseAmountRep` | numeric |  | Vergi matrahı (raporlama) |
| `TaxBaseQty` | numeric |  | Vergi matrahı miktarı |
| `TaxBook` | bigint |  | Vergi defteri |
| `TaxBookSection` | bigint |  | Vergi defteri bölümü |
| `TaxCode` | nvarchar |  | Vergi kodu |
| `TaxDirection` | int |  | Vergi yönü |
| `TaxGroup` | nvarchar |  | Vergi grubu |
| `TaxInCostPrice` | numeric |  | Maliyete eklenen vergi |
| `TaxInCostPriceCur` | numeric |  | Maliyete eklenen vergi (işlem para birimi) |
| `TaxInCostPriceRep` | numeric |  | Maliyete eklenen vergi (raporlama) |
| `TaxInCostPriceMST` | numeric |  | Maliyete eklenen vergi (şirket para birimi) |
| `TaxInCostPriceRegulated` | numeric |  | Maliyete eklenen düzenlenmiş vergi |
| `TaxItemGroup` | nvarchar |  | Stok vergi grubu |
| `TaxJurisdictionCode` | nvarchar |  | Vergi yetki alanı |
| `TaxObligationCompany` | int |  | Vergi yükümlüsü şirket |
| `TaxOrigin` | int |  | Verginin kaynağı |
| `TaxPeriod` | nvarchar |  | Vergi dönemi |
| `TaxPrintDetail` | int |  | Vergiyi ayrıntılı yazdır |
| `TaxRepCounter` | int |  | Vergi beyan sayacı |
| `TaxTransRefRecId` | bigint |  | Vergi hareketinin kaydı |
| `TaxValue` | numeric |  | Vergi oranı |
| `TransDate` | datetime |  | Hareket tarihi |
| `UnrealizedTax` | int |  | Gerçekleşmemiş vergi |
| `UnrealizedTaxExt` | int |  | Ertelenmiş vergi ek kaydı |
| `Voucher` | nvarchar |  | Fiş numarası |
| `TaxAccountType` | int |  | Vergi hesabı türü |
| `TaxID` | bigint |  | Vergi kimlik numarası |
| `VATExemptPct` | numeric |  | Vergi muafiyet yüzdesi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `JournalNum` | [`LedgerJournalTable`](01-genel-muhasebe.md#ledgerjournaltable) | JournalNum ile eşleşir |
| `SourceCurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | RecId ile eşleşir |
| `TaxCode` | [`TaxTable`](#taxtable) | TaxCode ile eşleşir |
| `TaxGroup` | [`TaxGroupHeading`](#taxgroupheading) | TaxGroup ile eşleşir |
| `TaxItemGroup` | [`TaxItemGroupHeading`](#taxitemgroupheading) | TaxItemGroup ile eşleşir |

## TaxUncommitted

Henüz kaydedilmemiş belge vergileri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `CalculationDate`, `ExchangeRateSourceBaseAmountRegulated`, `ExchangeRateSourceRegulateAmount`, `ExchangeRateTaxAmount`, `ExchangeRateTaxBaseAmount`, `HeadingRecId`, `IsOffset`, `ManualInsertedTax`, `OperationLedgerDimension`, `OperationPostingType`, `SourceBaseAmountCurCalculated`, `SourceBaseAmountCurRaw`, `SourceTaxAmountCurReal`, `TaxBaseAmountOrig`, `TaxBaseAmountRaw`, `TaxCodeCombinationId`, `TaxLimitReached`, `TaxReports`, `Warning`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SourceCurrencyCode` | nvarchar |  | Kaynak para birimi |
| `Company` | nvarchar |  | Şirket |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `EUROTriangulation` | int |  | Euro üzerinden çapraz kur |
| `ExchRate` | numeric |  | Döviz kuru |
| `ExchRateSecond` | numeric |  | İkinci kur |
| `ExemptTax` | int |  | Vergiden muaf |
| `HeadingTableId` | int |  | Üst kaydın tablosu |
| `IntracomVAT` | int |  | AB içi KDV |
| `InventTransId` | nvarchar |  | Lot kimliği (stok hareketi bağlantısı) |
| `InvoiceId` | nvarchar |  | Fatura numarası |
| `InvoiceRecId` | bigint |  | Fatura kaydı |
| `IsDeleted` | int |  | Silindi mi? |
| `LedgerDimension` | bigint |  | Hesap ve boyut birleşimi (LedgerDimension) |
| `NegativeTax` | int |  | Eksi vergi |
| `Posted` | int |  | Kaydedildi |
| `PostponeVAT` | int |  | Vergiyi ertele |
| `Prepayment` | int |  | Avans (peşin ödeme) |
| `Source` | int |  | Kaynağı |
| `SourceBaseAmountCur` | numeric |  | Vergi matrahı (işlem para birimi) |
| `SourceBaseAmountCurRegulated` | numeric |  | Düzenlenen vergi matrahı (işlem para birimi) |
| `SourceDocumentLine` | bigint |  | Kaynak belge satırı kaydı |
| `SourceRecId` | bigint |  | Kaynak kayıt |
| `SourceRegulateAmountCur` | numeric |  | Düzenlenen kaynak vergi tutarı |
| `SourceTableId` | int |  | Kaynak tablo |
| `SourceTaxAmountCur` | numeric |  | Kaynak vergi tutarı (işlem para birimi) |
| `TaxAmount` | numeric |  | Vergi tutarı |
| `TaxAmountCur` | numeric |  | Vergi tutarı (işlem para birimi) |
| `TaxAmountRep` | numeric |  | Vergi tutarı (raporlama) |
| `TaxAutogenerated` | int |  | Vergi otomatik oluştu |
| `TaxBaseAmount` | numeric |  | Vergi matrahı |
| `TaxBaseAmountCur` | numeric |  | Vergi matrahı (işlem para birimi) |
| `TaxBaseAmountRep` | numeric |  | Vergi matrahı (raporlama) |
| `TaxBaseQty` | numeric |  | Vergi matrahı miktarı |
| `TaxCode` | nvarchar |  | Vergi kodu |
| `TaxDirection` | int |  | Vergi yönü |
| `TaxGroup` | nvarchar |  | Vergi grubu |
| `TaxInCostPrice` | numeric |  | Maliyete eklenen vergi |
| `TaxInCostPriceCur` | numeric |  | Maliyete eklenen vergi (işlem para birimi) |
| `TaxInCostPriceRep` | numeric |  | Maliyete eklenen vergi (raporlama) |
| `TaxInCostPriceMST` | numeric |  | Maliyete eklenen vergi (şirket para birimi) |
| `TaxInCostPriceRegulated` | numeric |  | Maliyete eklenen düzenlenmiş vergi |
| `TaxItemGroup` | nvarchar |  | Stok vergi grubu |
| `TaxOffsetUseTaxLedgerDimension` | bigint |  | Kullanım vergisi karşı hesabı |
| `TaxOrigin` | int |  | Verginin kaynağı |
| `TransDate` | datetime |  | Hareket tarihi |
| `Txt` | nvarchar |  | Açıklama metni |
| `UnrealizedTax` | int |  | Gerçekleşmemiş vergi |
| `Voucher` | nvarchar |  | Fiş numarası |
| `ReportingCurrencyExchRateSecondary` | numeric |  | Raporlama ikinci kuru |
| `ReportingCurrencyExchRate` | numeric |  | Raporlama döviz kuru |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SourceCurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | RecId ile eşleşir |
| `TaxCode` | [`TaxTable`](#taxtable) | TaxCode ile eşleşir |
| `TaxGroup` | [`TaxGroupHeading`](#taxgroupheading) | TaxGroup ile eşleşir |
| `TaxItemGroup` | [`TaxItemGroupHeading`](#taxitemgroupheading) | TaxItemGroup ile eşleşir |

## TaxGroupHeading

Müşteri ve satıcı vergi grupları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `MCRCity`, `MCRCountry`, `MCRCounty`, `MCRState`, `MCRZipCode`, `SearchField1`, `SearchField2`, `TaxGroupRounding`, `TaxGroupSetup`, `TaxReverseOnCashDisc`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TaxGroup` | nvarchar |  | Vergi grubu |
| `TaxGroupName` | nvarchar |  | Vergi grubu adı |
| `TaxPrintDetail` | int |  | Vergiyi ayrıntılı yazdır |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## TaxGroupData

Vergi grubundaki vergi kodları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ExemptTax` | int |  | Vergiden muaf |
| `IntracomVAT` | int |  | AB içi KDV |
| `TaxCode` | nvarchar |  | Vergi kodu |
| `TaxExemptCode` | nvarchar |  | Vergi muafiyet kodu |
| `TaxGroup` | nvarchar |  | Vergi grubu |
| `UseTax` | int |  | Kullanım vergisi mi? |
| `ReverseCharge` | int |  | Tevkifat (ters yükümlülük) mı? |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `TaxCode` | [`TaxTable`](#taxtable) | TaxCode ile eşleşir |
| `TaxGroup` | [`TaxGroupHeading`](#taxgroupheading) | TaxGroup ile eşleşir |

## TaxItemGroupHeading

Stok vergi grupları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `EUSalesListType`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Name` | nvarchar |  | Ad |
| `TaxItemGroup` | nvarchar |  | Stok vergi grubu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## TaxOnItem

Stok vergi grubundaki vergi kodları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TaxCode` | nvarchar |  | Vergi kodu |
| `TaxExemptCode` | nvarchar |  | Vergi muafiyet kodu |
| `TaxItemGroup` | nvarchar |  | Stok vergi grubu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `TaxCode` | [`TaxTable`](#taxtable) | TaxCode ile eşleşir |
| `TaxItemGroup` | [`TaxItemGroupHeading`](#taxitemgroupheading) | TaxItemGroup ile eşleşir |

## TaxLedgerAccountGroup

Vergi muhasebe kayıt grupları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `CashDiscountIncomingLedgerDimension`, `CashDiscountOutgoingLedgerDimension`, `PennyDifferenceCustomerLedgerDimension`, `PennyDifferenceVendorLedgerDimension`, `TaxFreePercentLedgerDimension`, `TaxIncomingDifferenceLedgerDimension`, `TaxIncomingDiffOffsetLedgerDimension`, `TaxOutgoingDifferenceLedgerDimension`, `TaxOutgoingDiffOffsetLedgerDimension`, `TaxUnrealizedPayablesLedgerDimension`, `TaxUnrealizedReceivablesLedgerDimension`, `TaxUseTaxLedgerDimension`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Name` | nvarchar |  | Ad |
| `TaxAccountGroup` | nvarchar |  | Vergi hesap grubu |
| `TaxIncomingLedgerDimension` | bigint |  | İndirilecek vergi hesabı |
| `TaxOffsetUseTaxLedgerDimension` | bigint |  | Kullanım vergisi karşı hesabı |
| `TaxOutgoingLedgerDimension` | bigint |  | Hesaplanan vergi hesabı |
| `TaxReportLedgerDimension` | bigint |  | Vergi beyan hesabı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## TaxPeriodHead

Vergi dönemleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `PaymentCode`, `UseBatch`, `NotGenerateOffsetTaxTrans`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Name` | nvarchar |  | Ad |
| `PeriodUnit` | int |  | Dönem birimi |
| `QtyUnit` | int |  | Miktar birimi |
| `TaxAuthority` | nvarchar |  | Vergi dairesi |
| `TaxCode` | nvarchar |  | Vergi kodu |
| `TaxPeriod` | nvarchar |  | Vergi dönemi |
| `TaxID` | bigint |  | Vergi kimlik numarası |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## TaxReportPeriod

Vergi beyan dönemleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `LastPageNumPurch`, `LastPageNumSales`, `LastPeriod`, `VersionNum`, `SettlementPeriodInProcessBy`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Closed` | int |  | Kapalı |
| `FromDate` | datetime |  | Başlangıç günü |
| `TaxPeriod` | nvarchar |  | Vergi dönemi |
| `ToDate` | datetime |  | Bitiş günü |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## TaxReportVoucher

Vergi mahsup fişleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `Corrections`, `TaxRepVersion`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FromDate` | datetime |  | Başlangıç günü |
| `Reversed` | int |  | Ters kaydı yapıldı |
| `TaxPeriod` | nvarchar |  | Vergi dönemi |
| `TaxRepCounter` | int |  | Vergi beyan sayacı |
| `ToDate` | datetime |  | Bitiş günü |
| `TraceNum` | nvarchar |  | İzleme numarası |
| `TransDate` | datetime |  | Hareket tarihi |
| `Voucher` | nvarchar |  | Fiş numarası |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## TaxAuthorityAddress

Vergi daireleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `PrintBlankPage`, `RoundOffGainLedgerDimension`, `RoundOffLossLedgerDimension`, `RoundOffType`, `SeparateTaxSummary`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccountNum` | nvarchar |  | Hesap numarası (cari veya hesap kodu) |
| `CellularPhone` | nvarchar |  | Cep telefonu |
| `Email` | nvarchar |  | E-posta |
| `Location` | bigint |  | Konum |
| `Name` | nvarchar |  | Ad |
| `Pager` | nvarchar |  | Çağrı cihazı |
| `Phone` | nvarchar |  | Telefon |
| `PhoneLocal` | nvarchar |  | Dahili telefon |
| `RoundOff` | numeric |  | Yuvarlama |
| `SMS` | nvarchar |  | SMS numarası |
| `TaxAuthority` | nvarchar |  | Vergi dairesi |
| `TaxAuthorityId` | nvarchar |  | Vergi dairesi |
| `TaxReportLayout` | int |  | Vergi raporu düzeni |
| `TeleFax` | nvarchar |  | Faks |
| `Telex` | nvarchar |  | Teleks |
| `URL` | nvarchar |  | Web adresi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## TaxExemptCodeTable

Vergi muafiyet kodları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `ExemptCode` | nvarchar |  | Muafiyet kodu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## TaxVATNumTable

Vergi muafiyet (KDV) numaraları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CountryRegionId` | nvarchar |  | Ülke veya bölge |
| `Name` | nvarchar |  | Ad |
| `VATNum` | nvarchar |  | Vergi numarası |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CountryRegionId` | [`LogisticsAddressCountryRegion`](22-kurulus-adres.md#logisticsaddresscountryregion) | CountryRegionId ile eşleşir |

## TaxReportCollection

Vergi beyan kodları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `TaxCorrections`, `TaxReportField`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `Name` | nvarchar |  | Ad |
| `TaxReportLayout` | int |  | Vergi raporu düzeni |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## TaxCollectLimit

Vergi tutarı alt ve üst sınırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `TaxMax`, `TaxMin`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TaxCode` | nvarchar |  | Vergi kodu |
| `TaxFromDate` | datetime |  | Verginin başlangıç tarihi |
| `TaxToDate` | datetime |  | Verginin bitiş tarihi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `TaxCode` | [`TaxTable`](#taxtable) | TaxCode ile eşleşir |

## TaxParameters

Vergi parametreleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `AllowDuplicates`, `CalculatePrinciple`, `CashDiscOnInvoice`, `CheckIntersection`, `ConditionalTax`, `JournalInclTax`, `MandatoryTaxDirection`, `MCRAutoTaxSearch`, `PurchTaxOnOperations`, `ReportAdjustment`, `ReverseOnCashDisc`, `SalesTaxPayableExchangeRateType`, `SalesTaxReceivableExchangeRateType`, `TaxBranchEnabled`, `TaxCalculationDateType`, `TaxLessCashDisc`, `TaxOnOverpayment`, `TaxSpecifyLine`, `FactureJournalFormatMappingID`, `TaxCurConvPath`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Key` | int |  | Anahtar |
| `TaxGroup` | nvarchar |  | Vergi grubu |
| `TaxItemGroup` | nvarchar |  | Stok vergi grubu |
| `TaxObligationCompany` | int |  | Vergi yükümlüsü şirket |
| `ValidateTaxCode` | int |  | Vergi kodunu denetle |
| `DelayTaxCalculation` | int |  | Vergiyi sonradan hesapla |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `TaxGroup` | [`TaxGroupHeading`](#taxgroupheading) | TaxGroup ile eşleşir |
| `TaxItemGroup` | [`TaxItemGroupHeading`](#taxitemgroupheading) | TaxItemGroup ile eşleşir |

## TaxTransGeneralJournalAccountEntry

Vergi hareketi ile muhasebe satırı bağlantısı

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `TaxTrans`, `TaxTransRelationship`, `TaxUncommitted`, `MonetaryAmountType`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GeneralJournalAccountEntry` | bigint |  | Muhasebe satırı |
| `LedgerDimension` | bigint |  | Hesap ve boyut birleşimi (LedgerDimension) |
| `AccountingCurrencyAmount` | numeric |  | Şirket para birimiyle tutar |
| `SubledgerJournalAccountEntry` | bigint |  | Alt defter satırı |
| `TransactionCurrency` | nvarchar |  | İşlem para birimi |
| `TransactionCurrencyAmount` | numeric |  | İşlem para birimiyle tutarı |
| `AllocationFactor` | numeric |  | Dağıtım katsayısı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `GeneralJournalAccountEntry` | [`GeneralJournalAccountEntry`](01-genel-muhasebe.md#generaljournalaccountentry) | RecId ile eşleşir |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |
| `SubledgerJournalAccountEntry` | [`SubledgerJournalAccountEntry`](01-genel-muhasebe.md#subledgerjournalaccountentry) | RecId ile eşleşir |
| `TransactionCurrency` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |

## TaxWithholdTable

Stopaj kodları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `TaxWithhold770Form`, `TaxWithholdBaseType`, `TaxWithholdReasonCode`, `TaxWithholdRecipient`, `TaxWithholdRoundOff`, `TaxWithholdRoundOffType`, `TaxWithholdServiceType`, `TaxWithholdSource`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `LedgerDimension` | bigint |  | Hesap ve boyut birleşimi (LedgerDimension) |
| `TaxReportLedgerDimension` | bigint |  | Vergi beyan hesabı |
| `TaxWithholdCode` | nvarchar |  | Stopaj kodu |
| `TaxWithholdName` | nvarchar |  | Stopaj adı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |

## TaxWithholdData

Stopaj oranları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `TaxWithholdExclude`, `TaxWithholdLimitMax`, `TaxWithholdLimitMin`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TaxWithholdCode` | nvarchar |  | Stopaj kodu |
| `TaxWithholdFromDate` | datetime |  | Stopaj başlangıç tarihi |
| `TaxWithholdToDate` | datetime |  | Stopaj bitiş tarihi |
| `TaxWithholdValue` | numeric |  | Stopaj oranı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## TaxWithholdGroupHeading

Stopaj grupları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `TaxWithholdGroupName`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TaxWithholdGroup` | nvarchar |  | Stopaj grubu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## TaxWithholdGroupData

Stopaj grubundaki kodlar

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TaxWithholdCode` | nvarchar |  | Stopaj kodu |
| `TaxWithholdGroup` | nvarchar |  | Stopaj grubu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## TaxWithholdTrans

Stopaj hareketleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `CompetenceDate`, `CustTransInvoiceId`, `CustTransPaymId`, `ExemptedAmount`, `InvoiceBaseAmount`, `InvoiceCurrency`, `InvoiceExemptedAmount`, `InvoiceNotTaxableByTreaty`, `InvoiceNotTaxableExpenses`, `InvoiceTaxAmount`, `InvoiceTaxWithholdAmount`, `InvoiceWithholdBaseAmount`, `NotTaxableByTreaty`, `NotTaxableExpenses`, `PaymCompany`, `PaymCurrency`, `PaymExemptedAmount`, `PaymNotTaxableByTreaty`, `PaymNotTaxableExpenses`, `PaymTaxWithholdAmount`, `PaymVendor`, `PaymWithholdBaseAmount`, `Settled`, `SpecTransId`, `TaxExemptedAmount`, `TaxNotTaxableByTreaty`, `TaxNotTaxableExpenses`, `TaxTaxWithholdAmount`, `TaxWithholdCurrency`, `VendTransInvoiceId`, `VendTransPaymId`, `VoucherInvoice`, `WithholdBaseAmount`, `TaxWithholdAccumulatedBaseAmount`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `VendAccount` | nvarchar |  | Satıcı hesabı |
| `CustAccount` | nvarchar |  | Müşteri hesabı |
| `Invoice` | nvarchar |  | Fatura |
| `InvoiceAmount` | numeric |  | Fatura tutarı |
| `JournalNum` | nvarchar |  | Günlük numarası |
| `LedgerDimension` | bigint |  | Hesap ve boyut birleşimi (LedgerDimension) |
| `Posted` | int |  | Kaydedildi |
| `SettlementVoucher` | nvarchar |  | Kapatma fişi numarası |
| `TaxWithholdAmount` | numeric |  | Stopaj tutarı |
| `TaxWithholdBaseAmount` | numeric |  | Stopaj matrahı |
| `TaxWithholdCode` | nvarchar |  | Stopaj kodu |
| `TaxWithholdGroup` | nvarchar |  | Stopaj grubu |
| `TransDate` | datetime |  | Hareket tarihi |
| `Voucher` | nvarchar |  | Fiş numarası |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `VendAccount` | [`VendTable`](05-satici.md#vendtable) | AccountNum ile eşleşir |
| `CustAccount` | [`CustTable`](04-musteri.md#custtable) | AccountNum ile eşleşir |
| `JournalNum` | [`LedgerJournalTable`](01-genel-muhasebe.md#ledgerjournaltable) | JournalNum ile eşleşir |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |

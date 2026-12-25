# Genel Muhasebe Modülü

[← Ana sayfa](../README.md) · 57 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`MainAccount`](#mainaccount) | Ana hesaplar (hesap planı) | 31 |
| [`MainAccountCategory`](#mainaccountcategory) | Ana hesap kategorileri | 7 |
| [`MainAccountTranslation`](#mainaccounttranslation) | Ana hesap adlarının çevirileri | 4 |
| [`MainAccountLegalEntity`](#mainaccountlegalentity) | Ana hesabın şirkete özel ayarları | 11 |
| [`LedgerChartOfAccounts`](#ledgerchartofaccounts) | Hesap planı tanımları | 3 |
| [`Ledger`](#ledger) | Şirketin defteri: hesap planı, para birimi, mali takvim | 12 |
| [`GeneralJournalEntry`](#generaljournalentry) | Muhasebe fişi başlığı (kaydedilmiş) | 19 |
| [`GeneralJournalAccountEntry`](#generaljournalaccountentry) | Muhasebe fişi satırları: hesap, tutar, borç veya alacak | 23 |
| [`GeneralJournalAccountEntryDimension`](#generaljournalaccountentrydimension) | Muhasebe satırının boyut bilgisi | 7 |
| [`LedgerEntryJournal`](#ledgerentryjournal) | Muhasebe fişinin günlük bağlantısı | 2 |
| [`LedgerEntryJournalizing`](#ledgerentryjournalizing) | Muhasebe satırının yevmiye numaralama kaydı | 3 |
| [`LedgerEntry`](#ledgerentry) | Muhasebe satırının ek bilgileri (banka, varlık, ödeme) | 4 |
| [`LedgerJournalTable`](#ledgerjournaltable) | Günlük başlığı (yevmiye, ödeme, fatura günlükleri) | 61 |
| [`LedgerJournalTrans`](#ledgerjournaltrans) | Günlük satırları | 152 |
| [`LedgerJournalName`](#ledgerjournalname) | Günlük adları ve türleri | 24 |
| [`LedgerJournalTrans_Asset`](#ledgerjournaltrans_asset) | Günlük satırının duran varlık bilgisi | 14 |
| [`LedgerJournalTransTaxExtensionIN`](#ledgerjournaltranstaxextensionin) | Günlük satırının ek vergi bilgisi | 5 |
| [`LedgerJournalTxt`](#ledgerjournaltxt) | Günlüklerde kullanılan hazır metinler | 4 |
| [`LedgerJournalControlHeader`](#ledgerjournalcontrolheader) | Günlük denetim kuralları | 4 |
| [`LedgerParameters`](#ledgerparameters) | Genel muhasebe parametreleri | 3 |
| [`LedgerSystemAccounts`](#ledgersystemaccounts) | Otomatik kayıtlarda kullanılan hesaplar | 4 |
| [`LedgerInterCompany`](#ledgerintercompany) | Şirketler arası muhasebe tanımları | 3 |
| [`LedgerTransSettlement`](#ledgertranssettlement) | Muhasebe satırlarının kapatılması | 3 |
| [`LedgerTransVoucherLink`](#ledgertransvoucherlink) | Birbirine bağlı fişler | 4 |
| [`LedgerClosingSheet`](#ledgerclosingsheet) | Kapanış tablosu başlığı | 11 |
| [`LedgerClosingTable`](#ledgerclosingtable) | Kapanış tablosunun hesapları | 7 |
| [`LedgerClosingTrans`](#ledgerclosingtrans) | Kapanış tablosunun hareketleri | 9 |
| [`LedgerAccrualTable`](#ledgeraccrualtable) | Tahakkuk şemaları | 9 |
| [`LedgerAllocationRule`](#ledgerallocationrule) | Muhasebe dağıtım kuralları | 11 |
| [`LedgerAllocationRuleSource`](#ledgerallocationrulesource) | Dağıtım kuralının kaynağı | 4 |
| [`LedgerAllocationRuleDestination`](#ledgerallocationruledestination) | Dağıtım kuralının hedefi | 4 |
| [`LedgerAllocateKey`](#ledgerallocatekey) | Dönem dağıtım anahtarları | 5 |
| [`LedgerAllocateTrans`](#ledgerallocatetrans) | Dönem dağıtım anahtarının satırları | 7 |
| [`LedgerEliminationRule`](#ledgereliminationrule) | Konsolidasyon eliminasyon kuralları | 10 |
| [`LedgerEliminationRuleLine`](#ledgereliminationruleline) | Eliminasyon kuralının satırları | 7 |
| [`LedgerConsolidateHist`](#ledgerconsolidatehist) | Konsolidasyon işlemlerinin geçmişi | 3 |
| [`LedgerConsolidateHistRef`](#ledgerconsolidatehistref) | Konsolide edilen kayıtların bağlantısı | 5 |
| [`LedgerExchAdjHist`](#ledgerexchadjhist) | Muhasebe kur değerlemelerinin geçmişi | 10 |
| [`LedgerPostingJournal`](#ledgerpostingjournal) | Yevmiye defteri tanımları | 3 |
| [`LedgerPeriodModuleAccessControl`](#ledgerperiodmoduleaccesscontrol) | Dönemin modüllere göre açık veya kapalı olması | 2 |
| [`TransactionReversalTrans`](#transactionreversaltrans) | Ters kayıt yapılan hareketler | 6 |
| [`ReasonTable`](#reasontable) | Neden kodları | 6 |
| [`ReasonTableRef`](#reasontableref) | Kayıtlara girilen nedenler | 3 |
| [`TransactTxt`](#transacttxt) | Hareketlere yazılan varsayılan metinler | 5 |
| [`SubledgerJournalEntry`](#subledgerjournalentry) | Alt defter fişi başlığı | 14 |
| [`SubledgerJournalAccountEntry`](#subledgerjournalaccountentry) | Alt defter fişi satırları | 13 |
| [`SubledgerVoucherGeneralJournalEntry`](#subledgervouchergeneraljournalentry) | Alt defter fişi ile muhasebe fişi bağlantısı | 5 |
| [`SubledgerJournalAccountEntryDistribution`](#subledgerjournalaccountentrydistribution) | Alt defter satırının muhasebe dağılımı bağlantısı | 6 |
| [`AccountingDistribution`](#accountingdistribution) | Belge satırının muhasebe dağılımı | 13 |
| [`AccountingEvent`](#accountingevent) | Muhasebe olayları | 5 |
| [`SourceDocumentHeader`](#sourcedocumentheader) | Kaynak belge başlığı | 5 |
| [`SourceDocumentLine`](#sourcedocumentline) | Kaynak belge satırı | 8 |
| [`JournalizingDefinition`](#journalizingdefinition) | Muhasebeleştirme tanımları | 2 |
| [`FiscalCalendar`](#fiscalcalendar) | Mali takvimler | 3 |
| [`FiscalCalendarYear`](#fiscalcalendaryear) | Mali yıl tanımları | 5 |
| [`FiscalCalendarPeriod`](#fiscalcalendarperiod) | Mali dönemler | 11 |
| [`LedgerFiscalCalendarPeriod`](#ledgerfiscalcalendarperiod) | Dönemin şirket bazında açık veya kapalı durumu | 4 |

## MainAccount

Ana hesaplar (hesap planı)

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `SRUCode`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccountCategoryRef` | int |  | Hesap kategorisi |
| `CloseType` | int |  | Kapanış türü |
| `Closing` | int |  | Kapanış |
| `ConsolidationMainAccount` | nvarchar |  | Konsolidasyon ana hesabı |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `DebitCreditBalanceDemand` | int |  | Bakiye yönü denetimi |
| `DebitCreditCheck` | int |  | Borç alacak denetimi |
| `DebitCreditProposal` | int |  | Önerilen borç veya alacak |
| `ExchangeAdjusted` | int |  | Kur değerlemesi yapılan |
| `ExchangeAdjustmentRateType` | bigint |  | Kur değerleme türü |
| `FinancialReportingExchangeRateType` | bigint |  | Finansal raporlama kur türü |
| `FinancialReportingTranslationType` | int |  | Finansal raporlama çeviri türü |
| `LedgerChartOfAccounts` | bigint |  | Hesap planı |
| `MainAccountId` | nvarchar |  | Ana hesap numarası |
| `MainAccountTemplate` | bigint |  | Ana hesap şablonu |
| `MandatoryPaymentReference` | int |  | Ödeme referansı zorunlu |
| `Monetary` | int |  | Parasal |
| `Name` | nvarchar |  | Ad |
| `OffsetLedgerDimension` | bigint |  | Karşı hesap ve boyut birleşimi |
| `OpeningAccount` | bigint |  | Açılış hesabı |
| `ParentMainAccount` | bigint |  | Üst ana hesap |
| `PostingType` | int |  | Kayıt türü |
| `ReportingAccountType` | int |  | Raporlama hesap türü |
| `Type` | int |  | Tür |
| `UnitOfMeasure` | bigint |  | Ölçü birimi |
| `UserInfoId` | nvarchar |  | Kullanıcı bilgi kodu |
| `ValidateCurrency` | int |  | Para birimini denetle |
| `ValidatePosting` | int |  | Kaydı denetle |
| `ValidateUser` | int |  | Kullanıcıyı denetle |
| `ReportingExchangeAdjustmentRateType` | bigint |  | Raporlama kur değerleme türü |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `LedgerChartOfAccounts` | [`LedgerChartOfAccounts`](#ledgerchartofaccounts) | RecId ile eşleşir |
| `OffsetLedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |

## MainAccountCategory

Ana hesap kategorileri

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccountCategory` | nvarchar |  | Hesap kategorisi |
| `AccountCategoryRef` | int |  | Hesap kategorisi |
| `AccountCategoryDisplayOrder` | int |  | Kategori sırası |
| `AccountType` | int |  | Hesap türü |
| `Closed` | int |  | Kapalı |
| `Description` | nvarchar |  | Açıklama |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## MainAccountTranslation

Ana hesap adlarının çevirileri

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LanguageId` | nvarchar |  | Dil kodu |
| `MainAccount` | bigint |  | Ana hesap |
| `Name` | nvarchar |  | Ad |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `MainAccount` | [`MainAccount`](#mainaccount) | RecId ile eşleşir |

## MainAccountLegalEntity

Ana hesabın şirkete özel ayarları

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `AutoAllocate`, `FixedDimensions`, `TaxFree`, `TaxItemGroupHeadingDataAreaId`, `TaxTableDataAreaId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `LegalEntity` | bigint |  | Şirket (tüzel kişi) |
| `ExchangeAdjustmentRateType` | bigint |  | Kur değerleme türü |
| `MainAccount` | bigint |  | Ana hesap |
| `ReportingExchangeAdjustmentRateType` | bigint |  | Raporlama kur değerleme türü |
| `TaxCode` | nvarchar |  | Vergi kodu |
| `TaxDirection` | int |  | Vergi yönü |
| `TaxGroup` | nvarchar |  | Vergi grubu |
| `TaxItemGroup` | nvarchar |  | Stok vergi grubu |
| `ValidateTaxCode` | int |  | Vergi kodunu denetle |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `MainAccount` | [`MainAccount`](#mainaccount) | RecId ile eşleşir |

## LedgerChartOfAccounts

Hesap planı tanımları

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `MainAccountFormatMask`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `Name` | nvarchar |  | Ad |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## Ledger

Şirketin defteri: hesap planı, para birimi, mali takvim

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `MostRecentYearEndClose`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccountingCurrency` | nvarchar |  | Şirket para birimi |
| `BudgetExchangeRateType` | bigint |  | Bütçe kur türü |
| `ChartOfAccounts` | bigint |  | Hesap planı |
| `DefaultExchangeRateType` | bigint |  | Varsayılan kur türü |
| `Description` | nvarchar |  | Açıklama |
| `FiscalCalendar` | bigint |  | Mali takvim |
| `IsBudgetControlEnabled` | int |  | Bütçe denetimi açık mı? |
| `Name` | nvarchar |  | Ad |
| `PrimaryForLegalEntity` | bigint |  | Defterin ait olduğu şirket |
| `ReportingCurrency` | nvarchar |  | Raporlama para birimi |
| `ReportingCurrencyExchangeRateType` | bigint |  | Raporlama para birimi kur türü |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AccountingCurrency` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `ChartOfAccounts` | [`LedgerChartOfAccounts`](#ledgerchartofaccounts) | RecId ile eşleşir |
| `FiscalCalendar` | [`FiscalCalendar`](#fiscalcalendar) | RecId ile eşleşir |
| `PrimaryForLegalEntity` | [`CompanyInfo`](22-kurulus-adres.md#companyinfo) | RecId ile eşleşir |
| `ReportingCurrency` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |

## GeneralJournalEntry

Muhasebe fişi başlığı (kaydedilmiş)

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccountingDate` | datetime |  | Muhasebe tarihi |
| `AcknowledgementDate` | datetime |  | Onay bildirimi tarihi |
| `DocumentDate` | datetime |  | Belge tarihi |
| `DocumentNumber` | nvarchar |  | Belge no |
| `FiscalCalendarPeriod` | bigint |  | Mali dönem |
| `FiscalCalendarYear` | bigint |  | Mali yıl |
| `JournalCategory` | int |  | Günlük kategorisi |
| `JournalNumber` | nvarchar |  | Günlük no |
| `Ledger` | bigint |  | Defter |
| `PostingLayer` | int |  | Kayıt katmanı (0 güncel, 1 operasyon, 2 vergi) * |
| `SubledgerJournalEntry` | bigint |  | Alt defter fişi |
| `TransferId` | bigint |  | Transfer emri numarası |
| `SubledgerVoucher` | nvarchar |  | Alt defter fişi numarası |
| `SubledgerVoucherDataAreaId` | nvarchar |  | Alt defter fişinin şirketi |
| `LedgerEntryJournal` | bigint |  | Muhasebe günlüğü |
| `LedgerPostingJournal` | nvarchar |  | Yevmiye defteri |
| `LedgerPostingJournalDataAreaId` | nvarchar |  | Yevmiye defterinin şirketi |
| `BudgetSourceLedgerEntryPosted` | bigint |  | Kaydedilmiş bütçe kaynağı satırı |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FiscalCalendarPeriod` | [`FiscalCalendarPeriod`](#fiscalcalendarperiod) | RecId ile eşleşir |
| `FiscalCalendarYear` | [`FiscalCalendarYear`](#fiscalcalendaryear) | RecId ile eşleşir |
| `Ledger` | [`Ledger`](#ledger) | RecId ile eşleşir |
| `LedgerEntryJournal` | [`LedgerEntryJournal`](#ledgerentryjournal) | RecId ile eşleşir |

## GeneralJournalAccountEntry

Muhasebe fişi satırları: hesap, tutar, borç veya alacak

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccountingCurrencyAmount` | numeric |  | Şirket para birimiyle tutar |
| `AllocationLevel` | int |  | Dağıtım düzeyi |
| `GeneralJournalEntry` | bigint |  | Muhasebe fişi |
| `HistoricalExchangeRateDate` | datetime |  | Tarihsel kur tarihi |
| `IsCorrection` | int |  | Düzeltme kaydı mı? |
| `IsCredit` | int |  | Alacak kaydı mı? |
| `LedgerAccount` | nvarchar |  | Muhasebe hesabı |
| `LedgerDimension` | bigint |  | Hesap ve boyut birleşimi (LedgerDimension) |
| `PostingType` | int |  | Kayıt türü |
| `Quantity` | numeric |  | Adet miktarı |
| `ReportingCurrencyAmount` | numeric |  | Raporlama para birimi tutarı |
| `SkipCreditCalculation` | int |  | Kredi hesaplamasını atla |
| `SubledgerJournalEntry` | bigint |  | Alt defter fişi |
| `Text` | nvarchar |  | Metin |
| `TransactionCurrencyAmount` | numeric |  | İşlem para birimiyle tutarı |
| `TransactionCurrencyCode` | nvarchar |  | İşlem para birimi kodu |
| `MainAccount` | bigint |  | Ana hesap |
| `ProjTableDataAreaId` | nvarchar |  | Proje tablosunun şirketi |
| `ReasonRef` | bigint |  | Nedenin referansı |
| `PaymentReference` | nvarchar |  | Ödeme referansı |
| `AssetLeasePostingTypes` | int |  | Varlık kiralama kayıt türleri |
| `AssetLeaseTransactionType` | int |  | Varlık kiralama işlem türü |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `GeneralJournalEntry` | [`GeneralJournalEntry`](#generaljournalentry) | RecId ile eşleşir |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |
| `TransactionCurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `MainAccount` | [`MainAccount`](#mainaccount) | RecId ile eşleşir |

## GeneralJournalAccountEntryDimension

Muhasebe satırının boyut bilgisi

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `CurrentSessionId`, `GeneralJournalAccountEntryHash`, `UTCTimestamp`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GeneralJournalAccountEntry` | bigint |  | Muhasebe satırı |
| `MainAccount` | bigint |  | Ana hesap |
| `PostingLayer` | int |  | Kayıt katmanı (0 güncel, 1 operasyon, 2 vergi) * |
| `SessionId` | int |  | Oturum |
| `Type` | int |  | Tür |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `GeneralJournalAccountEntry` | [`GeneralJournalAccountEntry`](#generaljournalaccountentry) | RecId ile eşleşir |
| `MainAccount` | [`MainAccount`](#mainaccount) | RecId ile eşleşir |

## LedgerEntryJournal

Muhasebe fişinin günlük bağlantısı

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `LedgerJournalTableDataAreaId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `JournalNumber` | nvarchar |  | Günlük no |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## LedgerEntryJournalizing

Muhasebe satırının yevmiye numaralama kaydı

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `Journal`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GeneralJournalAccountEntry` | bigint |  | Muhasebe satırı |
| `SequenceNumber` | int |  | Sıra numarası |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `GeneralJournalAccountEntry` | [`GeneralJournalAccountEntry`](#generaljournalaccountentry) | RecId ile eşleşir |

## LedgerEntry

Muhasebe satırının ek bilgileri (banka, varlık, ödeme)

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `ConsolidatedCompany`, `BankDataAreaId`, `CompanyBankAccount`, `IsBridgingPosting`, `IsExchangeAdjustment`, `ThirdPartyBankAccount`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ExchangeRateDate` | datetime |  | Kur tarihi |
| `GeneralJournalAccountEntry` | bigint |  | Muhasebe satırı |
| `PaymentMode` | nvarchar |  | Ödeme şekli |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `GeneralJournalAccountEntry` | [`GeneralJournalAccountEntry`](#generaljournalaccountentry) | RecId ile eşleşir |

## LedgerJournalTable

Günlük başlığı (yevmiye, ödeme, fatura günlükleri)

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `UserBlockId` | nvarchar |  | Kullanıcı engeli |
| `Approver` | bigint |  | Onaylayan |
| `BankAccountId` | nvarchar |  | Banka hesabı kodu |
| `BankRemittanceType` | int |  | Banka gönderi türü |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `CurrentOperationsTax` | int |  | Günlüğün kayıt katmanı (cari, işlem, vergi) |
| `CustVendNegInstProtestProcess` | int |  | Senet protesto süreci |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DetailSummaryPosting` | int |  | Kaydın ayrıntılı veya özet olması |
| `DocumentNum` | nvarchar |  | Belge numarası |
| `EndBalance` | numeric |  | Kapanış bakiyesi |
| `EUROTriangulation` | int |  | Euro üzerinden çapraz kur |
| `ExchRate` | numeric |  | Döviz kuru |
| `ExchrateSecondary` | numeric |  | İkincil kur |
| `FixedExchRate` | int |  | Sabit kur |
| `FixedOffsetAccount` | int |  | Sabit karşı hesap |
| `GroupBlockId` | nvarchar |  | Grup engeli |
| `InUseBy` | nvarchar |  | Kullanan |
| `JournalBalance` | numeric |  | Günlük bakiyesi |
| `JournalName` | nvarchar |  | Günlük adı |
| `JournalNum` | nvarchar |  | Günlük numarası |
| `JournalTotalCredit` | numeric |  | Günlük alacak toplamı |
| `JournalTotalDebit` | numeric |  | Günlük borç toplamı |
| `journalTotalOffsetBalance` | numeric |  | Günlük karşı hesap bakiyesi |
| `JournalType` | int |  | Günlük türü (0 günlük, 2 fatura kaydı, 3 onay, 4 satıcı ödemesi, 7 müşteri ödemesi, 10 satıcı faturası, 13 duran varlık) |
| `LedgerJournalInclTax` | int |  | Günlük tutarları vergi dahil |
| `LinesLimitBeforeDistribution` | int |  | Dağıtım öncesi satır sınırı |
| `Log` | nvarchar |  | Günlük kaydı |
| `Name` | nvarchar |  | Ad |
| `NumberSequenceTable` | bigint |  | Numara serisi |
| `NumOfLines` | int |  | Satır sayısı |
| `OffsetAccountType` | int |  | Karşı hesap türü |
| `OffsetLedgerDimension` | bigint |  | Karşı hesap ve boyut birleşimi |
| `OriginalCompany` | nvarchar |  | İlk şirket |
| `OriginalJournalNum` | nvarchar |  | İlk günlük numarası |
| `Posted` | int |  | Kaydedildi |
| `PostedDateTime` | datetime |  | Kaydetme zamanı |
| `ProtestSettledBill` | int |  | Protesto edilen senet kapatıldı |
| `RejectedBy` | nvarchar |  | Reddeden |
| `ReportedAsReadyBy` | nvarchar |  | Tamamlandığını bildiren |
| `RetailStatementId` | nvarchar |  | Mağaza hesap özeti |
| `ReverseDate` | datetime |  | Ters kayıt tarihi |
| `ReverseEntry` | int |  | Ters kayıt |
| `SessionId` | int |  | Oturum |
| `SessionLoginDateTime` | datetime |  | Oturum açma zamanı |
| `SystemBlocked` | int |  | Sistem engelledi |
| `TaxObligationCompany` | int |  | Vergi yükümlüsü şirket |
| `VoucherAllocatedAtPosting` | int |  | Fiş kayıt sırasında verilir |
| `WorkflowApprovalStatus` | int |  | İş akışı onay durumu |
| `IsLedgerDimensionNameUpdated` | int |  | Hesap adı güncellendi mi? |
| `ReportingCurrencyExchRate` | numeric |  | Raporlama döviz kuru |
| `ReportingCurrencyExchRateSecondary` | numeric |  | Raporlama ikinci kuru |
| `ReportingCurrencyFixedExchRate` | int |  | Sabit raporlama kuru |
| `JournalTotalCreditReportingCurrency` | numeric |  | Günlük alacak toplamı (raporlama) |
| `JournalTotalDebitReportingCurrency` | numeric |  | Günlük borç toplamı (raporlama) |
| `IntegrationKey` | nvarchar |  | Entegrasyon anahtarı |
| `DelayTaxCalculation` | int |  | Vergiyi sonradan hesapla |
| `AssetLeaseProcessId` | uniqueidentifier |  | Varlık kiralama işlem kimliği |
| `RevRecReallocationId` | nvarchar |  | Gelir yeniden dağıtım kimliği |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BankAccountId` | [`BankAccountTable`](06-banka.md#bankaccounttable) | AccountID ile eşleşir |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `JournalName` | [`LedgerJournalName`](#ledgerjournalname) | JournalName ile eşleşir |
| `NumberSequenceTable` | [`NumberSequenceTable`](23-sistem.md#numbersequencetable) | RecId ile eşleşir |
| `OffsetLedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |

## LedgerJournalTrans

Günlük satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `CustEinvoicePaymDeliveryNum`, `CustEinvoicePaymSectionNum`, `CustEinvoicePaymTransNum`, `MCRCCGeneralLedgerId`, `RCashPayTransType`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PoolRecId` | bigint |  | Havuz kaydı |
| `PaymentAccount` | nvarchar |  | Ödeme hesabı |
| `Company` | nvarchar |  | Şirket |
| `AccountType` | int |  | Hesap türü (0 muhasebe, 1 müşteri, 2 satıcı, 3 proje, 5 duran varlık, 6 banka) |
| `AcknowledgementDate` | datetime |  | Onay bildirimi tarihi |
| `AmountCurCredit` | numeric |  | İşlem para birimiyle alacak tutarı |
| `AmountCurDebit` | numeric |  | İşlem para birimiyle borç tutarı |
| `Approved` | int |  | Onaylandı |
| `Approver` | bigint |  | Onaylayan |
| `BankAccountId` | nvarchar |  | Banka hesabı kodu |
| `BankBillOfExchangeNum` | nvarchar |  | Bankadaki senet numarası |
| `BankCentralBankPurposeCode` | nvarchar |  | Merkez bankası amaç kodu |
| `BankCentralBankPurposeText` | nvarchar |  | Merkez bankası amaç metni |
| `BankChequeDepositTransRefRecID` | bigint |  | Yatırılan çekin kaynak hareketi |
| `BankChequeNum` | nvarchar |  | Çek numarası |
| `BankCurrency` | nvarchar |  | Banka hesabının para birimi |
| `BankCurrencyAmount` | numeric |  | Banka para birimiyle tutar |
| `BankDepositNum` | nvarchar |  | Banka yatırma fişi numarası |
| `BankDepositVoucher` | int |  | Banka yatırma fişi |
| `BankNegInstRecipientName` | nvarchar |  | Senedin alıcısı |
| `BankPromissoryNoteNum` | nvarchar |  | Borç senedi numarası |
| `BankReconcileAccountAtPost` | int |  | Kaydedilince banka mutabakatı yapılsın mı? |
| `BankRemittanceFileId` | nvarchar |  | Banka gönderi dosyası |
| `BankRemittanceType` | int |  | Banka gönderi türü |
| `BankTransType` | nvarchar |  | Banka hareket türü |
| `BudgetSourceLedgerEntryUnposted` | bigint |  | Kaydedilmemiş bütçe kaynağı satırı |
| `Cancel` | int |  | İptal |
| `CashDiscAmount` | numeric |  | Nakit indirimi tutarı |
| `CashDiscBaseDate` | datetime |  | Nakit indiriminin başladığı tarih |
| `CashDiscBaseDays` | int |  | Nakit indirimi gün esası |
| `CashDiscCode` | nvarchar |  | Nakit indirimi kodu |
| `CashDiscPercent` | numeric |  | Nakit indirimi yüzdesi |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `CustBankAccount` | bigint |  | Müşterinin banka hesabı |
| `CustTransId` | bigint |  | Müşteri hareketi |
| `CustVendBankAccountId` | nvarchar |  | Cari banka hesabı |
| `CustVendNegInstProtestReason` | int |  | Senet protesto nedeni |
| `DateCashDisc` | datetime |  | Nakit indirimi tarihi |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DocumentDate` | datetime |  | Belge tarihi |
| `DocumentNum` | nvarchar |  | Belge numarası |
| `Due` | datetime |  | Vade |
| `EnterpriseNumber` | nvarchar |  | Kurum numarası |
| `ErrorCodePayment` | nvarchar |  | Ödeme hata kodu |
| `EUSalesList` | nvarchar |  | AB satış listesinde |
| `ExchRate` | numeric |  | Döviz kuru |
| `ExchRateSecond` | numeric |  | İkinci kur |
| `FileCreated` | datetime |  | Dosyanın oluşturulma tarihi |
| `ForeignCompany` | nvarchar |  | Yabancı şirket |
| `ForeignVoucher` | nvarchar |  | Karşı şirketteki fiş |
| `FreqCode` | int |  | Sıklık kodu |
| `FreqValue` | int |  | Sıklık değeri |
| `FurtherPostingRecId` | bigint |  | İleri kayıt numarası |
| `FurtherPostingType` | int |  | İleri kayıt türü |
| `ImportDate` | datetime |  | İçe aktarma tarihi |
| `Invisible` | int |  | Görünmez |
| `Invoice` | nvarchar |  | Fatura |
| `InvoiceReleaseDate` | datetime |  | Faturanın serbest kalacağı tarih |
| `JournalNum` | nvarchar |  | Günlük numarası |
| `LastTransferred` | datetime |  | Son aktarım |
| `LedgerDimension` | bigint |  | Hesap ve boyut birleşimi (LedgerDimension) |
| `LineNum` | numeric |  | Satır numarası |
| `Listcode` | int |  | AB satış listesi kodu |
| `LoadingDate` | datetime |  | Yükleme tarihi |
| `MainAccountType` | varbinary |  | Ana hesap türü |
| `MarkedInvoice` | nvarchar |  | İşaretlenen fatura |
| `MarkedInvoiceCompany` | nvarchar |  | İşaretlenen faturanın şirketi |
| `MarkedInvoiceRecId` | bigint |  | İşaretlenen faturanın kaydı |
| `MCRPaymOrderID` | nvarchar |  | Ödeme emri kimliği |
| `MCRPrintTxtOnCheck` | int |  | Çeke yazılacak metin |
| `MCRRefPaymID` | bigint |  | Bağlı ödeme kimliği |
| `NegInstId` | nvarchar |  | Kıymetli evrak kimliği |
| `NoEdit` | int |  | Düzenlenemez |
| `OffsetAccountType` | int |  | Karşı hesap türü (0 muhasebe, 1 müşteri, 2 satıcı, 3 proje, 5 duran varlık, 6 banka) |
| `OffsetCompany` | nvarchar |  | Karşı hesabın şirketi |
| `OffsetDefaultDimension` | bigint |  | Karşı hesabın varsayılan boyutları |
| `OffsetLedgerDimension` | bigint |  | Karşı hesap ve boyut birleşimi |
| `OffsetTxt` | nvarchar |  | Karşı hareket metni |
| `Payment` | nvarchar |  | Ödeme koşulu |
| `PaymentNotes` | nvarchar |  | Ödeme notları |
| `PaymentSequenceNum` | int |  | Ödeme sıra numarası |
| `PaymentStatus` | int |  | Ödeme durumu |
| `PaymId` | nvarchar |  | Ödeme kimliği |
| `PaymInstruction1` | bigint |  | Ödeme yönergesi 1 |
| `PaymInstruction2` | bigint |  | Ödeme yönergesi 2 |
| `PaymInstruction3` | bigint |  | Ödeme yönergesi 3 |
| `PaymInstruction4` | bigint |  | Ödeme yönergesi 4 |
| `PaymMode` | nvarchar |  | Ödeme yöntemi |
| `PaymReference` | nvarchar |  | Ödeme referans numarası |
| `PaymSpec` | nvarchar |  | Ödeme belirtimi |
| `PostingProfile` | nvarchar |  | Kayıt profili |
| `Prepayment` | int |  | Avans (peşin ödeme) |
| `Price` | numeric |  | Fiyat |
| `PurchIdRange` | nvarchar |  | Satınalma numara aralığı |
| `PurchLedgerPosting` | int |  | Satınalmanın muhasebe kaydı |
| `Qty` | numeric |  | Miktar |
| `RCashDocRepresPersonId` | nvarchar |  | Kasa belgesindeki temsilci |
| `RCashDocRepresType` | int |  | Kasa belgesindeki temsilcinin türü |
| `ReasonRefRecID` | bigint |  | Neden kaydı |
| `ReleaseDate` | datetime |  | Serbest bırakma tarihi |
| `ReleaseDateComment` | nvarchar |  | Serbest bırakma tarihi açıklaması |
| `RemainAmount` | numeric |  | Kalan tutar |
| `RemittanceAddress` | bigint |  | Ödeme gönderme adresi |
| `RemittanceLocation` | bigint |  | Ödeme gönderme yeri |
| `RemitteeCurrency` | nvarchar |  | Lehtarın para birimi |
| `ReverseDate` | datetime |  | Ters kayıt tarihi |
| `ReverseEntry` | int |  | Ters kayıt |
| `RevRecId` | bigint |  | Gelir tanıma kimliği |
| `SettleVoucher` | int |  | Kapatma fişi |
| `SkipBlockedForManualEntryCheck` | int |  | Elle giriş engelini atla |
| `Tax1099Amount` | numeric |  | 1099 formunda bildirilecek tutar (ABD) |
| `Tax1099Fields` | bigint |  | 1099 formundaki kutu (ABD) |
| `Tax1099RecId` | bigint |  | 1099 kutu tanımının kaydı (ABD) |
| `Tax1099State` | nvarchar |  | 1099 eyaleti (ABD) |
| `Tax1099StateAmount` | numeric |  | 1099 eyalet tutarı (ABD) |
| `TaxCode` | nvarchar |  | Vergi kodu |
| `TaxDirectionControl` | int |  | Vergi yönü denetimi |
| `TaxGroup` | nvarchar |  | Vergi grubu |
| `TaxItemGroup` | nvarchar |  | Stok vergi grubu |
| `TaxWithholdGroup` | nvarchar |  | Stopaj grubu |
| `TransactionType` | int |  | İşlemin türü |
| `TransDate` | datetime |  | Hareket tarihi |
| `Transfer` | int |  | Aktarım |
| `Transferred` | int |  | Aktarıldı |
| `TransferredBy` | nvarchar |  | Aktaran |
| `TransferredOn` | datetime |  | Aktarılma zamanı |
| `TransferredTo` | nvarchar |  | Aktarıldığı yer |
| `Triangulation` | int |  | Üçgen işlem |
| `Txt` | nvarchar |  | Açıklama metni |
| `VATNumJournal` | nvarchar |  | Günlükteki vergi numarası |
| `VendBankAccount` | bigint |  | Satıcının banka hesabı |
| `VendTransId` | bigint |  | Satıcı hareketi |
| `Voucher` | nvarchar |  | Fiş numarası |
| `DelayTaxCalculation` | int |  | Vergiyi sonradan hesapla |
| `DirectDebitMandate` | bigint |  | Doğrudan borçlandırma talimatı |
| `OldLineNum` | numeric |  | Eski satır numarası |
| `LedgerDimensionName` | nvarchar |  | Hesap ve boyutların metni |
| `ReportingCurrencyExchRate` | numeric |  | Raporlama döviz kuru |
| `ReportingCurrencyExchRateSecondary` | numeric |  | Raporlama ikinci kuru |
| `ElectronicPaymentNumber` | nvarchar |  | Elektronik ödeme numarası |
| `SalesOrderId` | nvarchar |  | Satış siparişi kimliği |
| `CreditCardAuthTransRefId` | bigint |  | Kredi kartı yetki kaydı |
| `AssetLeaseStatus` | int |  | Varlık kiralama durumu |
| `AssetLeasePostingTypes` | int |  | Varlık kiralama kayıt türleri |
| `RevRecDeferredLine` | bigint |  | Ertelenmiş gelir satırı |
| `RevRecDeferredRecognizedQty` | numeric |  | Gelir yazılan miktar |
| `RevRecDeferredType` | int |  | Ertelenmiş gelir türü |
| `RevRecLedgerPostingType` | int |  | Gelir tanıma kayıt türü |
| `RevRecNewValuesFromReallocation` | int |  | Gelir yeniden dağıtımından gelen tutar mı? |
| `RevRecSalesId` | nvarchar |  | Gelir tanımanın satış siparişi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BankAccountId` | [`BankAccountTable`](06-banka.md#bankaccounttable) | AccountID ile eşleşir |
| `CashDiscCode` | [`CashDisc`](05-satici.md#cashdisc) | CashDiscCode ile eşleşir |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `CustBankAccount` | [`CustBankAccount`](04-musteri.md#custbankaccount) | RecId ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `JournalNum` | [`LedgerJournalTable`](#ledgerjournaltable) | JournalNum ile eşleşir |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |
| `OffsetLedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |
| `Payment` | [`PaymTerm`](05-satici.md#paymterm) | PaymTermId ile eşleşir |
| `PaymMode` | [`CustPaymModeTable`](04-musteri.md#custpaymmodetable) | PaymMode ile eşleşir |
| `PostingProfile` | [`CustLedger`](04-musteri.md#custledger) | PostingProfile ile eşleşir |
| `ReasonRefRecID` | [`ReasonTableRef`](#reasontableref) | RecId ile eşleşir |
| `TaxCode` | [`TaxTable`](07-vergi.md#taxtable) | TaxCode ile eşleşir |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |
| `VendBankAccount` | [`VendBankAccount`](05-satici.md#vendbankaccount) | RecId ile eşleşir |

## LedgerJournalName

Günlük adları ve türleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `EndBalanceControl`, `LedgerJournalFeePosting`, `NewVoucher`, `TaxBookTypeJournal`, `TaxHideAmountFields`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ApproveActive` | int |  | Onay zorunlu |
| `ApproveGroupId` | nvarchar |  | Onay grubu |
| `BlockUserGroupId` | nvarchar |  | Bloke eden kullanıcı grubu |
| `Configuration` | nvarchar |  | Yapılandırma |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `CurrentOperationsTax` | int |  | Günlüğün kayıt katmanı (cari, işlem, vergi) |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DetailSummary` | int |  | Ayrıntı veya özet |
| `DocumentNum` | nvarchar |  | Belge numarası |
| `FixedExchRate` | int |  | Sabit kur |
| `FixedOffsetAccount` | int |  | Sabit karşı hesap |
| `JournalName` | nvarchar |  | Günlük adı |
| `JournalType` | int |  | Günlük türü (0 günlük, 2 fatura kaydı, 3 onay, 4 satıcı ödemesi, 7 müşteri ödemesi, 10 satıcı faturası, 13 duran varlık) |
| `LedgerJournalInclTax` | int |  | Günlük tutarları vergi dahil |
| `LinesLimitBeforeDistribution` | int |  | Dağıtım öncesi satır sınırı |
| `Name` | nvarchar |  | Ad |
| `NumberSequenceTable` | bigint |  | Numara serisi |
| `OffsetAccountType` | int |  | Karşı hesap türü |
| `OffsetLedgerDimension` | bigint |  | Karşı hesap ve boyut birleşimi |
| `VoucherAllocatedAtPosting` | int |  | Fiş kayıt sırasında verilir |
| `WorkflowApproval` | int |  | İş akışı onayı |
| `DelayTaxCalculation` | int |  | Vergiyi sonradan hesapla |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `NumberSequenceTable` | [`NumberSequenceTable`](23-sistem.md#numbersequencetable) | RecId ile eşleşir |
| `OffsetLedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |

## LedgerJournalTrans_Asset

Günlük satırının duran varlık bilgisi

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ConsumptionQuantity`, `DepreciationTime`, `IsAdjustedDepreciation`, `RefAssetID`, `AmountCreditReportingCurrency`, `AmountDebitReportingCurrency`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AssetId` | nvarchar |  | Varlık numarası |
| `BookId` | nvarchar |  | Defter kodu |
| `BudgetModel` | nvarchar |  | Bütçe modeli |
| `BudgetPostingStatus` | int |  | Bütçe kaydının durumu |
| `Company` | nvarchar |  | Şirket |
| `DepreciationStartDate` | datetime |  | Amortisman başlangıç tarihi |
| `IsPriorYear` | int |  | Önceki yıl kaydı mı? |
| `RefRecId` | bigint |  | Referans kaydın RecId değeri |
| `ReserveTransId` | bigint |  | Rezerve eden lot |
| `RevaluationAmount` | numeric |  | Yeniden değerleme tutarı |
| `RevaluationTrans` | int |  | Yeniden değerleme hareketi |
| `TransType` | int |  | Hareket türü |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AssetId` | [`AssetTable`](08-duran-varlik.md#assettable) | AssetId ile eşleşir |
| `BookId` | [`AssetBookTable`](08-duran-varlik.md#assetbooktable) | BookId ile eşleşir |

## LedgerJournalTransTaxExtensionIN

Günlük satırının ek vergi bilgisi

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ServiceEventGroup`, `AssessableValueTransactionCurrency`, `CustomsDuty`, `MaximumRetailPrice`, `TaxSetoffVoucher`, `TCSGroup`, `TDSGroup`, `ProvisionalAssessment`, `InvoiceIdentification`, `OriginalTransactionDate`, `OriginalTransactionID`, `RefPurchInvoiceDate`, `RefPurchInvoiceId`, `RefSalesInvoiceDate`, `RefSalesInvoiceId`, `TaxWithholdNatureOfRemittance`, `TaxWithholdCountryRegionToRemittance`, `TaxWithholdAcknowledgementNumber`, `TaxInventVATCommodityCodeId`, `DirectSettlement`, `CENVATCreditAvailed`, `ExcludedGSTAmountCur`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LedgerJournalTrans` | bigint |  | Günlük satırı |
| `TaxWithholdCode` | nvarchar |  | Stopaj kodu |
| `LedgerJournalInclTax` | int |  | Günlük tutarları vergi dahil |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `LedgerJournalTrans` | [`LedgerJournalTrans`](#ledgerjournaltrans) | RecId ile eşleşir |

## LedgerJournalTxt

Günlüklerde kullanılan hazır metinler

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `IdAlias`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Id` | nvarchar |  | Kimlik |
| `Txt` | nvarchar |  | Açıklama metni |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## LedgerJournalControlHeader

Günlük denetim kuralları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `JournalLegalEntity`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccountType` | int |  | Hesap türü |
| `JournalName` | nvarchar |  | Günlük adı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `JournalName` | [`LedgerJournalName`](#ledgerjournalname) | JournalName ile eşleşir |

## LedgerParameters

Genel muhasebe parametreleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `AbortErrorAccount`, `CheckContinuous`, `CheckJournalizing`, `CheckVoucher`, `DeleteOpening`, `DimensionValuesUsedForSummaryAccount`, `IsBudgetAppropriationEnabled`, `IsEncumbranceProcessEnabled`, `IsPreEncumbranceProcessEnabled`, `JournalizePageOrder`, `JournalizeSortorder`, `JournalizingDefinitionEnableValue`, `LimitedOpenFiscalPeriods`, `MaxRoundingDifferenceMST`, `MaxRoundingDifferenceMSTSecond`, `MCRUploadJournalName`, `OpeningVoucher`, `OpeningWithoutBudget`, `PeriodClosingPosting`, `ReverseOppositeSignAmounts`, `TaxImportAlandTax`, `TransactionReversalCorrection`, `TransactionReversalNumberOfBatchTasks`, `TransactionReversalNumberLinesToForceBatch`, `TransactionReversalNumberOfHoursBeforeReRunProcessingStatus`, `YearClosed`, `AdvancedLedgerSettlement`, `ERFormatMappingCIS_GB`, `ELedgerAccountingAuxiliaryLedgerFormatMapping`, `ELedgerAccountingLedgerEntriesFormatMapping`, `ELedgerAccountingChartOfAccountsFormatMapping`, `ELedgerAccountingBalanceSheetFormatMapping`, `AllowMultipleTransactionsWithinOneVoucher`, `RevRecJournalNameId`, `RevRecEnableReallocation`, `RevRecDisableContractTerms`, `RevRecHeaderDiscounts`, `RevRecPostToAccountsReceivable`, `BillSchRevRecAccruedRevenueJournalNameId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `key` | int |  | Anahtar |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## LedgerSystemAccounts

Otomatik kayıtlarda kullanılan hesaplar

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | int |  | Kod |
| `LedgerDimension` | bigint |  | Hesap ve boyut birleşimi (LedgerDimension) |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |

## LedgerInterCompany

Şirketler arası muhasebe tanımları

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `OriginatingCompany`, `OriginatingCreditLedgerDimension`, `OriginatingDebitLedgerDimension`, `DestinationCreditLedgerDimension`, `DestinationDebitLedgerDimension`, `CustCashDiscPostOption`, `CustCurrencyExchPostOption`, `VendCashDiscPostOption`, `VendCurrencyExchPostOption`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DestinationCompany` | nvarchar |  | Hedef şirket |
| `JournalName` | nvarchar |  | Günlük adı |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `JournalName` | [`LedgerJournalName`](#ledgerjournalname) | JournalName ile eşleşir |

## LedgerTransSettlement

Muhasebe satırlarının kapatılması

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `SettleId`, `SettleDate`, `DateProcessed`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TransRecId` | bigint |  | Hareketin kaydı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## LedgerTransVoucherLink

Birbirine bağlı fişler

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `VoucherGroupId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TransDate` | datetime |  | Hareket tarihi |
| `Voucher` | nvarchar |  | Fiş numarası |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## LedgerClosingSheet

Kapanış tablosu başlığı

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `PostDate`, `SumBalanceSheet`, `SumCapital`, `SumResult`, `SumTransfer`, `SumTrialBalanceSheet`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AcknowledgementDate` | datetime |  | Onay bildirimi tarihi |
| `CurrentOperationsTax` | int |  | Günlüğün kayıt katmanı (cari, işlem, vergi) |
| `FiscalCalendarPeriod` | bigint |  | Mali dönem |
| `FromDate` | datetime |  | Başlangıç günü |
| `Name` | nvarchar |  | Ad |
| `PeriodCode` | int |  | Dönem kodu |
| `Sheet` | nvarchar |  | Maliyet sayfası |
| `ToDate` | datetime |  | Bitiş günü |
| `Voucher` | nvarchar |  | Fiş numarası |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FiscalCalendarPeriod` | [`FiscalCalendarPeriod`](#fiscalcalendarperiod) | RecId ile eşleşir |

## LedgerClosingTable

Kapanış tablosunun hesapları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `BalanceSheet`, `Capital`, `Result`, `TrialBalanceSheet`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccountType` | int |  | Hesap türü |
| `MainAccount` | bigint |  | Ana hesap |
| `Reconciled` | int |  | Mutabakatı yapıldı |
| `Sheet` | nvarchar |  | Maliyet sayfası |
| `Transfer` | numeric |  | Aktarım |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `MainAccount` | [`MainAccount`](#mainaccount) | RecId ile eşleşir |

## LedgerClosingTrans

Kapanış tablosunun hareketleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `OffsetAccountRecId`, `OperationsTax`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Amount` | numeric |  | Tutar |
| `LedgerDimension` | bigint |  | Hesap ve boyut birleşimi (LedgerDimension) |
| `LineNum` | numeric |  | Satır numarası |
| `MainAccount` | bigint |  | Ana hesap |
| `OffsetLedgerDimension` | bigint |  | Karşı hesap ve boyut birleşimi |
| `Sheet` | nvarchar |  | Maliyet sayfası |
| `Txt` | nvarchar |  | Açıklama metni |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |
| `OffsetLedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |

## LedgerAccrualTable

Tahakkuk şemaları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `AllocateKeyId`, `Period`, `PeriodLength`, `PeriodType`, `PostingFreq`, `ValuePosted`, `PostingDate`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CreditLedgerDimension` | bigint |  | Alacak hesabı (dağıtım) |
| `DebitLedgerDimension` | bigint |  | Borç hesabı (dağıtım) |
| `Description` | nvarchar |  | Açıklama |
| `Id` | nvarchar |  | Kimlik |
| `NumberSequenceTable` | bigint |  | Numara serisi |
| `TransTxt` | nvarchar |  | Hareket metni |
| `Voucher` | int |  | Fiş numarası |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `NumberSequenceTable` | [`NumberSequenceTable`](23-sistem.md#numbersequencetable) | RecId ile eşleşir |

## LedgerAllocationRule

Muhasebe dağıtım kuralları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `AllocationActive`, `AllocationDescription`, `AllocationMethod`, `CalculationType`, `DateInterval`, `DestinationAccountFrom`, `DestinationDimensionFrom`, `FixedValue`, `IntercompanyRule`, `OffsetAccountFrom`, `OffsetDimensionFrom`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CalculationAmount` | numeric |  | Hesaplanan tutar |
| `DataSource` | int |  | Veri kaynağı |
| `DateLastRun` | datetime |  | Son çalıştırma tarihi |
| `EffectiveEndDate` | datetime |  | Yürürlük bitiş tarihi |
| `EffectiveStartDate` | datetime |  | Yürürlük başlangıç tarihi |
| `OffsetDefaultDimension` | bigint |  | Karşı hesabın varsayılan boyutları |
| `OffsetLedgerDimension` | bigint |  | Karşı hesap ve boyut birleşimi |
| `RuleId` | nvarchar |  | Kural |
| `JournalName` | nvarchar |  | Günlük adı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `OffsetLedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |
| `JournalName` | [`LedgerJournalName`](#ledgerjournalname) | JournalName ile eşleşir |

## LedgerAllocationRuleSource

Dağıtım kuralının kaynağı

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `FieldSetting`, `SourceCriteria`, `SourceDimensionAttribute`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LineNum` | numeric |  | Satır numarası |
| `RuleID` | nvarchar |  | Kural |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## LedgerAllocationRuleDestination

Dağıtım kuralının hedefi

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `BasisId`, `FixedPercent`, `FixedWeight`, `ToCompany`, `ToDefaultDimension`, `ToLedgerDimension`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LineNum` | numeric |  | Satır numarası |
| `RuleID` | nvarchar |  | Kural |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## LedgerAllocateKey

Dönem dağıtım anahtarları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Fixed` | int |  | Sabit |
| `Key` | nvarchar |  | Anahtar |
| `Txt` | nvarchar |  | Açıklama metni |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## LedgerAllocateTrans

Dönem dağıtım anahtarının satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `PctProportion`, `Sort1980`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `Freq` | int |  | Sıklık |
| `FreqCode` | int |  | Sıklık kodu |
| `Key` | nvarchar |  | Anahtar |
| `LineNum` | numeric |  | Satır numarası |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |

## LedgerEliminationRule

Konsolidasyon eliminasyon kuralları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `SourceCompany`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Active` | int |  | Etkin |
| `DateLastRun` | datetime |  | Son çalıştırma tarihi |
| `Description` | nvarchar |  | Açıklama |
| `DestinationCompany` | nvarchar |  | Hedef şirket |
| `EffectiveEndDate` | datetime |  | Yürürlük bitiş tarihi |
| `EffectiveStartDate` | datetime |  | Yürürlük başlangıç tarihi |
| `JournalName` | nvarchar |  | Günlük adı |
| `RuleId` | nvarchar |  | Kural |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `JournalName` | [`LedgerJournalName`](#ledgerjournalname) | JournalName ile eşleşir |

## LedgerEliminationRuleLine

Eliminasyon kuralının satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `DestinationAccount`, `DestinationDimension`, `EliminationMethod`, `SourceAccount`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Amount` | numeric |  | Tutar |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `LedgerDimension` | bigint |  | Hesap ve boyut birleşimi (LedgerDimension) |
| `LineNum` | numeric |  | Satır numarası |
| `RuleId` | nvarchar |  | Kural |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |

## LedgerConsolidateHist

Konsolidasyon işlemlerinin geçmişi

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `CompanyIdOrigin`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## LedgerConsolidateHistRef

Konsolide edilen kayıtların bağlantısı

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RefRecId` | bigint |  | Referans kaydın RecId değeri |
| `TransRecid` | bigint |  | Hareketin kaydı |
| `TransTableId` | int |  | Hareketin tablosu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## LedgerExchAdjHist

Muhasebe kur değerlemelerinin geçmişi

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `MainAccountOptions`, `CurrencySelection`, `Reviewed`, `Reversal`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FromDate` | datetime |  | Başlangıç günü |
| `ToDate` | datetime |  | Bitiş günü |
| `LegalEntity` | nvarchar |  | Şirket (tüzel kişi) |
| `Notes` | nvarchar |  | Notlar |
| `QueryPacked` | varbinary |  | Paketlenmiş sorgu |
| `Ledger` | bigint |  | Defter |
| `AccountingDate` | datetime |  | Muhasebe tarihi |
| `SubledgerVoucher` | nvarchar |  | Alt defter fişi numarası |
| `ExchangeRateDate` | datetime |  | Kur tarihi |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `Ledger` | [`Ledger`](#ledger) | RecId ile eşleşir |

## LedgerPostingJournal

Yevmiye defteri tanımları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `LedgerPostingJournalId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Name` | nvarchar |  | Ad |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## LedgerPeriodModuleAccessControl

Dönemin modüllere göre açık veya kapalı olması

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `AccessLevel`, `LedgerFiscalCalendarPeriod`, `ModuleName`, `LedgerAccessLevel`, `LedgerUserGroupInfo`, `TaxAccessLevel`, `TaxUserGroupInfo`, `BankAccessLevel`, `BankUserGroupInfo`, `CustAccessLevel`, `CustUserGroupInfo`, `VendAccessLevel`, `VendUserGroupInfo`, `SalesAccessLevel`, `SalesUserGroupInfo`, `PurchAccessLevel`, `PurchUserGroupInfo`, `InventAccessLevel`, `InventUserGroupInfo`, `ProdAccessLevel`, `ProdUserGroupInfo`, `ProjectAccessLevel`, `ProjectUserGroupInfo`, `FixedAssetsAccessLevel`, `FixedAssetsUserGroupInfo`, `PayrollAccessLevel`, `PayrollUserGroupInfo`, `ExpenseAccessLevel`, `ExpenseUserGroupInfo`, `RetailAccessLevel`, `RetailUserGroupInfo`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `UserGroupInfo` | nvarchar |  | Kullanıcı grubu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `UserGroupInfo` | [`UserGroupInfo`](23-sistem.md#usergroupinfo) | Id ile eşleşir |

## TransactionReversalTrans

Ters kayıt yapılan hareketler

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `Last`, `Original`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RefRecId` | bigint |  | Referans kaydın RecId değeri |
| `RefTableId` | int |  | Referans tablonun numarası |
| `Reversed` | int |  | Ters kaydı yapıldı |
| `TraceNum` | nvarchar |  | İzleme numarası |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## ReasonTable

Neden kodları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `Asset`, `BankLGCancellationReason`, `BankLGPurposeCode`, `Cust`, `RAsset`, `RCash`, `Vend`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `Ledger` | int |  | Defter |
| `Reason` | nvarchar |  | Neden |
| `Bank` | int |  | Banka |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## ReasonTableRef

Kayıtlara girilen nedenler

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ReasonComment`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Reason` | nvarchar |  | Neden |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## TransactTxt

Hareketlere yazılan varsayılan metinler

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LanguageId` | nvarchar |  | Dil kodu |
| `TransactionType` | int |  | İşlemin türü |
| `Txt` | nvarchar |  | Açıklama metni |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## SubledgerJournalEntry

Alt defter fişi başlığı

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `ReferenceIdentityTransferStatus`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccountingEvent` | bigint |  | Muhasebe olayı |
| `FiscalCalendarPeriod` | bigint |  | Mali dönem |
| `JournalNumber` | nvarchar |  | Günlük no |
| `Ledger` | bigint |  | Defter |
| `PostingLayer` | int |  | Kayıt katmanı (0 güncel, 1 operasyon, 2 vergi) * |
| `Status` | int |  | Durum |
| `TransferId` | bigint |  | Transfer emri numarası |
| `Type` | int |  | Tür |
| `Voucher` | nvarchar |  | Fiş numarası |
| `VoucherDataAreaId` | nvarchar |  | Fişin şirketi |
| `TransTxt` | nvarchar |  | Hareket metni |
| `DocumentDate` | datetime |  | Belge tarihi |
| `DocumentNumber` | nvarchar |  | Belge no |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AccountingEvent` | [`AccountingEvent`](#accountingevent) | RecId ile eşleşir |
| `FiscalCalendarPeriod` | [`FiscalCalendarPeriod`](#fiscalcalendarperiod) | RecId ile eşleşir |
| `Ledger` | [`Ledger`](#ledger) | RecId ile eşleşir |

## SubledgerJournalAccountEntry

Alt defter fişi satırları

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `ExchangeRate1`, `ExchangeRate2`, `IsTransferredInDetail`, `OriginalTransferPolicy`, `ReportingExchangeRate1`, `ReportingExchangeRate2`, `AccountEntryEventRole`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccountingCurrencyAmount` | numeric |  | Şirket para birimiyle tutar |
| `ExchangeRateDate` | datetime |  | Kur tarihi |
| `HistoricalExchangeRateDate` | datetime |  | Tarihsel kur tarihi |
| `IsCorrection` | int |  | Düzeltme kaydı mı? |
| `LedgerDimension` | bigint |  | Hesap ve boyut birleşimi (LedgerDimension) |
| `PostingType` | int |  | Kayıt türü |
| `ReportingCurrencyAmount` | numeric |  | Raporlama para birimi tutarı |
| `Side` | int |  | Borç mu alacak mı? (alt defter) |
| `SubledgerJournalEntry` | bigint |  | Alt defter fişi |
| `TransactionCurrency` | nvarchar |  | İşlem para birimi |
| `TransactionCurrencyAmount` | numeric |  | İşlem para birimiyle tutarı |
| `GeneralJournalAccountEntry` | bigint |  | Muhasebe satırı |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |
| `SubledgerJournalEntry` | [`SubledgerJournalEntry`](#subledgerjournalentry) | RecId ile eşleşir |
| `TransactionCurrency` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `GeneralJournalAccountEntry` | [`GeneralJournalAccountEntry`](#generaljournalaccountentry) | RecId ile eşleşir |

## SubledgerVoucherGeneralJournalEntry

Alt defter fişi ile muhasebe fişi bağlantısı

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccountingDate` | datetime |  | Muhasebe tarihi |
| `GeneralJournalEntry` | bigint |  | Muhasebe fişi |
| `Voucher` | nvarchar |  | Fiş numarası |
| `VoucherDataAreaId` | nvarchar |  | Fişin şirketi |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `GeneralJournalEntry` | [`GeneralJournalEntry`](#generaljournalentry) | RecId ile eşleşir |

## SubledgerJournalAccountEntryDistribution

Alt defter satırının muhasebe dağılımı bağlantısı

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccountingCurrencyAmount` | numeric |  | Şirket para birimiyle tutar |
| `AccountingDistribution` | bigint |  | Muhasebe dağıtımı |
| `ParentDistribution` | bigint |  | Üst muhasebe dağılımı |
| `ReportingCurrencyAmount` | numeric |  | Raporlama para birimi tutarı |
| `SubledgerJournalAccountEntry` | bigint |  | Alt defter satırı |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AccountingDistribution` | [`AccountingDistribution`](#accountingdistribution) | RecId ile eşleşir |
| `SubledgerJournalAccountEntry` | [`SubledgerJournalAccountEntry`](#subledgerjournalaccountentry) | RecId ile eşleşir |

## AccountingDistribution

Belge satırının muhasebe dağılımı

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `FinalizeAccountingEvent`, `Number`, `ReferenceDistribution`, `ReferenceRole`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccountingDate` | datetime |  | Muhasebe tarihi |
| `AccountingEvent` | bigint |  | Muhasebe olayı |
| `AccountingLegalEntity` | bigint |  | Muhasebeleşen şirket |
| `AllocationFactor` | numeric |  | Dağıtım katsayısı |
| `AmountSource` | int |  | Tutarın kaynağı |
| `LedgerDimension` | bigint |  | Hesap ve boyut birleşimi (LedgerDimension) |
| `MonetaryAmount` | int |  | Dağıtım türü |
| `ParentDistribution` | bigint |  | Üst muhasebe dağılımı |
| `SourceDocumentHeader` | bigint |  | Kaynak belge |
| `SourceDocumentLine` | bigint |  | Kaynak belge satırı kaydı |
| `TransactionCurrency` | nvarchar |  | İşlem para birimi |
| `TransactionCurrencyAmount` | numeric |  | İşlem para birimiyle tutarı |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AccountingEvent` | [`AccountingEvent`](#accountingevent) | RecId ile eşleşir |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |
| `SourceDocumentHeader` | [`SourceDocumentHeader`](#sourcedocumentheader) | RecId ile eşleşir |
| `SourceDocumentLine` | [`SourceDocumentLine`](#sourcedocumentline) | RecId ile eşleşir |
| `TransactionCurrency` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |

## AccountingEvent

Muhasebe olayları

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `EventDateTime`, `IsAccountingRequired`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccountingDate` | datetime |  | Muhasebe tarihi |
| `SourceDocumentHeader` | bigint |  | Kaynak belge |
| `State` | int |  | Durum veya il |
| `Type` | int |  | Tür |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SourceDocumentHeader` | [`SourceDocumentHeader`](#sourcedocumentheader) | RecId ile eşleşir |

## SourceDocumentHeader

Kaynak belge başlığı

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccountingStatus` | int |  | Muhasebe durumu |
| `SourceRelationType` | int |  | Kaynak ilişki türü |
| `TypeEnumName` | nvarchar |  | Seçenek listesi (enum) adı |
| `TypeEnumValue` | int |  | Seçenek listesi (enum) değeri |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## SourceDocumentLine

Kaynak belge satırı

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `IsFinal`, `StateContainer`, `TermQuantity`, `DraftVersion`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccountingStatus` | int |  | Muhasebe durumu |
| `ExchangeRateDate` | datetime |  | Kur tarihi |
| `ParentSourceDocumentLine` | bigint |  | Üst kaynak belge satırı |
| `SourceDocumentHeader` | bigint |  | Kaynak belge |
| `SourceRelationType` | int |  | Kaynak ilişki türü |
| `TypeEnumName` | nvarchar |  | Seçenek listesi (enum) adı |
| `TypeEnumValue` | int |  | Seçenek listesi (enum) değeri |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SourceDocumentHeader` | [`SourceDocumentHeader`](#sourcedocumentheader) | RecId ile eşleşir |

## JournalizingDefinition

Muhasebeleştirme tanımları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `JournalizingDefinitionCode`, `JournalizingDefinitionDesc`, `JournalizingDefinitionModuleValue`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## FiscalCalendar

Mali takvimler

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CalendarId` | nvarchar |  | Takvim |
| `Description` | nvarchar |  | Açıklama |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## FiscalCalendarYear

Mali yıl tanımları

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `EndDate` | datetime |  | Bitiş tarihi |
| `FiscalCalendar` | bigint |  | Mali takvim |
| `Name` | nvarchar |  | Ad |
| `StartDate` | datetime |  | Başlangıç tarihi |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FiscalCalendar` | [`FiscalCalendar`](#fiscalcalendar) | RecId ile eşleşir |

## FiscalCalendarPeriod

Mali dönemler

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `EndDate` | datetime |  | Bitiş tarihi |
| `FiscalCalendar` | bigint |  | Mali takvim |
| `FiscalCalendarYear` | bigint |  | Mali yıl |
| `Month` | int |  | Ay |
| `Name` | nvarchar |  | Ad |
| `Quarter` | int |  | Çeyrek |
| `ShortName` | nvarchar |  | Kısa ad |
| `StartDate` | datetime |  | Başlangıç tarihi |
| `Type` | int |  | Tür |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FiscalCalendar` | [`FiscalCalendar`](#fiscalcalendar) | RecId ile eşleşir |
| `FiscalCalendarYear` | [`FiscalCalendarYear`](#fiscalcalendaryear) | RecId ile eşleşir |

## LedgerFiscalCalendarPeriod

Dönemin şirket bazında açık veya kapalı durumu

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FiscalCalendarPeriod` | bigint |  | Mali dönem |
| `Ledger` | bigint |  | Defter |
| `Status` | int |  | Durum |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FiscalCalendarPeriod` | [`FiscalCalendarPeriod`](#fiscalcalendarperiod) | RecId ile eşleşir |
| `Ledger` | [`Ledger`](#ledger) | RecId ile eşleşir |

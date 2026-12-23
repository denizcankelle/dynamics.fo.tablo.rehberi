# Proje Yönetimi Modülü

[← Ana sayfa](../README.md) · 37 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`ProjTable`](#projtable) | Projeler | 79 |
| [`ProjGroup`](#projgroup) | Proje grupları | 9 |
| [`ProjInvoiceTable`](#projinvoicetable) | Proje sözleşmeleri | 29 |
| [`ProjFundingSource`](#projfundingsource) | Proje finansman kaynakları | 18 |
| [`ProjCategory`](#projcategory) | Proje kategorileri | 9 |
| [`ProjCategoryGroup`](#projcategorygroup) | Proje kategori grupları | 5 |
| [`ProjJournalTable`](#projjournaltable) | Proje günlüğü başlığı | 32 |
| [`ProjJournalTrans`](#projjournaltrans) | Proje günlüğü satırları | 35 |
| [`ProjEmplTrans`](#projempltrans) | Saat hareketleri | 34 |
| [`ProjCostTrans`](#projcosttrans) | Masraf hareketleri | 33 |
| [`ProjItemTrans`](#projitemtrans) | Stok (malzeme) hareketleri | 33 |
| [`ProjRevenueTrans`](#projrevenuetrans) | Ücret (gelir) hareketleri | 34 |
| [`ProjOnAccTrans`](#projonacctrans) | Hakediş (ara fatura) hareketleri | 22 |
| [`ProjTransPosting`](#projtransposting) | Proje hareketlerinin muhasebe kayıtları | 28 |
| [`ProjEmplTransSale`](#projempltranssale) | Saat hareketinin satış tutarları | 15 |
| [`ProjCostTransSale`](#projcosttranssale) | Masraf hareketinin satış tutarları | 15 |
| [`ProjInvoiceJour`](#projinvoicejour) | Proje faturası başlığı | 66 |
| [`ProjInvoiceEmpl`](#projinvoiceempl) | Proje faturasındaki saatler | 25 |
| [`ProjInvoiceCost`](#projinvoicecost) | Proje faturasındaki masraflar | 25 |
| [`ProjInvoiceItem`](#projinvoiceitem) | Proje faturasındaki malzemeler | 51 |
| [`ProjInvoiceRevenue`](#projinvoicerevenue) | Proje faturasındaki ücretler | 30 |
| [`ProjInvoiceOnAcc`](#projinvoiceonacc) | Proje faturasındaki hakedişler | 23 |
| [`ProjProposalJour`](#projproposaljour) | Fatura teklifi başlığı | 58 |
| [`ProjForecastEmpl`](#projforecastempl) | Saat tahminleri | 35 |
| [`ProjForecastCost`](#projforecastcost) | Masraf tahminleri | 36 |
| [`ProjForecastRevenue`](#projforecastrevenue) | Ücret tahminleri | 34 |
| [`ProjForecastOnAcc`](#projforecastonacc) | Hakediş tahminleri | 17 |
| [`ProjBudget`](#projbudget) | Proje bütçesi | 6 |
| [`ProjBudgetLine`](#projbudgetline) | Proje bütçesi satırları | 10 |
| [`ProjParameters`](#projparameters) | Proje parametreleri | 27 |
| [`ProjLineProperty`](#projlineproperty) | Satır özellikleri (faturalanabilirlik) | 8 |
| [`ProjHourCostPrice`](#projhourcostprice) | Saat maliyet fiyatları | 11 |
| [`ProjHourSalesPrice`](#projhoursalesprice) | Saat satış fiyatları | 13 |
| [`ProjWIPTable`](#projwiptable) | Proje tahmin (hakediş) hesapları | 6 |
| [`TSTimesheetTable`](#tstimesheettable) | Zaman çizelgesi başlığı | 13 |
| [`TSTimesheetLine`](#tstimesheetline) | Zaman çizelgesi satırları | 20 |
| [`TSTimesheetLineWeek`](#tstimesheetlineweek) | Zaman çizelgesi satırının haftalık saatleri | 14 |

## ProjTable

Projeler

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `PSADoInvoiceCost`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ProjId` | nvarchar |  | Proje |
| `AlternateBudgetProject` | nvarchar |  | Alternatif bütçe projesi |
| `AssetId` | nvarchar |  | Varlık numarası |
| `BankDocumentType` | int |  | Banka belgesi türü |
| `CertifiedPayroll` | int |  | Onaylı bordro gerekli |
| `CheckBudget` | int |  | Bütçeyi denetle |
| `CompleteScheduled` | int |  | Tamamlanan plan |
| `Created` | datetime |  | Oluşturulma zamanı |
| `CustAccount` | nvarchar |  | Müşteri hesabı |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DeliveryLocation` | bigint |  | Teslimat yeri |
| `DlvName` | nvarchar |  | Teslim edilecek ad |
| `Email` | nvarchar |  | E-posta |
| `EndDate` | datetime |  | Bitiş tarihi |
| `ExtensionDate` | datetime |  | Uzatma tarihi |
| `Format` | nvarchar |  | Biçim |
| `Header` | int |  | Başlık |
| `JobId` | nvarchar |  | İş numarası |
| `JobPayType` | int |  | İş ödeme türü |
| `MinTimeIncrement` | numeric |  | En küçük süre adımı |
| `Name` | nvarchar |  | Ad |
| `OCIP` | int |  | İşveren denetimindeki sigorta programı var mı? |
| `OCIPGL` | int |  | İşveren sigortası genel sorumluluğu kapsıyor mu? |
| `ParentId` | nvarchar |  | Üst kayıt kodu |
| `ProjBudgetaryControlOn` | int |  | Proje bütçe denetimi açık |
| `ProjBudgetInterval` | int |  | Proje bütçe aralığı |
| `ProjBudgetManagement` | int |  | Proje bütçe yönetimi |
| `ProjBudgetOverrunOption` | int |  | Bütçe aşımı seçeneği |
| `ProjCarryForwardNegativeBudget` | int |  | Eksi bütçeyi devret |
| `ProjCarryForwardRemainingBudget` | int |  | Kalan bütçeyi devret |
| `ProjectedEndDate` | datetime |  | Öngörülen bitiş tarihi |
| `ProjectedStartDate` | datetime |  | Öngörülen başlangıç tarihi |
| `ProjGroupId` | nvarchar |  | Proje grubu |
| `ProjInvoiceProjId` | nvarchar |  | Faturalanan proje sözleşmesi |
| `ProjLedgerPosting` | int |  | Projenin muhasebeleşmesi |
| `ProjLinePropertySearch` | int |  | Satır özelliği arama |
| `ProjPriceGroup` | nvarchar |  | Proje fiyat grubu |
| `PSAForecastModelId` | nvarchar |  | Proje tahmin modeli |
| `PSAForecastModelIdExternal` | nvarchar |  | Dış proje tahmin modeli |
| `PSAInvoiceMethod` | int |  | Proje faturalama yöntemi |
| `PSAProjStatus` | int |  | Projenin durumu |
| `PSAResSchedStatus` | int |  | Kaynak planlama durumu |
| `PSASchedCalendarId` | nvarchar |  | Plan takvimi |
| `PSASchedDuration` | numeric |  | Plan süresi |
| `PSASchedEffort` | numeric |  | Plan iş yükü |
| `PSASchedEndDate` | datetime |  | Plan bitiş tarihi |
| `PSASchedFromTime` | int |  | Plan başlangıç saati |
| `PSASchedIgnoreCalendar` | int |  | Plan takvimini yok say |
| `PSASchedScheduled` | int |  | Planlandı |
| `PSASchedStartDate` | datetime |  | Plan başlangıç tarihi |
| `PSASchedToTime` | int |  | Plan bitiş saati |
| `PSASchedUseDuration` | int |  | Plan süresini kullan |
| `RequireActivityExpenseForecast` | int |  | Masraf tahmininde aktivite zorunlu |
| `RequireActivityExpenseTrx` | int |  | Masraf kaydında aktivite zorunlu |
| `RequireActivityHourForecast` | int |  | Saat tahmininde aktivite zorunlu |
| `RequireActivityHourTrx` | int |  | Saat kaydında aktivite zorunlu |
| `RequireActivityItemForecast` | int |  | Stok tahmininde aktivite zorunlu |
| `RequireActivityItemTrx` | int |  | Stok kaydında aktivite zorunlu |
| `sortingId` | nvarchar |  | Sıralama 1 |
| `StartDate` | datetime |  | Başlangıç tarihi |
| `Status` | int |  | Durum |
| `TaxGroupId` | nvarchar |  | Vergi grubu kodu |
| `Template` | int |  | Şablon |
| `TimePostDetailSummary` | int |  | Zaman kaydını ayrıntılı veya özet yaz |
| `Type` | int |  | Tür |
| `UseAlternateProject` | int |  | Alternatif projeyi kullan |
| `UseBudgeting` | int |  | Bütçe kullan |
| `ValidateProjCategory` | int |  | Proje kategorisini denetle |
| `WIPProject` | nvarchar |  | Yarı mamul projesi |
| `WorkerPSAArchitect` | bigint |  | Proje mimarı |
| `WorkerResponsible` | bigint |  | Sorumlu çalışan |
| `WorkerResponsibleFinancial` | bigint |  | Finans sorumlusu |
| `WorkerResponsibleSales` | bigint |  | Satış sorumlusu |
| `Description` | nvarchar |  | Açıklama |
| `TemplateApplied` | int |  | Uygulanan şablon |
| `AlertTimeFrameWeeks` | int |  | Uyarı süresi (hafta) |
| `ProjDataSource` | bigint |  | Projenin veri kaynağı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AssetId` | [`AssetTable`](08-duran-varlik.md#assettable) | AssetId ile eşleşir |
| `CustAccount` | [`CustTable`](04-musteri.md#custtable) | AccountNum ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `ProjGroupId` | [`ProjGroup`](#projgroup) | ProjGroupId ile eşleşir |
| `ProjInvoiceProjId` | [`ProjInvoiceTable`](#projinvoicetable) | ProjInvoiceProjId ile eşleşir |
| `TaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |

## ProjGroup

Proje grupları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `AccruedCostCategoryId`, `CompletePrincip`, `costTransCost`, `CostTransTurnover`, `EmplTransCost`, `EmplTransTurnover`, `ForeseablesLosses`, `InvoicePosting`, `ItemTransCost`, `ItemTransTurnover`, `LedgerPosting`, `MatchingPrincip`, `ProductionCategoryId`, `ProfitCategoryId`, `RevenueTransTurnover`, `SalesPriceMatchingPrincip`, `SalesvalueCategoryId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CheckBudget` | int |  | Bütçeyi denetle |
| `ControlId` | nvarchar |  | Denetim kimliği |
| `Name` | nvarchar |  | Ad |
| `PeriodId` | nvarchar |  | Dönem kimliği |
| `ProjGroupId` | nvarchar |  | Proje grubu |
| `ProjLinePropertySearch` | int |  | Satır özelliği arama |
| `projType` | int |  | Proje türü (zaman ve malzeme, sabit fiyat, iç) |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## ProjInvoiceTable

Proje sözleşmeleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `EInvoiceLineSpec`, `ForecastInvoiceFrequency`, `ProjEnableAdvancedFunding`, `ProjLockSalesCurrency`, `PSAContractDate`, `PSAContractLines`, `PSAProgressInvoicing`, `PSARetainPercent`, `TransactionCodeId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BankAccount` | nvarchar |  | Banka hesabı |
| `BankCentralBankPurposeCode` | nvarchar |  | Merkez bankası amaç kodu |
| `bankcentralBankPurposeText` | nvarchar |  | Merkez bankası amaç metni |
| `CashDisc` | nvarchar |  | Nakit indirimi |
| `CurrencyId` | nvarchar |  | Para birimi (kod) |
| `CustPurchaseOrder` | nvarchar |  | Müşterinin satınalma siparişi |
| `CustRef` | nvarchar |  | Müşterinin referansı |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `Description` | nvarchar |  | Açıklama |
| `EInvoiceAccountCode` | nvarchar |  | e-Fatura muhasebe hesap kodu |
| `GiroType` | int |  | Ödeme formu türü |
| `IndividualBuffer` | nvarchar |  | Tekil tampon |
| `InvoiceLocation` | bigint |  | Fatura yeri |
| `ListCodeId` | int |  | Liste kodu |
| `MinTimeIncrement` | numeric |  | En küçük süre adımı |
| `Name` | nvarchar |  | Ad |
| `NumberSequenceGroupId` | nvarchar |  | Numara serisi grubu kodu |
| `Payment` | nvarchar |  | Ödeme koşulu |
| `Paymentsched` | nvarchar |  | Ödeme planı |
| `PostingProfile` | nvarchar |  | Kayıt profili |
| `ProjInvoiceProjId` | nvarchar |  | Faturalanan proje sözleşmesi |
| `ProjPriceGroup` | nvarchar |  | Proje fiyat grubu |
| `PSARetainScheduleId` | nvarchar |  | Teminat kesinti planı |
| `SalesResponsible` | bigint |  | Satış sorumlusu |
| `TaxGroupId` | nvarchar |  | Vergi grubu kodu |
| `TimePostDetailSummary` | int |  | Zaman kaydını ayrıntılı veya özet yaz |
| `ProjDataSource` | bigint |  | Projenin veri kaynağı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CashDisc` | [`CashDisc`](05-satici.md#cashdisc) | CashDiscCode ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `Payment` | [`PaymTerm`](05-satici.md#paymterm) | PaymTermId ile eşleşir |
| `PostingProfile` | [`CustLedger`](04-musteri.md#custledger) | PostingProfile ile eşleşir |
| `TaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |

## ProjFundingSource

Proje finansman kaynakları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `CashDiscountId`, `ContractId`, `EInvoiceLineSpec`, `InvoiceName`, `PaymentscheduleId`, `PaymentTermsId`, `ProjGrant`, `PSACustRetentionTermId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ContactPersonId` | nvarchar |  | İlgili kişi kodu |
| `CustAccount` | nvarchar |  | Müşteri hesabı |
| `CustPurchaseOrder` | nvarchar |  | Müşterinin satınalma siparişi |
| `CustRef` | nvarchar |  | Müşterinin referansı |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `EInvoiceAccountCode` | nvarchar |  | e-Fatura muhasebe hesap kodu |
| `FundingSourceId` | nvarchar |  | Finansman kaynağı |
| `FundingType` | int |  | Finansman türü |
| `GiroType` | int |  | Ödeme formu türü |
| `IndividualBuffer` | nvarchar |  | Tekil tampon |
| `InvoiceLocation` | bigint |  | Fatura yeri |
| `LanguageId` | nvarchar |  | Dil kodu |
| `NumberSequenceGroupId` | nvarchar |  | Numara serisi grubu kodu |
| `Party` | bigint |  | Taraf (kişi veya kuruluş kaydı) |
| `PostingProfile` | nvarchar |  | Kayıt profili |
| `PSAInvoiceFormats` | int |  | Proje fatura biçimi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ContactPersonId` | [`ContactPerson`](11-crm.md#contactperson) | ContactPersonId ile eşleşir |
| `CustAccount` | [`CustTable`](04-musteri.md#custtable) | AccountNum ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `Party` | [`DirPartyTable`](22-kurulus-adres.md#dirpartytable) | RecId ile eşleşir |
| `PostingProfile` | [`CustLedger`](04-musteri.md#custledger) | PostingProfile ile eşleşir |

## ProjCategory

Proje kategorileri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ProjCategoryEmplOption`, `PSACustPaymentRetention`, `PSAIndirectComponent`, `SetupEstimate`, `SetupSubscription`, `TsAbsence`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Active` | int |  | Etkin |
| `CategoryGroupId` | nvarchar |  | Kategori grubu |
| `CategoryId` | nvarchar |  | Kategori kodu |
| `CategoryType` | int |  | Kategori türü |
| `Name` | nvarchar |  | Ad |
| `TaxItemGroupId` | nvarchar |  | Stok vergi grubu kodu |
| `TaxRateType` | bigint |  | Vergi oranı türü |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `TaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |

## ProjCategoryGroup

Proje kategori grupları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CategoryGroupId` | nvarchar |  | Kategori grubu |
| `CategoryType` | int |  | Kategori türü |
| `Name` | nvarchar |  | Ad |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## ProjJournalTable

Proje günlüğü başlığı

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `PostPayroll`, `PostPL`, `PostWIP`, `ProjQty`, `PSAPeriodEnd`, `PSAPeriodStart`, `StatusNameId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BlockUserGroupId` | nvarchar |  | Bloke eden kullanıcı grubu |
| `BlockUserId` | nvarchar |  | Bloke eden kullanıcı |
| `CategoryId` | nvarchar |  | Kategori kodu |
| `DeletePostedLines` | int |  | Kaydedilen satırları sil |
| `Description` | nvarchar |  | Açıklama |
| `DetailSummary` | int |  | Ayrıntı veya özet |
| `JournalId` | nvarchar |  | Günlük |
| `JournalIdOriginal` | nvarchar |  | İlk günlük |
| `JournalNameId` | nvarchar |  | Günlük adı kodu |
| `JournalType` | int |  | Günlük türü |
| `LinePropertyId` | nvarchar |  | Satır özelliği |
| `NumOfLines` | int |  | Satır sayısı |
| `Posted` | int |  | Kaydedildi |
| `PostedDateTime` | datetime |  | Kaydetme zamanı |
| `PostedUserId` | nvarchar |  | Kaydeden kullanıcı |
| `ProjId` | nvarchar |  | Proje |
| `ProjTransDate` | datetime |  | Proje hareket tarihi |
| `Resource` | bigint |  | Kaynak kaydı |
| `SalesPrice` | numeric |  | Satış fiyatı |
| `SessionId` | int |  | Oturum |
| `SessionLoginDateTime` | datetime |  | Oturum açma zamanı |
| `Status` | nvarchar |  | Durum |
| `SystemBlocked` | int |  | Sistem engelledi |
| `TimesheetNbr` | nvarchar |  | Zaman çizelgesi numarası |
| `Txt` | nvarchar |  | Açıklama metni |
| `VoucherChange` | int |  | Fiş değişimi |
| `VoucherDateChange` | int |  | Fişin tarih değişimi |
| `VoucherDraw` | int |  | Senet düzenleme fişi |
| `VoucherNumberSequenceTable` | bigint |  | Fiş numara serisi |
| `Worker` | bigint |  | Çalışan |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `LinePropertyId` | [`ProjLineProperty`](#projlineproperty) | LinePropertyId ile eşleşir |
| `ProjId` | [`ProjTable`](#projtable) | ProjId ile eşleşir |

## ProjJournalTrans

Proje günlüğü satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ProjPriceGroupID`, `EntAssetWorkOrderLine`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ActivityNumber` | nvarchar |  | Aktivite numarası |
| `CategoryId` | nvarchar |  | Kategori kodu |
| `CostPrice` | numeric |  | Birim maliyet |
| `CurrencyId` | nvarchar |  | Para birimi (kod) |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `FromTime` | int |  | Başlangıç saati |
| `JournalId` | nvarchar |  | Günlük |
| `LineNum` | numeric |  | Satır numarası |
| `LinePropertyId` | nvarchar |  | Satır özelliği |
| `PeriodDate` | datetime |  | Dönem tarihi |
| `ProjId` | nvarchar |  | Proje |
| `ProjTransDate` | datetime |  | Proje hareket tarihi |
| `PSAIndirectComponentGroup` | nvarchar |  | Dolaylı bileşen grubu |
| `PSAPercentCompl` | numeric |  | Tamamlanma yüzdesi |
| `PSAProjOrigTransId` | nvarchar |  | İlk proje hareketi |
| `PSAWrkCtrId` | nvarchar |  | Proje kaynağı kodu |
| `Qty` | numeric |  | Miktar |
| `Resource` | bigint |  | Kaynak kaydı |
| `ResourceCategory` | bigint |  | Kaynak kategorisi |
| `ReverseDate` | datetime |  | Ters kayıt tarihi |
| `ReverseEntry` | int |  | Ters kayıt |
| `RevRecId` | bigint |  | Gelir tanıma kimliği |
| `SalesPrice` | numeric |  | Satış fiyatı |
| `TaxGroupId` | nvarchar |  | Vergi grubu kodu |
| `TaxItemGroupId` | nvarchar |  | Stok vergi grubu kodu |
| `ToTime` | int |  | Bitiş saati |
| `TransDate` | datetime |  | Hareket tarihi |
| `TransId` | nvarchar |  | Hareket kimliği |
| `Txt` | nvarchar |  | Açıklama metni |
| `Voucher` | nvarchar |  | Fiş numarası |
| `WebTransaction` | int |  | Web işlemi |
| `Worker` | bigint |  | Çalışan |
| `FundingSource` | bigint |  | Finansman kaynağı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `LinePropertyId` | [`ProjLineProperty`](#projlineproperty) | LinePropertyId ile eşleşir |
| `ProjId` | [`ProjTable`](#projtable) | ProjId ile eşleşir |
| `TaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `TaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |

## ProjEmplTrans

Saat hareketleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TransId` | nvarchar |  | Hareket kimliği |
| `ActivityNumber` | nvarchar |  | Aktivite numarası |
| `AdjRefTransId` | nvarchar |  | Düzeltilen hareketin kimliği |
| `CategoryId` | nvarchar |  | Kategori kodu |
| `CurrencyId` | nvarchar |  | Para birimi (kod) |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `FromTime` | int |  | Başlangıç saati |
| `IsCorrection` | int |  | Düzeltme kaydı mı? |
| `LinePropertyId` | nvarchar |  | Satır özelliği |
| `ProjId` | nvarchar |  | Proje |
| `PSAContractLineNum` | nvarchar |  | Proje sözleşmesi satır numarası |
| `PSAIndirectComponentGroup` | nvarchar |  | Dolaylı bileşen grubu |
| `PSAPercentCompl` | numeric |  | Tamamlanma yüzdesi |
| `PSAProjOrigTransId` | nvarchar |  | İlk proje hareketi |
| `PSAWrkCtrId` | nvarchar |  | Proje kaynağı kodu |
| `Qty` | numeric |  | Miktar |
| `Resource` | bigint |  | Kaynak kaydı |
| `ResourceCategory` | bigint |  | Kaynak kategorisi |
| `TaxGroupId` | nvarchar |  | Vergi grubu kodu |
| `TaxItemGroupId` | nvarchar |  | Stok vergi grubu kodu |
| `TotalCostAmountCur` | numeric |  | Toplam maliyet (işlem para birimi) |
| `TotalSalesAmountCur` | numeric |  | Toplam satış tutarı (işlem para birimi) |
| `ToTime` | int |  | Bitiş saati |
| `TransactionOrigin` | int |  | İşlemin kaynağı |
| `TransDate` | datetime |  | Hareket tarihi |
| `TransIdRef` | nvarchar |  | Bağlı hareket kimliği |
| `Txt` | nvarchar |  | Açıklama metni |
| `VoucherJournal` | nvarchar |  | Yevmiye fişi |
| `Worker` | bigint |  | Çalışan |
| `WorkerLegalEntity` | bigint |  | Çalışanın şirketi |
| `VendInvoiceTrans` | bigint |  | Satıcı faturası satırı |
| `BookableResourceName` | nvarchar |  | Kaynak adı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `LinePropertyId` | [`ProjLineProperty`](#projlineproperty) | LinePropertyId ile eşleşir |
| `ProjId` | [`ProjTable`](#projtable) | ProjId ile eşleşir |
| `TaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `TaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |
| `VendInvoiceTrans` | [`VendInvoiceTrans`](05-satici.md#vendinvoicetrans) | RecId ile eşleşir |

## ProjCostTrans

Masraf hareketleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `InvestmentTaxAmountMST`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TransId` | nvarchar |  | Hareket kimliği |
| `ActivityNumber` | nvarchar |  | Aktivite numarası |
| `AdjRefTransId` | nvarchar |  | Düzeltilen hareketin kimliği |
| `CategoryId` | nvarchar |  | Kategori kodu |
| `CurrencyId` | nvarchar |  | Para birimi (kod) |
| `CurrencyIdCost` | nvarchar |  | Maliyet para birimi |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `IsCorrection` | int |  | Düzeltme kaydı mı? |
| `LinePropertyId` | nvarchar |  | Satır özelliği |
| `ProjId` | nvarchar |  | Proje |
| `PSAContractLineNum` | nvarchar |  | Proje sözleşmesi satır numarası |
| `PSAProjOrigTransId` | nvarchar |  | İlk proje hareketi |
| `Qty` | numeric |  | Miktar |
| `Resource` | bigint |  | Kaynak kaydı |
| `ResourceCategory` | bigint |  | Kaynak kategorisi |
| `TaxGroupId` | nvarchar |  | Vergi grubu kodu |
| `TaxItemGroupId` | nvarchar |  | Stok vergi grubu kodu |
| `TotalCostAmountCur` | numeric |  | Toplam maliyet (işlem para birimi) |
| `TotalSalesAmountCur` | numeric |  | Toplam satış tutarı (işlem para birimi) |
| `TransactionOrigin` | int |  | İşlemin kaynağı |
| `TransDate` | datetime |  | Hareket tarihi |
| `TransIdRef` | nvarchar |  | Bağlı hareket kimliği |
| `Txt` | nvarchar |  | Açıklama metni |
| `VoucherJournal` | nvarchar |  | Yevmiye fişi |
| `Worker` | bigint |  | Çalışan |
| `WorkerLegalEntity` | bigint |  | Çalışanın şirketi |
| `LedgerJournalTrans` | bigint |  | Günlük satırı |
| `VendInvoiceTrans` | bigint |  | Satıcı faturası satırı |
| `VendorAccount` | nvarchar |  | Satıcının hesap numarası |
| `VendorName` | nvarchar |  | Satıcı adı |
| `BookableResourceName` | nvarchar |  | Kaynak adı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `LinePropertyId` | [`ProjLineProperty`](#projlineproperty) | LinePropertyId ile eşleşir |
| `ProjId` | [`ProjTable`](#projtable) | ProjId ile eşleşir |
| `TaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `TaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |
| `LedgerJournalTrans` | [`LedgerJournalTrans`](01-genel-muhasebe.md#ledgerjournaltrans) | RecId ile eşleşir |
| `VendInvoiceTrans` | [`VendInvoiceTrans`](05-satici.md#vendinvoicetrans) | RecId ile eşleşir |
| `VendorAccount` | [`VendTable`](05-satici.md#vendtable) | AccountNum ile eşleşir |

## ProjItemTrans

Stok (malzeme) hareketleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ProjTransIdRef`, `VendInvoiceTransRecId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ProjTransId` | nvarchar |  | Proje hareketi numarası |
| `ActivityNumber` | nvarchar |  | Aktivite numarası |
| `AdjRefTransId` | nvarchar |  | Düzeltilen hareketin kimliği |
| `CategoryId` | nvarchar |  | Kategori kodu |
| `CurrencyId` | nvarchar |  | Para birimi (kod) |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `InventTransId` | nvarchar |  | Lot kimliği (stok hareketi bağlantısı) |
| `IsCorrection` | int |  | Düzeltme kaydı mı? |
| `ItemId` | nvarchar |  | Stok kodu |
| `LedgerDimension` | bigint |  | Hesap ve boyut birleşimi (LedgerDimension) |
| `LinePropertyId` | nvarchar |  | Satır özelliği |
| `PackingSlipId` | nvarchar |  | İrsaliye numarası |
| `ProjAdjustRefId` | nvarchar |  | Düzeltilen proje hareketi |
| `ProjId` | nvarchar |  | Proje |
| `PSAContractLineNum` | nvarchar |  | Proje sözleşmesi satır numarası |
| `PSAProjOrigTransId` | nvarchar |  | İlk proje hareketi |
| `Qty` | numeric |  | Miktar |
| `SalesUnit` | nvarchar |  | Satış birimi |
| `TaxGroupId` | nvarchar |  | Vergi grubu kodu |
| `TaxItemGroupId` | nvarchar |  | Stok vergi grubu kodu |
| `TotalCostAmountCur` | numeric |  | Toplam maliyet (işlem para birimi) |
| `TotalSalesAmountCur` | numeric |  | Toplam satış tutarı (işlem para birimi) |
| `TransactionOrigin` | int |  | İşlemin kaynağı |
| `TransDate` | datetime |  | Hareket tarihi |
| `Txt` | nvarchar |  | Açıklama metni |
| `VoucherPackingSlip` | nvarchar |  | İrsaliye fişi |
| `SalesQty` | numeric |  | Satış miktarı |
| `VendorAccount` | nvarchar |  | Satıcının hesap numarası |
| `VendorName` | nvarchar |  | Satıcı adı |
| `BookableResourceName` | nvarchar |  | Kaynak adı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |
| `LinePropertyId` | [`ProjLineProperty`](#projlineproperty) | LinePropertyId ile eşleşir |
| `ProjId` | [`ProjTable`](#projtable) | ProjId ile eşleşir |
| `TaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `TaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |
| `VendorAccount` | [`VendTable`](05-satici.md#vendtable) | AccountNum ile eşleşir |

## ProjRevenueTrans

Ücret (gelir) hareketleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `SMASubscriptionPeriodType`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TransId` | nvarchar |  | Hareket kimliği |
| `AdjRefTransId` | nvarchar |  | Düzeltilen hareketin kimliği |
| `CategoryId` | nvarchar |  | Kategori kodu |
| `CurrencyId` | nvarchar |  | Para birimi (kod) |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `IsCorrection` | int |  | Düzeltme kaydı mı? |
| `IsReleased` | int |  | Serbest bırakıldı mı? |
| `IsRetained` | int |  | Alıkonuldu mu? |
| `LinePropertyId` | nvarchar |  | Satır özelliği |
| `Price` | numeric |  | Fiyat |
| `ProjId` | nvarchar |  | Proje |
| `PSAContractLineNum` | nvarchar |  | Proje sözleşmesi satır numarası |
| `PSAProjOrigTransId` | nvarchar |  | İlk proje hareketi |
| `Qty` | numeric |  | Miktar |
| `Resource` | bigint |  | Kaynak kaydı |
| `ResourceCategory` | bigint |  | Kaynak kategorisi |
| `SMABasePrice` | numeric |  | Servis abonelik temel fiyatı |
| `SMAEnddate` | datetime |  | Servis dönemi bitişi |
| `SMAIndex` | numeric |  | Servis abonelik endeksi |
| `SMAStartDate` | datetime |  | Servis dönemi başlangıcı |
| `SMASubscriptionId` | nvarchar |  | Servis aboneliği |
| `TaxGroupId` | nvarchar |  | Vergi grubu kodu |
| `TaxItemGroupId` | nvarchar |  | Stok vergi grubu kodu |
| `TotalSalesAmountCur` | numeric |  | Toplam satış tutarı (işlem para birimi) |
| `TransactionOrigin` | int |  | İşlemin kaynağı |
| `TransDate` | datetime |  | Hareket tarihi |
| `TransIdRef` | nvarchar |  | Bağlı hareket kimliği |
| `Txt` | nvarchar |  | Açıklama metni |
| `VoucherJournal` | nvarchar |  | Yevmiye fişi |
| `Worker` | bigint |  | Çalışan |
| `ActivityNumber` | nvarchar |  | Aktivite numarası |
| `BookableResourceName` | nvarchar |  | Kaynak adı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `LinePropertyId` | [`ProjLineProperty`](#projlineproperty) | LinePropertyId ile eşleşir |
| `ProjId` | [`ProjTable`](#projtable) | ProjId ile eşleşir |
| `TaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `TaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |

## ProjOnAccTrans

Hakediş (ara fatura) hareketleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `PSAProjProgressInvoice`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ActivityNumber` | nvarchar |  | Aktivite numarası |
| `CurrencyId` | nvarchar |  | Para birimi (kod) |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `Description` | nvarchar |  | Açıklama |
| `IsMilestoneComplete` | int |  | Aşama tamamlandı mı? |
| `ProjID` | nvarchar |  | Proje |
| `PSAContractLineNum` | nvarchar |  | Proje sözleşmesi satır numarası |
| `PSAIsOnAccount` | int |  | Hakediş mi? |
| `PSARefRecId` | bigint |  | Proje referans kaydı |
| `PSARefRecIdBudgetTrans` | bigint |  | Bütçe hareketi kaydı |
| `PSARefTableIdBudgetTrans` | int |  | Bütçe hareketi tablosu |
| `Qty` | numeric |  | Miktar |
| `TaxGroupId` | nvarchar |  | Vergi grubu kodu |
| `TaxItemGroupId` | nvarchar |  | Stok vergi grubu kodu |
| `TotalSalesAmountCur` | numeric |  | Toplam satış tutarı (işlem para birimi) |
| `TransactionOrigin` | int |  | İşlemin kaynağı |
| `TransDate` | datetime |  | Hareket tarihi |
| `TransId` | nvarchar |  | Hareket kimliği |
| `AdjRefTransId` | nvarchar |  | Düzeltilen hareketin kimliği |
| `TransIdRef` | nvarchar |  | Bağlı hareket kimliği |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `TaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `TaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |

## ProjTransPosting

Proje hareketlerinin muhasebe kayıtları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `EmplItemId`, `LedgerOrigin`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ActivityNumber` | nvarchar |  | Aktivite numarası |
| `AmountMst` | numeric |  | Şirket para birimiyle tutar |
| `CategoryId` | nvarchar |  | Kategori kodu |
| `costSales` | int |  | Maliyet mi satış mı? |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `InventTransId` | nvarchar |  | Lot kimliği (stok hareketi bağlantısı) |
| `LedgerDimension` | bigint |  | Hesap ve boyut birleşimi (LedgerDimension) |
| `LedgerTransDate` | datetime |  | Muhasebe hareket tarihi |
| `PaymentDate` | datetime |  | Ödeme tarihi |
| `PaymentStatus` | int |  | Ödeme durumu |
| `PostingType` | int |  | Kayıt türü |
| `ProjAdjustRefId` | nvarchar |  | Düzeltilen proje hareketi |
| `ProjFundingSource` | bigint |  | Proje finansman kaynağı |
| `ProjId` | nvarchar |  | Proje |
| `ProjTransDate` | datetime |  | Proje hareket tarihi |
| `ProjTransType` | int |  | Proje hareket türü |
| `ProjType` | int |  | Proje türü (zaman ve malzeme, sabit fiyat, iç) |
| `Qty` | numeric |  | Miktar |
| `Resource` | bigint |  | Kaynak kaydı |
| `ResourceCategory` | bigint |  | Kaynak kategorisi |
| `SubscriptionId` | nvarchar |  | Abonelik |
| `TransactionOrigin` | int |  | İşlemin kaynağı |
| `TransId` | nvarchar |  | Hareket kimliği |
| `Voucher` | nvarchar |  | Fiş numarası |
| `Worker` | bigint |  | Çalışan |
| `WorkerLegalEntity` | bigint |  | Çalışanın şirketi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |
| `ProjFundingSource` | [`ProjFundingSource`](#projfundingsource) | RecId ile eşleşir |
| `ProjId` | [`ProjTable`](#projtable) | ProjId ile eşleşir |

## ProjEmplTransSale

Saat hareketinin satış tutarları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `PSAIndirectInvoice`, `PSAIndirectRevenue`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ControlId` | nvarchar |  | Denetim kimliği |
| `ControlVersion` | int |  | Denetim sürümü |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `FundingSource` | bigint |  | Finansman kaynağı |
| `LedgerSalesAmount` | numeric |  | Muhasebeye yazılan satış tutarı |
| `LedgerSalesPosted` | int |  | Satış muhasebeye yazıldı |
| `LedgerTransdate` | datetime |  | Muhasebe hareket tarihi |
| `LineAmount` | numeric |  | Satır tutarı |
| `SalesPrice` | numeric |  | Satış fiyatı |
| `TransId` | nvarchar |  | Hareket kimliği |
| `TransStatus` | int |  | Hareket durumu |
| `WIPPeriod` | datetime |  | Yarı mamul dönemi |
| `WIPType` | int |  | Yarı mamul türü |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |

## ProjCostTransSale

Masraf hareketinin satış tutarları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ControlId` | nvarchar |  | Denetim kimliği |
| `ControlVersion` | int |  | Denetim sürümü |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `FundingSource` | bigint |  | Finansman kaynağı |
| `LedgerSalesAmount` | numeric |  | Muhasebeye yazılan satış tutarı |
| `LedgerSalesPosted` | int |  | Satış muhasebeye yazıldı |
| `LedgerTransdate` | datetime |  | Muhasebe hareket tarihi |
| `LineAmount` | numeric |  | Satır tutarı |
| `SalesPrice` | numeric |  | Satış fiyatı |
| `TransId` | nvarchar |  | Hareket kimliği |
| `TransStatus` | int |  | Hareket durumu |
| `WIPPeriod` | datetime |  | Yarı mamul dönemi |
| `WIPType` | int |  | Yarı mamul türü |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |

## ProjInvoiceJour

Proje faturası başlığı

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `EInvoiceLineSpecific`, `PostingJournalId`, `ProjInvoiceType`, `PSAEndDateMaxInvoiceId`, `SMASpecIndexCalc`, `IsProforma`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OrderAccount` | nvarchar |  | Siparişi veren cari |
| `CashDisc` | numeric |  | Nakit indirimi |
| `CashDiscCode` | nvarchar |  | Nakit indirimi kodu |
| `CashDiscDate` | datetime |  | Nakit indiriminin son tarihi |
| `CashDiscPercent` | numeric |  | Nakit indirimi yüzdesi |
| `CostValue` | numeric |  | Maliyet değeri |
| `CurrencyId` | nvarchar |  | Para birimi (kod) |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DeliveryName` | nvarchar |  | Teslimat adı |
| `DeliveryPostalAddress` | bigint |  | Teslimat posta adresi |
| `Description` | nvarchar |  | Açıklama |
| `DirectDebitMandate` | bigint |  | Doğrudan borçlandırma talimatı |
| `DlvMode` | nvarchar |  | Teslim şekli |
| `DlvTerm` | nvarchar |  | Teslim koşulu |
| `DueDate` | datetime |  | Vade tarihi |
| `EInvoiceAccountCode` | nvarchar |  | e-Fatura muhasebe hesap kodu |
| `EndDisc` | numeric |  | Fatura altı indirim |
| `EnterpriseNumber` | nvarchar |  | Kurum numarası |
| `EUSalesList` | nvarchar |  | AB satış listesinde |
| `ExchRate` | numeric |  | Döviz kuru |
| `ExchrateSecondary` | numeric |  | İkincil kur |
| `GiroType` | int |  | Ödeme formu türü |
| `InterCompanyPosted` | int |  | Şirketler arası kayıt yapıldı |
| `IntrastatDispatchId` | nvarchar |  | Intrastat bildirim numarası |
| `InvoiceAccount` | nvarchar |  | Fatura hesabı (faturanın kesildiği cari) |
| `InvoiceAmount` | numeric |  | Fatura tutarı |
| `InvoiceDate` | datetime |  | Fatura tarihi |
| `InvoiceRoundOff` | numeric |  | Fatura yuvarlaması |
| `LanguageId` | nvarchar |  | Dil kodu |
| `LedgerVoucher` | nvarchar |  | Muhasebe fişi numarası |
| `ListCodeId` | int |  | Liste kodu |
| `NumberSequenceGroupId` | nvarchar |  | Numara serisi grubu kodu |
| `OnAccountAmount` | numeric |  | Hakediş (ara ödeme) tutarı |
| `ParmId` | nvarchar |  | Kaydetme işlemi numarası |
| `PaymDayId` | nvarchar |  | Ödeme günü |
| `Payment` | nvarchar |  | Ödeme koşulu |
| `PaymentSched` | nvarchar |  | Ödeme planı |
| `PaymId` | nvarchar |  | Ödeme kimliği |
| `Port` | nvarchar |  | Liman |
| `PostingProfile` | nvarchar |  | Kayıt profili |
| `PrintedOriginals` | int |  | Yazdırılan asıl sayısı |
| `ProjGroupId` | nvarchar |  | Proje grubu |
| `ProjInvoiceId` | nvarchar |  | Proje faturası numarası |
| `ProjInvoiceProjId` | nvarchar |  | Faturalanan proje sözleşmesi |
| `ProposalId` | nvarchar |  | Fatura teklifi numarası |
| `PSAInvoiceFormats` | int |  | Proje fatura biçimi |
| `qty` | numeric |  | Miktar |
| `ReasonTableRef` | bigint |  | Neden referans kaydı |
| `SalesOrderbalance` | numeric |  | Satış siparişi bakiyesi |
| `SourceDocumentHeader` | bigint |  | Kaynak belge |
| `SumLineDisc` | numeric |  | Satır indirimleri toplamı |
| `SumMarkup` | numeric |  | Masraf toplamı |
| `SumTax` | numeric |  | Vergi toplamı |
| `TaxGroupId` | nvarchar |  | Vergi grubu kodu |
| `TaxPrintOnInvoice` | int |  | Vergiyi faturada yazdır |
| `TaxSpecifyByLine` | int |  | Vergiyi satır bazında belirt |
| `TaxSpecifyTotal` | int |  | Vergiyi toplamda belirt |
| `TransportationDocument` | bigint |  | Taşıma belgesi |
| `Triangulation` | int |  | Üçgen işlem |
| `VATNum` | nvarchar |  | Vergi numarası |
| `Volume` | numeric |  | Hacim |
| `VoucherNumberSequenceTable` | bigint |  | Fiş numara serisi |
| `Weight` | numeric |  | Ağırlık |
| `SentElectronically` | int |  | Elektronik gönderildi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CashDisc` | [`CashDisc`](05-satici.md#cashdisc) | CashDiscCode ile eşleşir |
| `CashDiscCode` | [`CashDisc`](05-satici.md#cashdisc) | CashDiscCode ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | RecId ile eşleşir |
| `DlvMode` | [`DlvMode`](09-satis.md#dlvmode) | Code ile eşleşir |
| `DlvTerm` | [`DlvTerm`](09-satis.md#dlvterm) | Code ile eşleşir |
| `Payment` | [`PaymTerm`](05-satici.md#paymterm) | PaymTermId ile eşleşir |
| `PaymentSched` | [`PaymSched`](05-satici.md#paymsched) | Name ile eşleşir |
| `PostingProfile` | [`CustLedger`](04-musteri.md#custledger) | PostingProfile ile eşleşir |
| `ProjGroupId` | [`ProjGroup`](#projgroup) | ProjGroupId ile eşleşir |
| `ProjInvoiceProjId` | [`ProjInvoiceTable`](#projinvoicetable) | ProjInvoiceProjId ile eşleşir |
| `ReasonTableRef` | [`ReasonTableRef`](01-genel-muhasebe.md#reasontableref) | RecId ile eşleşir |
| `SourceDocumentHeader` | [`SourceDocumentHeader`](01-genel-muhasebe.md#sourcedocumentheader) | RecId ile eşleşir |
| `TaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |

## ProjInvoiceEmpl

Proje faturasındaki saatler

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ActivityNumber` | nvarchar |  | Aktivite numarası |
| `CategoryId` | nvarchar |  | Kategori kodu |
| `CurrencyId` | nvarchar |  | Para birimi (kod) |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `EInvoiceAccountCode` | nvarchar |  | e-Fatura muhasebe hesap kodu |
| `InvoiceDate` | datetime |  | Fatura tarihi |
| `LineAmount` | numeric |  | Satır tutarı |
| `ProjId` | nvarchar |  | Proje |
| `ProjInvoiceId` | nvarchar |  | Proje faturası numarası |
| `PSAContractLineNum` | nvarchar |  | Proje sözleşmesi satır numarası |
| `Qty` | numeric |  | Miktar |
| `Resource` | bigint |  | Kaynak kaydı |
| `ResourceCategory` | bigint |  | Kaynak kategorisi |
| `TaxAmount` | numeric |  | Vergi tutarı |
| `TaxGroupId` | nvarchar |  | Vergi grubu kodu |
| `TaxItemGroupId` | nvarchar |  | Stok vergi grubu kodu |
| `TaxWriteCode` | nvarchar |  | Vergi yazma kodu |
| `TransDate` | datetime |  | Hareket tarihi |
| `TransId` | nvarchar |  | Hareket kimliği |
| `Txt` | nvarchar |  | Açıklama metni |
| `Worker` | bigint |  | Çalışan |
| `WorkerLegalEntity` | bigint |  | Çalışanın şirketi |
| `BookableResourceName` | nvarchar |  | Kaynak adı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `ProjId` | [`ProjTable`](#projtable) | ProjId ile eşleşir |
| `TaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `TaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |

## ProjInvoiceCost

Proje faturasındaki masraflar

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ActivityNumber` | nvarchar |  | Aktivite numarası |
| `CategoryId` | nvarchar |  | Kategori kodu |
| `CurrencyId` | nvarchar |  | Para birimi (kod) |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `EInvoiceAccountCode` | nvarchar |  | e-Fatura muhasebe hesap kodu |
| `InvoiceDate` | datetime |  | Fatura tarihi |
| `LineAmount` | numeric |  | Satır tutarı |
| `ProjId` | nvarchar |  | Proje |
| `ProjInvoiceId` | nvarchar |  | Proje faturası numarası |
| `PSAContractLineNum` | nvarchar |  | Proje sözleşmesi satır numarası |
| `Qty` | numeric |  | Miktar |
| `Resource` | bigint |  | Kaynak kaydı |
| `ResourceCategory` | bigint |  | Kaynak kategorisi |
| `TaxAmount` | numeric |  | Vergi tutarı |
| `TaxGroupId` | nvarchar |  | Vergi grubu kodu |
| `TaxItemGroupId` | nvarchar |  | Stok vergi grubu kodu |
| `TaxWriteCode` | nvarchar |  | Vergi yazma kodu |
| `TransDate` | datetime |  | Hareket tarihi |
| `TransId` | nvarchar |  | Hareket kimliği |
| `Txt` | nvarchar |  | Açıklama metni |
| `Worker` | bigint |  | Çalışan |
| `WorkerLegalEntity` | bigint |  | Çalışanın şirketi |
| `BookableResourceName` | nvarchar |  | Kaynak adı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `ProjId` | [`ProjTable`](#projtable) | ProjId ile eşleşir |
| `TaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `TaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |

## ProjInvoiceItem

Proje faturasındaki malzemeler

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `LedgerStatusCost`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TransactionCode` | nvarchar |  | İşlem kodu |
| `ActivityNumber` | nvarchar |  | Aktivite numarası |
| `CategoryId` | nvarchar |  | Kategori kodu |
| `CommissAmountCur` | numeric |  | İşlem para birimiyle komisyon tutarı |
| `CommissCalc` | int |  | Komisyon hesapla |
| `CurrencyId` | nvarchar |  | Para birimi (kod) |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DlvDate` | datetime |  | Teslim tarihi |
| `EInvoiceAccountCode` | nvarchar |  | e-Fatura muhasebe hesap kodu |
| `ExternalItemId` | nvarchar |  | Karşı tarafın stok kodu |
| `IntrastatDispatchId` | nvarchar |  | Intrastat bildirim numarası |
| `inventDimId` | nvarchar |  | Stok boyutu kimliği |
| `InventTransId` | nvarchar |  | Lot kimliği (stok hareketi bağlantısı) |
| `InvoiceDate` | datetime |  | Fatura tarihi |
| `IntrastatCommodity` | bigint |  | Intrastat mal kodu kaydı |
| `ItemId` | nvarchar |  | Stok kodu |
| `ItemType` | int |  | Stok türü |
| `LineAmount` | numeric |  | Satır tutarı |
| `LineDisc` | numeric |  | Satır indirimi |
| `LinePercent` | numeric |  | Satır indirim yüzdesi |
| `OrigCountryRegionId` | nvarchar |  | Menşe ülkesi |
| `OrigState` | nvarchar |  | Çıkış ili |
| `PackingSlipId` | nvarchar |  | İrsaliye numarası |
| `Port` | nvarchar |  | Liman |
| `PriceUnit` | numeric |  | Fiyat birimi |
| `ProjAdjustRefId` | nvarchar |  | Düzeltilen proje hareketi |
| `ProjId` | nvarchar |  | Proje |
| `ProjInvoiceId` | nvarchar |  | Proje faturası numarası |
| `ProjTransId` | nvarchar |  | Proje hareketi numarası |
| `PSAContractLineNum` | nvarchar |  | Proje sözleşmesi satır numarası |
| `Qty` | numeric |  | Miktar |
| `QtyPhysical` | numeric |  | Fiziksel miktar |
| `Remain` | numeric |  | Kalan |
| `SalesGroup` | nvarchar |  | Komisyon satış grubu |
| `SalesId` | nvarchar |  | Satış siparişi numarası |
| `SalesMarkup` | numeric |  | Satış masrafı |
| `SalesUnit` | nvarchar |  | Satış birimi |
| `SourceDocumentLine` | bigint |  | Kaynak belge satırı kaydı |
| `statProcId` | nvarchar |  | İstatistik işlem kodu |
| `TaxAmount` | numeric |  | Vergi tutarı |
| `TaxGroupId` | nvarchar |  | Vergi grubu kodu |
| `TaxItemGroupId` | nvarchar |  | Stok vergi grubu kodu |
| `TaxWriteCode` | nvarchar |  | Vergi yazma kodu |
| `TransDate` | datetime |  | Hareket tarihi |
| `Transport` | nvarchar |  | Taşıma |
| `Txt` | nvarchar |  | Açıklama metni |
| `Weight` | numeric |  | Ağırlık |
| `ItemCodeId` | nvarchar |  | Stok kapsamı kodu |
| `BookableResourceName` | nvarchar |  | Kaynak adı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `inventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `OrigCountryRegionId` | [`LogisticsAddressCountryRegion`](22-kurulus-adres.md#logisticsaddresscountryregion) | CountryRegionId ile eşleşir |
| `ProjId` | [`ProjTable`](#projtable) | ProjId ile eşleşir |
| `SalesGroup` | [`CommissionSalesGroup`](09-satis.md#commissionsalesgroup) | GroupId ile eşleşir |
| `SalesId` | [`SalesTable`](09-satis.md#salestable) | SalesId ile eşleşir |
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | RecId ile eşleşir |
| `TaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `TaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |

## ProjInvoiceRevenue

Proje faturasındaki ücretler

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CategoryId` | nvarchar |  | Kategori kodu |
| `CurrencyId` | nvarchar |  | Para birimi (kod) |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `EInvoiceAccountCode` | nvarchar |  | e-Fatura muhasebe hesap kodu |
| `InvoiceDate` | datetime |  | Fatura tarihi |
| `IsReleased` | int |  | Serbest bırakıldı mı? |
| `IsRetained` | int |  | Alıkonuldu mu? |
| `LineAmount` | numeric |  | Satır tutarı |
| `ProjId` | nvarchar |  | Proje |
| `ProjInvoiceId` | nvarchar |  | Proje faturası numarası |
| `PSAContractLineNum` | nvarchar |  | Proje sözleşmesi satır numarası |
| `Qty` | numeric |  | Miktar |
| `Resource` | bigint |  | Kaynak kaydı |
| `ResourceCategory` | bigint |  | Kaynak kategorisi |
| `SMABasePrice` | numeric |  | Servis abonelik temel fiyatı |
| `SMAEnddate` | datetime |  | Servis dönemi bitişi |
| `SMAIndex` | numeric |  | Servis abonelik endeksi |
| `SMAStartDate` | datetime |  | Servis dönemi başlangıcı |
| `SMASubscriptionId` | nvarchar |  | Servis aboneliği |
| `TaxAmount` | numeric |  | Vergi tutarı |
| `TaxGroupId` | nvarchar |  | Vergi grubu kodu |
| `TaxItemGroupId` | nvarchar |  | Stok vergi grubu kodu |
| `TaxWriteCode` | nvarchar |  | Vergi yazma kodu |
| `TransDate` | datetime |  | Hareket tarihi |
| `TransId` | nvarchar |  | Hareket kimliği |
| `Txt` | nvarchar |  | Açıklama metni |
| `Worker` | bigint |  | Çalışan |
| `BookableResourceName` | nvarchar |  | Kaynak adı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `ProjId` | [`ProjTable`](#projtable) | ProjId ile eşleşir |
| `TaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `TaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |

## ProjInvoiceOnAcc

Proje faturasındaki hakedişler

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Amount` | numeric |  | Tutar |
| `AmountMST` | numeric |  | Şirket para birimiyle tutar |
| `CurrencyId` | nvarchar |  | Para birimi (kod) |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `EInvoiceAccountCode` | nvarchar |  | e-Fatura muhasebe hesap kodu |
| `InvoiceDate` | datetime |  | Fatura tarihi |
| `ProjId` | nvarchar |  | Proje |
| `ProjInvoiceId` | nvarchar |  | Proje faturası numarası |
| `PSAContractLineNum` | nvarchar |  | Proje sözleşmesi satır numarası |
| `PSAIsOnAccount` | int |  | Hakediş mi? |
| `PSARefRecIdBudgetTrans` | bigint |  | Bütçe hareketi kaydı |
| `PSARefTableIdBudgetTrans` | int |  | Bütçe hareketi tablosu |
| `Qty` | numeric |  | Miktar |
| `TaxAmount` | numeric |  | Vergi tutarı |
| `TaxGroupId` | nvarchar |  | Vergi grubu kodu |
| `TaxItemGroupId` | nvarchar |  | Stok vergi grubu kodu |
| `TaxWriteCode` | nvarchar |  | Vergi yazma kodu |
| `TransDate` | datetime |  | Hareket tarihi |
| `TransId` | nvarchar |  | Hareket kimliği |
| `Txt` | nvarchar |  | Açıklama metni |
| `BookableResourceName` | nvarchar |  | Kaynak adı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `ProjId` | [`ProjTable`](#projtable) | ProjId ile eşleşir |
| `TaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `TaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |

## ProjProposalJour

Fatura teklifi başlığı

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `EInvoiceLineSpecific`, `LineProperty`, `PSAEndDate`, `PSAInvoiceTxtPost`, `PSAInvoiceTxtPre`, `PSAnfRefProjId`, `PSAWorkerSubmittedBy`, `VATInvoiceDescTable`, `WorkerApprovedBy`, `HashedListOfBillableSalesActualIds`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OrderAccount` | nvarchar |  | Siparişi veren cari |
| `BOLCarrierName` | nvarchar |  | Konşimentodaki taşıyıcı |
| `CanceledBy` | nvarchar |  | İptal eden |
| `CashDisc` | numeric |  | Nakit indirimi |
| `CashDiscCode` | nvarchar |  | Nakit indirimi kodu |
| `CashDiscDate` | datetime |  | Nakit indiriminin son tarihi |
| `CostValue` | numeric |  | Maliyet değeri |
| `CurrencyId` | nvarchar |  | Para birimi (kod) |
| `CustBankAccountId` | nvarchar |  | Müşterinin banka hesabı kodu |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DeliveryName` | nvarchar |  | Teslimat adı |
| `DeliveryPostalAddress` | bigint |  | Teslimat posta adresi |
| `Description` | nvarchar |  | Açıklama |
| `DiscPercent` | numeric |  | İndirim yüzdesi |
| `DlvMode` | nvarchar |  | Teslim şekli |
| `DlvTerm` | nvarchar |  | Teslim koşulu |
| `DueDate` | datetime |  | Vade tarihi |
| `EInvoiceAccountCode` | nvarchar |  | e-Fatura muhasebe hesap kodu |
| `EndDisc` | numeric |  | Fatura altı indirim |
| `exchRate` | numeric |  | Döviz kuru |
| `ExchrateSecondary` | numeric |  | İkincil kur |
| `FundingSource` | bigint |  | Finansman kaynağı |
| `GiroType` | int |  | Ödeme formu türü |
| `InterCompanyPosted` | int |  | Şirketler arası kayıt yapıldı |
| `IntrastatDispatchId` | nvarchar |  | Intrastat bildirim numarası |
| `InvoiceAccount` | nvarchar |  | Fatura hesabı (faturanın kesildiği cari) |
| `InvoiceAmount` | numeric |  | Fatura tutarı |
| `InvoiceDate` | datetime |  | Fatura tarihi |
| `InvoiceRoundOff` | numeric |  | Fatura yuvarlaması |
| `InvoiceType` | int |  | Fatura türü |
| `LanguageId` | nvarchar |  | Dil kodu |
| `LedgerVoucher` | nvarchar |  | Muhasebe fişi numarası |
| `ListCodeId` | int |  | Liste kodu |
| `NumberSequenceGroupId` | nvarchar |  | Numara serisi grubu kodu |
| `OnAccountAmount` | numeric |  | Hakediş (ara ödeme) tutarı |
| `PaymDayId` | nvarchar |  | Ödeme günü |
| `Payment` | nvarchar |  | Ödeme koşulu |
| `PaymentSched` | nvarchar |  | Ödeme planı |
| `Port` | nvarchar |  | Liman |
| `PostingProfile` | nvarchar |  | Kayıt profili |
| `ProjGroupId` | nvarchar |  | Proje grubu |
| `ProjInvoiceId` | nvarchar |  | Proje faturası numarası |
| `ProjInvoiceProjId` | nvarchar |  | Faturalanan proje sözleşmesi |
| `ProposalId` | nvarchar |  | Fatura teklifi numarası |
| `PSAInvoiceFormats` | int |  | Proje fatura biçimi |
| `PSAInvoiceMethod` | int |  | Proje faturalama yöntemi |
| `ReasonTableRef` | bigint |  | Neden referans kaydı |
| `SalesOrderbalance` | numeric |  | Satış siparişi bakiyesi |
| `SumLineDisc` | numeric |  | Satır indirimleri toplamı |
| `SumTax` | numeric |  | Vergi toplamı |
| `TaxGroupId` | nvarchar |  | Vergi grubu kodu |
| `TaxPrintOnInvoice` | int |  | Vergiyi faturada yazdır |
| `TaxSpecifyByLine` | int |  | Vergiyi satır bazında belirt |
| `TaxSpecifyTotal` | int |  | Vergiyi toplamda belirt |
| `TransportationDocument` | bigint |  | Taşıma belgesi |
| `Triangulation` | int |  | Üçgen işlem |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CashDisc` | [`CashDisc`](05-satici.md#cashdisc) | CashDiscCode ile eşleşir |
| `CashDiscCode` | [`CashDisc`](05-satici.md#cashdisc) | CashDiscCode ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | RecId ile eşleşir |
| `DlvMode` | [`DlvMode`](09-satis.md#dlvmode) | Code ile eşleşir |
| `DlvTerm` | [`DlvTerm`](09-satis.md#dlvterm) | Code ile eşleşir |
| `Payment` | [`PaymTerm`](05-satici.md#paymterm) | PaymTermId ile eşleşir |
| `PaymentSched` | [`PaymSched`](05-satici.md#paymsched) | Name ile eşleşir |
| `PostingProfile` | [`CustLedger`](04-musteri.md#custledger) | PostingProfile ile eşleşir |
| `ProjGroupId` | [`ProjGroup`](#projgroup) | ProjGroupId ile eşleşir |
| `ProjInvoiceProjId` | [`ProjInvoiceTable`](#projinvoicetable) | ProjInvoiceProjId ile eşleşir |
| `ReasonTableRef` | [`ReasonTableRef`](01-genel-muhasebe.md#reasontableref) | RecId ile eşleşir |
| `TaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |

## ProjForecastEmpl

Saat tahminleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `SchedCapacity`, `SchedLink`, `SchedLinkType`, `SchedWorkTime`, `SchedWrkCtrId`, `ResourceValidationSkipped`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Active` | int |  | Etkin |
| `ActivityNumber` | nvarchar |  | Aktivite numarası |
| `CategoryId` | nvarchar |  | Kategori kodu |
| `CostPaymDate` | datetime |  | Maliyet ödeme tarihi |
| `CostPrice` | numeric |  | Birim maliyet |
| `CovStatus` | int |  | Karşılama durumu |
| `CurrencyId` | nvarchar |  | Para birimi (kod) |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `EliminationDate` | datetime |  | Eliminasyon tarihi |
| `ExchRate` | numeric |  | Döviz kuru |
| `InvoiceDate` | datetime |  | Fatura tarihi |
| `JobId` | nvarchar |  | İş numarası |
| `LineNum` | numeric |  | Satır numarası |
| `LinePropertyId` | nvarchar |  | Satır özelliği |
| `ModelId` | nvarchar |  | Model kodu |
| `ProjForecastBudgetType` | int |  | Proje tahmini bütçe türü |
| `ProjFundingSource` | bigint |  | Proje finansman kaynağı |
| `ProjId` | nvarchar |  | Proje |
| `Qty` | numeric |  | Miktar |
| `Report` | int |  | Rapor |
| `SalesPaymDate` | datetime |  | Satış ödeme tarihi |
| `SalesPrice` | numeric |  | Satış fiyatı |
| `SchedFromDate` | datetime |  | Plan başlangıcı |
| `SchedFromTime` | int |  | Planlanan başlangıç saati |
| `SchedTimeHours` | numeric |  | Planlanan süre (saat) |
| `SchedToDate` | datetime |  | Plan bitişi |
| `SchedToTime` | int |  | Planlanan bitiş saati |
| `TaxGroupId` | nvarchar |  | Vergi grubu kodu |
| `TransId` | nvarchar |  | Hareket kimliği |
| `Txt` | nvarchar |  | Açıklama metni |
| `Worker` | bigint |  | Çalışan |
| `Resource` | bigint |  | Kaynak kaydı |
| `ResourceCategory` | bigint |  | Kaynak kategorisi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `LinePropertyId` | [`ProjLineProperty`](#projlineproperty) | LinePropertyId ile eşleşir |
| `ModelId` | [`ForecastModel`](17-planlama.md#forecastmodel) | ModelId ile eşleşir |
| `ProjFundingSource` | [`ProjFundingSource`](#projfundingsource) | RecId ile eşleşir |
| `ProjId` | [`ProjTable`](#projtable) | ProjId ile eşleşir |
| `TaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |

## ProjForecastCost

Masraf tahminleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ProjAllocateId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Active` | int |  | Etkin |
| `ActivityNumber` | nvarchar |  | Aktivite numarası |
| `AllocateMethod` | int |  | Dağıtım yöntemi |
| `CategoryId` | nvarchar |  | Kategori kodu |
| `CostPaymDate` | datetime |  | Maliyet ödeme tarihi |
| `CostPrice` | numeric |  | Birim maliyet |
| `CovStatus` | int |  | Karşılama durumu |
| `CurrencyId` | nvarchar |  | Para birimi (kod) |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `EliminationDate` | datetime |  | Eliminasyon tarihi |
| `EndDate` | datetime |  | Bitiş tarihi |
| `ExchRate` | numeric |  | Döviz kuru |
| `ExpandId` | bigint |  | Açılım kimliği |
| `Freq` | int |  | Sıklık |
| `FreqCode` | int |  | Sıklık kodu |
| `InvoiceDate` | datetime |  | Fatura tarihi |
| `LinePropertyId` | nvarchar |  | Satır özelliği |
| `ModelId` | nvarchar |  | Model kodu |
| `PeriodAllocateId` | nvarchar |  | Dönem dağıtım anahtarı |
| `ProjForecastBudgetType` | int |  | Proje tahmini bütçe türü |
| `ProjFundingSource` | bigint |  | Proje finansman kaynağı |
| `ProjId` | nvarchar |  | Proje |
| `Qty` | numeric |  | Miktar |
| `Report` | int |  | Rapor |
| `Resource` | bigint |  | Kaynak kaydı |
| `ResourceCategory` | bigint |  | Kaynak kategorisi |
| `SalesPaymDate` | datetime |  | Satış ödeme tarihi |
| `SalesPrice` | numeric |  | Satış fiyatı |
| `StartDate` | datetime |  | Başlangıç tarihi |
| `Stop` | int |  | Durdurma işareti |
| `TaxGroupId` | nvarchar |  | Vergi grubu kodu |
| `TransId` | nvarchar |  | Hareket kimliği |
| `Txt` | nvarchar |  | Açıklama metni |
| `Worker` | bigint |  | Çalışan |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `LinePropertyId` | [`ProjLineProperty`](#projlineproperty) | LinePropertyId ile eşleşir |
| `ModelId` | [`ForecastModel`](17-planlama.md#forecastmodel) | ModelId ile eşleşir |
| `ProjFundingSource` | [`ProjFundingSource`](#projfundingsource) | RecId ile eşleşir |
| `ProjId` | [`ProjTable`](#projtable) | ProjId ile eşleşir |
| `TaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |

## ProjForecastRevenue

Ücret tahminleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Active` | int |  | Etkin |
| `ActivityNumber` | nvarchar |  | Aktivite numarası |
| `AllocateMethod` | int |  | Dağıtım yöntemi |
| `CategoryId` | nvarchar |  | Kategori kodu |
| `CovStatus` | int |  | Karşılama durumu |
| `CurrencyId` | nvarchar |  | Para birimi (kod) |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `EliminationDate` | datetime |  | Eliminasyon tarihi |
| `EndDate` | datetime |  | Bitiş tarihi |
| `ExchRate` | numeric |  | Döviz kuru |
| `ExpandId` | bigint |  | Açılım kimliği |
| `Freq` | int |  | Sıklık |
| `FreqCode` | int |  | Sıklık kodu |
| `InvoiceDate` | datetime |  | Fatura tarihi |
| `LinePropertyId` | nvarchar |  | Satır özelliği |
| `ModelId` | nvarchar |  | Model kodu |
| `PeriodAllocateId` | nvarchar |  | Dönem dağıtım anahtarı |
| `ProjForecastBudgetType` | int |  | Proje tahmini bütçe türü |
| `ProjFundingSource` | bigint |  | Proje finansman kaynağı |
| `ProjId` | nvarchar |  | Proje |
| `Qty` | numeric |  | Miktar |
| `Report` | int |  | Rapor |
| `Resource` | bigint |  | Kaynak kaydı |
| `ResourceCategory` | bigint |  | Kaynak kategorisi |
| `SalesPaymDate` | datetime |  | Satış ödeme tarihi |
| `SalesPrice` | numeric |  | Satış fiyatı |
| `StartDate` | datetime |  | Başlangıç tarihi |
| `Stop` | int |  | Durdurma işareti |
| `TaxGroupId` | nvarchar |  | Vergi grubu kodu |
| `TransId` | nvarchar |  | Hareket kimliği |
| `Txt` | nvarchar |  | Açıklama metni |
| `Worker` | bigint |  | Çalışan |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `LinePropertyId` | [`ProjLineProperty`](#projlineproperty) | LinePropertyId ile eşleşir |
| `ModelId` | [`ForecastModel`](17-planlama.md#forecastmodel) | ModelId ile eşleşir |
| `ProjFundingSource` | [`ProjFundingSource`](#projfundingsource) | RecId ile eşleşir |
| `ProjId` | [`ProjTable`](#projtable) | ProjId ile eşleşir |
| `TaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |

## ProjForecastOnAcc

Hakediş tahminleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CurrencyId` | nvarchar |  | Para birimi (kod) |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `EliminationDate` | datetime |  | Eliminasyon tarihi |
| `ExchRate` | numeric |  | Döviz kuru |
| `InvoiceDate` | datetime |  | Fatura tarihi |
| `ModelId` | nvarchar |  | Model kodu |
| `ProjForecastBudgetType` | int |  | Proje tahmini bütçe türü |
| `ProjFundingSource` | bigint |  | Proje finansman kaynağı |
| `ProjId` | nvarchar |  | Proje |
| `Qty` | numeric |  | Miktar |
| `SalesPaymDate` | datetime |  | Satış ödeme tarihi |
| `SalesPrice` | numeric |  | Satış fiyatı |
| `TransDate` | datetime |  | Hareket tarihi |
| `TransId` | nvarchar |  | Hareket kimliği |
| `Txt` | nvarchar |  | Açıklama metni |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `ModelId` | [`ForecastModel`](17-planlama.md#forecastmodel) | ModelId ile eşleşir |
| `ProjFundingSource` | [`ProjFundingSource`](#projfundingsource) | RecId ile eşleşir |
| `ProjId` | [`ProjTable`](#projtable) | ProjId ile eşleşir |

## ProjBudget

Proje bütçesi

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `BudgetWorkflowStatus`, `OriginalBudgetForecastModel`, `RemainingBudgetForecastModel`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BudgetId` | nvarchar |  | Bütçe numarası |
| `BudgetState` | int |  | Bütçe durumu |
| `Description` | nvarchar |  | Açıklama |
| `RootProjId` | nvarchar |  | Ana proje |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## ProjBudgetLine

Proje bütçesi satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ProjAllocationMethod`, `ProjBudgetLineType`, `UncommittedRevisions`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ActivityNumber` | nvarchar |  | Aktivite numarası |
| `CategoryId` | nvarchar |  | Kategori kodu |
| `CommittedRevisions` | numeric |  | Kesinleşen değişiklikler |
| `OriginalBudget` | numeric |  | İlk bütçe |
| `ProjBudget` | bigint |  | Proje bütçesi başlığı |
| `ProjId` | nvarchar |  | Proje |
| `ProjTransType` | int |  | Proje hareket türü |
| `TotalBudget` | numeric |  | Toplam bütçe |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ProjBudget` | [`ProjBudget`](#projbudget) | RecId ile eşleşir |
| `ProjId` | [`ProjTable`](#projtable) | ProjId ile eşleşir |

## ProjParameters

Proje parametreleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ItemLumpSumAllocationKey`, `ForecastPaymHour`, `AddActualPeriodEndToCTC`, `AddCommittedPeriodEndToCTC`, `AddCommittedToCTC`, `AdjustAutoFieldUpdate`, `AllowBudgetOutSideHierarchy`, `AllowDateCorrection`, `AllowEliminationWithoutEstimate`, `AlwaysRegulationTrans`, `Amount1000000Decimals`, `Amount1000Decimals`, `AutomaticItemConsumption`, `BegBalJournalNameId`, `CommittedEliminationTolerance`, `ContractLineFeeJournalNameId`, `CostCategory`, `CostTemplate`, `CreateItemReqForPO`, `DefaultCostPriceAsSalesPrice`, `DefaultForecastItemAllocation`, `DefaultICProcurCategory`, `DisplayFormat`, `DisplayPriceAmount`, `DisplayProjectType`, `EliminatedStatus`, `EmplCategory`, `EmplJournalNameId`, `EnableBudgetCheckOnLineSave`, `EnableIntercompanyTimesheet`, `EnableInvoiceProposalWorkflow`, `EstimatedStatus`, `ExpenseDeleteZero`, `ExpenseJournalNameId`, `ExpenseLumpSumAllocationKey`, `ExpenseReduceCostPriority1`, `ExpenseReduceCostPriority2`, `ExpenseReduceCostPriority3`, `ExpenseReduceCostPriority4`, `ExpenseReduceCostPriority5`, `ExpenseReduceMinimumRequirement`, `ForecastBufferDays`, `ForecastPaymExpenses`, `ForecastPaymItem`, `FundingAllocationSettingsLocked`, `FundingPriorityPosition`, `GrossMarginDecimals`, `GrossMarginDisplay`, `HideTimesheetActivity`, `HideTimesheetCategory`, `HideTimesheetExtComments`, `HideTimesheetLineProperty`, `HourDeleteZero`, `HourQtyDecimals`, `HourReduceCostPriority1`, `HourReduceCostPriority2`, `HourReduceCostPriority3`, `HourReduceCostPriority4`, `HourReduceCostPriority5`, `HourReduceMinimumRequirement`, `inventJournalNameId`, `InvoicedStatus`, `InvoiceProposalStatus`, `ItemCategory`, `ItemDeleteZero`, `ItemNeverLedgerConsum`, `ItemNeverLedgerPL`, `ItemReduceCostPriority1`, `ItemReduceCostPriority2`, `ItemReduceCostPriority3`, `ItemReduceCostPriority4`, `ItemReduceCostPriority5`, `ItemReduceMinimumRequirement`, `LineTotalAccrueRevenue`, `LineTotalAdjustment`, `LineTotalEstimate`, `LineTotalInvoice`, `LineTotalPostCost`, `LineTotalSubscription`, `ManualAutomatic`, `MaxTimesheets`, `MCRPaymMode`, `MissingTimesheetsEmailId`, `MSPClientIntegrationSyncPath`, `MSPIntegrationType`, `NegativeTransCorrection`, `OnAccountPaymentCriteria`, `OneTimeCustOnInvoice`, `OriginalForecastModel`, `PostDetailSummary`, `PostedStatus`, `ProjCostControlMethod`, `ProjectLedgerCorrection`, `PromptTransferCustOnProject`, `RemainingForecastModel`, `RequireStartStopTime`, `RevenueCategory`, `RevenueJournalNameId`, `ShowClosedProjectsInLookup`, `ShowInactiveCategories`, `ShowInactiveEmployees`, `SplitServiceCodeInvoice`, `StatementConsumpHourCost`, `StatementConsumpHourQty`, `StatementPLHourCost`, `StatementPLHourQty`, `TaxCalcDateType`, `TaxGroupMethod`, `TaxItemGroupMethod`, `TaxItemGroupOnAcc`, `TimeJournalNameId`, `TimeOverlap`, `TimeRegistration`, `TimesheetAbsenceProjId`, `TimesheetAuditTrail`, `TimesheetBlockFutureEntries`, `TimesheetChangeReason`, `TimesheetChangeReasonMandatory`, `TimesheetValidateAbsence`, `TotalEstimatePostingTolerance`, `TotalForecastModel`, `TrackCommittedCostAdvancedJournal`, `TrackCommittedCostExpenseManagement`, `TrackCommittedCostHourJournal`, `TrackCommittedCostItemJournal`, `TrackCommittedCostItemRequirement`, `TrackCommittedCostProduction`, `TrackCommittedCostPurchaseOrder`, `TrackCommittedCostPurchaseRequisition`, `TrackCommittedCostSalesOrder`, `TrackCommittedCostTimesheets`, `TrackCommittedCostTravelRequisition`, `TrackCommittedCostVendInvoice`, `TransAfterEliminationTolerance`, `TransBeforeEliminationTolerance`, `UseAdjustmentDate`, `UseFavorites`, `UtilRateDecimals`, `ValidationEmplCategory`, `ValidationEmplProj`, `ValidationProjCategory`, `ValueAddedDecimals`, `ValueAddedDisplay`, `WeekStart`, `IsAccountingDateUpdateAllowed`, `BlockParentActivitySelection`, `DefaultInvoiceLayout`, `HideTimesheetIntComments`, `TimesheetDelegateUpdatedToUser`, `PostPrepaymentCostToProject`, `MaxBundlesForInvoiceProposalCreation`, `AllowClosedActivitiesInAdjustments`, `TimesheetServiceEnableService`, `TimesheetServiceVisibilityCustomer`, `TimesheetServiceVisibilityCategory`, `TimesheetServiceVisibilityActivity`, `TimesheetServiceVisibilityLineProperty`, `TimesheetServiceVisibilityInternalComment`, `TimesheetServiceVisibilityExternalComment`, `TimesheetServiceVisibilitySalesTaxGroup`, `TimesheetServiceVisibilityItemSalesTaxGroup`, `TimesheetServiceEnableDefaultLineProperty`, `AllowWBSBatchPublishing`, `PreventProjectClosure`, `AllowSalesOrdersForMultipleFundingSources`, `DisplayWorkflowInstructions`, `PostIndirectAmountToParentProjectCategory`, `AllowUpdateOfChargeableCategoriesWithUninvoicedTransactions`, `AdvancedResourceValidation`, `EnableUniversalResourceScheduling`, `DisableExpenseCategoryResourceCheckProcurement`, `DefaultSalesOrderCustomerAccount`, `SkipPOAndItemReqSync`, `MultipleContractLinesFeatureStatus`, `ProjectOperationsIntegrationFeatureStatus`, `ProjectOperationsForecastModelId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ApproveActive` | int |  | Onay zorunlu |
| `ApproveGroupId` | nvarchar |  | Onay grubu |
| `CreditLineError` | int |  | Satırda kredi hatası |
| `DoPrintTransportationDocument` | int |  | Taşıma belgesi yazdır |
| `Key` | int |  | Anahtar |
| `MinTimeIncrement` | numeric |  | En küçük süre adımı |
| `ModelId` | nvarchar |  | Model kodu |
| `ProdPostingType` | int |  | Üretim kayıt türü |
| `ProjBudgetaryControlOn` | int |  | Proje bütçe denetimi açık |
| `ProjBudgetInterval` | int |  | Proje bütçe aralığı |
| `ProjBudgetManagement` | int |  | Proje bütçe yönetimi |
| `ProjBudgetOverrunOption` | int |  | Bütçe aşımı seçeneği |
| `ProjCarryForwardNegativeBudget` | int |  | Eksi bütçeyi devret |
| `ProjCarryForwardRemainingBudget` | int |  | Kalan bütçeyi devret |
| `ProjSetSubProdToConsumed` | int |  | Alt üretimi tüketildi say |
| `PromptTransfer` | int |  | Aktarımı sor |
| `RequireActivityExpenseForecast` | int |  | Masraf tahmininde aktivite zorunlu |
| `RequireActivityExpenseTrx` | int |  | Masraf kaydında aktivite zorunlu |
| `RequireActivityHourForecast` | int |  | Saat tahmininde aktivite zorunlu |
| `RequireActivityHourTrx` | int |  | Saat kaydında aktivite zorunlu |
| `RequireActivityItemForecast` | int |  | Stok tahmininde aktivite zorunlu |
| `RequireActivityItemTrx` | int |  | Stok kaydında aktivite zorunlu |
| `UseBudgeting` | int |  | Bütçe kullan |
| `VoucherDateChange` | int |  | Fişin tarih değişimi |
| `EnableCancelPostingProfiles` | int |  | İptal edilen kayıt profillerini kullan |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ModelId` | [`ForecastModel`](17-planlama.md#forecastmodel) | ModelId ile eşleşir |

## ProjLineProperty

Satır özellikleri (faturalanabilirlik)

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `isEfficiency`, `NormBillable`, `NormEfficiency`, `OnInvoice`, `OnQuotation`, `ToBeAccrued`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CostMarkup` | numeric |  | Maliyet masrafı |
| `LinePropertyId` | nvarchar |  | Satır özelliği |
| `Name` | nvarchar |  | Ad |
| `SalesMarkup` | numeric |  | Satış masrafı |
| `ToBeCapitalize` | int |  | Aktifleştirilecek mi? |
| `ToBeInvoiced` | int |  | Faturalanacak mı? |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## ProjHourCostPrice

Saat maliyet fiyatları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ELR`, `IsResourceRate`, `PSAPriceGroupId`, `ExtensionHash`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CategoryId` | nvarchar |  | Kategori kodu |
| `CostPrice` | numeric |  | Birim maliyet |
| `ProjId` | nvarchar |  | Proje |
| `PSACustAccount` | nvarchar |  | Proje müşterisi |
| `PSAProjInvoiceProjId` | nvarchar |  | Projenin fatura sözleşmesi |
| `Resource` | bigint |  | Kaynak kaydı |
| `ResourceCategory` | bigint |  | Kaynak kategorisi |
| `TransDate` | datetime |  | Hareket tarihi |
| `Worker` | bigint |  | Çalışan |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ProjId` | [`ProjTable`](#projtable) | ProjId ile eşleşir |
| `PSACustAccount` | [`CustTable`](04-musteri.md#custtable) | AccountNum ile eşleşir |

## ProjHourSalesPrice

Saat satış fiyatları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ProjSalesPriceModel`, `ProjSalesPricing`, `ProjValidFor`, `ExtensionHash`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CategoryId` | nvarchar |  | Kategori kodu |
| `CurrencyId` | nvarchar |  | Para birimi (kod) |
| `ProjId` | nvarchar |  | Proje |
| `ProjPriceGroup` | nvarchar |  | Proje fiyat grubu |
| `PSACustAccount` | nvarchar |  | Proje müşterisi |
| `PSAProjInvoiceProjId` | nvarchar |  | Projenin fatura sözleşmesi |
| `Resource` | bigint |  | Kaynak kaydı |
| `ResourceCategory` | bigint |  | Kaynak kategorisi |
| `TransDate` | datetime |  | Hareket tarihi |
| `EndDate` | datetime |  | Bitiş tarihi |
| `Worker` | bigint |  | Çalışan |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ProjId` | [`ProjTable`](#projtable) | ProjId ile eşleşir |
| `PSACustAccount` | [`CustTable`](04-musteri.md#custtable) | AccountNum ile eşleşir |

## ProjWIPTable

Proje tahmin (hakediş) hesapları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `WIPEliminated`, `ProjRevenueProfileId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ControlId` | nvarchar |  | Denetim kimliği |
| `Description` | nvarchar |  | Açıklama |
| `PeriodId` | nvarchar |  | Dönem kimliği |
| `ProjId` | nvarchar |  | Proje |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ProjId` | [`ProjTable`](#projtable) | ProjId ile eşleşir |

## TSTimesheetTable

Zaman çizelgesi başlığı

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `TestHeaderReal`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ApprovalStatus` | int |  | Onay durumu |
| `IsWorkflowToBeResubmitted` | int |  | İş akışına yeniden gönderilecek mi? |
| `PeriodFrom` | datetime |  | Dönem başı |
| `PeriodTo` | datetime |  | Dönem sonu |
| `PostStatus` | int |  | Kaydetme durumu |
| `ProjPeriodId` | nvarchar |  | Proje dönemi |
| `ProjPeriodTimesheetWeek` | bigint |  | Zaman çizelgesi haftası |
| `SourceDocumentHeader` | bigint |  | Kaynak belge |
| `TimesheetNbr` | nvarchar |  | Zaman çizelgesi numarası |
| `Resource` | bigint |  | Kaynak kaydı |
| `Worker` | bigint |  | Çalışan |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SourceDocumentHeader` | [`SourceDocumentHeader`](01-genel-muhasebe.md#sourcedocumentheader) | RecId ile eşleşir |

## TSTimesheetLine

Zaman çizelgesi satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ActivityComplete`, `ActivityRemaining`, `ApproverList`, `ProjCompanySalesCurrency`, `TSFavorites`, `TestLineString`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ActivityNumber` | nvarchar |  | Aktivite numarası |
| `ApplyAction` | int |  | Uygulanacak işlem |
| `ApprovalStatus` | int |  | Onay durumu |
| `CategoryId` | nvarchar |  | Kategori kodu |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `LineNum` | numeric |  | Satır numarası |
| `LinePropertyId` | nvarchar |  | Satır özelliği |
| `ProjectDataAreaId` | nvarchar |  | Projenin şirketi |
| `ProjId` | nvarchar |  | Proje |
| `ProjPeriodTimesheetWeek` | bigint |  | Zaman çizelgesi haftası |
| `TaxGroupId` | nvarchar |  | Vergi grubu kodu |
| `TaxItemGroup` | nvarchar |  | Stok vergi grubu |
| `TimesheetNbr` | nvarchar |  | Zaman çizelgesi numarası |
| `WebTransaction` | int |  | Web işlemi |
| `WrkCtrId` | nvarchar |  | Kaynak (makine veya işçilik) |
| `Resource` | bigint |  | Kaynak kaydı |
| `Worker` | bigint |  | Çalışan |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `LinePropertyId` | [`ProjLineProperty`](#projlineproperty) | LinePropertyId ile eşleşir |
| `ProjId` | [`ProjTable`](#projtable) | ProjId ile eşleşir |
| `TaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |
| `WrkCtrId` | [`WrkCtrTable`](16-uretim.md#wrkctrtable) | WrkCtrId ile eşleşir |

## TSTimesheetLineWeek

Zaman çizelgesi satırının haftalık saatleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `DayFrom`, `DayTo`, `ExternalComments`, `InternalComments`, `TSTimesheetLine`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Hours` | numeric |  | Saat |
| `JournalId` | nvarchar |  | Günlük |
| `LineNum` | numeric |  | Satır numarası |
| `PeriodDate` | datetime |  | Dönem tarihi |
| `PostStatus` | int |  | Kaydetme durumu |
| `ProjPeriodId` | nvarchar |  | Proje dönemi |
| `ProjTransDate` | datetime |  | Proje hareket tarihi |
| `SalesPrice` | numeric |  | Satış fiyatı |
| `TimesheetNbr` | nvarchar |  | Zaman çizelgesi numarası |
| `TransDate` | datetime |  | Hareket tarihi |
| `TransId` | nvarchar |  | Hareket kimliği |
| `Voucher` | nvarchar |  | Fiş numarası |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

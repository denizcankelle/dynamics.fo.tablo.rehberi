# Duran Varlık Modülü

[← Ana sayfa](../README.md) · 19 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`AssetTable`](#assettable) | Duran varlık kartı | 63 |
| [`AssetGroup`](#assetgroup) | Duran varlık grupları | 10 |
| [`AssetBook`](#assetbook) | Varlığın defterleri ve amortisman bilgisi | 52 |
| [`AssetBookTable`](#assetbooktable) | Duran varlık defteri tanımları | 13 |
| [`AssetGroupBookSetup`](#assetgroupbooksetup) | Varlık grubunun defter ayarları | 11 |
| [`AssetTrans`](#assettrans) | Duran varlık hareketleri (alım, amortisman, satış) | 32 |
| [`AssetDepreciationProfile`](#assetdepreciationprofile) | Amortisman profilleri | 6 |
| [`AssetDepreciationProfileSpec`](#assetdepreciationprofilespec) | Elle girilen amortisman çizelgesi | 5 |
| [`AssetLedger`](#assetledger) | Duran varlık kayıt profilleri | 4 |
| [`AssetLedgerAccounts`](#assetledgeraccounts) | Kayıt profilinin varlık hesapları | 9 |
| [`AssetLocation`](#assetlocation) | Varlık yerleri | 5 |
| [`AssetMajorType`](#assetmajortype) | Varlık ana türleri | 4 |
| [`AssetCondition`](#assetcondition) | Varlık durum tanımları | 4 |
| [`AssetLending`](#assetlending) | Ödünç verilen varlıklar | 7 |
| [`AssetAddition`](#assetaddition) | Varlık eklemeleri | 19 |
| [`AssetTransferHistory`](#assettransferhistory) | Varlık boyut transferlerinin geçmişi | 5 |
| [`AssetBudget`](#assetbudget) | Duran varlık bütçesi | 14 |
| [`AssetParameters`](#assetparameters) | Duran varlık parametreleri | 10 |
| [`AssetDisposalParameters`](#assetdisposalparameters) | Elden çıkarma hesapları | 6 |

## AssetTable

Duran varlık kartı

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `AssessmentNO`, `AssessmentTaxNO`, `ReturnOnInvestmentsNO`, `SubventionNO`, `SubventionTaxFreeNO`, `TaxCountyNO`, `ValueAt19840101NO`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AcquisitionValueNO` | numeric |  | Edinme değeri (Norveç) |
| `AssetActivityCode` | bigint |  | Varlık aktivite kodu |
| `AssetGroup` | nvarchar |  | Varlık grubu |
| `AssetId` | nvarchar |  | Varlık numarası |
| `AssetPropertyGroup` | bigint |  | Varlık mülkiyet grubu |
| `AssetReplaceCost` | numeric |  | Varlığın yenileme maliyeti |
| `AssetType` | int |  | Varlık türü |
| `Barcode` | nvarchar |  | Barkod |
| `Condition` | nvarchar |  | Koşul |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `Department` | bigint |  | Departman |
| `DisposalRestriction` | nvarchar |  | Elden çıkarma kısıtı |
| `Documents` | nvarchar |  | Belgeler |
| `GISReferenceNumber` | nvarchar |  | Coğrafi bilgi sistemi referansı |
| `GuaranteeDate` | datetime |  | Teminat tarihi |
| `InsuranceAgent` | nvarchar |  | Sigorta acentesi |
| `InsuranceDate1` | datetime |  | Sigorta tarihi 1 |
| `InsuranceDate2` | datetime |  | Sigorta tarihi 2 |
| `InsurancePolicyNum` | nvarchar |  | Sigorta poliçe numarası |
| `InsuranceVendor` | nvarchar |  | Sigorta şirketi |
| `InsuredAtMarketValue` | int |  | Rayiç değerle sigortalı |
| `InsuredValue` | numeric |  | Sigorta değeri |
| `IsMissing` | int |  | Eksik mi? |
| `LastFactorUpdateDate` | datetime |  | Son katsayı güncelleme tarihi |
| `LastMaintenance` | datetime |  | Son bakım |
| `Lease` | nvarchar |  | Kiralama |
| `Location` | nvarchar |  | Konum |
| `LocationMemo` | nvarchar |  | Konum notu |
| `MainAssetId` | nvarchar |  | Ana varlık |
| `MaintenanceInfo1` | nvarchar |  | Bakım bilgisi 1 |
| `MaintenanceInfo2` | nvarchar |  | Bakım bilgisi 2 |
| `MaintenanceInfo3` | nvarchar |  | Bakım bilgisi 3 |
| `MajorType` | nvarchar |  | Ana tür |
| `Make` | nvarchar |  | Marka |
| `Model` | nvarchar |  | Model |
| `ModelYear` | nvarchar |  | Model yılı |
| `Name` | nvarchar |  | Ad |
| `NameAlias` | nvarchar |  | Arama adı |
| `NextMaintenance` | datetime |  | Sonraki bakım tarihi |
| `Notes` | nvarchar |  | Notlar |
| `ParcelId` | nvarchar |  | Koli takip numarası |
| `PhysicalInventory` | datetime |  | Son fiziksel sayım tarihi |
| `PolicyAmount` | numeric |  | Poliçe tutarı |
| `PolicyExpiration` | datetime |  | Poliçe bitiş tarihi |
| `PropertyType` | int |  | Özellik türü |
| `PurchLineRecId` | bigint |  | Satınalma satırının kaydı |
| `Quantity` | numeric |  | Adet miktarı |
| `Reference` | nvarchar |  | Referans |
| `RoomNumber` | nvarchar |  | Oda numarası |
| `SerialNum` | nvarchar |  | Seri no |
| `SortingId` | nvarchar |  | Sıralama 1 |
| `SortingId2` | nvarchar |  | Sıralama 2 |
| `SortingId3` | nvarchar |  | Sıralama 3 |
| `TechInfo1` | nvarchar |  | Teknik bilgi 1 |
| `TechInfo2` | nvarchar |  | Teknik bilgi 2 |
| `TechInfo3` | nvarchar |  | Teknik bilgi 3 |
| `TitleHolder` | nvarchar |  | Unvan sahibi |
| `UnitCost` | numeric |  | Birim maliyet tutarı |
| `UnitOfMeasure` | nvarchar |  | Ölçü birimi |
| `WorkerContactName` | bigint |  | İlgili çalışanın adı |
| `WorkerResponsible` | bigint |  | Sorumlu çalışan |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AssetGroup` | [`AssetGroup`](#assetgroup) | GroupId ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |

## AssetGroup

Duran varlık grupları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `AutoNumberBarcode`, `AutoNumberSequenceTable`, `BarcodeNumberSequenceTable`, `GISLayerId`, `InsuredValueFactor`, `ReplacementCostFactor`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AssetType` | int |  | Varlık türü |
| `AutoNumber` | int |  | Otomatik numara |
| `CapitalizationThreshold` | numeric |  | Aktifleştirme alt sınırı |
| `GroupId` | nvarchar |  | Grup kodu |
| `Location` | nvarchar |  | Konum |
| `MajorType` | nvarchar |  | Ana tür |
| `Name` | nvarchar |  | Ad |
| `PropertyType` | int |  | Özellik türü |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## AssetBook

Varlığın defterleri ve amortisman bilgisi

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AcquisitionDate` | datetime |  | Edinme tarihi |
| `AcquisitionMethod` | nvarchar |  | Edinme yöntemi |
| `AcquisitionPrice` | numeric |  | Edinme bedeli |
| `AssetFairValue` | numeric |  | Varlığın gerçeğe uygun değeri |
| `AssetGroup` | nvarchar |  | Varlık grubu |
| `AssetId` | nvarchar |  | Varlık numarası |
| `BookId` | nvarchar |  | Defter kodu |
| `CheckMaxPercentRB` | int |  | En yüksek yüzde denetimi |
| `ConsumptionFactorId` | nvarchar |  | Kullanım katsayısı kodu |
| `ConsumptionQtyEstimated` | numeric |  | Tahmini toplam kullanım miktarı |
| `ConsumptionUnitId` | nvarchar |  | Kullanım birimi |
| `CustAccount` | nvarchar |  | Müşteri hesabı |
| `CustInvoiceId` | nvarchar |  | Müşteri faturası numarası |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `Depreciation` | int |  | Amortismana tabi |
| `DepreciationAmountUnit` | numeric |  | Birim başına amortisman |
| `DepreciationConvention` | int |  | Amortisman kuralı |
| `DepreciationStartDate` | datetime |  | Amortisman başlangıç tarihi |
| `DisposalDate` | datetime |  | Elden çıkarma tarihi |
| `ExceedingNetBookValue` | int |  | Net defter değerini aşabilir |
| `IsDisposalSameYear` | int |  | Aynı yıl elden çıkarıldı mı? |
| `IsTrueUpDepreciation` | int |  | Düzeltme amortismanı mı? |
| `LastDepreciationDate` | datetime |  | Son amortisman tarihi |
| `LastDepreciationDateExtraOrd` | datetime |  | Son olağanüstü amortisman tarihi |
| `LifeTime` | int |  | Ömür |
| `LifeTimeRest` | numeric |  | Kalan ömür (dönem) |
| `MaxPercentRB` | numeric |  | Azalan bakiyeler için en yüksek yüzde |
| `NegativeNetBookValue` | int |  | Eksi net defter değeri |
| `PostingProfile` | nvarchar |  | Kayıt profili |
| `PurchId` | nvarchar |  | Satınalma siparişi numarası |
| `RBSLFactor` | numeric |  | Doğrusal orana göre azalan bakiyeler katsayısı |
| `ReplacementDate` | datetime |  | Yenileme tarihi |
| `ReserveTypeId` | nvarchar |  | Yedek akçe türü |
| `RevaluationGroupId` | nvarchar |  | Yeniden değerleme grubu |
| `SaleValue` | numeric |  | Satış değeri |
| `ScrapValue` | numeric |  | Hurda değeri |
| `ServiceLife` | numeric |  | Faydalı ömür (yıl) |
| `SortingId` | nvarchar |  | Sıralama 1 |
| `SortingId2` | nvarchar |  | Sıralama 2 |
| `SortingId3` | nvarchar |  | Sıralama 3 |
| `Status` | int |  | Durum |
| `UsedFromDate` | datetime |  | Kullanılmaya başlandığı tarih |
| `VendAccount` | nvarchar |  | Satıcı hesabı |
| `VendInvoiceId` | nvarchar |  | Satıcı fatura numarası |
| `DepreciationProfile` | nvarchar |  | Amortisman profili |
| `DepreciationAltProfile` | nvarchar |  | Alternatif amortisman profili |
| `DepreciationExtProfile` | nvarchar |  | Olağanüstü amortisman profili |
| `AcquisitionPriceReportingCurrency` | numeric |  | Edinme bedeli (raporlama para birimi) |
| `ScrapValueReportingCurrency` | numeric |  | Hurda değeri, raporlama para birimi |
| `DepreciationAmountUnitReportingCurrency` | numeric |  | Birim başına amortisman, raporlama para birimi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AssetGroup` | [`AssetGroup`](#assetgroup) | GroupId ile eşleşir |
| `AssetId` | [`AssetTable`](#assettable) | AssetId ile eşleşir |
| `BookId` | [`AssetBookTable`](#assetbooktable) | BookId ile eşleşir |
| `CustAccount` | [`CustTable`](04-musteri.md#custtable) | AccountNum ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `PostingProfile` | [`AssetLedger`](#assetledger) | PostingProfile ile eşleşir |
| `PurchId` | [`PurchTable`](12-satinalma.md#purchtable) | PurchId ile eşleşir |
| `VendAccount` | [`VendTable`](05-satici.md#vendtable) | AccountNum ile eşleşir |

## AssetBookTable

Duran varlık defteri tanımları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `NetBookValueRest`, `RoundOffDepreciation`, `RoundOffDepreciationReportingCurrency`, `NetBookValueRestReportingCurrency`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BookId` | nvarchar |  | Defter kodu |
| `CurrentOperationsTax` | int |  | Günlüğün kayıt katmanı (cari, işlem, vergi) |
| `Depreciation` | int |  | Amortismana tabi |
| `DepreciationProfile` | nvarchar |  | Amortisman profili |
| `DepreciationAltProfile` | nvarchar |  | Alternatif amortisman profili |
| `DepreciationExtProfile` | nvarchar |  | Olağanüstü amortisman profili |
| `Description` | nvarchar |  | Açıklama |
| `ExceedingNetBookValue` | int |  | Net defter değerini aşabilir |
| `FiscalCalendar` | bigint |  | Mali takvim |
| `IsTrueUpDepreciation` | int |  | Düzeltme amortismanı mı? |
| `NegativeNetBookValue` | int |  | Eksi net defter değeri |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FiscalCalendar` | [`FiscalCalendar`](01-genel-muhasebe.md#fiscalcalendar) | RecId ile eşleşir |

## AssetGroupBookSetup

Varlık grubunun defter ayarları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `DepreciationGroupId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AssetGroup` | nvarchar |  | Varlık grubu |
| `BookId` | nvarchar |  | Defter kodu |
| `Depreciation` | int |  | Amortismana tabi |
| `DepreciationConvention` | int |  | Amortisman kuralı |
| `DepreciationProfile` | nvarchar |  | Amortisman profili |
| `DepreciationAltProfile` | nvarchar |  | Alternatif amortisman profili |
| `DepreciationExtProfile` | nvarchar |  | Olağanüstü amortisman profili |
| `LifeTime` | int |  | Ömür |
| `ServiceLife` | numeric |  | Faydalı ömür (yıl) |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AssetGroup` | [`AssetGroup`](#assetgroup) | GroupId ile eşleşir |
| `BookId` | [`AssetBookTable`](#assetbooktable) | BookId ile eşleşir |

## AssetTrans

Duran varlık hareketleri (alım, amortisman, satış)

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AmountCur` | numeric |  | İşlem para birimiyle tutar |
| `AmountMST` | numeric |  | Şirket para birimiyle tutar |
| `Approver` | bigint |  | Onaylayan |
| `AssetGroup` | nvarchar |  | Varlık grubu |
| `AssetId` | nvarchar |  | Varlık numarası |
| `BookId` | nvarchar |  | Defter kodu |
| `ConsumptionQty` | numeric |  | Tüketim miktarı |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `IsPriorYear` | int |  | Önceki yıl kaydı mı? |
| `LedgerDimension` | bigint |  | Hesap ve boyut birleşimi (LedgerDimension) |
| `PostingProfile` | nvarchar |  | Kayıt profili |
| `ReasonRefRecId` | bigint |  | Neden kaydı |
| `Reclassification` | int |  | Yeniden sınıflandırma |
| `ReserveTransferDone` | int |  | Rezervasyon aktarıldı |
| `ReserveTransId` | bigint |  | Rezerve eden lot |
| `RevaluationAmount` | numeric |  | Yeniden değerleme tutarı |
| `RevaluationDone` | int |  | Yeniden değerlendi |
| `RevaluationTrans` | int |  | Yeniden değerleme hareketi |
| `RevaluedTransID` | bigint |  | Yeniden değerlenen hareket |
| `TransDate` | datetime |  | Hareket tarihi |
| `TransType` | int |  | Hareket türü |
| `Txt` | nvarchar |  | Açıklama metni |
| `Voucher` | nvarchar |  | Fiş numarası |
| `CashDiscBaseTransId` | bigint |  | Nakit indiriminin kaynak hareketi |
| `CashDiscBaseAmountMST` | numeric |  | Nakit indirimi matrahı (şirket para birimi) |
| `DisposalTransaction` | int |  | Elden çıkarma hareketi |
| `InterestAmount` | numeric |  | Faiz tutarı |
| `ReportingCurrencyAmount` | numeric |  | Raporlama para birimi tutarı |
| `IsReportingCurrencyAmountUpdated` | int |  | Raporlama tutarı güncellendi mi? |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AssetGroup` | [`AssetGroup`](#assetgroup) | GroupId ile eşleşir |
| `AssetId` | [`AssetTable`](#assettable) | AssetId ile eşleşir |
| `BookId` | [`AssetBookTable`](#assetbooktable) | BookId ile eşleşir |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |
| `PostingProfile` | [`AssetLedger`](#assetledger) | PostingProfile ile eşleşir |

## AssetDepreciationProfile

Amortisman profilleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `Accrual`, `AssetEndDependOnServiceLife`, `CalculationBase`, `DepreciationYear`, `Method`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Interval` | int |  | Aralık |
| `Name` | nvarchar |  | Ad |
| `Percentage` | numeric |  | Yüzde |
| `Profile` | nvarchar |  | Profil |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## AssetDepreciationProfileSpec

Elle girilen amortisman çizelgesi

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Interval` | int |  | Aralık |
| `Percentage` | numeric |  | Yüzde |
| `Profile` | nvarchar |  | Profil |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## AssetLedger

Duran varlık kayıt profilleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Name` | nvarchar |  | Ad |
| `PostingProfile` | nvarchar |  | Kayıt profili |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## AssetLedgerAccounts

Kayıt profilinin varlık hesapları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `AssetAllocationRule`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccountCode` | int |  | Cari veya hesap kapsamı (tek, grup, hepsi) |
| `AccountRelation` | nvarchar |  | İlişkili hesap veya grup |
| `BookId` | nvarchar |  | Defter kodu |
| `LedgerDimension` | bigint |  | Hesap ve boyut birleşimi (LedgerDimension) |
| `OffsetLedgerDimension` | bigint |  | Karşı hesap ve boyut birleşimi |
| `PostingProfile` | nvarchar |  | Kayıt profili |
| `TransType` | int |  | Hareket türü |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BookId` | [`AssetBookTable`](#assetbooktable) | BookId ile eşleşir |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |
| `OffsetLedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |
| `PostingProfile` | [`AssetLedger`](#assetledger) | PostingProfile ile eşleşir |

## AssetLocation

Varlık yerleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Location` | nvarchar |  | Konum |
| `LogisticsLocation` | bigint |  | Adres konumu |
| `Name` | nvarchar |  | Ad |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `LogisticsLocation` | [`LogisticsLocation`](22-kurulus-adres.md#logisticslocation) | RecId ile eşleşir |

## AssetMajorType

Varlık ana türleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `MajorType` | nvarchar |  | Ana tür |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## AssetCondition

Varlık durum tanımları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Condition` | nvarchar |  | Koşul |
| `Description` | nvarchar |  | Açıklama |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## AssetLending

Ödünç verilen varlıklar

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ActualReturn`, `ExpectedReturn`, `LendingDate`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AssetId` | nvarchar |  | Varlık numarası |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `LocationId` | nvarchar |  | Konum kodu |
| `PostingProfile` | nvarchar |  | Kayıt profili |
| `Worker` | bigint |  | Çalışan |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AssetId` | [`AssetTable`](#assettable) | AssetId ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `PostingProfile` | [`AssetLedger`](#assetledger) | PostingProfile ile eşleşir |

## AssetAddition

Varlık eklemeleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `AdditionNumber`, `AdditionRecNumber`, `Comments`, `IncreaseServiceLife`, `PaymentId`, `PODate`, `Serial`, `TechnicalInfo`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AcquisitionDate` | datetime |  | Edinme tarihi |
| `AssetId` | nvarchar |  | Varlık numarası |
| `BarCode` | nvarchar |  | Barkod |
| `Date` | datetime |  | Tarih |
| `Invoice` | nvarchar |  | Fatura |
| `InvoiceDate` | datetime |  | Fatura tarihi |
| `Make` | nvarchar |  | Marka |
| `Model` | nvarchar |  | Model |
| `ModelYear` | nvarchar |  | Model yılı |
| `Name` | nvarchar |  | Ad |
| `PaymentDate` | datetime |  | Ödeme tarihi |
| `PhysicalInventory` | datetime |  | Son fiziksel sayım tarihi |
| `PurchaseOrder` | nvarchar |  | Satınalma siparişi |
| `Quantity` | numeric |  | Adet miktarı |
| `UnitCost` | numeric |  | Birim maliyet tutarı |
| `UOM` | nvarchar |  | Ölçü birimi kodu |
| `Voucher` | nvarchar |  | Fiş numarası |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AssetId` | [`AssetTable`](#assettable) | AssetId ile eşleşir |

## AssetTransferHistory

Varlık boyut transferlerinin geçmişi

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `FromDimension`, `ToDimension`, `TransferComment`, `TransferDate`, `TransferSequenceNumber`, `TransferValue`, `TransferValueReportingCurrency`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AssetId` | nvarchar |  | Varlık numarası |
| `BookId` | nvarchar |  | Defter kodu |
| `Voucher` | nvarchar |  | Fiş numarası |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AssetId` | [`AssetTable`](#assettable) | AssetId ile eşleşir |
| `BookId` | [`AssetBookTable`](#assetbooktable) | BookId ile eşleşir |

## AssetBudget

Duran varlık bütçesi

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AmountCur` | numeric |  | İşlem para birimiyle tutar |
| `AssetId` | nvarchar |  | Varlık numarası |
| `BookId` | nvarchar |  | Defter kodu |
| `BudgetModel` | nvarchar |  | Bütçe modeli |
| `BudgetPostingStatus` | int |  | Bütçe kaydının durumu |
| `ConsumptionQty` | numeric |  | Tüketim miktarı |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `LedgerDimension` | bigint |  | Hesap ve boyut birleşimi (LedgerDimension) |
| `OffsetLedgerDimension` | bigint |  | Karşı hesap ve boyut birleşimi |
| `TransDate` | datetime |  | Hareket tarihi |
| `TransType` | int |  | Hareket türü |
| `txt` | nvarchar |  | Açıklama metni |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AssetId` | [`AssetTable`](#assettable) | AssetId ile eşleşir |
| `BookId` | [`AssetBookTable`](#assetbooktable) | BookId ile eşleşir |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |
| `OffsetLedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |

## AssetParameters

Duran varlık parametreleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `Acquisition`, `AcquisitionAdj`, `AssetAllowAcqPostingPO`, `AssetAllowAutoCreate`, `AssetAllowCreate`, `AssetChanges`, `AssetUserGroupIdPostPO`, `BarcodeEqualsAssetNumber`, `BookIdDefault`, `CapitalReserve`, `CapitalReserveTransfer`, `ConsiderCapitalizationThreshold`, `DeductCashDisc`, `DepreciationAdj`, `DepreciationMin`, `DerogatoryDecrease`, `DerogatoryIncrease`, `DisposalSale`, `DisposalScrap`, `EnableDepreciationMethods`, `EnableDepreciationPolicy`, `ExtraOrdinaryDepreciation`, `InventJournalNameId`, `IsAutomaticPosting`, `IsProratedDepreciation`, `MultiAcquisition`, `Revaluation`, `WriteDownAdj`, `WriteUpAdj`, `DepreciationMinReportingCurrency`, `ReportingCurrencyAmountUpdatesComplete`, `DefaultMaintenanceFunctionalLocation`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AutoNumber` | int |  | Otomatik numara |
| `CapitalizationThreshold` | numeric |  | Aktifleştirme alt sınırı |
| `CheckMaxPercentRB` | int |  | En yüksek yüzde denetimi |
| `Depreciation` | int |  | Amortismana tabi |
| `IsDisposalSameYear` | int |  | Aynı yıl elden çıkarıldı mı? |
| `Key` | int |  | Anahtar |
| `LedgerDimension` | bigint |  | Hesap ve boyut birleşimi (LedgerDimension) |
| `PostingProfile` | nvarchar |  | Kayıt profili |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |
| `PostingProfile` | [`AssetLedger`](#assetledger) | PostingProfile ile eşleşir |

## AssetDisposalParameters

Elden çıkarma hesapları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `AssetCode`, `AssetRelation`, `PostValue`, `SoldScrap`, `ValueType`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BookId` | nvarchar |  | Defter kodu |
| `LedgerDimension` | bigint |  | Hesap ve boyut birleşimi (LedgerDimension) |
| `OffsetLedgerDimension` | bigint |  | Karşı hesap ve boyut birleşimi |
| `PostingProfile` | nvarchar |  | Kayıt profili |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BookId` | [`AssetBookTable`](#assetbooktable) | BookId ile eşleşir |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |
| `OffsetLedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |
| `PostingProfile` | [`AssetLedger`](#assetledger) | PostingProfile ile eşleşir |

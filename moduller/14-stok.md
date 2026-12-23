# Stok Yönetimi Modülü

[← Ana sayfa](../README.md) · 39 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`InventTrans`](#inventtrans) | Stok hareketleri | 49 |
| [`InventTransOrigin`](#inventtransorigin) | Stok hareketinin kaynağı (belge ve lot kimliği) | 9 |
| [`InventTransPosting`](#inventtransposting) | Stok hareketlerinin muhasebe kayıtları | 12 |
| [`InventDim`](#inventdim) | Stok boyutları (site, depo, konum, parti, seri) | 28 |
| [`InventSum`](#inventsum) | Eldeki stok (stok ve boyut bazında) | 65 |
| [`InventSite`](#inventsite) | Siteler (tesisler) | 8 |
| [`InventLocation`](#inventlocation) | Depolar | 52 |
| [`InventBatch`](#inventbatch) | Partiler | 23 |
| [`InventSerial`](#inventserial) | Seri numaraları | 6 |
| [`InventSettlement`](#inventsettlement) | Stok kapanışı ve değer düzeltmeleri | 18 |
| [`InventClosing`](#inventclosing) | Stok kapanış ve yeniden hesaplama işlemleri | 10 |
| [`InventPosting`](#inventposting) | Stok muhasebe hesapları tanımı | 8 |
| [`InventJournalTable`](#inventjournaltable) | Stok günlüğü başlığı (sayım, hareket, transfer) | 30 |
| [`InventJournalTrans`](#inventjournaltrans) | Stok günlüğü satırları | 44 |
| [`InventJournalName`](#inventjournalname) | Stok günlüğü adları | 16 |
| [`InventTransferTable`](#inventtransfertable) | Transfer emri başlığı | 36 |
| [`InventTransferLine`](#inventtransferline) | Transfer emri satırları | 51 |
| [`InventTransferJour`](#inventtransferjour) | Transfer emrinin sevk ve kabul kayıtları | 20 |
| [`InventTransferJourLine`](#inventtransferjourline) | Sevk ve kabul kaydının satırları | 28 |
| [`InventCountGroup`](#inventcountgroup) | Sayım grupları | 4 |
| [`InventBlocking`](#inventblocking) | Stok bloke kayıtları | 7 |
| [`InventQuarantineOrder`](#inventquarantineorder) | Karantina emirleri | 14 |
| [`InventDimCombination`](#inventdimcombination) | Şirkete açılmış ürün varyantları | 6 |
| [`InventParameters`](#inventparameters) | Stok yönetimi parametreleri | 7 |
| [`InventValueReport`](#inventvaluereport) | Stok değer raporu tanımları | 3 |
| [`InventFiscalLIFOGroup`](#inventfiscallifogroup) | Mali LIFO grupları | 4 |
| [`PdsBatchAttrib`](#pdsbatchattrib) | Parti nitelikleri | 4 |
| [`PdsBatchAttributes`](#pdsbatchattributes) | Partilere atanan nitelikler | 5 |
| [`PdsDispositionMaster`](#pdsdispositionmaster) | Parti kullanım durumu kodları | 5 |
| [`CustVendTransportCalendarSetup`](#custvendtransportcalendarsetup) | Taşıma takvimi ayarları | 4 |
| [`InventNonConformanceTable`](#inventnonconformancetable) | Uygunsuzluk kayıtları | 16 |
| [`InventQualityOrderTable`](#inventqualityordertable) | Kalite emri başlığı | 32 |
| [`InventQualityOrderLine`](#inventqualityorderline) | Kalite emrinin testleri | 21 |
| [`InventQualityOrderLineResults`](#inventqualityorderlineresults) | Kalite testlerinin sonuçları | 11 |
| [`InventTestTable`](#inventtesttable) | Kalite testleri | 7 |
| [`InventTestGroup`](#inventtestgroup) | Kalite test grupları | 14 |
| [`InventTestGroupMember`](#inventtestgroupmember) | Test grubundaki testler | 20 |
| [`InventTestAssociationTable`](#inventtestassociationtable) | Kalite ilişkileri (hangi belgede test açılacağı) | 15 |
| [`InventTestCorrection`](#inventtestcorrection) | Düzeltme kayıtları | 4 |

## InventTrans

Stok hareketleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ActivityNumber` | nvarchar |  | Aktivite numarası |
| `CostAmountAdjustment` | numeric |  | Maliyet düzeltme tutarı |
| `CostAmountOperations` | numeric |  | Operasyon maliyeti düzeltmesi |
| `CostAmountPhysical` | numeric |  | Fiziksel maliyet tutarı |
| `CostAmountPosted` | numeric |  | Kaydedilen maliyet tutarı |
| `CostAmountSettled` | numeric |  | Kapatılan maliyet tutarı |
| `CostAmountStd` | numeric |  | Standart maliyet tutarı |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `DateClosed` | datetime |  | Kapatılma tarihi |
| `DateExpected` | datetime |  | Beklenen tarih |
| `DateFinancial` | datetime |  | Finansal güncelleme tarihi |
| `DateInvent` | datetime |  | Son sayım veya stok güncelleme tarihi |
| `DatePhysical` | datetime |  | Fiziksel güncelleme tarihi |
| `DateStatus` | datetime |  | Durum tarihi |
| `InterCompanyInventDimTransferred` | int |  | Stok boyutları karşı şirkete aktarıldı |
| `inventDimFixed` | int |  | Sabit stok boyutları |
| `inventDimId` | nvarchar |  | Stok boyutu kimliği |
| `InventTransOrigin` | bigint |  | Stok hareketinin kaynağı |
| `InvoiceId` | nvarchar |  | Fatura numarası |
| `InvoiceReturned` | int |  | İade faturası |
| `ItemId` | nvarchar |  | Stok kodu |
| `MarkingRefInventTransOrigin` | bigint |  | İşaretlenen stok hareketi |
| `PackingSlipId` | nvarchar |  | İrsaliye numarası |
| `PackingSlipReturned` | int |  | İade irsaliyesi |
| `PdsCWQty` | numeric |  | Miktar (değişken ağırlık) |
| `PdsCWSettled` | numeric |  | Kapatılan miktar (değişken ağırlık) |
| `PickingRouteID` | nvarchar |  | Toplama rotası |
| `ProjAdjustRefId` | nvarchar |  | Düzeltilen proje hareketi |
| `ProjCategoryId` | nvarchar |  | Proje kategorisi |
| `ProjId` | nvarchar |  | Proje |
| `Qty` | numeric |  | Miktar |
| `QtySettled` | numeric |  | Kapatılan miktar |
| `ReturnInventTransOrigin` | bigint |  | İade edilen stok hareketi |
| `RevenueAmountPhysical` | numeric |  | Fiziksel gelir tutarı |
| `ShippingDateConfirmed` | datetime |  | Onaylanan sevk tarihi |
| `ShippingDateRequested` | datetime |  | İstenen sevk tarihi |
| `StatusIssue` | int |  | Çıkış durumu (0 yok (giriş hareketi), 1 satıldı, 2 düşüldü, 3 toplandı, 4 fiziksel rezerve, 5 siparişten rezerve, 6 siparişte, 7 teklif) * |
| `StatusReceipt` | int |  | Giriş durumu (0 yok (çıkış hareketi), 1 satın alındı, 2 teslim alındı, 3 tescil edildi, 4 vardı, 5 sipariş edildi, 6 teklif) * |
| `TaxAmountPhysical` | numeric |  | Fiziksel vergi tutarı |
| `TimeExpected` | int |  | Beklenen saat |
| `TransChildRefId` | nvarchar |  | Alt hareket numarası |
| `TransChildType` | int |  | Alt hareket türü |
| `ValueOpen` | int |  | Açık veya kapalı değer durumu |
| `Voucher` | nvarchar |  | Fiş numarası |
| `VoucherPhysical` | nvarchar |  | Fiziksel güncelleme fişi |
| `NonFinancialTransferInventClosing` | bigint |  | Finansal olmayan transfer kapanışı |
| `LoadId` | nvarchar |  | Yük numarası |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `inventDimId` | [`InventDim`](#inventdim) | inventDimId ile eşleşir |
| `InventTransOrigin` | [`InventTransOrigin`](#inventtransorigin) | RecId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `ProjCategoryId` | [`ProjCategory`](18-proje.md#projcategory) | CategoryId ile eşleşir |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | ProjId ile eşleşir |
| `LoadId` | [`WHSLoadTable`](15-depo.md#whsloadtable) | LoadId ile eşleşir |

## InventTransOrigin

Stok hareketinin kaynağı (belge ve lot kimliği)

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `InventTransId` | nvarchar |  | Lot kimliği (stok hareketi bağlantısı) |
| `ItemId` | nvarchar |  | Stok kodu |
| `ItemInventDimId` | nvarchar |  | Stokun varsayılan boyutları |
| `Party` | bigint |  | Taraf (kişi veya kuruluş kaydı) |
| `ReferenceCategory` | int |  | Hareketin kaynağı (0 satış siparişi, 2 üretim, 3 satınalma siparişi, 4 stok hareketi, 5 stok düzeltme, 6 transfer günlüğü, 7 ağırlıklı ortalama kapanışı, 8 üretim malzemesi, 9 ürün ağacı satırı, 10 ürün ağacı, 12 proje, 13 sayım, 15 karantina, 20 duran varlık, 21 transfer emri sevki) |
| `ReferenceId` | nvarchar |  | Kaynak belge numarası |
| `IsExcludedFromInventoryValue` | int |  | Stok değerine dahil değil mi? |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `Party` | [`DirPartyTable`](22-kurulus-adres.md#dirpartytable) | RecId ile eşleşir |

## InventTransPosting

Stok hareketlerinin muhasebe kayıtları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `InventTransPostingType`, `IsPosted`, `PostingTypeOffset`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `InventTransOrigin` | bigint |  | Stok hareketinin kaynağı |
| `ItemId` | nvarchar |  | Stok kodu |
| `LedgerDimension` | bigint |  | Hesap ve boyut birleşimi (LedgerDimension) |
| `OffsetLedgerDimension` | bigint |  | Karşı hesap ve boyut birleşimi |
| `PostingType` | int |  | Kayıt türü |
| `ProjId` | nvarchar |  | Proje |
| `TransBeginTime` | datetime |  | İşlem başlangıç saati |
| `TransDate` | datetime |  | Hareket tarihi |
| `Voucher` | nvarchar |  | Fiş numarası |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `InventTransOrigin` | [`InventTransOrigin`](#inventtransorigin) | RecId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |
| `OffsetLedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | ProjId ile eşleşir |

## InventDim

Stok boyutları (site, depo, konum, parti, seri)

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `configId` | nvarchar |  | Yapılandırma kodu |
| `inventBatchId` | nvarchar |  | Parti numarası |
| `InventColorId` | nvarchar |  | Renk |
| `inventDimId` | nvarchar |  | Stok boyutu kimliği |
| `InventLocationId` | nvarchar |  | Depo |
| `inventSerialId` | nvarchar |  | Seri numarası |
| `InventSiteId` | nvarchar |  | Site (tesis) |
| `InventSizeId` | nvarchar |  | Beden |
| `InventStatusId` | nvarchar |  | Stok durumu |
| `InventStyleId` | nvarchar |  | Stil |
| `InventVersionId` | nvarchar |  | Ürün sürümü |
| `LicensePlateId` | nvarchar |  | Palet plakası |
| `wMSLocationId` | nvarchar |  | Depo konumu |
| `SHA1HashHex` | nvarchar |  | Boyut birleşiminin SHA-1 özeti |
| `InventDimension1` | nvarchar |  | Serbest stok boyutu 1 |
| `InventDimension2` | nvarchar |  | Serbest stok boyutu 2 |
| `InventDimension3` | nvarchar |  | Serbest stok boyutu 3 |
| `InventDimension4` | nvarchar |  | Serbest stok boyutu 4 |
| `InventDimension5` | nvarchar |  | Serbest stok boyutu 5 |
| `InventDimension6` | nvarchar |  | Serbest stok boyutu 6 |
| `InventDimension7` | nvarchar |  | Serbest stok boyutu 7 |
| `InventDimension8` | nvarchar |  | Serbest stok boyutu 8 |
| `InventDimension9` | datetime |  | Serbest stok boyutu 9 (tarih ve saat) |
| `InventDimension10` | numeric |  | Serbest stok boyutu 10 (sayı) |
| `InventDimension11` | nvarchar |  | Serbest stok boyutu 11 |
| `InventDimension12` | nvarchar |  | Serbest stok boyutu 12 |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `inventBatchId` | [`InventBatch`](#inventbatch) | inventBatchId ile eşleşir |
| `InventLocationId` | [`InventLocation`](#inventlocation) | InventLocationId ile eşleşir |
| `inventSerialId` | [`InventSerial`](#inventserial) | InventSerialId ile eşleşir |
| `InventSiteId` | [`InventSite`](#inventsite) | SiteId ile eşleşir |
| `LicensePlateId` | [`WHSLicensePlate`](15-depo.md#whslicenseplate) | LicensePlateId ile eşleşir |
| `wMSLocationId` | [`WMSLocation`](15-depo.md#wmslocation) | wMSLocationId ile eşleşir |

## InventSum

Eldeki stok (stok ve boyut bazında)

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Arrived` | numeric |  | Vardı |
| `AvailOrdered` | numeric |  | Siparişten karşılanabilir miktar |
| `AvailPhysical` | numeric |  | Kullanılabilir fiziksel miktar |
| `Closed` | int |  | Kapalı |
| `ClosedQty` | int |  | Kapanan miktar |
| `Deducted` | numeric |  | Düşülen miktar |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `ItemId` | nvarchar |  | Stok kodu |
| `LastUpdDateExpected` | datetime |  | Beklenen maliyetin son güncellenmesi |
| `LastUpdDatePhysical` | datetime |  | Fiziksel miktarın son güncellenmesi |
| `OnOrder` | numeric |  | Siparişteki miktar |
| `Ordered` | numeric |  | Sipariş edilen miktar |
| `PdsCWArrived` | numeric |  | Varan miktar (değişken ağırlık) |
| `PdsCWAvailOrdered` | numeric |  | Siparişten karşılanabilir miktar (değişken ağırlık) |
| `PdsCWAvailPhysical` | numeric |  | Kullanılabilir fiziksel miktar (değişken ağırlık) |
| `PdsCWDeducted` | numeric |  | Düşülen miktar (değişken ağırlık) |
| `PdsCWOnOrder` | numeric |  | Siparişteki miktar (değişken ağırlık) |
| `PdsCWOrdered` | numeric |  | Sipariş edilen miktar (değişken ağırlık) |
| `PdsCWPhysicalInvent` | numeric |  | Fiziksel stok (değişken ağırlık) |
| `PdsCWPicked` | numeric |  | Toplanan miktar (değişken ağırlık) |
| `PdsCWPostedQty` | numeric |  | Kaydedilen miktar (değişken ağırlık) |
| `PdsCWQuotationIssue` | numeric |  | Teklif çıkış miktarı (değişken ağırlık) |
| `PdsCWQuotationReceipt` | numeric |  | Teklif giriş miktarı (değişken ağırlık) |
| `PdsCWReceived` | numeric |  | Alınan miktar (değişken ağırlık) |
| `PdsCWRegistered` | numeric |  | Tescil edilen miktar (değişken ağırlık) |
| `PdsCWReservOrdered` | numeric |  | Siparişten rezerve miktar (değişken ağırlık) |
| `PdsCWReservPhysical` | numeric |  | Fiziksel rezerve miktar (değişken ağırlık) |
| `PhysicalInvent` | numeric |  | Fiziksel stok |
| `PhysicalValue` | numeric |  | Fiziksel değer |
| `Picked` | numeric |  | Toplanan miktar |
| `PostedQty` | numeric |  | Kaydedilen miktar |
| `PostedValue` | numeric |  | Kaydedilen değer |
| `QuotationIssue` | numeric |  | Teklif çıkış miktarı |
| `QuotationReceipt` | numeric |  | Teklif giriş miktarı |
| `Received` | numeric |  | Teslim alındı |
| `Registered` | numeric |  | Tescil edilen miktar |
| `ReservOrdered` | numeric |  | Siparişten rezerve miktar |
| `ReservPhysical` | numeric |  | Fiziksel rezerve miktar |
| `IsExcludedFromInventoryValue` | int |  | Stok değerine dahil değil mi? |
| `configId` | nvarchar |  | Yapılandırma kodu |
| `InventBatchId` | nvarchar |  | Parti numarası |
| `InventColorId` | nvarchar |  | Renk |
| `InventLocationId` | nvarchar |  | Depo |
| `InventSerialId` | nvarchar |  | Seri numarası |
| `InventSiteId` | nvarchar |  | Site (tesis) |
| `InventSizeId` | nvarchar |  | Beden |
| `InventStatusId` | nvarchar |  | Stok durumu |
| `InventStyleId` | nvarchar |  | Stil |
| `InventVersionId` | nvarchar |  | Ürün sürümü |
| `LicensePlateId` | nvarchar |  | Palet plakası |
| `wMSLocationId` | nvarchar |  | Depo konumu |
| `InventDimension1` | nvarchar |  | Serbest stok boyutu 1 |
| `InventDimension2` | nvarchar |  | Serbest stok boyutu 2 |
| `InventDimension3` | nvarchar |  | Serbest stok boyutu 3 |
| `InventDimension4` | nvarchar |  | Serbest stok boyutu 4 |
| `InventDimension5` | nvarchar |  | Serbest stok boyutu 5 |
| `InventDimension6` | nvarchar |  | Serbest stok boyutu 6 |
| `InventDimension7` | nvarchar |  | Serbest stok boyutu 7 |
| `InventDimension8` | nvarchar |  | Serbest stok boyutu 8 |
| `InventDimension9` | datetime |  | Serbest stok boyutu 9 (tarih ve saat) |
| `InventDimension10` | numeric |  | Serbest stok boyutu 10 (sayı) |
| `InventDimension11` | nvarchar |  | Serbest stok boyutu 11 |
| `InventDimension12` | nvarchar |  | Serbest stok boyutu 12 |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `InventDimId` | [`InventDim`](#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |

## InventSite

Siteler (tesisler)

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `TaxBranchRefRecId`, `IsReceivingWarehouseOverrideAllowed`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DefaultInventStatusId` | nvarchar |  | Varsayılan stok durumu |
| `Name` | nvarchar |  | Ad |
| `OrderEntryDeadlineGroupId` | nvarchar |  | Sipariş son saati grubu |
| `SiteId` | nvarchar |  | Site kodu |
| `Timezone` | int |  | Saat dilimi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |

## InventLocation

Depolar

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `RetailInventNegFinancial`, `RetailInventNegPhysical`, `RetailWeightEx1`, `RetailWMSLocationIdDefaultReturn`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AllowLaborStandards` | int |  | İşçilik standartları kullanılsın mı? |
| `AllowMarkingReservationRemoval` | int |  | İşaretleme rezervasyonu kaldırılabilir mi? |
| `BranchNumber` | nvarchar |  | Şube numarası |
| `ConsolidateShipAtRTW` | int |  | Depoya aktarımda sevkiyatlar birleştirilsin mi? |
| `CycleCountAllowPalletMove` | int |  | Sayım sırasında palet taşınabilir mi? |
| `DecrementLoadLine` | int |  | Toplanamayan miktar yük satırından düşülsün mü? |
| `DefaultKanbanFinishedGoodsLocation` | nvarchar |  | Kanban mamulleri için varsayılan yer |
| `DefaultProductionFinishGoodsLocation` | nvarchar |  | Üretimden giriş için varsayılan yer |
| `DefaultShipMaintenanceLoc` | nvarchar |  | Sevk düzeltmeleri için varsayılan yer |
| `DefaultStatusId` | nvarchar |  | Varsayılan durum |
| `FSHStore` | int |  | Mağaza deposu mu? |
| `InventLocationId` | nvarchar |  | Depo |
| `InventLocationIdQuarantine` | nvarchar |  | Karantina deposu |
| `InventLocationIdReqMain` | nvarchar |  | Ana ikmal deposu |
| `InventLocationIdTransit` | nvarchar |  | Yoldaki mal deposu |
| `InventLocationLevel` | int |  | Deponun ikmal sırasındaki düzeyi |
| `InventLocationType` | int |  | Depo türü (standart, karantina, yoldaki) |
| `InventSiteId` | nvarchar |  | Site (tesis) |
| `Manual` | int |  | Elle |
| `Name` | nvarchar |  | Ad |
| `PrintBOLBeforeShipConfirm` | int |  | Taşıma belgesi sevk onayından önce basılsın mı? |
| `ProdReserveOnlyWhse` | int |  | Üretimde yalnızca depo düzeyinde rezerve edilsin mi? |
| `RBODefaultWMSLocationId` | nvarchar |  | Mağaza için varsayılan yer |
| `RemoveInventBlockingOnStatusChange` | int |  | Durum değişince stok blokajı kaldırılsın mı? |
| `ReqCalendarId` | nvarchar |  | Planlama takvimi |
| `ReqRefill` | int |  | Ana depodan ikmal edilsin mi? |
| `ReserveAtLoadPost` | int |  | Yük kaydedilince rezerve edilsin mi? |
| `UniqueCheckDigits` | int |  | Yer denetim rakamları tekil mi olsun? |
| `VendAccount` | nvarchar |  | Satıcı hesabı |
| `WHSEnabled` | int |  | Gelişmiş depo yönetimi açık mı? |
| `WHSRawMaterialPolicy` | int |  | Hammadde çıkış kuralı |
| `WMSAisleNameActive` | int |  | Yer adına koridor eklensin mi? |
| `WMSLevelFormat` | nvarchar |  | Kat numarasının biçimi |
| `WMSLevelNameActive` | int |  | Yer adına kat eklensin mi? |
| `WMSlocationIdDefaultIssue` | nvarchar |  | Varsayılan çıkış yeri |
| `WMSLocationIdDefaultReceipt` | nvarchar |  | Varsayılan kabul konumu |
| `WMSPositionFormat` | nvarchar |  | Göz numarasının biçimi |
| `WMSPositionNameActive` | int |  | Yer adına göz eklensin mi? |
| `WMSRackFormat` | nvarchar |  | Raf numarasının biçimi |
| `WMSRackNameActive` | int |  | Yer adına raf eklensin mi? |
| `WarehouseAutoReleaseReservation` | int |  | Rezervasyon kendiliğinden depoya aktarılsın mı? |
| `DefaultProductionInputLocation` | nvarchar |  | Üretime çıkış için varsayılan yer |
| `DefaultReturnCreditOnlyLocation` | nvarchar |  | Yalnızca alacak kaydı olan iadeler için varsayılan yer |
| `DefaultContainerTypeCode` | nvarchar |  | Varsayılan koli türü |
| `ReleaseToWarehouseRule` | int |  | Depoya aktarım kuralı |
| `WorkProcessingPolicyName` | nvarchar |  | İş işleme ilkesi |
| `AutoUpdateShipment` | int |  | Sevkiyat kendiliğinden güncellensin mi? |
| `DefaultQualityMaintenanceLocation` | nvarchar |  | Kalite düzeltmeleri için varsayılan yer |
| `EnableQualityManagement` | int |  | Kalite yönetimi açık mı? |
| `RejectOrderFulfillment` | nvarchar |  | Mağaza sipariş karşılamayı reddedebilir mi? |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `InventSiteId` | [`InventSite`](#inventsite) | SiteId ile eşleşir |
| `VendAccount` | [`VendTable`](05-satici.md#vendtable) | AccountNum ile eşleşir |

## InventBatch

Partiler

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `description` | nvarchar |  | Açıklama |
| `expDate` | datetime |  | Son geçerlilik günü |
| `inventBatchId` | nvarchar |  | Parti numarası |
| `itemId` | nvarchar |  | Stok kodu |
| `PdsBestBeforeDate` | datetime |  | Tavsiye edilen tüketim tarihi |
| `PdsCountryOfOrigin1` | nvarchar |  | Menşe ülkesi 1 |
| `PdsCountryOfOrigin2` | nvarchar |  | Menşe ülkesi 2 |
| `PdsDispositionCode` | nvarchar |  | Parti kullanım durumu kodu |
| `PdsFinishedGoodsDateTested` | datetime |  | Mamul test tarihi |
| `PDSInheritBatchAttrib` | int |  | Parti niteliğini devral |
| `PDSInheritedShelfLife` | int |  | Raf ömrü devralındı |
| `PdsSameLot` | int |  | Aynı partiden karşıla |
| `PdsShelfAdviceDate` | datetime |  | Raf uyarı tarihi |
| `PdsUseVendBatchDate` | int |  | Satıcının parti tarihini kullan |
| `PdsUseVendBatchExp` | int |  | Satıcının son kullanma tarihini kullan |
| `PdsVendBatchDate` | datetime |  | Satıcının parti tarihi |
| `PdsVendBatchId` | nvarchar |  | Satıcının parti numarası |
| `PdsVendExpiryDate` | datetime |  | Satıcının son kullanma tarihi |
| `prodDate` | datetime |  | Üretim tarihi |
| `ManufacturerId` | bigint |  | Üretici |
| `OriginManufacturerId` | bigint |  | Üreticinin kimliği |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## InventSerial

Seri numaraları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `InventSerialId` | nvarchar |  | Seri numarası |
| `ItemId` | nvarchar |  | Stok kodu |
| `ProdDate` | datetime |  | Üretim tarihi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |

## InventSettlement

Stok kapanışı ve değer düzeltmeleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `BalanceSheetLedgerDimension`, `BalanceSheetPosting`, `OperationsLedgerDimension`, `OperationsPosting`, `SettleModel`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Cancelled` | int |  | İptal edilmiş |
| `CostAmountAdjustment` | numeric |  | Maliyet düzeltme tutarı |
| `CostAmountSettled` | numeric |  | Kapatılan maliyet tutarı |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `InventTransId` | nvarchar |  | Lot kimliği (stok hareketi bağlantısı) |
| `ItemGroupId` | nvarchar |  | Stok grubu |
| `ItemId` | nvarchar |  | Stok kodu |
| `PdsCWSettled` | numeric |  | Kapatılan miktar (değişken ağırlık) |
| `Posted` | int |  | Kaydedildi |
| `QtySettled` | numeric |  | Kapatılan miktar |
| `SettleTransId` | nvarchar |  | Kapatma numarası |
| `SettleType` | int |  | Kapatma türü |
| `TransBeginTime` | datetime |  | İşlem başlangıç saati |
| `TransDate` | datetime |  | Hareket tarihi |
| `TransRecId` | bigint |  | Hareketin kaydı |
| `Voucher` | nvarchar |  | Fiş numarası |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `ItemGroupId` | [`InventItemGroup`](13-urun.md#inventitemgroup) | ItemGroupId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |

## InventClosing

Stok kapanış ve yeniden hesaplama işlemleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `AdjustmentSpec`, `CancelClosingRefRecId`, `Cancellation`, `CancelRecalculation`, `End`, `Executed`, `HelpersCreated`, `InventCostStatus`, `LedgerCorrection`, `MaxIterations`, `MinTransferValue`, `NextRunNum`, `NumOfIteration`, `ProdJournal`, `RunNum`, `RunRecalculation`, `Start`, `StopRunning`, `LedgerPostingBatch`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Active` | int |  | Etkin |
| `AdjustmentType` | int |  | Düzeltme türü |
| `BOMLevel` | int |  | Ürün ağacı düzeyi |
| `Ledger` | int |  | Defter |
| `Notes` | nvarchar |  | Notlar |
| `PeriodCode` | nvarchar |  | Dönem kodu |
| `TransDate` | datetime |  | Hareket tarihi |
| `Voucher` | nvarchar |  | Fiş numarası |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## InventPosting

Stok muhasebe hesapları tanımı

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `CategoryRelation`, `CostCode`, `CostRelation`, `CustVendCode`, `InventAccountType`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CustVendRelation` | nvarchar |  | Cari ilişkisi (müşteri veya satıcı) |
| `ItemCode` | int |  | Stok kapsamı (tek, grup, hepsi) |
| `ItemRelation` | nvarchar |  | Stok ilişkisi (stok veya grup) |
| `LedgerDimension` | bigint |  | Hesap ve boyut birleşimi (LedgerDimension) |
| `TaxGroupId` | nvarchar |  | Vergi grubu kodu |
| `SHA256Hash` | nvarchar |  | Kaydı hızlı bulmak için SHA-256 özeti |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |
| `TaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |

## InventJournalTable

Stok günlüğü başlığı (sayım, hareket, transfer)

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `FSHReplenishmentRef`, `JournalIdOrignal`, `RetailReplenishmentType`, `IsRetailCommitted`, `JournalOriginType`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BlockUserGroupId` | nvarchar |  | Bloke eden kullanıcı grubu |
| `BlockUserId` | nvarchar |  | Bloke eden kullanıcı |
| `DeletePostedLines` | int |  | Kaydedilen satırları sil |
| `Description` | nvarchar |  | Açıklama |
| `DetailSummary` | int |  | Ayrıntı veya özet |
| `InventDimFixed` | int |  | Sabit stok boyutları |
| `InventLocationId` | nvarchar |  | Depo |
| `InventSiteId` | nvarchar |  | Site (tesis) |
| `JournalId` | nvarchar |  | Günlük |
| `JournalNameId` | nvarchar |  | Günlük adı kodu |
| `JournalType` | int |  | Günlük türü |
| `LedgerDimension` | bigint |  | Hesap ve boyut birleşimi (LedgerDimension) |
| `NumOfLines` | int |  | Satır sayısı |
| `Posted` | int |  | Kaydedildi |
| `PostedDateTime` | datetime |  | Kaydetme zamanı |
| `PostedUserId` | nvarchar |  | Kaydeden kullanıcı |
| `Reservation` | int |  | Rezervasyon yöntemi |
| `RetailRetailStatusType` | int |  | Perakende sipariş durumu |
| `SessionId` | int |  | Oturum |
| `SessionLoginDateTime` | datetime |  | Oturum açma zamanı |
| `Source` | nvarchar |  | Kaynağı |
| `SystemBlocked` | int |  | Sistem engelledi |
| `VoucherChange` | int |  | Fiş değişimi |
| `VoucherDraw` | int |  | Senet düzenleme fişi |
| `VoucherNumberSequenceTable` | bigint |  | Fiş numara serisi |
| `Worker` | bigint |  | Çalışan |
| `CountingStatusRegistrationPolicy` | int |  | Sayım durumu kayıt ilkesi |
| `WorkflowApprovalStatus` | int |  | İş akışı onay durumu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `InventLocationId` | [`InventLocation`](#inventlocation) | InventLocationId ile eşleşir |
| `InventSiteId` | [`InventSite`](#inventsite) | SiteId ile eşleşir |
| `JournalNameId` | [`InventJournalName`](#inventjournalname) | JournalNameId ile eşleşir |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |

## InventJournalTrans

Stok günlüğü satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `AssetTransType`, `BOMLine`, `InventTransIdFather`, `PdsCopyBatchAttrib`, `PdsCWInventOnHand`, `PdsCWInventQtyCounted`, `ProjUnitID`, `RetailInfocodeIdEx2`, `RetailInformationSubcodeIdEx2`, `CountingReasonCode`, `UnitQty`, `EntAssetWorkOrderLine`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ActivityNumber` | nvarchar |  | Aktivite numarası |
| `AssetBookId` | nvarchar |  | Varlık defteri |
| `AssetId` | nvarchar |  | Varlık numarası |
| `CostAmount` | numeric |  | Maliyet tutarı |
| `CostMarkup` | numeric |  | Maliyet masrafı |
| `CostPrice` | numeric |  | Birim maliyet |
| `Counted` | numeric |  | Sayılan miktar |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `InventOnHand` | numeric |  | Sistemdeki stok |
| `InventRefId` | nvarchar |  | Referans belge numarası |
| `InventRefTransId` | nvarchar |  | Referans lot kimliği |
| `InventRefType` | int |  | Referans türü |
| `InventTransId` | nvarchar |  | Lot kimliği (stok hareketi bağlantısı) |
| `InventTransIdReturn` | nvarchar |  | İade edilen lot kimliği |
| `ItemId` | nvarchar |  | Stok kodu |
| `JournalId` | nvarchar |  | Günlük |
| `JournalType` | int |  | Günlük türü |
| `LedgerDimension` | bigint |  | Hesap ve boyut birleşimi (LedgerDimension) |
| `LineNum` | numeric |  | Satır numarası |
| `PdsCWQty` | numeric |  | Miktar (değişken ağırlık) |
| `PriceUnit` | numeric |  | Fiyat birimi |
| `ProfitSet` | int |  | Kâr ayarı |
| `ProjCategoryId` | nvarchar |  | Proje kategorisi |
| `ProjId` | nvarchar |  | Proje |
| `ProjLinePropertyId` | nvarchar |  | Proje satır özelliği |
| `ProjSalesCurrencyId` | nvarchar |  | Proje satış para birimi |
| `ProjSalesPrice` | numeric |  | Proje satış fiyatı |
| `ProjTaxGroupId` | nvarchar |  | Proje vergi grubu |
| `ProjTaxItemGroupId` | nvarchar |  | Proje stok vergi grubu |
| `ProjTransId` | nvarchar |  | Proje hareketi numarası |
| `Qty` | numeric |  | Miktar |
| `ReasonRefRecId` | bigint |  | Neden kaydı |
| `ReleaseDate` | datetime |  | Serbest bırakma tarihi |
| `ReqPOId` | nvarchar |  | Planlı sipariş numarası |
| `SalesAmount` | numeric |  | Satış tutarı |
| `ToInventDimId` | nvarchar |  | Hedef stok boyutu |
| `ToInventTransId` | nvarchar |  | Hedef lot kimliği |
| `TransDate` | datetime |  | Hareket tarihi |
| `Voucher` | nvarchar |  | Fiş numarası |
| `Worker` | bigint |  | Çalışan |
| `Unit` | nvarchar |  | Birim |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AssetBookId` | [`AssetBookTable`](08-duran-varlik.md#assetbooktable) | BookId ile eşleşir |
| `AssetId` | [`AssetTable`](08-duran-varlik.md#assettable) | AssetId ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `InventDimId` | [`InventDim`](#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `JournalId` | [`InventJournalTable`](#inventjournaltable) | JournalId ile eşleşir |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |
| `ProjCategoryId` | [`ProjCategory`](18-proje.md#projcategory) | CategoryId ile eşleşir |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | ProjId ile eşleşir |
| `ProjLinePropertyId` | [`ProjLineProperty`](18-proje.md#projlineproperty) | LinePropertyId ile eşleşir |
| `ProjTaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `ProjTaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |
| `ToInventDimId` | [`InventDim`](#inventdim) | inventDimId ile eşleşir |

## InventJournalName

Stok günlüğü adları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BlockUserGroupId` | nvarchar |  | Bloke eden kullanıcı grubu |
| `DeletePostedLines` | int |  | Kaydedilen satırları sil |
| `Description` | nvarchar |  | Açıklama |
| `DetailSummary` | int |  | Ayrıntı veya özet |
| `JournalNameId` | nvarchar |  | Günlük adı kodu |
| `JournalType` | int |  | Günlük türü |
| `LedgerDimension` | bigint |  | Hesap ve boyut birleşimi (LedgerDimension) |
| `Reservation` | int |  | Rezervasyon yöntemi |
| `VoucherChange` | int |  | Fiş değişimi |
| `VoucherDraw` | int |  | Senet düzenleme fişi |
| `VoucherNumberSequenceTable` | bigint |  | Fiş numara serisi |
| `CountingStatusRegistrationPolicy` | int |  | Sayım durumu kayıt ilkesi |
| `WorkflowApproval` | int |  | İş akışı onayı |
| `Configuration` | nvarchar |  | Yapılandırma |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |

## InventTransferTable

Transfer emri başlığı

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ATPApplyDemandTimeFence` | int |  | ATP: geciken çıkışın sayılacağı gün kayması |
| `ATPApplySupplyTimeFence` | int |  | ATP: geciken girişin sayılacağı gün kayması |
| `ATPBackwardDemandTimeFence` | int |  | ATP: geciken çıkışların geriye dönük süresi, gün |
| `ATPBackwardSupplyTimeFence` | int |  | ATP: geciken girişlerin geriye dönük süresi, gün |
| `ATPInclPlannedOrders` | int |  | ATP hesabına planlı siparişler katılsın mı? |
| `ATPTimeFence` | int |  | Taahhüt edilebilir miktar (ATP) hesap süresi, gün |
| `AutoReservation` | int |  | Otomatik rezervasyon |
| `DeliveryDateControlType` | int |  | Teslimat tarihi denetimi |
| `DlvModeId` | nvarchar |  | Teslim şekli kodu |
| `DlvTermId` | nvarchar |  | Teslim koşulu kodu |
| `FreightSlipType` | int |  | Navlun fişi türü |
| `FreightZoneId` | nvarchar |  | Navlun bölgesi kodu |
| `FromAddressName` | nvarchar |  | Gönderen adresindeki ad |
| `FromContactPerson` | bigint |  | Gönderen ilgili kişi |
| `FromPostalAddress` | bigint |  | Gönderen posta adresi |
| `InventLocationIdFrom` | nvarchar |  | Çıkış deposu |
| `InventLocationIdTo` | nvarchar |  | Giriş yapılan depo |
| `InventLocationIdTransit` | nvarchar |  | Yoldaki mal deposu |
| `PdsOverrideFEFO` | int |  | İlk biten ilk çıkar kuralını atla |
| `Port` | nvarchar |  | Liman |
| `ReceiveDate` | datetime |  | Teslim alma tarihi |
| `RetailReplenishRefRecId` | bigint |  | Perakende ikmal kaydı |
| `RetailReplenishRefTableId` | int |  | Perakende ikmal tablosu |
| `RetailRetailStatusType` | int |  | Perakende sipariş durumu |
| `ShipDate` | datetime |  | Sevk tarihi |
| `StatProcId` | nvarchar |  | İstatistik işlem kodu |
| `ToAddressName` | nvarchar |  | Alıcı adresindeki ad |
| `ToContactPerson` | bigint |  | Alıcı ilgili kişi |
| `ToPostalAddress` | bigint |  | Alıcı posta adresi |
| `TransactionCode` | nvarchar |  | İşlem kodu |
| `TransferId` | nvarchar |  | Transfer emri numarası |
| `TransferStatus` | int |  | Transfer durumu (0 oluşturuldu, 1 sevk edildi, 2 teslim alındı) |
| `Transport` | nvarchar |  | Taşıma |
| `TransportationDocument` | bigint |  | Taşıma belgesi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DlvModeId` | [`DlvMode`](09-satis.md#dlvmode) | Code ile eşleşir |
| `DlvTermId` | [`DlvTerm`](09-satis.md#dlvterm) | Code ile eşleşir |
| `InventLocationIdFrom` | [`InventLocation`](#inventlocation) | InventLocationId ile eşleşir |
| `InventLocationIdTo` | [`InventLocation`](#inventlocation) | InventLocationId ile eşleşir |
| `InventLocationIdTransit` | [`InventLocation`](#inventlocation) | InventLocationId ile eşleşir |

## InventTransferLine

Transfer emri satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `CombinedTransferOrderLineDelivery`, `HHTHandheldUserId`, `HHTTransDate`, `HHTTransTime`, `InventTransIdScrap`, `PdsCWQtyReceiveNow`, `PdsCWQtyRemainReceive`, `PdsCWQtyRemainShip`, `PdsCWQtyShipNow`, `PdsCWQtyTransfer`, `RetailAreaId`, `RetailInfocodeIdEx2`, `RetailInformationSubcodeIdEx2`, `DimensionDefaultShipFrom`, `DimensionDefaultShipTo`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AmountValue` | numeric |  | Tutar değeri |
| `ATPApplyDemandTimeFence` | int |  | ATP: geciken çıkışın sayılacağı gün kayması |
| `ATPApplySupplyTimeFence` | int |  | ATP: geciken girişin sayılacağı gün kayması |
| `ATPBackwardDemandTimeFence` | int |  | ATP: geciken çıkışların geriye dönük süresi, gün |
| `ATPBackwardSupplyTimeFence` | int |  | ATP: geciken girişlerin geriye dönük süresi, gün |
| `ATPInclPlannedOrders` | int |  | ATP hesabına planlı siparişler katılsın mı? |
| `ATPTimeFence` | int |  | Taahhüt edilebilir miktar (ATP) hesap süresi, gün |
| `AutoReservation` | int |  | Otomatik rezervasyon |
| `DeliveryDateControlType` | int |  | Teslimat tarihi denetimi |
| `IntrastatCommodity` | bigint |  | Intrastat mal kodu kaydı |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `InventTransId` | nvarchar |  | Lot kimliği (stok hareketi bağlantısı) |
| `InventTransIdReceive` | nvarchar |  | Giriş lot kimliği |
| `InventTransIdTransitFrom` | nvarchar |  | Yoldan çıkış lot kimliği |
| `InventTransIdTransitTo` | nvarchar |  | Yola giriş lot kimliği |
| `ItemId` | nvarchar |  | Stok kodu |
| `LineNum` | numeric |  | Satır numarası |
| `OrigCountryRegionId` | nvarchar |  | Menşe ülkesi |
| `OrigCountyId` | nvarchar |  | Çıkış ilçesi |
| `OrigStateId` | nvarchar |  | Çıkış ili kodu |
| `OverDeliveryPct` | numeric |  | Fazla teslimat yüzdesi |
| `PdsCWQtyReceived` | numeric |  | Teslim alınan miktar (değişken ağırlık) |
| `PdsCWQtyScrapped` | numeric |  | Hurda miktarı (değişken ağırlık) |
| `PdsCWQtyShipped` | numeric |  | Sevk edilen miktar (değişken ağırlık) |
| `PdsOverrideFEFO` | int |  | İlk biten ilk çıkar kuralını atla |
| `Port` | nvarchar |  | Liman |
| `QtyReceived` | numeric |  | Teslim alınan miktar |
| `QtyReceiveNow` | numeric |  | Şimdi alınacak miktar |
| `QtyRemainReceive` | numeric |  | Alınması kalan miktar |
| `QtyRemainShip` | numeric |  | Sevki kalan miktar |
| `QtyScrapped` | numeric |  | Hurda miktarı |
| `QtyShipNow` | numeric |  | Şimdi sevk edilecek miktar |
| `QtyShipped` | numeric |  | Sevk edilen miktar |
| `QtyTransfer` | numeric |  | Transfer miktarı |
| `ReceiveDate` | datetime |  | Teslim alma tarihi |
| `RemainStatus` | int |  | Kalan durumu |
| `RetailReplenishRefRecId` | bigint |  | Perakende ikmal kaydı |
| `RetailReplenishRefTableId` | int |  | Perakende ikmal tablosu |
| `ShipDate` | datetime |  | Sevk tarihi |
| `StatisticalValue` | numeric |  | İstatistik değeri |
| `StatProcId` | nvarchar |  | İstatistik işlem kodu |
| `TransactionCode` | nvarchar |  | İşlem kodu |
| `TransferId` | nvarchar |  | Transfer emri numarası |
| `Transport` | nvarchar |  | Taşıma |
| `UnderDeliveryPct` | numeric |  | Eksik teslimat yüzdesi |
| `UnitId` | nvarchar |  | Birim kodu |
| `Intracode` | nvarchar |  | AB içi mal kodu |
| `NetAmount` | numeric |  | Net tutar |
| `UnitPrice` | numeric |  | Birim fiyat |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `InventDimId` | [`InventDim`](#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `OrigCountryRegionId` | [`LogisticsAddressCountryRegion`](22-kurulus-adres.md#logisticsaddresscountryregion) | CountryRegionId ile eşleşir |
| `TransferId` | [`InventTransferTable`](#inventtransfertable) | TransferId ile eşleşir |

## InventTransferJour

Transfer emrinin sevk ve kabul kayıtları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `AutoReceiveQty`, `UpdatedByWorker`, `UpdateType`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DlvModeId` | nvarchar |  | Teslim şekli kodu |
| `DlvTermId` | nvarchar |  | Teslim koşulu kodu |
| `FreightSlipType` | int |  | Navlun fişi türü |
| `FreightZoneId` | nvarchar |  | Navlun bölgesi kodu |
| `FromAddressName` | nvarchar |  | Gönderen adresindeki ad |
| `FromContactPerson` | bigint |  | Gönderen ilgili kişi |
| `FromPostalAddress` | bigint |  | Gönderen posta adresi |
| `IntrastatDispatch` | nvarchar |  | Intrastat bildirim numarası |
| `InventLocationIdFrom` | nvarchar |  | Çıkış deposu |
| `InventLocationIdTo` | nvarchar |  | Giriş yapılan depo |
| `InventLocationIdTransit` | nvarchar |  | Yoldaki mal deposu |
| `ToAddressName` | nvarchar |  | Alıcı adresindeki ad |
| `ToContactPerson` | bigint |  | Alıcı ilgili kişi |
| `ToPostalAddress` | bigint |  | Alıcı posta adresi |
| `TrackingId` | nvarchar |  | Kargo takip numarası |
| `TransDate` | datetime |  | Hareket tarihi |
| `TransferId` | nvarchar |  | Transfer emri numarası |
| `VoucherId` | nvarchar |  | Fiş kimliği |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DlvModeId` | [`DlvMode`](09-satis.md#dlvmode) | Code ile eşleşir |
| `DlvTermId` | [`DlvTerm`](09-satis.md#dlvterm) | Code ile eşleşir |
| `InventLocationIdFrom` | [`InventLocation`](#inventlocation) | InventLocationId ile eşleşir |
| `InventLocationIdTo` | [`InventLocation`](#inventlocation) | InventLocationId ile eşleşir |
| `InventLocationIdTransit` | [`InventLocation`](#inventlocation) | InventLocationId ile eşleşir |
| `TransferId` | [`InventTransferTable`](#inventtransfertable) | TransferId ile eşleşir |

## InventTransferJourLine

Sevk ve kabul kaydının satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `InventTransIdTransit`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AmountValue` | numeric |  | Tutar değeri |
| `IntrastatCommodity` | bigint |  | Intrastat mal kodu kaydı |
| `IntrastatDispatch` | nvarchar |  | Intrastat bildirim numarası |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `InventTransId` | nvarchar |  | Lot kimliği (stok hareketi bağlantısı) |
| `ItemId` | nvarchar |  | Stok kodu |
| `LineNum` | numeric |  | Satır numarası |
| `OrigCountryRegionId` | nvarchar |  | Menşe ülkesi |
| `OrigCountyId` | nvarchar |  | Çıkış ilçesi |
| `OrigStateId` | nvarchar |  | Çıkış ili kodu |
| `PdsCWQtyReceived` | numeric |  | Teslim alınan miktar (değişken ağırlık) |
| `PdsCWQtyScrapped` | numeric |  | Hurda miktarı (değişken ağırlık) |
| `PdsCWQtyShipped` | numeric |  | Sevk edilen miktar (değişken ağırlık) |
| `Port` | nvarchar |  | Liman |
| `QtyReceived` | numeric |  | Teslim alınan miktar |
| `QtyScrapped` | numeric |  | Hurda miktarı |
| `QtyShipped` | numeric |  | Sevk edilen miktar |
| `StatisticalValue` | numeric |  | İstatistik değeri |
| `StatProcId` | nvarchar |  | İstatistik işlem kodu |
| `TransactionCode` | nvarchar |  | İşlem kodu |
| `TransDate` | datetime |  | Hareket tarihi |
| `TransferId` | nvarchar |  | Transfer emri numarası |
| `Transport` | nvarchar |  | Taşıma |
| `UnitId` | nvarchar |  | Birim kodu |
| `VoucherId` | nvarchar |  | Fiş kimliği |
| `ParmId` | nvarchar |  | Kaydetme işlemi numarası |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `InventDimId` | [`InventDim`](#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `OrigCountryRegionId` | [`LogisticsAddressCountryRegion`](22-kurulus-adres.md#logisticsaddresscountryregion) | CountryRegionId ile eşleşir |
| `TransferId` | [`InventTransferTable`](#inventtransfertable) | TransferId ile eşleşir |

## InventCountGroup

Sayım grupları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `CountCode`, `CountPeriod`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CountGroupId` | nvarchar |  | Sayım grubu |
| `Name` | nvarchar |  | Ad |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## InventBlocking

Stok bloke kayıtları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `BlockingType`, `ExpectedReceiptDate`, `ExpectReceipt`, `InventTransIdIssue`, `InventTransIdReceipt`, `SkipUnreservation`, `SkipRereservation`, `OnlyUnreservePhysicalReserved`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `ItemId` | nvarchar |  | Stok kodu |
| `PdsCWQty` | numeric |  | Miktar (değişken ağırlık) |
| `Qty` | numeric |  | Miktar |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `InventDimId` | [`InventDim`](#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |

## InventQuarantineOrder

Karantina emirleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `InventDimIdQuarantine`, `PdsCWRemainQty`, `QuarantineDate`, `QuarantineId`, `RemainQty`, `QuantityThatHasSplitIntoOtherQuarantineOrders`, `PdsCWQuantityThatHasSplitIntoOtherQuarantineOrders`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `InventTransId` | nvarchar |  | Lot kimliği (stok hareketi bağlantısı) |
| `InventTransIdRef` | nvarchar |  | Bağlı lot kimliği |
| `ItemId` | nvarchar |  | Stok kodu |
| `Name` | nvarchar |  | Ad |
| `PdsCWQty` | numeric |  | Miktar (değişken ağırlık) |
| `Qty` | numeric |  | Miktar |
| `ReturnDispositionCodeId` | nvarchar |  | İade değerlendirme kodu (satır) |
| `Status` | int |  | Durum |
| `TransRefId` | nvarchar |  | Hareketin bağlı olduğu belge |
| `TransType` | int |  | Hareket türü |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `InventDimId` | [`InventDim`](#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `ReturnDispositionCodeId` | [`ReturnDispositionCode`](09-satis.md#returndispositioncode) | DispositionCodeId ile eşleşir |

## InventDimCombination

Şirkete açılmış ürün varyantları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `DistinctProductVariant`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `ItemId` | nvarchar |  | Stok kodu |
| `RetailVariantId` | nvarchar |  | Perakende varyant numarası |
| `ProductLifecycleStateId` | nvarchar |  | Ürün yaşam döngüsü durumu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `InventDimId` | [`InventDim`](#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |

## InventParameters

Stok yönetimi parametreleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `MultiSiteDefaultInventLocationId`, `AddTransact`, `AutoEndOrderPick`, `BarcodeSetupIdPick`, `BatchMergeJournalNameId`, `BOMJournalNameId`, `CloseBatchGroupId`, `CloseBatchHelpers`, `CloseBundleSize`, `CostBreakdown`, `CostPricePcsMaxValue`, `CountJournalNameId`, `DefaultUnitId`, `EnableLedgerAcctSites`, `FallbackInventLocationId`, `FiscalLIFOCalcPeriod`, `FiscalLIFODeviationPercent`, `FiscalLIFOJournalNameIdFinal`, `FiscalLIFOJournalNameIdInternal`, `FiscalLIFOWIPPeriod`, `InventAdjustCorrection`, `InventItemPriceActivationBundleSize`, `InventTransferAutoReservation`, `InventTransferOverDelivery`, `InventTransferUnderDelivery`, `LastPriceHistory`, `LockCounting`, `LossProfitJournalNameId`, `MCRUseBoxingLogic`, `MovementJournalNameId`, `MultiSiteDefaultInventSiteId`, `MultiSiteDimensionLink`, `MustCheckInventUpdateBlockedItem`, `PackingMaterialEnabled`, `PdsCWInventJournalNameId`, `PostPhysicalTax`, `ProdStandardCostVariance`, `ReserveOnOrdered`, `ShipCarrierReturnTo`, `SiteDimensionAttribute`, `StornoAdjPosting`, `TagCountingJournalNameId`, `TestHourlyRate`, `TransferJournalNameId`, `TransferOrderPickRouteStatusOnUpdate`, `UseAdjRoundingAccounts`, `UseQualityManagement`, `ProductVariantFeaturesReady`, `OwnershipChangeJournalNameId`, `ProductVariantSpecificOrderSettings`, `AllowEmptyAttributeValues`, `MassUnitSymbol`, `LengthUnitSymbol`, `VolumeUnitSymbol`, `CostMovingAverageFallbackSequence`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DoPrintTransportationDocument` | int |  | Taşıma belgesi yazdır |
| `Key` | int |  | Anahtar |
| `MandatoryItemTaxGroup` | int |  | Stok vergi grubu zorunlu |
| `PdsOverrideFEFO` | int |  | İlk biten ilk çıkar kuralını atla |
| `PdsUpdateInvBatchAttributes` | int |  | Stok partisi niteliklerini güncelle |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## InventValueReport

Stok değer raporu tanımları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `CalcAvgUnitCost`, `COGSLedgerDimension`, `DefaultDateInterval`, `DeferredCOGSLedgerDimension`, `DetailLevel`, `DimensionFocus`, `IncludeBeginningBalance`, `IncludeNotPostedValue`, `InventoryLedgerDimension`, `PrintLedgerValue`, `PrintTotalQtyValue`, `ReportId`, `SelectDateRange`, `SummarizePhysFinValues`, `ViewCOGS`, `ViewDeferredCOGS`, `ViewDirectOutsourcing`, `ViewIndirect`, `ViewInventory`, `ViewLabor`, `ViewMaterial`, `ViewProfitLoss`, `ViewResourceGroup`, `ViewResourceGroupTotal`, `ViewResourceId`, `ViewResourceIdTotal`, `ViewWIP`, `WIPLedgerDimension`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Name` | nvarchar |  | Ad |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## InventFiscalLIFOGroup

Mali LIFO grupları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `Individual`, `NormalValue`, `ValueCalc`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GroupId` | nvarchar |  | Grup kodu |
| `Name` | nvarchar |  | Ad |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## PdsBatchAttrib

Parti nitelikleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `PdsBatchAttribMax`, `PdsBatchAttribMin`, `PdsBatchAttribMultiple`, `PdsBatchAttribTarget`, `PdsBatchAttribToleranceAction`, `PdsBatchAttribType`, `PdsMandatory`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `PdsBatchAttribId` | nvarchar |  | Parti niteliği |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## PdsBatchAttributes

Partilere atanan nitelikler

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `PdsBatchAttribQualityOrderId`, `PdsBatchAttribValue`, `PDSInherited`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `InventBatchId` | nvarchar |  | Parti numarası |
| `ItemId` | nvarchar |  | Stok kodu |
| `PdsBatchAttribId` | nvarchar |  | Parti niteliği |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `InventBatchId` | [`InventBatch`](#inventbatch) | inventBatchId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |

## PdsDispositionMaster

Parti kullanım durumu kodları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `PdsNettable`, `PdsProdBlockPick`, `PdsProdBlockProductionPickingJournal`, `PdsProdBlockReserve`, `PdsSalesBlockPick`, `PdsSalesBlockReserve`, `PdsSalesBlockShip`, `PdsTransBlockPick`, `PdsTransBlockReserve`, `PdsTransBlockShip`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `DispositionCode` | nvarchar |  | İade değerlendirme kodu |
| `Status` | int |  | Durum |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## CustVendTransportCalendarSetup

Taşıma takvimi ayarları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `Calendar`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DlvMode` | nvarchar |  | Teslim şekli |
| `InventLocation` | nvarchar |  | Depo kaydı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DlvMode` | [`DlvMode`](09-satis.md#dlvmode) | Code ile eşleşir |

## InventNonConformanceTable

Uygunsuzluk kayıtları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `InventNonConformanceApproval`, `InventTestInfoStat`, `InventTestInfoStatRef`, `InventTestProblemTypeId`, `InventTestQuarantineType`, `PdsCWTestDefectQty`, `QuarantineZoneId`, `Rush`, `TestResponsibleWorker`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Closed` | int |  | Kapalı |
| `CustAccount` | nvarchar |  | Müşteri hesabı |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `InventNonConformanceID` | nvarchar |  | Uygunsuzluk numarası |
| `InventNonConformanceType` | int |  | Uygunsuzluk türü |
| `InventRefId` | nvarchar |  | Referans belge numarası |
| `InventTransIdRef` | nvarchar |  | Bağlı lot kimliği |
| `InventTransType` | int |  | Stok hareketi türü |
| `ItemId` | nvarchar |  | Stok kodu |
| `NonConformanceDate` | datetime |  | Uygunsuzluk tarihi |
| `TestDefectQty` | numeric |  | Kusurlu miktar |
| `UnitId` | nvarchar |  | Birim kodu |
| `VendAccount` | nvarchar |  | Satıcı hesabı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CustAccount` | [`CustTable`](04-musteri.md#custtable) | AccountNum ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `InventDimId` | [`InventDim`](#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `VendAccount` | [`VendTable`](05-satici.md#vendtable) | AccountNum ile eşleşir |

## InventQualityOrderTable

Kalite emri başlığı

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `BlockingQty`, `CompleteBlocking`, `PdsCWBlockingQty`, `RouteOprId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AcceptableQualityLevel` | numeric |  | Kabul edilebilir kalite düzeyi |
| `AccountRelation` | nvarchar |  | İlişkili hesap veya grup |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `FailedInventStatusId` | nvarchar |  | Başarısız testteki stok durumu |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `InventRefId` | nvarchar |  | Referans belge numarası |
| `InventRefTransId` | nvarchar |  | Referans lot kimliği |
| `InventTransId` | nvarchar |  | Lot kimliği (stok hareketi bağlantısı) |
| `ItemId` | nvarchar |  | Stok kodu |
| `ItemName` | nvarchar |  | Stok adı |
| `ItemSamplingId` | nvarchar |  | Numune alma tanımı |
| `OprNum` | int |  | Operasyon numarası |
| `OrderStatus` | int |  | Kalite emrinin durumu |
| `PassedInventStatusId` | nvarchar |  | Başarılı testteki stok durumu |
| `PdsCWQty` | numeric |  | Miktar (değişken ağırlık) |
| `PdsFailedQualityDispositionCode` | nvarchar |  | Kalitesiz parti durumu kodu |
| `PdsPassQualityDispositionCode` | nvarchar |  | Kaliteli parti durumu kodu |
| `PdsUpdateBatchDisp` | int |  | Parti durumunu güncelle |
| `PdsUpdateInvBatchAttributes` | int |  | Stok partisi niteliklerini güncelle |
| `Qty` | numeric |  | Miktar |
| `QualityOrderId` | nvarchar |  | Kalite emri |
| `QuarantineOnFailure` | int |  | Test kalınca karantinaya al |
| `ReferenceType` | int |  | Kaynak belge türü |
| `RouteId` | nvarchar |  | Rota |
| `TestDestructive` | int |  | Tahribatlı test |
| `TestGroupId` | nvarchar |  | Test grubu |
| `UpdateInventStatus` | int |  | Stok durumunu güncelle |
| `ValidatedByWorker` | bigint |  | Doğrulayan çalışan |
| `ValidatedDateTime` | datetime |  | Doğrulanma zamanı |
| `WrkCtrId` | nvarchar |  | Kaynak (makine veya işçilik) |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `InventDimId` | [`InventDim`](#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `RouteId` | [`RouteTable`](16-uretim.md#routetable) | RouteId ile eşleşir |
| `WrkCtrId` | [`WrkCtrTable`](16-uretim.md#wrkctrtable) | WrkCtrId ile eşleşir |

## InventQualityOrderLine

Kalite emrinin testleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `CertificateOfAnalysisReport`, `PdsAttribValue`, `PdsBatchAttribOverride`, `PdsOrderLineResult`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AcceptableQualityLevel` | numeric |  | Kabul edilebilir kalite düzeyi |
| `ActionOnFailure` | int |  | Hata olursa yapılacak işlem |
| `IncludeResults` | int |  | Sonuçları dahil et |
| `LowerLimit` | numeric |  | Alt sınır |
| `LowerTolerance` | numeric |  | Alt tolerans |
| `PdsBatchAttribId` | nvarchar |  | Parti niteliği |
| `PdsCWTestResultQuantity` | numeric |  | Test sonucu miktarı (değişken ağırlık) |
| `PdsUpdateBatchAttributes` | int |  | Parti niteliklerini güncelle |
| `QualityOrderId` | nvarchar |  | Kalite emri |
| `StandardValue` | numeric |  | Standart değer |
| `TestId` | nvarchar |  | Test |
| `TestInstrumentId` | nvarchar |  | Test aracı |
| `TestResult` | int |  | Test sonucu |
| `TestSequence` | int |  | Test sırası |
| `TestUnitId` | nvarchar |  | Test birimi |
| `UpperLimit` | numeric |  | Üst sınır |
| `UpperTolerance` | numeric |  | Üst tolerans |
| `VariableId` | nvarchar |  | Değişken |
| `VariableOutcomeIdStandard` | nvarchar |  | Standart sonuç |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `QualityOrderId` | [`InventQualityOrderTable`](#inventqualityordertable) | QualityOrderId ile eşleşir |

## InventQualityOrderLineResults

Kalite testlerinin sonuçları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `TestResultValueOutcome`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `IncludeResults` | int |  | Sonuçları dahil et |
| `LineNum` | numeric |  | Satır numarası |
| `PdsCWTestResultQuantity` | numeric |  | Test sonucu miktarı (değişken ağırlık) |
| `QualityOrderId` | nvarchar |  | Kalite emri |
| `TestId` | nvarchar |  | Test |
| `TestResult` | int |  | Test sonucu |
| `TestResultQuantity` | numeric |  | Test sonucu miktarı |
| `TestResultValueReal` | numeric |  | Test sonucu değeri |
| `TestSequence` | int |  | Test sırası |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `QualityOrderId` | [`InventQualityOrderTable`](#inventqualityordertable) | QualityOrderId ile eşleşir |

## InventTestTable

Kalite testleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `TestId` | nvarchar |  | Test |
| `TestInstrumentId` | nvarchar |  | Test aracı |
| `TestType` | int |  | Test türü |
| `TestUnitId` | nvarchar |  | Test birimi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## InventTestGroup

Kalite test grupları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AcceptableQualityLevel` | numeric |  | Kabul edilebilir kalite düzeyi |
| `Description` | nvarchar |  | Açıklama |
| `FailedInventStatusId` | nvarchar |  | Başarısız testteki stok durumu |
| `ItemSamplingId` | nvarchar |  | Numune alma tanımı |
| `PassedInventStatusId` | nvarchar |  | Başarılı testteki stok durumu |
| `PdsFailedQualityDispositionCode` | nvarchar |  | Kalitesiz parti durumu kodu |
| `PdsPassQualityDispositionCode` | nvarchar |  | Kaliteli parti durumu kodu |
| `PdsUpdateBatchAttributes` | int |  | Parti niteliklerini güncelle |
| `PdsUpdateBatchDisp` | int |  | Parti durumunu güncelle |
| `TestDestructive` | int |  | Tahribatlı test |
| `TestGroupId` | nvarchar |  | Test grubu |
| `UpdateInventStatus` | int |  | Stok durumunu güncelle |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## InventTestGroupMember

Test grubundaki testler

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `CertificateOfAnalysis`, `PdsTestResultValueDerivation`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AcceptableQualityLevel` | numeric |  | Kabul edilebilir kalite düzeyi |
| `ActionOnFailure` | int |  | Hata olursa yapılacak işlem |
| `LowerLimit` | numeric |  | Alt sınır |
| `LowerTolerance` | numeric |  | Alt tolerans |
| `PdsBatchAttribId` | nvarchar |  | Parti niteliği |
| `PdsUpdateBatchAttributes` | int |  | Parti niteliklerini güncelle |
| `StandardValue` | numeric |  | Standart değer |
| `TestGroupId` | nvarchar |  | Test grubu |
| `TestId` | nvarchar |  | Test |
| `TestInstrumentId` | nvarchar |  | Test aracı |
| `TestSequence` | int |  | Test sırası |
| `TestUnitId` | nvarchar |  | Test birimi |
| `UpperLimit` | numeric |  | Üst sınır |
| `UpperTolerance` | numeric |  | Üst tolerans |
| `ValidFromDateTime` | datetime |  | Geçerlilik başlangıç zamanı |
| `ValidToDateTime` | datetime |  | Geçerlilik bitiş saati |
| `VariableId` | nvarchar |  | Değişken |
| `VariableOutcomeIdStandard` | nvarchar |  | Standart sonuç |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## InventTestAssociationTable

Kalite ilişkileri (hangi belgede test açılacağı)

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `BlockProcess`, `showInfoOnCreate`, `TestExecution`, `WrkCtrCode`, `WrkCtrRelation`, `AssociationCreationSequenceNumber`, `ApplicableWarehouseType`, `QualityProcessingPolicy`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AcceptableQualityLevel` | numeric |  | Kabul edilebilir kalite düzeyi |
| `AccountCode` | int |  | Cari veya hesap kapsamı (tek, grup, hepsi) |
| `AccountRelation` | nvarchar |  | İlişkili hesap veya grup |
| `DocumentType` | int |  | Belge türü |
| `InventSiteId` | nvarchar |  | Site (tesis) |
| `ItemCode` | int |  | Stok kapsamı (tek, grup, hepsi) |
| `ItemRelation` | nvarchar |  | Stok ilişkisi (stok veya grup) |
| `ItemSamplingId` | nvarchar |  | Numune alma tanımı |
| `OrderType` | int |  | Sipariş türü |
| `QuarantineOnFailure` | int |  | Test kalınca karantinaya al |
| `TestGroupId` | nvarchar |  | Test grubu |
| `ValidFromDateTime` | datetime |  | Geçerlilik başlangıç zamanı |
| `ValidToDateTime` | datetime |  | Geçerlilik bitiş saati |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `InventSiteId` | [`InventSite`](#inventsite) | SiteId ile eşleşir |

## InventTestCorrection

Düzeltme kayıtları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `CorrectionCompleted`, `CorrectionCompletedDateTime`, `CorrectionResponsibleWorker`, `DiagnosticTypeId`, `PlannedDate`, `RequestedDate`, `ShortTermCorrection`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `InventNonConformanceID` | nvarchar |  | Uygunsuzluk numarası |
| `Priority` | int |  | Öncelik |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

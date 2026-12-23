# Depo Yönetimi Modülü

[← Ana sayfa](../README.md) · 47 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`WMSLocation`](#wmslocation) | Depo konumları (raf) | 29 |
| [`WMSAisle`](#wmsaisle) | Koridorlar | 6 |
| [`WMSOrder`](#wmsorder) | Çıkış emirleri | 21 |
| [`WMSOrderTrans`](#wmsordertrans) | Çıkış emrinin toplama satırları | 24 |
| [`WMSPickingRoute`](#wmspickingroute) | Toplama rotaları | 24 |
| [`WMSShipment`](#wmsshipment) | Eski depo yapısındaki sevkiyatlar | 8 |
| [`WMSJournalTable`](#wmsjournaltable) | Varış günlüğü başlığı | 25 |
| [`WMSJournalTrans`](#wmsjournaltrans) | Varış günlüğü satırları | 17 |
| [`WHSLoadTable`](#whsloadtable) | Yük başlığı | 36 |
| [`WHSLoadLine`](#whsloadline) | Yük satırları | 19 |
| [`WHSShipmentTable`](#whsshipmenttable) | Sevkiyatlar | 31 |
| [`WHSWaveTable`](#whswavetable) | Dalgalar | 11 |
| [`WHSWaveLine`](#whswaveline) | Dalga satırları | 7 |
| [`WHSWaveTemplateTable`](#whswavetemplatetable) | Dalga şablonları | 6 |
| [`WHSWorkTable`](#whsworktable) | Depo işi başlığı | 43 |
| [`WHSWorkLine`](#whsworkline) | Depo işinin satırları | 43 |
| [`WHSWorkClassTable`](#whsworkclasstable) | İş sınıfları | 5 |
| [`WHSWorkUser`](#whsworkuser) | Mobil cihaz kullanıcıları | 7 |
| [`WHSWorkTemplateTable`](#whsworktemplatetable) | İş şablonları | 11 |
| [`WHSWorkInventTrans`](#whsworkinventtrans) | Depo işinin stok hareketleri | 13 |
| [`WHSWorker`](#whsworker) | Depo çalışanları | 4 |
| [`WHSLicensePlate`](#whslicenseplate) | Taşıma birimleri (palet plakası) | 6 |
| [`WHSContainerTable`](#whscontainertable) | Koliler | 13 |
| [`WHSContainerLine`](#whscontainerline) | Koli içeriği | 9 |
| [`WHSContainerType`](#whscontainertype) | Koli türleri | 11 |
| [`WHSLocationProfile`](#whslocationprofile) | Konum profilleri | 12 |
| [`WHSLocationType`](#whslocationtype) | Konum türleri | 4 |
| [`WHSZone`](#whszone) | Bölgeler | 4 |
| [`WHSZoneGroup`](#whszonegroup) | Bölge grupları | 3 |
| [`WHSLocDirTable`](#whslocdirtable) | Konum yönergeleri | 11 |
| [`WHSLocDirLine`](#whslocdirline) | Konum yönergesinin satırları | 6 |
| [`WHSLocDirAction`](#whslocdiraction) | Konum yönergesinin işlemleri | 7 |
| [`WHSReplenishmentTemplate`](#whsreplenishmenttemplate) | İkmal şablonları | 5 |
| [`WHSReservationHierarchy`](#whsreservationhierarchy) | Rezervasyon hiyerarşileri | 3 |
| [`WHSInventReserve`](#whsinventreserve) | Hiyerarşi düzeyinde stok rezervasyonu | 32 |
| [`WHSInventTable`](#whsinventtable) | Stokun depo yönetimi ayarları | 4 |
| [`WHSUOMSeqGroupTable`](#whsuomseqgrouptable) | Birim sıra grupları | 3 |
| [`WHSUOMSeqGroupLine`](#whsuomseqgroupline) | Birim sıra grubunun satırları | 6 |
| [`WHSRFMenuItemTable`](#whsrfmenuitemtable) | Mobil cihaz menü öğeleri | 6 |
| [`WHSASNItem`](#whsasnitem) | Ön sevk bildirimi (ASN) satırları | 16 |
| [`WHSParameters`](#whsparameters) | Depo yönetimi parametreleri | 7 |
| [`TMSCarrier`](#tmscarrier) | Nakliye firmaları | 8 |
| [`TMSCarrierService`](#tmscarrierservice) | Nakliyecinin hizmetleri | 9 |
| [`TMSRouteTable`](#tmsroutetable) | Nakliye rotaları | 14 |
| [`TMSRouteSegment`](#tmsroutesegment) | Rota bölümleri | 24 |
| [`TMSFreightBillDetail`](#tmsfreightbilldetail) | Navlun faturası ayrıntıları | 34 |
| [`TMSAppointment`](#tmsappointment) | Rampa randevuları | 12 |

## WMSLocation

Depo konumları (raf)

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `MCRReservationPriority`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `absoluteHeight` | numeric |  | Yerden yükseklik |
| `aisleId` | nvarchar |  | Koridor |
| `checkText` | nvarchar |  | Yer denetim metni |
| `depth` | numeric |  | Derinlik |
| `height` | numeric |  | Yükseklik |
| `inputBlockingCauseId` | nvarchar |  | Girişe kapatma nedeni |
| `inputLocation` | nvarchar |  | Giriş yeri |
| `inventLocationId` | nvarchar |  | Depo |
| `LastCountedUTCDateTime` | datetime |  | Son sayım zamanı |
| `level` | int |  | Düzey |
| `locationType` | int |  | Konum türü (toplama, dökme, rampa) |
| `LocProfileId` | nvarchar |  | Konum profili |
| `manualName` | int |  | Yer adı elle mi verildi? |
| `manualSortCode` | int |  | Sıra kodu elle mi verildi? |
| `maxVolume` | numeric |  | En yüksek hacim |
| `maxWeight` | numeric |  | En yüksek ağırlık |
| `outputBlockingCauseId` | nvarchar |  | Çıkışa kapatma nedeni |
| `position` | int |  | Pozisyon |
| `rack` | int |  | Raf |
| `sortCode` | int |  | Banka sıralama kodu |
| `volume` | numeric |  | Hacim |
| `width` | numeric |  | Genişlik |
| `wMSLocationId` | nvarchar |  | Depo konumu |
| `ZoneId` | nvarchar |  | Depo bölgesi |
| `AdditionalZone1` | nvarchar |  | Ek bölge 1 |
| `AdditionalZone2` | nvarchar |  | Ek bölge 2 |
| `AdditionalZone3` | nvarchar |  | Ek bölge 3 |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `inventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | InventLocationId ile eşleşir |

## WMSAisle

Koridorlar

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `aisleNo`, `sortDescending`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `aisleId` | nvarchar |  | Koridor |
| `inventLocationId` | nvarchar |  | Depo |
| `name` | nvarchar |  | Ad |
| `sortCode` | int |  | Banka sıralama kodu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `inventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | InventLocationId ile eşleşir |

## WMSOrder

Çıkış emirleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `PdsCWQtyNoShipment`, `PdsCWQtyRequested`, `qtyNoShipment`, `qtyRequested`, `shipmentGroupingRefId`, `shipmentGroupingTransType`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `customer` | nvarchar |  | Müşteri |
| `DeliveryPostalAddress` | bigint |  | Teslimat posta adresi |
| `dlvDate` | datetime |  | Teslim tarihi |
| `dlvMode` | nvarchar |  | Teslim şekli |
| `dlvTerm` | nvarchar |  | Teslim koşulu |
| `FreightSlipType` | int |  | Navlun fişi türü |
| `freightZone` | nvarchar |  | Navlun bölgesi |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `inventTransId` | nvarchar |  | Lot kimliği (stok hareketi bağlantısı) |
| `inventTransRefId` | nvarchar |  | Referans stok hareketi |
| `inventTransType` | int |  | Stok hareketi türü |
| `itemId` | nvarchar |  | Stok kodu |
| `orderId` | nvarchar |  | Sipariş kimliği |
| `PdsCWQty` | numeric |  | Miktar (değişken ağırlık) |
| `postTransfer` | int |  | Aktarımı kaydet |
| `qty` | numeric |  | Miktar |
| `status` | int |  | Durum |
| `toInventDimId` | nvarchar |  | Hedef stok boyutu |
| `type` | int |  | Tür |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | RecId ile eşleşir |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `toInventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |

## WMSOrderTrans

Çıkış emrinin toplama satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `expeditionTime`, `isReserved`, `itemSortCode`, `PdsCWZeroCWLine`, `preReserved`, `shipmentIdOriginal`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `customer` | nvarchar |  | Müşteri |
| `DeliveryPostalAddress` | bigint |  | Teslimat posta adresi |
| `dlvDate` | datetime |  | Teslim tarihi |
| `expectedExpeditionTime` | int |  | Beklenen sevk zamanı |
| `expeditionStatus` | int |  | Sevk durumu |
| `inventDimFixed` | int |  | Sabit stok boyutları |
| `inventDimId` | nvarchar |  | Stok boyutu kimliği |
| `inventTransId` | nvarchar |  | Lot kimliği (stok hareketi bağlantısı) |
| `inventTransRefId` | nvarchar |  | Referans stok hareketi |
| `inventTransType` | int |  | Stok hareketi türü |
| `itemId` | nvarchar |  | Stok kodu |
| `operatorWorker` | bigint |  | Operatör |
| `orderId` | nvarchar |  | Sipariş kimliği |
| `orderType` | int |  | Sipariş türü |
| `PdsCWQty` | numeric |  | Miktar (değişken ağırlık) |
| `postTransfer` | int |  | Aktarımı kaydet |
| `qty` | numeric |  | Miktar |
| `routeId` | nvarchar |  | Rota |
| `shipmentId` | nvarchar |  | Sevkiyat numarası |
| `sortCode` | int |  | Banka sıralama kodu |
| `toInventDimId` | nvarchar |  | Hedef stok boyutu |
| `volume` | numeric |  | Hacim |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | RecId ile eşleşir |
| `inventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `toInventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |

## WMSPickingRoute

Toplama rotaları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ActivationDateTime`, `autoDecreaseQty`, `MCRPickingWaveRef`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `customer` | nvarchar |  | Müşteri |
| `DeliveryName` | nvarchar |  | Teslimat adı |
| `DeliveryPostalAddress` | bigint |  | Teslimat posta adresi |
| `DlvDate` | datetime |  | Teslim tarihi |
| `DlvModeId` | nvarchar |  | Teslim şekli kodu |
| `DlvTermId` | nvarchar |  | Teslim koşulu kodu |
| `endDateTime` | datetime |  | Bitiş tarihi ve saati |
| `expectedExpeditionTime` | int |  | Beklenen sevk zamanı |
| `expeditionStatus` | int |  | Sevk durumu |
| `InterCompanyPosted` | int |  | Şirketler arası kayıt yapıldı |
| `inventLocationId` | nvarchar |  | Depo |
| `MCRPackingBoxName` | nvarchar |  | Paket kutusu adı |
| `operatorWorker` | bigint |  | Operatör |
| `ParmId` | nvarchar |  | Kaydetme işlemi numarası |
| `pickingRouteID` | nvarchar |  | Toplama rotası |
| `PrintMgmtSiteId` | nvarchar |  | Baskı yönetimi sitesi |
| `priority` | int |  | Öncelik |
| `shipmentId` | nvarchar |  | Sevkiyat numarası |
| `shipmentType` | int |  | Sevkiyat türü |
| `startDateTime` | datetime |  | Başlangıç tarihi ve saati |
| `transRefId` | nvarchar |  | Hareketin bağlı olduğu belge |
| `transType` | int |  | Hareket türü |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | RecId ile eşleşir |
| `DlvModeId` | [`DlvMode`](09-satis.md#dlvmode) | Code ile eşleşir |
| `DlvTermId` | [`DlvTerm`](09-satis.md#dlvterm) | Code ile eşleşir |
| `inventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | InventLocationId ile eşleşir |

## WMSShipment

Eski depo yapısındaki sevkiyatlar

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `autoAddStop`, `isShipmentMultiSiteActivated`, `outputPort`, `packedQuery`, `packingType`, `pickExpeditionStatus`, `RequestedShipDate`, `requireAllReserved`, `shippingDateTime`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `inventLocationId` | nvarchar |  | Depo |
| `InventSiteId` | nvarchar |  | Site (tesis) |
| `name` | nvarchar |  | Ad |
| `shipmentId` | nvarchar |  | Sevkiyat numarası |
| `shipmentType` | int |  | Sevkiyat türü |
| `status` | int |  | Durum |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `inventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | InventLocationId ile eşleşir |
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | SiteId ile eşleşir |

## WMSJournalTable

Varış günlüğü başlığı

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `packingSlip`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `blockUserGroupId` | nvarchar |  | Bloke eden kullanıcı grubu |
| `blockUserId` | nvarchar |  | Bloke eden kullanıcı |
| `checkPickingLocation` | int |  | Toplama konumunu denetle |
| `createQuarantineOrder` | int |  | Karantina emri oluştur |
| `deletePostedLines` | int |  | Kaydedilen satırları sil |
| `description` | nvarchar |  | Açıklama |
| `inventDimId` | nvarchar |  | Stok boyutu kimliği |
| `inventTransRefId` | nvarchar |  | Referans stok hareketi |
| `inventTransType` | int |  | Stok hareketi türü |
| `journalId` | nvarchar |  | Günlük |
| `journalIdOriginal` | nvarchar |  | İlk günlük |
| `journalNameId` | nvarchar |  | Günlük adı kodu |
| `journalType` | int |  | Günlük türü |
| `numOfLines` | int |  | Satır sayısı |
| `posted` | int |  | Kaydedildi |
| `postedDateTime` | datetime |  | Kaydetme zamanı |
| `postedUserId` | nvarchar |  | Kaydeden kullanıcı |
| `ReturnDispositionCodeId` | nvarchar |  | İade değerlendirme kodu (satır) |
| `ReturnItemNum` | nvarchar |  | İade numarası (RMA) |
| `sessionId` | int |  | Oturum |
| `sessionLoginDateTime` | datetime |  | Oturum açma zamanı |
| `systemBlocked` | int |  | Sistem engelledi |
| `vendAccount` | nvarchar |  | Satıcı hesabı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `inventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ReturnDispositionCodeId` | [`ReturnDispositionCode`](09-satis.md#returndispositioncode) | DispositionCodeId ile eşleşir |

## WMSJournalTrans

Varış günlüğü satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `isReturnOrder`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `checkPickingLocation` | int |  | Toplama konumunu denetle |
| `createQuarantineOrder` | int |  | Karantina emri oluştur |
| `inventDimId` | nvarchar |  | Stok boyutu kimliği |
| `inventTransId` | nvarchar |  | Lot kimliği (stok hareketi bağlantısı) |
| `inventTransRefId` | nvarchar |  | Referans stok hareketi |
| `inventTransType` | int |  | Stok hareketi türü |
| `itemId` | nvarchar |  | Stok kodu |
| `journalId` | nvarchar |  | Günlük |
| `lineNum` | numeric |  | Satır numarası |
| `PdsCWQty` | numeric |  | Miktar (değişken ağırlık) |
| `qty` | numeric |  | Miktar |
| `ReturnDispositionCodeId` | nvarchar |  | İade değerlendirme kodu (satır) |
| `ReturnItemNum` | nvarchar |  | İade numarası (RMA) |
| `transDate` | datetime |  | Hareket tarihi |
| `vendAccount` | nvarchar |  | Satıcı hesabı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `inventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ReturnDispositionCodeId` | [`ReturnDispositionCode`](09-satis.md#returndispositioncode) | DispositionCodeId ile eşleşir |

## WHSLoadTable

Yük başlığı

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ActualGrossWeight`, `ActualNetWeight`, `ActualTareWeight`, `CarNumber`, `CustVendRef`, `CutOffUTCDateTime`, `ETA`, `ETD`, `FinalDestination`, `HouseBill`, `InspectionSeal`, `LastUpdateUTCDateTime`, `LateShipReasonCode`, `LoadArrivalUTCDateTime`, `LoadDepth`, `Loader`, `LoadFloorStack`, `LoadHeight`, `LoadPaysFreight`, `LoadReferenceNum`, `LoadTipVolume`, `LoadTipWeight`, `LoadUserDef1`, `LoadUserDef2`, `LoadUserDef3`, `LoadWidth`, `MaxFreightPieces`, `RequiredSailUTCDateTime`, `SealNum`, `SystemTareWeight`, `TransportationTemplateId`, `PackingSlipType`, `ActualVolume`, `LoadingStrategy`, `AllowLoadSplitShipConfirm`, `LoadBuildTemplateName`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CarrierCode` | nvarchar |  | Taşıyıcı kodu |
| `OriginHubCode` | nvarchar |  | Çıkış merkezi kodu |
| `AccountNum` | nvarchar |  | Hesap numarası (cari veya hesap kodu) |
| `BillOfLadingId` | nvarchar |  | Konşimento numarası |
| `BookingNum` | nvarchar |  | Rezervasyon numarası |
| `BrokerCode` | nvarchar |  | Komisyoncu kodu |
| `CarrierGroupCode` | nvarchar |  | Taşıyıcı grubu |
| `CarrierServiceCode` | nvarchar |  | Taşıyıcı hizmeti |
| `DestinationHubCode` | nvarchar |  | Varış merkezi kodu |
| `DestinationName` | nvarchar |  | Varış yeri adı |
| `DestinationPostalAddress` | bigint |  | Varış posta adresi |
| `Invalid` | int |  | Geçersiz |
| `InventLocationId` | nvarchar |  | Depo |
| `InventSiteId` | nvarchar |  | Site (tesis) |
| `LoadDirection` | int |  | Yükleme yönü |
| `LoadId` | nvarchar |  | Yük numarası |
| `LoadNetWeight` | numeric |  | Yükün net ağırlığı |
| `LoadSchedShipUTCDateTime` | datetime |  | Planlanan sevk zamanı |
| `LoadShipConfirmUTCDateTime` | datetime |  | Sevk onay zamanı |
| `LoadStatus` | int |  | Yük durumu |
| `LoadTemplateId` | nvarchar |  | Yük şablonu |
| `LoadWeight` | numeric |  | Yük ağırlığı |
| `ModeCode` | nvarchar |  | Taşıma şekli kodu |
| `OrderNum` | nvarchar |  | Sipariş numarası |
| `OriginName` | nvarchar |  | Çıkış yeri adı |
| `OriginPostalAddress` | bigint |  | Çıkış posta adresi |
| `ProNum` | nvarchar |  | Taşıyıcı takip numarası |
| `RouteCode` | nvarchar |  | Rota kodu |
| `SailUTCDateTime` | datetime |  | Yola çıkış zamanı (UTC) |
| `TractorNumber` | nvarchar |  | Çekici plakası |
| `TrailerNumber` | nvarchar |  | Dorse plakası |
| `VesselName` | nvarchar |  | Gemi adı |
| `VoyageNum` | nvarchar |  | Sefer numarası |
| `CredManInCreditControl` | int |  | Kredi kontrolünde bekliyor mu? |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CarrierCode` | [`TMSCarrier`](#tmscarrier) | CarrierCode ile eşleşir |
| `InventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | InventLocationId ile eşleşir |
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | SiteId ile eşleşir |

## WHSLoadLine

Yük satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `LoadClosedUTCDateTime`, `LoadInProcessUTCDateTime`, `LoadOpenUTCDateTime`, `LoadReadyToShipUTCDateTime`, `PackingQty`, `ParentInventTransType`, `ParentOrderNum`, `QtyLeftToStructure`, `ReleaseToWarehouseId`, `TransportRequest`, `PickedWeight`, `CrossDockEvaluatedQuantity`, `CrossDockQuantity`, `CrossDockReservedPhysical`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Invalid` | int |  | Geçersiz |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `InventQty` | numeric |  | Stok miktarı |
| `InventTransId` | nvarchar |  | Lot kimliği (stok hareketi bağlantısı) |
| `InventTransType` | int |  | Stok hareketi türü |
| `ItemId` | nvarchar |  | Stok kodu |
| `LoadDirection` | int |  | Yükleme yönü |
| `LoadId` | nvarchar |  | Yük numarası |
| `OrderNum` | nvarchar |  | Sipariş numarası |
| `OverDeliveryPct` | numeric |  | Fazla teslimat yüzdesi |
| `PickedQty` | numeric |  | Toplanan miktar |
| `Qty` | numeric |  | Miktar |
| `ShipmentId` | nvarchar |  | Sevkiyat numarası |
| `UnderDeliveryPct` | numeric |  | Eksik teslimat yüzdesi |
| `UOM` | nvarchar |  | Ölçü birimi kodu |
| `WorkCreatedQty` | numeric |  | İşin oluşturulan miktarı |
| `ShipConsolidationPolicy` | bigint |  | Sevkiyat birleştirme ilkesi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `LoadId` | [`WHSLoadTable`](#whsloadtable) | LoadId ile eşleşir |
| `ShipmentId` | [`WHSShipmentTable`](#whsshipmenttable) | ShipmentId ile eşleşir |

## WHSShipmentTable

Sevkiyatlar

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `CountryRegionISOCode`, `CustomerReq`, `DropOffUTCDateTime`, `FreightTermCode`, `ShipmentArrivalUTCDateTime`, `StopNum`, `ManifestedWeight`, `ManifestedWeightUOM`, `WaveLabelsPrintedDateTime`, `WaveLabelsPrintedBy`, `WaveLabelsPrinted`, `HMIMMultimodalDGId`, `HMIMCarrOfMerchByRoadId`, `HMIMAirWaybillNum`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CarrierCode` | nvarchar |  | Taşıyıcı kodu |
| `AccountNum` | nvarchar |  | Hesap numarası (cari veya hesap kodu) |
| `Address` | nvarchar |  | Adres |
| `BillOfLadingId` | nvarchar |  | Konşimento numarası |
| `BrokerCode` | nvarchar |  | Komisyoncu kodu |
| `CarrierGroupCode` | nvarchar |  | Taşıyıcı grubu |
| `CarrierServiceCode` | nvarchar |  | Taşıyıcı hizmeti |
| `CustomerRef` | nvarchar |  | Müşteri referansı |
| `DeliveryName` | nvarchar |  | Teslimat adı |
| `DeliveryPostalAddress` | bigint |  | Teslimat posta adresi |
| `DlvTermId` | nvarchar |  | Teslim koşulu kodu |
| `InventLocationId` | nvarchar |  | Depo |
| `InventSiteId` | nvarchar |  | Site (tesis) |
| `LoadDirection` | int |  | Yükleme yönü |
| `LoadId` | nvarchar |  | Yük numarası |
| `ModeCode` | nvarchar |  | Taşıma şekli kodu |
| `OrderNum` | nvarchar |  | Sipariş numarası |
| `ProNum` | nvarchar |  | Taşıyıcı takip numarası |
| `Reference` | nvarchar |  | Referans |
| `RouteCode` | nvarchar |  | Rota kodu |
| `SCAC` | nvarchar |  | Taşıyıcı alfa kodu (ABD) |
| `ShipCarrierAccount` | nvarchar |  | Taşıyıcıdaki hesap |
| `ShipConfirmUTCDateTime` | datetime |  | Sevkiyat onay zamanı |
| `ShipmentId` | nvarchar |  | Sevkiyat numarası |
| `ShipmentStatus` | int |  | Sevkiyat durumu |
| `WaveId` | nvarchar |  | Dalga numarası |
| `WayBill` | nvarchar |  | Taşıma belgesi |
| `WorkTransType` | int |  | İşin hareket türü |
| `ShipConsolidationPolicy` | bigint |  | Sevkiyat birleştirme ilkesi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CarrierCode` | [`TMSCarrier`](#tmscarrier) | CarrierCode ile eşleşir |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | RecId ile eşleşir |
| `DlvTermId` | [`DlvTerm`](09-satis.md#dlvterm) | Code ile eşleşir |
| `InventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | InventLocationId ile eşleşir |
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | SiteId ile eşleşir |
| `LoadId` | [`WHSLoadTable`](#whsloadtable) | LoadId ile eşleşir |
| `WaveId` | [`WHSWaveTable`](#whswavetable) | WaveId ile eşleşir |

## WHSWaveTable

Dalgalar

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `DemandWaveId`, `Execute`, `ExecutingUTCDateTime`, `HeldUTCDateTime`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `InventLocationId` | nvarchar |  | Depo |
| `InventSiteId` | nvarchar |  | Site (tesis) |
| `ReleasedUTCDateTime` | datetime |  | Serbest bırakılma zamanı |
| `WaveAttributeCode` | nvarchar |  | Dalga niteliği kodu |
| `WaveId` | nvarchar |  | Dalga numarası |
| `WaveStatus` | int |  | Dalga durumu |
| `WaveTemplateName` | nvarchar |  | Dalga şablonu adı |
| `WorkBuildId` | nvarchar |  | İş oluşturma kimliği |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `InventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | InventLocationId ile eşleşir |
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | SiteId ile eşleşir |

## WHSWaveLine

Dalga satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `SkipBatchValidation`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LoadId` | nvarchar |  | Yük numarası |
| `OrderNum` | nvarchar |  | Sipariş numarası |
| `ShipmentId` | nvarchar |  | Sevkiyat numarası |
| `WaveId` | nvarchar |  | Dalga numarası |
| `WorkTransType` | int |  | İşin hareket türü |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `LoadId` | [`WHSLoadTable`](#whsloadtable) | LoadId ile eşleşir |
| `ShipmentId` | [`WHSShipmentTable`](#whsshipmenttable) | ShipmentId ile eşleşir |
| `WaveId` | [`WHSWaveTable`](#whswavetable) | WaveId ile eşleşir |

## WHSWaveTemplateTable

Dalga şablonları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `AssignableWave`, `AutoCreateWave`, `AutoExecuteWaveAtLoadPost`, `AutoExecuteWaveAtThreshold`, `AutoReleaseReplenWork`, `AutoReleaseWave`, `Valid`, `WaveLineThreshold`, `WaveMaxWeight`, `WaveShipmentLimit`, `WaveTemplateDesc`, `WaveTemplateQuery`, `WaveTemplateSequence`, `WaveTemplateType`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `InventLocationId` | nvarchar |  | Depo |
| `InventSiteId` | nvarchar |  | Site (tesis) |
| `WaveAttributeCode` | nvarchar |  | Dalga niteliği kodu |
| `WaveTemplateName` | nvarchar |  | Dalga şablonu adı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `InventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | InventLocationId ile eşleşir |
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | SiteId ile eşleşir |

## WHSWorkTable

Depo işi başlığı

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `HasWorkLineLoadLineDetails`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ActualTime` | numeric |  | Gerçekleşen süre |
| `AutoExecute` | int |  | Otomatik çalıştır |
| `CombinedWorkId` | nvarchar |  | Birleşik iş |
| `ContainerId` | nvarchar |  | Koli veya konteyner numarası |
| `CycleCountPlanOverview` | bigint |  | Döngüsel sayım planı |
| `DispositionCode` | nvarchar |  | İade değerlendirme kodu |
| `EstimatedTime` | numeric |  | Tahmini süre |
| `Frozen` | int |  | Dondurulmuş |
| `InventJournalId` | nvarchar |  | Stok günlüğü numarası |
| `InventLocationId` | nvarchar |  | Depo |
| `InventSiteId` | nvarchar |  | Site (tesis) |
| `LoadId` | nvarchar |  | Yük numarası |
| `LockedUser` | nvarchar |  | Kilitleyen kullanıcı |
| `OrderNum` | nvarchar |  | Sipariş numarası |
| `ShipmentId` | nvarchar |  | Sevkiyat numarası |
| `TargetLicensePlateId` | nvarchar |  | Hedef palet plakası |
| `TransTxt` | nvarchar |  | Hareket metni |
| `UserManuallyAssigned` | int |  | Elle atandı |
| `UseWorkForWaveReplen` | int |  | Dalga ikmalinde iş kullan |
| `WaveId` | nvarchar |  | Dalga numarası |
| `WorkBuildId` | nvarchar |  | İş oluşturma kimliği |
| `WorkCancelledByUser` | nvarchar |  | İşi iptal eden kullanıcı |
| `WorkCancelledUTCDateTime` | datetime |  | İşin iptal zamanı (UTC) |
| `WorkClosedUTCDateTime` | datetime |  | İşin kapanış zamanı (UTC) |
| `WorkCountError` | nvarchar |  | Sayım işi hatası |
| `WorkCreatedBy` | nvarchar |  | İşi oluşturan |
| `WorkId` | nvarchar |  | İş numarası (depo) |
| `WorkInProcessUTCDateTime` | datetime |  | İşin başlama zamanı (UTC) |
| `WorkIsMultiSKU` | int |  | İşte birden çok stok var |
| `WorkManuallyCompletedBy` | nvarchar |  | İşi elle tamamlayan |
| `WorkPoolId` | nvarchar |  | İş havuzu |
| `WorkPriority` | int |  | İş önceliği |
| `WorkStatus` | int |  | İşin durumu |
| `WorkTemplateCode` | nvarchar |  | İş şablonu kodu |
| `WorkTransType` | int |  | İşin hareket türü |
| `CancelReplenWhenDemandCanceled` | int |  | Talep iptal olunca ikmali iptal et |
| `ReplenishmentDependentWorkBlockingPolicy` | int |  | İkmale bağlı işi engelleme ilkesi |
| `IsPartialCycleCountWork` | int |  | Kısmi sayım işi mi? |
| `ImmediateReplenishmentUnitId` | nvarchar |  | Anında ikmal birimi |
| `InventQualityOrderId` | nvarchar |  | Kalite emri numarası |
| `ClusterProfileId` | nvarchar |  | Küme profili |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `InventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | InventLocationId ile eşleşir |
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | SiteId ile eşleşir |
| `LoadId` | [`WHSLoadTable`](#whsloadtable) | LoadId ile eşleşir |
| `ShipmentId` | [`WHSShipmentTable`](#whsshipmenttable) | ShipmentId ile eşleşir |
| `WaveId` | [`WHSWaveTable`](#whswavetable) | WaveId ile eşleşir |
| `InventQualityOrderId` | [`InventQualityOrderTable`](14-stok.md#inventqualityordertable) | QualityOrderId ile eşleşir |

## WHSWorkLine

Depo işinin satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ExtraInventHandlingQty`, `WMHEWorkLinePairId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ActualTime` | numeric |  | Gerçekleşen süre |
| `AskForNewLicensePlate` | int |  | Yeni palet plakası sor |
| `AvailPhysical` | numeric |  | Kullanılabilir fiziksel miktar |
| `ContainerId` | nvarchar |  | Koli veya konteyner numarası |
| `EstimatedTime` | numeric |  | Tahmini süre |
| `FEFOBatchId` | nvarchar |  | İlk bitecek partinin kimliği |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `InventQtyRemain` | numeric |  | Kalan stok miktarı |
| `InventQtyWork` | numeric |  | İşteki stok miktarı |
| `InventTransId` | nvarchar |  | Lot kimliği (stok hareketi bağlantısı) |
| `IsAnchored` | int |  | Sabitlendi mi? |
| `ItemId` | nvarchar |  | Stok kodu |
| `LineNum` | numeric |  | Satır numarası |
| `LoadId` | nvarchar |  | Yük numarası |
| `LoadLineRefRecId` | bigint |  | Yük satırının kaydı |
| `LocatedLPId` | nvarchar |  | Yerleştirilen palet plakası |
| `Mandatory` | int |  | Zorunlu |
| `OrderNum` | nvarchar |  | Sipariş numarası |
| `QtyRemain` | numeric |  | Kalan miktar |
| `QtyWork` | numeric |  | İş miktarı |
| `ReplenDemand` | int |  | İkmal talebi |
| `ShipmentId` | nvarchar |  | Sevkiyat numarası |
| `Skipped` | int |  | Atlandı |
| `sortCode` | int |  | Banka sıralama kodu |
| `UnitId` | nvarchar |  | Birim kodu |
| `UserId` | nvarchar |  | Kullanıcı kodu |
| `WMSLocationId` | nvarchar |  | Depo konumu |
| `WorkClassId` | nvarchar |  | İş sınıfı |
| `WorkClosedUTCDateTime` | datetime |  | İşin kapanış zamanı (UTC) |
| `WorkId` | nvarchar |  | İş numarası (depo) |
| `WorkInProcessUTCDateTime` | datetime |  | İşin başlama zamanı (UTC) |
| `WorkStatus` | int |  | İşin durumu |
| `WorkStop` | int |  | İş durdurma noktası |
| `WorkTemplateLineRecId` | bigint |  | İş şablonu satırının kaydı |
| `WorkType` | int |  | İş adımı türü |
| `WorkTypeCustomCode` | nvarchar |  | Özel iş türü kodu |
| `ZoneId` | nvarchar |  | Depo bölgesi |
| `CapturedWeight` | numeric |  | Tartılan ağırlık |
| `OutboundSortPosition` | bigint |  | Çıkış sıralama konumu |
| `InventTransOriginIdSupply` | bigint |  | Karşılayan stok hareketi |
| `OrderCommittedInventDimId` | nvarchar |  | Siparişe ayrılan stok boyutu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `LoadId` | [`WHSLoadTable`](#whsloadtable) | LoadId ile eşleşir |
| `ShipmentId` | [`WHSShipmentTable`](#whsshipmenttable) | ShipmentId ile eşleşir |
| `WMSLocationId` | [`WMSLocation`](#wmslocation) | wMSLocationId ile eşleşir |
| `WorkId` | [`WHSWorkTable`](#whsworktable) | WorkId ile eşleşir |

## WHSWorkClassTable

İş sınıfları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `WorkClassId` | nvarchar |  | İş sınıfı |
| `WorkTransType` | int |  | İşin hareket türü |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## WHSWorkUser

Mobil cihaz kullanıcıları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `AllowLocOverridePick`, `AllowLocOverridePut`, `MenuName`, `UserPasswordHash`, `UserPasswordIterations`, `UserPasswordSalt`, `WorkCountIsSupervisor`, `WorkCountMaxPercent`, `WorkCountMaxQty`, `WorkCountMaxValue`, `AllowOverpickSales`, `AllowOverpickTransfer`, `AllowInventoryMovementWithAssociatedWork`, `AllowManualItemReallocation`, `AuthenticationFailures`, `UserGuid`, `AllowAdjustmentsFromUserLocation`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Disabled` | int |  | Devre dışı mı? |
| `UserDefaultWarehouse` | nvarchar |  | Kullanıcının varsayılan deposu |
| `UserId` | nvarchar |  | Kullanıcı kodu |
| `UserName` | nvarchar |  | Kullanıcı adı |
| `Worker` | bigint |  | Çalışan |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## WHSWorkTemplateTable

İş şablonları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `BatchAllocationStrategy`, `DefaultWorkPriority`, `MaxQty`, `MaxUnitId`, `UsePackingQty`, `WorkTemplateDesc`, `WorkTemplateErrorText`, `WorkTemplatePriority`, `WorkTemplateQuery`, `WorkTemplateValid`, `MaxEstimatedPickTime`, `MaxPickLines`, `MaxQtyWorkHeader`, `MaxVolumeWorkHeader`, `MaxWeightWorkHeader`, `LicensePlateLabelBuildConfig`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AutoExecute` | int |  | Otomatik çalıştır |
| `InventLocationId` | nvarchar |  | Depo |
| `InventSiteId` | nvarchar |  | Site (tesis) |
| `MaxVolume` | numeric |  | En yüksek hacim |
| `MaxWeight` | numeric |  | En yüksek ağırlık |
| `WorkPoolId` | nvarchar |  | İş havuzu |
| `WorkTemplateCode` | nvarchar |  | İş şablonu kodu |
| `WorkTransType` | int |  | İşin hareket türü |
| `ReplenishmentDependentWorkBlockingPolicy` | int |  | İkmale bağlı işi engelleme ilkesi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `InventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | InventLocationId ile eşleşir |
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | SiteId ile eşleşir |

## WHSWorkInventTrans

Depo işinin stok hareketleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `InventTransIdParent`, `WorkHasReservation`, `TransactionWeight`, `RemainingTransactionWeight`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `InventDimIdFrom` | nvarchar |  | Çıkış stok boyutu |
| `InventDimIdTo` | nvarchar |  | Giriş stok boyutu |
| `InventQtyRemain` | numeric |  | Kalan stok miktarı |
| `InventTransIdFrom` | nvarchar |  | Çıkış lot kimliği |
| `InventTransIdTo` | nvarchar |  | Giriş lot kimliği |
| `ItemId` | nvarchar |  | Stok kodu |
| `LineNum` | numeric |  | Satır numarası |
| `Qty` | numeric |  | Miktar |
| `TransDateTime` | datetime |  | Hareket zamanı |
| `WorkId` | nvarchar |  | İş numarası (depo) |
| `InventTransOriginIdSupply` | bigint |  | Karşılayan stok hareketi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `WorkId` | [`WHSWorkTable`](#whsworktable) | WorkId ile eşleşir |

## WHSWorker

Depo çalışanları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `PackProfileId`, `DefaultPackingStationLocation`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CloseContainerProfileId` | nvarchar |  | Koli kapatma profili |
| `Worker` | bigint |  | Çalışan |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## WHSLicensePlate

Taşıma birimleri (palet plakası)

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `LicensePlateLevel`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AgingDate` | datetime |  | Yaşlandırma tarihi |
| `ContainerTypeCode` | nvarchar |  | Koli türü kodu |
| `LicensePlateId` | nvarchar |  | Palet plakası |
| `LicensePlateParent` | nvarchar |  | Üst taşıma birimi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## WHSContainerTable

Koliler

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `CloseContainerUTCDateTime`, `ContainerBuildId`, `ContainerGroupId`, `ContainerLevel`, `ContainerNum`, `ContainerStatus`, `ErrorContainer`, `MasterTrackingNum`, `NMFCCode`, `ParentContainerId`, `ShipCarrierTrackingNum`, `WaveExecutionID`, `WeightUOM`, `ContainerReleased`, `ContainerGroupingLicensePlateId`, `ContainerizationTable`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ContainerAttributeCode` | nvarchar |  | Koli niteliği kodu |
| `ContainerId` | nvarchar |  | Koli veya konteyner numarası |
| `ContainerTypeCode` | nvarchar |  | Koli türü kodu |
| `Height` | numeric |  | Yükseklik |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `Length` | numeric |  | Uzunluk |
| `ShipmentId` | nvarchar |  | Sevkiyat numarası |
| `STCCCode` | nvarchar |  | Standart taşıma mal kodu (ABD) |
| `Weight` | numeric |  | Ağırlık |
| `Width` | numeric |  | Genişlik |
| `CloseContainerProfileId` | nvarchar |  | Koli kapatma profili |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ShipmentId` | [`WHSShipmentTable`](#whsshipmenttable) | ShipmentId ile eşleşir |

## WHSContainerLine

Koli içeriği

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `LoadLine`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ContainerId` | nvarchar |  | Koli veya konteyner numarası |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `ItemId` | nvarchar |  | Stok kodu |
| `Qty` | numeric |  | Miktar |
| `ShipmentId` | nvarchar |  | Sevkiyat numarası |
| `UnitId` | nvarchar |  | Birim kodu |
| `CapturedWeight` | numeric |  | Tartılan ağırlık |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `ShipmentId` | [`WHSShipmentTable`](#whsshipmenttable) | ShipmentId ile eşleşir |

## WHSContainerType

Koli türleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `TareWeight`, `ContainerHeight`, `ContainerLength`, `ContainerVolume`, `ContainerWidth`, `FlexibleVolumeDimensions`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ContainerAttributeCode` | nvarchar |  | Koli niteliği kodu |
| `ContainerTypeCode` | nvarchar |  | Koli türü kodu |
| `Description` | nvarchar |  | Açıklama |
| `Height` | numeric |  | Yükseklik |
| `Length` | numeric |  | Uzunluk |
| `MaxVolume` | numeric |  | En yüksek hacim |
| `MaxWeight` | numeric |  | En yüksek ağırlık |
| `Width` | numeric |  | Genişlik |
| `UnitId` | nvarchar |  | Birim kodu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## WHSLocationProfile

Konum profilleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `AllowMixedStatus`, `CycleCountable`, `DimensionFillPCT`, `DockMgmtProfileId`, `FillPercentage`, `GenCheckDigit`, `IgnoreBatchDates`, `LocFormatId`, `LPControlled`, `StorageUnit`, `TotalVolume`, `UsableDepth`, `UsableHeight`, `UsableVolume`, `UsableWidth`, `AllowedContainerTypeGroup`, `EnableLocationActivityDateTimeUpdate`, `EnableItemInLocationUpdate`, `EnableLocationStatusUpdate`, `WorkAvailabilityThresholdType`, `ReplenishmentExceedLocationCapacity`, `ReplenishmentOverflowCapacityPercent`, `ReplenishmentOverflowCapacityQty`, `ReplenishmentOverflowCapacityUnit`, `EnableLocationLicensePlatePositioning`, `DisplayMobileDeviceLocationLicensePlatePositioning`, `ProductDimFixed`, `EnableLocationProductDimensionSpecificMixing`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AllowMixedBatches` | int |  | Karışık parti konabilir mi? |
| `AllowMixedItems` | int |  | Karışık stok konabilir mi? |
| `AllowNegative` | int |  | Eksi stoka izin ver |
| `Depth` | numeric |  | Derinlik |
| `Height` | numeric |  | Yükseklik |
| `LocProfileId` | nvarchar |  | Konum profili |
| `LocProfileName` | nvarchar |  | Konum profili adı |
| `LocType` | nvarchar |  | Konum türü |
| `MaxWeight` | numeric |  | En yüksek ağırlık |
| `Width` | numeric |  | Genişlik |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## WHSLocationType

Konum türleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `LocType` | nvarchar |  | Konum türü |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## WHSZone

Bölgeler

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ZoneName`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ZoneGroupId` | nvarchar |  | Bölge grubu |
| `ZoneId` | nvarchar |  | Depo bölgesi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## WHSZoneGroup

Bölge grupları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ZoneGroupName`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ZoneGroupId` | nvarchar |  | Bölge grubu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## WHSLocDirTable

Konum yönergeleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `MultiSKU`, `LocateBy`, `ApplicableDispositionCodeRule`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DispositionCode` | nvarchar |  | İade değerlendirme kodu |
| `InventLocationId` | nvarchar |  | Depo |
| `InventSiteId` | nvarchar |  | Site (tesis) |
| `LocDirHintCode` | nvarchar |  | Konum yönergesi ipucu kodu |
| `LocDirName` | nvarchar |  | Konum yönergesi adı |
| `LocDirQuery` | varbinary |  | Konum yönergesi sorgusu |
| `LocSeqNum` | int |  | Konum sıra numarası |
| `WorkTransType` | int |  | İşin hareket türü |
| `WorkType` | int |  | İş adımı türü |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `InventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | InventLocationId ile eşleşir |
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | SiteId ile eşleşir |

## WHSLocDirLine

Konum yönergesinin satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `AllowSplit`, `LocatePackingQty`, `LocateQty`, `RestrictByUOM`, `ToQty`, `RoundUpToHandlingUnit`, `ImmediateReplenishmentTemplateId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FromQty` | numeric |  | Alt miktar sınırı |
| `LocSeqNum` | int |  | Konum sıra numarası |
| `RefRecId` | bigint |  | Referans kaydın RecId değeri |
| `UnitID` | nvarchar |  | Birim kodu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## WHSLocDirAction

Konum yönergesinin işlemleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `BatchEnabled`, `LocDirStrategy`, `UseInventFixedLocation`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AllowNegative` | int |  | Eksi stoka izin ver |
| `LocDirName` | nvarchar |  | Konum yönergesi adı |
| `LocDirQuery` | varbinary |  | Konum yönergesi sorgusu |
| `LocSeqNum` | int |  | Konum sıra numarası |
| `RefRecId` | bigint |  | Referans kaydın RecId değeri |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## WHSReplenishmentTemplate

İkmal şablonları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ReplenishmentType`, `ReplenishTemplateId`, `WaveStepCode`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `UseWorkForWaveReplen` | int |  | Dalga ikmalinde iş kullan |
| `CancelReplenWhenDemandCanceled` | int |  | Talep iptal olunca ikmali iptal et |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## WHSReservationHierarchy

Rezervasyon hiyerarşileri

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `Name` | nvarchar |  | Ad |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## WHSInventReserve

Hiyerarşi düzeyinde stok rezervasyonu

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `HierarchyLevel`, `ParentInventDimId`, `CWReservPhysical`, `CWAvailOrdered`, `CWAvailPhysical`, `CWReservOrdered`, `IsItemCatchWeightEnabled`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AvailOrdered` | numeric |  | Siparişten karşılanabilir miktar |
| `AvailPhysical` | numeric |  | Kullanılabilir fiziksel miktar |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `ItemId` | nvarchar |  | Stok kodu |
| `ReservOrdered` | numeric |  | Siparişten rezerve miktar |
| `ReservPhysical` | numeric |  | Fiziksel rezerve miktar |
| `ConfigId` | nvarchar |  | Yapılandırma kodu |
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
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |

## WHSInventTable

Stokun depo yönetimi ayarları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `AllowMaterialOverPick`, `FilterChanged`, `FilterCode`, `FilterGroup`, `MaxPickQty`, `PackageClassId`, `PackSizeCateogryId`, `PhysDimId`, `PickWCNeg`, `ProdQty`, `RFDescription1`, `RFDescription2`, `CatchWeightItemHandlingPolicyName`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemId` | nvarchar |  | Stok kodu |
| `UOMSeqGroupId` | nvarchar |  | Birim sıra grubu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |

## WHSUOMSeqGroupTable

Birim sıra grupları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `UOMSeqGroupName`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `UOMSeqGroupId` | nvarchar |  | Birim sıra grubu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## WHSUOMSeqGroupLine

Birim sıra grubunun satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `CycleCountUOM`, `DefaultProdUnitId`, `DefaultPurchUnitId`, `LicensePlatePackType`, `UnitizationGrouping`, `DefaultMaterialConsumpUnitId`, `WaveLabelTypeId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LineNum` | numeric |  | Satır numarası |
| `UnitId` | nvarchar |  | Birim kodu |
| `UOMSeqGroupId` | nvarchar |  | Birim sıra grubu |
| `DefaultContainerTypeCode` | nvarchar |  | Varsayılan koli türü |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## WHSRFMenuItemTable

Mobil cihaz menü öğeleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `AdjustmentTypeCode`, `AllowFullSplit`, `AllowLicensePlatePutOverride`, `AllowLocationOverflow`, `Anchor`, `AnchorBy`, `CycleCountFirstPass`, `DefaultData`, `DisableCycleCountThreshold`, `GenerateLP`, `GroupPutaway`, `LocVerification`, `MenuItemDirectedBy`, `MenuItemMode`, `OverrideInventBatchId`, `OverrideTargetLP`, `PageSize`, `PickOldestBatch`, `PickPack`, `PrintLabel`, `RFDisplayPickSummary`, `RFDisplayStatus`, `RFSysGroupField`, `RFSysGroupFieldNum`, `RFSysGroupLabel`, `RFTitle`, `ScheduleMovement`, `ShowBatchDisposition`, `ShowDisposition`, `ShowFilter`, `Unitization`, `UseExistingWork`, `WorkActivity`, `WorkAuditTemplateId`, `WorkCreationProcess`, `HandleByLP`, `WorkerKeepsOrigWork`, `ConfirmCancel`, `WHSAllowEndJob`, `WorkListFieldList`, `WorkListQuery`, `AllowShippingOverpick`, `BlockReceivingASNItem`, `LicensePlateConsolidationCancelRemainingOriginWorkLines`, `MixedLPReceivingMode`, `DisplayContainerTypeCode`, `WillContainerRemovalCancelRelatedWork`, `CancelReplenishmentWorkWithDependentWork`, `WHSWorkListFieldList`, `WHSWorkListQuery`, `WorkListMaximumDisplayedRecords`, `AreOlderBatchesWithinWarehouseDisplayed`, `IsWorkListGroupingFilterDisplayed`, `EditCountingReasonCode`, `DisplayCountingReasonCode`, `DefaultCountingReasonCode`, `AllowedShipConfirmationType`, `GenerateCatchWeightTag`, `ProcessGuideUseFramework`, `GroupPick`, `CartonGroupQuery`, `SortTemplateId`, `WaveLabelPrintMode`, `DeferredPutProcessingPolicy`, `AssignPutawayCluster`, `LoadLineQuantityOverreceipt`, `UseExistingCatchWeightTag`, `ReceivingSummaryPageDisplayRule`, `RFFastValidation`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ClusterProfileId` | nvarchar |  | Küme profili |
| `LocDirHintCode` | nvarchar |  | Konum yönergesi ipucu kodu |
| `MenuItemName` | nvarchar |  | Menü öğesi adı |
| `WorkTemplateCode` | nvarchar |  | İş şablonu kodu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## WHSASNItem

Ön sevk bildirimi (ASN) satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `BatchExpirationDate`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `InventTransId` | nvarchar |  | Lot kimliği (stok hareketi bağlantısı) |
| `ItemId` | nvarchar |  | Stok kodu |
| `LicensePlateId` | nvarchar |  | Palet plakası |
| `LoadId` | nvarchar |  | Yük numarası |
| `LoadLineRefRecId` | bigint |  | Yük satırının kaydı |
| `Module` | int |  | Modül |
| `PurchId` | nvarchar |  | Satınalma siparişi numarası |
| `Qty` | numeric |  | Miktar |
| `ShipmentId` | nvarchar |  | Sevkiyat numarası |
| `UOM` | nvarchar |  | Ölçü birimi kodu |
| `WorkCreatedQty` | numeric |  | İşin oluşturulan miktarı |
| `CapturedWeight` | numeric |  | Tartılan ağırlık |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `LoadId` | [`WHSLoadTable`](#whsloadtable) | LoadId ile eşleşir |
| `PurchId` | [`PurchTable`](12-satinalma.md#purchtable) | PurchId ile eşleşir |
| `ShipmentId` | [`WHSShipmentTable`](#whsshipmenttable) | ShipmentId ile eşleşir |

## WHSParameters

Depo yönetimi parametreleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `DefaultAdjustmentTypeCode`, `UserLocType`, `ASNMissingItemCode`, `AutoCleanEmptyLoadManifest`, `AutoCreateLoad`, `AutoCreateLoadPO`, `AutoCreateLoadTO`, `BOLNoteType`, `ConsolidateLoads`, `ContainerizationLog`, `CustFilterCode`, `CycleCountAdjustmentTypeCode`, `CycleCountWorkPriority`, `DisplayCreditMaxCheckDialog`, `DefaultCycleCountWorkClassId`, `DefaultLPUOM`, `DefaultReturnJournal`, `DefaultStatusOnSOTO`, `DefaultWhseTransJournal`, `EnableCustFilters`, `EnableVendFilters`, `ExecuteWaveInBatch`, `FilterWildcard`, `FulfillmentRate`, `FulfillmentType`, `GenericWorkUserId`, `LoadNoteType`, `LoadPlanning`, `LoadSynchronizationPolicy`, `NumDaysToMix`, `PackingLocType`, `PackingLocationType`, `PackingScreenNoteType`, `ParametersKey`, `PrintSettings`, `ReportFileName`, `RetainTmpWorkTable`, `RFErrorRecords`, `RFNoteType`, `RFSessionLogging`, `ScannedQtyLimit`, `ShipFinalLocType`, `ShipPickListNoteType`, `StageLocType`, `ToteReuse`, `UCCCompanyPrefix`, `UnregisterAtWorkCancel`, `VendFilterCode`, `WaveBatchGroup`, `WaveExecutionHistoryLog`, `WaveLockWait`, `WorkCreateHistoryLog`, `EnableOrderLoadHistory`, `EnableWarehouseLoadHistory`, `WaveProgressLog`, `FulfillmentErrorTolerance`, `DefaultFreightCounted`, `DefaultTrailerLoaded`, `CreatePendingAllocationLog`, `FulfillmentRateCheck`, `SalesOrderFulfillmentPolicy`, `TransferOrderFulfillmentPolicy`, `TransferOrderReceivingProcess`, `EnableWaveStepCode`, `WaveLabelBOLNumGen`, `SortingLocationType`, `AllowMultipleProductReceiptsForLoad`, `HMIMMultimodalDGRegCode`, `HMIMCarrOfMerchByRoadGroupProduct`, `HMIMHazardousMaterialGroupDesc`, `HMIMDomesticLanguage`, `HMIMExportLanguage`, `HMIMStockListLimitsRegCode`, `EnablePurchaseOrderRegistrationInExternalReview`, `HMIMWarning`, `HMIMFooterMsg`, `TransitWarehouseLicensePlatePolicy`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BarcodeSetupId` | nvarchar |  | Barkod ayarı |
| `DefaultStatusId` | nvarchar |  | Varsayılan durum |
| `WorkPriority` | int |  | İş önceliği |
| `DefaultContainerTypeCode` | nvarchar |  | Varsayılan koli türü |
| `WorkProcessingPolicyName` | nvarchar |  | İş işleme ilkesi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## TMSCarrier

Nakliye firmaları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `IsBroker`, `LoadTender`, `ProNumberCode`, `RatingEnabled`, `TrackingURL`, `WebsiteURL`, `AverageContainerWeight`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Active` | int |  | Etkin |
| `CarrierCode` | nvarchar |  | Taşıyıcı kodu |
| `ModeCode` | nvarchar |  | Taşıma şekli kodu |
| `Name` | nvarchar |  | Ad |
| `SCAC` | nvarchar |  | Taşıyıcı alfa kodu (ABD) |
| `VendorCode` | nvarchar |  | Satıcı kodu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## TMSCarrierService

Nakliyecinin hizmetleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `MethodCode`, `VolumeFactor`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BillingGroupId` | nvarchar |  | Fatura grubu |
| `CarrierCode` | nvarchar |  | Taşıyıcı kodu |
| `CarrierServiceCode` | nvarchar |  | Taşıyıcı hizmeti |
| `DlvModeId` | nvarchar |  | Teslim şekli kodu |
| `ExternalCode` | nvarchar |  | Dış kod |
| `LoadTemplateId` | nvarchar |  | Yük şablonu |
| `Name` | nvarchar |  | Ad |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CarrierCode` | [`TMSCarrier`](#tmscarrier) | CarrierCode ile eşleşir |
| `DlvModeId` | [`DlvMode`](09-satis.md#dlvmode) | Code ile eşleşir |

## TMSRouteTable

Nakliye rotaları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `Action`, `HasErrors`, `RouteConfigCode`, `RouteGuideName`, `RoutePlanName`, `TotalRate`, `IsScheduledRoute`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CarrierCode` | nvarchar |  | Taşıyıcı kodu |
| `CarrierServiceCode` | nvarchar |  | Taşıyıcı hizmeti |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `CustomerRate` | numeric |  | Müşteri kuru |
| `DeliveryUTCDateTime` | datetime |  | Teslimat zamanı (UTC) |
| `Id` | nvarchar |  | Kimlik |
| `ModeCode` | nvarchar |  | Taşıma şekli kodu |
| `RefRecId` | bigint |  | Referans kaydın RecId değeri |
| `RefTableId` | int |  | Referans tablonun numarası |
| `RouteId` | nvarchar |  | Rota |
| `ShipperRate` | numeric |  | Gönderici ücreti |
| `ShipUTCDateTime` | datetime |  | Sevk zamanı (UTC) |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CarrierCode` | [`TMSCarrier`](#tmscarrier) | CarrierCode ile eşleşir |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |

## TMSRouteSegment

Rota bölümleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ActualArrivalUTCDateTime`, `ActualShipUTCDateTime`, `DestinationLocation`, `DestinationResidential`, `DestinationResponsibleForPayment`, `DestinationVendorCode`, `DestinationVendorInvoiceCode`, `FirstReceivingUTCDateTime`, `LastReceivingUTCDateTime`, `Miles`, `OriginLocation`, `OriginResidential`, `OriginResponsibleForPayment`, `OriginVendorCode`, `OriginVendorInvoiceCode`, `ResponsibleForPayment`, `ScheduledArrivalUTCDateTime`, `ScheduledShipUTCDateTime`, `TransitTime`, `TransportationOrderNum`, `VesselArrivalUTCDateTime`, `TMSRouteSegmentConfig`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `VendorCode` | nvarchar |  | Satıcı kodu |
| `OriginHubCode` | nvarchar |  | Çıkış merkezi kodu |
| `BookingNum` | nvarchar |  | Rezervasyon numarası |
| `CarrierCode` | nvarchar |  | Taşıyıcı kodu |
| `CarrierGroupCode` | nvarchar |  | Taşıyıcı grubu |
| `CarrierServiceCode` | nvarchar |  | Taşıyıcı hizmeti |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `CustomerRate` | numeric |  | Müşteri kuru |
| `DestinationHubCode` | nvarchar |  | Varış merkezi kodu |
| `DestinationName` | nvarchar |  | Varış yeri adı |
| `DlvTermId` | nvarchar |  | Teslim koşulu kodu |
| `Manual` | int |  | Elle |
| `ModeCode` | nvarchar |  | Taşıma şekli kodu |
| `OriginName` | nvarchar |  | Çıkış yeri adı |
| `RateCur` | numeric |  | İşlem para birimiyle birim ücret |
| `RouteCode` | nvarchar |  | Rota kodu |
| `SailUTCDateTime` | datetime |  | Yola çıkış zamanı (UTC) |
| `Sequence` | int |  | Sıra |
| `ShipperRate` | numeric |  | Gönderici ücreti |
| `VendorInvoiceCode` | nvarchar |  | Satıcı fatura kodu |
| `VesselName` | nvarchar |  | Gemi adı |
| `VoyageNum` | nvarchar |  | Sefer numarası |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CarrierCode` | [`TMSCarrier`](#tmscarrier) | CarrierCode ile eşleşir |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `DlvTermId` | [`DlvTerm`](09-satis.md#dlvterm) | Code ile eşleşir |

## TMSFreightBillDetail

Navlun faturası ayrıntıları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `Dimension1`, `Dimension10`, `Dimension2`, `Dimension3`, `Dimension4`, `Dimension5`, `Dimension6`, `Dimension7`, `Dimension8`, `Dimension9`, `EquipmentCode`, `FBRate`, `FreightBillId`, `FreightBillMatchStatus`, `FreightBillTypeId`, `HubMasterCode`, `RateId`, `RateNote`, `RateUnit`, `RateUnitRate`, `RelatedAccountNum`, `RelatedOrderNum`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BillingGroupId` | nvarchar |  | Fatura grubu |
| `BillOfLadingId` | nvarchar |  | Konşimento numarası |
| `BookingNum` | nvarchar |  | Rezervasyon numarası |
| `CarrierCode` | nvarchar |  | Taşıyıcı kodu |
| `CarrierServiceCode` | nvarchar |  | Taşıyıcı hizmeti |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `DeliveryUTCDateTime` | datetime |  | Teslimat zamanı (UTC) |
| `DestinationPostalAddress` | bigint |  | Varış posta adresi |
| `Direction` | int |  | Yön |
| `ExternalCode` | nvarchar |  | Dış kod |
| `InventLocationId` | nvarchar |  | Depo |
| `InventSiteId` | nvarchar |  | Site (tesis) |
| `LineType` | int |  | Satır türü |
| `LoadId` | nvarchar |  | Yük numarası |
| `ModeCode` | nvarchar |  | Taşıma şekli kodu |
| `OriginPostalAddress` | bigint |  | Çıkış posta adresi |
| `ProNum` | nvarchar |  | Taşıyıcı takip numarası |
| `Qty` | numeric |  | Miktar |
| `RateCur` | numeric |  | İşlem para birimiyle birim ücret |
| `RouteCode` | nvarchar |  | Rota kodu |
| `Sequence` | int |  | Sıra |
| `ShipmentId` | nvarchar |  | Sevkiyat numarası |
| `ShipUTCDateTime` | datetime |  | Sevk zamanı (UTC) |
| `STCCCode` | nvarchar |  | Standart taşıma mal kodu (ABD) |
| `TractorNumber` | nvarchar |  | Çekici plakası |
| `TrailerNumber` | nvarchar |  | Dorse plakası |
| `Value` | nvarchar |  | Değer |
| `VendorCode` | nvarchar |  | Satıcı kodu |
| `VendorInvoiceCode` | nvarchar |  | Satıcı fatura kodu |
| `VesselName` | nvarchar |  | Gemi adı |
| `VoyageNum` | nvarchar |  | Sefer numarası |
| `Weight` | numeric |  | Ağırlık |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CarrierCode` | [`TMSCarrier`](#tmscarrier) | CarrierCode ile eşleşir |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `InventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | InventLocationId ile eşleşir |
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | SiteId ile eşleşir |
| `LoadId` | [`WHSLoadTable`](#whsloadtable) | LoadId ile eşleşir |
| `ShipmentId` | [`WHSShipmentTable`](#whsshipmenttable) | ShipmentId ile eşleşir |

## TMSAppointment

Rampa randevuları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ApptCustomerPickup`, `ApptDirection`, `ApptFromUTCDateTime`, `ApptId`, `ApptNote`, `ApptRefNum`, `ApptRefType`, `ApptStatus`, `ApptToUTCDateTime`, `CalendarTypeId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CarrierCode` | nvarchar |  | Taşıyıcı kodu |
| `AccountNum` | nvarchar |  | Hesap numarası (cari veya hesap kodu) |
| `BrokerCode` | nvarchar |  | Komisyoncu kodu |
| `InventLocationId` | nvarchar |  | Depo |
| `InventSiteId` | nvarchar |  | Site (tesis) |
| `Name` | nvarchar |  | Ad |
| `OrderNum` | nvarchar |  | Sipariş numarası |
| `TractorNumber` | nvarchar |  | Çekici plakası |
| `TrailerNumber` | nvarchar |  | Dorse plakası |
| `WMSLocationId` | nvarchar |  | Depo konumu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CarrierCode` | [`TMSCarrier`](#tmscarrier) | CarrierCode ile eşleşir |
| `InventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | InventLocationId ile eşleşir |
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | SiteId ile eşleşir |
| `WMSLocationId` | [`WMSLocation`](#wmslocation) | wMSLocationId ile eşleşir |

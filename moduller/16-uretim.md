# Üretim Modülü

[← Ana sayfa](../README.md) · 48 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`ProdTable`](#prodtable) | Üretim emirleri | 86 |
| [`ProdBOM`](#prodbom) | Üretim emrinin malzemeleri | 81 |
| [`ProdRoute`](#prodroute) | Üretim emrinin operasyonları | 49 |
| [`ProdRouteJob`](#prodroutejob) | Üretim emrinin işleri | 21 |
| [`ProdJournalTable`](#prodjournaltable) | Üretim günlüğü başlığı | 32 |
| [`ProdJournalBOM`](#prodjournalbom) | Malzeme tüketim günlüğü satırları | 35 |
| [`ProdJournalRoute`](#prodjournalroute) | Operasyon günlüğü satırları | 31 |
| [`ProdJournalProd`](#prodjournalprod) | Üretim bitiş (mamul girişi) günlüğü satırları | 23 |
| [`ProdJournalName`](#prodjournalname) | Üretim günlüğü adları | 11 |
| [`ProdCalcTrans`](#prodcalctrans) | Üretim emrinin tahmini ve gerçekleşen maliyeti | 34 |
| [`ProdRouteTrans`](#prodroutetrans) | Üretim operasyon hareketleri | 49 |
| [`ProdIndirectTrans`](#prodindirecttrans) | Üretimin dolaylı maliyet hareketleri | 19 |
| [`ProdGroup`](#prodgroup) | Üretim grupları | 12 |
| [`ProdPool`](#prodpool) | Üretim havuzları | 4 |
| [`ProdParameters`](#prodparameters) | Üretim parametreleri | 11 |
| [`ProdTableJour`](#prodtablejour) | Üretim emri durum geçmişi | 14 |
| [`BOMTable`](#bomtable) | Ürün ağacı (reçete) başlığı | 12 |
| [`BOM`](#bom) | Ürün ağacı satırları | 49 |
| [`BOMVersion`](#bomversion) | Ürün ağacı sürümleri (stok ve reçete bağı) | 16 |
| [`BOMCalcTable`](#bomcalctable) | Ürün ağacı maliyet hesaplaması | 17 |
| [`BOMCalcTrans`](#bomcalctrans) | Maliyet hesaplamasının satırları | 30 |
| [`BOMCostGroup`](#bomcostgroup) | Maliyet grupları | 4 |
| [`RouteTable`](#routetable) | Üretim rotaları | 10 |
| [`Route`](#route) | Rotanın operasyon sırası | 13 |
| [`RouteVersion`](#routeversion) | Rota sürümleri | 13 |
| [`RouteOprTable`](#routeoprtable) | Operasyon tanımları | 4 |
| [`RouteOpr`](#routeopr) | Operasyonun süre ve kaynak ilişkileri | 29 |
| [`RouteGroup`](#routegroup) | Rota grupları | 7 |
| [`RouteCostCategory`](#routecostcategory) | Rota maliyet kategorileri | 10 |
| [`RouteCostCategoryPrice`](#routecostcategoryprice) | Maliyet kategorisi fiyatları | 7 |
| [`WrkCtrTable`](#wrkctrtable) | Kaynaklar (makine, işçilik) | 38 |
| [`WrkCtrResourceGroup`](#wrkctrresourcegroup) | Kaynak grupları | 9 |
| [`WrkCtrResourceGroupResource`](#wrkctrresourcegroupresource) | Kaynak grubundaki kaynaklar | 11 |
| [`WrkCtrCapRes`](#wrkctrcapres) | Kapasite rezervasyonları | 17 |
| [`WrkCtrCapability`](#wrkctrcapability) | Kaynak yetenekleri | 3 |
| [`WorkCalendarTable`](#workcalendartable) | Çalışma takvimleri | 4 |
| [`WorkCalendarDate`](#workcalendardate) | Takvim günleri | 5 |
| [`WorkCalendarDateLine`](#workcalendardateline) | Günün çalışma saatleri | 7 |
| [`WorkTimeTable`](#worktimetable) | Çalışma süresi şablonları | 3 |
| [`PmfFormulaCoBy`](#pmfformulacoby) | Formülün ortak ve yan ürünleri | 15 |
| [`PmfProdCoBy`](#pmfprodcoby) | Üretim emrinin ortak ve yan ürünleri | 30 |
| [`KanbanRule`](#kanbanrule) | Kanban kuralları | 4 |
| [`Kanban`](#kanban) | Kanbanlar | 17 |
| [`KanbanJob`](#kanbanjob) | Kanban işleri | 16 |
| [`PlanActivity`](#planactivity) | Yalın üretim plan aktiviteleri | 5 |
| [`CostSheetTable`](#costsheettable) | Maliyet tablosu | 6 |
| [`CostSheetNodeTable`](#costsheetnodetable) | Maliyet tablosunun düğümleri | 16 |
| [`CostingVersion`](#costingversion) | Maliyetlendirme sürümleri | 8 |

## ProdTable

Üretim emirleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ActivityNumber` | nvarchar |  | Aktivite numarası |
| `BackorderStatus` | int |  | Bekleyen sipariş durumu |
| `BOMDate` | datetime |  | Ürün ağacı tarihi |
| `BOMId` | nvarchar |  | Ürün ağacı numarası |
| `CalcDate` | datetime |  | Hesaplama tarihi |
| `CheckRoute` | int |  | Rotayı denetle |
| `CollectRefLevel` | int |  | Bağlı üretimin düzeyi |
| `CollectRefProdId` | nvarchar |  | Ana üretim emri |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `Density` | numeric |  | Yoğunluk |
| `Depth` | numeric |  | Derinlik |
| `DlvDate` | datetime |  | Teslim tarihi |
| `DlvTime` | int |  | Teslim saati |
| `FinishedDate` | datetime |  | Bitiş günü |
| `GanttColorId` | int |  | Gantt rengi |
| `Height` | numeric |  | Yükseklik |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `InventRefId` | nvarchar |  | Referans belge numarası |
| `InventRefTransId` | nvarchar |  | Referans lot kimliği |
| `InventRefType` | int |  | Referans türü |
| `InventTransId` | nvarchar |  | Lot kimliği (stok hareketi bağlantısı) |
| `ItemId` | nvarchar |  | Stok kodu |
| `LatestSchedDate` | datetime |  | En geç planlanan tarih |
| `LatestSchedDirection` | int |  | En geç planlama yönü |
| `LatestSchedTime` | int |  | En geç planlanan saat |
| `Name` | nvarchar |  | Ad |
| `PdsCWBatchEst` | numeric |  | Tahmini parti miktarı (değişken ağırlık) |
| `PdsCWBatchSched` | numeric |  | Planlanan parti miktarı (değişken ağırlık) |
| `PdsCWBatchSize` | numeric |  | Parti büyüklüğü (değişken ağırlık) |
| `PdsCWBatchStup` | numeric |  | Başlatılan parti miktarı (değişken ağırlık) |
| `PdsCWRemainInventPhysical` | numeric |  | Fiziksel kalan stok (değişken ağırlık) |
| `PmfBulkOrd` | int |  | Dökme emir |
| `PmfCoByVarAllow` | int |  | Ortak ürün değişimine izin ver |
| `PmfConsOrdId` | nvarchar |  | Birleşik emir |
| `PmfReworkBatch` | int |  | Yeniden işlenen parti |
| `PmfTotalCostAllocation` | int |  | Toplam maliyet dağıtımı |
| `PmfYieldPct` | numeric |  | Verim yüzdesi |
| `ProdGroupId` | nvarchar |  | Üretim grubu |
| `ProdId` | nvarchar |  | Üretim emri |
| `ProdLocked` | int |  | Üretim emri kilitli |
| `ProdOrigId` | nvarchar |  | İlk üretim emri |
| `ProdPoolId` | nvarchar |  | Üretim havuzu |
| `ProdPostingType` | int |  | Üretim kayıt türü |
| `ProdPrio` | int |  | Üretim önceliği |
| `ProdStatus` | int |  | Üretim durumu (0 oluşturuldu, 1 tahmin edildi, 2 planlandı, 3 serbest, 4 başladı, 5 bitti olarak bildirildi, 7 sona erdi) |
| `ProdType` | int |  | Üretim emri türü |
| `ProfitSet` | int |  | Kâr ayarı |
| `ProjCategoryId` | nvarchar |  | Proje kategorisi |
| `ProjCostAmount` | numeric |  | Proje maliyet tutarı |
| `ProjCostPrice` | numeric |  | Proje birim maliyeti |
| `ProjId` | nvarchar |  | Proje |
| `ProjLinePropertyId` | nvarchar |  | Proje satır özelliği |
| `ProjLinkedToOrder` | int |  | Siparişe bağlı proje |
| `ProjPostingType` | int |  | Proje kayıt türü |
| `ProjSalesCurrencyId` | nvarchar |  | Proje satış para birimi |
| `ProjSalesPrice` | numeric |  | Proje satış fiyatı |
| `ProjSalesUnitId` | nvarchar |  | Proje satış birimi |
| `ProjTaxGroupId` | nvarchar |  | Proje vergi grubu |
| `ProjTaxItemGroupId` | nvarchar |  | Proje stok vergi grubu |
| `ProjTransId` | nvarchar |  | Proje hareketi numarası |
| `PropertyId` | nvarchar |  | Özellik |
| `QtyCalc` | numeric |  | Hesaplanan miktar |
| `QtySched` | numeric |  | Planlanan miktar |
| `QtyStUp` | numeric |  | Başlatılan miktar |
| `RealDate` | datetime |  | Gerçekleşme tarihi |
| `RefLookUp` | int |  | Referans arama |
| `ReleasedDate` | datetime |  | Serbest bırakılan tarih |
| `RemainInventPhysical` | numeric |  | Fiziksel kalan stok |
| `ReqPlanIdSched` | nvarchar |  | Çizelgeleme planı |
| `ReqPOId` | nvarchar |  | Planlı sipariş numarası |
| `Reservation` | int |  | Rezervasyon yöntemi |
| `RouteId` | nvarchar |  | Rota |
| `RouteJobs` | int |  | Rota işleri |
| `SchedDate` | datetime |  | Plan tarihi |
| `SchedEnd` | datetime |  | Planlanan bitiş |
| `SchedFromTime` | int |  | Planlanan başlangıç saati |
| `SchedStart` | datetime |  | Planlanan başlangıç |
| `SchedStatus` | int |  | Planlama durumu |
| `SchedToTime` | int |  | Planlanan bitiş saati |
| `StUpDate` | datetime |  | Başlatma tarihi |
| `Width` | numeric |  | Genişlik |
| `ProdWHSReleasePolicy` | int |  | Depoya serbest bırakma ilkesi |
| `SkipCreateBOMLines` | int |  | Ürün ağacı satırı oluşturmayı atla |
| `SkipCreateRouteOperations` | int |  | Rota operasyonu oluşturmayı atla |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BOMId` | [`BOMTable`](#bomtable) | BOMId ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `ProjCategoryId` | [`ProjCategory`](18-proje.md#projcategory) | CategoryId ile eşleşir |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | ProjId ile eşleşir |
| `ProjLinePropertyId` | [`ProjLineProperty`](18-proje.md#projlineproperty) | LinePropertyId ile eşleşir |
| `ProjTaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `ProjTaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |
| `RouteId` | [`RouteTable`](#routetable) | RouteId ile eşleşir |

## ProdBOM

Üretim emrinin malzemeleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ActivityNumber` | nvarchar |  | Aktivite numarası |
| `BackorderStatus` | int |  | Bekleyen sipariş durumu |
| `BOMConsump` | int |  | Malzeme tüketim türü |
| `BOMId` | nvarchar |  | Ürün ağacı numarası |
| `BOMQty` | numeric |  | Ürün ağacındaki miktar |
| `BOMQtySerie` | numeric |  | Miktarın geçerli olduğu seri |
| `BOMRefRecId` | bigint |  | Ürün ağacı satırının kaydı |
| `Calculation` | int |  | Hesaplama |
| `Constant` | numeric |  | Sabit miktar |
| `ConstantReleased` | int |  | Serbest bırakılan sabit miktar |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `Density` | numeric |  | Yoğunluk |
| `Depth` | numeric |  | Derinlik |
| `EndConsump` | int |  | Bitiş tüketim tarihi |
| `EndSchedConsump` | int |  | Planlanan tüketim bitişi |
| `Formula` | int |  | Formül |
| `Height` | numeric |  | Yükseklik |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `InventRefId` | nvarchar |  | Referans belge numarası |
| `InventRefTransId` | nvarchar |  | Referans lot kimliği |
| `InventRefType` | int |  | Referans türü |
| `InventTransId` | nvarchar |  | Lot kimliği (stok hareketi bağlantısı) |
| `ItemBomId` | nvarchar |  | Stokun ürün ağacı |
| `ItemId` | nvarchar |  | Stok kodu |
| `ItemRouteId` | nvarchar |  | Stokun rotası |
| `LineNum` | numeric |  | Satır numarası |
| `OprNum` | int |  | Operasyon numarası |
| `PDSBaseValue` | nvarchar |  | Temel nitelik değeri |
| `PdsCWInventCalc` | numeric |  | Hesaplanan stok miktarı (değişken ağırlık) |
| `PdsCWInventStup` | numeric |  | Başlatılan stok miktarı (değişken ağırlık) |
| `PdsCWQty` | numeric |  | Miktar (değişken ağırlık) |
| `PdsCWRemainFinancial` | numeric |  | Finansal kalan miktar (değişken ağırlık) |
| `PdsCWRemainPhysical` | numeric |  | Fiziksel kalan miktar (değişken ağırlık) |
| `PDSIngredientType` | int |  | İçerik türü |
| `PDSInheritCoProductBatchAttrib` | int |  | Ortak üründe parti niteliğini devral |
| `PDSInheritCoProductShelfLife` | int |  | Ortak üründe raf ömrünü devral |
| `PDSInheritEndItemBatchAttrib` | int |  | Mamulde parti niteliğini devral |
| `PDSInheritEndItemShelfLife` | int |  | Mamulde raf ömrünü devral |
| `PmfFormulaPct` | numeric |  | Formül yüzdesi |
| `PmfPctEnable` | int |  | Yüzde kullanımı açık |
| `PmfQtyWithoutYield` | numeric |  | Verimsiz miktar |
| `PmfScalable` | int |  | Ölçeklenebilir |
| `Position` | nvarchar |  | Pozisyon |
| `ProdFlushingPrincip` | int |  | Otomatik tüketim ilkesi |
| `ProdId` | nvarchar |  | Üretim emri |
| `ProdLineType` | int |  | Üretim satırı türü |
| `ProjCategoryId` | nvarchar |  | Proje kategorisi |
| `ProjCostAmount` | numeric |  | Proje maliyet tutarı |
| `ProjCostPrice` | numeric |  | Proje birim maliyeti |
| `ProjId` | nvarchar |  | Proje |
| `ProjLinePropertyId` | nvarchar |  | Proje satır özelliği |
| `ProjSalesCurrencyId` | nvarchar |  | Proje satış para birimi |
| `ProjSalesPrice` | numeric |  | Proje satış fiyatı |
| `ProjSetSubProdToConsumed` | int |  | Alt üretimi tüketildi say |
| `ProjTaxGroupId` | nvarchar |  | Proje vergi grubu |
| `ProjTaxItemGroupId` | nvarchar |  | Proje stok vergi grubu |
| `ProjTransDate` | datetime |  | Proje hareket tarihi |
| `ProjTransId` | nvarchar |  | Proje hareketi numarası |
| `QtyBOMCalc` | numeric |  | Ürün ağacı hesaplama miktarı |
| `QtyBOMStUp` | numeric |  | Ürün ağacına göre başlatılan miktar |
| `QtyInventCalc` | numeric |  | Hesaplanan stok miktarı |
| `QtyInventStUp` | numeric |  | Başlatılan stok miktarı |
| `RawMaterialDate` | datetime |  | Hammadde tarihi |
| `RawMaterialTime` | int |  | Hammadde saati |
| `RemainBOMFinancial` | numeric |  | Malzemenin finansal kalan miktarı |
| `RemainBOMPhysical` | numeric |  | Malzemenin fiziksel kalan miktarı |
| `RemainInventPhysical` | numeric |  | Fiziksel kalan stok |
| `ReqPlanIdSched` | nvarchar |  | Çizelgeleme planı |
| `ReqPOId` | nvarchar |  | Planlı sipariş numarası |
| `Reservation` | int |  | Rezervasyon yöntemi |
| `RoundUp` | int |  | Yukarı yuvarla |
| `RoundUpQty` | numeric |  | Yuvarlama katı |
| `ScrapConst` | numeric |  | Sabit fire |
| `ScrapVar` | numeric |  | Değişken fire yüzdesi |
| `UnitId` | nvarchar |  | Birim kodu |
| `VendId` | nvarchar |  | Satıcı |
| `Width` | numeric |  | Genişlik |
| `WrkCtrConsumption` | int |  | Kaynak tüketim katsayısı |
| `PDSBatchBalanced` | int |  | Parti dengelendi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BOMId` | [`BOMTable`](#bomtable) | BOMId ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `ItemRouteId` | [`RouteTable`](#routetable) | RouteId ile eşleşir |
| `ProdId` | [`ProdTable`](#prodtable) | ProdId ile eşleşir |
| `ProjCategoryId` | [`ProjCategory`](18-proje.md#projcategory) | CategoryId ile eşleşir |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | ProjId ile eşleşir |
| `ProjLinePropertyId` | [`ProjLineProperty`](18-proje.md#projlineproperty) | LinePropertyId ile eşleşir |
| `ProjTaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `ProjTaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |

## ProdRoute

Üretim emrinin operasyonları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SetUpCategoryId` | nvarchar |  | Hazırlık maliyet kategorisi |
| `AccError` | numeric |  | Birikmiş hata |
| `BackorderStatus` | int |  | Bekleyen sipariş durumu |
| `CalcProc` | numeric |  | İşlem süresinden maliyet hesapla |
| `CalcQty` | numeric |  | Miktardan maliyet hesapla |
| `CalcSetUp` | numeric |  | Hazırlık süresinden maliyet hesapla |
| `ConstantReleased` | int |  | Serbest bırakılan sabit miktar |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `ErrorPct` | numeric |  | Hatalı üretim yüzdesi |
| `ExecutedProcess` | numeric |  | İşlem süresinin gerçekleşen yüzdesi |
| `ExecutedSetup` | numeric |  | Hazırlık süresinin gerçekleşen yüzdesi |
| `Formula` | int |  | Formül |
| `FormulaFactor1` | numeric |  | Formül katsayısı 1 |
| `FromDate` | datetime |  | Başlangıç günü |
| `FromTime` | int |  | Başlangıç saati |
| `JobIdProcess` | nvarchar |  | İşlem işi numarası |
| `JobIdSetup` | nvarchar |  | Hazırlık işi numarası |
| `JobPayType` | int |  | İş ödeme türü |
| `Level` | int |  | Düzey |
| `LinkType` | int |  | Bağlantı türü |
| `OprFinished` | int |  | Operasyon bitti |
| `OprId` | nvarchar |  | Operasyon |
| `OprNum` | int |  | Operasyon numarası |
| `OprNumNext` | int |  | Sonraki operasyon numarası |
| `OprPriority` | int |  | Operasyon önceliği |
| `OprStartedUp` | int |  | Operasyon başladı mı? |
| `OverlapQty` | numeric |  | Örtüşme miktarı |
| `PhantomBOMFactor` | numeric |  | Hayali reçete katsayısı |
| `ProcessCategoryId` | nvarchar |  | İşlem kategorisi |
| `ProcessPerQty` | numeric |  | İşlem başına miktar |
| `ProcessTime` | numeric |  | İşlem süresi |
| `ProdId` | nvarchar |  | Üretim emri |
| `PropertyId` | nvarchar |  | Özellik |
| `QtyCategoryId` | nvarchar |  | Miktar maliyet kategorisi |
| `QueueTimeAfter` | numeric |  | Sonraki kuyruk süresi |
| `QueueTimeBefore` | numeric |  | Önceki kuyruk süresi |
| `RouteGroupId` | nvarchar |  | Rota grubu |
| `RouteOprRefRecId` | bigint |  | Kaynak rota operasyonu |
| `RouteType` | int |  | Rota türü |
| `SetupTime` | numeric |  | Hazırlık süresi |
| `ToDate` | datetime |  | Bitiş günü |
| `ToHours` | numeric |  | Saate çevrim katsayısı |
| `ToTime` | int |  | Bitiş saati |
| `TransferBatch` | numeric |  | Aktarım toplu işi |
| `TranspTime` | numeric |  | Taşıma süresi |
| `WrkCtrIdCost` | nvarchar |  | Maliyet kaynağı |
| `SkipJobCreation` | int |  | İş oluşturulmasın mı? |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SetUpCategoryId` | [`RouteCostCategory`](#routecostcategory) | CostCategoryId ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `OprId` | [`RouteOprTable`](#routeoprtable) | OprId ile eşleşir |
| `ProcessCategoryId` | [`RouteCostCategory`](#routecostcategory) | CostCategoryId ile eşleşir |
| `ProdId` | [`ProdTable`](#prodtable) | ProdId ile eşleşir |
| `WrkCtrIdCost` | [`WrkCtrTable`](#wrkctrtable) | WrkCtrId ile eşleşir |

## ProdRouteJob

Üretim emrinin işleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `CalcTimeHours`, `JobControl`, `Link`, `NumPrimary`, `NumSecondary`, `NumType`, `RealizedEndTime`, `RealizedStartTime`, `SchedCancelled`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ExecutedPct` | numeric |  | Tamamlanan yüzde |
| `FromDate` | datetime |  | Başlangıç günü |
| `FromTime` | int |  | Başlangıç saati |
| `JobFinished` | int |  | İş bitti |
| `JobId` | nvarchar |  | İş numarası |
| `JobPayType` | int |  | İş ödeme türü |
| `JobStatus` | int |  | İşin durumu |
| `JobType` | int |  | İş türü |
| `LinkType` | int |  | Bağlantı türü |
| `OprNum` | int |  | Operasyon numarası |
| `OprPriority` | int |  | Operasyon önceliği |
| `ProdId` | nvarchar |  | Üretim emri |
| `PropertyId` | nvarchar |  | Özellik |
| `RealizedEndDate` | datetime |  | Gerçekleşen bitiş tarihi |
| `RealizedStartDate` | datetime |  | Gerçekleşen başlangıç tarihi |
| `SchedTimeHours` | numeric |  | Planlanan süre (saat) |
| `ToDate` | datetime |  | Bitiş günü |
| `ToTime` | int |  | Bitiş saati |
| `WrkCtrId` | nvarchar |  | Kaynak (makine veya işçilik) |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ProdId` | [`ProdTable`](#prodtable) | ProdId ile eşleşir |
| `WrkCtrId` | [`WrkCtrTable`](#wrkctrtable) | WrkCtrId ile eşleşir |

## ProdJournalTable

Üretim günlüğü başlığı

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `AcceptError`, `DrawNegative`, `JournalNameIdPickList`, `JournalNameIdReportFinish`, `ReducePhysical`, `RefPurchId`, `WaitCreateLine`, `RFUserId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AutoReportFinished` | int |  | Üretim bitişini otomatik kaydet |
| `BlockUserGroupId` | nvarchar |  | Bloke eden kullanıcı grubu |
| `BlockUserId` | nvarchar |  | Bloke eden kullanıcı |
| `DeletePostedLines` | int |  | Kaydedilen satırları sil |
| `Description` | nvarchar |  | Açıklama |
| `DetailSummary` | int |  | Ayrıntı veya özet |
| `EndJob` | int |  | Operasyon bitti mi? |
| `InventControlProposal` | int |  | Stok denetim önerisi |
| `JournalId` | nvarchar |  | Günlük |
| `JournalIdOriginal` | nvarchar |  | İlk günlük |
| `JournalNameId` | nvarchar |  | Günlük adı kodu |
| `JournalType` | int |  | Günlük türü (0 malzeme tüketimi, 1 operasyon, 2 üretim bitişi) |
| `NumOfLines` | int |  | Satır sayısı |
| `OprNum` | int |  | Operasyon numarası |
| `PdsCWBatchErr` | numeric |  | Hatalı parti miktarı (değişken ağırlık) |
| `PdsCWBatchGood` | numeric |  | Sağlam parti miktarı (değişken ağırlık) |
| `Posted` | int |  | Kaydedildi |
| `PostedDateTime` | datetime |  | Kaydetme zamanı |
| `PostedUserId` | nvarchar |  | Kaydeden kullanıcı |
| `ProdAutoPickList` | int |  | Otomatik toplama listesi |
| `ProdId` | nvarchar |  | Üretim emri |
| `qtyError` | numeric |  | Hatalı miktar |
| `qtyGood` | numeric |  | Sağlam miktar |
| `RouteAutoPickList` | int |  | Rotayı otomatik kaydet |
| `SessionId` | int |  | Oturum |
| `SessionLoginDateTime` | datetime |  | Oturum açma zamanı |
| `SystemBlocked` | int |  | Sistem engelledi |
| `VoucherChange` | int |  | Fiş değişimi |
| `VoucherDraw` | int |  | Senet düzenleme fişi |
| `VoucherSeqRecId` | bigint |  | Fiş serisi kaydı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ProdId` | [`ProdTable`](#prodtable) | ProdId ile eşleşir |

## ProdJournalBOM

Malzeme tüketim günlüğü satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `BOMScrap`, `PdsCWInventConsump`, `PdsCWInventProposal`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ActivityNumber` | nvarchar |  | Aktivite numarası |
| `BOMConsump` | numeric |  | Malzeme tüketim türü |
| `BOMProposal` | numeric |  | Önerilen malzeme miktarı |
| `BOMUnitId` | nvarchar |  | Ürün ağacı birimi |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `EndConsump` | int |  | Bitiş tüketim tarihi |
| `ErrorCause` | int |  | Hata nedeni |
| `InventConsump` | numeric |  | Tüketilen miktar (stok birimi) |
| `InventControlProposal` | int |  | Stok denetim önerisi |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `InventProposal` | numeric |  | Önerilen miktar (stok birimi) |
| `InventReturnFlag` | int |  | İade işareti |
| `InventTransChildRefId` | nvarchar |  | Alt stok hareketi |
| `InventTransChildType` | int |  | Alt stok hareketinin türü |
| `InventTransId` | nvarchar |  | Lot kimliği (stok hareketi bağlantısı) |
| `ItemId` | nvarchar |  | Stok kodu |
| `JournalId` | nvarchar |  | Günlük |
| `LineNum` | numeric |  | Satır numarası |
| `OprNum` | int |  | Operasyon numarası |
| `Position` | nvarchar |  | Pozisyon |
| `ProdId` | nvarchar |  | Üretim emri |
| `ProjCategoryId` | nvarchar |  | Proje kategorisi |
| `ProjCostAmount` | numeric |  | Proje maliyet tutarı |
| `ProjCostPrice` | numeric |  | Proje birim maliyeti |
| `ProjId` | nvarchar |  | Proje |
| `ProjLinePropertyId` | nvarchar |  | Proje satır özelliği |
| `ProjSalesCurrencyId` | nvarchar |  | Proje satış para birimi |
| `ProjSalesPrice` | numeric |  | Proje satış fiyatı |
| `ProjTaxGroupId` | nvarchar |  | Proje vergi grubu |
| `ProjTaxItemGroupId` | nvarchar |  | Proje stok vergi grubu |
| `ProjTransId` | nvarchar |  | Proje hareketi numarası |
| `TransDate` | datetime |  | Hareket tarihi |
| `Voucher` | nvarchar |  | Fiş numarası |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `ProdId` | [`ProdTable`](#prodtable) | ProdId ile eşleşir |
| `ProjCategoryId` | [`ProjCategory`](18-proje.md#projcategory) | CategoryId ile eşleşir |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | ProjId ile eşleşir |
| `ProjLinePropertyId` | [`ProjLineProperty`](18-proje.md#projlineproperty) | LinePropertyId ile eşleşir |
| `ProjTaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `ProjTaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |

## ProdJournalRoute

Operasyon günlüğü satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `CategoryHoursId`, `CategoryQtyId`, `ProdInventDimId`, `ProdReportFinished`, `ProdReportFinishedJournalId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Cancelled` | int |  | İptal edilmiş |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `ErrorCause` | int |  | Hata nedeni |
| `ExecutedPct` | numeric |  | Tamamlanan yüzde |
| `FromTime` | int |  | Başlangıç saati |
| `HourPrice` | numeric |  | Saat fiyatı |
| `Hours` | numeric |  | Saat |
| `JobFinished` | int |  | İş bitti |
| `JobId` | nvarchar |  | İş numarası |
| `JobType` | int |  | İş türü |
| `JournalId` | nvarchar |  | Günlük |
| `LineNum` | numeric |  | Satır numarası |
| `OprFinished` | int |  | Operasyon bitti |
| `OprId` | nvarchar |  | Operasyon |
| `OprNum` | int |  | Operasyon numarası |
| `OprPriority` | int |  | Operasyon önceliği |
| `PdsCWQtyError` | numeric |  | Hatalı miktar (değişken ağırlık) |
| `PdsCWQtyGood` | numeric |  | Sağlam miktar (değişken ağırlık) |
| `ProdId` | nvarchar |  | Üretim emri |
| `ProdPickList` | int |  | Üretim toplama listesi |
| `ProdPickListJournalId` | nvarchar |  | Toplama listesi günlüğü |
| `QtyError` | numeric |  | Hatalı miktar |
| `QtyGood` | numeric |  | Sağlam miktar |
| `QtyPrice` | numeric |  | Fiyat miktarı |
| `ToTime` | int |  | Bitiş saati |
| `TransDate` | datetime |  | Hareket tarihi |
| `Voucher` | nvarchar |  | Fiş numarası |
| `Worker` | bigint |  | Çalışan |
| `WrkCtrId` | nvarchar |  | Kaynak (makine veya işçilik) |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `OprId` | [`RouteOprTable`](#routeoprtable) | OprId ile eşleşir |
| `ProdId` | [`ProdTable`](#prodtable) | ProdId ile eşleşir |
| `WrkCtrId` | [`WrkCtrTable`](#wrkctrtable) | WrkCtrId ile eşleşir |

## ProdJournalProd

Üretim bitiş (mamul girişi) günlüğü satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `PmfAcceptError`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ErrorCause` | int |  | Hata nedeni |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `InventReturnFlag` | int |  | İade işareti |
| `InventTransChildRefId` | nvarchar |  | Alt stok hareketi |
| `InventTransChildType` | int |  | Alt stok hareketinin türü |
| `InventTransId` | nvarchar |  | Lot kimliği (stok hareketi bağlantısı) |
| `ItemId` | nvarchar |  | Stok kodu |
| `JournalId` | nvarchar |  | Günlük |
| `LineNum` | numeric |  | Satır numarası |
| `PDSBaseValue` | nvarchar |  | Temel nitelik değeri |
| `PdsCWBatchErr` | numeric |  | Hatalı parti miktarı (değişken ağırlık) |
| `PdsCWBatchGood` | numeric |  | Sağlam parti miktarı (değişken ağırlık) |
| `PmfProductType` | int |  | Proses üretim türü |
| `ProdFinished` | int |  | Üretim bitti mi? |
| `ProdId` | nvarchar |  | Üretim emri |
| `ProdPickList` | int |  | Üretim toplama listesi |
| `ProdPickListJournalId` | nvarchar |  | Toplama listesi günlüğü |
| `QtyError` | numeric |  | Hatalı miktar |
| `QtyGood` | numeric |  | Sağlam miktar |
| `TransDate` | datetime |  | Hareket tarihi |
| `Voucher` | nvarchar |  | Fiş numarası |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `ProdId` | [`ProdTable`](#prodtable) | ProdId ile eşleşir |

## ProdJournalName

Üretim günlüğü adları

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
| `VoucherChange` | int |  | Fiş değişimi |
| `VoucherDraw` | int |  | Senet düzenleme fişi |
| `VoucherSeqRecId` | bigint |  | Fiş serisi kaydı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## ProdCalcTrans

Üretim emrinin tahmini ve gerçekleşen maliyeti

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `DerivedReference`, `DerivedRefNum`, `IdRefRecId`, `IdRefTableId`, `PmfCostAllocation`, `PmfCostAllocationPct`, `PmfOverheadAmt`, `PmfOverheadPct`, `Production`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BOM` | int |  | Ürün ağacı |
| `CalcGroupId` | nvarchar |  | Hesaplama grubu |
| `CalcType` | int |  | Hesaplama türü |
| `CollectRefLevel` | int |  | Bağlı üretimin düzeyi |
| `CollectRefProdId` | nvarchar |  | Ana üretim emri |
| `ConsumpConstant` | numeric |  | Sabit tüketim |
| `ConsumpType` | int |  | Tüketim türü |
| `ConsumpVariable` | numeric |  | Değişken tüketim |
| `CostAmount` | numeric |  | Maliyet tutarı |
| `CostGroupId` | nvarchar |  | Maliyet grubu |
| `CostMarkup` | numeric |  | Maliyet masrafı |
| `CostPriceModelUsed` | int |  | Kullanılan maliyet fiyatı modeli |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `InventDimStr` | nvarchar |  | Stok boyutlarının metni |
| `LineNum` | numeric |  | Satır numarası |
| `OprId` | nvarchar |  | Operasyon |
| `OprNum` | int |  | Operasyon numarası |
| `PriceDiscQty` | numeric |  | Fiyat iskonto miktarı |
| `Qty` | numeric |  | Miktar |
| `RealConsump` | numeric |  | Gerçekleşen tüketim |
| `RealCostAdjustment` | numeric |  | Gerçekleşen maliyet düzeltmesi |
| `RealCostAmount` | numeric |  | Gerçekleşen maliyet |
| `RealQty` | numeric |  | Gerçekleşen miktar |
| `Resource` | nvarchar |  | Kaynak kaydı |
| `SalesAmount` | numeric |  | Satış tutarı |
| `SalesMarkup` | numeric |  | Satış masrafı |
| `SalesPriceModelUsed` | int |  | Kullanılan satış fiyatı modeli |
| `TransDate` | datetime |  | Hareket tarihi |
| `TransRefId` | nvarchar |  | Hareketin bağlı olduğu belge |
| `TransRefType` | int |  | Hareketin bağlı olduğu belge türü |
| `UnitId` | nvarchar |  | Birim kodu |
| `VendId` | nvarchar |  | Satıcı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CollectRefProdId` | [`ProdTable`](#prodtable) | ProdId ile eşleşir |
| `CostGroupId` | [`BOMCostGroup`](#bomcostgroup) | CostGroupId ile eşleşir |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `OprId` | [`RouteOprTable`](#routeoprtable) | OprId ile eşleşir |

## ProdRouteTrans

Üretim operasyon hareketleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `DateWIP`, `PostingCalcIssue`, `PostingCalcIssueOffset`, `PostingWIPIssue`, `PostingWIPValuation`, `ServiceInventDimId`, `ServiceItemId`, `VoucherWIP`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ActivityNumber` | nvarchar |  | Aktivite numarası |
| `Amount` | numeric |  | Tutar |
| `Calculated` | int |  | Hesaplandı |
| `Cancelled` | int |  | İptal edilmiş |
| `CategoryId` | nvarchar |  | Kategori kodu |
| `DateCalc` | datetime |  | Hesaplama günü |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `ErrorCause` | int |  | Hata nedeni |
| `ExecutedPct` | numeric |  | Tamamlanan yüzde |
| `FromTime` | int |  | Başlangıç saati |
| `HourPrice` | numeric |  | Saat fiyatı |
| `Hours` | numeric |  | Saat |
| `IssueLedgerDimension` | bigint |  | Çıkış (tüketim) hesabı |
| `IssueOffsetLedgerDimension` | bigint |  | Çıkış karşı hesabı |
| `JobFinished` | int |  | İş bitti |
| `JobId` | nvarchar |  | İş numarası |
| `JobType` | int |  | İş türü |
| `OprFinished` | int |  | Operasyon bitti |
| `OprId` | nvarchar |  | Operasyon |
| `OprNum` | int |  | Operasyon numarası |
| `OprPriority` | int |  | Operasyon önceliği |
| `PdsCWQtyError` | numeric |  | Hatalı miktar (değişken ağırlık) |
| `PdsCWQtyGood` | numeric |  | Sağlam miktar (değişken ağırlık) |
| `PeriodDate` | datetime |  | Dönem tarihi |
| `ProdUnitId` | nvarchar |  | Üretim birimi |
| `ProjId` | nvarchar |  | Proje |
| `ProjLinePropertyId` | nvarchar |  | Proje satır özelliği |
| `ProjSalesCurrencyId` | nvarchar |  | Proje satış para birimi |
| `ProjSalesPrice` | numeric |  | Proje satış fiyatı |
| `ProjTaxGroupId` | nvarchar |  | Proje vergi grubu |
| `ProjTaxItemGroupId` | nvarchar |  | Proje stok vergi grubu |
| `ProjTransDate` | datetime |  | Proje hareket tarihi |
| `ProjTransId` | nvarchar |  | Proje hareketi numarası |
| `QtyError` | numeric |  | Hatalı miktar |
| `QtyGood` | numeric |  | Sağlam miktar |
| `QtyPrice` | numeric |  | Fiyat miktarı |
| `ResourceGroup` | bigint |  | Kaynak grubu |
| `ToTime` | int |  | Bitiş saati |
| `TransRefId` | nvarchar |  | Hareketin bağlı olduğu belge |
| `TransRefType` | int |  | Hareketin bağlı olduğu belge türü |
| `TransType` | int |  | Hareket türü |
| `Txt` | nvarchar |  | Açıklama metni |
| `VoucherCalc` | nvarchar |  | Hesaplama fişi |
| `WIPIssueLedgerDimension` | bigint |  | Üretimdeki yarı mamul hesabı |
| `WIPValuationLedgerDimension` | bigint |  | Yarı mamul değerleme hesabı |
| `Worker` | bigint |  | Çalışan |
| `WrkCtrId` | nvarchar |  | Kaynak (makine veya işçilik) |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `OprId` | [`RouteOprTable`](#routeoprtable) | OprId ile eşleşir |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | ProjId ile eşleşir |
| `ProjLinePropertyId` | [`ProjLineProperty`](18-proje.md#projlineproperty) | LinePropertyId ile eşleşir |
| `ProjTaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `ProjTaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |
| `WrkCtrId` | [`WrkCtrTable`](#wrkctrtable) | WrkCtrId ile eşleşir |

## ProdIndirectTrans

Üretimin dolaylı maliyet hareketleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `Basis`, `DateEstimation`, `PostingEstimatedIndirectAbsorption`, `PostingEstimatedIndirectAbsorptionOffset`, `PostingIndirectAbsorption`, `PostingIndirectAbsorptionOffset`, `RateSubtype`, `SurchargeSubtype`, `UnitBasedSubtype`, `VoucherEstimation`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Amount` | numeric |  | Tutar |
| `Calculated` | int |  | Hesaplandı |
| `Canceled` | int |  | İptal edildi |
| `Code` | nvarchar |  | Kod |
| `CostGroupId` | nvarchar |  | Maliyet grubu |
| `DateCalc` | datetime |  | Hesaplama günü |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `EstimatedIndirectAbsorpLedgerDimension` | bigint |  | Tahmini dolaylı maliyet hesabı |
| `EstimIndirectAbsorpOffsetLedgerDimension` | bigint |  | Tahmini dolaylı maliyet karşı hesabı |
| `IndirectAbsorptionLedgerDimension` | bigint |  | Dolaylı maliyet hesabı |
| `IndirectAbsorptionOffsetLedgerDimension` | bigint |  | Dolaylı maliyet karşı hesabı |
| `openProdOrder` | int |  | Açık üretim emri |
| `Posted` | int |  | Kaydedildi |
| `TransRefId` | nvarchar |  | Hareketin bağlı olduğu belge |
| `TransRefType` | int |  | Hareketin bağlı olduğu belge türü |
| `Type` | int |  | Tür |
| `VoucherCalc` | nvarchar |  | Hesaplama fişi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CostGroupId` | [`BOMCostGroup`](#bomcostgroup) | CostGroupId ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |

## ProdGroup

Üretim grupları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `LeanWIPServiceClearingLedgerDimension`, `LeanWIPServiceReceiptLedgerDimension`, `PicklistLedgerDimension`, `PickListOffsetLedgerDimension`, `ReceiptLedgerDimension`, `ReceiptOffsetLedgerDimension`, `ReportLedgerDimension`, `ReportOffsetLedgerDimension`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `EstimIndirectAbsorpOffsetLedgerDimension` | bigint |  | Tahmini dolaylı maliyet karşı hesabı |
| `IndirectAbsorptionOffsetLedgerDimension` | bigint |  | Dolaylı maliyet karşı hesabı |
| `IssueLedgerDimension` | bigint |  | Çıkış (tüketim) hesabı |
| `IssueOffsetLedgerDimension` | bigint |  | Çıkış karşı hesabı |
| `Name` | nvarchar |  | Ad |
| `ProdGroupId` | nvarchar |  | Üretim grubu |
| `ResourceIssueLedgerDimension` | bigint |  | Kaynak çıkış hesabı |
| `ResourceIssueOffsetLedgerDimension` | bigint |  | Kaynak çıkış karşı hesabı |
| `WIPIssueLedgerDimension` | bigint |  | Üretimdeki yarı mamul hesabı |
| `WIPValuationLedgerDimension` | bigint |  | Yarı mamul değerleme hesabı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## ProdPool

Üretim havuzları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Name` | nvarchar |  | Ad |
| `ProdPoolId` | nvarchar |  | Üretim havuzu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## ProdParameters

Üretim parametreleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `BOMJournalDrawNegative`, `BOMJournalReducePhysical`, `InventCostProdRecalcMultiBundleSize`, `ItemReservation`, `JournalAcceptError`, `LeanCostEnableFullBatchParallelization`, `LeanCostingTimeBucketPeriod`, `LeanCostingTimeBucketPeriodUnit`, `LeanCostSplitLedgerVoucherTransactions`, `PmfAlertNonStdVersionUsage`, `PmfBurdenCostCategory`, `ProdAutoPurchCollectPerBuyer`, `ProdAutoPurchCollectPerPurchAgreement`, `ProdAutoPurchCollectPerVendor`, `ProdAutoPurchSearchPurchAgreement`, `ProdParamInventDimLookup`, `ProductionFlowDefaultQuantityUnit`, `ProductionFlowDefaultTimeUnit`, `ProductionInstructionDocumentType`, `SkipUpdateOfProdCalcTransWhenPosting`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AutoReportFinished` | int |  | Üretim bitişini otomatik kaydet |
| `InventControlProposal` | int |  | Stok denetim önerisi |
| `Key` | int |  | Anahtar |
| `ProdAutoPickList` | int |  | Otomatik toplama listesi |
| `ProdPostingType` | int |  | Üretim kayıt türü |
| `ProdWHSReleasePolicy` | int |  | Depoya serbest bırakma ilkesi |
| `ProfitSet` | int |  | Kâr ayarı |
| `RouteAutoPickList` | int |  | Rotayı otomatik kaydet |
| `MachineNotRespondingThresholdMins` | int |  | Makine yanıt vermiyor eşiği, dakika |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## ProdTableJour

Üretim emri durum geçmişi

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `Adjustment`, `AmountFinancial`, `AmountPhysical`, `ScrapVoucher`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Canceled` | int |  | İptal edildi |
| `InventTransId` | nvarchar |  | Lot kimliği (stok hareketi bağlantısı) |
| `ItemId` | nvarchar |  | Stok kodu |
| `JournalType` | int |  | Günlük türü |
| `openProdOrder` | int |  | Açık üretim emri |
| `PdsCWBatchErr` | numeric |  | Hatalı parti miktarı (değişken ağırlık) |
| `PdsCWBatchGood` | numeric |  | Sağlam parti miktarı (değişken ağırlık) |
| `ProdId` | nvarchar |  | Üretim emri |
| `QtyError` | numeric |  | Hatalı miktar |
| `QtyGood` | numeric |  | Sağlam miktar |
| `TransDate` | datetime |  | Hareket tarihi |
| `Voucher` | nvarchar |  | Fiş numarası |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `ProdId` | [`ProdTable`](#prodtable) | ProdId ile eşleşir |

## BOMTable

Ürün ağacı (reçete) başlığı

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Approved` | int |  | Onaylandı |
| `Approver` | bigint |  | Onaylayan |
| `BOMId` | nvarchar |  | Ürün ağacı numarası |
| `CheckBOM` | int |  | Ürün ağacını denetle |
| `ItemGroupId` | nvarchar |  | Stok grubu |
| `Name` | nvarchar |  | Ad |
| `PmfBOMFormula` | int |  | Ürün ağacı veya formül |
| `SiteId` | nvarchar |  | Site kodu |
| `EngChgEngineeringBomReference` | nvarchar |  | Mühendislik ürün ağacı referansı |
| `EngChgProductItemRecId` | bigint |  | Mühendislik ürün satırı kaydı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ItemGroupId` | [`InventItemGroup`](13-urun.md#inventitemgroup) | ItemGroupId ile eşleşir |
| `SiteId` | [`InventSite`](14-stok.md#inventsite) | SiteId ile eşleşir |

## BOM

Ürün ağacı satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BOMConsump` | int |  | Malzeme tüketim türü |
| `BOMId` | nvarchar |  | Ürün ağacı numarası |
| `BOMQty` | numeric |  | Ürün ağacındaki miktar |
| `BOMQtySerie` | numeric |  | Miktarın geçerli olduğu seri |
| `BOMType` | int |  | Ürün ağacı satır türü |
| `Calculation` | int |  | Hesaplama |
| `ConfigGroupId` | nvarchar |  | Yapılandırma grubu |
| `Constant` | numeric |  | Sabit miktar |
| `Density` | numeric |  | Yoğunluk |
| `Depth` | numeric |  | Derinlik |
| `EndSchedConsump` | int |  | Planlanan tüketim bitişi |
| `Formula` | int |  | Formül |
| `FromDate` | datetime |  | Başlangıç günü |
| `Height` | numeric |  | Yükseklik |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `ItemBOMId` | nvarchar |  | Stokun ürün ağacı |
| `ItemId` | nvarchar |  | Stok kodu |
| `ItemRouteId` | nvarchar |  | Stokun rotası |
| `LineNum` | numeric |  | Satır numarası |
| `OprNum` | int |  | Operasyon numarası |
| `PDSBaseValue` | nvarchar |  | Temel nitelik değeri |
| `PdsCWQty` | numeric |  | Miktar (değişken ağırlık) |
| `PDSIngredientType` | int |  | İçerik türü |
| `PDSInheritCoProductBatchAttrib` | int |  | Ortak üründe parti niteliğini devral |
| `PDSInheritCoProductShelfLife` | int |  | Ortak üründe raf ömrünü devral |
| `PDSInheritEndItemBatchAttrib` | int |  | Mamulde parti niteliğini devral |
| `PDSInheritEndItemShelfLife` | int |  | Mamulde raf ömrünü devral |
| `PmfFormulaPct` | numeric |  | Formül yüzdesi |
| `PmfPctEnable` | int |  | Yüzde kullanımı açık |
| `PmfPlanGroupId` | nvarchar |  | Plan grubu |
| `PmfPlanGroupPriority` | int |  | Plan grubu önceliği |
| `PmfScalable` | int |  | Ölçeklenebilir |
| `Position` | nvarchar |  | Pozisyon |
| `ProdFlushingPrincip` | int |  | Otomatik tüketim ilkesi |
| `ProjSetSubProdToConsumed` | int |  | Alt üretimi tüketildi say |
| `RoundUp` | int |  | Yukarı yuvarla |
| `RoundUpQty` | numeric |  | Yuvarlama katı |
| `ScrapConst` | numeric |  | Sabit fire |
| `ScrapVar` | numeric |  | Değişken fire yüzdesi |
| `ToDate` | datetime |  | Bitiş günü |
| `UnitId` | nvarchar |  | Birim kodu |
| `VendId` | nvarchar |  | Satıcı |
| `Width` | numeric |  | Genişlik |
| `WrkCtrConsumption` | int |  | Kaynak tüketim katsayısı |
| `LineCreationSequenceNumber` | int |  | Satır oluşturma sırası |
| `EngChgEngineeringBOMRecId` | bigint |  | Mühendislik ürün ağacı kaydı |
| `EngChgEngineeringBomReference` | nvarchar |  | Mühendislik ürün ağacı referansı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BOMId` | [`BOMTable`](#bomtable) | BOMId ile eşleşir |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemBOMId` | [`BOMTable`](#bomtable) | BOMId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `ItemRouteId` | [`RouteTable`](#routetable) | RouteId ile eşleşir |

## BOMVersion

Ürün ağacı sürümleri (stok ve reçete bağı)

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `PdsCWFromQty`, `PdsCWSize`, `PmfBatchSize`, `PmfBulkParent`, `PmfFormulaChangeDate`, `PmfFormulaMultiple`, `PmfFormulaVersionCalculation`, `PmfTypeId`, `EngChgEngineeringBomVersionRecId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Active` | int |  | Etkin |
| `Approved` | int |  | Onaylandı |
| `Approver` | bigint |  | Onaylayan |
| `BOMId` | nvarchar |  | Ürün ağacı numarası |
| `Construction` | int |  | İnşaat işi |
| `FromDate` | datetime |  | Başlangıç günü |
| `FromQty` | numeric |  | Alt miktar sınırı |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `ItemId` | nvarchar |  | Stok kodu |
| `Name` | nvarchar |  | Ad |
| `PmfCoByVarAllow` | int |  | Ortak ürün değişimine izin ver |
| `PmfTotalCostAllocation` | int |  | Toplam maliyet dağıtımı |
| `PmfYieldPct` | numeric |  | Verim yüzdesi |
| `ToDate` | datetime |  | Bitiş günü |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BOMId` | [`BOMTable`](#bomtable) | BOMId ile eşleşir |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |

## BOMCalcTable

Ürün ağacı maliyet hesaplaması

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `BOMCalcType`, `LeanProductionFlowReference`, `PmfBomVersion`, `PmfParentCalcId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PriceCalcId` | nvarchar |  | Fiyat hesaplama kimliği |
| `BOMId` | nvarchar |  | Ürün ağacı numarası |
| `CostCalculationMethod` | int |  | Maliyet hesaplama yöntemi |
| `CostMarkup` | numeric |  | Maliyet masrafı |
| `CostPrice` | numeric |  | Birim maliyet |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `ItemId` | nvarchar |  | Stok kodu |
| `NetWeight` | numeric |  | Net ağırlık |
| `ProfitSet` | int |  | Kâr ayarı |
| `Qty` | numeric |  | Miktar |
| `RouteId` | nvarchar |  | Rota |
| `SalesMarkup` | numeric |  | Satış masrafı |
| `SalesPrice` | numeric |  | Satış fiyatı |
| `TransDate` | datetime |  | Hareket tarihi |
| `UnitId` | nvarchar |  | Birim kodu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BOMId` | [`BOMTable`](#bomtable) | BOMId ile eşleşir |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `RouteId` | [`RouteTable`](#routetable) | RouteId ile eşleşir |

## BOMCalcTrans

Maliyet hesaplamasının satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ConsistOfPrice`, `ConsumptionConstant`, `ConsumptionInvent`, `ConsumptionVariable`, `CostMarkupQty`, `CostPriceFallBackVersion`, `CostPriceQty`, `CostPriceUnit`, `Infolog`, `NetWeightQty`, `NumOfSeries`, `ParentBOMCalcTrans`, `RouteLevel`, `SalesMarkupQty`, `SalesPriceFallBackVersion`, `SalesPriceQty`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BOM` | int |  | Ürün ağacı |
| `CalcGroupId` | nvarchar |  | Hesaplama grubu |
| `CalcType` | int |  | Hesaplama türü |
| `ConsumpType` | int |  | Tüketim türü |
| `CostGroupId` | nvarchar |  | Maliyet grubu |
| `CostMarkup` | numeric |  | Maliyet masrafı |
| `CostPrice` | numeric |  | Birim maliyet |
| `CostPriceModelUsed` | int |  | Kullanılan maliyet fiyatı modeli |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `InventDimStr` | nvarchar |  | Stok boyutlarının metni |
| `Level` | int |  | Düzey |
| `LineNum` | numeric |  | Satır numarası |
| `OprId` | nvarchar |  | Operasyon |
| `OprNum` | int |  | Operasyon numarası |
| `OprNumNext` | int |  | Sonraki operasyon numarası |
| `OprPriority` | int |  | Operasyon önceliği |
| `PriceCalcId` | nvarchar |  | Fiyat hesaplama kimliği |
| `PriceDiscQty` | numeric |  | Fiyat iskonto miktarı |
| `Qty` | numeric |  | Miktar |
| `Resource` | nvarchar |  | Kaynak kaydı |
| `SalesMarkup` | numeric |  | Satış masrafı |
| `SalesPrice` | numeric |  | Satış fiyatı |
| `SalesPriceModelUsed` | int |  | Kullanılan satış fiyatı modeli |
| `SalesPriceUnit` | numeric |  | Satış fiyatı birimi |
| `TransDate` | datetime |  | Hareket tarihi |
| `UnitId` | nvarchar |  | Birim kodu |
| `VendId` | nvarchar |  | Satıcı |
| `CostCalculationMethod` | int |  | Maliyet hesaplama yöntemi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CostGroupId` | [`BOMCostGroup`](#bomcostgroup) | CostGroupId ile eşleşir |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `OprId` | [`RouteOprTable`](#routeoprtable) | OprId ile eşleşir |

## BOMCostGroup

Maliyet grupları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `CostGroupBehavior`, `CostGroupType`, `TypeDefault`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CostGroupId` | nvarchar |  | Maliyet grubu |
| `Name` | nvarchar |  | Ad |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## RouteTable

Üretim rotaları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Approved` | int |  | Onaylandı |
| `Approver` | bigint |  | Onaylayan |
| `CheckRoute` | int |  | Rotayı denetle |
| `ItemGroupId` | nvarchar |  | Stok grubu |
| `Name` | nvarchar |  | Ad |
| `RouteId` | nvarchar |  | Rota |
| `EngChgProductItemRecId` | bigint |  | Mühendislik ürün satırı kaydı |
| `EngChgEngineeringReferenceId` | nvarchar |  | Mühendislik referansı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ItemGroupId` | [`InventItemGroup`](13-urun.md#inventitemgroup) | ItemGroupId ile eşleşir |

## Route

Rotanın operasyon sırası

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `EngChgEngineeringRouteRecId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccError` | numeric |  | Birikmiş hata |
| `ErrorPct` | numeric |  | Hatalı üretim yüzdesi |
| `JobPayType` | int |  | İş ödeme türü |
| `Level` | int |  | Düzey |
| `LinkType` | int |  | Bağlantı türü |
| `OprId` | nvarchar |  | Operasyon |
| `OprNum` | int |  | Operasyon numarası |
| `OprNumNext` | int |  | Sonraki operasyon numarası |
| `OprPriority` | int |  | Operasyon önceliği |
| `RouteId` | nvarchar |  | Rota |
| `EngChgEngineeringReferenceId` | nvarchar |  | Mühendislik referansı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `OprId` | [`RouteOprTable`](#routeoprtable) | OprId ile eşleşir |
| `RouteId` | [`RouteTable`](#routetable) | RouteId ile eşleşir |

## RouteVersion

Rota sürümleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `EngChgEngineeringRouteVersionRecId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Active` | int |  | Etkin |
| `Approved` | int |  | Onaylandı |
| `Approver` | bigint |  | Onaylayan |
| `Construction` | int |  | İnşaat işi |
| `FromDate` | datetime |  | Başlangıç günü |
| `FromQty` | numeric |  | Alt miktar sınırı |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `ItemId` | nvarchar |  | Stok kodu |
| `Name` | nvarchar |  | Ad |
| `RouteId` | nvarchar |  | Rota |
| `ToDate` | datetime |  | Bitiş günü |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `RouteId` | [`RouteTable`](#routetable) | RouteId ile eşleşir |

## RouteOprTable

Operasyon tanımları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Name` | nvarchar |  | Ad |
| `OprId` | nvarchar |  | Operasyon |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## RouteOpr

Operasyonun süre ve kaynak ilişkileri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SetUpCategoryId` | nvarchar |  | Hazırlık maliyet kategorisi |
| `ConfigId` | nvarchar |  | Yapılandırma kodu |
| `Formula` | int |  | Formül |
| `FormulaFactor1` | numeric |  | Formül katsayısı 1 |
| `ItemCode` | int |  | Stok kapsamı (tek, grup, hepsi) |
| `ItemRelation` | nvarchar |  | Stok ilişkisi (stok veya grup) |
| `OprId` | nvarchar |  | Operasyon |
| `ProcessCategoryId` | nvarchar |  | İşlem kategorisi |
| `ProcessPerQty` | numeric |  | İşlem başına miktar |
| `ProcessTime` | numeric |  | İşlem süresi |
| `PropertyId` | nvarchar |  | Özellik |
| `QtyCategoryId` | nvarchar |  | Miktar maliyet kategorisi |
| `QueueTimeAfter` | numeric |  | Sonraki kuyruk süresi |
| `QueueTimeBefore` | numeric |  | Önceki kuyruk süresi |
| `RouteCode` | int |  | Rota kodu |
| `RouteGroupId` | nvarchar |  | Rota grubu |
| `RouteRelation` | nvarchar |  | Rota ilişkisi |
| `RouteType` | int |  | Rota türü |
| `SetupTime` | numeric |  | Hazırlık süresi |
| `SiteId` | nvarchar |  | Site kodu |
| `ToHours` | numeric |  | Saate çevrim katsayısı |
| `TransferBatch` | numeric |  | Aktarım toplu işi |
| `TranspTime` | numeric |  | Taşıma süresi |
| `WrkCtrIdCost` | nvarchar |  | Maliyet kaynağı |
| `EngChgEngineeringReferenceId` | nvarchar |  | Mühendislik referansı |
| `EngChgEngineeringRouteOprRecId` | bigint |  | Mühendislik rotasındaki operasyon |
| `DelayNotificationThresholdPercent` | numeric |  | Gecikme bildirimi eşiği, yüzde |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SetUpCategoryId` | [`RouteCostCategory`](#routecostcategory) | CostCategoryId ile eşleşir |
| `OprId` | [`RouteOprTable`](#routeoprtable) | OprId ile eşleşir |
| `ProcessCategoryId` | [`RouteCostCategory`](#routecostcategory) | CostCategoryId ile eşleşir |
| `SiteId` | [`InventSite`](14-stok.md#inventsite) | SiteId ile eşleşir |
| `WrkCtrIdCost` | [`WrkCtrTable`](#wrkctrtable) | WrkCtrId ile eşleşir |

## RouteGroup

Rota grupları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `AutoProcessTime`, `AutoQty`, `AutoSetUpTime`, `ReportFinishOpr`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CalcProc` | int |  | İşlem süresinden maliyet hesapla |
| `CalcQty` | int |  | Miktardan maliyet hesapla |
| `CalcSetUp` | int |  | Hazırlık süresinden maliyet hesapla |
| `Name` | nvarchar |  | Ad |
| `RouteGroupId` | nvarchar |  | Rota grubu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## RouteCostCategory

Rota maliyet kategorileri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CostCategoryId` | nvarchar |  | Maliyet kategorisi |
| `CostGroupId` | nvarchar |  | Maliyet grubu |
| `CostPrice` | numeric |  | Birim maliyet |
| `ResourceIssueLedgerDimension` | bigint |  | Kaynak çıkış hesabı |
| `ResourceIssueOffsetLedgerDimension` | bigint |  | Kaynak çıkış karşı hesabı |
| `WIPIssueLedgerDimension` | bigint |  | Üretimdeki yarı mamul hesabı |
| `WIPValuationLedgerDimension` | bigint |  | Yarı mamul değerleme hesabı |
| `Worker` | bigint |  | Çalışan |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CostGroupId` | [`BOMCostGroup`](#bomcostgroup) | CostGroupId ile eşleşir |

## RouteCostCategoryPrice

Maliyet kategorisi fiyatları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `CostingVersionStatus`, `LineId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CostCategoryId` | nvarchar |  | Maliyet kategorisi |
| `FromDate` | datetime |  | Başlangıç günü |
| `InventSiteId` | nvarchar |  | Site (tesis) |
| `Price` | numeric |  | Fiyat |
| `VersionId` | nvarchar |  | Sürüm kodu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CostCategoryId` | [`RouteCostCategory`](#routecostcategory) | CostCategoryId ile eşleşir |
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | SiteId ile eşleşir |

## WrkCtrTable

Kaynaklar (makine, işçilik)

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SetUpCategoryId` | nvarchar |  | Hazırlık maliyet kategorisi |
| `BottleneckResource` | int |  | Darboğaz kaynağı mı? |
| `Capacity` | numeric |  | Kapasite |
| `CapacityBatch` | numeric |  | Parti kapasitesi |
| `CapLimited` | int |  | Kapasite sınırlı mı? |
| `CapUnit` | int |  | Kapasite birimi |
| `Created` | datetime |  | Oluşturulma zamanı |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `EffectivityPct` | numeric |  | Verim yüzdesi |
| `ErrorPct` | numeric |  | Hatalı üretim yüzdesi |
| `Exclusive` | int |  | Aynı anda tek iş mi alır? |
| `IsIndividualResource` | int |  | Tek kaynak mı? |
| `Name` | nvarchar |  | Ad |
| `OperationSchedPct` | numeric |  | Operasyon çizelgeleme yüzdesi |
| `PMFSequenceGroupId` | nvarchar |  | Sıralama grubu |
| `ProcessCategoryId` | nvarchar |  | İşlem kategorisi |
| `ProcessPerQty` | numeric |  | İşlem başına miktar |
| `ProcessTime` | numeric |  | İşlem süresi |
| `PropertyLimited` | int |  | Özellik sınırlı mı? |
| `QtyCategoryId` | nvarchar |  | Miktar maliyet kategorisi |
| `QueueTimeAfter` | numeric |  | Sonraki kuyruk süresi |
| `QueueTimeBefore` | numeric |  | Önceki kuyruk süresi |
| `ResourceIssueLedgerDimension` | bigint |  | Kaynak çıkış hesabı |
| `ResourceIssueOffsetLedgerDimension` | bigint |  | Kaynak çıkış karşı hesabı |
| `RouteGroupId` | nvarchar |  | Rota grubu |
| `SetupTime` | numeric |  | Hazırlık süresi |
| `ToHours` | numeric |  | Saate çevrim katsayısı |
| `TransferBatch` | numeric |  | Aktarım toplu işi |
| `TranspTime` | numeric |  | Taşıma süresi |
| `VendId` | nvarchar |  | Satıcı |
| `WIPIssueLedgerDimension` | bigint |  | Üretimdeki yarı mamul hesabı |
| `WIPValuationLedgerDimension` | bigint |  | Yarı mamul değerleme hesabı |
| `Worker` | bigint |  | Çalışan |
| `WrkCtrId` | nvarchar |  | Kaynak (makine veya işçilik) |
| `WrkCtrType` | int |  | Kaynak türü (makine, kişi, araç) |
| `MachineNotRespondingThresholdMins` | int |  | Makine yanıt vermiyor eşiği, dakika |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SetUpCategoryId` | [`RouteCostCategory`](#routecostcategory) | CostCategoryId ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `ProcessCategoryId` | [`RouteCostCategory`](#routecostcategory) | CostCategoryId ile eşleşir |

## WrkCtrResourceGroup

Kaynak grupları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `IsWorkCell`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `InputInventLocationId` | nvarchar |  | Giriş deposu |
| `InputWMSLocationId` | nvarchar |  | Giriş konumu |
| `OutputInventLocationId` | nvarchar |  | Çıkış deposu kodu |
| `OutputWMSLocationId` | nvarchar |  | Çıkış konumu |
| `ProdUnitId` | nvarchar |  | Üretim birimi |
| `SiteId` | nvarchar |  | Site kodu |
| `WrkCtrId` | nvarchar |  | Kaynak (makine veya işçilik) |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `InputInventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | InventLocationId ile eşleşir |
| `OutputInventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | InventLocationId ile eşleşir |
| `SiteId` | [`InventSite`](14-stok.md#inventsite) | SiteId ile eşleşir |
| `WrkCtrId` | [`WrkCtrTable`](#wrkctrtable) | WrkCtrId ile eşleşir |

## WrkCtrResourceGroupResource

Kaynak grubundaki kaynaklar

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CalendarId` | nvarchar |  | Takvim |
| `InputInventLocationId` | nvarchar |  | Giriş deposu |
| `InputWMSLocationId` | nvarchar |  | Giriş konumu |
| `ResourceGroup` | bigint |  | Kaynak grubu |
| `ValidFrom` | datetime |  | Geçerlilik başlangıcı |
| `ValidTo` | datetime |  | Geçerlilik sonu |
| `WrkCtrId` | nvarchar |  | Kaynak (makine veya işçilik) |
| `OutputInventLocationId` | nvarchar |  | Çıkış deposu kodu |
| `OutputWMSLocationId` | nvarchar |  | Çıkış konumu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `InputInventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | InventLocationId ile eşleşir |
| `WrkCtrId` | [`WrkCtrTable`](#wrkctrtable) | WrkCtrId ile eşleşir |
| `OutputInventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | InventLocationId ile eşleşir |

## WrkCtrCapRes

Kapasite rezervasyonları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `EndTime`, `LoadType`, `OrigJobRecId`, `Timestamp`, `WrkCtrLoadPct`, `WrkCtrSec`, `RecordState`, `RecordStateSessionId`, `RecordStateSessionLoginDateTime`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `IntvMth` | int |  | Aralık (ay) |
| `IntvQr` | int |  | Aralık (üç ay) |
| `IntvWk` | int |  | Aralık (hafta) |
| `JobId` | nvarchar |  | İş numarası |
| `JobType` | int |  | İş türü |
| `Locked` | int |  | Kilitli |
| `OprNum` | int |  | Operasyon numarası |
| `OprPriority` | int |  | Operasyon önceliği |
| `PlanVersion` | bigint |  | Plan sürümü |
| `PropertyId` | nvarchar |  | Özellik |
| `RefId` | nvarchar |  | Referans numarası |
| `RefType` | int |  | Referans türü bilgisi |
| `StartTime` | int |  | Başlama saati |
| `TransDate` | datetime |  | Hareket tarihi |
| `WrkCtrId` | nvarchar |  | Kaynak (makine veya işçilik) |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `WrkCtrId` | [`WrkCtrTable`](#wrkctrtable) | WrkCtrId ile eşleşir |

## WrkCtrCapability

Kaynak yetenekleri

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `Name` | nvarchar |  | Ad |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## WorkCalendarTable

Çalışma takvimleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `BasicCalendarId`, `StandardWorkDayHours`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CalendarId` | nvarchar |  | Takvim |
| `Name` | nvarchar |  | Ad |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## WorkCalendarDate

Takvim günleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ClosedForPickup`, `WorkTimeControl`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CalendarId` | nvarchar |  | Takvim |
| `Name` | nvarchar |  | Ad |
| `TransDate` | datetime |  | Hareket tarihi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CalendarId` | [`WorkCalendarTable`](#workcalendartable) | CalendarId ile eşleşir |

## WorkCalendarDateLine

Günün çalışma saatleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `Effectivity`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CalendarId` | nvarchar |  | Takvim |
| `FromTime` | int |  | Başlangıç saati |
| `PropertyId` | nvarchar |  | Özellik |
| `ToTime` | int |  | Bitiş saati |
| `TransDate` | datetime |  | Hareket tarihi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CalendarId` | [`WorkCalendarTable`](#workcalendartable) | CalendarId ile eşleşir |

## WorkTimeTable

Çalışma süresi şablonları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ClosedForPickupFriday`, `ClosedForPickupMonday`, `ClosedForPickupSaturday`, `ClosedForPickupSunday`, `ClosedForPickupThursday`, `ClosedForPickupTuesday`, `ClosedForPickupWednesday`, `WorkTimeId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Name` | nvarchar |  | Ad |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## PmfFormulaCoBy

Formülün ortak ve yan ürünleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `BOMVersionRefRecId`, `CostAllocationAmt`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BOMId` | nvarchar |  | Ürün ağacı numarası |
| `BurdenType` | int |  | Genel gider türü |
| `CoByQty` | numeric |  | Ortak veya yan ürün miktarı |
| `CoByQtySerie` | numeric |  | Ortak ürün miktarının geçerli olduğu seri |
| `CostAllocation` | int |  | Maliyet dağıtımı |
| `CostAllocationPct` | numeric |  | Maliyet dağıtım yüzdesi |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `ItemId` | nvarchar |  | Stok kodu |
| `LineNum` | numeric |  | Satır numarası |
| `PdsCWQty` | numeric |  | Miktar (değişken ağırlık) |
| `ProductType` | int |  | Ürün türü |
| `RoundUp` | int |  | Yukarı yuvarla |
| `RoundUpQty` | numeric |  | Yuvarlama katı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BOMId` | [`BOMTable`](#bomtable) | BOMId ile eşleşir |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |

## PmfProdCoBy

Üretim emrinin ortak ve yan ürünleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `CoByRefRecId`, `OverheadAmt`, `QtyCoByCalc`, `QtyCoByStUp`, `RemainCoByPhysical`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BackorderStatus` | int |  | Bekleyen sipariş durumu |
| `BurdenType` | int |  | Genel gider türü |
| `CalcDate` | datetime |  | Hesaplama tarihi |
| `CoByQty` | numeric |  | Ortak veya yan ürün miktarı |
| `CoByQtySerie` | numeric |  | Ortak ürün miktarının geçerli olduğu seri |
| `CostAllocation` | int |  | Maliyet dağıtımı |
| `CostAllocationPct` | numeric |  | Maliyet dağıtım yüzdesi |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `EndConsump` | int |  | Bitiş tüketim tarihi |
| `FinishedDate` | datetime |  | Bitiş günü |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `InventRefId` | nvarchar |  | Referans belge numarası |
| `InventRefTransId` | nvarchar |  | Referans lot kimliği |
| `InventRefType` | int |  | Referans türü |
| `InventTransId` | nvarchar |  | Lot kimliği (stok hareketi bağlantısı) |
| `ItemId` | nvarchar |  | Stok kodu |
| `PdsCWInventCalc` | numeric |  | Hesaplanan stok miktarı (değişken ağırlık) |
| `PdsCWInventStup` | numeric |  | Başlatılan stok miktarı (değişken ağırlık) |
| `PdsCWQty` | numeric |  | Miktar (değişken ağırlık) |
| `PdsCWRemainPhysical` | numeric |  | Fiziksel kalan miktar (değişken ağırlık) |
| `ProdId` | nvarchar |  | Üretim emri |
| `ProductType` | int |  | Ürün türü |
| `RealDate` | datetime |  | Gerçekleşme tarihi |
| `ReqPlanIdSched` | nvarchar |  | Çizelgeleme planı |
| `ReqPOId` | nvarchar |  | Planlı sipariş numarası |
| `RoundUp` | int |  | Yukarı yuvarla |
| `RoundUpQty` | numeric |  | Yuvarlama katı |
| `StUpDate` | datetime |  | Başlatma tarihi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `ProdId` | [`ProdTable`](#prodtable) | ProdId ile eşleşir |

## KanbanRule

Kanban kuralları

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `AllowDeviatingQuantity`, `CardAssignmentType`, `CardsNumberSequence`, `HandlingUnitEmptyPolicy`, `KanbanFlow`, `KanbanType`, `MaximumAlertLevel`, `MaximumDeviatingQuantity`, `MinimumAlertLevel`, `MinimumDeviatingQuantity`, `PrintCardWithPickingList`, `PrintInstructionsOnCard`, `PrintKanbanAutomatically`, `ReplacingKanbanRule`, `ReplenishmentStrategy`, `TriggerLevel`, `UrgencyLevel`, `UsesCirculatingCards`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LegalEntity` | bigint |  | Şirket (tüzel kişi) |
| `Quantity` | numeric |  | Adet miktarı |
| `RuleId` | nvarchar |  | Kural |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## Kanban

Kanbanlar

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `BOMDataAreaId`, `CurrentJob`, `EmptiedDateTime`, `Express`, `FirstPlanActivityName`, `KanbanCardId`, `KanbanId`, `KanbanRule`, `LastPlanActivityName`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BOMId` | nvarchar |  | Ürün ağacı numarası |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DueDateTime` | datetime |  | Son tarih ve saat |
| `ExpectedDateTime` | datetime |  | Beklenen tarih ve saat |
| `InventDimDataAreaId` | nvarchar |  | Stok boyutunun şirketi |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `InventTransDataAreaId` | nvarchar |  | Lotun şirketi |
| `InventTransId` | nvarchar |  | Lot kimliği (stok hareketi bağlantısı) |
| `ItemDataAreaId` | nvarchar |  | Stokun şirketi |
| `ItemId` | nvarchar |  | Stok kodu |
| `LegalEntity` | bigint |  | Şirket (tüzel kişi) |
| `Manual` | int |  | Elle |
| `QuantityOrdered` | numeric |  | Sipariş edilen adet |
| `QuantityReceived` | numeric |  | Teslim alınan adet |
| `Status` | int |  | Durum |
| `Type` | int |  | Tür |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BOMId` | [`BOMTable`](#bomtable) | BOMId ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |

## KanbanJob

Kanban işleri

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `ActualEndDateTime`, `ActualPreparedDateTime`, `ActualStartDateTime`, `Executable`, `InventLocationDataAreaId`, `IssueInventDimDataAreaId`, `IssueInventDimId`, `IssueInventTransDataAreaId`, `IssueInventTransId`, `Kanban`, `LeanProductionFlowActivity`, `LeanScheduleGroupColor`, `LeanScheduleGroupName`, `LeanScheduleItemRatio`, `PlanActivityName`, `QuantityScrapped`, `WMSLocationDataAreaId`, `WorkCell`, `LoadPercent`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DueDateTime` | datetime |  | Son tarih ve saat |
| `ExpectedDateTime` | datetime |  | Beklenen tarih ve saat |
| `InventDimDataAreaId` | nvarchar |  | Stok boyutunun şirketi |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `InventLocationId` | nvarchar |  | Depo |
| `InventTransDataAreaId` | nvarchar |  | Lotun şirketi |
| `InventTransId` | nvarchar |  | Lot kimliği (stok hareketi bağlantısı) |
| `QuantityOrdered` | numeric |  | Sipariş edilen adet |
| `QuantityReceived` | numeric |  | Teslim alınan adet |
| `Sequence` | int |  | Sıra |
| `SourceDocumentHeader` | bigint |  | Kaynak belge |
| `Status` | int |  | Durum |
| `Type` | int |  | Tür |
| `WMSLocationId` | nvarchar |  | Depo konumu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `InventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | InventLocationId ile eşleşir |
| `SourceDocumentHeader` | [`SourceDocumentHeader`](01-genel-muhasebe.md#sourcedocumentheader) | RecId ile eşleşir |
| `WMSLocationId` | [`WMSLocation`](15-depo.md#wmslocation) | wMSLocationId ile eşleşir |

## PlanActivity

Yalın üretim plan aktiviteleri

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `ActivityTime`, `FreightedBy`, `OnHandUpdate`, `PlanActivityId`, `PlanActivityType`, `AutoCompleteKanban`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LegalEntity` | bigint |  | Şirket (tüzel kişi) |
| `Name` | nvarchar |  | Ad |
| `OperatingUnit` | bigint |  | İşletme birimi |
| `PlanReference` | bigint |  | Plan referansı |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## CostSheetTable

Maliyet tablosu

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SheetId` | nvarchar |  | Maliyet sayfası kodu |
| `SessionId` | int |  | Oturum |
| `SessionLoginDateTime` | datetime |  | Oturum açma zamanı |
| `UserId` | nvarchar |  | Kullanıcı kodu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## CostSheetNodeTable

Maliyet tablosunun düğümleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `CalculationFactorPerItem`, `CalculationRateSubtype`, `CalculationSurchargeSubtype`, `CalculationUnitBasedSubtype`, `NodeId`, `ParentNodeId`, `Total`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar |  | Kod |
| `CostGroupId` | nvarchar |  | Maliyet grubu |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `Description` | nvarchar |  | Açıklama |
| `EstimatedIndirectAbsorpLedgerDimension` | bigint |  | Tahmini dolaylı maliyet hesabı |
| `EstimIndirectAbsorpOffsetLedgerDimension` | bigint |  | Tahmini dolaylı maliyet karşı hesabı |
| `Header` | int |  | Başlık |
| `IndirectAbsorptionLedgerDimension` | bigint |  | Dolaylı maliyet hesabı |
| `IndirectAbsorptionOffsetLedgerDimension` | bigint |  | Dolaylı maliyet karşı hesabı |
| `Level` | int |  | Düzey |
| `LineNum` | int |  | Satır numarası |
| `PriceType` | int |  | Fiyat türü |
| `SheetId` | nvarchar |  | Maliyet sayfası kodu |
| `Type` | int |  | Tür |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CostGroupId` | [`BOMCostGroup`](#bomcostgroup) | CostGroupId ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |

## CostingVersion

Maliyetlendirme sürümleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `AllowCost`, `AllowPurch`, `AllowSales`, `BlockActivation`, `BOMCalcExplosionMode`, `BOMCalcFallBack`, `BOMCalcRestrict`, `BOMCalcRun`, `BOMCostPriceModel`, `BOMCostProfitSet`, `BOMFallBackVersion`, `DefaultDate`, `LastActivation`, `LastUpdate`, `PurchCalcRun`, `PurchPriceModel`, `RecordRestrict`, `RoundOffCalculation`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Blocked` | int |  | Bloke durumu |
| `CostingType` | int |  | Maliyetlendirme türü |
| `InventSiteId` | nvarchar |  | Site (tesis) |
| `Name` | nvarchar |  | Ad |
| `PriceAllocateMarkup` | int |  | Fiyata masraf dağıt |
| `VersionId` | nvarchar |  | Sürüm kodu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | SiteId ile eşleşir |

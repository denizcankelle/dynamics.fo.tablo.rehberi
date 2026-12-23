# Ana Planlama Modülü

[← Ana sayfa](../README.md) · 20 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`ReqPlanVersion`](#reqplanversion) | Plan sürümleri | 3 |
| [`ReqPlan`](#reqplan) | Ana planlar | 6 |
| [`ReqPO`](#reqpo) | Planlı siparişler | 43 |
| [`ReqTrans`](#reqtrans) | İhtiyaç ve karşılama hareketleri | 57 |
| [`ReqTransCov`](#reqtranscov) | İhtiyaç ile karşılamanın eşleşmesi | 7 |
| [`ReqGroup`](#reqgroup) | Karşılama grupları | 16 |
| [`ReqItemTable`](#reqitemtable) | Stokun karşılama ayarları | 43 |
| [`ReqItemJournalTable`](#reqitemjournaltable) | Emniyet stoku günlüğü başlığı | 17 |
| [`ReqItemJournalTrans`](#reqitemjournaltrans) | Emniyet stoku günlüğü satırları | 9 |
| [`ReqSafetyKey`](#reqsafetykey) | Emniyet stoku anahtarları | 4 |
| [`ReqSitePolicy`](#reqsitepolicy) | Site bazında planlama ayarları | 3 |
| [`ReqParameters`](#reqparameters) | Ana planlama parametreleri | 3 |
| [`ReqDemPlanForecast`](#reqdemplanforecast) | Talep tahmini kayıtları | 12 |
| [`ReqIntercompanyPlanningGroup`](#reqintercompanyplanninggroup) | Şirketler arası planlama grupları | 3 |
| [`ForecastSales`](#forecastsales) | Satış tahminleri | 47 |
| [`ForecastPurch`](#forecastpurch) | Satınalma tahminleri | 36 |
| [`ForecastInvent`](#forecastinvent) | Stok tahminleri | 10 |
| [`ForecastModel`](#forecastmodel) | Tahmin modelleri | 8 |
| [`ForecastItemAllocation`](#forecastitemallocation) | Stok dağıtım anahtarları | 3 |
| [`ReqPeggingAssignment`](#reqpeggingassignment) | Planlamada sabitlenen eşleşmeler | 5 |

## ReqPlanVersion

Plan sürümleri

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `ReqPlanDataAreaId`, `LastCostCalculationDateTime`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Active` | int |  | Etkin |
| `ReqPlanId` | nvarchar |  | Ana plan |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## ReqPlan

Ana planlar

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ForecastReduceType`, `MCRReqPlanIdContinuity`, `UseForecastDemand`, `UseForecastSupply`, `MPSPlanFilter`, `MPSPlanFilterSerialized`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ForecastModelId` | nvarchar |  | Tahmin modeli |
| `Name` | nvarchar |  | Ad |
| `PlanType` | int |  | Plan türü |
| `ReqPlanId` | nvarchar |  | Ana plan |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ForecastModelId` | [`ForecastModel`](#forecastmodel) | ModelId ile eşleşir |

## ReqPO

Planlı siparişler

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BOMRouteCreated` | int |  | Ürün ağacı ve rota oluşturuldu |
| `CalendarDays` | int |  | Takvim günü olarak süre |
| `CostAmount` | numeric |  | Maliyet tutarı |
| `CovInventDimId` | nvarchar |  | Karşılama stok boyutu |
| `IntvMth` | int |  | Aralık (ay) |
| `IntvQr` | int |  | Aralık (üç ay) |
| `IntvWk` | int |  | Aralık (hafta) |
| `IsDerivedDirectly` | int |  | Doğrudan türetildi mi? |
| `IsForecastPurch` | int |  | Satınalma tahmini mi? |
| `ItemBomId` | nvarchar |  | Stokun ürün ağacı |
| `ItemBuyerGroupId` | nvarchar |  | Alıcı grubu kodu |
| `ItemGroupId` | nvarchar |  | Stok grubu |
| `ItemId` | nvarchar |  | Stok kodu |
| `ItemRouteId` | nvarchar |  | Stokun rotası |
| `LeadTime` | int |  | Tedarik süresi |
| `PdsCWReqQty` | numeric |  | İhtiyaç miktarı (değişken ağırlık) |
| `PlanVersion` | bigint |  | Plan sürümü |
| `PmfBulkOrd` | int |  | Dökme emir |
| `PmfPlanningItemId` | nvarchar |  | Planlama stoku |
| `PMFSequenced` | int |  | Sıralandı |
| `PmfYieldPct` | numeric |  | Verim yüzdesi |
| `Product` | bigint |  | Ürün |
| `PurchId` | nvarchar |  | Satınalma siparişi numarası |
| `PurchQty` | numeric |  | Satınalma miktarı |
| `PurchUnit` | nvarchar |  | Satınalma birimi |
| `Qty` | numeric |  | Miktar |
| `RefId` | nvarchar |  | Referans numarası |
| `RefType` | int |  | Referans türü bilgisi |
| `ReqDate` | datetime |  | İhtiyaç tarihi |
| `ReqDateDlv` | datetime |  | İstenen teslim tarihi |
| `ReqDateOrder` | datetime |  | İstenen sipariş tarihi |
| `ReqPOStatus` | int |  | Planlı sipariş durumu |
| `ReqTime` | int |  | İhtiyaç saati |
| `ReqTimeOrder` | int |  | Sipariş saati |
| `RouteJobsUpdated` | int |  | Rota işleri güncellendi |
| `SchedFromDate` | datetime |  | Plan başlangıcı |
| `SchedMethod` | int |  | Planlama yöntemi |
| `SchedToDate` | datetime |  | Plan bitişi |
| `TransferId` | nvarchar |  | Transfer emri numarası |
| `VendGroupId` | nvarchar |  | Satıcı grubu kodu |
| `VendId` | nvarchar |  | Satıcı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CovInventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemBuyerGroupId` | [`InventBuyerGroup`](13-urun.md#inventbuyergroup) | Group ile eşleşir |
| `ItemGroupId` | [`InventItemGroup`](13-urun.md#inventitemgroup) | ItemGroupId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `ItemRouteId` | [`RouteTable`](16-uretim.md#routetable) | RouteId ile eşleşir |
| `PmfPlanningItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `Product` | [`EcoResProduct`](13-urun.md#ecoresproduct) | RecId ile eşleşir |
| `PurchId` | [`PurchTable`](12-satinalma.md#purchtable) | PurchId ile eşleşir |
| `TransferId` | [`InventTransferTable`](14-stok.md#inventtransfertable) | TransferId ile eşleşir |
| `VendGroupId` | [`VendGroup`](05-satici.md#vendgroup) | VendGroup ile eşleşir |

## ReqTrans

İhtiyaç ve karşılama hareketleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ActionDate` | datetime |  | İşlem tarihi (planlama önerisi) |
| `ActionDays` | int |  | Öne veya geriye alma günü |
| `ActionMarked` | int |  | İşlem için işaretli |
| `ActionQtyAdd` | numeric |  | İşlem miktarı artışı |
| `ActionType` | int |  | İşlem türü |
| `BOMRefRecId` | bigint |  | Ürün ağacı satırının kaydı |
| `BOMType` | int |  | Ürün ağacı satır türü |
| `CovInventDimId` | nvarchar |  | Karşılama stok boyutu |
| `CovQty` | numeric |  | Karşılama miktarı |
| `CustAccountId` | nvarchar |  | Müşteri hesap numarası |
| `CustGroupId` | nvarchar |  | Müşteri grubu kodu |
| `Direction` | int |  | Yön |
| `FuturesDate` | datetime |  | İleri tarih |
| `FuturesDays` | int |  | İleri tarih farkı (gün) |
| `FuturesMarked` | int |  | İleri tarih işaretli |
| `FuturesTime` | int |  | İleri tarih saati |
| `IntercompanyPlannedOrder` | bigint |  | Şirketler arası planlı sipariş |
| `InventTransOrigin` | bigint |  | Stok hareketinin kaynağı |
| `IsDelayed` | int |  | Gecikmiş mi? |
| `IsDerivedDirectly` | int |  | Doğrudan türetildi mi? |
| `IsForecastPurch` | int |  | Satınalma tahmini mi? |
| `ItemBomId` | nvarchar |  | Stokun ürün ağacı |
| `ItemId` | nvarchar |  | Stok kodu |
| `ItemRouteId` | nvarchar |  | Stokun rotası |
| `Keep` | int |  | Sakla |
| `LastPlanRecId` | bigint |  | Son plan kaydı |
| `Level` | int |  | Düzey |
| `MarkingRefInventTransOrigin` | bigint |  | İşaretlenen stok hareketi |
| `MCRPriceTimeFence` | int |  | Fiyat süre sınırı |
| `OpenStatus` | int |  | Açık durumu |
| `OprNum` | int |  | Operasyon numarası |
| `OriginalQuantity` | numeric |  | İlk miktar |
| `PdsExpiryDate` | datetime |  | Partinin son kullanma tarihi |
| `PdsSellableDays` | int |  | Satılabilir gün sayısı |
| `PlanVersion` | bigint |  | Plan sürümü |
| `PmfActionQtyAdd` | numeric |  | İşlem miktarı artışı (proses) |
| `PmfCoByRefRecId` | bigint |  | Ortak ürün satırının kaydı |
| `PmfPlanGroupId` | nvarchar |  | Plan grubu |
| `PmfPlanGroupPrimaryIssue` | int |  | Plan grubunda birincil çıkış |
| `PmfPlanGroupPriority` | int |  | Plan grubu önceliği |
| `PmfPlanningItemId` | nvarchar |  | Planlama stoku |
| `PmfPlanPriorityCurrent` | int |  | Geçerli plan önceliği |
| `Priority` | int |  | Öncelik |
| `Qty` | numeric |  | Miktar |
| `RefId` | nvarchar |  | Referans numarası |
| `RefType` | int |  | Referans türü bilgisi |
| `ReqDate` | datetime |  | İhtiyaç tarihi |
| `ReqDateDlvOrig` | datetime |  | İlk istenen teslim tarihi |
| `ReqProcessId` | nvarchar |  | Planlama işlemi |
| `ReqTime` | int |  | İhtiyaç saati |
| `RequisitionLine` | bigint |  | Talep satırı |
| `SupplyDemandSubClassification` | int |  | Karşılama alt sınıfı |
| `IsForcedItemBomId` | int |  | Ürün ağacı zorunlu seçildi mi? |
| `IsForcedItemRouteId` | int |  | Rota zorunlu seçildi mi? |
| `FuturesCalculated` | int |  | İleri tarih hesaplandı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CovInventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `CustAccountId` | [`CustTable`](04-musteri.md#custtable) | AccountNum ile eşleşir |
| `CustGroupId` | [`CustGroup`](04-musteri.md#custgroup) | CustGroup ile eşleşir |
| `InventTransOrigin` | [`InventTransOrigin`](14-stok.md#inventtransorigin) | RecId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `ItemRouteId` | [`RouteTable`](16-uretim.md#routetable) | RouteId ile eşleşir |
| `PmfPlanningItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |

## ReqTransCov

İhtiyaç ile karşılamanın eşleşmesi

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ReceiptRecId`, `IssueRecId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ActionQtyAdd` | numeric |  | İşlem miktarı artışı |
| `IsDerivedDirectly` | int |  | Doğrudan türetildi mi? |
| `ItemId` | nvarchar |  | Stok kodu |
| `PlanVersion` | bigint |  | Plan sürümü |
| `Qty` | numeric |  | Miktar |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |

## ReqGroup

Karşılama grupları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ActionAdvance`, `ActionAdvanceMargin`, `ActionAppreciate`, `ActionBasicDateType`, `ActionCalc`, `ActionDepreciate`, `ActionDerived`, `ActionPostpone`, `ActionPostponeMargin`, `ActionTimeFence`, `AutoProdStatus`, `BOMVersionReq`, `CustForecastIncludedInOverallForecast`, `ForecastReducedBy`, `FuturesCalc`, `FuturesTimeFence`, `IssueMargin`, `MasterPlanTimeFence`, `OrderMargin`, `PeriodTemplate`, `ReceiptMargin`, `ReduceForecastWithIntercompanyOrders`, `ReqReduceKeyId`, `RouteVersionReq`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AuthorizationTimeFence` | int |  | Onaylama süre sınırı |
| `CalendarId` | nvarchar |  | Takvim |
| `CapacityTimeFence` | int |  | Kapasite planlama süresi |
| `CovPeriod` | int |  | Karşılama süresi |
| `CovRule` | int |  | Karşılama yöntemi |
| `CovTimeFence` | int |  | Karşılama süre sınırı |
| `ExplosionTimeFence` | int |  | Açılım süre sınırı |
| `LockingTimeFence` | int |  | Dondurma süresi |
| `MaxNegativeDays` | int |  | En fazla eksi gün |
| `MaxPositiveDays` | int |  | En fazla artı gün |
| `Name` | nvarchar |  | Ad |
| `OnHandConsumptionStrategy` | int |  | Eldeki stok tüketim yöntemi |
| `ReqGroupId` | nvarchar |  | Karşılama grubu |
| `TimeFenceBackRequisition` | int |  | Talep geriye dönük süre sınırı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CalendarId` | [`WorkCalendarTable`](16-uretim.md#workcalendartable) | CalendarId ile eşleşir |

## ReqItemTable

Stokun karşılama ayarları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `MinSafetyKeyId` | nvarchar |  | En az stok anahtarı |
| `AuthorizationTimeFence` | int |  | Onaylama süre sınırı |
| `CalendarDaysProduction` | int |  | Üretim süresi takvim günü mü? |
| `CalendarDaysPurchase` | int |  | Satınalma süresi takvim günü mü? |
| `CalendarDaysTransfer` | int |  | Transfer süresi takvim günü mü? |
| `CapacityTimeFence` | int |  | Kapasite planlama süresi |
| `CovFieldsActive` | int |  | Karşılama alanları burada mı belirleniyor? |
| `CovInventDimId` | nvarchar |  | Karşılama stok boyutu |
| `CovPeriod` | int |  | Karşılama süresi |
| `CovRule` | int |  | Karşılama yöntemi |
| `CovTimeFence` | int |  | Karşılama süre sınırı |
| `ExplosionTimeFence` | int |  | Açılım süre sınırı |
| `InventLocationIdReqMain` | nvarchar |  | Ana ikmal deposu |
| `ItemCovFieldsActive` | int |  | Ürün karşılama alanları burada mı belirleniyor? |
| `ItemId` | nvarchar |  | Stok kodu |
| `LeadTimeProduction` | int |  | Üretim temin süresi |
| `LeadTimeProductionActive` | int |  | Üretim süresi burada mı belirleniyor? |
| `LeadTimePurchase` | int |  | Satınalma temin süresi |
| `LeadTimePurchaseActive` | int |  | Satınalma süresi burada mı belirleniyor? |
| `LeadTimeTransfer` | int |  | Transfer süresi |
| `LeadTimeTransferActive` | int |  | Transfer süresi burada mı belirleniyor? |
| `LockingTimeFence` | int |  | Dondurma süresi |
| `MaxInventOnhand` | numeric |  | En çok stok |
| `MaxNegativeDays` | int |  | En fazla eksi gün |
| `MaxPositiveDays` | int |  | En fazla artı gün |
| `MaxSafetyKeyId` | nvarchar |  | En çok stok anahtarı |
| `MinInventOnhand` | numeric |  | En az stok |
| `MinSafetyPeriod` | int |  | En az stok dönemi |
| `MinSatisfy` | int |  | En az stokun karşılanacağı tarih kuralı |
| `PmfPlanningItemId` | nvarchar |  | Planlama stoku |
| `PmfPlanPriorityCurrent` | int |  | Geçerli plan önceliği |
| `PmfPlanPriorityDateChanged` | datetime |  | Plan önceliğinin değiştiği tarih |
| `PmfPlanPriorityDefault` | int |  | Varsayılan plan önceliği |
| `ReqGroupId` | nvarchar |  | Karşılama grubu |
| `ReqPOType` | int |  | Planlı sipariş türü |
| `ReqPOTypeActive` | int |  | Planlı sipariş türü burada mı belirleniyor? |
| `TimeFenceBackRequisition` | int |  | Talep geriye dönük süre sınırı |
| `TimeFenceFieldsActive` | int |  | Zaman sınırları burada mı belirleniyor? |
| `VendId` | nvarchar |  | Satıcı |
| `OnHandActive` | int |  | Eldeki stok ayarı burada mı belirleniyor? |
| `OnHandConsumptionStrategy` | int |  | Eldeki stok tüketim yöntemi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CovInventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `InventLocationIdReqMain` | [`InventLocation`](14-stok.md#inventlocation) | InventLocationId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `PmfPlanningItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |

## ReqItemJournalTable

Emniyet stoku günlüğü başlığı

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `CalcStdDeviation`, `IssuesFromDate`, `IssuesToDate`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BlockUserGroupId` | nvarchar |  | Bloke eden kullanıcı grubu |
| `BlockUserId` | nvarchar |  | Bloke eden kullanıcı |
| `DeletePostedLines` | int |  | Kaydedilen satırları sil |
| `Description` | nvarchar |  | Açıklama |
| `JournalId` | nvarchar |  | Günlük |
| `JournalIdOriginal` | nvarchar |  | İlk günlük |
| `JournalNameId` | nvarchar |  | Günlük adı kodu |
| `JournalType` | int |  | Günlük türü |
| `NumOfLines` | int |  | Satır sayısı |
| `Posted` | int |  | Kaydedildi |
| `PostedDateTime` | datetime |  | Kaydetme zamanı |
| `PostedUserId` | nvarchar |  | Kaydeden kullanıcı |
| `SessionId` | int |  | Oturum |
| `SessionLoginDateTime` | datetime |  | Oturum açma zamanı |
| `SystemBlocked` | int |  | Sistem engelledi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## ReqItemJournalTrans

Emniyet stoku günlüğü satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `InventoryValueCurrent`, `InventoryValueIncrease`, `InventoryValueNewLevel`, `InventQtyAvgIssueMonth`, `LeadTimeCalendarDaysCurrent`, `LeadTimeCurrent`, `MinOnhandCalculated`, `MinOnhandCurrent`, `MinOnhandNewValue`, `StdDeviationIssueMonth`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CostPrice` | numeric |  | Birim maliyet |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `ItemId` | nvarchar |  | Stok kodu |
| `JournalId` | nvarchar |  | Günlük |
| `LineNum` | numeric |  | Satır numarası |
| `ReqPOType` | int |  | Planlı sipariş türü |
| `TransDate` | datetime |  | Hareket tarihi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |

## ReqSafetyKey

Emniyet stoku anahtarları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `FixedDate`, `SafetyKeyId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Fixed` | int |  | Sabit |
| `Name` | nvarchar |  | Ad |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## ReqSitePolicy

Site bazında planlama ayarları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `UseTransferJournals`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `InventSiteId` | nvarchar |  | Site (tesis) |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | SiteId ile eşleşir |

## ReqParameters

Ana planlama parametreleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `AutoCopyStaticPlan`, `BundleSize`, `CurrentDaySchedFrom`, `CurrentReqPlanIdForecast`, `CurrentReqPlanIdSchedDynamic`, `CurrentReqPlanIdSchedStatic`, `DefaultCollectPerPeriodJournal`, `DefaultCollectPerPeriodPurch`, `DefaultMarkUpdate`, `DynamicNegativeDays`, `MarginCalendarDays`, `MCRCurrentReqPlanIdContinuity`, `ReqAbortFirmIfError`, `ReqPOCollectPerBuyer`, `ReqPOCollectPerPurchAgreement`, `ReqPOCollectPerVendor`, `ReqPOSearchPurchAgreement`, `ReqSearchTradeAgreement`, `ReqSearchTradeMethod`, `ReqTimeFutures`, `ReqTimePoDefault`, `StandardReqGroupId`, `TodaysdateCalendarId`, `UseCache`, `ItemFilterPreUpdate`, `ItemFilterPreCoverage`, `ReqInactive`, `FirmingBundleSize`, `SkipPreallocatingRecIds`, `PreallocatedRecIdBlockSize`, `AccurateOpSchedFiniteCapacity`, `DefaultNumberOfThreads`, `ReqCalcTimeoutInMinutes`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Key` | int |  | Anahtar |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## ReqDemPlanForecast

Talep tahmini kayıtları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `AllocationKey`, `Color`, `ForecastDate`, `InsideFreezingHorizon`, `LogisticsAddressStateId`, `LogisticsCountryRegionCode`, `OriginalQty`, `Size`, `StatusId`, `Style`, `ProductVersion`, `Warehouse`, `Sigma`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Configuration` | nvarchar |  | Yapılandırma |
| `CustAccount` | nvarchar |  | Müşteri hesabı |
| `CustGroupId` | nvarchar |  | Müşteri grubu kodu |
| `DataSource` | bigint |  | Veri kaynağı |
| `ItemId` | nvarchar |  | Stok kodu |
| `ModelId` | nvarchar |  | Model kodu |
| `Product` | bigint |  | Ürün |
| `Qty` | numeric |  | Miktar |
| `Site` | nvarchar |  | Site |
| `Version` | bigint |  | Sürüm |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CustAccount` | [`CustTable`](04-musteri.md#custtable) | AccountNum ile eşleşir |
| `CustGroupId` | [`CustGroup`](04-musteri.md#custgroup) | CustGroup ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `Product` | [`EcoResProduct`](13-urun.md#ecoresproduct) | RecId ile eşleşir |

## ReqIntercompanyPlanningGroup

Şirketler arası planlama grupları

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `Name` | nvarchar |  | Ad |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## ForecastSales

Satış tahminleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ProjForecastCostPaymDate`, `ProjForecastEliminationDate`, `ProjForecastInvoiceDate`, `ProjForecastSalesPaymDate`, `PSARefPurchLine`, `ForecastEntryNumber`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Active` | int |  | Etkin |
| `ActivityNumber` | nvarchar |  | Aktivite numarası |
| `AllocateMethod` | int |  | Dağıtım yöntemi |
| `Amount` | numeric |  | Tutar |
| `Comment` | nvarchar |  | Yorum |
| `CostPrice` | numeric |  | Birim maliyet |
| `Cov` | int |  | Karşılama |
| `CovStatus` | int |  | Karşılama durumu |
| `Currency` | nvarchar |  | Para birimi |
| `CustAccountId` | nvarchar |  | Müşteri hesap numarası |
| `CustGroupId` | nvarchar |  | Müşteri grubu kodu |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DiscAmount` | numeric |  | İndirim tutarı |
| `DiscPercent` | numeric |  | İndirim yüzdesi |
| `EndDate` | datetime |  | Bitiş tarihi |
| `ExpandId` | bigint |  | Açılım kimliği |
| `Freq` | int |  | Sıklık |
| `FreqCode` | int |  | Sıklık kodu |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `InventQty` | numeric |  | Stok miktarı |
| `ItemAllocateId` | nvarchar |  | Stok dağıtım anahtarı |
| `ItemBOMId` | nvarchar |  | Stokun ürün ağacı |
| `ItemGroupId` | nvarchar |  | Stok grubu |
| `ItemId` | nvarchar |  | Stok kodu |
| `ItemRouteId` | nvarchar |  | Stokun rotası |
| `KeyId` | nvarchar |  | Anahtar kodu |
| `ModelId` | nvarchar |  | Model kodu |
| `PdsCWQty` | numeric |  | Miktar (değişken ağırlık) |
| `PdsCWUnitId` | nvarchar |  | Değişken ağırlık birimi |
| `PriceUnit` | numeric |  | Fiyat birimi |
| `ProjCategoryId` | nvarchar |  | Proje kategorisi |
| `ProjForecastBudgetType` | int |  | Proje tahmini bütçe türü |
| `ProjFundingSource` | bigint |  | Proje finansman kaynağı |
| `ProjId` | nvarchar |  | Proje |
| `ProjLinePropertyId` | nvarchar |  | Proje satır özelliği |
| `ProjTransId` | nvarchar |  | Proje hareketi numarası |
| `Report` | int |  | Rapor |
| `SalesMarkup` | numeric |  | Satış masrafı |
| `SalesPrice` | numeric |  | Satış fiyatı |
| `SalesQty` | numeric |  | Satış miktarı |
| `SalesUnitId` | nvarchar |  | Satış birimi kodu |
| `StartDate` | datetime |  | Başlangıç tarihi |
| `TaxGroupId` | nvarchar |  | Vergi grubu kodu |
| `TaxItemGroupId` | nvarchar |  | Stok vergi grubu kodu |
| `Description` | nvarchar |  | Açıklama |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `Currency` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `CustAccountId` | [`CustTable`](04-musteri.md#custtable) | AccountNum ile eşleşir |
| `CustGroupId` | [`CustGroup`](04-musteri.md#custgroup) | CustGroup ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemBOMId` | [`BOMTable`](16-uretim.md#bomtable) | BOMId ile eşleşir |
| `ItemGroupId` | [`InventItemGroup`](13-urun.md#inventitemgroup) | ItemGroupId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `ItemRouteId` | [`RouteTable`](16-uretim.md#routetable) | RouteId ile eşleşir |
| `ModelId` | [`ForecastModel`](#forecastmodel) | ModelId ile eşleşir |
| `ProjCategoryId` | [`ProjCategory`](18-proje.md#projcategory) | CategoryId ile eşleşir |
| `ProjFundingSource` | [`ProjFundingSource`](18-proje.md#projfundingsource) | RecId ile eşleşir |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | ProjId ile eşleşir |
| `ProjLinePropertyId` | [`ProjLineProperty`](18-proje.md#projlineproperty) | LinePropertyId ile eşleşir |
| `TaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `TaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |

## ForecastPurch

Satınalma tahminleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `PurchUnitId`, `VendAccountId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Active` | int |  | Etkin |
| `AllocateMethod` | int |  | Dağıtım yöntemi |
| `Amount` | numeric |  | Tutar |
| `Comment` | nvarchar |  | Yorum |
| `Cov` | int |  | Karşılama |
| `CovStatus` | int |  | Karşılama durumu |
| `Currency` | nvarchar |  | Para birimi |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DiscAmount` | numeric |  | İndirim tutarı |
| `DiscPercent` | numeric |  | İndirim yüzdesi |
| `EndDate` | datetime |  | Bitiş tarihi |
| `ExpandId` | bigint |  | Açılım kimliği |
| `Freq` | int |  | Sıklık |
| `FreqCode` | int |  | Sıklık kodu |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `InventQty` | numeric |  | Stok miktarı |
| `ItemAllocateId` | nvarchar |  | Stok dağıtım anahtarı |
| `ItemBOMId` | nvarchar |  | Stokun ürün ağacı |
| `ItemGroupId` | nvarchar |  | Stok grubu |
| `ItemId` | nvarchar |  | Stok kodu |
| `ItemRouteId` | nvarchar |  | Stokun rotası |
| `KeyId` | nvarchar |  | Anahtar kodu |
| `ModelId` | nvarchar |  | Model kodu |
| `PdsCWQty` | numeric |  | Miktar (değişken ağırlık) |
| `PdsCWUnitId` | nvarchar |  | Değişken ağırlık birimi |
| `PriceUnit` | numeric |  | Fiyat birimi |
| `PurchMarkup` | numeric |  | Satınalma masrafı |
| `PurchPrice` | numeric |  | Satınalma fiyatı |
| `PurchQty` | numeric |  | Satınalma miktarı |
| `Report` | int |  | Rapor |
| `StartDate` | datetime |  | Başlangıç tarihi |
| `TaxGroupId` | nvarchar |  | Vergi grubu kodu |
| `TaxItemGroupId` | nvarchar |  | Stok vergi grubu kodu |
| `VendGroupId` | nvarchar |  | Satıcı grubu kodu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `Currency` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemBOMId` | [`BOMTable`](16-uretim.md#bomtable) | BOMId ile eşleşir |
| `ItemGroupId` | [`InventItemGroup`](13-urun.md#inventitemgroup) | ItemGroupId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `ItemRouteId` | [`RouteTable`](16-uretim.md#routetable) | RouteId ile eşleşir |
| `ModelId` | [`ForecastModel`](#forecastmodel) | ModelId ile eşleşir |
| `TaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `TaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |
| `VendGroupId` | [`VendGroup`](05-satici.md#vendgroup) | VendGroup ile eşleşir |

## ForecastInvent

Stok tahminleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `DateBudget`, `QtyInvent`, `TableType`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `ItemBOMId` | nvarchar |  | Stokun ürün ağacı |
| `ItemId` | nvarchar |  | Stok kodu |
| `ItemRouteId` | nvarchar |  | Stokun rotası |
| `ModelId` | nvarchar |  | Model kodu |
| `PdsCWQty` | numeric |  | Miktar (değişken ağırlık) |
| `TransRecId` | bigint |  | Hareketin kaydı |
| `TransTableId` | int |  | Hareketin tablosu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemBOMId` | [`BOMTable`](16-uretim.md#bomtable) | BOMId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `ItemRouteId` | [`RouteTable`](16-uretim.md#routetable) | RouteId ile eşleşir |
| `ModelId` | [`ForecastModel`](#forecastmodel) | ModelId ile eşleşir |

## ForecastModel

Tahmin modelleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ProjBudgetType`, `ProjCheckExpenseBudget`, `ProjCheckHourBudget`, `ProjCheckItemBudget`, `ProjExpenseReduction`, `ProjForecastWIPFixedPrice`, `ProjForecastWIPInvestment`, `ProjForecastWIPTimeMaterial`, `ProjHourReduction`, `ProjItemReduction`, `UseProjectDate`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Blocked` | int |  | Bloke durumu |
| `Cov` | int |  | Karşılama |
| `ModelId` | nvarchar |  | Model kodu |
| `SubModelId` | nvarchar |  | Alt model |
| `Txt` | nvarchar |  | Açıklama metni |
| `Type` | int |  | Tür |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## ForecastItemAllocation

Stok dağıtım anahtarları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `AllocateId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Name` | nvarchar |  | Ad |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## ReqPeggingAssignment

Planlamada sabitlenen eşleşmeler

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ReqPeggingAssignmentType`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Quantity` | numeric |  | Adet miktarı |
| `SourceDocumentLine` | bigint |  | Kaynak belge satırı kaydı |
| `UnitOfMeasure` | bigint |  | Ölçü birimi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | RecId ile eşleşir |

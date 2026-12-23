# Ürün Bilgisi Modülü

[← Ana sayfa](../README.md) · 43 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`EcoResProduct`](#ecoresproduct) | Ürün ana kaydı (bütün şirketlerde ortak) | 9 |
| [`EcoResProductTranslation`](#ecoresproducttranslation) | Ürün adı ve açıklaması (dile göre) | 5 |
| [`EcoResDistinctProductVariant`](#ecoresdistinctproductvariant) | Ürün varyantları | 1 |
| [`EcoResProductMaster`](#ecoresproductmaster) | Varyantlı ürünlerin ana kaydı | 1 |
| [`EcoResProductIdentifier`](#ecoresproductidentifier) | Ürün numarası | 2 |
| [`EcoResCategory`](#ecorescategory) | Ürün kategorileri | 10 |
| [`EcoResCategoryHierarchy`](#ecorescategoryhierarchy) | Kategori hiyerarşileri | 2 |
| [`EcoResCategoryHierarchyRole`](#ecorescategoryhierarchyrole) | Hiyerarşinin kullanıldığı alan (satış, tedarik) | 2 |
| [`EcoResProductCategory`](#ecoresproductcategory) | Ürünün kategorileri | 5 |
| [`EcoResCategoryTranslation`](#ecorescategorytranslation) | Kategori adlarının çevirileri | 4 |
| [`EcoResAttribute`](#ecoresattribute) | Ürün nitelikleri | 2 |
| [`EcoResAttributeType`](#ecoresattributetype) | Nitelik türleri | 2 |
| [`EcoResAttributeValue`](#ecoresattributevalue) | Ürünün nitelik değerleri | 2 |
| [`EcoResColor`](#ecorescolor) | Renkler | 3 |
| [`EcoResSize`](#ecoressize) | Bedenler | 3 |
| [`EcoResStyle`](#ecoresstyle) | Stiller | 3 |
| [`EcoResConfiguration`](#ecoresconfiguration) | Yapılandırmalar | 2 |
| [`EcoResProductDimensionGroup`](#ecoresproductdimensiongroup) | Ürün boyutu grupları | 3 |
| [`EcoResStorageDimensionGroup`](#ecoresstoragedimensiongroup) | Depolama boyutu grupları | 3 |
| [`EcoResTrackingDimensionGroup`](#ecorestrackingdimensiongroup) | İzleme boyutu grupları | 3 |
| [`EcoResStorageDimensionGroupItem`](#ecoresstoragedimensiongroupitem) | Stokun depolama boyutu grubu | 3 |
| [`EcoResTrackingDimensionGroupItem`](#ecorestrackingdimensiongroupitem) | Stokun izleme boyutu grubu | 3 |
| [`EcoResProductImage`](#ecoresproductimage) | Ürün resimleri | 3 |
| [`EcoResProductLifecycleState`](#ecoresproductlifecyclestate) | Ürün yaşam döngüsü durumları | 3 |
| [`EcoResProductRelationTable`](#ecoresproductrelationtable) | İlişkili ürünler | 2 |
| [`InventTable`](#inventtable) | Şirkete açılmış stok kartı | 110 |
| [`InventTableModule`](#inventtablemodule) | Stokun satınalma, stok ve satış fiyat ve birimleri | 21 |
| [`InventItemGroup`](#inventitemgroup) | Stok grupları | 15 |
| [`InventItemGroupItem`](#inventitemgroupitem) | Stokun stok grubu | 4 |
| [`InventModelGroup`](#inventmodelgroup) | Stok model (değerleme) grupları | 13 |
| [`InventModelGroupItem`](#inventmodelgroupitem) | Stokun model grubu | 4 |
| [`InventItemBarcode`](#inventitembarcode) | Stok barkodları | 13 |
| [`InventItemGTIN`](#inventitemgtin) | Stok GTIN kodları | 6 |
| [`InventItemPrice`](#inventitemprice) | Etkin stok maliyetleri ve fiyatları | 14 |
| [`InventItemPriceSim`](#inventitempricesim) | Bekleyen stok maliyetleri ve fiyatları | 14 |
| [`InventItemSalesSetup`](#inventitemsalessetup) | Stokun satış sipariş ayarları | 23 |
| [`InventItemPurchSetup`](#inventitempurchsetup) | Stokun satınalma sipariş ayarları | 17 |
| [`InventItemInventSetup`](#inventiteminventsetup) | Stokun stok sipariş ayarları | 24 |
| [`InventItemLocation`](#inventitemlocation) | Stokun depo ayarları | 7 |
| [`InventBuyerGroup`](#inventbuyergroup) | Alıcı grupları | 4 |
| [`BarcodeSetup`](#barcodesetup) | Barkod ayarları | 7 |
| [`UnitOfMeasure`](#unitofmeasure) | Ölçü birimleri | 2 |
| [`UnitOfMeasureConversion`](#unitofmeasureconversion) | Ölçü birimi çevrimleri | 7 |

## EcoResProduct

Ürün ana kaydı (bütün şirketlerde ortak)

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DisplayProductNumber` | nvarchar |  | Ürün numarası |
| `InstanceRelationType` | bigint |  | Kaydın gerçek (alt) tablo numarası |
| `PdsCWProduct` | int |  | Değişken ağırlıklı ürün mü? |
| `ProductType` | int |  | Ürün türü |
| `SearchName` | nvarchar |  | Arama adı |
| `ServiceType` | int |  | Hizmet türü |
| `EngChgProductOwnerId` | nvarchar |  | Ürünün mühendislik sorumlusu |
| `EngChgProductType` | bigint |  | Mühendislik ürün türü |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## EcoResProductTranslation

Ürün adı ve açıklaması (dile göre)

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `LanguageId` | nvarchar |  | Dil kodu |
| `Name` | nvarchar |  | Ad |
| `Product` | bigint |  | Ürün |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `Product` | [`EcoResProduct`](#ecoresproduct) | RecId ile eşleşir |

## EcoResDistinctProductVariant

Ürün varyantları

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `ProductMaster`, `RetaiTotalWeight`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## EcoResProductMaster

Varyantlı ürünlerin ana kaydı

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `RetailColorGroupId`, `RetailSizeGroupId`, `RetailStyleGroupId`, `VariantConfigurationTechnology`, `IsProductVariantUnitConversionEnabled`, `RetailFlavorGroupId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## EcoResProductIdentifier

Ürün numarası

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `ProductNumber`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Product` | bigint |  | Ürün |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `Product` | [`EcoResProduct`](#ecoresproduct) | RecId ile eşleşir |

## EcoResCategory

Ürün kategorileri

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `ChangeStatus`, `IsCategoryAttributesInherited`, `IsTangible`, `NestedSetLeft`, `NestedSetRight`, `PKWiUCode`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CategoryHierarchy` | bigint |  | Kategori hiyerarşisi |
| `Code` | nvarchar |  | Kod |
| `DefaultProjectGlobalCategory` | bigint |  | Varsayılan proje kategorisi |
| `InstanceRelationType` | bigint |  | Kaydın gerçek (alt) tablo numarası |
| `IsActive` | int |  | Etkin mi? |
| `Level` | bigint |  | Düzey |
| `Name` | nvarchar |  | Ad |
| `ParentCategory` | bigint |  | Üst kategori |
| `DisplayOrder` | numeric |  | Görüntüleme sırası |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## EcoResCategoryHierarchy

Kategori hiyerarşileri

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `HierarchyModifier`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Name` | nvarchar |  | Ad |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## EcoResCategoryHierarchyRole

Hiyerarşinin kullanıldığı alan (satış, tedarik)

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `NamedCategoryHierarchyRole`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CategoryHierarchy` | bigint |  | Kategori hiyerarşisi |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## EcoResProductCategory

Ürünün kategorileri

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Category` | bigint |  | Kategori |
| `CategoryHierarchy` | bigint |  | Kategori hiyerarşisi |
| `Product` | bigint |  | Ürün |
| `DisplayOrder` | numeric |  | Görüntüleme sırası |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `Product` | [`EcoResProduct`](#ecoresproduct) | RecId ile eşleşir |

## EcoResCategoryTranslation

Kategori adlarının çevirileri

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `FriendlyName`, `SearchText`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Category` | bigint |  | Kategori |
| `Description` | nvarchar |  | Açıklama |
| `LanguageId` | nvarchar |  | Dil kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## EcoResAttribute

Ürün nitelikleri

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `AttributeModifier`, `AttributeType`, `EngChgAttribMax`, `EngChgAttribMin`, `EngChgAttribMultiple`, `EngChgAttribToleranceAction`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Name` | nvarchar |  | Ad |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## EcoResAttributeType

Nitelik türleri

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `DataType`, `IsEnumeration`, `IsHidden`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Name` | nvarchar |  | Ad |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## EcoResAttributeValue

Ürünün nitelik değerleri

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `Attribute`, `InstanceValue`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Value` | bigint |  | Değer |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## EcoResColor

Renkler

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Name` | nvarchar |  | Ad |
| `DisplayOrder` | numeric |  | Görüntüleme sırası |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## EcoResSize

Bedenler

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Name` | nvarchar |  | Ad |
| `DisplayOrder` | numeric |  | Görüntüleme sırası |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## EcoResStyle

Stiller

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Name` | nvarchar |  | Ad |
| `DisplayOrder` | numeric |  | Görüntüleme sırası |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## EcoResConfiguration

Yapılandırmalar

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Name` | nvarchar |  | Ad |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## EcoResProductDimensionGroup

Ürün boyutu grupları

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `Name` | nvarchar |  | Ad |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## EcoResStorageDimensionGroup

Depolama boyutu grupları

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `IsWarehouseMandatoryEnabled`, `IsWarehousePrimaryStockingEnabled`, `IsWarehouseWHSEnabled`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `Name` | nvarchar |  | Ad |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## EcoResTrackingDimensionGroup

İzleme boyutu grupları

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `CaptureSerial`, `IsSerialAtConsumptionEnabled`, `IsSerialNumberControlEnabled`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `Name` | nvarchar |  | Ad |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## EcoResStorageDimensionGroupItem

Stokun depolama boyutu grubu

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `StorageDimensionGroup`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemDataAreaId` | nvarchar |  | Stokun şirketi |
| `ItemId` | nvarchar |  | Stok kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ItemId` | [`InventTable`](#inventtable) | ItemId ile eşleşir |

## EcoResTrackingDimensionGroupItem

Stokun izleme boyutu grubu

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `TrackingDimensionGroup`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemDataAreaId` | nvarchar |  | Stokun şirketi |
| `ItemId` | nvarchar |  | Stok kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ItemId` | [`InventTable`](#inventtable) | ItemId ile eşleşir |

## EcoResProductImage

Ürün resimleri

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `DefaultImage`, `ImageFormat`, `MediumSize`, `RefRecord`, `ThumbnailSize`, `Usage`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FileName` | nvarchar |  | Dosya adı |
| `RefRecId` | bigint |  | Referans kaydın RecId değeri |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## EcoResProductLifecycleState

Ürün yaşam döngüsü durumları

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `IsActiveForPlanning`, `IsDefaultOnProductRelease`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `StateId` | nvarchar |  | İl kodu |
| `Description` | nvarchar |  | Açıklama |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## EcoResProductRelationTable

İlişkili ürünler

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `Product1`, `Product2`, `ProductRelationType`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DisplayOrder` | numeric |  | Görüntüleme sırası |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## InventTable

Şirkete açılmış stok kartı

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `IntrastatExclude`, `IntrastatChargePerKg`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemId` | nvarchar |  | Stok kodu |
| `ABCContributionMargin` | int |  | ABC sınıfı (katkı payı) |
| `ABCRevenue` | int |  | ABC sınıfı (ciro) |
| `ABCTieUp` | int |  | ABC sınıfı (bağlı değer) |
| `ABCValue` | int |  | ABC sınıfı (değer) |
| `AltConfigId` | nvarchar |  | Alternatif yapılandırma |
| `AltInventColorId` | nvarchar |  | Alternatif renk |
| `AltInventSizeId` | nvarchar |  | Alternatif beden |
| `AltInventStyleId` | nvarchar |  | Alternatif stil |
| `AltInventVersionId` | nvarchar |  | Alternatif sürüm |
| `AltItemId` | nvarchar |  | Alternatif stok kodu |
| `AutoReportFinished` | int |  | Üretim bitişini otomatik kaydet |
| `BatchMergeDateCalculationMethod` | int |  | Birleşen partide tarih hesaplama |
| `BatchNumGroupId` | nvarchar |  | Parti numarası grubu |
| `BOMCalcGroupId` | nvarchar |  | Ürün ağacı hesaplama grubu |
| `BOMLevel` | int |  | Ürün ağacı düzeyi |
| `BOMManualReceipt` | int |  | Ürün ağacı elle girildi |
| `BOMUnitId` | nvarchar |  | Ürün ağacı birimi |
| `CommissionGroupId` | nvarchar |  | Komisyon grubu kodu |
| `CostGroupId` | nvarchar |  | Maliyet grubu |
| `CostModel` | int |  | Maliyet modeli |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `Density` | numeric |  | Yoğunluk |
| `Depth` | numeric |  | Derinlik |
| `FiscalLIFOAvoidCalc` | int |  | Mali LIFO hesabına girmesin mi? |
| `FiscalLIFONormalValue` | numeric |  | Mali LIFO normal değeri |
| `FiscalLIFONormalValueCalc` | int |  | Mali LIFO normal değer hesabı |
| `ForecastDMPInclude` | int |  | Tahmine dahil et |
| `grossDepth` | numeric |  | Brüt derinlik |
| `grossHeight` | numeric |  | Brüt yükseklik |
| `grossWidth` | numeric |  | Brüt genişlik |
| `Height` | numeric |  | Yükseklik |
| `IntrastatCommodity` | bigint |  | Intrastat mal kodu kaydı |
| `InventFiscalLIFOGroup` | bigint |  | Mali LIFO grubu |
| `ItemBuyerGroupId` | nvarchar |  | Alıcı grubu kodu |
| `ItemDimCostPrice` | int |  | Boyuta göre birim maliyet |
| `ItemPriceToleranceGroupId` | nvarchar |  | Stok fiyat tolerans grubu |
| `ItemType` | int |  | Stok türü |
| `MatchingPolicy` | int |  | Eşleştirme ilkesi |
| `MCRPackedExtensions` | varbinary |  | Çağrı merkezi ek alanları (paketlenmiş) |
| `NameAlias` | nvarchar |  | Arama adı |
| `NetWeight` | numeric |  | Net ağırlık |
| `OrigCountryRegionId` | nvarchar |  | Menşe ülkesi |
| `OrigCountyId` | nvarchar |  | Çıkış ilçesi |
| `OrigStateId` | nvarchar |  | Çıkış ili kodu |
| `PackagingGroupId` | nvarchar |  | Paketleme grubu |
| `PDSBaseAttributeId` | nvarchar |  | Temel nitelik |
| `PdsBestBefore` | int |  | Tavsiye edilen tüketim süresi |
| `PdsFreightAllocationGroupId` | nvarchar |  | Navlun dağıtım grubu |
| `PdsItemRebateGroupId` | nvarchar |  | Stok ciro primi grubu |
| `PDSPotencyAttribRecording` | int |  | Etken madde niteliği kaydı |
| `PdsShelfAdvice` | int |  | Raf uyarı süresi |
| `PdsShelfLife` | int |  | Raf ömrü |
| `PDSTargetFactor` | numeric |  | Hedef katsayı |
| `PdsVendorCheckItem` | int |  | Onaylı satıcı denetimi |
| `Phantom` | int |  | Hayalet ürün |
| `PmfPlanningItemId` | nvarchar |  | Planlama stoku |
| `PmfProductType` | int |  | Proses üretim türü |
| `PmfYieldPct` | numeric |  | Verim yüzdesi |
| `PrimaryVendorId` | nvarchar |  | Ana satıcı |
| `ProdFlushingPrincip` | int |  | Otomatik tüketim ilkesi |
| `ProdGroupId` | nvarchar |  | Üretim grubu |
| `ProdPoolId` | nvarchar |  | Üretim havuzu |
| `Product` | bigint |  | Ürün |
| `projCategoryId` | nvarchar |  | Proje kategorisi |
| `PropertyId` | nvarchar |  | Özellik |
| `PurchModel` | int |  | Satınalma fiyat modeli |
| `ReqGroupId` | nvarchar |  | Karşılama grubu |
| `SalesContributionRatio` | numeric |  | Satış katkı oranı |
| `SalesModel` | int |  | Satış fiyat modeli |
| `SalesPercentMarkup` | numeric |  | Satış kâr yüzdesi |
| `SalesPriceModelBasic` | int |  | Satış fiyatı temel modeli |
| `ScrapConst` | numeric |  | Sabit fire |
| `ScrapVar` | numeric |  | Değişken fire yüzdesi |
| `SerialNumGroupId` | nvarchar |  | Seri numarası grubu |
| `sortCode` | int |  | Banka sıralama kodu |
| `StandardConfigId` | nvarchar |  | Standart yapılandırma |
| `StandardInventColorId` | nvarchar |  | Standart renk |
| `StandardInventSizeId` | nvarchar |  | Standart beden |
| `StandardInventStyleId` | nvarchar |  | Standart stil |
| `StandardInventVersionId` | nvarchar |  | Standart sürüm |
| `StatisticsFactor` | numeric |  | İstatistik katsayısı |
| `TaraWeight` | numeric |  | Dara ağırlığı |
| `TaxPackagingQty` | numeric |  | Vergiye esas ambalaj miktarı |
| `UnitVolume` | numeric |  | Birim hacim |
| `UseAltItemId` | int |  | Alternatif stoku kullan |
| `Width` | numeric |  | Genişlik |
| `WMSArrivalHandlingTime` | int |  | Varış işleme süresi |
| `Intracode` | nvarchar |  | AB içi mal kodu |
| `ProductLifecycleStateId` | nvarchar |  | Ürün yaşam döngüsü durumu |
| `TaxRateType` | bigint |  | Vergi oranı türü |
| `HMIMIndicator` | int |  | Tehlikeli madde mi? |
| `COODualUseProduct` | int |  | Çift kullanımlı ürün mü? |
| `COODualUseCode` | nvarchar |  | Çift kullanımlı ürün kodu |
| `PreventPhysicalDimensionSync` | int |  | Ölçü ve ağırlık eşitlemesi engellensin mi? |
| `CostBOMLevel` | int |  | Maliyetin ürün ağacı düzeyi |
| `EngChgStandardVersionId` | nvarchar |  | Mühendislik standart sürümü |
| `EngChgAltVersionId` | nvarchar |  | Mühendislik alternatif sürümü |
| `StandardInventFlavorId` | nvarchar |  | Standart tat |
| `AltInventFlavorId` | nvarchar |  | Alternatif tat |
| `RevRecDefaultRevenueRecognitionSchedule` | nvarchar |  | Varsayılan gelir tanıma planı |
| `RevRecExcludeFromCarveOut` | int |  | Gelir dağıtımından hariç |
| `RevRecMedianPrice` | int |  | Medyan fiyat |
| `RevRecMedianPriceMaximumTolerance` | numeric |  | Medyan fiyat üst toleransı |
| `RevRecMedianPriceMinimumTolerance` | numeric |  | Medyan fiyat alt toleransı |
| `RevRecRevenueRecognitionEnabled` | int |  | Gelir tanıma açık |
| `RevRecRevenueType` | int |  | Gelir türü |
| `RevRecBundle` | int |  | Gelir paketi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CostGroupId` | [`BOMCostGroup`](16-uretim.md#bomcostgroup) | CostGroupId ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `InventFiscalLIFOGroup` | [`InventFiscalLIFOGroup`](14-stok.md#inventfiscallifogroup) | RecId ile eşleşir |
| `ItemBuyerGroupId` | [`InventBuyerGroup`](#inventbuyergroup) | Group ile eşleşir |
| `OrigCountryRegionId` | [`LogisticsAddressCountryRegion`](22-kurulus-adres.md#logisticsaddresscountryregion) | CountryRegionId ile eşleşir |
| `PrimaryVendorId` | [`VendTable`](05-satici.md#vendtable) | AccountNum ile eşleşir |
| `Product` | [`EcoResProduct`](#ecoresproduct) | RecId ile eşleşir |

## InventTableModule

Stokun satınalma, stok ve satış fiyat ve birimleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `EmptyString`, `RetailInventoryAvailabilityBuffer`, `RetailInventoryAvailabilityLevelProfile`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AllocateMarkup` | int |  | Masrafı dağıt |
| `EndDisc` | int |  | Fatura altı indirim |
| `InterCompanyBlocked` | int |  | Şirketler arası işleme kapalı mı? |
| `ItemId` | nvarchar |  | Stok kodu |
| `LineDisc` | nvarchar |  | Satır indirimi |
| `Markup` | numeric |  | Masraf |
| `MarkupGroupId` | nvarchar |  | Masraf grubu |
| `ModuleType` | int |  | Modül türü |
| `MultiLineDisc` | nvarchar |  | Çok satırlı indirim |
| `OverDeliveryPct` | numeric |  | Fazla teslimat yüzdesi |
| `PDSPricingPrecision` | int |  | Fiyatın ondalık basamak sayısı |
| `Price` | numeric |  | Fiyat |
| `PriceDate` | datetime |  | Fiyat tarihi |
| `PriceQty` | numeric |  | Fiyatın geçerli olduğu miktar |
| `PriceUnit` | numeric |  | Fiyat birimi |
| `SuppItemGroupId` | nvarchar |  | Ek ürün grubu |
| `TaxItemGroupId` | nvarchar |  | Stok vergi grubu kodu |
| `UnderDeliveryPct` | numeric |  | Eksik teslimat yüzdesi |
| `UnitId` | nvarchar |  | Birim kodu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ItemId` | [`InventTable`](#inventtable) | ItemId ile eşleşir |
| `TaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |

## InventItemGroup

Stok grupları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `RetailSAFTStandardVATCode`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TaxItemGroupIdSales` | nvarchar |  | Satış stok vergi grubu |
| `ItemGroupId` | nvarchar |  | Stok grubu |
| `LoadTemplateId` | nvarchar |  | Yük şablonu |
| `Name` | nvarchar |  | Ad |
| `StandardItemAllocateId` | nvarchar |  | Varsayılan dağıtım anahtarı |
| `TaxItemGroupIdPurch` | nvarchar |  | Satınalma stok vergi grubu |
| `RevRecDefaultRevenueRecognitionSchedule` | nvarchar |  | Varsayılan gelir tanıma planı |
| `RevRecExcludeFromCarveOut` | int |  | Gelir dağıtımından hariç |
| `RevRecMedianPrice` | int |  | Medyan fiyat |
| `RevRecMedianPriceMaximumTolerance` | numeric |  | Medyan fiyat üst toleransı |
| `RevRecMedianPriceMinimumTolerance` | numeric |  | Medyan fiyat alt toleransı |
| `RevRecRevenueRecognitionEnabled` | int |  | Gelir tanıma açık |
| `RevRecRevenueType` | int |  | Gelir türü |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## InventItemGroupItem

Stokun stok grubu

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `ItemGroupDataAreaId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemDataAreaId` | nvarchar |  | Stokun şirketi |
| `ItemGroupId` | nvarchar |  | Stok grubu |
| `ItemId` | nvarchar |  | Stok kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ItemGroupId` | [`InventItemGroup`](#inventitemgroup) | ItemGroupId ile eşleşir |
| `ItemId` | [`InventTable`](#inventtable) | ItemId ile eşleşir |

## InventModelGroup

Stok model (değerleme) grupları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `InclPhysicalValueInCost`, `MandatoryDeduct`, `MandatoryPick`, `MandatoryReceive`, `MandatoryRegister`, `MCRReservation`, `PdsCheck`, `PdsConsReq`, `PdsPickCriteria`, `PdsReqVendBatchDetail`, `PostOnhandFinancial`, `PostOnhandPhysical`, `PostPhysicalPurchase`, `PostPhysicalRevenue`, `ReserveByDate`, `ReserveReversed`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `InventModel` | int |  | Stok değerleme yöntemi (FIFO, LIFO, ortalama, standart) |
| `ModelGroupId` | nvarchar |  | Stok model grubu |
| `Name` | nvarchar |  | Ad |
| `NegativeFinancial` | int |  | Eksi finansal stoka izin var mı? |
| `NegativePhysical` | int |  | Eksi fiziksel stoka izin var mı? |
| `PdsDispositionCode` | nvarchar |  | Parti kullanım durumu kodu |
| `PdsSameLot` | int |  | Aynı partiden karşıla |
| `PdsVendorCheckItem` | int |  | Onaylı satıcı denetimi |
| `QuarantineControl` | int |  | Karantina denetimi |
| `StandardCost` | int |  | Standart maliyet mi? |
| `StockedProduct` | int |  | Stoklu ürün |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## InventModelGroupItem

Stokun model grubu

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `ModelGroupDataAreaId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemDataAreaId` | nvarchar |  | Stokun şirketi |
| `ItemId` | nvarchar |  | Stok kodu |
| `ModelGroupId` | nvarchar |  | Stok model grubu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ItemId` | [`InventTable`](#inventtable) | ItemId ile eşleşir |
| `ModelGroupId` | [`InventModelGroup`](#inventmodelgroup) | ModelGroupId ile eşleşir |

## InventItemBarcode

Stok barkodları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `RetailShowForItem`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `barcodeSetupId` | nvarchar |  | Barkod ayarı |
| `Blocked` | int |  | Bloke durumu |
| `description` | nvarchar |  | Açıklama |
| `inventDimId` | nvarchar |  | Stok boyutu kimliği |
| `itemBarCode` | nvarchar |  | Barkod |
| `itemId` | nvarchar |  | Stok kodu |
| `qty` | numeric |  | Miktar |
| `RetailVariantId` | nvarchar |  | Perakende varyant numarası |
| `UnitID` | nvarchar |  | Birim kodu |
| `useForInput` | int |  | Okutmada kullanılır mı? |
| `useForPrinting` | int |  | Yazdırmada kullanılır mı? |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `barcodeSetupId` | [`BarcodeSetup`](#barcodesetup) | barcodeSetupId ile eşleşir |
| `inventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |

## InventItemGTIN

Stok GTIN kodları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `GlobalTradeItemNumber`, `GTINSetup`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `description` | nvarchar |  | Açıklama |
| `inventDimId` | nvarchar |  | Stok boyutu kimliği |
| `itemId` | nvarchar |  | Stok kodu |
| `UnitId` | nvarchar |  | Birim kodu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `inventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |

## InventItemPrice

Etkin stok maliyetleri ve fiyatları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ActivationDate`, `StdCostTransDate`, `StdCostVoucher`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CostingType` | int |  | Maliyetlendirme türü |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `ItemId` | nvarchar |  | Stok kodu |
| `Markup` | numeric |  | Masraf |
| `Price` | numeric |  | Fiyat |
| `PriceAllocateMarkup` | int |  | Fiyata masraf dağıt |
| `PriceCalcId` | nvarchar |  | Fiyat hesaplama kimliği |
| `PriceQty` | numeric |  | Fiyatın geçerli olduğu miktar |
| `PriceType` | int |  | Fiyat türü |
| `PriceUnit` | numeric |  | Fiyat birimi |
| `UnitID` | nvarchar |  | Birim kodu |
| `VersionId` | nvarchar |  | Sürüm kodu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](#inventtable) | ItemId ile eşleşir |

## InventItemPriceSim

Bekleyen stok maliyetleri ve fiyatları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FromDate` | datetime |  | Başlangıç günü |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `ItemId` | nvarchar |  | Stok kodu |
| `Markup` | numeric |  | Masraf |
| `Price` | numeric |  | Fiyat |
| `PriceAllocateMarkup` | int |  | Fiyata masraf dağıt |
| `PriceCalcId` | nvarchar |  | Fiyat hesaplama kimliği |
| `PriceQty` | numeric |  | Fiyatın geçerli olduğu miktar |
| `PriceType` | int |  | Fiyat türü |
| `PriceUnit` | numeric |  | Fiyat birimi |
| `UnitID` | nvarchar |  | Birim kodu |
| `VersionId` | nvarchar |  | Sürüm kodu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](#inventtable) | ItemId ile eşleşir |

## InventItemSalesSetup

Stokun satış sipariş ayarları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `OverrideSalesLeadTime`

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
| `DeliveryDateControlType` | int |  | Teslimat tarihi denetimi |
| `HighestQty` | numeric |  | En yüksek miktar |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `InventDimIdDefault` | nvarchar |  | Varsayılan stok boyutu |
| `ItemId` | nvarchar |  | Stok kodu |
| `LeadTime` | int |  | Tedarik süresi |
| `LowestQty` | numeric |  | En düşük miktar |
| `MandatoryInventLocation` | int |  | Depo zorunlu |
| `MandatoryInventSite` | int |  | Site zorunlu |
| `MultipleQty` | numeric |  | Sipariş katı |
| `Override` | int |  | Geçersiz kıl |
| `StandardQty` | numeric |  | Standart miktar |
| `Stopped` | int |  | Durduruldu |
| `Sequence` | bigint |  | Sıra |
| `OverrideDefaultStorageDimensions` | int |  | Varsayılan depolama boyutlarını geçersiz kıl |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `InventDimIdDefault` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](#inventtable) | ItemId ile eşleşir |

## InventItemPurchSetup

Stokun satınalma sipariş ayarları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CalendarDays` | int |  | Takvim günü olarak süre |
| `HighestQty` | numeric |  | En yüksek miktar |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `InventDimIdDefault` | nvarchar |  | Varsayılan stok boyutu |
| `ItemId` | nvarchar |  | Stok kodu |
| `LeadTime` | int |  | Tedarik süresi |
| `LowestQty` | numeric |  | En düşük miktar |
| `MandatoryInventLocation` | int |  | Depo zorunlu |
| `MandatoryInventSite` | int |  | Site zorunlu |
| `MultipleQty` | numeric |  | Sipariş katı |
| `Override` | int |  | Geçersiz kıl |
| `StandardQty` | numeric |  | Standart miktar |
| `Stopped` | int |  | Durduruldu |
| `Sequence` | bigint |  | Sıra |
| `OverrideDefaultStorageDimensions` | int |  | Varsayılan depolama boyutlarını geçersiz kıl |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `InventDimIdDefault` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](#inventtable) | ItemId ile eşleşir |

## InventItemInventSetup

Stokun stok sipariş ayarları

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
| `CalendarDays` | int |  | Takvim günü olarak süre |
| `DeliveryDateControlType` | int |  | Teslimat tarihi denetimi |
| `HighestQty` | numeric |  | En yüksek miktar |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `InventDimIdDefault` | nvarchar |  | Varsayılan stok boyutu |
| `ItemId` | nvarchar |  | Stok kodu |
| `LeadTime` | int |  | Tedarik süresi |
| `LowestQty` | numeric |  | En düşük miktar |
| `MandatoryInventLocation` | int |  | Depo zorunlu |
| `MandatoryInventSite` | int |  | Site zorunlu |
| `MultipleQty` | numeric |  | Sipariş katı |
| `Override` | int |  | Geçersiz kıl |
| `StandardQty` | numeric |  | Standart miktar |
| `Stopped` | int |  | Durduruldu |
| `Sequence` | bigint |  | Sıra |
| `OverrideDefaultStorageDimensions` | int |  | Varsayılan depolama boyutlarını geçersiz kıl |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `InventDimIdDefault` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](#inventtable) | ItemId ile eşleşir |

## InventItemLocation

Stokun depo ayarları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `wMSPickingLocation`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CountGroupId` | nvarchar |  | Sayım grubu |
| `inventDimId` | nvarchar |  | Stok boyutu kimliği |
| `ItemId` | nvarchar |  | Stok kodu |
| `WMSLocationIdDefaultIssue` | nvarchar |  | Varsayılan çıkış yeri |
| `WMSLocationIdDefaultReceipt` | nvarchar |  | Varsayılan kabul konumu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `inventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](#inventtable) | ItemId ile eşleşir |

## InventBuyerGroup

Alıcı grupları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `Group` | nvarchar |  | Grup |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## BarcodeSetup

Barkod ayarları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `fontName`, `fontSize`, `RetailBarcodeMask`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `barcodeSetupId` | nvarchar |  | Barkod ayarı |
| `barcodeType` | int |  | Barkod türü |
| `description` | nvarchar |  | Açıklama |
| `maximumLength` | int |  | En fazla uzunluk |
| `minimumLength` | int |  | En az uzunluk |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## UnitOfMeasure

Ölçü birimleri

> Bu tablo kaynakta bulunmadı; yalnızca yaygın bilinen alanları yazıldı.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Symbol` | nvarchar |  | Birim simgesi (belgelerdeki birim kodu) * |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## UnitOfMeasureConversion

Ölçü birimi çevrimleri

> Bu tablo kaynakta bulunmadı; yalnızca yaygın bilinen alanları yazıldı.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FromUnitOfMeasure` | bigint |  | Çevrilen birim (UnitOfMeasure.RecId) * |
| `ToUnitOfMeasure` | bigint |  | Hedef birim (UnitOfMeasure.RecId) * |
| `Factor` | numeric |  | Çevrim katsayısı * |
| `Numerator` | int |  | Pay * |
| `Denominator` | int |  | Payda * |
| `Product` | bigint |  | Ürüne özel çevrimde ürün * |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

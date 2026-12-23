# Fiyat ve İskonto Modülü

[← Ana sayfa](../README.md) · 13 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`PriceDiscTable`](#pricedisctable) | Geçerli ticari anlaşmalar (fiyat ve iskonto) | 30 |
| [`PriceDiscGroup`](#pricediscgroup) | Fiyat ve iskonto grupları | 7 |
| [`PriceDiscAdmTable`](#pricediscadmtable) | Ticari anlaşma günlüğü başlığı | 8 |
| [`PriceDiscAdmTrans`](#pricediscadmtrans) | Ticari anlaşma günlüğü satırları | 31 |
| [`PriceDiscAdmName`](#pricediscadmname) | Ticari anlaşma günlüğü adları | 5 |
| [`PriceParameters`](#priceparameters) | Fiyat parametreleri | 3 |
| [`AgreementHeader`](#agreementheader) | Satış ve satınalma sözleşmesi başlığı | 9 |
| [`AgreementLine`](#agreementline) | Sözleşme satırları | 17 |
| [`AgreementLineReleasedLine`](#agreementlinereleasedline) | Sözleşmeden kullanılan sipariş satırları | 4 |
| [`AgreementClassification`](#agreementclassification) | Sözleşme sınıfları | 6 |
| [`SuppItemTable`](#suppitemtable) | Bedelsiz veya ek ürün kuralları | 12 |
| [`PdsRebateAgreement`](#pdsrebateagreement) | Müşteri ciro primi anlaşmaları | 10 |
| [`PdsRebateTable`](#pdsrebatetable) | Müşteri ciro primi hareketleri | 19 |

## PriceDiscTable

Geçerli ticari anlaşmalar (fiyat ve iskonto)

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `MCRFixedAmountCur`, `MCRMerchandisingEventID`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccountCode` | int |  | Cari veya hesap kapsamı (tek, grup, hepsi) |
| `AccountRelation` | nvarchar |  | İlişkili hesap veya grup |
| `Agreement` | nvarchar |  | Sözleşme |
| `AllocateMarkup` | int |  | Masrafı dağıt |
| `Amount` | numeric |  | Tutar |
| `CalendarDays` | int |  | Takvim günü olarak süre |
| `Currency` | nvarchar |  | Para birimi |
| `DeliveryTime` | int |  | Teslimat saati |
| `DisregardLeadTime` | int |  | Tedarik süresini dikkate alma |
| `FromDate` | datetime |  | Başlangıç günü |
| `GenericCurrency` | int |  | Genel para birimi |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `ItemCode` | int |  | Stok kapsamı (tek, grup, hepsi) |
| `ItemRelation` | nvarchar |  | Stok ilişkisi (stok veya grup) |
| `Markup` | numeric |  | Masraf |
| `MCRPriceDiscGroupType` | int |  | Fiyat iskonto grubu türü |
| `Module` | int |  | Modül |
| `OriginalPriceDiscAdmTransRecId` | bigint |  | Kaynak ticari anlaşma günlüğü satırı |
| `PDSCalculationId` | nvarchar |  | Hesaplama kimliği |
| `Percent1` | numeric |  | Yüzde 1 |
| `Percent2` | numeric |  | Yüzde 2 |
| `PriceUnit` | numeric |  | Fiyat birimi |
| `QuantityAmountFrom` | numeric |  | Miktar alt sınırı |
| `QuantityAmountTo` | numeric |  | Miktar üst sınırı |
| `relation` | int |  | İlişki |
| `SearchAgain` | int |  | Yeniden ara |
| `ToDate` | datetime |  | Bitiş günü |
| `UnitId` | nvarchar |  | Birim kodu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `Currency` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |

## PriceDiscGroup

Fiyat ve iskonto grupları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `RetailCheckSalesPriceStatus`, `RetailPricingPriorityNumber`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GroupId` | nvarchar |  | Grup kodu |
| `MCRPriceDiscGroupType` | int |  | Fiyat iskonto grubu türü |
| `Module` | int |  | Modül |
| `Name` | nvarchar |  | Ad |
| `Type` | int |  | Tür |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## PriceDiscAdmTable

Ticari anlaşma günlüğü başlığı

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ExportCurrentPrice`, `LockedForDeletion`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DefaultRelation` | int |  | Varsayılan ilişki |
| `JournalName` | nvarchar |  | Günlük adı |
| `JournalNum` | nvarchar |  | Günlük numarası |
| `Name` | nvarchar |  | Ad |
| `Posted` | int |  | Kaydedildi |
| `PostedDate` | datetime |  | Kaydetme tarihi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## PriceDiscAdmTrans

Ticari anlaşma günlüğü satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `DifferentFromPosted`, `MustBeDeleted`, `PriceDiscTableRef`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccountCode` | int |  | Cari veya hesap kapsamı (tek, grup, hepsi) |
| `AccountRelation` | nvarchar |  | İlişkili hesap veya grup |
| `Agreement` | nvarchar |  | Sözleşme |
| `AllocateMarkup` | int |  | Masrafı dağıt |
| `Amount` | numeric |  | Tutar |
| `CalendarDays` | int |  | Takvim günü olarak süre |
| `Currency` | nvarchar |  | Para birimi |
| `DeliveryTime` | int |  | Teslimat saati |
| `DisregardLeadTime` | int |  | Tedarik süresini dikkate alma |
| `FromDate` | datetime |  | Başlangıç günü |
| `GenericCurrency` | int |  | Genel para birimi |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `ItemCode` | int |  | Stok kapsamı (tek, grup, hepsi) |
| `ItemRelation` | nvarchar |  | Stok ilişkisi (stok veya grup) |
| `JournalNum` | nvarchar |  | Günlük numarası |
| `LineNum` | numeric |  | Satır numarası |
| `Log` | nvarchar |  | Günlük kaydı |
| `Markup` | numeric |  | Masraf |
| `Module` | int |  | Modül |
| `PDSCalculationId` | nvarchar |  | Hesaplama kimliği |
| `Percent1` | numeric |  | Yüzde 1 |
| `Percent2` | numeric |  | Yüzde 2 |
| `PriceUnit` | numeric |  | Fiyat birimi |
| `QuantityAmountFrom` | numeric |  | Miktar alt sınırı |
| `QuantityAmountTo` | numeric |  | Miktar üst sınırı |
| `relation` | int |  | İlişki |
| `SearchAgain` | int |  | Yeniden ara |
| `ToDate` | datetime |  | Bitiş günü |
| `UnitId` | nvarchar |  | Birim kodu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `Currency` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |

## PriceDiscAdmName

Ticari anlaşma günlüğü adları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DefaultRelation` | int |  | Varsayılan ilişki |
| `JournalName` | nvarchar |  | Günlük adı |
| `Name` | nvarchar |  | Ad |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## PriceParameters

Fiyat parametreleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `PurchEndAccountAll`, `PurchEndAllAll`, `PurchEndGroupAll`, `PurchLineAccountAll`, `PurchLineAccountGroup`, `PurchLineAccountItem`, `PurchLineAllAll`, `PurchLineAllGroup`, `PurchLineAllItem`, `PurchLineGroupAll`, `PurchLineGroupGroup`, `PurchLineGroupItem`, `PurchMultiLnAccountAll`, `PurchMultiLnAccountGroup`, `PurchMultiLnAllAll`, `PurchMultiLnAllGroup`, `PurchMultiLnGroupAll`, `PurchMultiLnGroupGroup`, `PurchPriceAccountItem`, `PurchPriceAllItem`, `PurchPriceGroupItem`, `SalesEndAccountAll`, `SalesEndAllAll`, `SalesEndGroupAll`, `SalesLineAccountAll`, `SalesLineAccountGroup`, `SalesLineAccountItem`, `SalesLineAllAll`, `SalesLineAllGroup`, `SalesLineAllItem`, `SalesLineGroupAll`, `SalesLineGroupGroup`, `SalesLineGroupItem`, `SalesMultiLnAccountAll`, `SalesMultiLnAccountGroup`, `SalesMultiLnAllAll`, `SalesMultiLnAllGroup`, `SalesMultiLnGroupAll`, `SalesMultiLnGroupGroup`, `SalesPriceAccountItem`, `SalesPriceAllItem`, `SalesPriceGroupItem`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Key` | int |  | Anahtar |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## AgreementHeader

Satış ve satınalma sözleşmesi başlığı

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `AgreementState`, `DefaultAgreementLineEffectiveDate`, `DefaultAgreementLineExpirationDate`, `DefaultAgreementLineType`, `DocumentExternalReference`, `DocumentTitle`, `EarliestLineEffectiveDate`, `LatestLineExpirationDate`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AgreementClassification` | bigint |  | Sözleşme sınıfı |
| `Currency` | nvarchar |  | Para birimi |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `InstanceRelationType` | bigint |  | Kaydın gerçek (alt) tablo numarası |
| `InterCompanySkipUpdate` | int |  | Şirketler arası güncellemeyi atla |
| `IsDeleted` | int |  | Silindi mi? |
| `Language` | nvarchar |  | Dil |
| `Originator` | bigint |  | Başlatan |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AgreementClassification` | [`AgreementClassification`](#agreementclassification) | RecId ile eşleşir |
| `Currency` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |

## AgreementLine

Sözleşme satırları

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `AgreedReleaseLineMaxAmount`, `AgreedReleaseLineMinAmount`, `AgreementLineProduct`, `AgreementLineType`, `IsMaxEnforced`, `IsPriceInformationMandatory`, `LineDiscountPercent`, `ProjectProjId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Agreement` | bigint |  | Sözleşme |
| `Category` | bigint |  | Kategori |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `EffectiveDate` | datetime |  | Yürürlük tarihi |
| `ExpirationDate` | datetime |  | Geçerlilik bitiş tarihi |
| `InstanceRelationType` | bigint |  | Kaydın gerçek (alt) tablo numarası |
| `InterCompanySkipUpdate` | int |  | Şirketler arası güncellemeyi atla |
| `InventDimDataAreaId` | nvarchar |  | Stok boyutunun şirketi |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `IsDeleted` | int |  | Silindi mi? |
| `IsModified` | int |  | Değiştirildi mi? |
| `ItemDataAreaId` | nvarchar |  | Stokun şirketi |
| `ItemId` | nvarchar |  | Stok kodu |
| `LineNumber` | numeric |  | Satır no |
| `ProjectDataAreaId` | nvarchar |  | Projenin şirketi |
| `Currency` | nvarchar |  | Para birimi |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `Currency` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |

## AgreementLineReleasedLine

Sözleşmeden kullanılan sipariş satırları

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `AgreementLine`, `CustInvoiceTrans`, `ProjInvoiceItem`, `PurchLineDataAreaId`, `PurchLineInventTransId`, `ReferenceRelationType`, `SalesLineDataAreaId`, `SalesLineInventTransId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `IsDeleted` | int |  | Silindi mi? |
| `IsModified` | int |  | Değiştirildi mi? |
| `VendInvoiceTrans` | bigint |  | Satıcı faturası satırı |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `VendInvoiceTrans` | [`VendInvoiceTrans`](05-satici.md#vendinvoicetrans) | RecId ile eşleşir |

## AgreementClassification

Sözleşme sınıfları

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `AgreementRelationType`, `ClassificationCategory`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `IsImmutable` | int |  | Değiştirilemez mi? |
| `Name` | nvarchar |  | Ad |
| `PrimaryResponsibleWorker` | bigint |  | Birincil sorumlu çalışan |
| `SecondaryResponsibleWorker` | bigint |  | İkinci sorumlu çalışan |
| `MatchingPolicy` | int |  | Eşleştirme ilkesi |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## SuppItemTable

Bedelsiz veya ek ürün kuralları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `SuppItemInventDimId`, `MinimumQty`, `SuppItemFree`, `SuppItemId`, `SuppItemOnlyOnce`, `SuppItemOptional`, `SuppItemQty`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccountCode` | int |  | Cari veya hesap kapsamı (tek, grup, hepsi) |
| `AccountRelation` | nvarchar |  | İlişkili hesap veya grup |
| `FromDate` | datetime |  | Başlangıç günü |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `ItemCode` | int |  | Stok kapsamı (tek, grup, hepsi) |
| `ItemRelation` | nvarchar |  | Stok ilişkisi (stok veya grup) |
| `Module` | int |  | Modül |
| `MultipleQty` | numeric |  | Sipariş katı |
| `ToDate` | datetime |  | Bitiş günü |
| `UnitId` | nvarchar |  | Birim kodu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |

## PdsRebateAgreement

Müşteri ciro primi anlaşmaları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `IsTaxable`, `PdsApprovalRequired`, `PdsCumulateSalesBy`, `PdsCustRebateCode`, `PdsCustRebateRelation`, `pdsFindNext`, `PdsItemRebateCode`, `PdsItemRebateRelation`, `PdsRebateLineBreakType`, `PdsRebateMinAmt`, `PdsRebateMinQty`, `PdsRebateProgramType`, `PdsRebateTakenFrom`, `PdsRebateUnit`, `PdsUnitType`, `RebateCalcDateType`, `RebateCurrency`, `RebateCustomizedPeriodType`, `RebateGenericCurrency`, `RebateUOMOption`, `TAMCustRebateApprovalStatus`, `TAMMerchandisingEventID`, `TAMPaymentType`, `TAMVendPayTo`, `Validated`, `Verifier`, `RebateAgreementId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `LedgerDimension` | bigint |  | Hesap ve boyut birleşimi (LedgerDimension) |
| `Note` | nvarchar |  | Not |
| `OffsetLedgerDimension` | bigint |  | Karşı hesap ve boyut birleşimi |
| `PdsPaymtType` | int |  | Ciro primi ödeme türü |
| `PdsRebateType` | nvarchar |  | Ciro primi türü |
| `ValidFrom` | datetime |  | Geçerlilik başlangıcı |
| `ValidTo` | datetime |  | Geçerlilik sonu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |
| `OffsetLedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |

## PdsRebateTable

Müşteri ciro primi hareketleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `custInvoiceTransRefRecId`, `PdsCorrectedRebateAmt`, `PdsCustInvoiceJourRefRecId`, `PdsCustomerRef`, `PdsCWSalesInvoicedQty`, `PdsMarkForCredit`, `PdsProcessDate`, `PdsRebateAdjustmentDate`, `PdsRebateAgreementRefRecId`, `PdsRebateAmt`, `PdsRebateAmtType`, `PdsRebateBalance`, `PdsRebateId`, `PdsRebateJournalRefNum`, `PdsRebatePayTo`, `PdsRebateStatus`, `PdsRebateValue`, `PdsStartingRebateAmt`, `RebateAgreementLineRefRecId`, `RebateCalcDate`, `SalesInvoiceDate`, `SalesInvoicedQty`, `SalesInvoiceId`, `SalesLineRefRecId`, `SalesNetExtendedPrice`, `SalesTableRefRecId`, `TAMMerchandisingEventID`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `CustAccount` | nvarchar |  | Müşteri hesabı |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `InventTransId` | nvarchar |  | Lot kimliği (stok hareketi bağlantısı) |
| `ItemId` | nvarchar |  | Stok kodu |
| `LedgerDimension` | bigint |  | Hesap ve boyut birleşimi (LedgerDimension) |
| `OffsetDefaultDimension` | bigint |  | Karşı hesabın varsayılan boyutları |
| `OffsetLedgerDimension` | bigint |  | Karşı hesap ve boyut birleşimi |
| `PdsCustRebateGroupId` | nvarchar |  | Müşteri ciro primi grubu |
| `PdsItemRebateGroupId` | nvarchar |  | Stok ciro primi grubu |
| `PdsPaymtType` | int |  | Ciro primi ödeme türü |
| `PdsRebateType` | nvarchar |  | Ciro primi türü |
| `SalesAmount` | numeric |  | Satış tutarı |
| `SalesId` | nvarchar |  | Satış siparişi numarası |
| `SalesPriceUnit` | numeric |  | Satış fiyatı birimi |
| `TaxGroup` | nvarchar |  | Vergi grubu |
| `TaxItemGroup` | nvarchar |  | Stok vergi grubu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `CustAccount` | [`CustTable`](04-musteri.md#custtable) | AccountNum ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |
| `OffsetLedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |
| `SalesId` | [`SalesTable`](09-satis.md#salestable) | SalesId ile eşleşir |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |

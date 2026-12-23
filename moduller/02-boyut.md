# Finansal Boyutlar Modülü

[← Ana sayfa](../README.md) · 20 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`DimensionAttribute`](#dimensionattribute) | Finansal boyut tanımları (departman, masraf merkezi) | 7 |
| [`DimensionAttributeValue`](#dimensionattributevalue) | Finansal boyut değerleri | 13 |
| [`DimensionAttributeValueCombination`](#dimensionattributevaluecombination) | Hesap ve boyut birleşimleri (LedgerDimension) | 8 |
| [`DimensionAttributeValueSet`](#dimensionattributevalueset) | Varsayılan boyut kümeleri (DefaultDimension) | 5 |
| [`DimensionAttributeValueSetItem`](#dimensionattributevaluesetitem) | Varsayılan boyut kümesinin değerleri | 5 |
| [`DimensionAttributeLevelValue`](#dimensionattributelevelvalue) | Birleşimdeki boyutların sıralı değerleri | 6 |
| [`DimensionAttributeValueGroup`](#dimensionattributevaluegroup) | Boyut değeri grupları | 5 |
| [`DimensionAttributeValueGroupCombination`](#dimensionattributevaluegroupcombination) | Birleşim ile değer grubunun bağlantısı | 4 |
| [`DimensionAttributeSet`](#dimensionattributeset) | Boyut kümeleri | 2 |
| [`DimensionAttributeSetItem`](#dimensionattributesetitem) | Boyut kümesindeki boyutlar | 3 |
| [`DimensionHierarchy`](#dimensionhierarchy) | Boyut hiyerarşileri (hesap yapıları) | 6 |
| [`DimensionHierarchyLevel`](#dimensionhierarchylevel) | Hiyerarşinin düzeyleri | 4 |
| [`DimensionFinancialTag`](#dimensionfinancialtag) | Özel boyut değerleri | 4 |
| [`DimensionFinancialTagTranslation`](#dimensionfinancialtagtranslation) | Özel boyut değerlerinin çevirileri | 4 |
| [`DimensionConstraintTree`](#dimensionconstrainttree) | Hesap yapısının kısıt ağacı | 2 |
| [`DimensionConstraintNode`](#dimensionconstraintnode) | Kısıt ağacının düğümleri | 6 |
| [`DimensionConstraintNodeCriteria`](#dimensionconstraintnodecriteria) | Kısıt düğümünün izin verdiği değerler | 2 |
| [`DimensionRule`](#dimensionrule) | Gelişmiş kural yapıları | 6 |
| [`DimensionAlias`](#dimensionalias) | Hesap ve boyut kısaltmaları | 6 |
| [`DimensionAttributeValueConsolidation`](#dimensionattributevalueconsolidation) | Boyut değerinin konsolidasyon karşılığı | 5 |

## DimensionAttribute

Finansal boyut tanımları (departman, masraf merkezi)

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `BackingEntityKeyFieldId`, `BackingEntityKeyFieldName`, `BackingEntityTableId`, `BackingEntityValueFieldId`, `BackingEntityValueFieldName`, `KeyAttribute`, `NameAttribute`, `ReportColumnName`, `TranslationKeyFieldId`, `TranslationKeyFieldName`, `TranslationLanguageIdFieldId`, `TranslationLanguageIdFieldName`, `TranslationNameFieldId`, `TranslationNameFieldName`, `TranslationTableId`, `TranslationTableName`, `UseTranslationNameMethod`, `ValueAttribute`, `ViewName`, `TranslationViewKeyFieldName`, `TranslationViewLanguageIdFieldName`, `TranslationViewName`, `TranslationViewNameFieldName`, `TranslationViewSystemLanguageIdFieldName`, `TranslationViewTranslatedNameFieldName`, `TranslationViewValueFieldName`, `TranslationViewId`, `TranslationViewKeyFieldId`, `TranslationViewLanguageIdFieldId`, `TranslationViewNameFieldId`, `TranslationViewSystemLanguageIdFieldId`, `TranslationViewTranslatedNameFieldId`, `TranslationViewValueFieldId`, `DimensionKeyColumnName`, `CopyValuesOnCreate`, `GiveDerivedDimensionsPrecedence`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BackingEntityTableName` | nvarchar |  | Boyutun kaynak tablosu |
| `BackingEntityType` | int |  | Boyutun kaynak türü |
| `HashKey` | uniqueidentifier |  | Özet anahtarı |
| `Name` | nvarchar |  | Ad |
| `Type` | int |  | Tür |
| `DimensionValueColumnName` | nvarchar |  | Boyut değerinin sütun adı |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## DimensionAttributeValue

Finansal boyut değerleri

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `GroupDimension`, `IsBlockedForManualEntry`, `CachedInvariantName`, `CachedName`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ActiveFrom` | datetime |  | Etkinlik başlangıcı |
| `ActiveTo` | datetime |  | Etkinlik bitişi |
| `CachedDisplayValue` | nvarchar |  | Boyut değeri (görünen) |
| `DimensionAttribute` | bigint |  | Finansal boyut |
| `EntityInstance` | bigint |  | Boyutun bağlı olduğu kayıt |
| `HashKey` | uniqueidentifier |  | Özet anahtarı |
| `IsDeleted` | int |  | Silindi mi? |
| `IsSuspended` | int |  | Askıda mı? |
| `IsTotal` | int |  | Toplam değeri mi? |
| `DisplayValue` | nvarchar |  | Görünen değer |
| `BackingRecordDataAreaId` | nvarchar |  | Kaynak kaydın şirketi |
| `Owner` | bigint |  | Sahibi |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DimensionAttribute` | [`DimensionAttribute`](#dimensionattribute) | RecId ile eşleşir |

## DimensionAttributeValueCombination

Hesap ve boyut birleşimleri (LedgerDimension)

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `DataAreaForCreation`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccountStructure` | bigint |  | Hesap yapısı |
| `DisplayValue` | nvarchar |  | Görünen değer |
| `Hash` | varbinary |  | Kaydı bulmak için kullanılan özet değer |
| `LedgerDimensionType` | int |  | Hesap birleşimi türü |
| `ImpliedDataAreaId` | nvarchar |  | Bağlı şirket |
| `MainAccount` | bigint |  | Ana hesap |
| `MainAccountValue` | nvarchar |  | Ana hesap değeri |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `MainAccount` | [`MainAccount`](01-genel-muhasebe.md#mainaccount) | RecId ile eşleşir |

## DimensionAttributeValueSet

Varsayılan boyut kümeleri (DefaultDimension)

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Hash` | varbinary |  | Kaydı bulmak için kullanılan özet değer |
| `ImpliedDataAreaId` | nvarchar |  | Bağlı şirket |
| `MainAccount` | bigint |  | Ana hesap |
| `MainAccountValue` | nvarchar |  | Ana hesap değeri |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## DimensionAttributeValueSetItem

Varsayılan boyut kümesinin değerleri

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DimensionAttributeValue` | bigint |  | Finansal boyut değeri |
| `DimensionAttributeValueSet` | bigint |  | Boyut kümesi |
| `DisplayValue` | nvarchar |  | Görünen değer |
| `BackingRecordDataAreaId` | nvarchar |  | Kaynak kaydın şirketi |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DimensionAttributeValue` | [`DimensionAttributeValue`](#dimensionattributevalue) | RecId ile eşleşir |
| `DimensionAttributeValueSet` | [`DimensionAttributeValueSet`](#dimensionattributevalueset) | RecId ile eşleşir |

## DimensionAttributeLevelValue

Birleşimdeki boyutların sıralı değerleri

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DimensionAttributeValue` | bigint |  | Finansal boyut değeri |
| `DimensionAttributeValueGroup` | bigint |  | Boyut değeri grubu |
| `DisplayValue` | nvarchar |  | Görünen değer |
| `Ordinal` | int |  | Sıra değeri |
| `BackingRecordDataAreaId` | nvarchar |  | Kaynak kaydın şirketi |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DimensionAttributeValue` | [`DimensionAttributeValue`](#dimensionattributevalue) | RecId ile eşleşir |
| `DimensionAttributeValueGroup` | [`DimensionAttributeValueGroup`](#dimensionattributevaluegroup) | RecId ile eşleşir |

## DimensionAttributeValueGroup

Boyut değeri grupları

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DimensionHierarchy` | bigint |  | Boyut hiyerarşisi |
| `Hash` | varbinary |  | Kaydı bulmak için kullanılan özet değer |
| `Levels` | int |  | Düzey sayısı |
| `ImpliedDataAreaId` | nvarchar |  | Bağlı şirket |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DimensionHierarchy` | [`DimensionHierarchy`](#dimensionhierarchy) | RecId ile eşleşir |

## DimensionAttributeValueGroupCombination

Birleşim ile değer grubunun bağlantısı

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DimensionAttributeValueCombination` | bigint |  | Hesap ve boyut birleşimi |
| `DimensionAttributeValueGroup` | bigint |  | Boyut değeri grubu |
| `Ordinal` | int |  | Sıra değeri |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DimensionAttributeValueCombination` | [`DimensionAttributeValueCombination`](#dimensionattributevaluecombination) | RecId ile eşleşir |
| `DimensionAttributeValueGroup` | [`DimensionAttributeValueGroup`](#dimensionattributevaluegroup) | RecId ile eşleşir |

## DimensionAttributeSet

Boyut kümeleri

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `BaseEnumType`, `BaseEnumTypeName`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Hash` | varbinary |  | Kaydı bulmak için kullanılan özet değer |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## DimensionAttributeSetItem

Boyut kümesindeki boyutlar

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `EnumerationValue`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DimensionAttribute` | bigint |  | Finansal boyut |
| `DimensionAttributeSet` | bigint |  | Finansal boyut kümesi |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DimensionAttribute` | [`DimensionAttribute`](#dimensionattribute) | RecId ile eşleşir |
| `DimensionAttributeSet` | [`DimensionAttributeSet`](#dimensionattributeset) | RecId ile eşleşir |

## DimensionHierarchy

Boyut hiyerarşileri (hesap yapıları)

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `DeletedVersion`, `DraftDescription`, `DraftName`, `IsSystemGenerated`, `FocusState`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `HashKey` | uniqueidentifier |  | Özet anahtarı |
| `IsDraft` | int |  | Taslak mı? |
| `Name` | nvarchar |  | Ad |
| `StructureType` | int |  | Yapı türü |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## DimensionHierarchyLevel

Hiyerarşinin düzeyleri

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `TemporaryDimensionHierarchyLevel`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DimensionAttribute` | bigint |  | Finansal boyut |
| `DimensionHierarchy` | bigint |  | Boyut hiyerarşisi |
| `Level` | int |  | Düzey |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DimensionAttribute` | [`DimensionAttribute`](#dimensionattribute) | RecId ile eşleşir |
| `DimensionHierarchy` | [`DimensionHierarchy`](#dimensionhierarchy) | RecId ile eşleşir |

## DimensionFinancialTag

Özel boyut değerleri

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `FinancialTagCategory` | bigint |  | Özel boyut kategorisi |
| `Value` | nvarchar |  | Değer |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## DimensionFinancialTagTranslation

Özel boyut değerlerinin çevirileri

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `DimensionFinancialTag` | bigint |  | Özel boyut değeri |
| `LanguageId` | nvarchar |  | Dil kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DimensionFinancialTag` | [`DimensionFinancialTag`](#dimensionfinancialtag) | RecId ile eşleşir |

## DimensionConstraintTree

Hesap yapısının kısıt ağacı

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `LastModifiedId`, `IsActivating`, `ActivationBatchId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DimensionHierarchy` | bigint |  | Boyut hiyerarşisi |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DimensionHierarchy` | [`DimensionHierarchy`](#dimensionhierarchy) | RecId ile eşleşir |

## DimensionConstraintNode

Kısıt ağacının düğümleri

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `DimensionConstraintTree`, `DimensionHierarchyLevel`, `HasErrorInChildren`, `IsOptional`, `IsOverlapping`, `ParentConstraintNode`, `TemporaryConstraintNode`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ActiveFrom` | datetime |  | Etkinlik başlangıcı |
| `ActiveTo` | datetime |  | Etkinlik bitişi |
| `Description` | nvarchar |  | Açıklama |
| `Name` | nvarchar |  | Ad |
| `Ordinal` | int |  | Sıra değeri |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## DimensionConstraintNodeCriteria

Kısıt düğümünün izin verdiği değerler

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `DimensionConstraintNode`, `IsFromOpen`, `IsToOpen`, `RangeFrom`, `RangeTo`, `TemporaryOrdinal`, `WildCardString`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Ordinal` | int |  | Sıra değeri |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## DimensionRule

Gelişmiş kural yapıları

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccountStructure` | bigint |  | Hesap yapısı |
| `Description` | nvarchar |  | Açıklama |
| `IsDraft` | int |  | Taslak mı? |
| `Name` | nvarchar |  | Ad |
| `Type` | int |  | Tür |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## DimensionAlias

Hesap ve boyut kısaltmaları

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `AliasType`, `UserInfo`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DimensionAttribute` | bigint |  | Finansal boyut |
| `DimensionAttributeValueCombination` | bigint |  | Hesap ve boyut birleşimi |
| `LegalEntity` | bigint |  | Şirket (tüzel kişi) |
| `Name` | nvarchar |  | Ad |
| `UserGroupInfo` | nvarchar |  | Kullanıcı grubu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DimensionAttribute` | [`DimensionAttribute`](#dimensionattribute) | RecId ile eşleşir |
| `DimensionAttributeValueCombination` | [`DimensionAttributeValueCombination`](#dimensionattributevaluecombination) | RecId ile eşleşir |
| `UserGroupInfo` | [`UserGroupInfo`](23-sistem.md#usergroupinfo) | Id ile eşleşir |

## DimensionAttributeValueConsolidation

Boyut değerinin konsolidasyon karşılığı

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DataArea` | nvarchar |  | Şirket kodu |
| `DimensionAttribute` | bigint |  | Finansal boyut |
| `DimensionAttributeValue` | bigint |  | Finansal boyut değeri |
| `DisplayValue` | nvarchar |  | Görünen değer |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DimensionAttribute` | [`DimensionAttribute`](#dimensionattribute) | RecId ile eşleşir |
| `DimensionAttributeValue` | [`DimensionAttributeValue`](#dimensionattributevalue) | RecId ile eşleşir |

# Financial Dimensions

[← Home](../README.md) · [Türkçe](../../moduller/02-boyut.md) · 20 tables

| Table | Description |
|---|---|
| [`DimensionAttribute`](#dimensionattribute) | Financial dimension definitions (department, cost center) |
| [`DimensionAttributeValue`](#dimensionattributevalue) | Financial dimension values |
| [`DimensionAttributeValueCombination`](#dimensionattributevaluecombination) | Account and dimension combinations (LedgerDimension) |
| [`DimensionAttributeValueSet`](#dimensionattributevalueset) | Default dimension sets (DefaultDimension) |
| [`DimensionAttributeValueSetItem`](#dimensionattributevaluesetitem) | Values of a default dimension set |
| [`DimensionAttributeLevelValue`](#dimensionattributelevelvalue) | Ordered values of the dimensions in a combination |
| [`DimensionAttributeValueGroup`](#dimensionattributevaluegroup) | Dimension value groups |
| [`DimensionAttributeValueGroupCombination`](#dimensionattributevaluegroupcombination) | Link between a combination and a value group |
| [`DimensionAttributeSet`](#dimensionattributeset) | Dimension sets |
| [`DimensionAttributeSetItem`](#dimensionattributesetitem) | Dimensions in a dimension set |
| [`DimensionHierarchy`](#dimensionhierarchy) | Dimension hierarchies (account structures) |
| [`DimensionHierarchyLevel`](#dimensionhierarchylevel) | Levels of a dimension hierarchy |
| [`DimensionFinancialTag`](#dimensionfinancialtag) | Custom dimension values |
| [`DimensionFinancialTagTranslation`](#dimensionfinancialtagtranslation) | Translations of custom dimension values |
| [`DimensionConstraintTree`](#dimensionconstrainttree) | Constraint tree of an account structure |
| [`DimensionConstraintNode`](#dimensionconstraintnode) | Nodes of a constraint tree |
| [`DimensionConstraintNodeCriteria`](#dimensionconstraintnodecriteria) | Values allowed by a constraint node |
| [`DimensionRule`](#dimensionrule) | Advanced rules |
| [`DimensionAlias`](#dimensionalias) | Account aliases |
| [`DimensionAttributeValueConsolidation`](#dimensionattributevalueconsolidation) | Consolidation value of a dimension value |

## DimensionAttribute

Financial dimension definitions (department, cost center)

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `BackingEntityKeyFieldId`, `BackingEntityKeyFieldName`, `BackingEntityTableId`, `BackingEntityTableName`, `BackingEntityType`, `BackingEntityValueFieldId`, `BackingEntityValueFieldName`, `HashKey`, `KeyAttribute`, `NameAttribute`, `ReportColumnName`, `TranslationKeyFieldId`, `TranslationKeyFieldName`, `TranslationLanguageIdFieldId`, `TranslationLanguageIdFieldName`, `TranslationNameFieldId`, `TranslationNameFieldName`, `TranslationTableId`, `TranslationTableName`, `UseTranslationNameMethod`, `ValueAttribute`, `ViewName`, `TranslationViewKeyFieldName`, `TranslationViewLanguageIdFieldName`, `TranslationViewName`, `TranslationViewNameFieldName`, `TranslationViewSystemLanguageIdFieldName`, `TranslationViewTranslatedNameFieldName`, `TranslationViewValueFieldName`, `TranslationViewId`, `TranslationViewKeyFieldId`, `TranslationViewLanguageIdFieldId`, `TranslationViewNameFieldId`, `TranslationViewSystemLanguageIdFieldId`, `TranslationViewTranslatedNameFieldId`, `TranslationViewValueFieldId`, `DimensionKeyColumnName`, `DimensionValueColumnName`, `CopyValuesOnCreate`, `GiveDerivedDimensionsPrecedence`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | nvarchar |  | Name |
| `Type` | int |  | Type |
| `RecId` | bigint |  | Record ID (primary key) |

## DimensionAttributeValue

Financial dimension values

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `CachedDisplayValue`, `EntityInstance`, `GroupDimension`, `HashKey`, `IsBlockedForManualEntry`, `IsSuspended`, `IsTotal`, `CachedInvariantName`, `CachedName`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ActiveFrom` | datetime |  | Active from |
| `ActiveTo` | datetime |  | Active to |
| `DimensionAttribute` | bigint |  | Dimension attribute |
| `IsDeleted` | int |  | Is deleted? |
| `DisplayValue` | nvarchar |  | Display value |
| `BackingRecordDataAreaId` | nvarchar |  | Backing record data area ID |
| `Owner` | bigint |  | Owner |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DimensionAttribute` | [`DimensionAttribute`](#dimensionattribute) | matches RecId |

## DimensionAttributeValueCombination

Account and dimension combinations (LedgerDimension)

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `Hash`, `LedgerDimensionType`, `DataAreaForCreation`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountStructure` | bigint |  | Account structure |
| `DisplayValue` | nvarchar |  | Display value |
| `ImpliedDataAreaId` | nvarchar |  | Implied data area ID |
| `MainAccount` | bigint |  | Main account |
| `MainAccountValue` | nvarchar |  | Main account value |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `MainAccount` | [`MainAccount`](01-genel-muhasebe.md#mainaccount) | matches RecId |

## DimensionAttributeValueSet

Default dimension sets (DefaultDimension)

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `Hash`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ImpliedDataAreaId` | nvarchar |  | Implied data area ID |
| `MainAccount` | bigint |  | Main account |
| `MainAccountValue` | nvarchar |  | Main account value |
| `RecId` | bigint |  | Record ID (primary key) |

## DimensionAttributeValueSetItem

Values of a default dimension set

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `DimensionAttributeValueSet`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DimensionAttributeValue` | bigint |  | Dimension attribute value |
| `DisplayValue` | nvarchar |  | Display value |
| `BackingRecordDataAreaId` | nvarchar |  | Backing record data area ID |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DimensionAttributeValue` | [`DimensionAttributeValue`](#dimensionattributevalue) | matches RecId |

## DimensionAttributeLevelValue

Ordered values of the dimensions in a combination

> Shared by all companies; there is no `DataAreaId` column.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DimensionAttributeValue` | bigint |  | Dimension attribute value |
| `DimensionAttributeValueGroup` | bigint |  | Dimension attribute value group |
| `DisplayValue` | nvarchar |  | Display value |
| `Ordinal` | int |  | Ordinal |
| `BackingRecordDataAreaId` | nvarchar |  | Backing record data area ID |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DimensionAttributeValue` | [`DimensionAttributeValue`](#dimensionattributevalue) | matches RecId |
| `DimensionAttributeValueGroup` | [`DimensionAttributeValueGroup`](#dimensionattributevaluegroup) | matches RecId |

## DimensionAttributeValueGroup

Dimension value groups

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `Hash`, `Levels`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DimensionHierarchy` | bigint |  | Dimension hierarchy |
| `ImpliedDataAreaId` | nvarchar |  | Implied data area ID |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DimensionHierarchy` | [`DimensionHierarchy`](#dimensionhierarchy) | matches RecId |

## DimensionAttributeValueGroupCombination

Link between a combination and a value group

> Shared by all companies; there is no `DataAreaId` column.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DimensionAttributeValueCombination` | bigint |  | Dimension attribute value combination |
| `DimensionAttributeValueGroup` | bigint |  | Dimension attribute value group |
| `Ordinal` | int |  | Ordinal |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DimensionAttributeValueCombination` | [`DimensionAttributeValueCombination`](#dimensionattributevaluecombination) | matches RecId |
| `DimensionAttributeValueGroup` | [`DimensionAttributeValueGroup`](#dimensionattributevaluegroup) | matches RecId |

## DimensionAttributeSet

Dimension sets

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `BaseEnumType`, `Hash`, `BaseEnumTypeName`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RecId` | bigint |  | Record ID (primary key) |

## DimensionAttributeSetItem

Dimensions in a dimension set

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `EnumerationValue`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DimensionAttribute` | bigint |  | Dimension attribute |
| `DimensionAttributeSet` | bigint |  | Dimension attribute set |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DimensionAttribute` | [`DimensionAttribute`](#dimensionattribute) | matches RecId |
| `DimensionAttributeSet` | [`DimensionAttributeSet`](#dimensionattributeset) | matches RecId |

## DimensionHierarchy

Dimension hierarchies (account structures)

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `DeletedVersion`, `DraftDescription`, `DraftName`, `HashKey`, `IsSystemGenerated`, `StructureType`, `FocusState`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `IsDraft` | int |  | Is draft? |
| `Name` | nvarchar |  | Name |
| `RecId` | bigint |  | Record ID (primary key) |

## DimensionHierarchyLevel

Levels of a dimension hierarchy

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `TemporaryDimensionHierarchyLevel`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DimensionAttribute` | bigint |  | Dimension attribute |
| `DimensionHierarchy` | bigint |  | Dimension hierarchy |
| `Level` | int |  | Level |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DimensionAttribute` | [`DimensionAttribute`](#dimensionattribute) | matches RecId |
| `DimensionHierarchy` | [`DimensionHierarchy`](#dimensionhierarchy) | matches RecId |

## DimensionFinancialTag

Custom dimension values

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `FinancialTagCategory`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `Value` | nvarchar |  | Value |
| `RecId` | bigint |  | Record ID (primary key) |

## DimensionFinancialTagTranslation

Translations of custom dimension values

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `DimensionFinancialTag`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `LanguageId` | nvarchar |  | Language ID |
| `RecId` | bigint |  | Record ID (primary key) |

## DimensionConstraintTree

Constraint tree of an account structure

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `LastModifiedId`, `IsActivating`, `ActivationBatchId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DimensionHierarchy` | bigint |  | Dimension hierarchy |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DimensionHierarchy` | [`DimensionHierarchy`](#dimensionhierarchy) | matches RecId |

## DimensionConstraintNode

Nodes of a constraint tree

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `DimensionConstraintTree`, `DimensionHierarchyLevel`, `HasErrorInChildren`, `IsOptional`, `IsOverlapping`, `ParentConstraintNode`, `TemporaryConstraintNode`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ActiveFrom` | datetime |  | Active from |
| `ActiveTo` | datetime |  | Active to |
| `Description` | nvarchar |  | Description |
| `Name` | nvarchar |  | Name |
| `Ordinal` | int |  | Ordinal |
| `RecId` | bigint |  | Record ID (primary key) |

## DimensionConstraintNodeCriteria

Values allowed by a constraint node

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `DimensionConstraintNode`, `IsFromOpen`, `IsToOpen`, `RangeFrom`, `RangeTo`, `TemporaryOrdinal`, `WildCardString`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Ordinal` | int |  | Ordinal |
| `RecId` | bigint |  | Record ID (primary key) |

## DimensionRule

Advanced rules

> Shared by all companies; there is no `DataAreaId` column.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountStructure` | bigint |  | Account structure |
| `Description` | nvarchar |  | Description |
| `IsDraft` | int |  | Is draft? |
| `Name` | nvarchar |  | Name |
| `Type` | int |  | Type |
| `RecId` | bigint |  | Record ID (primary key) |

## DimensionAlias

Account aliases

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `AliasType`, `UserInfo`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DimensionAttribute` | bigint |  | Dimension attribute |
| `DimensionAttributeValueCombination` | bigint |  | Dimension attribute value combination |
| `LegalEntity` | bigint |  | Legal entity |
| `Name` | nvarchar |  | Name |
| `UserGroupInfo` | nvarchar |  | User group info |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DimensionAttribute` | [`DimensionAttribute`](#dimensionattribute) | matches RecId |
| `DimensionAttributeValueCombination` | [`DimensionAttributeValueCombination`](#dimensionattributevaluecombination) | matches RecId |
| `UserGroupInfo` | [`UserGroupInfo`](23-sistem.md#usergroupinfo) | matches Id |

## DimensionAttributeValueConsolidation

Consolidation value of a dimension value

> Shared by all companies; there is no `DataAreaId` column.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DataArea` | nvarchar |  | Company code |
| `DimensionAttribute` | bigint |  | Dimension attribute |
| `DimensionAttributeValue` | bigint |  | Dimension attribute value |
| `DisplayValue` | nvarchar |  | Display value |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DimensionAttribute` | [`DimensionAttribute`](#dimensionattribute) | matches RecId |
| `DimensionAttributeValue` | [`DimensionAttributeValue`](#dimensionattributevalue) | matches RecId |

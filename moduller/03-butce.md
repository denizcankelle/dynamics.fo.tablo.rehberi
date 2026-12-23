# Bütçe Modülü

[← Ana sayfa](../README.md) · 16 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`BudgetModel`](#budgetmodel) | Bütçe modelleri | 8 |
| [`BudgetTransactionHeader`](#budgettransactionheader) | Bütçe kaydı başlığı | 14 |
| [`BudgetTransactionLine`](#budgettransactionline) | Bütçe kaydı satırları | 15 |
| [`BudgetTransactionCode`](#budgettransactioncode) | Bütçe kodları | 7 |
| [`BudgetCycle`](#budgetcycle) | Bütçe dönemleri | 3 |
| [`BudgetCycleTimeSpan`](#budgetcycletimespan) | Bütçe dönemi uzunlukları | 3 |
| [`BudgetControlConfiguration`](#budgetcontrolconfiguration) | Bütçe denetim ayarları | 5 |
| [`BudgetControlRule`](#budgetcontrolrule) | Bütçe denetim kuralları | 5 |
| [`BudgetSource`](#budgetsource) | Bütçe denetiminin kaynak belgeleri | 3 |
| [`BudgetSourceTracking`](#budgetsourcetracking) | Bütçe kullanımının izlenmesi | 8 |
| [`BudgetSourceTrackingDetail`](#budgetsourcetrackingdetail) | Bütçe kullanımının ayrıntısı | 4 |
| [`BudgetPlanHeader`](#budgetplanheader) | Bütçe planı başlığı | 11 |
| [`BudgetPlanLine`](#budgetplanline) | Bütçe planı satırları | 17 |
| [`BudgetPlanScenario`](#budgetplanscenario) | Bütçe planı senaryoları | 5 |
| [`BudgetPlanningProcess`](#budgetplanningprocess) | Bütçe planlama süreçleri | 5 |
| [`BudgetParameters`](#budgetparameters) | Bütçe parametreleri | 4 |

## BudgetModel

Bütçe modelleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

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

## BudgetTransactionHeader

Bütçe kaydı başlığı

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `IsOneTimeAmendment`, `TransferSourceNumber`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BudgetModelDataAreaId` | nvarchar |  | Bütçe modelinin şirketi |
| `BudgetModelId` | nvarchar |  | Bütçe modeli kodu |
| `BudgetModelType` | int |  | Bütçe modeli türü |
| `BudgetSubModelId` | nvarchar |  | Bütçe alt modeli |
| `BudgetTransactionCode` | bigint |  | Bütçe kodu |
| `BudgetTransactionType` | int |  | Bütçe hareket türü |
| `Date` | datetime |  | Tarih |
| `InUseBy` | nvarchar |  | Kullanan |
| `PrimaryLedger` | bigint |  | Birincil defter |
| `ReasonTableRef` | bigint |  | Neden referans kaydı |
| `TransactionNumber` | nvarchar |  | Kayıt numarası |
| `TransactionStatus` | int |  | İşlem durumu |
| `WorkflowStatus` | int |  | İş akışının durumu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BudgetModelId` | [`BudgetModel`](#budgetmodel) | ModelId ile eşleşir |
| `BudgetTransactionCode` | [`BudgetTransactionCode`](#budgettransactioncode) | RecId ile eşleşir |
| `ReasonTableRef` | [`ReasonTableRef`](01-genel-muhasebe.md#reasontableref) | RecId ile eşleşir |

## BudgetTransactionLine

Bütçe kaydı satırları

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `AssetBudget`, `IncludeInCashFlowForecast`, `ProjTransBudgetTransId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccountingCurrencyAmount` | numeric |  | Şirket para birimiyle tutar |
| `BudgetTransactionHeader` | bigint |  | Bütçe kaydı başlığı |
| `BudgetType` | int |  | Bütçe türü (gider, gelir) |
| `Comment` | nvarchar |  | Yorum |
| `Date` | datetime |  | Tarih |
| `GeneralJournalEntry` | bigint |  | Muhasebe fişi |
| `LedgerDimension` | bigint |  | Hesap ve boyut birleşimi (LedgerDimension) |
| `LineNumber` | numeric |  | Satır no |
| `Price` | numeric |  | Fiyat |
| `Quantity` | numeric |  | Adet miktarı |
| `TaxGroup` | nvarchar |  | Vergi grubu |
| `TransactionCurrency` | nvarchar |  | İşlem para birimi |
| `TransactionCurrencyAmount` | numeric |  | İşlem para birimiyle tutarı |
| `WorkflowStatus` | int |  | İş akışının durumu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BudgetTransactionHeader` | [`BudgetTransactionHeader`](#budgettransactionheader) | RecId ile eşleşir |
| `GeneralJournalEntry` | [`GeneralJournalEntry`](01-genel-muhasebe.md#generaljournalentry) | RecId ile eşleşir |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `TransactionCurrency` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |

## BudgetTransactionCode

Bütçe kodları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `WorkflowTableSequenceNumber`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BudgetTransactionType` | int |  | Bütçe hareket türü |
| `Description` | nvarchar |  | Açıklama |
| `IsDefault` | int |  | Varsayılan mı? |
| `Name` | nvarchar |  | Ad |
| `Reason` | nvarchar |  | Neden |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## BudgetCycle

Bütçe dönemleri

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `EndFiscalCalendarPeriod`, `StartFiscalCalendarPeriod`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BudgetCycleTimeSpan` | bigint |  | Bütçe dönemi uzunluğu |
| `Name` | nvarchar |  | Ad |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BudgetCycleTimeSpan` | [`BudgetCycleTimeSpan`](#budgetcycletimespan) | RecId ile eşleşir |

## BudgetCycleTimeSpan

Bütçe dönemi uzunlukları

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `BudgetCycleLengthOption`, `DefaultNumberOfAccountingPeriods`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FiscalCalendar` | bigint |  | Mali takvim |
| `Name` | nvarchar |  | Ad |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FiscalCalendar` | [`FiscalCalendar`](01-genel-muhasebe.md#fiscalcalendar) | RecId ile eşleşir |

## BudgetControlConfiguration

Bütçe denetim ayarları

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `DefaultBudgetCycleTimeSpan`, `DefaultInterval`, `DefaultResponsibleUser`, `DefaultThresholdPercent`, `DimensionHierarchyAccountStructure`, `IncludeCarryforwardAmounts`, `InUseSinceDateTime`, `SubtractActualExpenditures`, `SubtractDraftEncumbranceReductions`, `SubtractDraftEncumbrances`, `SubtractDraftPreencumbrances`, `SubtractEncumbrances`, `SubtractPreencumbrances`, `SubtractUnpostedActualExpenditures`, `SumAmendments`, `SumDraftAmendments`, `SumDraftTransfersIn`, `SumDraftTransfersOut`, `SumOriginalBudget`, `SumTransfers`, `UseApportionedAmount`, `WarnOnOverBudgetThreshold`, `MaintainCarryforwardAmounts`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `InUseBy` | nvarchar |  | Kullanan |
| `IsActive` | int |  | Etkin mi? |
| `PrimaryLedger` | bigint |  | Birincil defter |
| `SumPreliminaryBudget` | int |  | Ön bütçe toplamı |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## BudgetControlRule

Bütçe denetim kuralları

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `BudgetControlConfiguration`, `OverrideResponsibleUser`, `TemporaryBudgetControlRule`, `ThresholdPercent`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BudgetCycleTimeSpan` | bigint |  | Bütçe dönemi uzunluğu |
| `Description` | nvarchar |  | Açıklama |
| `Interval` | int |  | Aralık |
| `Name` | nvarchar |  | Ad |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BudgetCycleTimeSpan` | [`BudgetCycleTimeSpan`](#budgetcycletimespan) | RecId ile eşleşir |

## BudgetSource

Bütçe denetiminin kaynak belgeleri

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `BudgetCheckGroup`, `BudgetCheckGroupSequence`, `BudgetControlSourceIntegrator`, `BudgetSourceType`, `BudgetTransactionLine`, `CheckResult`, `CheckResultErrorWarning`, `CheckResultErrorWarningType`, `IsOverrunApproved`, `LedgerEntryGeneralJournalEntry`, `LedgerEntryJournalLegalEntity`, `LedgerEntryJournalNumber`, `LedgerEntryJournalReferenceNumber`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `IsDeletePending` | int |  | Silme bekliyor mu? |
| `SourceDocumentLine` | bigint |  | Kaynak belge satırı kaydı |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | RecId ile eşleşir |

## BudgetSourceTracking

Bütçe kullanımının izlenmesi

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `BudgetModelSubModelId`, `BudgetSource`, `IsDefaultBudgetModel`, `IsSimulation`, `TrackingDate`, `TrackingNumber`, `TrackingUser`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BudgetModelDataAreaId` | nvarchar |  | Bütçe modelinin şirketi |
| `BudgetModelId` | nvarchar |  | Bütçe modeli kodu |
| `BudgetModelType` | int |  | Bütçe modeli türü |
| `Category` | int |  | Kategori |
| `IsDeletePending` | int |  | Silme bekliyor mu? |
| `SequenceNumber` | bigint |  | Sıra numarası |
| `Status` | int |  | Durum |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BudgetModelId` | [`BudgetModel`](#budgetmodel) | ModelId ile eşleşir |

## BudgetSourceTrackingDetail

Bütçe kullanımının ayrıntısı

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `BudgetControlLedgerDimension`, `BudgetControlRule`, `BudgetGroupMember`, `BudgetSourceLedgerDimension`, `BudgetSourceTracking`, `IsCarryForward`, `IsReturnOfBudgetFunds`, `IsSummarized`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccountingCurrencyAmount` | numeric |  | Şirket para birimiyle tutar |
| `IsDeletePending` | int |  | Silme bekliyor mu? |
| `PrimaryLedger` | bigint |  | Birincil defter |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## BudgetPlanHeader

Bütçe planı başlığı

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `BudgetingOrganization`, `BudgetPlanPreparer`, `BudgetPlanPriority`, `ParentBudgetPlanHeader`, `PlanningUserGroup`, `Layout`, `NeedsUpdate`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BudgetPlanningProcess` | bigint |  | Bütçe planlama süreci |
| `BudgetPlanningStage` | bigint |  | Bütçe planlama aşaması |
| `DocumentNumber` | nvarchar |  | Belge no |
| `DocumentStatus` | int |  | Belge aşaması |
| `IsHistorical` | int |  | Geçmiş kayıt mı? |
| `Name` | nvarchar |  | Ad |
| `Rank` | int |  | Sıralama değeri |
| `WorkflowStatus` | int |  | İş akışının durumu |
| `Currency` | nvarchar |  | Para birimi |
| `InUseBy` | nvarchar |  | Kullanan |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BudgetPlanningProcess` | [`BudgetPlanningProcess`](#budgetplanningprocess) | RecId ile eşleşir |
| `Currency` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |

## BudgetPlanLine

Bütçe planı satırları

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `LineReferenceId`, `EstimateType`, `TransactionUnitPrice`, `IsNewRequest`, `IsRecurring`, `ProposedAsset`, `ProposedProject`, `ProjectId`, `PositionScenario`, `SourceDataAreaId`, `SourceBudgetPlanLine`, `PlanCurrencyCode`, `PlanCurrencyAmount`, `ScenarioLineNumber`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BudgetPlanHeader` | bigint |  | Bütçe planı başlığı |
| `BudgetPlanScenario` | bigint |  | Bütçe planı senaryosu |
| `LedgerDimension` | bigint |  | Hesap ve boyut birleşimi (LedgerDimension) |
| `EffectiveDate` | datetime |  | Yürürlük tarihi |
| `BudgetClass` | int |  | Bütçe sınıfı (gider, gelir) |
| `Quantity` | numeric |  | Adet miktarı |
| `UnitOfMeasure` | bigint |  | Ölçü birimi |
| `AccountingCurrencyAmount` | numeric |  | Şirket para birimiyle tutar |
| `ReportingCurrencyAmount` | numeric |  | Raporlama para birimi tutarı |
| `TransactionCurrencyAmount` | numeric |  | İşlem para birimiyle tutarı |
| `TransactionCurrencyCode` | nvarchar |  | İşlem para birimi kodu |
| `UnitPrice` | numeric |  | Birim fiyat |
| `Comment` | nvarchar |  | Yorum |
| `AssetId` | nvarchar |  | Varlık numarası |
| `Position` | bigint |  | Pozisyon |
| `ForecastModelId` | nvarchar |  | Tahmin modeli |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BudgetPlanHeader` | [`BudgetPlanHeader`](#budgetplanheader) | RecId ile eşleşir |
| `BudgetPlanScenario` | [`BudgetPlanScenario`](#budgetplanscenario) | RecId ile eşleşir |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |
| `TransactionCurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `AssetId` | [`AssetTable`](08-duran-varlik.md#assettable) | AssetId ile eşleşir |

## BudgetPlanScenario

Bütçe planı senaryoları

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `UnitOfMeasureClass`, `DefaultUnitOfMeasure`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `Name` | nvarchar |  | Ad |
| `IsHistorical` | int |  | Geçmiş kayıt mı? |
| `UnitOfMeasure` | bigint |  | Ölçü birimi |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## BudgetPlanningProcess

Bütçe planlama süreçleri

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `ApprovalProcessState`, `BudgetCycle`, `BudgetPlanAttachmentDirectory`, `BudgetPlanJustificationTemplate`, `OrganizationHierarchyType`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `Ledger` | bigint |  | Defter |
| `Name` | nvarchar |  | Ad |
| `AccountStructure` | bigint |  | Hesap yapısı |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `Ledger` | [`Ledger`](01-genel-muhasebe.md#ledger) | RecId ile eşleşir |

## BudgetParameters

Bütçe parametreleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `CashFlowForecastPeriodAllocationKey`, `CheckRevenueBudgetBalanceInterval`, `CheckRevenueBudgetBalanceOption`, `IsAllowTransferRuleEnabled`, `IsAssetBudgetTransCreateAsCompleted`, `IsDemandFcstBudgetTransCreateAsCompleted`, `IsFrenchRegulatoryEnabled`, `IsProjectBudgetTransCreateAsCompleted`, `IsSupplyFcstBudgetTransCreateAsCompleted`, `LedgerJournalName`, `UseOnlyApportionment`, `IsBudgetReservationEnabled`, `PreventIncreaseToCarryForwardEncumbrance`, `DisplayLegacyBudgetAnalysis`, `UseSessionDateForAccounting`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Key` | int |  | Anahtar |
| `SumPreliminaryBudget` | int |  | Ön bütçe toplamı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

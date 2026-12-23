# Budgeting

[← Home](../README.md) · [Türkçe](../../moduller/03-butce.md) · 16 tables

| Table | Description |
|---|---|
| [`BudgetModel`](#budgetmodel) | Budget models |
| [`BudgetTransactionHeader`](#budgettransactionheader) | Budget register entry header |
| [`BudgetTransactionLine`](#budgettransactionline) | Budget register entry lines |
| [`BudgetTransactionCode`](#budgettransactioncode) | Budget codes |
| [`BudgetCycle`](#budgetcycle) | Budget cycles |
| [`BudgetCycleTimeSpan`](#budgetcycletimespan) | Budget cycle time spans |
| [`BudgetControlConfiguration`](#budgetcontrolconfiguration) | Budget control configuration |
| [`BudgetControlRule`](#budgetcontrolrule) | Budget control rules |
| [`BudgetSource`](#budgetsource) | Source documents of budget control |
| [`BudgetSourceTracking`](#budgetsourcetracking) | Budget consumption tracking |
| [`BudgetSourceTrackingDetail`](#budgetsourcetrackingdetail) | Budget consumption details |
| [`BudgetPlanHeader`](#budgetplanheader) | Budget plan header |
| [`BudgetPlanLine`](#budgetplanline) | Budget plan lines |
| [`BudgetPlanScenario`](#budgetplanscenario) | Budget plan scenarios |
| [`BudgetPlanningProcess`](#budgetplanningprocess) | Budget planning processes |
| [`BudgetParameters`](#budgetparameters) | Budget parameters |

## BudgetModel

Budget models

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Blocked` | int |  | Blocked |
| `Cov` | int |  | Coverage |
| `ModelId` | nvarchar |  | Model ID |
| `SubModelId` | nvarchar |  | Sub model ID |
| `Txt` | nvarchar |  | Description text |
| `Type` | int |  | Type |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## BudgetTransactionHeader

Budget register entry header

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `IsOneTimeAmendment`, `TransferSourceNumber`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BudgetModelDataAreaId` | nvarchar |  | Budget model data area ID |
| `BudgetModelId` | nvarchar |  | Budget model ID |
| `BudgetModelType` | int |  | Budget model type |
| `BudgetSubModelId` | nvarchar |  | Budget submodel |
| `BudgetTransactionCode` | bigint |  | Budget code |
| `BudgetTransactionType` | int |  | Budget transaction type |
| `Date` | datetime |  | Date |
| `InUseBy` | nvarchar |  | In use by |
| `PrimaryLedger` | bigint |  | Primary ledger |
| `ReasonTableRef` | bigint |  | Reason table reference |
| `TransactionNumber` | nvarchar |  | Entry number |
| `TransactionStatus` | int |  | Transaction status |
| `WorkflowStatus` | int |  | Workflow status |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BudgetModelId` | [`BudgetModel`](#budgetmodel) | matches ModelId |
| `BudgetTransactionCode` | [`BudgetTransactionCode`](#budgettransactioncode) | matches RecId |
| `ReasonTableRef` | [`ReasonTableRef`](01-genel-muhasebe.md#reasontableref) | matches RecId |

## BudgetTransactionLine

Budget register entry lines

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `AssetBudget`, `IncludeInCashFlowForecast`, `ProjTransBudgetTransId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountingCurrencyAmount` | numeric |  | Amount in company currency |
| `BudgetTransactionHeader` | bigint |  | Budget register entry header |
| `BudgetType` | int |  | Budget type (expense, revenue) |
| `Comment` | nvarchar |  | Comment |
| `Date` | datetime |  | Date |
| `GeneralJournalEntry` | bigint |  | General journal entry |
| `LedgerDimension` | bigint |  | Account and dimension combination (LedgerDimension) |
| `LineNumber` | numeric |  | Line number |
| `Price` | numeric |  | Price |
| `Quantity` | numeric |  | Quantity |
| `TaxGroup` | nvarchar |  | Tax group |
| `TransactionCurrency` | nvarchar |  | Transaction currency |
| `TransactionCurrencyAmount` | numeric |  | Transaction currency amount |
| `WorkflowStatus` | int |  | Workflow status |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BudgetTransactionHeader` | [`BudgetTransactionHeader`](#budgettransactionheader) | matches RecId |
| `GeneralJournalEntry` | [`GeneralJournalEntry`](01-genel-muhasebe.md#generaljournalentry) | matches RecId |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `TransactionCurrency` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |

## BudgetTransactionCode

Budget codes

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `WorkflowTableSequenceNumber`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BudgetTransactionType` | int |  | Budget transaction type |
| `Description` | nvarchar |  | Description |
| `IsDefault` | int |  | Is default? |
| `Name` | nvarchar |  | Name |
| `Reason` | nvarchar |  | Reason |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## BudgetCycle

Budget cycles

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `EndFiscalCalendarPeriod`, `StartFiscalCalendarPeriod`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BudgetCycleTimeSpan` | bigint |  | Budget cycle time span |
| `Name` | nvarchar |  | Name |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BudgetCycleTimeSpan` | [`BudgetCycleTimeSpan`](#budgetcycletimespan) | matches RecId |

## BudgetCycleTimeSpan

Budget cycle time spans

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `BudgetCycleLengthOption`, `DefaultNumberOfAccountingPeriods`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FiscalCalendar` | bigint |  | Fiscal calendar |
| `Name` | nvarchar |  | Name |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FiscalCalendar` | [`FiscalCalendar`](01-genel-muhasebe.md#fiscalcalendar) | matches RecId |

## BudgetControlConfiguration

Budget control configuration

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `DefaultBudgetCycleTimeSpan`, `DefaultInterval`, `DefaultResponsibleUser`, `DefaultThresholdPercent`, `DimensionHierarchyAccountStructure`, `IncludeCarryforwardAmounts`, `InUseSinceDateTime`, `SubtractActualExpenditures`, `SubtractDraftEncumbranceReductions`, `SubtractDraftEncumbrances`, `SubtractDraftPreencumbrances`, `SubtractEncumbrances`, `SubtractPreencumbrances`, `SubtractUnpostedActualExpenditures`, `SumAmendments`, `SumDraftAmendments`, `SumDraftTransfersIn`, `SumDraftTransfersOut`, `SumOriginalBudget`, `SumTransfers`, `UseApportionedAmount`, `WarnOnOverBudgetThreshold`, `MaintainCarryforwardAmounts`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `InUseBy` | nvarchar |  | In use by |
| `IsActive` | int |  | Is active? |
| `PrimaryLedger` | bigint |  | Primary ledger |
| `SumPreliminaryBudget` | int |  | Sum preliminary budget |
| `RecId` | bigint |  | Record ID (primary key) |

## BudgetControlRule

Budget control rules

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `BudgetControlConfiguration`, `OverrideResponsibleUser`, `TemporaryBudgetControlRule`, `ThresholdPercent`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BudgetCycleTimeSpan` | bigint |  | Budget cycle time span |
| `Description` | nvarchar |  | Description |
| `Interval` | int |  | Interval |
| `Name` | nvarchar |  | Name |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BudgetCycleTimeSpan` | [`BudgetCycleTimeSpan`](#budgetcycletimespan) | matches RecId |

## BudgetSource

Source documents of budget control

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `BudgetCheckGroup`, `BudgetCheckGroupSequence`, `BudgetControlSourceIntegrator`, `BudgetSourceType`, `BudgetTransactionLine`, `CheckResult`, `CheckResultErrorWarning`, `CheckResultErrorWarningType`, `IsOverrunApproved`, `LedgerEntryGeneralJournalEntry`, `LedgerEntryJournalLegalEntity`, `LedgerEntryJournalNumber`, `LedgerEntryJournalReferenceNumber`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `IsDeletePending` | int |  | Is delete pending? |
| `SourceDocumentLine` | bigint |  | Source document line |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | matches RecId |

## BudgetSourceTracking

Budget consumption tracking

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `BudgetModelSubModelId`, `BudgetSource`, `IsDefaultBudgetModel`, `IsSimulation`, `TrackingDate`, `TrackingNumber`, `TrackingUser`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BudgetModelDataAreaId` | nvarchar |  | Budget model data area ID |
| `BudgetModelId` | nvarchar |  | Budget model ID |
| `BudgetModelType` | int |  | Budget model type |
| `Category` | int |  | Category |
| `IsDeletePending` | int |  | Is delete pending? |
| `SequenceNumber` | bigint |  | Sequence number |
| `Status` | int |  | Status |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BudgetModelId` | [`BudgetModel`](#budgetmodel) | matches ModelId |

## BudgetSourceTrackingDetail

Budget consumption details

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `BudgetControlLedgerDimension`, `BudgetControlRule`, `BudgetGroupMember`, `BudgetSourceLedgerDimension`, `BudgetSourceTracking`, `IsCarryForward`, `IsReturnOfBudgetFunds`, `IsSummarized`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountingCurrencyAmount` | numeric |  | Amount in company currency |
| `IsDeletePending` | int |  | Is delete pending? |
| `PrimaryLedger` | bigint |  | Primary ledger |
| `RecId` | bigint |  | Record ID (primary key) |

## BudgetPlanHeader

Budget plan header

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `BudgetingOrganization`, `BudgetPlanPreparer`, `BudgetPlanPriority`, `ParentBudgetPlanHeader`, `PlanningUserGroup`, `Layout`, `NeedsUpdate`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BudgetPlanningProcess` | bigint |  | Budget planning process |
| `BudgetPlanningStage` | bigint |  | Budget planning stage |
| `DocumentNumber` | nvarchar |  | Document number |
| `DocumentStatus` | int |  | Document status |
| `IsHistorical` | int |  | Is historical? |
| `Name` | nvarchar |  | Name |
| `Rank` | int |  | Rank |
| `WorkflowStatus` | int |  | Workflow status |
| `Currency` | nvarchar |  | Currency |
| `InUseBy` | nvarchar |  | In use by |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BudgetPlanningProcess` | [`BudgetPlanningProcess`](#budgetplanningprocess) | matches RecId |
| `Currency` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |

## BudgetPlanLine

Budget plan lines

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `LineReferenceId`, `EstimateType`, `TransactionUnitPrice`, `IsNewRequest`, `IsRecurring`, `ProposedAsset`, `ProposedProject`, `ProjectId`, `PositionScenario`, `SourceDataAreaId`, `SourceBudgetPlanLine`, `PlanCurrencyCode`, `PlanCurrencyAmount`, `ScenarioLineNumber`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BudgetPlanHeader` | bigint |  | Budget plan header |
| `BudgetPlanScenario` | bigint |  | Budget plan scenario |
| `LedgerDimension` | bigint |  | Account and dimension combination (LedgerDimension) |
| `EffectiveDate` | datetime |  | Effective date |
| `BudgetClass` | int |  | Budget class (expense, revenue) |
| `Quantity` | numeric |  | Quantity |
| `UnitOfMeasure` | bigint |  | Unit of measure |
| `AccountingCurrencyAmount` | numeric |  | Amount in company currency |
| `ReportingCurrencyAmount` | numeric |  | Reporting currency amount |
| `TransactionCurrencyAmount` | numeric |  | Transaction currency amount |
| `TransactionCurrencyCode` | nvarchar |  | Transaction currency code |
| `UnitPrice` | numeric |  | Unit price |
| `Comment` | nvarchar |  | Comment |
| `AssetId` | nvarchar |  | Asset ID |
| `Position` | bigint |  | Position |
| `ForecastModelId` | nvarchar |  | Forecast model ID |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BudgetPlanHeader` | [`BudgetPlanHeader`](#budgetplanheader) | matches RecId |
| `BudgetPlanScenario` | [`BudgetPlanScenario`](#budgetplanscenario) | matches RecId |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |
| `TransactionCurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `AssetId` | [`AssetTable`](08-duran-varlik.md#assettable) | matches AssetId |

## BudgetPlanScenario

Budget plan scenarios

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `UnitOfMeasureClass`, `DefaultUnitOfMeasure`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `Name` | nvarchar |  | Name |
| `IsHistorical` | int |  | Is historical? |
| `UnitOfMeasure` | bigint |  | Unit of measure |
| `RecId` | bigint |  | Record ID (primary key) |

## BudgetPlanningProcess

Budget planning processes

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `ApprovalProcessState`, `BudgetCycle`, `BudgetPlanAttachmentDirectory`, `BudgetPlanJustificationTemplate`, `OrganizationHierarchyType`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `Ledger` | bigint |  | Ledger |
| `Name` | nvarchar |  | Name |
| `AccountStructure` | bigint |  | Account structure |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Ledger` | [`Ledger`](01-genel-muhasebe.md#ledger) | matches RecId |

## BudgetParameters

Budget parameters

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `CashFlowForecastPeriodAllocationKey`, `CheckRevenueBudgetBalanceInterval`, `CheckRevenueBudgetBalanceOption`, `IsAllowTransferRuleEnabled`, `IsAssetBudgetTransCreateAsCompleted`, `IsDemandFcstBudgetTransCreateAsCompleted`, `IsFrenchRegulatoryEnabled`, `IsProjectBudgetTransCreateAsCompleted`, `IsSupplyFcstBudgetTransCreateAsCompleted`, `LedgerJournalName`, `UseOnlyApportionment`, `IsBudgetReservationEnabled`, `PreventIncreaseToCarryForwardEncumbrance`, `DisplayLegacyBudgetAnalysis`, `UseSessionDateForAccounting`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Key` | int |  | Key |
| `SumPreliminaryBudget` | int |  | Sum preliminary budget |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

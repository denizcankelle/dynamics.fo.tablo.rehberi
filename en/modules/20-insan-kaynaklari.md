# Human Resources and Expenses

[← Home](../README.md) · [Türkçe](../../moduller/20-insan-kaynaklari.md) · 16 tables

| Table | Description |
|---|---|
| [`TrvExpTable`](#trvexptable) | Expense report header |
| [`TrvExpTrans`](#trvexptrans) | Expense report lines |
| [`TrvCostType`](#trvcosttype) | Expense categories |
| [`TrvPayMethod`](#trvpaymethod) | Expense payment methods |
| [`TrvRequisitionTable`](#trvrequisitiontable) | Travel requisitions |
| [`TrvRequisitionLine`](#trvrequisitionline) | Travel requisition lines |
| [`TrvParameters`](#trvparameters) | Expense management parameters |
| [`JmgStampJournalTable`](#jmgstampjournaltable) | Time registration journal |
| [`JmgStampJournalTrans`](#jmgstampjournaltrans) | Time registration records |
| [`JmgEmployee`](#jmgemployee) | Time registration workers |
| [`HcmWorker`](#hcmworker) | Workers |
| [`HcmEmployment`](#hcmemployment) | Employment records (company and dates) |
| [`HcmPosition`](#hcmposition) | Positions |
| [`HcmPositionDetail`](#hcmpositiondetail) | Position details |
| [`HcmPositionWorkerAssignment`](#hcmpositionworkerassignment) | Position assignment of a worker |
| [`HcmJob`](#hcmjob) | Jobs |

## TrvExpTable

Expense report header

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `AntiCorruptionApproverFlag`, `AntiCorruptionSubmitterFlag`, `PaymentVoucher`, `Txt1`, `Txt2`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ApprovalStatus` | int |  | Approval status |
| `CreatingWorker` | bigint |  | Creating worker |
| `CustAccount` | nvarchar |  | Customer account |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `Destination` | nvarchar |  | Destination |
| `ExpNumber` | nvarchar |  | Expense number |
| `FinalApprover` | bigint |  | Final approver |
| `LegalEntity` | bigint |  | Legal entity |
| `InterCompanyLE` | nvarchar |  | Intercompany LE |
| `InvoiceId` | nvarchar |  | Invoice ID |
| `PaymentDate` | datetime |  | Payment date |
| `PreApprovalNumber` | nvarchar |  | Pre approval number |
| `PostedDate` | datetime |  | Posted date |
| `ReferenceDataAreaId` | nvarchar |  | Reference data area ID |
| `SourceDocumentHeader` | bigint |  | Source document header |
| `SourceDocumentLine` | bigint |  | Source document line |
| `VendAccount` | nvarchar |  | Vendor account |
| `ProjId` | nvarchar |  | Project ID |
| `ProjStatusId` | nvarchar |  | Project status ID |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CustAccount` | [`CustTable`](04-musteri.md#custtable) | matches AccountNum |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `SourceDocumentHeader` | [`SourceDocumentHeader`](01-genel-muhasebe.md#sourcedocumentheader) | matches RecId |
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | matches RecId |
| `VendAccount` | [`VendTable`](05-satici.md#vendtable) | matches AccountNum |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | matches ProjId |

## TrvExpTrans

Expense report lines

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `ExchangeCode`, `AccountingCurrencyOverBudgetAmount`, `AccountingCurrencyReconciledAmount`, `AdditionalInformation`, `AddressCity`, `AddressZipCode`, `BillIssuedTo`, `CashAdvanceRecId`, `CorrectedTaxAmount`, `CorrectedTaxAmountMST`, `CountryRegion`, `CreditCardTransactionCurrency`, `CreditCardTransactionCurrencyAmount`, `Deduktion`, `DeduktionBreakfest`, `DeduktionDinner`, `DeduktionLunch`, `EntertainmentLocation`, `IntercompanyBilled`, `InterCompanyCategory`, `IntercompanySalesCurrency`, `IntercompanySalesPrice`, `IntercompanyTransferCurrency`, `IntercompanyTransferPrice`, `InvoiceAmt`, `IsPreAuthorized`, `IsSplit`, `KMOwnCar`, `KMPrice`, `MappedToRequisitionLine`, `MileageFromAddress`, `MileageToAddress`, `NetTransactionAmount`, `NotApprovedDate`, `NumberOfPassengers`, `OriginalReceiptsRecvd`, `OriginalSourceDocumentLine`, `PBS_Statement`, `PBSRecId`, `PostingErrors`, `ReceiptRequired`, `ReceiptsAttached`, `ReimburseAmt`, `SubCategoryRecId`, `TicketClass`, `TicketNumber`, `TicketUsed`, `TransactionText`, `TransRowNum`, `TrvExpTable`, `VehicleType`, `Mobile_Statement`, `AddressState`, `LineLevelPosting`, `PostAccount`, `PostAccountType`, `SplitLineType`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ExpTransNumber` | nvarchar |  | Expense line number |
| `AmountCurr` | numeric |  | Expense amount (transaction currency) |
| `AmountMST` | numeric |  | Amount in company currency |
| `ApplyAction` | int |  | Apply action |
| `ApprovalStatus` | int |  | Approval status |
| `ApprovedDate` | datetime |  | Approved date |
| `BusinessPurpose` | nvarchar |  | Business purpose |
| `City` | nvarchar |  | City |
| `CostOwner` | int |  | Cost owner |
| `CostType` | nvarchar |  | Cost type |
| `CreatingWorker` | bigint |  | Creating worker |
| `DateFrom` | datetime |  | Date from |
| `DateTo` | datetime |  | Date to |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `Description` | nvarchar |  | Description |
| `ExchangeRate` | numeric |  | Exchange rate |
| `ExpNumber` | nvarchar |  | Expense number |
| `ExpType` | int |  | Expense type |
| `InterCompanyLE` | nvarchar |  | Intercompany LE |
| `IsBudgetCheckPending` | int |  | Is budget check pending? |
| `LegalEntity` | bigint |  | Legal entity |
| `LineNumber` | numeric |  | Line number |
| `LineType` | int |  | Line type |
| `Location` | nvarchar |  | Location |
| `MerchantId` | nvarchar |  | Merchant ID |
| `ParentRecId` | bigint |  | Parent record reference |
| `PayMethod` | nvarchar |  | Pay method |
| `ProjActivityNumber` | nvarchar |  | Project activity number |
| `ProjId` | nvarchar |  | Project ID |
| `ProjPolicyStatus` | int |  | Project policy status |
| `ProjPolicyText` | nvarchar |  | Project policy text |
| `ProjStatusId` | nvarchar |  | Project status ID |
| `Reason` | nvarchar |  | Reason |
| `ReceiptNumber` | nvarchar |  | Receipt number |
| `ReferenceDataAreaId` | nvarchar |  | Reference data area ID |
| `SourceDocumentLine` | bigint |  | Source document line |
| `TaxGroup` | nvarchar |  | Tax group |
| `TaxIncluded` | int |  | Tax included |
| `TaxItemGroup` | nvarchar |  | Tax item group |
| `TransDate` | datetime |  | Transaction date |
| `TrvLocations` | bigint |  | Trv locations |
| `Voucher` | nvarchar |  | Voucher number |
| `ProjTransId` | nvarchar |  | Project transaction ID |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | matches ProjId |
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | matches RecId |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |

## TrvCostType

Expense categories

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `CostTxt`, `IsCommon`, `IsGovernment`, `isImportOnly`, `IsInactive`, `IsItemizationMandatory`, `StdPaiMethod`, `TaxItemGroupIfBilledToEmployee`, `TrvCostTypeStatisticsId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountType` | int |  | Account type |
| `CostType` | nvarchar |  | Cost type |
| `ExpType` | int |  | Expense type |
| `LedgerDimension` | bigint |  | Account and dimension combination (LedgerDimension) |
| `TaxItemGroup` | nvarchar |  | Tax item group |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |

## TrvPayMethod

Expense payment methods

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `AutomaticPayment`, `PayedByTxt`, `PostMethod`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CostOwner` | int |  | Cost owner |
| `OffsetLedgerDimension` | bigint |  | Offset account |
| `PayMethod` | nvarchar |  | Pay method |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `OffsetLedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |

## TrvRequisitionTable

Travel requisitions

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `RequisitionDate`, `RequisitionNumber`, `TravelPurpose`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ApprovalStatus` | int |  | Approval status |
| `CreatingWorker` | bigint |  | Creating worker |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `Description` | nvarchar |  | Description |
| `Destination` | nvarchar |  | Destination |
| `LegalEntity` | bigint |  | Legal entity |
| `ReconciliationStatus` | int |  | Reconciliation status |
| `ReferenceDataAreaId` | nvarchar |  | Reference data area ID |
| `SourceDocumentHeader` | bigint |  | Source document header |
| `SourceDocumentLine` | bigint |  | Source document line |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `SourceDocumentHeader` | [`SourceDocumentHeader`](01-genel-muhasebe.md#sourcedocumentheader) | matches RecId |
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | matches RecId |

## TrvRequisitionLine

Travel requisition lines

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `AirlineServiceClass`, `CarRentalVehicleClass`, `EstimatedDate`, `Merchant`, `MileageRate`, `PerdiemDateFrom`, `PerdiemDateTo`, `ProjTable`, `TrvRequisitionTable`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountingCurrencyAmount` | numeric |  | Amount in company currency |
| `Category` | nvarchar |  | Category |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `ExchangeRate` | numeric |  | Exchange rate |
| `ExpType` | int |  | Expense type |
| `IsBudgetCheckPending` | int |  | Is budget check pending? |
| `LegalEntity` | bigint |  | Legal entity |
| `Mileage` | numeric |  | Mileage |
| `ProjActivityNumber` | nvarchar |  | Project activity number |
| `ProjLinePropertyId` | nvarchar |  | Project line property ID |
| `ReconciliationStatus` | int |  | Reconciliation status |
| `ReferenceDataAreaId` | nvarchar |  | Reference data area ID |
| `SourceDocumentLine` | bigint |  | Source document line |
| `TransactionCurrencyAmount` | numeric |  | Transaction currency amount |
| `TransactionCurrencyCode` | nvarchar |  | Transaction currency code |
| `TrvLocations` | bigint |  | Trv locations |
| `ProjPolicyStatus` | int |  | Project policy status |
| `ProjPolicyText` | nvarchar |  | Project policy text |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `ProjLinePropertyId` | [`ProjLineProperty`](18-proje.md#projlineproperty) | matches LinePropertyId |
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | matches RecId |
| `TransactionCurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |

## TrvParameters

Expense management parameters

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `AllowEditCreditCardExchRate`, `AllowEditDistributions`, `ConvertPBSExchToInternal`, `DeductBreakf`, `DeductDinner`, `DeductLunch`, `DisplayEntireExpenseOnDrillBack`, `EnableTaxRecovery`, `GlWorkSheet`, `HotelReductionDef`, `IncludeOverviewInCoverPage`, `IncludeUserIDInBarcode`, `IsAllowApproveExpenseOnBudgetFail`, `IsAllowSubmitExpenseOnBudgetFail`, `IsAllowSubmitRequisitionOnBudgetFail`, `IsAllowUpdateAccountingDate`, `IsReleaseEncumbrancesOnCloseRequisition`, `IsTravelRequisitionMandatoryForExpense`, `KmPrice`, `MealReductionDef`, `MinHours`, `OtherReductionDef`, `PerDiemCalculation`, `PerDiemRounding`, `PersonalPaidBy`, `PostImmediately`, `UseInterCompanyExpense`, `ValidateTravelPurpose`, `WhenToEvaluatePolicy`, `MealReductionType`, `UseAntiCorruption`, `ApproverHierarchyDisplay`, `AllowGroupingForPostTransactions`, `AllowCreditCardNumberEntry`, `ValidateRequisitionPurpose`, `IsAllowEditProjectId`, `ReceiptOCRURL`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `KeyId` | int |  | Key ID |
| `TaxIncluded` | int |  | Tax included |
| `BarCodeSetupId` | nvarchar |  | Barcode setup ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## JmgStampJournalTable

Time registration journal

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ApprovedByWorker`, `CalculatedByWorker`, `ContainsError`, `DropClockInCorrection`, `DropClockOutCorrection`, `nonPaidBreakSeconds`, `NormFlexSec`, `NormSec`, `paidBreakSeconds`, `PayAbsenceSeconds`, `PayEnd`, `PayEndDate`, `PayFlexAddSeconds`, `PayFlexBalanceSeconds`, `PayFlexCorrectionSeconds`, `PayFlexSubSeconds`, `PayIllegalAbsenceSeconds`, `PayLegalAbsenceSeconds`, `PayOverTimeSeconds`, `PaySeconds`, `PayStart`, `PayStartDate`, `ProfileEnd`, `ProfileEndDate`, `ProfileManual`, `ProfileSeconds`, `ProfileStart`, `ProfileStartDate`, `TransferredByWorker`, `WorkEnd`, `WorkEndDate`, `WorkSeconds`, `WorkSecondsNotAllocated`, `WorkStart`, `WorkStartDate`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Approved` | int |  | Approved |
| `ApproveGroupId` | nvarchar |  | Approve group ID |
| `Calculated` | int |  | Calculated |
| `CalculateGroupId` | nvarchar |  | Calculate group ID |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `FlexProfile` | int |  | Flex profile |
| `Locked` | int |  | Locked |
| `Log` | nvarchar |  | Log |
| `PayAgreement` | nvarchar |  | Pay agreement |
| `Profile` | nvarchar |  | Profile |
| `ProfileDate` | datetime |  | Profile date |
| `Transferred` | int |  | Transferred |
| `Worker` | bigint |  | Worker |
| `WorkflowStatus` | int |  | Workflow status |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |

## JmgStampJournalTrans

Time registration records

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `AbsencePayQty`, `ActOprID`, `BreakSeconds`, `BreakTolerance`, `CorrStartDate`, `CorrStartTime`, `CorrStopDate`, `CorrStopTime`, `doProdUpdate`, `ErrorSpecification`, `IsGeneratedByCalculation`, `JobIDAbs`, `JobRef`, `JobRefType`, `JourRegType`, `OnCallActivity`, `OriginalTransaction`, `PdsCWQtyStartup`, `PdsCWSysQtyError`, `PdsCWSysQtyGood`, `PdsCWSysQtyStartup`, `PieceRatePayCostTypeMin`, `PieceRatePayMinRate`, `PieceRatePayRate`, `ProjCategory`, `ProjEmplTransId`, `QtyStartup`, `RouteJobType`, `Seconds`, `SecondsOnReg`, `SecondsOnTrans`, `StampType`, `StampTypeSpec`, `StopDate`, `StopTime`, `SysErrorSpecification`, `SysQtyError`, `SysQtyGood`, `SysQtyStartup`, `TermRegStartRecID`, `TermRegStopRecID`, `TermStart`, `TermStop`, `WorkerPilot`, `WrkCtrIdPilot`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Active` | int |  | Active |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `ErrorCause` | int |  | Error cause |
| `JobFinished` | int |  | Job finished |
| `JobId` | nvarchar |  | Job ID |
| `JobPayType` | int |  | Job pay type |
| `JobType` | int |  | Job type |
| `Log` | nvarchar |  | Log |
| `Module` | int |  | Module |
| `OprNum` | int |  | Operation number |
| `PdsCWQtyError` | numeric |  | Catch weight quantity error |
| `PdsCWQtyGood` | numeric |  | Catch weight quantity good |
| `ProfileDate` | datetime |  | Profile date |
| `QtyError` | numeric |  | Quantity error |
| `QtyGood` | numeric |  | Quantity good |
| `StartDate` | datetime |  | Start date |
| `StartTime` | int |  | Start time |
| `TransId` | nvarchar |  | Transaction ID |
| `TransRecId` | bigint |  | Transaction record reference |
| `TransTableId` | int |  | Transaction table ID |
| `Worker` | bigint |  | Worker |
| `WorkflowStatus` | int |  | Workflow status |
| `WrkCtrId` | nvarchar |  | Resource ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `WrkCtrId` | [`WrkCtrTable`](16-uretim.md#wrkctrtable) | matches WrkCtrId |

## JmgEmployee

Time registration workers

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `DefaultCalculateGroupId`, `DefaultProfileId`, `EmplExportId`, `FilterEnabled`, `FilterInventSiteId`, `FilterProdUnitId`, `FilterWrkCtrId`, `FlexGroup`, `LoginCardNo`, `LoginCardVersion`, `OpeningFlexBalanceSeconds`, `ProfileGroupId`, `PromptForAction`, `RegistrationSetupId`, `SeniorityDate`, `StopJobs`, `UseTimecard`, `PINCodeHash`, `PINCodeIterations`, `PINCodeSalt`, `PINCode`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Active` | int |  | Active |
| `ActiveFrom` | datetime |  | Active from |
| `ApproveGroupId` | nvarchar |  | Approve group ID |
| `CalculateGroupId` | nvarchar |  | Calculate group ID |
| `FlexProfile` | int |  | Flex profile |
| `PayAgreement` | nvarchar |  | Pay agreement |
| `ProjCategoryId` | nvarchar |  | Project category ID |
| `ProjPeriodId` | nvarchar |  | Project period ID |
| `Worker` | bigint |  | Worker |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ProjCategoryId` | [`ProjCategory`](18-proje.md#projcategory) | matches CategoryId |

## HcmWorker

Workers

> This table was not found in the source; only its well-known fields are listed.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PersonnelNumber` | nvarchar |  | Personnel number * |
| `Person` | bigint |  | Person record (DirPerson.RecId) * |
| `RecId` | bigint |  | Record ID (primary key) |

## HcmEmployment

Employment records (company and dates)

> This table was not found in the source; only its well-known fields are listed.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Worker` | bigint |  | Worker (HcmWorker.RecId) * |
| `LegalEntity` | bigint |  | Legal entity (CompanyInfo.RecId) * |
| `ValidFrom` | datetime |  | Valid from * |
| `ValidTo` | datetime |  | Valid to * |
| `RecId` | bigint |  | Record ID (primary key) |

## HcmPosition

Positions

> This table was not found in the source; only its well-known fields are listed.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PositionId` | nvarchar |  | Position ID * |
| `RecId` | bigint |  | Record ID (primary key) |

## HcmPositionDetail

Position details

> This table was not found in the source; only its well-known fields are listed.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Position` | bigint |  | Position (HcmPosition.RecId) * |
| `Job` | bigint |  | Job (HcmJob.RecId) * |
| `Department` | bigint |  | Department (operating unit) * |
| `ValidFrom` | datetime |  | Valid from * |
| `ValidTo` | datetime |  | Valid to * |
| `RecId` | bigint |  | Record ID (primary key) |

## HcmPositionWorkerAssignment

Position assignment of a worker

> This table was not found in the source; only its well-known fields are listed.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Position` | bigint |  | Position (HcmPosition.RecId) * |
| `Worker` | bigint |  | Worker (HcmWorker.RecId) * |
| `ValidFrom` | datetime |  | Valid from * |
| `ValidTo` | datetime |  | Valid to * |
| `RecId` | bigint |  | Record ID (primary key) |

## HcmJob

Jobs

> This table was not found in the source; only its well-known fields are listed.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `JobId` | nvarchar |  | Job ID * |
| `RecId` | bigint |  | Record ID (primary key) |

# System, Security and Workflow

[← Home](../README.md) · [Türkçe](../../moduller/23-sistem.md) · 26 tables

| Table | Description |
|---|---|
| [`SysUserInfo`](#sysuserinfo) | User options |
| [`DirPersonUser`](#dirpersonuser) | Person linked to a user |
| [`UserGroupInfo`](#usergroupinfo) | User groups |
| [`UserGroupList`](#usergrouplist) | Members of a user group |
| [`NumberSequenceTable`](#numbersequencetable) | Number sequences |
| [`NumberSequenceReference`](#numbersequencereference) | References of number sequences |
| [`NumberSequenceScope`](#numbersequencescope) | Scopes of number sequences |
| [`NumberSequenceList`](#numbersequencelist) | Pending numbers of a number sequence |
| [`BatchJob`](#batchjob) | Batch jobs |
| [`Batch`](#batch) | Batch tasks |
| [`BatchJobHistory`](#batchjobhistory) | Batch job history |
| [`BatchGroup`](#batchgroup) | Batch groups |
| [`SysDataBaseLog`](#sysdatabaselog) | Database change log |
| [`SysUserLog`](#sysuserlog) | User session log |
| [`WorkflowTable`](#workflowtable) | Workflow definitions |
| [`WorkflowTrackingStatusTable`](#workflowtrackingstatustable) | Workflow statuses |
| [`WorkflowTrackingTable`](#workflowtrackingtable) | Workflow tracking records |
| [`WorkflowWorkItemTable`](#workflowworkitemtable) | Work items awaiting action |
| [`SysPolicy`](#syspolicy) | Policies |
| [`SysPolicyRule`](#syspolicyrule) | Policy rules |
| [`SystemParameters`](#systemparameters) | System parameters |
| [`SysEmailTable`](#sysemailtable) | Email templates |
| [`UserInfo`](#userinfo) | Users |
| [`SecurityRole`](#securityrole) | Security roles |
| [`SecurityUserRole`](#securityuserrole) | Roles of a user |
| [`SqlDictionary`](#sqldictionary) | Dictionary of application names and SQL names |

## SysUserInfo

User options

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `compilerTarget`, `DefaultCountryRegion`, `docuHandlingActive`, `docuToolbarButtonActive`, `EventEmailAlertsWhen`, `EventPollFrequency`, `EventPopUpDisplayWhen`, `EventPopUpLinkDestination`, `EventPopUps`, `EventWorkflowShowPopup`, `EventWorkflowTasksInClient`, `EventWorkflowTasksInEmail`, `HelpMarkEmptyLinks`, `HelpTheme`, `SqmEnabled`, `SqmUserGuid`, `WorkflowLineItemNotificationFormat`, `Theme`, `StartPage`, `defaultExcelExportSite`, `defaultExcelExportPath`, `Mailer`, `AutomaticUrlUpdate`, `EnhancedTabSequence`, `TooltipOnFocus`, `EventWorkflowTasksInActionCenter`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Email` | nvarchar |  | Email |
| `Id` | nvarchar |  | ID |
| `Language` | nvarchar |  | Language |
| `Density` | int |  | Density |
| `RecId` | bigint |  | Record ID (primary key) |

## DirPersonUser

Person linked to a user

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `PersonParty`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `User` | nvarchar |  | User |
| `ValidFrom` | datetime |  | Valid from |
| `ValidTo` | datetime |  | Valid to |
| `RecId` | bigint |  | Record ID (primary key) |

## UserGroupInfo

User groups

> Shared by all companies; there is no `DataAreaId` column.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `id` | nvarchar |  | ID |
| `name` | nvarchar |  | Name |
| `RecId` | bigint |  | Record ID (primary key) |

## UserGroupList

Members of a user group

> Shared by all companies; there is no `DataAreaId` column.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `groupId` | nvarchar |  | Group ID |
| `userId` | nvarchar |  | User ID |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `groupId` | [`UserGroupInfo`](#usergroupinfo) | matches Id |

## NumberSequenceTable

Number sequences

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `AllowChangeDown`, `AllowChangeUp`, `CleanAtAccess`, `CleanInterval`, `FetchAhead`, `FetchAheadQty`, `InUse`, `LatestCleanDateTime`, `NoIncrement`, `SkipReferenceCheckOnDelete`, `DefaultRangeSizePerDeployment`, `SkipUpdateOnDeployment`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AnnotatedFormat` | nvarchar |  | Number format |
| `Blocked` | int |  | Blocked |
| `Continuous` | int |  | Is it continuous? |
| `Cyclic` | int |  | Does it restart? |
| `Format` | nvarchar |  | Format |
| `Highest` | int |  | Highest number |
| `Lowest` | int |  | Lowest number |
| `Manual` | int |  | Manual |
| `NextRec` | int |  | Next record |
| `NumberSequence` | nvarchar |  | Number sequence |
| `NumberSequenceScope` | bigint |  | Number sequence scope |
| `Txt` | nvarchar |  | Description text |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `NumberSequenceScope` | [`NumberSequenceScope`](#numbersequencescope) | matches RecId |

## NumberSequenceReference

References of number sequences

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `AllowSameAs`, `NumberSequenceDatatype`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `NumberSequenceId` | bigint |  | Number sequence ID |
| `NumberSequenceScope` | bigint |  | Number sequence scope |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `NumberSequenceScope` | [`NumberSequenceScope`](#numbersequencescope) | matches RecId |

## NumberSequenceScope

Scopes of number sequences

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `OperatingUnitType`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DataArea` | nvarchar |  | Company code |
| `FiscalCalendarPeriod` | bigint |  | Fiscal calendar period |
| `LegalEntity` | bigint |  | Legal entity |
| `OperatingUnit` | bigint |  | Operating unit |
| `SHA256Hash` | nvarchar |  | SHA-256 hash used to find the record quickly |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FiscalCalendarPeriod` | [`FiscalCalendarPeriod`](01-genel-muhasebe.md#fiscalcalendarperiod) | matches RecId |

## NumberSequenceList

Pending numbers of a number sequence

> Shared by all companies; there is no `DataAreaId` column.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `NextRec` | int |  | Next record |
| `NumberSequenceId` | bigint |  | Number sequence ID |
| `SessionId` | int |  | Session ID |
| `SessionLoginDateTime` | datetime |  | Session login date time |
| `Status` | int |  | Status |
| `TransId` | bigint |  | Transaction ID |
| `UserId` | nvarchar |  | User ID |
| `RecId` | bigint |  | Record ID (primary key) |

## BatchJob

Batch jobs

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `LogLevel`, `recurrenceData`, `RuntimeJob`, `Critical`, `MonitoringCategory`, `Managed`, `ActivePeriod`, `SchedulingPriorityIsOverridden`, `BatchGroup`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CanceledBy` | nvarchar |  | Canceled by |
| `Caption` | nvarchar |  | Caption |
| `Company` | nvarchar |  | Company |
| `DataPartition` | nvarchar |  | Data partition |
| `EndDateTime` | datetime |  | End date time |
| `Finishing` | int |  | Finishing |
| `OrigStartDateTime` | datetime |  | Original start date time |
| `StartDateTime` | datetime |  | Start date time |
| `Status` | int |  | Status |
| `StartDate` | datetime |  | Start date |
| `StartTime` | int |  | Start time |
| `ExecutingBy` | nvarchar |  | Executed by |
| `SchedulingPriority` | int |  | Scheduling priority |
| `RecId` | bigint |  | Record ID (primary key) |

## Batch

Batch tasks

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `AutomaticTransaction`, `ConstraintType`, `ExceptionCode`, `IgnoreOnFail`, `Info`, `PrivateTask`, `retriesOnFailure`, `RunTimeTask`, `RunType`, `SessionIdx`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BatchJobId` | bigint |  | Batch job ID |
| `Caption` | nvarchar |  | Caption |
| `ClassNumber` | int |  | Class number |
| `Company` | nvarchar |  | Company |
| `DataPartition` | nvarchar |  | Data partition |
| `EndDateTime` | datetime |  | End date time |
| `ExecutedBy` | nvarchar |  | Executed by |
| `GroupId` | nvarchar |  | Group ID |
| `Parameters` | varbinary |  | Parameters |
| `Priority` | int |  | Priority |
| `retryCount` | int |  | Retry count |
| `ServerId` | nvarchar |  | Server ID |
| `SessionLoginDateTime` | datetime |  | Session login date time |
| `StartDateTime` | datetime |  | Start date time |
| `Status` | int |  | Status |
| `RecId` | bigint |  | Record ID (primary key) |

## BatchJobHistory

Batch job history

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `AlertsProcessed`, `BatchCreatedBy`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BatchJobId` | bigint |  | Batch job ID |
| `CanceledBy` | nvarchar |  | Canceled by |
| `Caption` | nvarchar |  | Caption |
| `Company` | nvarchar |  | Company |
| `DataPartition` | nvarchar |  | Data partition |
| `EndDateTime` | datetime |  | End date time |
| `Finishing` | int |  | Finishing |
| `OrigStartDateTime` | datetime |  | Original start date time |
| `StartDateTime` | datetime |  | Start date time |
| `Status` | int |  | Status |
| `ExecutedBy` | nvarchar |  | Executed by |
| `RecId` | bigint |  | Record ID (primary key) |

## BatchGroup

Batch groups

> Shared by all companies; there is no `DataAreaId` column.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `Group` | nvarchar |  | Group |
| `SchedulingPriority` | int |  | Scheduling priority |
| `RecId` | bigint |  | Record ID (primary key) |

## SysDataBaseLog

Database change log

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Data` | varbinary |  | Old and new values (packed) |
| `Description` | nvarchar |  | Description |
| `LogRecId` | bigint |  | Record ID of the changed record |
| `LogType` | int |  | Log type (insert, delete, update) |
| `table` | int |  | Table of the changed record |
| `Username` | nvarchar |  | User name |
| `NewData` | nvarchar |  | New values (packed) |
| `SequenceNumber` | bigint |  | Sequence number |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## SysUserLog

User session log

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `BuildNum`, `ClientType`, `Computername`, `LogoutDateTime`, `TerminatedOk`, `Alive`, `RolesWithAccessToSensitiveData`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SessionId` | int |  | Session ID |
| `Type` | int |  | Type |
| `UserId` | nvarchar |  | User ID |
| `RecId` | bigint |  | Record ID (primary key) |

## WorkflowTable

Workflow definitions

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `AssociationType`, `CategoryName`, `DefaultConfiguration`, `DocumentTableName`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DataArea` | nvarchar |  | Company code |
| `Module` | int |  | Module |
| `Name` | nvarchar |  | Name |
| `SequenceNumber` | nvarchar |  | Sequence number |
| `TemplateName` | nvarchar |  | Template name |
| `Type` | int |  | Type |
| `RecId` | bigint |  | Record ID (primary key) |

## WorkflowTrackingStatusTable

Workflow statuses

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `InstanceNumber`, `ConfigurationNumber`, `ConfigurationVersionId`, `Document`, `WorkflowVersionTable`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ConfigurationName` | nvarchar |  | Workflow configuration |
| `ContextCompanyId` | nvarchar |  | Company of the record in the workflow |
| `ContextRecId` | bigint |  | Record in the workflow |
| `ContextTableId` | int |  | Table of the record in the workflow |
| `CorrelationId` | uniqueidentifier |  | Correlation ID |
| `DocumentType` | nvarchar |  | Document type |
| `Originator` | nvarchar |  | Originator |
| `Owner` | nvarchar |  | Owner |
| `ParentCorrelationId` | uniqueidentifier |  | Parent correlation ID |
| `RootCorrelationId` | uniqueidentifier |  | Root correlation ID |
| `SubWorkflowId` | uniqueidentifier |  | Sub workflow ID |
| `TrackingStatus` | int |  | Workflow state |
| `WorkflowType` | int |  | Workflow type |
| `RecId` | bigint |  | Record ID (primary key) |

## WorkflowTrackingTable

Workflow tracking records

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `TrackingContext`, `TrackingDateTimeTickCount`, `TrackingType`, `WorkflowElementTable`, `WorkflowParallelBranchTable`, `WorkflowStepTable`, `WorkflowSubWorkflow`, `WorkflowTrackingStatusTable`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ElementId` | uniqueidentifier |  | Element ID |
| `Name` | nvarchar |  | Name |
| `StepId` | uniqueidentifier |  | Step ID |
| `TrackingId` | uniqueidentifier |  | Tracking ID |
| `User` | nvarchar |  | User |
| `RecId` | bigint |  | Record ID (primary key) |

## WorkflowWorkItemTable

Work items awaiting action

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `CommentId`, `CompanyId`, `ConfigurationId`, `Context`, `DataSourceName`, `DocumentClassId`, `EscalationLevel`, `IsClaimed`, `IsRead`, `NotificationId`, `OriginalCorrelationId`, `Queue`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ActivityId` | uniqueidentifier |  | Activity ID |
| `CorrelationId` | uniqueidentifier |  | Correlation ID |
| `Description` | nvarchar |  | Description |
| `DueDateTime` | datetime |  | Due date time |
| `ElementId` | uniqueidentifier |  | Element ID |
| `Id` | uniqueidentifier |  | ID |
| `MenuItemName` | nvarchar |  | Menu item name |
| `ParentCorrelationId` | uniqueidentifier |  | Parent correlation ID |
| `RefRecId` | bigint |  | Record reference |
| `RefTableId` | int |  | Reference table ID |
| `RootCorrelationId` | uniqueidentifier |  | Root correlation ID |
| `Status` | int |  | Status |
| `StepId` | uniqueidentifier |  | Step ID |
| `Subject` | nvarchar |  | Subject |
| `SubWorkflowId` | uniqueidentifier |  | Sub workflow ID |
| `Type` | int |  | Type |
| `UserId` | nvarchar |  | User ID |
| `RecId` | bigint |  | Record ID (primary key) |

## SysPolicy

Policies

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `PolicyType`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `IsActive` | int |  | Is active? |
| `Name` | nvarchar |  | Name |
| `RecId` | bigint |  | Record ID (primary key) |

## SysPolicyRule

Policy rules

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `IsInherited`, `Policy`, `PolicyRuleType`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `InstanceRelationType` | bigint |  | Table number of the actual (derived) record |
| `ValidFrom` | datetime |  | Valid from |
| `ValidTo` | datetime |  | Valid to |
| `RecId` | bigint |  | Record ID (primary key) |

## SystemParameters

System parameters

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `SystemLanguageId`, `SystemLineNumberIncrement`, `ThaiSoftwareSeqNo`, `SystemLegalTermsURL`, `SystemPrivacyStatementURL`, `UseLegacyQueryRelations`, `ODataAllowNullForEnumKeyValue`, `ODataBuildMetadataCacheOnAosStartup`, `SystemCurrencyCode`, `SystemExchangeRateType`, `UseAdvCertificateStore`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Key` | int |  | Key |
| `RecId` | bigint |  | Record ID (primary key) |

## SysEmailTable

Email templates

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `BatchGroupId`, `EmailId`, `SenderAddr`, `SenderName`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DefaultLanguage` | nvarchar |  | Default language |
| `Description` | nvarchar |  | Description |
| `Priority` | int |  | Priority |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## UserInfo

Users

> This table was not found in the source; only its well-known fields are listed.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Id` | nvarchar |  | User ID * |
| `Name` | nvarchar |  | User name * |
| `NetworkAlias` | nvarchar |  | Sign-in alias * |
| `Enable` | int |  | Active * |
| `RecId` | bigint |  | Record ID (primary key) |

## SecurityRole

Security roles

> This table was not found in the source; only its well-known fields are listed.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | nvarchar |  | Role name * |
| `AotName` | nvarchar |  | System name of the role * |
| `RecId` | bigint |  | Record ID (primary key) |

## SecurityUserRole

Roles of a user

> This table was not found in the source; only its well-known fields are listed.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `User_` | nvarchar |  | User (UserInfo.Id) * |
| `SecurityRole` | bigint |  | Role (SecurityRole.RecId) * |
| `RecId` | bigint |  | Record ID (primary key) |

## SqlDictionary

Dictionary of application names and SQL names

> This table was not found in the source; only its well-known fields are listed.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TableId` | int |  | Table number * |
| `FieldId` | int |  | Field number (0 is the table itself) * |
| `Name` | nvarchar |  | Name in the application * |
| `SqlName` | nvarchar |  | Name in SQL * |
| `RecId` | bigint |  | Record ID (primary key) |

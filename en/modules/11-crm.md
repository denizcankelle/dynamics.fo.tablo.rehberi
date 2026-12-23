# Sales and Marketing (CRM)

[← Home](../README.md) · [Türkçe](../../moduller/11-crm.md) · 15 tables

| Table | Description |
|---|---|
| [`smmLeadTable`](#smmleadtable) | Leads |
| [`smmOpportunityTable`](#smmopportunitytable) | Opportunities |
| [`smmBusRelTable`](#smmbusreltable) | Prospects |
| [`smmCampaignTable`](#smmcampaigntable) | Campaigns |
| [`smmCampaignGroup`](#smmcampaigngroup) | Campaign groups |
| [`smmBusRelSegmentGroup`](#smmbusrelsegmentgroup) | Customer segments |
| [`smmBusRelSubSegmentGroup`](#smmbusrelsubsegmentgroup) | Customer subsegments |
| [`smmSalesUnit`](#smmsalesunit) | Sales units |
| [`smmSalesUnitMembers`](#smmsalesunitmembers) | Members of a sales unit |
| [`smmBusRelSalesDistrictGroup`](#smmbusrelsalesdistrictgroup) | Sales districts |
| [`smmSourceTypeTable`](#smmsourcetypetable) | Lead source types |
| [`smmEncyclopediaItems`](#smmencyclopediaitems) | Encyclopedia items |
| [`smmParametersTable`](#smmparameterstable) | Sales and marketing parameters |
| [`ContactPerson`](#contactperson) | Contact persons |
| [`smmActivities`](#smmactivities) | Activities (appointments, tasks, calls) |

## smmLeadTable

Leads

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ClosedByWorker` | bigint |  | Closed by worker |
| `DateClose` | datetime |  | Closed date |
| `DateOpen` | datetime |  | Date opened |
| `DaysToClose` | int |  | Days to close |
| `LeadDescription` | nvarchar |  | Lead description |
| `LeadId` | nvarchar |  | Lead ID |
| `OpenedByWorker` | bigint |  | Opened by worker |
| `OwnerWorker` | bigint |  | Worker responsible |
| `Party` | bigint |  | Party (person or organization record) |
| `Priority` | nvarchar |  | Priority |
| `ProcessName` | nvarchar |  | Process name |
| `Rating` | nvarchar |  | Rating |
| `ReasonId` | nvarchar |  | Reason ID |
| `SalesUnitId` | nvarchar |  | Sales unit ID |
| `SourceDescription` | nvarchar |  | Source description |
| `SourceRefRecId` | bigint |  | Source record reference |
| `SourceRefTableId` | int |  | Source reference table ID |
| `SourceTypeId` | nvarchar |  | Source type ID |
| `Status` | int |  | Status |
| `Subject` | nvarchar |  | Subject |
| `TypeId` | nvarchar |  | Type ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Party` | [`DirPartyTable`](22-kurulus-adres.md#dirpartytable) | matches RecId |
| `SalesUnitId` | [`smmSalesUnit`](#smmsalesunit) | matches SalesUnitId |

## smmOpportunityTable

Opportunities

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `PrognosisId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ClosedByWorker` | bigint |  | Closed by worker |
| `ClosedDate` | datetime |  | Closed date |
| `DaysToClose` | int |  | Days to close |
| `EstimatedRevenue` | numeric |  | Estimated revenue |
| `Memo` | nvarchar |  | Memo |
| `OpenedByWorker` | bigint |  | Opened by worker |
| `OpenedDate` | datetime |  | Opened date |
| `OpportunityId` | nvarchar |  | Opportunity ID |
| `OwnerWorker` | bigint |  | Worker responsible |
| `Party` | bigint |  | Party (person or organization record) |
| `ProbabilityId` | int |  | Probability ID |
| `ProcessName` | nvarchar |  | Process name |
| `Reason` | nvarchar |  | Reason |
| `SalesUnitId` | nvarchar |  | Sales unit ID |
| `SourceDescription` | nvarchar |  | Source description |
| `SourceRefRecId` | bigint |  | Source record reference |
| `SourceRefTableId` | int |  | Source reference table ID |
| `SourceTypeId` | nvarchar |  | Source type ID |
| `Status` | int |  | Status |
| `Subject` | nvarchar |  | Subject |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Party` | [`DirPartyTable`](22-kurulus-adres.md#dirpartytable) | matches RecId |
| `SalesUnitId` | [`smmSalesUnit`](#smmsalesunit) | matches SalesUnitId |

## smmBusRelTable

Prospects

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `CompanyChain`, `OneTimeRelation`, `SalesDistrict`, `Segment`, `Subsegment`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Blocked` | int |  | Blocked |
| `BusRelAccount` | nvarchar |  | Bus rel account |
| `BusRelTypeId` | nvarchar |  | Bus rel type ID |
| `CompanyIdSiret` | nvarchar |  | SIRET establishment number (France) |
| `CompanyNAFCode` | bigint |  | Company NAF activity code (France) |
| `CreditMax` | numeric |  | Credit max |
| `CreditRating` | nvarchar |  | Credit rating |
| `Currency` | nvarchar |  | Currency |
| `CustGroup` | nvarchar |  | Customer group |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DestinationCodeId` | nvarchar |  | Destination code ID |
| `DirectMail` | int |  | Direct mail |
| `DlvMode` | nvarchar |  | Mode of delivery |
| `DlvTerm` | nvarchar |  | Delivery terms |
| `FiscalCode` | nvarchar |  | Fiscal code |
| `FreightZone` | nvarchar |  | Freight zone |
| `Imported` | int |  | Imported |
| `InclTax` | int |  | Incl tax |
| `LineOfBusinessId` | nvarchar |  | Line of business ID |
| `MainContactWorker` | bigint |  | Main contact worker |
| `MandatoryCreditLimit` | int |  | Mandatory credit limit |
| `MCRPackedExtensions` | varbinary |  | Call center extension data (packed) |
| `Memo` | nvarchar |  | Memo |
| `OpenFromTime` | int |  | Open from time |
| `OpenToTime` | int |  | Open to time |
| `Party` | bigint |  | Party (person or organization record) |
| `SalesCalendarId` | nvarchar |  | Sales calendar ID |
| `Status` | nvarchar |  | Status |
| `TaxGroup` | nvarchar |  | Tax group |
| `VendGroup` | nvarchar |  | Vendor group |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Currency` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `CustGroup` | [`CustGroup`](04-musteri.md#custgroup) | matches CustGroup |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `DlvMode` | [`DlvMode`](09-satis.md#dlvmode) | matches Code |
| `DlvTerm` | [`DlvTerm`](09-satis.md#dlvterm) | matches Code |
| `Party` | [`DirPartyTable`](22-kurulus-adres.md#dirpartytable) | matches RecId |
| `SalesCalendarId` | [`WorkCalendarTable`](16-uretim.md#workcalendartable) | matches CalendarId |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `VendGroup` | [`VendGroup`](05-satici.md#vendgroup) | matches VendGroup |

## smmCampaignTable

Campaigns

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `Answered`, `CampaignAttention`, `CampaignBusRelWithoutContacts`, `CampaignClosed`, `CampaignComment`, `CampaignDate`, `CampaignEndDate`, `CampaignFollowUpActivity`, `CampaignFollowUpDate`, `CampaignName`, `CampaignOverruleDM`, `CampaignParentId`, `CampaignProjectJournalType`, `CampaignReasonId`, `CampaignRespWorker`, `CampaignTarget`, `CampaignTargetGroup`, `EmailBroadcastName`, `EmailBroadcastSubject`, `EmailBroadcastText`, `KMCollectionId`, `Mask`, `MCRSourceID`, `ProjFatherId`, `ProjJournalNameId`, `TAMPromotionID`, `TMCallListID`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ProjId` | nvarchar |  | Project ID |
| `CampaignGroupId` | nvarchar |  | Campaign group ID |
| `CampaignId` | nvarchar |  | Campaign ID |
| `CampaignStatus` | int |  | Campaign status |
| `CampaignTargetId` | nvarchar |  | Campaign target ID |
| `CampaignTypeId` | nvarchar |  | Campaign type ID |
| `Description` | nvarchar |  | Description |
| `ProcessName` | nvarchar |  | Process name |
| `Worker` | bigint |  | Worker |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | matches ProjId |

## smmCampaignGroup

Campaign groups

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `CampaignGroupDescription`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CampaignGroupId` | nvarchar |  | Campaign group ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## smmBusRelSegmentGroup

Customer segments

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `SegmentId` | nvarchar |  | Segment ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## smmBusRelSubSegmentGroup

Customer subsegments

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `SubSegmentDescription`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SegmentId` | nvarchar |  | Segment ID |
| `SubsegmentId` | nvarchar |  | Subsegment ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## smmSalesUnit

Sales units

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `SalesUnitManagerId`, `UnitType`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SalesUnitId` | nvarchar |  | Sales unit ID |
| `Active` | int |  | Active |
| `Description` | nvarchar |  | Description |
| `ParentId` | nvarchar |  | Parent ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## smmSalesUnitMembers

Members of a sales unit

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `MemberId`, `SalesManager`, `SalesManagerWorker`, `SalesPersonWorker`, `SortField`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Identification` | nvarchar |  | Identification |
| `ParentId` | nvarchar |  | Parent ID |
| `Relation` | int |  | Relation |
| `SalesUnitId` | nvarchar |  | Sales unit ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SalesUnitId` | [`smmSalesUnit`](#smmsalesunit) | matches SalesUnitId |

## smmBusRelSalesDistrictGroup

Sales districts

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `SalesDistrictId` | nvarchar |  | Sales district ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## smmSourceTypeTable

Lead source types

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `AllowFreeformText`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `Type` | int |  | Type |
| `TypeId` | nvarchar |  | Type ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## smmEncyclopediaItems

Encyclopedia items

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ItemDocument`, `ItemURL`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ItemId` | nvarchar |  | Item number |
| `ItemName` | nvarchar |  | Item name |
| `Memo` | nvarchar |  | Memo |
| `ParentId` | nvarchar |  | Parent ID |
| `Subject` | nvarchar |  | Subject |
| `Type` | int |  | Type |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## smmParametersTable

Sales and marketing parameters

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `DocuTypeIdForInEMail`, `CampaignTargetActivityPhase`, `CampaignTargetActivityType`, `AutoCreateBusinessRelation`, `AutoCreateCustomer`, `AutoCreateOpportunity`, `BusRelOpenCustForm`, `BusRelStatus`, `CallBackCreateActivity`, `CampaignActivityCategory`, `CampaignActivityPhaseId`, `CampaignActivityPurpose`, `CampaignActivityTypeId`, `CampaignCreateActivity`, `CampaignNumOfDaysExpiryDate`, `CampaignTargetActivityCategory`, `CampaignTargetActivityPurpose`, `CampaignTargetsCreateActivity`, `CreateOpportunityForProjectQuotation`, `CreateOpportunityForSalesQuotation`, `DefaultUserId`, `DocuAgeLimitForDisplay`, `DocuTypeIdForFiles`, `DocuTypeIdForOutEMail`, `EmailMemberCopyType`, `FollowupCreateActivity`, `LogActivities`, `LogBusRel`, `LogCampaignTable`, `LogCaseDetail`, `LogContactPerson`, `LogCustTable`, `LogCustTrans`, `LogDelete`, `LogDocuRef`, `LogInsert`, `LogLeadTable`, `LogMailings`, `LogOpportunity`, `LogQuotationTable`, `LogSalesTable`, `LogTMCallListTable`, `LogUpdate`, `LogVendTable`, `LogVendTrans`, `MailingfileDirectory`, `MCRCatalogReqActivityCategory`, `MCRCatalogReqActivityCreate`, `MCRCatalogReqActivityPhase`, `MCRCatalogReqActivityPurpose`, `MCRCatalogReqActivityType`, `MCRCatalogSentActivityCategory`, `MCRCatalogSentActivityCreate`, `MCRCatalogSentActivityPhase`, `MCRCatalogSentActivityPurpose`, `MCRCatalogSentActivityType`, `NumOfCampaignDaysFollowUpDate`, `PhoneInboundActivityType`, `PhoneOutboundActivityType`, `PhoneOutboundStandardPrefix`, `QuotationActivityCategory`, `QuotationActivityPhaseId`, `QuotationActivityPurpose`, `QuotationActivityTypeId`, `QuotationCreateActivity`, `RunBaseBatchCreateActivity`, `TelemarkeringTargetActivityPhase`, `TelemarketingActivityPurpose`, `TelemarketingTargetActivityCategory`, `TelemarketingTargetActivityType`, `TelemarketingTargetsCreateActivity`, `TMCallBackActivityCategory`, `TMCallBackActivityPhase`, `TMCallBackActivityPurpose`, `TMCallbackActivityType`, `TMFollowUpActivityCategory`, `TMFollowUpActivityPhase`, `TMFollowUpActivityPurpose`, `TMFollowUpActivityType`, `TransLogInterval`, `UpdateOpportunityForProjectQuotation`, `UpdateOpportunityForSalesQuotation`, `WebSiteURL`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BusRelTypeId` | nvarchar |  | Bus rel type ID |
| `CampaignGroupId` | nvarchar |  | Campaign group ID |
| `CampaignStatus` | int |  | Campaign status |
| `CampaignTargetId` | nvarchar |  | Campaign target ID |
| `CampaignTypeId` | nvarchar |  | Campaign type ID |
| `CurrencyCode` | nvarchar |  | Currency code |
| `CustGroup` | nvarchar |  | Customer group |
| `key` | int |  | Key |
| `LanguageId` | nvarchar |  | Language ID |
| `OpenFromTime` | int |  | Open from time |
| `OpenToTime` | int |  | Open to time |
| `PeriodFrom` | datetime |  | Period from |
| `PeriodId` | nvarchar |  | Period ID |
| `PeriodTo` | datetime |  | Period to |
| `ProjGroupId` | nvarchar |  | Project group ID |
| `VendGroupId` | nvarchar |  | Vendor group ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `CustGroup` | [`CustGroup`](04-musteri.md#custgroup) | matches CustGroup |
| `ProjGroupId` | [`ProjGroup`](18-proje.md#projgroup) | matches ProjGroupId |
| `VendGroupId` | [`VendGroup`](05-satici.md#vendgroup) | matches VendGroup |

## ContactPerson

Contact persons

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `AssistantName`, `AssistantPhone`, `ComputerNetworkName`, `ContactForParty`, `ContactPersonParentId`, `GovernmentIDNumber`, `Inactive`, `LastEditAxDateTime`, `OfficeLocation`, `OrganizationalIDNumber`, `Profession`, `Sensitivity`, `Spouse`, `Title`, `WebRequestAccess`, `DocuGreeting2`, `DocuIntro2`, `BillingInformation`, `Character`, `Decision`, `DocuGreeting1`, `DocuIntro1`, `Loyalty`, `MainResponsibleWorker`, `MCRIsDefaultContact`, `OutlookCategories`, `TimeAvailableFrom`, `TimeAvailableTo`, `VendRole`, `VIP`, `Function`, `VendorPortalAccessAllowed`, `IsContactPersonExternallyMaintained`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ContactPersonId` | nvarchar |  | Contact person ID |
| `Department` | nvarchar |  | Department |
| `DirectMail` | int |  | Direct mail |
| `Imported` | int |  | Imported |
| `Memo` | nvarchar |  | Memo |
| `Mileage` | nvarchar |  | Mileage |
| `Party` | bigint |  | Party (person or organization record) |
| `CustAccount` | nvarchar |  | Customer account |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Party` | [`DirPartyTable`](22-kurulus-adres.md#dirpartytable) | matches RecId |
| `CustAccount` | [`CustTable`](04-musteri.md#custtable) | matches AccountNum |

## smmActivities

Activities (appointments, tasks, calls)

> This table was not found in the source; only its well-known fields are listed.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ActivityNumber` | nvarchar |  | Activity number * |
| `Purpose` | nvarchar |  | Purpose * |
| `RecId` | bigint |  | Record ID (primary key) |

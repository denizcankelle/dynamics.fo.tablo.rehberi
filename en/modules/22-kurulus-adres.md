# Organization, Address and Currency

[← Home](../README.md) · [Türkçe](../../moduller/22-kurulus-adres.md) · 33 tables

| Table | Description |
|---|---|
| [`CompanyInfo`](#companyinfo) | Company (legal entity) information |
| [`DirPartyTable`](#dirpartytable) | Parties: shared record of people and organizations |
| [`DirPerson`](#dirperson) | Persons |
| [`DirPersonName`](#dirpersonname) | Person names |
| [`DirOrganizationBase`](#dirorganizationbase) | Base record of organizations |
| [`DirOrganization`](#dirorganization) | External organizations |
| [`DirPartyLocation`](#dirpartylocation) | Address and contact links of a party |
| [`DirPartyLocationRole`](#dirpartylocationrole) | Purposes of a party address |
| [`DirPartyRelationship`](#dirpartyrelationship) | Relationships between parties |
| [`DirAddressBook`](#diraddressbook) | Address book names |
| [`LogisticsLocation`](#logisticslocation) | Locations (addresses and contacts) |
| [`LogisticsPostalAddress`](#logisticspostaladdress) | Postal addresses |
| [`LogisticsElectronicAddress`](#logisticselectronicaddress) | Phone numbers, emails and URLs |
| [`LogisticsLocationRole`](#logisticslocationrole) | Address purposes (invoice, delivery) |
| [`LogisticsAddressCountryRegion`](#logisticsaddresscountryregion) | Countries and regions |
| [`LogisticsAddressState`](#logisticsaddressstate) | States and provinces |
| [`LogisticsAddressCounty`](#logisticsaddresscounty) | Counties |
| [`LogisticsAddresssCity`](#logisticsaddressscity) | Cities |
| [`LogisticsAddressZipCode`](#logisticsaddresszipcode) | ZIP/postal codes |
| [`LogisticsAddressFormatHeading`](#logisticsaddressformatheading) | Address formats |
| [`OMInternalOrganization`](#ominternalorganization) | Internal organizations |
| [`OMOperatingUnit`](#omoperatingunit) | Operating units (department, cost center) |
| [`OMTeam`](#omteam) | Teams |
| [`Currency`](#currency) | Currencies |
| [`ExchangeRate`](#exchangerate) | Exchange rates |
| [`ExchangeRateCurrencyPair`](#exchangeratecurrencypair) | Exchange rate currency pairs |
| [`ExchangeRateType`](#exchangeratetype) | Exchange rate types |
| [`CurrencyOnlineConversion`](#currencyonlineconversion) | Euro conversion currencies |
| [`DocuRef`](#docuref) | Attachments and notes on records |
| [`DocuValue`](#docuvalue) | Stored attachment files |
| [`DocuType`](#docutype) | Document types |
| [`DataArea`](#dataarea) | Company codes (DataAreaId) |
| [`CaseDetailBase`](#casedetailbase) | Cases |

## CompanyInfo

Company (legal entity) information

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `AccountOfficeRefNum`, `ActivityCode`, `BranchId`, `CombinedFedStateFiler`, `CompanyRegComFR`, `ConversionDate`, `CoRegNum`, `DVRid`, `ForeignEntityIndicator`, `Giro`, `GiroContract`, `GiroContractAccount`, `ImportVATNum`, `ImportVATNumBranchId`, `IntrastatCode`, `IsConsolidationCompany`, `IsEliminationCompany`, `IssuingSignature`, `LastFilingIndicator`, `LegalFormFR`, `NameControl`, `PaymRoutingDNB`, `PaymTraderNumber`, `PlanningCompany`, `RAlienCorpCountry`, `RAlienCorpName`, `RegNum`, `RFullName`, `SiaCode`, `Tax1099RegNum`, `TaxRepresentative`, `TCC`, `UPSNum`, `validate1099OnEntry`, `VATNumBranchId`, `SubordinateCode`, `LocalizationCountryRegionCode`, `DashboardImageType`, `NAICS`, `BankAcctUsedFor1099`, `CompanyNAFCode`, `ShippingCalendarId`, `PackMaterialFeeLicenseNum`, `EeEnablePersonalDataReadLog`, `EeEnableRoleChangeLog`, `ProfitMarginScheme_AE`, `VATRefund_AE`, `VATOnCustomerBehalf_AE`, `TaxablePersonName_AE`, `DeclarantName_AE`, `TaxableAgentName_AE`, `TaxableAgencyName_AE`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AddrFormat` | nvarchar |  | Address format |
| `DataArea` | nvarchar |  | Company code |
| `DBA` | nvarchar |  | Trading name (DBA) |
| `EnterpriseCode` | nvarchar |  | Enterprise code |
| `Key` | int |  | Key |
| `OrgId` | nvarchar |  | Org ID |
| `VATNum` | nvarchar |  | VAT number |
| `Bank` | nvarchar |  | Bank |
| `BankCentralBankPurposeText` | nvarchar |  | Bank central bank purpose text |
| `BankCentralBankPurposeCode` | nvarchar |  | Bank central bank purpose code |
| `PaymInstruction1` | bigint |  | Payment instruction 1 |
| `PaymInstruction2` | bigint |  | Payment instruction 2 |
| `PaymInstruction3` | bigint |  | Payment instruction 3 |
| `PaymInstruction4` | bigint |  | Payment instruction 4 |
| `RecId` | bigint |  | Record ID (primary key) |

## DirPartyTable

Parties: shared record of people and organizations

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `LegacyInstanceRelationType`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `InstanceRelationType` | bigint |  | Table number of the actual (derived) record |
| `KnownAs` | nvarchar |  | Known as |
| `LanguageId` | nvarchar |  | Language ID |
| `Name` | nvarchar |  | Name |
| `NameAlias` | nvarchar |  | Name alias |
| `PartyNumber` | nvarchar |  | Party number |
| `PrimaryAddressLocation` | bigint |  | Primary address location |
| `PrimaryContactEmail` | bigint |  | Primary contact email |
| `PrimaryContactFax` | bigint |  | Primary contact fax |
| `PrimaryContactPhone` | bigint |  | Primary contact phone |
| `PrimaryContactTelex` | bigint |  | Primary contact telex |
| `PrimaryContactURL` | bigint |  | Primary contact URL |
| `PrimaryContactFacebook` | bigint |  | Primary contact facebook |
| `PrimaryContactTwitter` | bigint |  | Primary contact twitter |
| `PrimaryContactLinkedIn` | bigint |  | Primary contact linked in |
| `AddressBookNames` | nvarchar |  | Address book names |
| `RecId` | bigint |  | Record ID (primary key) |

## DirPerson

Persons

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `AnniversaryDay`, `AnniversaryMonth`, `AnniversaryYear`, `BirthDay`, `BirthMonth`, `BirthYear`, `ChildrenNames`, `CommunicatorSignIn`, `Gender`, `Hobbies`, `Initials`, `MaritalStatus`, `NameSequence`, `PersonalSuffix`, `PersonalTitle`, `PhoneticFirstName`, `PhoneticLastName`, `PhoneticMiddleName`, `ProfessionalSuffix`, `ProfessionalTitle`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RecId` | bigint |  | Record ID (primary key) |

## DirPersonName

Person names

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `FirstName`, `LastNamePrefix`, `LastName`, `MiddleName`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Person` | bigint |  | Person |
| `ValidFrom` | datetime |  | Valid from |
| `ValidTo` | datetime |  | Valid to |
| `RecId` | bigint |  | Record ID (primary key) |

## DirOrganizationBase

Base record of organizations

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `PhoneticName`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DunsNumberRecId` | bigint |  | Duns number record reference |
| `RecId` | bigint |  | Record ID (primary key) |

## DirOrganization

External organizations

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `ABC`, `NumberOfEmployees`, `OrgNumber`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RecId` | bigint |  | Record ID (primary key) |

## DirPartyLocation

Address and contact links of a party

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `AttentionToAddressLine`, `IsLocationOwner`, `IsPrimaryTaxRegistration`, `IsRoleBusiness`, `IsRoleDelivery`, `IsRoleHome`, `IsRoleInvoice`, `PostalAddressRoles`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `IsPostalAddress` | int |  | Is postal address? |
| `IsPrimary` | int |  | Is primary? |
| `IsPrivate` | int |  | Is private? |
| `Location` | bigint |  | Location |
| `Party` | bigint |  | Party (person or organization record) |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Party` | [`DirPartyTable`](#dirpartytable) | matches RecId |

## DirPartyLocationRole

Purposes of a party address

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `LocationRole`, `PartyLocation`, `SkipUpdateLocationRoles`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RecId` | bigint |  | Record ID (primary key) |

## DirPartyRelationship

Relationships between parties

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `ChildParty`, `LegalEntityDataAreaId`, `ParentParty`, `RelationshipTypeId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ValidFrom` | datetime |  | Valid from |
| `ValidTo` | datetime |  | Valid to |
| `RecId` | bigint |  | Record ID (primary key) |

## DirAddressBook

Address book names

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `IsSystem`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `Name` | nvarchar |  | Name |
| `RecId` | bigint |  | Record ID (primary key) |

## LogisticsLocation

Locations (addresses and contacts)

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `ParentLocation`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `DunsNumberRecId` | bigint |  | Duns number record reference |
| `IsPostalAddress` | int |  | Is postal address? |
| `LocationId` | nvarchar |  | Location ID |
| `RecId` | bigint |  | Record ID (primary key) |

## LogisticsPostalAddress

Postal addresses

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `BuildingCompliment`, `Latitude`, `Longitude`, `PostBox`, `Street`, `StreetNumber`, `ZipCodeRecId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Address` | nvarchar |  | Address |
| `City` | nvarchar |  | City |
| `CityRecId` | bigint |  | City record reference |
| `CountryRegionId` | nvarchar |  | Country/region ID |
| `County` | nvarchar |  | County |
| `District` | bigint |  | District |
| `DistrictName` | nvarchar |  | District name |
| `IsPrivate` | int |  | Is private? |
| `Location` | bigint |  | Location |
| `PrivateForParty` | bigint |  | Private for party |
| `State` | nvarchar |  | State |
| `TimeZone` | int |  | Timezone |
| `ValidFrom` | datetime |  | Valid from |
| `ValidTo` | datetime |  | Valid to |
| `ZipCode` | nvarchar |  | Zip code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CountryRegionId` | [`LogisticsAddressCountryRegion`](#logisticsaddresscountryregion) | matches CountryRegionId |

## LogisticsElectronicAddress

Phone numbers, emails and URLs

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `CountryRegionCode`, `IsInstantMessage`, `IsMobilePhone`, `Locator`, `LocatorExtension`, `ElectronicAddressRoles`, `RetailMarketingOptIn`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `IsPrimary` | int |  | Is primary? |
| `IsPrivate` | int |  | Is private? |
| `Location` | bigint |  | Location |
| `PrivateForParty` | bigint |  | Private for party |
| `Type` | int |  | Type |
| `RecId` | bigint |  | Record ID (primary key) |

## LogisticsLocationRole

Address purposes (invoice, delivery)

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `IsContactInfo`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `IsPostalAddress` | int |  | Is postal address? |
| `Name` | nvarchar |  | Name |
| `Type` | int |  | Type |
| `RecId` | bigint |  | Record ID (primary key) |

## LogisticsAddressCountryRegion

Countries and regions

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `AddressUseZipPlus4`, `ISOcode`, `RPayParentCountryRegionId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AddrFormat` | nvarchar |  | Address format |
| `CountryRegionId` | nvarchar |  | Country/region ID |
| `CurrencyCode` | nvarchar |  | Currency code |
| `IsImmutable` | int |  | Is immutable? |
| `TimeZone` | int |  | Timezone |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CurrencyCode` | [`Currency`](#currency) | matches CurrencyCode |

## LogisticsAddressState

States and provinces

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `GNISLocation`, `IntrastatCode`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CountryRegionId` | nvarchar |  | Country/region ID |
| `Name` | nvarchar |  | Name |
| `StateId` | nvarchar |  | State ID |
| `TimeZone` | int |  | Timezone |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CountryRegionId` | [`LogisticsAddressCountryRegion`](#logisticsaddresscountryregion) | matches CountryRegionId |

## LogisticsAddressCounty

Counties

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `CountyCode_SP`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CountryRegionId` | nvarchar |  | Country/region ID |
| `CountyId` | nvarchar |  | County ID |
| `Name` | nvarchar |  | Name |
| `StateId` | nvarchar |  | State ID |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CountryRegionId` | [`LogisticsAddressCountryRegion`](#logisticsaddresscountryregion) | matches CountryRegionId |

## LogisticsAddresssCity

Cities

> Shared by all companies; there is no `DataAreaId` column.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | nvarchar |  | Name |
| `Description` | nvarchar |  | Description |
| `CountryRegionId` | nvarchar |  | Country/region ID |
| `StateId` | nvarchar |  | State ID |
| `CountyId` | nvarchar |  | County ID |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CountryRegionId` | [`LogisticsAddressCountryRegion`](#logisticsaddresscountryregion) | matches CountryRegionId |

## LogisticsAddressZipCode

ZIP/postal codes

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `CityAlias`, `EvenOdd`, `FromNum`, `StreetName`, `ToNum`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `City` | nvarchar |  | City |
| `CityRecId` | bigint |  | City record reference |
| `CountryRegionId` | nvarchar |  | Country/region ID |
| `County` | nvarchar |  | County |
| `District` | bigint |  | District |
| `DistrictName` | nvarchar |  | District name |
| `State` | nvarchar |  | State |
| `TimeZone` | int |  | Timezone |
| `ZipCode` | nvarchar |  | Zip code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CountryRegionId` | [`LogisticsAddressCountryRegion`](#logisticsaddresscountryregion) | matches CountryRegionId |

## LogisticsAddressFormatHeading

Address formats

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `UpdateToAddress`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AddrFormat` | nvarchar |  | Address format |
| `Name` | nvarchar |  | Name |
| `RecId` | bigint |  | Record ID (primary key) |

## OMInternalOrganization

Internal organizations

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `OrganizationType`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RecId` | bigint |  | Record ID (primary key) |

## OMOperatingUnit

Operating units (department, cost center)

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `OMOperatingUnitNumber`, `OMOperatingUnitType`, `HcmWorker`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RecId` | bigint |  | Record ID (primary key) |

## OMTeam

Teams

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `TeamAdministrator`, `TeamMembershipCriterion`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `IsActive` | int |  | Is active? |
| `RecId` | bigint |  | Record ID (primary key) |

## Currency

Currencies

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `CurrencyCodeISO`, `IsEuro`, `RoundingPrecision`, `RoundOffPrice`, `RoundOffPurch`, `RoundOffSales`, `RoundOffTypePrice`, `RoundOffTypePurch`, `RoundOffTypeSales`, `Symbol`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CurrencyCode` | nvarchar |  | Currency code |
| `Txt` | nvarchar |  | Description text |
| `RecId` | bigint |  | Record ID (primary key) |

## ExchangeRate

Exchange rates

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `ExchangeRateCurrencyPair`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ExchangeRate` | numeric |  | Exchange rate |
| `ValidFrom` | datetime |  | Valid from |
| `ValidTo` | datetime |  | Valid to |
| `RecId` | bigint |  | Record ID (primary key) |

## ExchangeRateCurrencyPair

Exchange rate currency pairs

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `ExchangeRateDisplayFactor`, `FromCurrencyCode`, `ToCurrencyCode`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ExchangeRateType` | bigint |  | Exchange rate type |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ExchangeRateType` | [`ExchangeRateType`](#exchangeratetype) | matches RecId |

## ExchangeRateType

Exchange rate types

> Shared by all companies; there is no `DataAreaId` column.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `Name` | nvarchar |  | Name |
| `CalendarId` | nvarchar |  | Calendar ID |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CalendarId` | [`WorkCalendarTable`](16-uretim.md#workcalendartable) | matches CalendarId |

## CurrencyOnlineConversion

Euro conversion currencies

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `Affix`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CurrencyCode` | nvarchar |  | Currency code |
| `Name` | nvarchar |  | Name |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CurrencyCode` | [`Currency`](#currency) | matches CurrencyCode |

## DocuRef

Attachments and notes on records

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `RefCompanyId`, `ActualCompanyId`, `Author`, `Restriction`, `ValueRecId`, `DocumentId`, `DefaultAttachment`, `IsJustification`, `smmEMailEntryID`, `smmEMailStoreID`, `smmTable`, `EncyclopediaItemId`, `EngChgEngineeringDocumentRecId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `InterCompanySkipUpdate` | int |  | Intercompany skip update |
| `Name` | nvarchar |  | Name |
| `Notes` | nvarchar |  | Notes |
| `Party` | bigint |  | Party (person or organization record) |
| `RefRecId` | bigint |  | Record reference |
| `RefTableId` | int |  | Reference table ID |
| `TypeId` | nvarchar |  | Type ID |
| `ContactPersonId` | nvarchar |  | Contact person ID |
| `EngChgEngineeringReferenceId` | nvarchar |  | Eng chg engineering reference ID |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Party` | [`DirPartyTable`](#dirpartytable) | matches RecId |

## DocuValue

Stored attachment files

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `File`, `FileType`, `OriginalFileName`, `Path`, `FileId`, `AccessInformation`, `StorageProviderId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FileName` | nvarchar |  | File name |
| `Name` | nvarchar |  | Name |
| `Type` | int |  | Type |
| `RecId` | bigint |  | Record ID (primary key) |

## DocuType

Document types

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ActionClassId`, `ArchivePath`, `DocuStructureType`, `FilePlace`, `FileRemovalConfirmation`, `RemoveOption`, `TypeGroup`, `Host`, `FolderPath`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | nvarchar |  | Name |
| `Parameters` | varbinary |  | Parameters |
| `TypeId` | nvarchar |  | Type ID |
| `Site` | nvarchar |  | Site |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## DataArea

Company codes (DataAreaId)

> This table was not found in the source; only its well-known fields are listed.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Id` | nvarchar |  | Company code (DataAreaId) * |
| `Name` | nvarchar |  | Company name * |
| `RecId` | bigint |  | Record ID (primary key) |

## CaseDetailBase

Cases

> This table was not found in the source; only its well-known fields are listed.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CaseId` | nvarchar |  | Case ID * |
| `RecId` | bigint |  | Record ID (primary key) |

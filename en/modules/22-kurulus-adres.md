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

> Fields without a description: `RAlienCorpCountry`, `RAlienCorpName`, `RFullName`, `Tax1099RegNum`, `validate1099OnEntry`, `BankAcctUsedFor1099`, `ProfitMarginScheme_AE`, `VATRefund_AE`, `VATOnCustomerBehalf_AE`, `TaxablePersonName_AE`, `DeclarantName_AE`, `TaxableAgentName_AE`, `TaxableAgencyName_AE`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountOfficeRefNum` | nvarchar |  | Accounts office reference (United Kingdom) |
| `ActivityCode` | nvarchar |  | Activity code |
| `AddrFormat` | nvarchar |  | Address format |
| `BranchId` | nvarchar |  | Branch number |
| `CombinedFedStateFiler` | int |  | Combined federal and state filer (US) |
| `CompanyRegComFR` | nvarchar |  | Commercial register entry (France) |
| `ConversionDate` | datetime |  | Conversion date |
| `CoRegNum` | nvarchar |  | Company registration number |
| `DataArea` | nvarchar |  | Company code |
| `DBA` | nvarchar |  | Trading name (DBA) |
| `DVRid` | nvarchar |  | DVR number (Austria) |
| `EnterpriseCode` | nvarchar |  | Enterprise code |
| `ForeignEntityIndicator` | int |  | Foreign entity |
| `Giro` | nvarchar |  | Giro account number |
| `GiroContract` | nvarchar |  | Giro contract number |
| `GiroContractAccount` | nvarchar |  | Giro contract account |
| `ImportVATNum` | nvarchar |  | Import VAT number |
| `ImportVATNumBranchId` | nvarchar |  | Branch of the import VAT number |
| `IntrastatCode` | nvarchar |  | Intrastat code |
| `IsConsolidationCompany` | int |  | Is it a consolidation company? |
| `IsEliminationCompany` | int |  | Is it an elimination company? |
| `IssuingSignature` | nvarchar |  | Issuing signature |
| `Key` | int |  | Key |
| `LastFilingIndicator` | int |  | Last filing |
| `LegalFormFR` | nvarchar |  | Legal form (France) |
| `NameControl` | nvarchar |  | IRS name control (US) |
| `OrgId` | nvarchar |  | Org ID |
| `PaymRoutingDNB` | nvarchar |  | DNB routing number |
| `PaymTraderNumber` | nvarchar |  | Trader number |
| `PlanningCompany` | int |  | Is it a planning company? |
| `RegNum` | nvarchar |  | Routing number of the company |
| `SiaCode` | nvarchar |  | SIA code (Italy) |
| `TaxRepresentative` | nvarchar |  | Tax representative |
| `TCC` | nvarchar |  | Transmitter control code (US) |
| `UPSNum` | nvarchar |  | UPS number |
| `VATNum` | nvarchar |  | VAT number |
| `VATNumBranchId` | nvarchar |  | Branch of the VAT number |
| `SubordinateCode` | nvarchar |  | Subordinate code |
| `LocalizationCountryRegionCode` | int |  | Localization country code |
| `DashboardImageType` | int |  | Dashboard image type |
| `NAICS` | nvarchar |  | NAICS industry code |
| `Bank` | nvarchar |  | Bank |
| `BankCentralBankPurposeText` | nvarchar |  | Bank central bank purpose text |
| `BankCentralBankPurposeCode` | nvarchar |  | Bank central bank purpose code |
| `CompanyNAFCode` | bigint |  | Company NAF activity code (France) |
| `PaymInstruction1` | bigint |  | Payment instruction 1 |
| `PaymInstruction2` | bigint |  | Payment instruction 2 |
| `PaymInstruction3` | bigint |  | Payment instruction 3 |
| `PaymInstruction4` | bigint |  | Payment instruction 4 |
| `ShippingCalendarId` | nvarchar |  | Shipping calendar |
| `PackMaterialFeeLicenseNum` | nvarchar |  | - |
| `EeEnablePersonalDataReadLog` | int |  | Log reads of personal data |
| `EeEnableRoleChangeLog` | int |  | Log role changes |
| `RecId` | bigint |  | Record ID (primary key) |

## DirPartyTable

Parties: shared record of people and organizations

> Shared by all companies; there is no `DataAreaId` column.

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
| `LegacyInstanceRelationType` | bigint |  | Record type kept from an earlier version |
| `RecId` | bigint |  | Record ID (primary key) |

## DirPerson

Persons

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `AnniversaryDay`, `AnniversaryMonth`, `AnniversaryYear`, `ChildrenNames`, `CommunicatorSignIn`, `Hobbies`, `NameSequence`, `PersonalSuffix`, `PhoneticFirstName`, `PhoneticLastName`, `PhoneticMiddleName`, `ProfessionalSuffix`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BirthDay` | int |  | Birth day |
| `BirthMonth` | int |  | Birth month |
| `BirthYear` | int |  | Birth year |
| `Gender` | int |  | Gender |
| `Initials` | nvarchar |  | Initials |
| `MaritalStatus` | int |  | Marital status |
| `PersonalTitle` | bigint |  | Personal title |
| `ProfessionalTitle` | nvarchar |  | Professional title |
| `RecId` | bigint |  | Record ID (primary key) |

## DirPersonName

Person names

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `LastNamePrefix`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FirstName` | nvarchar |  | First name |
| `LastName` | nvarchar |  | Last name |
| `MiddleName` | nvarchar |  | Middle name |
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

> Fields without a description: `AttentionToAddressLine`, `IsLocationOwner`, `IsPrimaryTaxRegistration`, `PostalAddressRoles`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `IsPostalAddress` | int |  | Is postal address? |
| `IsPrimary` | int |  | Is primary? |
| `IsPrivate` | int |  | Is private? |
| `IsRoleBusiness` | int |  | Is it a business address? |
| `IsRoleDelivery` | int |  | Is it a delivery address? |
| `IsRoleHome` | int |  | Is it a home address? |
| `IsRoleInvoice` | int |  | Is it an invoice address? |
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

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `DunsNumberRecId` | bigint |  | Duns number record reference |
| `IsPostalAddress` | int |  | Is postal address? |
| `LocationId` | nvarchar |  | Location ID |
| `ParentLocation` | bigint |  | Parent location |
| `RecId` | bigint |  | Record ID (primary key) |

## LogisticsPostalAddress

Postal addresses

> Shared by all companies; there is no `DataAreaId` column.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Address` | nvarchar |  | Address |
| `BuildingCompliment` | nvarchar |  | Building complement (floor, apartment) |
| `City` | nvarchar |  | City |
| `CityRecId` | bigint |  | City record reference |
| `CountryRegionId` | nvarchar |  | Country/region ID |
| `County` | nvarchar |  | County |
| `District` | bigint |  | District |
| `DistrictName` | nvarchar |  | District name |
| `IsPrivate` | int |  | Is private? |
| `Latitude` | numeric |  | Latitude |
| `Location` | bigint |  | Location |
| `Longitude` | numeric |  | Longitude |
| `PostBox` | nvarchar |  | Post box |
| `PrivateForParty` | bigint |  | Private for party |
| `State` | nvarchar |  | State |
| `Street` | nvarchar |  | Street |
| `StreetNumber` | nvarchar |  | Street number |
| `TimeZone` | int |  | Timezone |
| `ValidFrom` | datetime |  | Valid from |
| `ValidTo` | datetime |  | Valid to |
| `ZipCode` | nvarchar |  | Zip code |
| `ZipCodeRecId` | bigint |  | Postal code record |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CountryRegionId` | [`LogisticsAddressCountryRegion`](#logisticsaddresscountryregion) | matches CountryRegionId |

## LogisticsElectronicAddress

Phone numbers, emails and URLs

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `CountryRegionCode`, `IsInstantMessage`, `ElectronicAddressRoles`, `RetailMarketingOptIn`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `IsMobilePhone` | int |  | Is it a mobile phone? |
| `IsPrimary` | int |  | Is primary? |
| `IsPrivate` | int |  | Is private? |
| `Location` | bigint |  | Location |
| `Locator` | nvarchar |  | Phone number, email or URL |
| `LocatorExtension` | nvarchar |  | Extension |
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

> Fields without a description: `GNISLocation`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CountryRegionId` | nvarchar |  | Country/region ID |
| `IntrastatCode` | nvarchar |  | Intrastat code |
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

> Fields without a description: `HcmWorker`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OMOperatingUnitNumber` | nvarchar |  | Operating unit number |
| `OMOperatingUnitType` | int |  | Operating unit type (department, cost center) |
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

> Fields without a description: `IsEuro`, `RoundOffPurch`, `RoundOffSales`, `RoundOffTypePrice`, `RoundOffTypePurch`, `RoundOffTypeSales`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CurrencyCode` | nvarchar |  | Currency code |
| `CurrencyCodeISO` | nvarchar |  | ISO currency code |
| `RoundingPrecision` | numeric |  | Rounding precision |
| `RoundOffPrice` | numeric |  | Price rounding |
| `Symbol` | nvarchar |  | Symbol |
| `Txt` | nvarchar |  | Description text |
| `RecId` | bigint |  | Record ID (primary key) |

## ExchangeRate

Exchange rates

> Shared by all companies; there is no `DataAreaId` column.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ExchangeRate` | numeric |  | Exchange rate |
| `ExchangeRateCurrencyPair` | bigint |  | Currency pair |
| `ValidFrom` | datetime |  | Valid from |
| `ValidTo` | datetime |  | Valid to |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ExchangeRateCurrencyPair` | [`ExchangeRateCurrencyPair`](#exchangeratecurrencypair) | matches RecId |

## ExchangeRateCurrencyPair

Exchange rate currency pairs

> Shared by all companies; there is no `DataAreaId` column.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ExchangeRateDisplayFactor` | int |  | Exchange rate display factor |
| `ExchangeRateType` | bigint |  | Exchange rate type |
| `FromCurrencyCode` | nvarchar |  | From currency |
| `ToCurrencyCode` | nvarchar |  | To currency |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ExchangeRateType` | [`ExchangeRateType`](#exchangeratetype) | matches RecId |
| `FromCurrencyCode` | [`Currency`](#currency) | matches CurrencyCode |
| `ToCurrencyCode` | [`Currency`](#currency) | matches CurrencyCode |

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

> Fields without a description: `ActualCompanyId`, `ValueRecId`, `DocumentId`, `DefaultAttachment`, `IsJustification`, `smmEMailEntryID`, `smmEMailStoreID`, `smmTable`, `EncyclopediaItemId`, `EngChgEngineeringDocumentRecId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RefCompanyId` | nvarchar |  | Company of the linked record |
| `Author` | bigint |  | Author |
| `InterCompanySkipUpdate` | int |  | Intercompany skip update |
| `Name` | nvarchar |  | Name |
| `Notes` | nvarchar |  | Notes |
| `Party` | bigint |  | Party (person or organization record) |
| `RefRecId` | bigint |  | Record reference |
| `RefTableId` | int |  | Reference table ID |
| `Restriction` | int |  | Restriction (internal, external) |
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

> Fields without a description: `ActionClassId`, `ArchivePath`, `DocuStructureType`, `FileRemovalConfirmation`, `RemoveOption`, `Host`, `FolderPath`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FilePlace` | int |  | File location |
| `Name` | nvarchar |  | Name |
| `Parameters` | varbinary |  | Parameters |
| `TypeGroup` | int |  | Attachment type group |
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

# Kuruluş, Adres ve Para Birimi Modülü

[← Ana sayfa](../README.md) · 33 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`CompanyInfo`](#companyinfo) | Şirket (tüzel kişi) bilgileri | 15 |
| [`DirPartyTable`](#dirpartytable) | Taraflar: kişi ve kuruluşların ortak kaydı | 17 |
| [`DirPerson`](#dirperson) | Kişiler | 1 |
| [`DirPersonName`](#dirpersonname) | Kişi adları | 4 |
| [`DirOrganizationBase`](#dirorganizationbase) | Kuruluşların temel kaydı | 2 |
| [`DirOrganization`](#dirorganization) | Dış kuruluşlar | 1 |
| [`DirPartyLocation`](#dirpartylocation) | Tarafın adres ve iletişim bağlantıları | 6 |
| [`DirPartyLocationRole`](#dirpartylocationrole) | Adresin kullanım amaçları | 1 |
| [`DirPartyRelationship`](#dirpartyrelationship) | Taraflar arası ilişkiler | 3 |
| [`DirAddressBook`](#diraddressbook) | Adres defterleri | 3 |
| [`LogisticsLocation`](#logisticslocation) | Konum (adres ve iletişim) kayıtları | 5 |
| [`LogisticsPostalAddress`](#logisticspostaladdress) | Posta adresleri | 16 |
| [`LogisticsElectronicAddress`](#logisticselectronicaddress) | Telefon, e-posta ve web adresleri | 7 |
| [`LogisticsLocationRole`](#logisticslocationrole) | Adres amaçları (fatura, teslimat) | 4 |
| [`LogisticsAddressCountryRegion`](#logisticsaddresscountryregion) | Ülkeler ve bölgeler | 6 |
| [`LogisticsAddressState`](#logisticsaddressstate) | İller (eyaletler) | 5 |
| [`LogisticsAddressCounty`](#logisticsaddresscounty) | İlçeler | 5 |
| [`LogisticsAddresssCity`](#logisticsaddressscity) | Şehirler | 6 |
| [`LogisticsAddressZipCode`](#logisticsaddresszipcode) | Posta kodları | 10 |
| [`LogisticsAddressFormatHeading`](#logisticsaddressformatheading) | Adres biçimleri | 3 |
| [`OMInternalOrganization`](#ominternalorganization) | İç kuruluşlar | 1 |
| [`OMOperatingUnit`](#omoperatingunit) | İşletme birimleri (departman, masraf merkezi) | 1 |
| [`OMTeam`](#omteam) | Ekipler | 3 |
| [`Currency`](#currency) | Para birimleri | 3 |
| [`ExchangeRate`](#exchangerate) | Döviz kurları | 4 |
| [`ExchangeRateCurrencyPair`](#exchangeratecurrencypair) | Kur çiftleri | 2 |
| [`ExchangeRateType`](#exchangeratetype) | Kur türleri | 4 |
| [`CurrencyOnlineConversion`](#currencyonlineconversion) | Euro dönüşüm para birimleri | 3 |
| [`DocuRef`](#docuref) | Kayda eklenen belge ve notlar | 10 |
| [`DocuValue`](#docuvalue) | Ek dosyaların kaydı | 4 |
| [`DocuType`](#docutype) | Belge türleri | 6 |
| [`DataArea`](#dataarea) | Şirket kodları (DataAreaId) | 3 |
| [`CaseDetailBase`](#casedetailbase) | Destek ve olay kayıtları | 2 |

## CompanyInfo

Şirket (tüzel kişi) bilgileri

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `AccountOfficeRefNum`, `ActivityCode`, `BranchId`, `CombinedFedStateFiler`, `CompanyRegComFR`, `ConversionDate`, `CoRegNum`, `DVRid`, `ForeignEntityIndicator`, `Giro`, `GiroContract`, `GiroContractAccount`, `ImportVATNum`, `ImportVATNumBranchId`, `IntrastatCode`, `IsConsolidationCompany`, `IsEliminationCompany`, `IssuingSignature`, `LastFilingIndicator`, `LegalFormFR`, `NameControl`, `PaymRoutingDNB`, `PaymTraderNumber`, `PlanningCompany`, `RAlienCorpCountry`, `RAlienCorpName`, `RegNum`, `RFullName`, `SiaCode`, `Tax1099RegNum`, `TaxRepresentative`, `TCC`, `UPSNum`, `validate1099OnEntry`, `VATNumBranchId`, `SubordinateCode`, `LocalizationCountryRegionCode`, `DashboardImageType`, `NAICS`, `BankAcctUsedFor1099`, `CompanyNAFCode`, `ShippingCalendarId`, `PackMaterialFeeLicenseNum`, `EeEnablePersonalDataReadLog`, `EeEnableRoleChangeLog`, `ProfitMarginScheme_AE`, `VATRefund_AE`, `VATOnCustomerBehalf_AE`, `TaxablePersonName_AE`, `DeclarantName_AE`, `TaxableAgentName_AE`, `TaxableAgencyName_AE`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AddrFormat` | nvarchar |  | Adres biçimi |
| `DataArea` | nvarchar |  | Şirket kodu |
| `DBA` | nvarchar |  | Ticari unvan |
| `EnterpriseCode` | nvarchar |  | Kurum kodu |
| `Key` | int |  | Anahtar |
| `OrgId` | nvarchar |  | Kuruluş kimliği |
| `VATNum` | nvarchar |  | Vergi numarası |
| `Bank` | nvarchar |  | Banka |
| `BankCentralBankPurposeText` | nvarchar |  | Merkez bankası amaç metni |
| `BankCentralBankPurposeCode` | nvarchar |  | Merkez bankası amaç kodu |
| `PaymInstruction1` | bigint |  | Ödeme yönergesi 1 |
| `PaymInstruction2` | bigint |  | Ödeme yönergesi 2 |
| `PaymInstruction3` | bigint |  | Ödeme yönergesi 3 |
| `PaymInstruction4` | bigint |  | Ödeme yönergesi 4 |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## DirPartyTable

Taraflar: kişi ve kuruluşların ortak kaydı

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `LegacyInstanceRelationType`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `InstanceRelationType` | bigint |  | Kaydın gerçek (alt) tablo numarası |
| `KnownAs` | nvarchar |  | Bilinen adı |
| `LanguageId` | nvarchar |  | Dil kodu |
| `Name` | nvarchar |  | Ad |
| `NameAlias` | nvarchar |  | Arama adı |
| `PartyNumber` | nvarchar |  | Taraf numarası |
| `PrimaryAddressLocation` | bigint |  | Ana adres |
| `PrimaryContactEmail` | bigint |  | Ana e-posta |
| `PrimaryContactFax` | bigint |  | Ana faks |
| `PrimaryContactPhone` | bigint |  | Ana telefon |
| `PrimaryContactTelex` | bigint |  | Ana teleks |
| `PrimaryContactURL` | bigint |  | Ana web adresi |
| `PrimaryContactFacebook` | bigint |  | Facebook adresi |
| `PrimaryContactTwitter` | bigint |  | Twitter adresi |
| `PrimaryContactLinkedIn` | bigint |  | LinkedIn adresi |
| `AddressBookNames` | nvarchar |  | Adres defterleri |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## DirPerson

Kişiler

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `AnniversaryDay`, `AnniversaryMonth`, `AnniversaryYear`, `BirthDay`, `BirthMonth`, `BirthYear`, `ChildrenNames`, `CommunicatorSignIn`, `Gender`, `Hobbies`, `Initials`, `MaritalStatus`, `NameSequence`, `PersonalSuffix`, `PersonalTitle`, `PhoneticFirstName`, `PhoneticLastName`, `PhoneticMiddleName`, `ProfessionalSuffix`, `ProfessionalTitle`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## DirPersonName

Kişi adları

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `FirstName`, `LastNamePrefix`, `LastName`, `MiddleName`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Person` | bigint |  | Kişi |
| `ValidFrom` | datetime |  | Geçerlilik başlangıcı |
| `ValidTo` | datetime |  | Geçerlilik sonu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## DirOrganizationBase

Kuruluşların temel kaydı

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `PhoneticName`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DunsNumberRecId` | bigint |  | DUNS numarası kaydı |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## DirOrganization

Dış kuruluşlar

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `ABC`, `NumberOfEmployees`, `OrgNumber`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## DirPartyLocation

Tarafın adres ve iletişim bağlantıları

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `AttentionToAddressLine`, `IsLocationOwner`, `IsPrimaryTaxRegistration`, `IsRoleBusiness`, `IsRoleDelivery`, `IsRoleHome`, `IsRoleInvoice`, `PostalAddressRoles`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `IsPostalAddress` | int |  | Posta adresi mi? |
| `IsPrimary` | int |  | Birincil mi? |
| `IsPrivate` | int |  | Özel mi? |
| `Location` | bigint |  | Konum |
| `Party` | bigint |  | Taraf (kişi veya kuruluş kaydı) |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `Party` | [`DirPartyTable`](#dirpartytable) | RecId ile eşleşir |

## DirPartyLocationRole

Adresin kullanım amaçları

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `LocationRole`, `PartyLocation`, `SkipUpdateLocationRoles`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## DirPartyRelationship

Taraflar arası ilişkiler

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `ChildParty`, `LegalEntityDataAreaId`, `ParentParty`, `RelationshipTypeId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ValidFrom` | datetime |  | Geçerlilik başlangıcı |
| `ValidTo` | datetime |  | Geçerlilik sonu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## DirAddressBook

Adres defterleri

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `IsSystem`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `Name` | nvarchar |  | Ad |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## LogisticsLocation

Konum (adres ve iletişim) kayıtları

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `ParentLocation`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `DunsNumberRecId` | bigint |  | DUNS numarası kaydı |
| `IsPostalAddress` | int |  | Posta adresi mi? |
| `LocationId` | nvarchar |  | Konum kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## LogisticsPostalAddress

Posta adresleri

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `BuildingCompliment`, `Latitude`, `Longitude`, `PostBox`, `Street`, `StreetNumber`, `ZipCodeRecId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Address` | nvarchar |  | Adres |
| `City` | nvarchar |  | Şehir |
| `CityRecId` | bigint |  | Şehir kaydı |
| `CountryRegionId` | nvarchar |  | Ülke veya bölge |
| `County` | nvarchar |  | İlçe |
| `District` | bigint |  | Bölge |
| `DistrictName` | nvarchar |  | Bölge adı |
| `IsPrivate` | int |  | Özel mi? |
| `Location` | bigint |  | Konum |
| `PrivateForParty` | bigint |  | Yalnızca bu taraf için |
| `State` | nvarchar |  | Durum veya il |
| `TimeZone` | int |  | Saat dilimi |
| `ValidFrom` | datetime |  | Geçerlilik başlangıcı |
| `ValidTo` | datetime |  | Geçerlilik sonu |
| `ZipCode` | nvarchar |  | Posta kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CountryRegionId` | [`LogisticsAddressCountryRegion`](#logisticsaddresscountryregion) | CountryRegionId ile eşleşir |

## LogisticsElectronicAddress

Telefon, e-posta ve web adresleri

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `CountryRegionCode`, `IsInstantMessage`, `IsMobilePhone`, `Locator`, `LocatorExtension`, `ElectronicAddressRoles`, `RetailMarketingOptIn`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `IsPrimary` | int |  | Birincil mi? |
| `IsPrivate` | int |  | Özel mi? |
| `Location` | bigint |  | Konum |
| `PrivateForParty` | bigint |  | Yalnızca bu taraf için |
| `Type` | int |  | Tür |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## LogisticsLocationRole

Adres amaçları (fatura, teslimat)

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `IsContactInfo`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `IsPostalAddress` | int |  | Posta adresi mi? |
| `Name` | nvarchar |  | Ad |
| `Type` | int |  | Tür |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## LogisticsAddressCountryRegion

Ülkeler ve bölgeler

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `AddressUseZipPlus4`, `ISOcode`, `RPayParentCountryRegionId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AddrFormat` | nvarchar |  | Adres biçimi |
| `CountryRegionId` | nvarchar |  | Ülke veya bölge |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `IsImmutable` | int |  | Değiştirilemez mi? |
| `TimeZone` | int |  | Saat dilimi |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CurrencyCode` | [`Currency`](#currency) | CurrencyCode ile eşleşir |

## LogisticsAddressState

İller (eyaletler)

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `GNISLocation`, `IntrastatCode`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CountryRegionId` | nvarchar |  | Ülke veya bölge |
| `Name` | nvarchar |  | Ad |
| `StateId` | nvarchar |  | İl kodu |
| `TimeZone` | int |  | Saat dilimi |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CountryRegionId` | [`LogisticsAddressCountryRegion`](#logisticsaddresscountryregion) | CountryRegionId ile eşleşir |

## LogisticsAddressCounty

İlçeler

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `CountyCode_SP`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CountryRegionId` | nvarchar |  | Ülke veya bölge |
| `CountyId` | nvarchar |  | İlçe kodu |
| `Name` | nvarchar |  | Ad |
| `StateId` | nvarchar |  | İl kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CountryRegionId` | [`LogisticsAddressCountryRegion`](#logisticsaddresscountryregion) | CountryRegionId ile eşleşir |

## LogisticsAddresssCity

Şehirler

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Name` | nvarchar |  | Ad |
| `Description` | nvarchar |  | Açıklama |
| `CountryRegionId` | nvarchar |  | Ülke veya bölge |
| `StateId` | nvarchar |  | İl kodu |
| `CountyId` | nvarchar |  | İlçe kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CountryRegionId` | [`LogisticsAddressCountryRegion`](#logisticsaddresscountryregion) | CountryRegionId ile eşleşir |

## LogisticsAddressZipCode

Posta kodları

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `CityAlias`, `EvenOdd`, `FromNum`, `StreetName`, `ToNum`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `City` | nvarchar |  | Şehir |
| `CityRecId` | bigint |  | Şehir kaydı |
| `CountryRegionId` | nvarchar |  | Ülke veya bölge |
| `County` | nvarchar |  | İlçe |
| `District` | bigint |  | Bölge |
| `DistrictName` | nvarchar |  | Bölge adı |
| `State` | nvarchar |  | Durum veya il |
| `TimeZone` | int |  | Saat dilimi |
| `ZipCode` | nvarchar |  | Posta kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CountryRegionId` | [`LogisticsAddressCountryRegion`](#logisticsaddresscountryregion) | CountryRegionId ile eşleşir |

## LogisticsAddressFormatHeading

Adres biçimleri

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `UpdateToAddress`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AddrFormat` | nvarchar |  | Adres biçimi |
| `Name` | nvarchar |  | Ad |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## OMInternalOrganization

İç kuruluşlar

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `OrganizationType`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## OMOperatingUnit

İşletme birimleri (departman, masraf merkezi)

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `OMOperatingUnitNumber`, `OMOperatingUnitType`, `HcmWorker`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## OMTeam

Ekipler

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `TeamAdministrator`, `TeamMembershipCriterion`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `IsActive` | int |  | Etkin mi? |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## Currency

Para birimleri

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `CurrencyCodeISO`, `IsEuro`, `RoundingPrecision`, `RoundOffPrice`, `RoundOffPurch`, `RoundOffSales`, `RoundOffTypePrice`, `RoundOffTypePurch`, `RoundOffTypeSales`, `Symbol`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `Txt` | nvarchar |  | Açıklama metni |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## ExchangeRate

Döviz kurları

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `ExchangeRateCurrencyPair`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ExchangeRate` | numeric |  | Döviz kuru değeri |
| `ValidFrom` | datetime |  | Geçerlilik başlangıcı |
| `ValidTo` | datetime |  | Geçerlilik sonu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## ExchangeRateCurrencyPair

Kur çiftleri

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `ExchangeRateDisplayFactor`, `FromCurrencyCode`, `ToCurrencyCode`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ExchangeRateType` | bigint |  | Kur türü |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ExchangeRateType` | [`ExchangeRateType`](#exchangeratetype) | RecId ile eşleşir |

## ExchangeRateType

Kur türleri

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `Name` | nvarchar |  | Ad |
| `CalendarId` | nvarchar |  | Takvim |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CalendarId` | [`WorkCalendarTable`](16-uretim.md#workcalendartable) | CalendarId ile eşleşir |

## CurrencyOnlineConversion

Euro dönüşüm para birimleri

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `Affix`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `Name` | nvarchar |  | Ad |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CurrencyCode` | [`Currency`](#currency) | CurrencyCode ile eşleşir |

## DocuRef

Kayda eklenen belge ve notlar

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `RefCompanyId`, `ActualCompanyId`, `Author`, `Restriction`, `ValueRecId`, `DocumentId`, `DefaultAttachment`, `IsJustification`, `smmEMailEntryID`, `smmEMailStoreID`, `smmTable`, `EncyclopediaItemId`, `EngChgEngineeringDocumentRecId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `InterCompanySkipUpdate` | int |  | Şirketler arası güncellemeyi atla |
| `Name` | nvarchar |  | Ad |
| `Notes` | nvarchar |  | Notlar |
| `Party` | bigint |  | Taraf (kişi veya kuruluş kaydı) |
| `RefRecId` | bigint |  | Referans kaydın RecId değeri |
| `RefTableId` | int |  | Referans tablonun numarası |
| `TypeId` | nvarchar |  | Tür kodu |
| `ContactPersonId` | nvarchar |  | İlgili kişi kodu |
| `EngChgEngineeringReferenceId` | nvarchar |  | Mühendislik referansı |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `Party` | [`DirPartyTable`](#dirpartytable) | RecId ile eşleşir |

## DocuValue

Ek dosyaların kaydı

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `File`, `FileType`, `OriginalFileName`, `Path`, `FileId`, `AccessInformation`, `StorageProviderId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FileName` | nvarchar |  | Dosya adı |
| `Name` | nvarchar |  | Ad |
| `Type` | int |  | Tür |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## DocuType

Belge türleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ActionClassId`, `ArchivePath`, `DocuStructureType`, `FilePlace`, `FileRemovalConfirmation`, `RemoveOption`, `TypeGroup`, `Host`, `FolderPath`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Name` | nvarchar |  | Ad |
| `Parameters` | varbinary |  | Parametreler |
| `TypeId` | nvarchar |  | Tür kodu |
| `Site` | nvarchar |  | Site |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## DataArea

Şirket kodları (DataAreaId)

> Bu tablo kaynakta bulunmadı; yalnızca yaygın bilinen alanları yazıldı.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Id` | nvarchar |  | Şirket kodu (DataAreaId) * |
| `Name` | nvarchar |  | Şirket adı * |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## CaseDetailBase

Destek ve olay kayıtları

> Bu tablo kaynakta bulunmadı; yalnızca yaygın bilinen alanları yazıldı.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CaseId` | nvarchar |  | Olay numarası * |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

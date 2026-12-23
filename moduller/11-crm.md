# Satış ve Pazarlama (CRM) Modülü

[← Ana sayfa](../README.md) · 15 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`smmLeadTable`](#smmleadtable) | Aday müşteriler | 23 |
| [`smmOpportunityTable`](#smmopportunitytable) | Satış fırsatları | 22 |
| [`smmBusRelTable`](#smmbusreltable) | Potansiyel müşteriler | 32 |
| [`smmCampaignTable`](#smmcampaigntable) | Kampanyalar | 11 |
| [`smmCampaignGroup`](#smmcampaigngroup) | Kampanya grupları | 3 |
| [`smmBusRelSegmentGroup`](#smmbusrelsegmentgroup) | Müşteri bölümleri | 4 |
| [`smmBusRelSubSegmentGroup`](#smmbusrelsubsegmentgroup) | Müşteri alt bölümleri | 4 |
| [`smmSalesUnit`](#smmsalesunit) | Satış birimleri | 6 |
| [`smmSalesUnitMembers`](#smmsalesunitmembers) | Satış biriminin üyeleri | 6 |
| [`smmBusRelSalesDistrictGroup`](#smmbusrelsalesdistrictgroup) | Satış bölgeleri | 4 |
| [`smmSourceTypeTable`](#smmsourcetypetable) | Aday kaynak türleri | 5 |
| [`smmEncyclopediaItems`](#smmencyclopediaitems) | Bilgi bankası maddeleri | 8 |
| [`smmParametersTable`](#smmparameterstable) | Satış ve pazarlama parametreleri | 18 |
| [`ContactPerson`](#contactperson) | İlgili kişiler | 10 |
| [`smmActivities`](#smmactivities) | Aktiviteler (randevu, görev, görüşme) | 3 |

## smmLeadTable

Aday müşteriler

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ClosedByWorker` | bigint |  | Kapatan çalışan |
| `DateClose` | datetime |  | Kapanış tarihi |
| `DateOpen` | datetime |  | Açılış tarihi |
| `DaysToClose` | int |  | Kapanmasına kalan gün |
| `LeadDescription` | nvarchar |  | Aday müşteri açıklaması |
| `LeadId` | nvarchar |  | Aday müşteri numarası |
| `OpenedByWorker` | bigint |  | Açan çalışan |
| `OwnerWorker` | bigint |  | Sorumlu çalışan |
| `Party` | bigint |  | Taraf (kişi veya kuruluş kaydı) |
| `Priority` | nvarchar |  | Öncelik |
| `ProcessName` | nvarchar |  | Süreç adı |
| `Rating` | nvarchar |  | Derecelendirme |
| `ReasonId` | nvarchar |  | Neden kodu |
| `SalesUnitId` | nvarchar |  | Satış birimi kodu |
| `SourceDescription` | nvarchar |  | Kaynak açıklaması |
| `SourceRefRecId` | bigint |  | Kaynak kaydın RecId değeri |
| `SourceRefTableId` | int |  | Kaynak tablonun numarası |
| `SourceTypeId` | nvarchar |  | Kaynak türü |
| `Status` | int |  | Durum |
| `Subject` | nvarchar |  | Konu |
| `TypeId` | nvarchar |  | Tür kodu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `Party` | [`DirPartyTable`](22-kurulus-adres.md#dirpartytable) | RecId ile eşleşir |
| `SalesUnitId` | [`smmSalesUnit`](#smmsalesunit) | SalesUnitId ile eşleşir |

## smmOpportunityTable

Satış fırsatları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `PrognosisId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ClosedByWorker` | bigint |  | Kapatan çalışan |
| `ClosedDate` | datetime |  | Kapanış tarihi |
| `DaysToClose` | int |  | Kapanmasına kalan gün |
| `EstimatedRevenue` | numeric |  | Tahmini gelir |
| `Memo` | nvarchar |  | Not alanı |
| `OpenedByWorker` | bigint |  | Açan çalışan |
| `OpenedDate` | datetime |  | Açıldığı tarih |
| `OpportunityId` | nvarchar |  | Fırsat numarası |
| `OwnerWorker` | bigint |  | Sorumlu çalışan |
| `Party` | bigint |  | Taraf (kişi veya kuruluş kaydı) |
| `ProbabilityId` | int |  | Olasılık |
| `ProcessName` | nvarchar |  | Süreç adı |
| `Reason` | nvarchar |  | Neden |
| `SalesUnitId` | nvarchar |  | Satış birimi kodu |
| `SourceDescription` | nvarchar |  | Kaynak açıklaması |
| `SourceRefRecId` | bigint |  | Kaynak kaydın RecId değeri |
| `SourceRefTableId` | int |  | Kaynak tablonun numarası |
| `SourceTypeId` | nvarchar |  | Kaynak türü |
| `Status` | int |  | Durum |
| `Subject` | nvarchar |  | Konu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `Party` | [`DirPartyTable`](22-kurulus-adres.md#dirpartytable) | RecId ile eşleşir |
| `SalesUnitId` | [`smmSalesUnit`](#smmsalesunit) | SalesUnitId ile eşleşir |

## smmBusRelTable

Potansiyel müşteriler

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `CompanyChain`, `OneTimeRelation`, `SalesDistrict`, `Segment`, `Subsegment`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Blocked` | int |  | Bloke durumu |
| `BusRelAccount` | nvarchar |  | İş ortağı hesabı |
| `BusRelTypeId` | nvarchar |  | İş ortağı türü |
| `CompanyIdSiret` | nvarchar |  | SIRET işyeri numarası (Fransa) |
| `CompanyNAFCode` | bigint |  | Faaliyet kodu, NAF (Fransa) |
| `CreditMax` | numeric |  | Kredi limiti |
| `CreditRating` | nvarchar |  | Kredi derecesi |
| `Currency` | nvarchar |  | Para birimi |
| `CustGroup` | nvarchar |  | Müşteri grubu |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DestinationCodeId` | nvarchar |  | Varış yeri kodu |
| `DirectMail` | int |  | Doğrudan posta |
| `DlvMode` | nvarchar |  | Teslim şekli |
| `DlvTerm` | nvarchar |  | Teslim koşulu |
| `FiscalCode` | nvarchar |  | Mali kod |
| `FreightZone` | nvarchar |  | Navlun bölgesi |
| `Imported` | int |  | İçe aktarıldı |
| `InclTax` | int |  | Vergi dahil |
| `LineOfBusinessId` | nvarchar |  | İş kolu |
| `MainContactWorker` | bigint |  | Ana ilgili çalışan |
| `MandatoryCreditLimit` | int |  | Kredi limiti zorunlu mu? |
| `MCRPackedExtensions` | varbinary |  | Çağrı merkezi ek alanları (paketlenmiş) |
| `Memo` | nvarchar |  | Not alanı |
| `OpenFromTime` | int |  | Açılış saati |
| `OpenToTime` | int |  | Kapanış saati |
| `Party` | bigint |  | Taraf (kişi veya kuruluş kaydı) |
| `SalesCalendarId` | nvarchar |  | Satış takvimi |
| `Status` | nvarchar |  | Durum |
| `TaxGroup` | nvarchar |  | Vergi grubu |
| `VendGroup` | nvarchar |  | Satıcı grubu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `Currency` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `CustGroup` | [`CustGroup`](04-musteri.md#custgroup) | CustGroup ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `DlvMode` | [`DlvMode`](09-satis.md#dlvmode) | Code ile eşleşir |
| `DlvTerm` | [`DlvTerm`](09-satis.md#dlvterm) | Code ile eşleşir |
| `Party` | [`DirPartyTable`](22-kurulus-adres.md#dirpartytable) | RecId ile eşleşir |
| `SalesCalendarId` | [`WorkCalendarTable`](16-uretim.md#workcalendartable) | CalendarId ile eşleşir |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `VendGroup` | [`VendGroup`](05-satici.md#vendgroup) | VendGroup ile eşleşir |

## smmCampaignTable

Kampanyalar

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `Answered`, `CampaignAttention`, `CampaignBusRelWithoutContacts`, `CampaignClosed`, `CampaignComment`, `CampaignDate`, `CampaignEndDate`, `CampaignFollowUpActivity`, `CampaignFollowUpDate`, `CampaignName`, `CampaignOverruleDM`, `CampaignParentId`, `CampaignProjectJournalType`, `CampaignReasonId`, `CampaignRespWorker`, `CampaignTarget`, `CampaignTargetGroup`, `EmailBroadcastName`, `EmailBroadcastSubject`, `EmailBroadcastText`, `KMCollectionId`, `Mask`, `MCRSourceID`, `ProjFatherId`, `ProjJournalNameId`, `TAMPromotionID`, `TMCallListID`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ProjId` | nvarchar |  | Proje |
| `CampaignGroupId` | nvarchar |  | Kampanya grubu |
| `CampaignId` | nvarchar |  | Kampanya |
| `CampaignStatus` | int |  | Kampanya durumu |
| `CampaignTargetId` | nvarchar |  | Kampanya hedefi |
| `CampaignTypeId` | nvarchar |  | Kampanya türü |
| `Description` | nvarchar |  | Açıklama |
| `ProcessName` | nvarchar |  | Süreç adı |
| `Worker` | bigint |  | Çalışan |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | ProjId ile eşleşir |

## smmCampaignGroup

Kampanya grupları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `CampaignGroupDescription`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CampaignGroupId` | nvarchar |  | Kampanya grubu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## smmBusRelSegmentGroup

Müşteri bölümleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `SegmentId` | nvarchar |  | Bölüm (segment) |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## smmBusRelSubSegmentGroup

Müşteri alt bölümleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `SubSegmentDescription`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SegmentId` | nvarchar |  | Bölüm (segment) |
| `SubsegmentId` | nvarchar |  | Alt bölüm (alt segment) |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## smmSalesUnit

Satış birimleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `SalesUnitManagerId`, `UnitType`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SalesUnitId` | nvarchar |  | Satış birimi kodu |
| `Active` | int |  | Etkin |
| `Description` | nvarchar |  | Açıklama |
| `ParentId` | nvarchar |  | Üst kayıt kodu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## smmSalesUnitMembers

Satış biriminin üyeleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `MemberId`, `SalesManager`, `SalesManagerWorker`, `SalesPersonWorker`, `SortField`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Identification` | nvarchar |  | Kimlik bilgisi |
| `ParentId` | nvarchar |  | Üst kayıt kodu |
| `Relation` | int |  | İlişki |
| `SalesUnitId` | nvarchar |  | Satış birimi kodu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SalesUnitId` | [`smmSalesUnit`](#smmsalesunit) | SalesUnitId ile eşleşir |

## smmBusRelSalesDistrictGroup

Satış bölgeleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `SalesDistrictId` | nvarchar |  | Satış bölgesi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## smmSourceTypeTable

Aday kaynak türleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `AllowFreeformText`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `Type` | int |  | Tür |
| `TypeId` | nvarchar |  | Tür kodu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## smmEncyclopediaItems

Bilgi bankası maddeleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ItemDocument`, `ItemURL`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemId` | nvarchar |  | Stok kodu |
| `ItemName` | nvarchar |  | Stok adı |
| `Memo` | nvarchar |  | Not alanı |
| `ParentId` | nvarchar |  | Üst kayıt kodu |
| `Subject` | nvarchar |  | Konu |
| `Type` | int |  | Tür |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## smmParametersTable

Satış ve pazarlama parametreleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `DocuTypeIdForInEMail`, `CampaignTargetActivityPhase`, `CampaignTargetActivityType`, `AutoCreateBusinessRelation`, `AutoCreateCustomer`, `AutoCreateOpportunity`, `BusRelOpenCustForm`, `BusRelStatus`, `CallBackCreateActivity`, `CampaignActivityCategory`, `CampaignActivityPhaseId`, `CampaignActivityPurpose`, `CampaignActivityTypeId`, `CampaignCreateActivity`, `CampaignNumOfDaysExpiryDate`, `CampaignTargetActivityCategory`, `CampaignTargetActivityPurpose`, `CampaignTargetsCreateActivity`, `CreateOpportunityForProjectQuotation`, `CreateOpportunityForSalesQuotation`, `DefaultUserId`, `DocuAgeLimitForDisplay`, `DocuTypeIdForFiles`, `DocuTypeIdForOutEMail`, `EmailMemberCopyType`, `FollowupCreateActivity`, `LogActivities`, `LogBusRel`, `LogCampaignTable`, `LogCaseDetail`, `LogContactPerson`, `LogCustTable`, `LogCustTrans`, `LogDelete`, `LogDocuRef`, `LogInsert`, `LogLeadTable`, `LogMailings`, `LogOpportunity`, `LogQuotationTable`, `LogSalesTable`, `LogTMCallListTable`, `LogUpdate`, `LogVendTable`, `LogVendTrans`, `MailingfileDirectory`, `MCRCatalogReqActivityCategory`, `MCRCatalogReqActivityCreate`, `MCRCatalogReqActivityPhase`, `MCRCatalogReqActivityPurpose`, `MCRCatalogReqActivityType`, `MCRCatalogSentActivityCategory`, `MCRCatalogSentActivityCreate`, `MCRCatalogSentActivityPhase`, `MCRCatalogSentActivityPurpose`, `MCRCatalogSentActivityType`, `NumOfCampaignDaysFollowUpDate`, `PhoneInboundActivityType`, `PhoneOutboundActivityType`, `PhoneOutboundStandardPrefix`, `QuotationActivityCategory`, `QuotationActivityPhaseId`, `QuotationActivityPurpose`, `QuotationActivityTypeId`, `QuotationCreateActivity`, `RunBaseBatchCreateActivity`, `TelemarkeringTargetActivityPhase`, `TelemarketingActivityPurpose`, `TelemarketingTargetActivityCategory`, `TelemarketingTargetActivityType`, `TelemarketingTargetsCreateActivity`, `TMCallBackActivityCategory`, `TMCallBackActivityPhase`, `TMCallBackActivityPurpose`, `TMCallbackActivityType`, `TMFollowUpActivityCategory`, `TMFollowUpActivityPhase`, `TMFollowUpActivityPurpose`, `TMFollowUpActivityType`, `TransLogInterval`, `UpdateOpportunityForProjectQuotation`, `UpdateOpportunityForSalesQuotation`, `WebSiteURL`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BusRelTypeId` | nvarchar |  | İş ortağı türü |
| `CampaignGroupId` | nvarchar |  | Kampanya grubu |
| `CampaignStatus` | int |  | Kampanya durumu |
| `CampaignTargetId` | nvarchar |  | Kampanya hedefi |
| `CampaignTypeId` | nvarchar |  | Kampanya türü |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `CustGroup` | nvarchar |  | Müşteri grubu |
| `key` | int |  | Anahtar |
| `LanguageId` | nvarchar |  | Dil kodu |
| `OpenFromTime` | int |  | Açılış saati |
| `OpenToTime` | int |  | Kapanış saati |
| `PeriodFrom` | datetime |  | Dönem başı |
| `PeriodId` | nvarchar |  | Dönem kimliği |
| `PeriodTo` | datetime |  | Dönem sonu |
| `ProjGroupId` | nvarchar |  | Proje grubu |
| `VendGroupId` | nvarchar |  | Satıcı grubu kodu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `CustGroup` | [`CustGroup`](04-musteri.md#custgroup) | CustGroup ile eşleşir |
| `ProjGroupId` | [`ProjGroup`](18-proje.md#projgroup) | ProjGroupId ile eşleşir |
| `VendGroupId` | [`VendGroup`](05-satici.md#vendgroup) | VendGroup ile eşleşir |

## ContactPerson

İlgili kişiler

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `AssistantName`, `AssistantPhone`, `ComputerNetworkName`, `ContactForParty`, `ContactPersonParentId`, `GovernmentIDNumber`, `Inactive`, `LastEditAxDateTime`, `OfficeLocation`, `OrganizationalIDNumber`, `Profession`, `Sensitivity`, `Spouse`, `Title`, `WebRequestAccess`, `DocuGreeting2`, `DocuIntro2`, `BillingInformation`, `Character`, `Decision`, `DocuGreeting1`, `DocuIntro1`, `Loyalty`, `MainResponsibleWorker`, `MCRIsDefaultContact`, `OutlookCategories`, `TimeAvailableFrom`, `TimeAvailableTo`, `VendRole`, `VIP`, `Function`, `VendorPortalAccessAllowed`, `IsContactPersonExternallyMaintained`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ContactPersonId` | nvarchar |  | İlgili kişi kodu |
| `Department` | nvarchar |  | Departman |
| `DirectMail` | int |  | Doğrudan posta |
| `Imported` | int |  | İçe aktarıldı |
| `Memo` | nvarchar |  | Not alanı |
| `Mileage` | nvarchar |  | Kilometre |
| `Party` | bigint |  | Taraf (kişi veya kuruluş kaydı) |
| `CustAccount` | nvarchar |  | Müşteri hesabı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `Party` | [`DirPartyTable`](22-kurulus-adres.md#dirpartytable) | RecId ile eşleşir |
| `CustAccount` | [`CustTable`](04-musteri.md#custtable) | AccountNum ile eşleşir |

## smmActivities

Aktiviteler (randevu, görev, görüşme)

> Bu tablo kaynakta bulunmadı; yalnızca yaygın bilinen alanları yazıldı.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ActivityNumber` | nvarchar |  | Aktivite numarası * |
| `Purpose` | nvarchar |  | Aktivitenin konusu * |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

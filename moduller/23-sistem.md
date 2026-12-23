# Sistem, Yetki ve İş Akışı Modülü

[← Ana sayfa](../README.md) · 26 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`SysUserInfo`](#sysuserinfo) | Kullanıcı ayarları | 5 |
| [`DirPersonUser`](#dirpersonuser) | Kullanıcının bağlı olduğu kişi | 4 |
| [`UserGroupInfo`](#usergroupinfo) | Kullanıcı grupları | 3 |
| [`UserGroupList`](#usergrouplist) | Kullanıcı grubunun üyeleri | 3 |
| [`NumberSequenceTable`](#numbersequencetable) | Numara serileri | 13 |
| [`NumberSequenceReference`](#numbersequencereference) | Numara serisinin kullanıldığı alanlar | 3 |
| [`NumberSequenceScope`](#numbersequencescope) | Numara serisinin kapsamı | 6 |
| [`NumberSequenceList`](#numbersequencelist) | Numara serisinde bekleyen numaralar | 8 |
| [`BatchJob`](#batchjob) | Toplu işler | 14 |
| [`Batch`](#batch) | Toplu iş görevleri | 16 |
| [`BatchJobHistory`](#batchjobhistory) | Toplu iş geçmişi | 12 |
| [`BatchGroup`](#batchgroup) | Toplu iş grupları | 4 |
| [`SysDataBaseLog`](#sysdatabaselog) | Veritabanı değişiklik günlüğü | 10 |
| [`SysUserLog`](#sysuserlog) | Kullanıcı oturum günlüğü | 4 |
| [`WorkflowTable`](#workflowtable) | İş akışı tanımları | 7 |
| [`WorkflowTrackingStatusTable`](#workflowtrackingstatustable) | İş akışı durumları | 14 |
| [`WorkflowTrackingTable`](#workflowtrackingtable) | İş akışı izleme kayıtları | 6 |
| [`WorkflowWorkItemTable`](#workflowworkitemtable) | Onay bekleyen iş öğeleri | 18 |
| [`SysPolicy`](#syspolicy) | İlkeler | 4 |
| [`SysPolicyRule`](#syspolicyrule) | İlke kuralları | 4 |
| [`SystemParameters`](#systemparameters) | Sistem parametreleri | 2 |
| [`SysEmailTable`](#sysemailtable) | E-posta şablonları | 5 |
| [`UserInfo`](#userinfo) | Kullanıcılar | 5 |
| [`SecurityRole`](#securityrole) | Güvenlik rolleri | 3 |
| [`SecurityUserRole`](#securityuserrole) | Kullanıcının rolleri | 3 |
| [`SqlDictionary`](#sqldictionary) | Uygulama adları ile SQL adlarının sözlüğü | 5 |

## SysUserInfo

Kullanıcı ayarları

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `compilerTarget`, `DefaultCountryRegion`, `docuHandlingActive`, `docuToolbarButtonActive`, `EventEmailAlertsWhen`, `EventPollFrequency`, `EventPopUpDisplayWhen`, `EventPopUpLinkDestination`, `EventPopUps`, `EventWorkflowShowPopup`, `EventWorkflowTasksInClient`, `EventWorkflowTasksInEmail`, `HelpMarkEmptyLinks`, `HelpTheme`, `SqmEnabled`, `SqmUserGuid`, `WorkflowLineItemNotificationFormat`, `Theme`, `StartPage`, `defaultExcelExportSite`, `defaultExcelExportPath`, `Mailer`, `AutomaticUrlUpdate`, `EnhancedTabSequence`, `TooltipOnFocus`, `EventWorkflowTasksInActionCenter`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Email` | nvarchar |  | E-posta |
| `Id` | nvarchar |  | Kimlik |
| `Language` | nvarchar |  | Dil |
| `Density` | int |  | Yoğunluk |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## DirPersonUser

Kullanıcının bağlı olduğu kişi

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `PersonParty`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `User` | nvarchar |  | Kullanıcı |
| `ValidFrom` | datetime |  | Geçerlilik başlangıcı |
| `ValidTo` | datetime |  | Geçerlilik sonu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## UserGroupInfo

Kullanıcı grupları

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `id` | nvarchar |  | Kimlik |
| `name` | nvarchar |  | Ad |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## UserGroupList

Kullanıcı grubunun üyeleri

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `groupId` | nvarchar |  | Grup kodu |
| `userId` | nvarchar |  | Kullanıcı kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `groupId` | [`UserGroupInfo`](#usergroupinfo) | Id ile eşleşir |

## NumberSequenceTable

Numara serileri

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `AllowChangeDown`, `AllowChangeUp`, `CleanAtAccess`, `CleanInterval`, `FetchAhead`, `FetchAheadQty`, `InUse`, `LatestCleanDateTime`, `NoIncrement`, `SkipReferenceCheckOnDelete`, `DefaultRangeSizePerDeployment`, `SkipUpdateOnDeployment`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AnnotatedFormat` | nvarchar |  | Numara biçimi |
| `Blocked` | int |  | Bloke durumu |
| `Continuous` | int |  | Boşluksuz mu? |
| `Cyclic` | int |  | Başa döner mi? |
| `Format` | nvarchar |  | Biçim |
| `Highest` | int |  | En büyük numara |
| `Lowest` | int |  | En küçük numara |
| `Manual` | int |  | Elle |
| `NextRec` | int |  | Sonraki numara |
| `NumberSequence` | nvarchar |  | Numara serisi kodu |
| `NumberSequenceScope` | bigint |  | Numara serisi kapsamı |
| `Txt` | nvarchar |  | Açıklama metni |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `NumberSequenceScope` | [`NumberSequenceScope`](#numbersequencescope) | RecId ile eşleşir |

## NumberSequenceReference

Numara serisinin kullanıldığı alanlar

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `AllowSameAs`, `NumberSequenceDatatype`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `NumberSequenceId` | bigint |  | Numara serisi kimliği |
| `NumberSequenceScope` | bigint |  | Numara serisi kapsamı |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `NumberSequenceScope` | [`NumberSequenceScope`](#numbersequencescope) | RecId ile eşleşir |

## NumberSequenceScope

Numara serisinin kapsamı

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `OperatingUnitType`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DataArea` | nvarchar |  | Şirket kodu |
| `FiscalCalendarPeriod` | bigint |  | Mali dönem |
| `LegalEntity` | bigint |  | Şirket (tüzel kişi) |
| `OperatingUnit` | bigint |  | İşletme birimi |
| `SHA256Hash` | nvarchar |  | Kaydı hızlı bulmak için SHA-256 özeti |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FiscalCalendarPeriod` | [`FiscalCalendarPeriod`](01-genel-muhasebe.md#fiscalcalendarperiod) | RecId ile eşleşir |

## NumberSequenceList

Numara serisinde bekleyen numaralar

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `NextRec` | int |  | Sonraki numara |
| `NumberSequenceId` | bigint |  | Numara serisi kimliği |
| `SessionId` | int |  | Oturum |
| `SessionLoginDateTime` | datetime |  | Oturum açma zamanı |
| `Status` | int |  | Durum |
| `TransId` | bigint |  | Hareket kimliği |
| `UserId` | nvarchar |  | Kullanıcı kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## BatchJob

Toplu işler

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `LogLevel`, `recurrenceData`, `RuntimeJob`, `Critical`, `MonitoringCategory`, `Managed`, `ActivePeriod`, `SchedulingPriorityIsOverridden`, `BatchGroup`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CanceledBy` | nvarchar |  | İptal eden |
| `Caption` | nvarchar |  | Başlık metni |
| `Company` | nvarchar |  | Şirket |
| `DataPartition` | nvarchar |  | Veri bölümü |
| `EndDateTime` | datetime |  | Bitiş tarihi ve saati |
| `Finishing` | int |  | Bitirme |
| `OrigStartDateTime` | datetime |  | İlk başlangıç zamanı |
| `StartDateTime` | datetime |  | Başlangıç tarihi ve saati |
| `Status` | int |  | Durum |
| `StartDate` | datetime |  | Başlangıç tarihi |
| `StartTime` | int |  | Başlama saati |
| `ExecutingBy` | nvarchar |  | Çalıştıran kullanıcı |
| `SchedulingPriority` | int |  | Çizelgeleme önceliği |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## Batch

Toplu iş görevleri

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `AutomaticTransaction`, `ConstraintType`, `ExceptionCode`, `IgnoreOnFail`, `Info`, `PrivateTask`, `retriesOnFailure`, `RunTimeTask`, `RunType`, `SessionIdx`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BatchJobId` | bigint |  | Toplu iş kimliği |
| `Caption` | nvarchar |  | Başlık metni |
| `ClassNumber` | int |  | Çalışan sınıf numarası |
| `Company` | nvarchar |  | Şirket |
| `DataPartition` | nvarchar |  | Veri bölümü |
| `EndDateTime` | datetime |  | Bitiş tarihi ve saati |
| `ExecutedBy` | nvarchar |  | Çalıştıran |
| `GroupId` | nvarchar |  | Grup kodu |
| `Parameters` | varbinary |  | Parametreler |
| `Priority` | int |  | Öncelik |
| `retryCount` | int |  | Deneme sayısı |
| `ServerId` | nvarchar |  | Sunucu |
| `SessionLoginDateTime` | datetime |  | Oturum açma zamanı |
| `StartDateTime` | datetime |  | Başlangıç tarihi ve saati |
| `Status` | int |  | Durum |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## BatchJobHistory

Toplu iş geçmişi

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `AlertsProcessed`, `BatchCreatedBy`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BatchJobId` | bigint |  | Toplu iş kimliği |
| `CanceledBy` | nvarchar |  | İptal eden |
| `Caption` | nvarchar |  | Başlık metni |
| `Company` | nvarchar |  | Şirket |
| `DataPartition` | nvarchar |  | Veri bölümü |
| `EndDateTime` | datetime |  | Bitiş tarihi ve saati |
| `Finishing` | int |  | Bitirme |
| `OrigStartDateTime` | datetime |  | İlk başlangıç zamanı |
| `StartDateTime` | datetime |  | Başlangıç tarihi ve saati |
| `Status` | int |  | Durum |
| `ExecutedBy` | nvarchar |  | Çalıştıran |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## BatchGroup

Toplu iş grupları

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `Group` | nvarchar |  | Grup |
| `SchedulingPriority` | int |  | Çizelgeleme önceliği |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## SysDataBaseLog

Veritabanı değişiklik günlüğü

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Data` | varbinary |  | Eski ve yeni değerler (paketlenmiş) |
| `Description` | nvarchar |  | Açıklama |
| `LogRecId` | bigint |  | Değişen kaydın numarası |
| `LogType` | int |  | Kayıt türü (ekleme, silme, güncelleme) |
| `table` | int |  | Değişen kaydın tablosu |
| `Username` | nvarchar |  | Kullanıcı adı |
| `NewData` | nvarchar |  | Yeni değerler (paketlenmiş) |
| `SequenceNumber` | bigint |  | Sıra numarası |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## SysUserLog

Kullanıcı oturum günlüğü

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `BuildNum`, `ClientType`, `Computername`, `LogoutDateTime`, `TerminatedOk`, `Alive`, `RolesWithAccessToSensitiveData`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SessionId` | int |  | Oturum |
| `Type` | int |  | Tür |
| `UserId` | nvarchar |  | Kullanıcı kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## WorkflowTable

İş akışı tanımları

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `AssociationType`, `CategoryName`, `DefaultConfiguration`, `DocumentTableName`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DataArea` | nvarchar |  | Şirket kodu |
| `Module` | int |  | Modül |
| `Name` | nvarchar |  | Ad |
| `SequenceNumber` | nvarchar |  | Sıra numarası |
| `TemplateName` | nvarchar |  | Şablon adı |
| `Type` | int |  | Tür |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## WorkflowTrackingStatusTable

İş akışı durumları

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `InstanceNumber`, `ConfigurationNumber`, `ConfigurationVersionId`, `Document`, `WorkflowVersionTable`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ConfigurationName` | nvarchar |  | İş akışı yapılandırması |
| `ContextCompanyId` | nvarchar |  | İş akışındaki kaydın şirketi |
| `ContextRecId` | bigint |  | İş akışındaki kayıt |
| `ContextTableId` | int |  | İş akışındaki kaydın tablosu |
| `CorrelationId` | uniqueidentifier |  | Bağıntı kimliği |
| `DocumentType` | nvarchar |  | Belge türü |
| `Originator` | nvarchar |  | Başlatan |
| `Owner` | nvarchar |  | Sahibi |
| `ParentCorrelationId` | uniqueidentifier |  | Üst bağıntı kimliği |
| `RootCorrelationId` | uniqueidentifier |  | Kök bağıntı kimliği |
| `SubWorkflowId` | uniqueidentifier |  | Alt iş akışı |
| `TrackingStatus` | int |  | İş akışı durumu |
| `WorkflowType` | int |  | İş akışı türü |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## WorkflowTrackingTable

İş akışı izleme kayıtları

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `TrackingContext`, `TrackingDateTimeTickCount`, `TrackingType`, `WorkflowElementTable`, `WorkflowParallelBranchTable`, `WorkflowStepTable`, `WorkflowSubWorkflow`, `WorkflowTrackingStatusTable`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ElementId` | uniqueidentifier |  | Öğe kimliği |
| `Name` | nvarchar |  | Ad |
| `StepId` | uniqueidentifier |  | Adım |
| `TrackingId` | uniqueidentifier |  | Kargo takip numarası |
| `User` | nvarchar |  | Kullanıcı |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## WorkflowWorkItemTable

Onay bekleyen iş öğeleri

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `CommentId`, `CompanyId`, `ConfigurationId`, `Context`, `DataSourceName`, `DocumentClassId`, `EscalationLevel`, `IsClaimed`, `IsRead`, `NotificationId`, `OriginalCorrelationId`, `Queue`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ActivityId` | uniqueidentifier |  | Aktivite kimliği |
| `CorrelationId` | uniqueidentifier |  | Bağıntı kimliği |
| `Description` | nvarchar |  | Açıklama |
| `DueDateTime` | datetime |  | Son tarih ve saat |
| `ElementId` | uniqueidentifier |  | Öğe kimliği |
| `Id` | uniqueidentifier |  | Kimlik |
| `MenuItemName` | nvarchar |  | Menü öğesi adı |
| `ParentCorrelationId` | uniqueidentifier |  | Üst bağıntı kimliği |
| `RefRecId` | bigint |  | Referans kaydın RecId değeri |
| `RefTableId` | int |  | Referans tablonun numarası |
| `RootCorrelationId` | uniqueidentifier |  | Kök bağıntı kimliği |
| `Status` | int |  | Durum |
| `StepId` | uniqueidentifier |  | Adım |
| `Subject` | nvarchar |  | Konu |
| `SubWorkflowId` | uniqueidentifier |  | Alt iş akışı |
| `Type` | int |  | Tür |
| `UserId` | nvarchar |  | Kullanıcı kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## SysPolicy

İlkeler

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `PolicyType`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `IsActive` | int |  | Etkin mi? |
| `Name` | nvarchar |  | Ad |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## SysPolicyRule

İlke kuralları

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `IsInherited`, `Policy`, `PolicyRuleType`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `InstanceRelationType` | bigint |  | Kaydın gerçek (alt) tablo numarası |
| `ValidFrom` | datetime |  | Geçerlilik başlangıcı |
| `ValidTo` | datetime |  | Geçerlilik sonu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## SystemParameters

Sistem parametreleri

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `SystemLanguageId`, `SystemLineNumberIncrement`, `ThaiSoftwareSeqNo`, `SystemLegalTermsURL`, `SystemPrivacyStatementURL`, `UseLegacyQueryRelations`, `ODataAllowNullForEnumKeyValue`, `ODataBuildMetadataCacheOnAosStartup`, `SystemCurrencyCode`, `SystemExchangeRateType`, `UseAdvCertificateStore`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Key` | int |  | Anahtar |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## SysEmailTable

E-posta şablonları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `BatchGroupId`, `EmailId`, `SenderAddr`, `SenderName`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DefaultLanguage` | nvarchar |  | Varsayılan dil |
| `Description` | nvarchar |  | Açıklama |
| `Priority` | int |  | Öncelik |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## UserInfo

Kullanıcılar

> Bu tablo kaynakta bulunmadı; yalnızca yaygın bilinen alanları yazıldı.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Id` | nvarchar |  | Kullanıcı kodu * |
| `Name` | nvarchar |  | Kullanıcı adı * |
| `NetworkAlias` | nvarchar |  | Oturum açma adresi * |
| `Enable` | int |  | Etkin * |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## SecurityRole

Güvenlik rolleri

> Bu tablo kaynakta bulunmadı; yalnızca yaygın bilinen alanları yazıldı.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Name` | nvarchar |  | Rol adı * |
| `AotName` | nvarchar |  | Rolün sistem adı * |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## SecurityUserRole

Kullanıcının rolleri

> Bu tablo kaynakta bulunmadı; yalnızca yaygın bilinen alanları yazıldı.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `User_` | nvarchar |  | Kullanıcı (UserInfo.Id) * |
| `SecurityRole` | bigint |  | Rol (SecurityRole.RecId) * |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## SqlDictionary

Uygulama adları ile SQL adlarının sözlüğü

> Bu tablo kaynakta bulunmadı; yalnızca yaygın bilinen alanları yazıldı.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TableId` | int |  | Tablo numarası * |
| `FieldId` | int |  | Alan numarası (0 ise tablonun kendisi) * |
| `Name` | nvarchar |  | Uygulamadaki ad * |
| `SqlName` | nvarchar |  | SQL adı * |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

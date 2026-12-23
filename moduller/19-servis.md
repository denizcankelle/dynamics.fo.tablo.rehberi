# Servis ve Varlık Bakımı Modülü

[← Ana sayfa](../README.md) · 10 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`SMAAgreementTable`](#smaagreementtable) | Servis sözleşmeleri | 12 |
| [`SMAAgreementLine`](#smaagreementline) | Servis sözleşmesinin satırları | 28 |
| [`SMAServiceOrderTable`](#smaserviceordertable) | Servis emirleri | 21 |
| [`SMAServiceOrderLine`](#smaserviceorderline) | Servis emri satırları | 36 |
| [`SMAServiceObjectTable`](#smaserviceobjecttable) | Servis nesneleri | 6 |
| [`SMAServiceTask`](#smaservicetask) | Servis görevleri | 4 |
| [`SMASubscriptionTable`](#smasubscriptiontable) | Servis abonelikleri | 10 |
| [`SMARepairLine`](#smarepairline) | Onarım satırları | 8 |
| [`SMAServiceBOMTable`](#smaservicebomtable) | Servis ürün ağaçları | 9 |
| [`SMAParameters`](#smaparameters) | Servis parametreleri | 5 |

## SMAAgreementTable

Servis sözleşmeleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `AgreementDescription`, `GroupBy`, `ServiceLevelAgreementId`, `WorkerServiceResponsible`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ActivityTypeId` | nvarchar |  | Aktivite türü |
| `AgreementGroupId` | nvarchar |  | Sözleşme grubu |
| `AgreementId` | nvarchar |  | Sözleşme kimliği |
| `ContactPersonId` | nvarchar |  | İlgili kişi kodu |
| `EndDate` | datetime |  | Bitiş tarihi |
| `ProjId` | nvarchar |  | Proje |
| `StartDate` | datetime |  | Başlangıç tarihi |
| `Suspended` | int |  | Askıya alındı |
| `TemplateGroupId` | nvarchar |  | Şablon grubu |
| `WorkerPreferredTechnician` | bigint |  | Tercih edilen teknisyen |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ContactPersonId` | [`ContactPerson`](11-crm.md#contactperson) | ContactPersonId ile eşleşir |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | ProjId ile eşleşir |

## SMAAgreementLine

Servis sözleşmesinin satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `IntervalId`, `ItemSetupType`, `ProjCurrencyId`, `TimeAgreementId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ActivityNumber` | nvarchar |  | Aktivite numarası |
| `AgreementId` | nvarchar |  | Sözleşme kimliği |
| `AgreementLineNum` | int |  | Sözleşme satır numarası |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `Description` | nvarchar |  | Açıklama |
| `DescriptionService` | nvarchar |  | Hizmet açıklaması |
| `EndDate` | datetime |  | Bitiş tarihi |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `ItemId` | nvarchar |  | Stok kodu |
| `ProjCategoryId` | nvarchar |  | Proje kategorisi |
| `ProjId` | nvarchar |  | Proje |
| `ProjLinePropertyId` | nvarchar |  | Proje satır özelliği |
| `ProjTaxGroupId` | nvarchar |  | Proje vergi grubu |
| `ProjTaxItemGroupId` | nvarchar |  | Proje stok vergi grubu |
| `ProjTransTxt` | nvarchar |  | Proje hareket metni |
| `Qty` | numeric |  | Miktar |
| `ServiceObjectId` | nvarchar |  | Servis nesnesi |
| `ServiceObjectRelationId` | nvarchar |  | Servis nesnesi ilişkisi |
| `ServiceTaskId` | nvarchar |  | Servis görevi |
| `ServiceTimeEndBefore` | int |  | En geç servis bitişi |
| `ServiceTimeStartAfter` | int |  | En erken servis başlangıcı |
| `StartDate` | datetime |  | Başlangıç tarihi |
| `Suspended` | int |  | Askıya alındı |
| `TransactionType` | int |  | İşlemin türü |
| `Unit` | nvarchar |  | Birim |
| `Worker` | bigint |  | Çalışan |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AgreementId` | [`SMAAgreementTable`](#smaagreementtable) | AgreementId ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `ProjCategoryId` | [`ProjCategory`](18-proje.md#projcategory) | CategoryId ile eşleşir |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | ProjId ile eşleşir |
| `ProjLinePropertyId` | [`ProjLineProperty`](18-proje.md#projlineproperty) | LinePropertyId ile eşleşir |
| `ProjTaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `ProjTaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |

## SMAServiceOrderTable

Servis emirleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `CalendarConflict`, `Compliance`, `IncomingWebOrder`, `ServiceAddressName`, `ServiceLevelAgreement`, `ServiceLevelAgreementStatus`, `ServicePostalAddress`, `SignOffDateTime`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ActivityNumber` | nvarchar |  | Aktivite numarası |
| `ActivityTypeId` | nvarchar |  | Aktivite türü |
| `AddressRefRecId` | bigint |  | Adresin kaynak kaydı |
| `AddressRefTableId` | int |  | Adresin kaynak tablosu |
| `AgreementId` | nvarchar |  | Sözleşme kimliği |
| `CertifiedPayroll` | int |  | Onaylı bordro gerekli |
| `ContactPersonId` | nvarchar |  | İlgili kişi kodu |
| `CustAccount` | nvarchar |  | Müşteri hesabı |
| `Description` | nvarchar |  | Açıklama |
| `Origin` | int |  | Kaynak |
| `Priority` | int |  | Öncelik |
| `Progress` | int |  | İlerleme durumu |
| `ProjId` | nvarchar |  | Proje |
| `ServiceDateTime` | datetime |  | Hizmet zamanı |
| `ServiceOrderId` | nvarchar |  | Servis emri |
| `SignOff` | int |  | İmza onayı |
| `StageId` | nvarchar |  | Aşama |
| `WorkerPreferredTechnician` | bigint |  | Tercih edilen teknisyen |
| `WorkerResponsible` | bigint |  | Sorumlu çalışan |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AgreementId` | [`SMAAgreementTable`](#smaagreementtable) | AgreementId ile eşleşir |
| `ContactPersonId` | [`ContactPerson`](11-crm.md#contactperson) | ContactPersonId ile eşleşir |
| `CustAccount` | [`CustTable`](04-musteri.md#custtable) | AccountNum ile eşleşir |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | ProjId ile eşleşir |

## SMAServiceOrderLine

Servis emri satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ProjCurrencyCode`, `DateCalculated`, `DateRangeFrom`, `DateRangeTo`, `IsSalesPriceModified`, `OffsetAccountTypeExpense`, `ProjTaxGroup`, `ProjTaxItemGroup`, `TaxGroupExpense`, `TaxItemGroupExpense`, `TimeSheetEndTime`, `TimeSheetStartTime`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ActivityId` | nvarchar |  | Aktivite kimliği |
| `ActivityNumber` | nvarchar |  | Aktivite numarası |
| `AgreementId` | nvarchar |  | Sözleşme kimliği |
| `AgreementLineNum` | int |  | Sözleşme satır numarası |
| `CurrencyIdCost` | nvarchar |  | Maliyet para birimi |
| `DateExecution` | datetime |  | Yapılma tarihi |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `Description` | nvarchar |  | Açıklama |
| `DescriptionService` | nvarchar |  | Hizmet açıklaması |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `InvoiceId` | nvarchar |  | Fatura numarası |
| `ItemId` | nvarchar |  | Stok kodu |
| `LedgerDimension` | bigint |  | Hesap ve boyut birleşimi (LedgerDimension) |
| `Origin` | int |  | Kaynak |
| `ProjCategoryId` | nvarchar |  | Proje kategorisi |
| `ProjCostPrice` | numeric |  | Proje birim maliyeti |
| `ProjId` | nvarchar |  | Proje |
| `ProjLinePropertyId` | nvarchar |  | Proje satır özelliği |
| `ProjSalesPrice` | numeric |  | Proje satış fiyatı |
| `ProjTransId` | nvarchar |  | Proje hareketi numarası |
| `ProjTransTxt` | nvarchar |  | Proje hareket metni |
| `Qty` | numeric |  | Miktar |
| `ServiceObjectId` | nvarchar |  | Servis nesnesi |
| `ServiceObjectRelationId` | nvarchar |  | Servis nesnesi ilişkisi |
| `ServiceOrderId` | nvarchar |  | Servis emri |
| `ServiceOrderLineNum` | numeric |  | Servis emri satır numarası |
| `ServiceOrderStatus` | int |  | Servis emri durumu |
| `ServiceTaskId` | nvarchar |  | Servis görevi |
| `ServiceTimeEndBefore` | int |  | En geç servis bitişi |
| `ServiceTimeStartAfter` | int |  | En erken servis başlangıcı |
| `SignOff` | int |  | İmza onayı |
| `TransactionType` | int |  | İşlemin türü |
| `Unit` | nvarchar |  | Birim |
| `Worker` | bigint |  | Çalışan |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AgreementId` | [`SMAAgreementTable`](#smaagreementtable) | AgreementId ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |
| `ProjCategoryId` | [`ProjCategory`](18-proje.md#projcategory) | CategoryId ile eşleşir |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | ProjId ile eşleşir |
| `ProjLinePropertyId` | [`ProjLineProperty`](18-proje.md#projlineproperty) | LinePropertyId ile eşleşir |

## SMAServiceObjectTable

Servis nesneleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ServiceObjectGroup`, `TemplateBOMId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `ItemId` | nvarchar |  | Stok kodu |
| `ServiceObjectId` | nvarchar |  | Servis nesnesi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |

## SMAServiceTask

Servis görevleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `ServiceTaskId` | nvarchar |  | Servis görevi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## SMASubscriptionTable

Servis abonelikleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `BasePrice`, `LatestEnddate`, `SubscriptionIndex`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Active` | int |  | Etkin |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `GroupId` | nvarchar |  | Grup kodu |
| `Name` | nvarchar |  | Ad |
| `ProjCategoryId` | nvarchar |  | Proje kategorisi |
| `ProjId` | nvarchar |  | Proje |
| `StartDate` | datetime |  | Başlangıç tarihi |
| `SubscriptionId` | nvarchar |  | Abonelik |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `ProjCategoryId` | [`ProjCategory`](18-proje.md#projcategory) | CategoryId ile eşleşir |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | ProjId ile eşleşir |

## SMARepairLine

Onarım satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ConditionId`, `DateTimeFinished`, `DiagnosisAreaId`, `DiagnosisCodeId`, `RepairLineId`, `RepairStageId`, `ResolutionId`, `SymptomAreaId`, `SymptomCodeId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `Name` | nvarchar |  | Ad |
| `ServiceObjectId` | nvarchar |  | Servis nesnesi |
| `ServiceObjectRelationId` | nvarchar |  | Servis nesnesi ilişkisi |
| `ServiceOrderId` | nvarchar |  | Servis emri |
| `Worker` | bigint |  | Çalışan |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## SMAServiceBOMTable

Servis ürün ağaçları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `BOMCopyRefId`, `BOMCopyRefParentLineId`, `BOMCopyRefType`, `BOMVersionDate`, `ObjectId`, `OrigLine`, `ServiceBOMId`, `ServiceBOMLineId`, `ServiceBOMParentLineId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BOMQty` | numeric |  | Ürün ağacındaki miktar |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `ItemId` | nvarchar |  | Stok kodu |
| `ItemType` | int |  | Stok türü |
| `LineNum` | numeric |  | Satır numarası |
| `ServiceObjectRelationId` | nvarchar |  | Servis nesnesi ilişkisi |
| `UnitID` | nvarchar |  | Birim kodu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |

## SMAParameters

Servis parametreleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ServiceOrderActivityType`, `AgreementDefaultActivityType`, `AllowIdenticalItemsAsObjects`, `DefaultProjGroupId`, `DispatchColorHigh`, `DispatchColorLow`, `DispatchColorNormal`, `DispatchDaysAfter`, `DispatchDaysBefore`, `ProjJournalExpense`, `ProjJournalFee`, `ProjJournalHour`, `ProjJournalMaterial`, `ReasonOnCancel`, `ReasonOnExceedTime`, `ServiceLineActivityStage`, `ServiceOrderActivityCategory`, `ServiceOrderActivityPurpose`, `ServiceOrderCreateActivity`, `UnattachedServiceOrder`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AgreementGroupId` | nvarchar |  | Sözleşme grubu |
| `CalendarId` | nvarchar |  | Takvim |
| `Key` | int |  | Anahtar |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CalendarId` | [`WorkCalendarTable`](16-uretim.md#workcalendartable) | CalendarId ile eşleşir |

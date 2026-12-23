# İnsan Kaynakları ve Masraf Modülü

[← Ana sayfa](../README.md) · 16 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`TrvExpTable`](#trvexptable) | Masraf raporu başlığı | 20 |
| [`TrvExpTrans`](#trvexptrans) | Masraf raporu satırları | 44 |
| [`TrvCostType`](#trvcosttype) | Masraf kategorileri | 7 |
| [`TrvPayMethod`](#trvpaymethod) | Masraf ödeme yöntemleri | 5 |
| [`TrvRequisitionTable`](#trvrequisitiontable) | Seyahat talepleri | 11 |
| [`TrvRequisitionLine`](#trvrequisitionline) | Seyahat talebinin satırları | 19 |
| [`TrvParameters`](#trvparameters) | Masraf yönetimi parametreleri | 5 |
| [`JmgStampJournalTable`](#jmgstampjournaltable) | Giriş çıkış kayıt günlüğü | 16 |
| [`JmgStampJournalTrans`](#jmgstampjournaltrans) | Giriş çıkış kayıtları | 25 |
| [`JmgEmployee`](#jmgemployee) | Zaman kaydı yapan çalışanlar | 11 |
| [`HcmWorker`](#hcmworker) | Çalışanlar | 3 |
| [`HcmEmployment`](#hcmemployment) | İstihdam kayıtları (şirket ve tarih) | 5 |
| [`HcmPosition`](#hcmposition) | Pozisyonlar | 2 |
| [`HcmPositionDetail`](#hcmpositiondetail) | Pozisyon ayrıntıları | 6 |
| [`HcmPositionWorkerAssignment`](#hcmpositionworkerassignment) | Çalışanın pozisyon ataması | 5 |
| [`HcmJob`](#hcmjob) | İş tanımları | 2 |

## TrvExpTable

Masraf raporu başlığı

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `AntiCorruptionApproverFlag`, `AntiCorruptionSubmitterFlag`, `PaymentVoucher`, `Txt1`, `Txt2`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ApprovalStatus` | int |  | Onay durumu |
| `CreatingWorker` | bigint |  | Oluşturan çalışan |
| `CustAccount` | nvarchar |  | Müşteri hesabı |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `Destination` | nvarchar |  | Varış yeri |
| `ExpNumber` | nvarchar |  | Masraf raporu numarası |
| `FinalApprover` | bigint |  | Son onaylayan |
| `LegalEntity` | bigint |  | Şirket (tüzel kişi) |
| `InterCompanyLE` | nvarchar |  | Karşı şirket (tüzel kişi) |
| `InvoiceId` | nvarchar |  | Fatura numarası |
| `PaymentDate` | datetime |  | Ödeme tarihi |
| `PreApprovalNumber` | nvarchar |  | Ön onay numarası |
| `PostedDate` | datetime |  | Kaydetme tarihi |
| `ReferenceDataAreaId` | nvarchar |  | Referans kaydın şirketi |
| `SourceDocumentHeader` | bigint |  | Kaynak belge |
| `SourceDocumentLine` | bigint |  | Kaynak belge satırı kaydı |
| `VendAccount` | nvarchar |  | Satıcı hesabı |
| `ProjId` | nvarchar |  | Proje |
| `ProjStatusId` | nvarchar |  | Proje aşaması kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CustAccount` | [`CustTable`](04-musteri.md#custtable) | AccountNum ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `SourceDocumentHeader` | [`SourceDocumentHeader`](01-genel-muhasebe.md#sourcedocumentheader) | RecId ile eşleşir |
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | RecId ile eşleşir |
| `VendAccount` | [`VendTable`](05-satici.md#vendtable) | AccountNum ile eşleşir |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | ProjId ile eşleşir |

## TrvExpTrans

Masraf raporu satırları

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `ExchangeCode`, `AccountingCurrencyOverBudgetAmount`, `AccountingCurrencyReconciledAmount`, `AdditionalInformation`, `AddressCity`, `AddressZipCode`, `BillIssuedTo`, `CashAdvanceRecId`, `CorrectedTaxAmount`, `CorrectedTaxAmountMST`, `CountryRegion`, `CreditCardTransactionCurrency`, `CreditCardTransactionCurrencyAmount`, `Deduktion`, `DeduktionBreakfest`, `DeduktionDinner`, `DeduktionLunch`, `EntertainmentLocation`, `IntercompanyBilled`, `InterCompanyCategory`, `IntercompanySalesCurrency`, `IntercompanySalesPrice`, `IntercompanyTransferCurrency`, `IntercompanyTransferPrice`, `InvoiceAmt`, `IsPreAuthorized`, `IsSplit`, `KMOwnCar`, `KMPrice`, `MappedToRequisitionLine`, `MileageFromAddress`, `MileageToAddress`, `NetTransactionAmount`, `NotApprovedDate`, `NumberOfPassengers`, `OriginalReceiptsRecvd`, `OriginalSourceDocumentLine`, `PBS_Statement`, `PBSRecId`, `PostingErrors`, `ReceiptRequired`, `ReceiptsAttached`, `ReimburseAmt`, `SubCategoryRecId`, `TicketClass`, `TicketNumber`, `TicketUsed`, `TransactionText`, `TransRowNum`, `TrvExpTable`, `VehicleType`, `Mobile_Statement`, `AddressState`, `LineLevelPosting`, `PostAccount`, `PostAccountType`, `SplitLineType`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ExpTransNumber` | nvarchar |  | Masraf satırı numarası |
| `AmountCurr` | numeric |  | Masraf tutarı (işlem para birimi) |
| `AmountMST` | numeric |  | Şirket para birimiyle tutar |
| `ApplyAction` | int |  | Uygulanacak işlem |
| `ApprovalStatus` | int |  | Onay durumu |
| `ApprovedDate` | datetime |  | Onaylanma tarihi |
| `BusinessPurpose` | nvarchar |  | İş amacı |
| `City` | nvarchar |  | Şehir |
| `CostOwner` | int |  | Maliyetin sahibi |
| `CostType` | nvarchar |  | Maliyet türü |
| `CreatingWorker` | bigint |  | Oluşturan çalışan |
| `DateFrom` | datetime |  | Başlangıç (masraf) |
| `DateTo` | datetime |  | Bitiş (masraf) |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `Description` | nvarchar |  | Açıklama |
| `ExchangeRate` | numeric |  | Döviz kuru değeri |
| `ExpNumber` | nvarchar |  | Masraf raporu numarası |
| `ExpType` | int |  | Masraf türü |
| `InterCompanyLE` | nvarchar |  | Karşı şirket (tüzel kişi) |
| `IsBudgetCheckPending` | int |  | Bütçe denetimi bekliyor mu? |
| `LegalEntity` | bigint |  | Şirket (tüzel kişi) |
| `LineNumber` | numeric |  | Satır no |
| `LineType` | int |  | Satır türü |
| `Location` | nvarchar |  | Konum |
| `MerchantId` | nvarchar |  | Satıcı işyeri |
| `ParentRecId` | bigint |  | Üst kayıt |
| `PayMethod` | nvarchar |  | Masraf ödeme yöntemi |
| `ProjActivityNumber` | nvarchar |  | Proje aktivitesi |
| `ProjId` | nvarchar |  | Proje |
| `ProjPolicyStatus` | int |  | Proje ilke durumu |
| `ProjPolicyText` | nvarchar |  | Proje ilke metni |
| `ProjStatusId` | nvarchar |  | Proje aşaması kodu |
| `Reason` | nvarchar |  | Neden |
| `ReceiptNumber` | nvarchar |  | Fiş veya makbuz numarası |
| `ReferenceDataAreaId` | nvarchar |  | Referans kaydın şirketi |
| `SourceDocumentLine` | bigint |  | Kaynak belge satırı kaydı |
| `TaxGroup` | nvarchar |  | Vergi grubu |
| `TaxIncluded` | int |  | Fiyata vergi dahil |
| `TaxItemGroup` | nvarchar |  | Stok vergi grubu |
| `TransDate` | datetime |  | Hareket tarihi |
| `TrvLocations` | bigint |  | Seyahat yeri |
| `Voucher` | nvarchar |  | Fiş numarası |
| `ProjTransId` | nvarchar |  | Proje hareketi numarası |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | ProjId ile eşleşir |
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | RecId ile eşleşir |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |

## TrvCostType

Masraf kategorileri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `CostTxt`, `IsCommon`, `IsGovernment`, `isImportOnly`, `IsInactive`, `IsItemizationMandatory`, `StdPaiMethod`, `TaxItemGroupIfBilledToEmployee`, `TrvCostTypeStatisticsId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccountType` | int |  | Hesap türü |
| `CostType` | nvarchar |  | Maliyet türü |
| `ExpType` | int |  | Masraf türü |
| `LedgerDimension` | bigint |  | Hesap ve boyut birleşimi (LedgerDimension) |
| `TaxItemGroup` | nvarchar |  | Stok vergi grubu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |

## TrvPayMethod

Masraf ödeme yöntemleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `AutomaticPayment`, `PayedByTxt`, `PostMethod`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CostOwner` | int |  | Maliyetin sahibi |
| `OffsetLedgerDimension` | bigint |  | Karşı hesap ve boyut birleşimi |
| `PayMethod` | nvarchar |  | Masraf ödeme yöntemi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `OffsetLedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |

## TrvRequisitionTable

Seyahat talepleri

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `RequisitionDate`, `RequisitionNumber`, `TravelPurpose`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ApprovalStatus` | int |  | Onay durumu |
| `CreatingWorker` | bigint |  | Oluşturan çalışan |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `Description` | nvarchar |  | Açıklama |
| `Destination` | nvarchar |  | Varış yeri |
| `LegalEntity` | bigint |  | Şirket (tüzel kişi) |
| `ReconciliationStatus` | int |  | Mutabakat durumu |
| `ReferenceDataAreaId` | nvarchar |  | Referans kaydın şirketi |
| `SourceDocumentHeader` | bigint |  | Kaynak belge |
| `SourceDocumentLine` | bigint |  | Kaynak belge satırı kaydı |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `SourceDocumentHeader` | [`SourceDocumentHeader`](01-genel-muhasebe.md#sourcedocumentheader) | RecId ile eşleşir |
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | RecId ile eşleşir |

## TrvRequisitionLine

Seyahat talebinin satırları

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `AirlineServiceClass`, `CarRentalVehicleClass`, `EstimatedDate`, `Merchant`, `MileageRate`, `PerdiemDateFrom`, `PerdiemDateTo`, `ProjTable`, `TrvRequisitionTable`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccountingCurrencyAmount` | numeric |  | Şirket para birimiyle tutar |
| `Category` | nvarchar |  | Kategori |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `ExchangeRate` | numeric |  | Döviz kuru değeri |
| `ExpType` | int |  | Masraf türü |
| `IsBudgetCheckPending` | int |  | Bütçe denetimi bekliyor mu? |
| `LegalEntity` | bigint |  | Şirket (tüzel kişi) |
| `Mileage` | numeric |  | Kilometre |
| `ProjActivityNumber` | nvarchar |  | Proje aktivitesi |
| `ProjLinePropertyId` | nvarchar |  | Proje satır özelliği |
| `ReconciliationStatus` | int |  | Mutabakat durumu |
| `ReferenceDataAreaId` | nvarchar |  | Referans kaydın şirketi |
| `SourceDocumentLine` | bigint |  | Kaynak belge satırı kaydı |
| `TransactionCurrencyAmount` | numeric |  | İşlem para birimiyle tutarı |
| `TransactionCurrencyCode` | nvarchar |  | İşlem para birimi kodu |
| `TrvLocations` | bigint |  | Seyahat yeri |
| `ProjPolicyStatus` | int |  | Proje ilke durumu |
| `ProjPolicyText` | nvarchar |  | Proje ilke metni |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `ProjLinePropertyId` | [`ProjLineProperty`](18-proje.md#projlineproperty) | LinePropertyId ile eşleşir |
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | RecId ile eşleşir |
| `TransactionCurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |

## TrvParameters

Masraf yönetimi parametreleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `AllowEditCreditCardExchRate`, `AllowEditDistributions`, `ConvertPBSExchToInternal`, `DeductBreakf`, `DeductDinner`, `DeductLunch`, `DisplayEntireExpenseOnDrillBack`, `EnableTaxRecovery`, `GlWorkSheet`, `HotelReductionDef`, `IncludeOverviewInCoverPage`, `IncludeUserIDInBarcode`, `IsAllowApproveExpenseOnBudgetFail`, `IsAllowSubmitExpenseOnBudgetFail`, `IsAllowSubmitRequisitionOnBudgetFail`, `IsAllowUpdateAccountingDate`, `IsReleaseEncumbrancesOnCloseRequisition`, `IsTravelRequisitionMandatoryForExpense`, `KmPrice`, `MealReductionDef`, `MinHours`, `OtherReductionDef`, `PerDiemCalculation`, `PerDiemRounding`, `PersonalPaidBy`, `PostImmediately`, `UseInterCompanyExpense`, `ValidateTravelPurpose`, `WhenToEvaluatePolicy`, `MealReductionType`, `UseAntiCorruption`, `ApproverHierarchyDisplay`, `AllowGroupingForPostTransactions`, `AllowCreditCardNumberEntry`, `ValidateRequisitionPurpose`, `IsAllowEditProjectId`, `ReceiptOCRURL`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `KeyId` | int |  | Anahtar kodu |
| `TaxIncluded` | int |  | Fiyata vergi dahil |
| `BarCodeSetupId` | nvarchar |  | Barkod ayarı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## JmgStampJournalTable

Giriş çıkış kayıt günlüğü

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ApprovedByWorker`, `CalculatedByWorker`, `ContainsError`, `DropClockInCorrection`, `DropClockOutCorrection`, `nonPaidBreakSeconds`, `NormFlexSec`, `NormSec`, `paidBreakSeconds`, `PayAbsenceSeconds`, `PayEnd`, `PayEndDate`, `PayFlexAddSeconds`, `PayFlexBalanceSeconds`, `PayFlexCorrectionSeconds`, `PayFlexSubSeconds`, `PayIllegalAbsenceSeconds`, `PayLegalAbsenceSeconds`, `PayOverTimeSeconds`, `PaySeconds`, `PayStart`, `PayStartDate`, `ProfileEnd`, `ProfileEndDate`, `ProfileManual`, `ProfileSeconds`, `ProfileStart`, `ProfileStartDate`, `TransferredByWorker`, `WorkEnd`, `WorkEndDate`, `WorkSeconds`, `WorkSecondsNotAllocated`, `WorkStart`, `WorkStartDate`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Approved` | int |  | Onaylandı |
| `ApproveGroupId` | nvarchar |  | Onay grubu |
| `Calculated` | int |  | Hesaplandı |
| `CalculateGroupId` | nvarchar |  | Maliyet hesaplama grubu |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `FlexProfile` | int |  | Esnek vergi profili |
| `Locked` | int |  | Kilitli |
| `Log` | nvarchar |  | Günlük kaydı |
| `PayAgreement` | nvarchar |  | Ödeme anlaşması |
| `Profile` | nvarchar |  | Profil |
| `ProfileDate` | datetime |  | Profil tarihi |
| `Transferred` | int |  | Aktarıldı |
| `Worker` | bigint |  | Çalışan |
| `WorkflowStatus` | int |  | İş akışının durumu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |

## JmgStampJournalTrans

Giriş çıkış kayıtları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `AbsencePayQty`, `ActOprID`, `BreakSeconds`, `BreakTolerance`, `CorrStartDate`, `CorrStartTime`, `CorrStopDate`, `CorrStopTime`, `doProdUpdate`, `ErrorSpecification`, `IsGeneratedByCalculation`, `JobIDAbs`, `JobRef`, `JobRefType`, `JourRegType`, `OnCallActivity`, `OriginalTransaction`, `PdsCWQtyStartup`, `PdsCWSysQtyError`, `PdsCWSysQtyGood`, `PdsCWSysQtyStartup`, `PieceRatePayCostTypeMin`, `PieceRatePayMinRate`, `PieceRatePayRate`, `ProjCategory`, `ProjEmplTransId`, `QtyStartup`, `RouteJobType`, `Seconds`, `SecondsOnReg`, `SecondsOnTrans`, `StampType`, `StampTypeSpec`, `StopDate`, `StopTime`, `SysErrorSpecification`, `SysQtyError`, `SysQtyGood`, `SysQtyStartup`, `TermRegStartRecID`, `TermRegStopRecID`, `TermStart`, `TermStop`, `WorkerPilot`, `WrkCtrIdPilot`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Active` | int |  | Etkin |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `ErrorCause` | int |  | Hata nedeni |
| `JobFinished` | int |  | İş bitti |
| `JobId` | nvarchar |  | İş numarası |
| `JobPayType` | int |  | İş ödeme türü |
| `JobType` | int |  | İş türü |
| `Log` | nvarchar |  | Günlük kaydı |
| `Module` | int |  | Modül |
| `OprNum` | int |  | Operasyon numarası |
| `PdsCWQtyError` | numeric |  | Hatalı miktar (değişken ağırlık) |
| `PdsCWQtyGood` | numeric |  | Sağlam miktar (değişken ağırlık) |
| `ProfileDate` | datetime |  | Profil tarihi |
| `QtyError` | numeric |  | Hatalı miktar |
| `QtyGood` | numeric |  | Sağlam miktar |
| `StartDate` | datetime |  | Başlangıç tarihi |
| `StartTime` | int |  | Başlama saati |
| `TransId` | nvarchar |  | Hareket kimliği |
| `TransRecId` | bigint |  | Hareketin kaydı |
| `TransTableId` | int |  | Hareketin tablosu |
| `Worker` | bigint |  | Çalışan |
| `WorkflowStatus` | int |  | İş akışının durumu |
| `WrkCtrId` | nvarchar |  | Kaynak (makine veya işçilik) |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `WrkCtrId` | [`WrkCtrTable`](16-uretim.md#wrkctrtable) | WrkCtrId ile eşleşir |

## JmgEmployee

Zaman kaydı yapan çalışanlar

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `DefaultCalculateGroupId`, `DefaultProfileId`, `EmplExportId`, `FilterEnabled`, `FilterInventSiteId`, `FilterProdUnitId`, `FilterWrkCtrId`, `FlexGroup`, `LoginCardNo`, `LoginCardVersion`, `OpeningFlexBalanceSeconds`, `ProfileGroupId`, `PromptForAction`, `RegistrationSetupId`, `SeniorityDate`, `StopJobs`, `UseTimecard`, `PINCodeHash`, `PINCodeIterations`, `PINCodeSalt`, `PINCode`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Active` | int |  | Etkin |
| `ActiveFrom` | datetime |  | Etkinlik başlangıcı |
| `ApproveGroupId` | nvarchar |  | Onay grubu |
| `CalculateGroupId` | nvarchar |  | Maliyet hesaplama grubu |
| `FlexProfile` | int |  | Esnek vergi profili |
| `PayAgreement` | nvarchar |  | Ödeme anlaşması |
| `ProjCategoryId` | nvarchar |  | Proje kategorisi |
| `ProjPeriodId` | nvarchar |  | Proje dönemi |
| `Worker` | bigint |  | Çalışan |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ProjCategoryId` | [`ProjCategory`](18-proje.md#projcategory) | CategoryId ile eşleşir |

## HcmWorker

Çalışanlar

> Bu tablo kaynakta bulunmadı; yalnızca yaygın bilinen alanları yazıldı.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PersonnelNumber` | nvarchar |  | Sicil numarası (çalışan) * |
| `Person` | bigint |  | Kişi kaydı (DirPerson.RecId) * |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## HcmEmployment

İstihdam kayıtları (şirket ve tarih)

> Bu tablo kaynakta bulunmadı; yalnızca yaygın bilinen alanları yazıldı.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Worker` | bigint |  | Çalışan (HcmWorker.RecId) * |
| `LegalEntity` | bigint |  | Şirket (CompanyInfo.RecId) * |
| `ValidFrom` | datetime |  | Geçerlilik başlangıcı * |
| `ValidTo` | datetime |  | Geçerlilik sonu * |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## HcmPosition

Pozisyonlar

> Bu tablo kaynakta bulunmadı; yalnızca yaygın bilinen alanları yazıldı.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PositionId` | nvarchar |  | Pozisyon numarası * |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## HcmPositionDetail

Pozisyon ayrıntıları

> Bu tablo kaynakta bulunmadı; yalnızca yaygın bilinen alanları yazıldı.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Position` | bigint |  | Pozisyon (HcmPosition.RecId) * |
| `Job` | bigint |  | İş tanımı (HcmJob.RecId) * |
| `Department` | bigint |  | Departman (işletme birimi) * |
| `ValidFrom` | datetime |  | Geçerlilik başlangıcı * |
| `ValidTo` | datetime |  | Geçerlilik sonu * |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## HcmPositionWorkerAssignment

Çalışanın pozisyon ataması

> Bu tablo kaynakta bulunmadı; yalnızca yaygın bilinen alanları yazıldı.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Position` | bigint |  | Pozisyon (HcmPosition.RecId) * |
| `Worker` | bigint |  | Çalışan (HcmWorker.RecId) * |
| `ValidFrom` | datetime |  | Geçerlilik başlangıcı * |
| `ValidTo` | datetime |  | Geçerlilik sonu * |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## HcmJob

İş tanımları

> Bu tablo kaynakta bulunmadı; yalnızca yaygın bilinen alanları yazıldı.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `JobId` | nvarchar |  | İş tanımı kodu * |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

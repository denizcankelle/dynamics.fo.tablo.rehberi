# Müşteri ve Alacaklar Modülü

[← Ana sayfa](../README.md) · 47 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`CustTable`](#custtable) | Müşteri kartı | 135 |
| [`CustGroup`](#custgroup) | Müşteri grupları | 12 |
| [`CustTrans`](#custtrans) | Müşteri hareketleri | 87 |
| [`CustTransOpen`](#custtransopen) | Müşterinin açık kalemleri ve vadeleri | 21 |
| [`CustSettlement`](#custsettlement) | Müşteri hareketlerinin kapatılması | 31 |
| [`CustTransCashDisc`](#custtranscashdisc) | Açık kalemlerin nakit indirimi | 10 |
| [`CustLedger`](#custledger) | Müşteri kayıt profilleri | 8 |
| [`CustLedgerAccounts`](#custledgeraccounts) | Kayıt profilinin muhasebe hesapları | 11 |
| [`CustInvoiceJour`](#custinvoicejour) | Müşteri faturası başlığı (kaydedilmiş) | 107 |
| [`CustInvoiceTrans`](#custinvoicetrans) | Müşteri faturası satırları | 95 |
| [`CustInvoiceSalesLink`](#custinvoicesaleslink) | Fatura ile satış siparişi bağlantısı | 15 |
| [`CustInvoiceTable`](#custinvoicetable) | Serbest metin faturası başlığı | 66 |
| [`CustInvoiceLine`](#custinvoiceline) | Serbest metin faturası satırları | 42 |
| [`CustInvoiceTemplate`](#custinvoicetemplate) | Yinelenen serbest metin faturası şablonları | 21 |
| [`CustBankAccount`](#custbankaccount) | Müşterinin banka hesapları | 30 |
| [`CustDefaultLocation`](#custdefaultlocation) | Müşterinin varsayılan adresleri | 4 |
| [`CustPaymModeTable`](#custpaymmodetable) | Müşteri ödeme yöntemleri | 31 |
| [`CustPaymSched`](#custpaymsched) | Müşteri ödeme planları | 15 |
| [`CustPaymSchedLine`](#custpaymschedline) | Müşteri ödeme planının satırları | 9 |
| [`CustAging`](#custaging) | Müşteri yaşlandırma özeti | 4 |
| [`CustAgingLegalEntity`](#custaginglegalentity) | Yaşlandırmanın şirket bazındaki toplamları | 11 |
| [`CustAgingLine`](#custagingline) | Yaşlandırma dilimlerinin tutarları | 4 |
| [`CustCollectionLetterTable`](#custcollectionlettertable) | İhtar mektubu tanımları | 5 |
| [`CustCollectionLetterLine`](#custcollectionletterline) | İhtar aşamaları | 13 |
| [`CustCollectionLetterJour`](#custcollectionletterjour) | Gönderilen ihtar mektupları | 30 |
| [`CustCollectionLetterTrans`](#custcollectionlettertrans) | İhtar mektubundaki hareketler | 15 |
| [`CustCollectionsAgent`](#custcollectionsagent) | Tahsilat sorumluları | 2 |
| [`CustCollectionsPool`](#custcollectionspool) | Tahsilat müşteri havuzları | 6 |
| [`CustInterest`](#custinterest) | Faiz kodları | 4 |
| [`CustInterestVersion`](#custinterestversion) | Faiz kodunun geçerlilik sürümleri | 6 |
| [`CustInterestJour`](#custinterestjour) | Faiz notu başlığı | 27 |
| [`CustInterestTrans`](#custinteresttrans) | Faiz notunun satırları | 19 |
| [`CustBillOfExchangeJour`](#custbillofexchangejour) | Alacak senetleri | 13 |
| [`CustBillOfExchangeTrans`](#custbillofexchangetrans) | Alacak senedi hareketleri | 12 |
| [`CustDirectDebitMandate`](#custdirectdebitmandate) | Doğrudan borçlandırma talimatları | 11 |
| [`CustDispute`](#custdispute) | Müşteri itirazları | 9 |
| [`CustStatisticsGroup`](#custstatisticsgroup) | Müşteri istatistik grupları | 2 |
| [`CustVendExternalItem`](#custvendexternalitem) | Müşteri ve satıcının stok kodları | 10 |
| [`CustVendItemGroup`](#custvenditemgroup) | Dış stok kodu grupları | 5 |
| [`CustParameters`](#custparameters) | Alacaklar parametreleri | 44 |
| [`CustBillingCode`](#custbillingcode) | Serbest metin faturasının fatura kodları | 4 |
| [`CustWriteOffFinancialReasonsSetup`](#custwriteofffinancialreasonssetup) | Alacak silme nedenleri | 6 |
| [`CredManCreditLimitCustGroup`](#credmancreditlimitcustgroup) | Kredi yönetimi müşteri grupları | 6 |
| [`CredManCustRiskScore`](#credmancustriskscore) | Müşteri risk puanları | 4 |
| [`CredManAccountStatusTable`](#credmanaccountstatustable) | Kredi yönetimi hesap durumları | 2 |
| [`CredManCreditLimitAdjTable`](#credmancreditlimitadjtable) | Kredi limiti düzeltmesi başlığı | 8 |
| [`CredManCreditLimitAdjTrans`](#credmancreditlimitadjtrans) | Kredi limiti düzeltmesi satırları | 10 |

## CustTable

Müşteri kartı

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `EInvoice`, `EInvoiceAttachment`, `IRS1099CIndicator`, `LvPaymTransCodes`, `BlockFloorLimitUseInChannel`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PaymTermId` | nvarchar |  | Ödeme koşulu kodu |
| `LineDisc` | nvarchar |  | Satır indirimi |
| `PartyCountry` | nvarchar |  | Tarafın ülkesi |
| `AccountNum` | nvarchar |  | Hesap numarası (cari veya hesap kodu) |
| `AccountStatement` | int |  | Hesap ekstresi |
| `AgencyLocationCode` | nvarchar |  | Kamu kurumu yer kodu (ABD) |
| `BankAccount` | nvarchar |  | Banka hesabı |
| `BankCentralBankPurposeCode` | nvarchar |  | Merkez bankası amaç kodu |
| `BankCentralBankPurposeText` | nvarchar |  | Merkez bankası amaç metni |
| `BankCustPaymIdTable` | bigint |  | Müşteri ödeme numarası tanımı |
| `Blocked` | int |  | Bloke durumu |
| `CashDisc` | nvarchar |  | Nakit indirimi |
| `CashDiscBaseDays` | int |  | Nakit indirimi gün esası |
| `ClearingPeriod` | nvarchar |  | Takas süresi |
| `CommissionGroup` | nvarchar |  | Komisyon grubu |
| `CompanyChainId` | nvarchar |  | Şirket zinciri |
| `CompanyIdSiret` | nvarchar |  | SIRET işyeri numarası (Fransa) |
| `CompanyNAFCode` | bigint |  | Faaliyet kodu, NAF (Fransa) |
| `ContactPersonId` | nvarchar |  | İlgili kişi kodu |
| `CreditCardAddressVerification` | int |  | Kredi kartı adres doğrulaması |
| `CreditCardAddressVerificationLevel` | int |  | Kredi kartı adres doğrulama düzeyi |
| `CreditCardAddressVerificationVoid` | int |  | Kredi kartı doğrulama iptali |
| `CreditCardCVC` | int |  | Kredi kartı güvenlik denetimi |
| `CreditMax` | numeric |  | Kredi limiti |
| `CreditRating` | nvarchar |  | Kredi derecesi |
| `Currency` | nvarchar |  | Para birimi |
| `CustClassificationId` | nvarchar |  | Müşteri sınıfı |
| `CustExcludeCollectionFee` | int |  | Tahsilat masrafından muaf |
| `CustExcludeInterestCharges` | int |  | Faizden muaf |
| `CustGroup` | nvarchar |  | Müşteri grubu |
| `CustItemGroupId` | nvarchar |  | Müşteri stok grubu |
| `CustTradingPartnerCode` | bigint |  | Ticari ortak kodu |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DefaultDirectDebitMandate` | bigint |  | Varsayılan doğrudan borçlandırma talimatı |
| `DefaultInventStatusId` | nvarchar |  | Varsayılan stok durumu |
| `DestinationCodeId` | nvarchar |  | Varış yeri kodu |
| `DlvMode` | nvarchar |  | Teslim şekli |
| `DlvReason` | nvarchar |  | Teslim nedeni |
| `DlvTerm` | nvarchar |  | Teslim koşulu |
| `EinvoiceEANNum` | nvarchar |  | e-Fatura EAN numarası |
| `EndDisc` | nvarchar |  | Fatura altı indirim |
| `ExpressBillOfLading` | int |  | Hızlı konşimento |
| `FactoringAccount` | nvarchar |  | Faktoring hesabı |
| `FederalComments` | nvarchar |  | Federal kurum notu (ABD) |
| `FedNonFedIndicator` | int |  | Federal kurum mu? (ABD) |
| `FiscalCode` | nvarchar |  | Mali kod |
| `ForecastDMPInclude` | int |  | Tahmine dahil et |
| `FreightZone` | nvarchar |  | Navlun bölgesi |
| `GiroType` | int |  | Ödeme formu türü |
| `GiroTypeAccountStatement` | int |  | Ekstrede ödeme formu |
| `GiroTypeCollectionletter` | int |  | İhtar mektubunda ödeme formu |
| `GiroTypeFreeTextInvoice` | int |  | Serbest metin faturasında ödeme formu |
| `GiroTypeInterestNote` | int |  | Faiz notunda ödeme formu |
| `GiroTypeProjInvoice` | int |  | Proje faturasında ödeme formu |
| `IdentificationNumber` | nvarchar |  | Kimlik numarası |
| `InclTax` | int |  | Vergi dahil |
| `InterCompanyAllowIndirectCreation` | int |  | Şirketler arası dolaylı oluşturmaya izin ver |
| `InterCompanyAutoCreateOrders` | int |  | Şirketler arası siparişi otomatik aç |
| `InterCompanyDirectDelivery` | int |  | Şirketler arası doğrudan teslimat |
| `InventLocation` | nvarchar |  | Depo kaydı |
| `InventSiteId` | nvarchar |  | Site (tesis) |
| `InvoiceAccount` | nvarchar |  | Fatura hesabı (faturanın kesildiği cari) |
| `InvoiceAddress` | int |  | Faturanın adresi |
| `LineOfBusinessId` | nvarchar |  | İş kolu |
| `MainContactWorker` | bigint |  | Ana ilgili çalışan |
| `MandatoryCreditLimit` | int |  | Kredi limiti zorunlu mu? |
| `MarkupGroup` | nvarchar |  | Masraf grubu |
| `MCRMergedParent` | nvarchar |  | Birleştirilen üst kayıt |
| `MCRMergedRoot` | nvarchar |  | Birleştirilen kök kayıt |
| `Memo` | nvarchar |  | Not alanı |
| `MultiLineDisc` | nvarchar |  | Çok satırlı indirim |
| `numberSequenceGroup` | nvarchar |  | Numara serisi grubu |
| `OneTimeCustomer` | int |  | Tek seferlik müşteri |
| `OrderEntryDeadlineGroupId` | nvarchar |  | Sipariş son saati grubu |
| `OrgId` | nvarchar |  | Kuruluş kimliği |
| `OurAccountNum` | nvarchar |  | Bizim hesap numaramız |
| `PackMaterialFeeLicenseNum` | nvarchar |  | Ambalaj bedeli lisans numarası |
| `Party` | bigint |  | Taraf (kişi veya kuruluş kaydı) |
| `PartyState` | nvarchar |  | Tarafın ili |
| `PaymDayId` | nvarchar |  | Ödeme günü |
| `PaymIdType` | nvarchar |  | Ödeme kimliği türü |
| `PaymMode` | nvarchar |  | Ödeme yöntemi |
| `PaymSched` | nvarchar |  | Ödeme planı kodu |
| `PaymSpec` | nvarchar |  | Ödeme belirtimi |
| `PdsCustRebateGroupId` | nvarchar |  | Müşteri ciro primi grubu |
| `PdsFreightAccrued` | int |  | Tahakkuk eden navlun |
| `PdsRebateTMAGroup` | nvarchar |  | Ciro primi müşteri grubu |
| `PriceGroup` | nvarchar |  | Fiyat grubu |
| `SalesCalendarId` | nvarchar |  | Satış takvimi |
| `SalesDistrictId` | nvarchar |  | Satış bölgesi |
| `SalesGroup` | nvarchar |  | Komisyon satış grubu |
| `SalesPoolId` | nvarchar |  | Satış havuzu |
| `SegmentId` | nvarchar |  | Bölüm (segment) |
| `ShipCarrierAccount` | nvarchar |  | Taşıyıcıdaki hesap |
| `ShipCarrierAccountCode` | nvarchar |  | Taşıyıcı hesap kodu |
| `ShipCarrierBlindShipment` | int |  | Göndereni gizli sevkiyat |
| `ShipCarrierFuelSurcharge` | int |  | Yakıt ek ücreti |
| `ShipCarrierId` | nvarchar |  | Taşıyıcı |
| `StatisticsGroup` | nvarchar |  | İstatistik grubu |
| `SubsegmentId` | nvarchar |  | Alt bölüm (alt segment) |
| `SuppItemGroupId` | nvarchar |  | Ek ürün grubu |
| `TaxGroup` | nvarchar |  | Vergi grubu |
| `TaxLicenseNum` | nvarchar |  | Vergi ruhsat numarası |
| `UseCashDisc` | int |  | Nakit indirimini kullan |
| `usePurchRequest` | int |  | Satınalma talebi kullan |
| `VATNum` | nvarchar |  | Vergi numarası |
| `VendAccount` | nvarchar |  | Satıcı hesabı |
| `WebSalesOrderDisplay` | int |  | Web siparişinde gösterim |
| `CustWriteOffRefRecId` | bigint |  | Müşteri alacak silme kaydı |
| `EnterpriseCode` | nvarchar |  | Kurum kodu |
| `IsExternallyMaintained` | int |  | Dışarıdan mı yönetiliyor? |
| `WorkflowState` | int |  | İş akışı durumu |
| `CollectionLetterCode` | int |  | İhtar mektubu aşaması |
| `CredManEligibleCreditLimitDate` | datetime |  | Uygun kredi limitinin tarihi |
| `CredManGroupId` | nvarchar |  | Kredi yönetimi grubu |
| `CredManExclude` | int |  | Müşteri kredi yönetimi dışında mı? |
| `CredManNotes` | nvarchar |  | Kredi yönetimi notları |
| `CredManAccountStatusId` | nvarchar |  | Kredi yönetimi hesap durumu |
| `CredManEligibleCreditMax` | numeric |  | Uygun kredi limiti |
| `CredManBusinessStarted` | datetime |  | Müşterinin işe başladığı tarih |
| `CredManTitleHeld` | int |  | Taşınmazın mülkiyet durumu |
| `CredManCustCreditMaxAlt` | numeric |  | Farklı para biriminde kredi limiti |
| `CredManEligibleCreditLimitCurrency` | nvarchar |  | Uygun kredi limitinin para birimi |
| `CredManCustomerSince` | datetime |  | Müşteri olduğu tarih |
| `CredManWithAgency` | int |  | Tahsilat kuruluşuna devredildi mi? |
| `CredManStatusReasonId` | nvarchar |  | Kredi durumu nedeni |
| `CredManCollectionGroupId` | nvarchar |  | Kredi tahsilat grubu |
| `CredManCreditLimitExpiryDate` | datetime |  | Kredi limitinin bitiş tarihi |
| `CredManCreditLimitDate` | datetime |  | Kredi limitinin tarihi |
| `CredManLastReviewDate` | datetime |  | Son kredi inceleme tarihi |
| `CredManNextSchedReviewDate` | datetime |  | Sonraki kredi inceleme tarihi |
| `CredManCustUnlimitedCredit` | int |  | Kredi limiti sınırsız mı? |
| `RevRecDisableIntercompany` | int |  | Gelir tahakkukunda şirketler arası işlem kapalı mı? |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PaymTermId` | [`PaymTerm`](05-satici.md#paymterm) | PaymTermId ile eşleşir |
| `CashDisc` | [`CashDisc`](05-satici.md#cashdisc) | CashDiscCode ile eşleşir |
| `ContactPersonId` | [`ContactPerson`](11-crm.md#contactperson) | ContactPersonId ile eşleşir |
| `Currency` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `CustGroup` | [`CustGroup`](#custgroup) | CustGroup ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `DlvMode` | [`DlvMode`](09-satis.md#dlvmode) | Code ile eşleşir |
| `DlvTerm` | [`DlvTerm`](09-satis.md#dlvterm) | Code ile eşleşir |
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | SiteId ile eşleşir |
| `MarkupGroup` | [`MarkupGroup`](05-satici.md#markupgroup) | GroupId ile eşleşir |
| `Party` | [`DirPartyTable`](22-kurulus-adres.md#dirpartytable) | RecId ile eşleşir |
| `PaymMode` | [`CustPaymModeTable`](#custpaymmodetable) | PaymMode ile eşleşir |
| `PaymSched` | [`PaymSched`](05-satici.md#paymsched) | Name ile eşleşir |
| `PriceGroup` | [`PriceDiscGroup`](10-fiyat.md#pricediscgroup) | GroupId ile eşleşir |
| `SalesCalendarId` | [`WorkCalendarTable`](16-uretim.md#workcalendartable) | CalendarId ile eşleşir |
| `SalesGroup` | [`CommissionSalesGroup`](09-satis.md#commissionsalesgroup) | GroupId ile eşleşir |
| `SalesPoolId` | [`SalesPool`](09-satis.md#salespool) | SalesPoolId ile eşleşir |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `VendAccount` | [`VendTable`](05-satici.md#vendtable) | AccountNum ile eşleşir |

## CustGroup

Müşteri grupları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BankCustPaymIdTable` | bigint |  | Müşteri ödeme numarası tanımı |
| `ClearingPeriod` | nvarchar |  | Takas süresi |
| `CustGroup` | nvarchar |  | Müşteri grubu |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `Name` | nvarchar |  | Ad |
| `PaymTermId` | nvarchar |  | Ödeme koşulu kodu |
| `PriceIncludeSalesTax` | int |  | Fiyata vergi dahil mi? |
| `TaxGroupId` | nvarchar |  | Vergi grubu kodu |
| `CustWriteOffRefRecId` | bigint |  | Müşteri alacak silme kaydı |
| `CustAccountNumSeq` | bigint |  | Müşteri numarası serisi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `PaymTermId` | [`PaymTerm`](05-satici.md#paymterm) | PaymTermId ile eşleşir |
| `TaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |

## CustTrans

Müşteri hareketleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PostingProfileClose` | nvarchar |  | Kapatma kayıt profili |
| `AccountingEvent` | bigint |  | Muhasebe olayı |
| `AccountNum` | nvarchar |  | Hesap numarası (cari veya hesap kodu) |
| `AmountCur` | numeric |  | İşlem para birimiyle tutar |
| `AmountMST` | numeric |  | Şirket para birimiyle tutar |
| `Approved` | int |  | Onaylandı |
| `Approver` | bigint |  | Onaylayan |
| `BankCentralBankPurposeCode` | nvarchar |  | Merkez bankası amaç kodu |
| `BankCentralBankPurposeText` | nvarchar |  | Merkez bankası amaç metni |
| `BankLCExportLine` | bigint |  | İhracat akreditifi satırı |
| `BankRemittanceFileId` | nvarchar |  | Banka gönderi dosyası |
| `BillOfExchangeID` | nvarchar |  | Alacak senedi numarası |
| `BillOfExchangeSeqNum` | int |  | Alacak senedi sıra numarası |
| `BillOfExchangeStatus` | int |  | Alacak senedinin durumu |
| `CancelledPayment` | int |  | İptal edilen ödeme |
| `CashDiscCode` | nvarchar |  | Nakit indirimi kodu |
| `CashDiscBaseDate` | datetime |  | Nakit indiriminin başladığı tarih |
| `CashPayment` | int |  | Nakit ödeme |
| `Closed` | datetime |  | Kapanış tarihi |
| `CollectionLetter` | int |  | İhtar mektubu gönderilebilir |
| `CollectionLetterCode` | int |  | İhtar mektubu aşaması |
| `CompanyBankAccountId` | nvarchar |  | Şirketin banka hesabı |
| `ControlNum` | nvarchar |  | Denetim numarası |
| `Correct` | int |  | Düzeltme mi? |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `CustBillingClassification` | bigint |  | Müşteri fatura sınıfı |
| `CustExchAdjustmentRealized` | numeric |  | Gerçekleşen müşteri kur farkı |
| `CustExchAdjustmentUnrealized` | numeric |  | Gerçekleşmemiş müşteri kur farkı |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DeliveryMode` | nvarchar |  | Teslimat şekli |
| `DirectDebitMandate` | bigint |  | Doğrudan borçlandırma talimatı |
| `DocumentDate` | datetime |  | Belge tarihi |
| `DocumentNum` | nvarchar |  | Belge numarası |
| `DueDate` | datetime |  | Vade tarihi |
| `EUROTriangulation` | int |  | Euro üzerinden çapraz kur |
| `ExchAdjustment` | numeric |  | Kur farkı |
| `ExchAdjustmentReporting` | numeric |  | Kur farkı (raporlama para birimi) |
| `ExchRate` | numeric |  | Döviz kuru |
| `ExchRateSecond` | numeric |  | İkinci kur |
| `FixedExchRate` | int |  | Sabit kur |
| `Interest` | int |  | Faiz |
| `Invoice` | nvarchar |  | Fatura |
| `InvoiceProject` | int |  | Proje faturası |
| `LastExchAdj` | datetime |  | Son kur değerleme tarihi |
| `LastExchAdjRate` | numeric |  | Son değerleme kuru |
| `LastExchAdjRateReporting` | numeric |  | Son değerleme kuru (raporlama) |
| `LastExchAdjVoucher` | nvarchar |  | Son kur değerleme fişi |
| `LastSettleAccountNum` | nvarchar |  | Son kapatmadaki hesap |
| `LastSettleCompany` | nvarchar |  | Son kapatmadaki şirket |
| `LastSettleDate` | datetime |  | Son kapatma tarihi |
| `LastSettleVoucher` | nvarchar |  | Son kapatma fişi |
| `MCRPaymOrderID` | nvarchar |  | Ödeme emri kimliği |
| `OffsetRecid` | bigint |  | Karşı hareketin kaydı |
| `OrderAccount` | nvarchar |  | Siparişi veren cari |
| `PaymId` | nvarchar |  | Ödeme kimliği |
| `PaymMethod` | int |  | Vade hesaplama yöntemi |
| `PaymMode` | nvarchar |  | Ödeme yöntemi |
| `PaymReference` | nvarchar |  | Ödeme referans numarası |
| `PaymSpec` | nvarchar |  | Ödeme belirtimi |
| `PostingProfile` | nvarchar |  | Kayıt profili |
| `Prepayment` | int |  | Avans (peşin ödeme) |
| `ReasonRefRecId` | bigint |  | Neden kaydı |
| `ReportingCurrencyAmount` | numeric |  | Raporlama para birimi tutarı |
| `ReportingCurrencyExchRate` | numeric |  | Raporlama döviz kuru |
| `ReportingCurrencyExchRateSecondary` | numeric |  | Raporlama ikinci kuru |
| `ReportingCurrencyCrossRate` | numeric |  | Raporlama çapraz kuru |
| `ReportingExchAdjustmentRealized` | numeric |  | Gerçekleşen kur farkı (raporlama) |
| `ReportingExchAdjustmentUnrealized` | numeric |  | Gerçekleşmemiş kur farkı tutarı (raporlama) |
| `RetailCustTrans` | int |  | Perakende müşteri hareketi |
| `RetailStoreId` | nvarchar |  | Mağaza |
| `RetailTerminalId` | nvarchar |  | Kasa (POS terminali) |
| `RetailTransactionId` | nvarchar |  | Mağaza işlemi |
| `SettleAmountCur` | numeric |  | Kapatılan tutar (işlem para birimi) |
| `SettleAmountMST` | numeric |  | Kapatılan tutar (şirket para birimi) |
| `SettleAmountReporting` | numeric |  | Kapatılan tutar (raporlama) |
| `Settlement` | int |  | Kapatma |
| `TaxInvoiceSalesId` | nvarchar |  | Vergi faturası numarası |
| `ThirdPartyBankAccountId` | nvarchar |  | Üçüncü taraf banka hesabı |
| `TransDate` | datetime |  | Hareket tarihi |
| `TransType` | int |  | Hareket türü (1 virman, 2 satış, 3 satınalma, 4 stok, 5 üretim, 6 proje, 7 faiz, 8 müşteri, 9 kur farkı, 12 duran varlık, 13 ihtar, 14 satıcı, 15 ödeme, 16 vergi, 17 banka) |
| `Txt` | nvarchar |  | Açıklama metni |
| `Voucher` | nvarchar |  | Fiş numarası |
| `PaymSchedId` | nvarchar |  | Ödeme planı kimliği |
| `PaymTermId` | nvarchar |  | Ödeme koşulu kodu |
| `CredManExcludeFromCreditControl` | int |  | Kayıt kredi kontrolü dışında mı? |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AccountingEvent` | [`AccountingEvent`](01-genel-muhasebe.md#accountingevent) | RecId ile eşleşir |
| `AccountNum` | [`CustTable`](#custtable) | AccountNum ile eşleşir |
| `CashDiscCode` | [`CashDisc`](05-satici.md#cashdisc) | CashDiscCode ile eşleşir |
| `CompanyBankAccountId` | [`BankAccountTable`](06-banka.md#bankaccounttable) | AccountID ile eşleşir |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `PaymMode` | [`CustPaymModeTable`](#custpaymmodetable) | PaymMode ile eşleşir |
| `PostingProfile` | [`CustLedger`](#custledger) | PostingProfile ile eşleşir |
| `PaymSchedId` | [`PaymSched`](05-satici.md#paymsched) | Name ile eşleşir |
| `PaymTermId` | [`PaymTerm`](05-satici.md#paymterm) | PaymTermId ile eşleşir |

## CustTransOpen

Müşterinin açık kalemleri ve vadeleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `BankDiscNoticeDeadline`, `SettlementPriorityCashDiscDate`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccountNum` | nvarchar |  | Hesap numarası (cari veya hesap kodu) |
| `AmountCur` | numeric |  | İşlem para birimiyle tutar |
| `AmountMST` | numeric |  | Şirket para birimiyle tutar |
| `BankLCExportLine` | bigint |  | İhracat akreditifi satırı |
| `CashDiscDate` | datetime |  | Nakit indiriminin son tarihi |
| `CashDiscountLedgerDimension` | bigint |  | Nakit indirimi hesabı |
| `DueDate` | datetime |  | Vade tarihi |
| `ExchAdjUnrealized` | numeric |  | Gerçekleşmemiş kur farkı |
| `ExchAdjUnrealizedReporting` | numeric |  | Gerçekleşmemiş kur farkı (raporlama) |
| `LastInterestDate` | datetime |  | Son faiz tarihi |
| `PossibleCashDisc` | numeric |  | Kullanılabilecek nakit indirimi |
| `RefRecId` | bigint |  | Referans kaydın RecId değeri |
| `ReportingCurrencyAmount` | numeric |  | Raporlama para birimi tutarı |
| `TransDate` | datetime |  | Hareket tarihi |
| `UseCashDisc` | int |  | Nakit indirimini kullan |
| `CollectionLetter` | int |  | İhtar mektubu gönderilebilir |
| `CollectionLetterCode` | int |  | İhtar mektubu aşaması |
| `CovStatus` | int |  | Karşılama durumu |
| `TaxDistribution` | int |  | Vergi dağıtımı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AccountNum` | [`CustTable`](#custtable) | AccountNum ile eşleşir |
| `RefRecId` | [`CustTrans`](#custtrans) | RecId ile eşleşir |

## CustSettlement

Müşteri hareketlerinin kapatılması

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TransRecId` | bigint |  | Hareketin kaydı |
| `AccountNum` | nvarchar |  | Hesap numarası (cari veya hesap kodu) |
| `CanBeReversed` | int |  | Ters kaydı yapılabilir |
| `CashDiscountLedgerDimension` | bigint |  | Nakit indirimi hesabı |
| `CustCashDiscDate` | datetime |  | Müşteri iskonto tarihi |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DueDate` | datetime |  | Vade tarihi |
| `EUSalesList` | nvarchar |  | AB satış listesinde |
| `ExchAdjustment` | numeric |  | Kur farkı |
| `ExchAdjustmentReporting` | numeric |  | Kur farkı (raporlama para birimi) |
| `LastInterestDate` | datetime |  | Son faiz tarihi |
| `OffsetAccountNum` | nvarchar |  | Karşı hesap numarası |
| `OffsetCompany` | nvarchar |  | Karşı hesabın şirketi |
| `OffsetRecid` | bigint |  | Karşı hareketin kaydı |
| `OffsetTransVoucher` | nvarchar |  | Karşı hareketin fişi |
| `PennyDiff` | numeric |  | Kuruş farkı |
| `SettleAmountCur` | numeric |  | Kapatılan tutar (işlem para birimi) |
| `SettleAmountMST` | numeric |  | Kapatılan tutar (şirket para birimi) |
| `SettleAmountReporting` | numeric |  | Kapatılan tutar (raporlama) |
| `SettlementGroup` | bigint |  | Kapatma grubu |
| `SettlementVoucher` | nvarchar |  | Kapatma fişi numarası |
| `SettleTax1099Amount` | numeric |  | Kapamada 1099 tutarı (ABD) |
| `SettleTax1099StateAmount` | numeric |  | Kapamada 1099 eyalet tutarı (ABD) |
| `TransCompany` | nvarchar |  | Hareketin şirketi |
| `TransDate` | datetime |  | Hareket tarihi |
| `UtilizedCashDisc` | numeric |  | Kullanılan nakit indirimi |
| `ClosedDate` | datetime |  | Kapanış tarihi |
| `TransOpen` | bigint |  | Açık hareket |
| `TransType` | int |  | Hareket türü |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |

## CustTransCashDisc

Açık kalemlerin nakit indirimi

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CashDiscAmount` | numeric |  | Nakit indirimi tutarı |
| `CashDiscCode` | nvarchar |  | Nakit indirimi kodu |
| `CashDiscdate` | datetime |  | Nakit indiriminin son tarihi |
| `CashDiscDue` | int |  | Nakit indirimi vadesi |
| `CashDiscPercent` | numeric |  | Nakit indirimi yüzdesi |
| `Manual` | int |  | Elle |
| `RefRecId` | bigint |  | Referans kaydın RecId değeri |
| `RefTableId` | int |  | Referans tablonun numarası |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CashDiscCode` | [`CashDisc`](05-satici.md#cashdisc) | CashDiscCode ile eşleşir |

## CustLedger

Müşteri kayıt profilleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CollectionLetter` | int |  | İhtar mektubu gönderilebilir |
| `Interest` | int |  | Faiz |
| `Name` | nvarchar |  | Ad |
| `PostingProfile` | nvarchar |  | Kayıt profili |
| `PostingProfileClose` | nvarchar |  | Kapatma kayıt profili |
| `Settlement` | int |  | Kapatma |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## CustLedgerAccounts

Kayıt profilinin muhasebe hesapları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `DepositLedgerDimension`, `EndorseLedgerDimension`, `ExportSalesLedgerDimension`, `LiabilitiesForDiscountLedgerDimension`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccountCode` | int |  | Cari veya hesap kapsamı (tek, grup, hepsi) |
| `ClearingLedgerDimension` | bigint |  | Takas (geçiş) hesabı |
| `CollectionLetterCourse` | nvarchar |  | İhtar mektubu sırası |
| `CustInterest` | bigint |  | Müşteri faizi |
| `Num` | nvarchar |  | Numara |
| `PostingProfile` | nvarchar |  | Kayıt profili |
| `SummaryLedgerDimension` | bigint |  | Özet hesap |
| `VATPrepaymentsLedgerDimension` | bigint |  | Avans vergisi hesabı |
| `WriteOffLedgerDimension` | bigint |  | Silme hesabı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CustInterest` | [`CustInterest`](#custinterest) | RecId ile eşleşir |
| `PostingProfile` | [`CustLedger`](#custledger) | PostingProfile ile eşleşir |

## CustInvoiceJour

Müşteri faturası başlığı (kaydedilmiş)

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `EInvoiceLineSpecific`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OrderAccount` | nvarchar |  | Siparişi veren cari |
| `InvoiceId` | nvarchar |  | Fatura numarası |
| `Backorder` | int |  | Bekleyen miktar |
| `BankLCExportLine` | bigint |  | İhracat akreditifi satırı |
| `BillOfLadingId` | nvarchar |  | Konşimento numarası |
| `CashDisc` | numeric |  | Nakit indirimi |
| `CashDiscBaseDate` | datetime |  | Nakit indiriminin başladığı tarih |
| `CashDiscCode` | nvarchar |  | Nakit indirimi kodu |
| `CashDiscDate` | datetime |  | Nakit indiriminin son tarihi |
| `CashDiscPercent` | numeric |  | Nakit indirimi yüzdesi |
| `ContactPersonId` | nvarchar |  | İlgili kişi kodu |
| `CovStatus` | int |  | Karşılama durumu |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `CustGroup` | nvarchar |  | Müşteri grubu |
| `CustomerRef` | nvarchar |  | Müşteri referansı |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DeliveryName` | nvarchar |  | Teslimat adı |
| `DeliveryPostalAddress` | bigint |  | Teslimat posta adresi |
| `DirectDebitMandate` | bigint |  | Doğrudan borçlandırma talimatı |
| `DlvMode` | nvarchar |  | Teslim şekli |
| `DlvTerm` | nvarchar |  | Teslim koşulu |
| `DocumentDate` | datetime |  | Belge tarihi |
| `DocumentNum` | nvarchar |  | Belge numarası |
| `DueDate` | datetime |  | Vade tarihi |
| `EInvoiceAccountCode` | nvarchar |  | e-Fatura muhasebe hesap kodu |
| `EndDisc` | numeric |  | Fatura altı indirim |
| `EndDiscMST` | numeric |  | Fatura altı indirim (şirket para birimi) |
| `EnterpriseNumber` | nvarchar |  | Kurum numarası |
| `EUSalesList` | nvarchar |  | AB satış listesinde |
| `ExchRate` | numeric |  | Döviz kuru |
| `ExchRateSecondary` | numeric |  | İkincil kur |
| `FixedDueDate` | datetime |  | Sabit vade tarihi |
| `GiroType` | int |  | Ödeme formu türü |
| `InclTax` | int |  | Vergi dahil |
| `InterCompanyCompanyId` | nvarchar |  | Karşı şirketin kodu |
| `InterCompanyPosted` | int |  | Şirketler arası kayıt yapıldı |
| `InterCompanyPurchId` | nvarchar |  | Karşı şirketteki satınalma siparişi |
| `IntrastatDispatch` | nvarchar |  | Intrastat bildirim numarası |
| `inventLocationId` | nvarchar |  | Depo |
| `InvoiceAccount` | nvarchar |  | Fatura hesabı (faturanın kesildiği cari) |
| `InvoiceAmount` | numeric |  | Fatura tutarı |
| `InvoiceAmountMST` | numeric |  | Fatura tutarı (şirket para birimi) |
| `InvoiceDate` | datetime |  | Fatura tarihi |
| `InvoicePostalAddress` | bigint |  | Fatura posta adresi |
| `InvoiceRoundOff` | numeric |  | Fatura yuvarlaması |
| `InvoiceRoundOffMST` | numeric |  | Fatura yuvarlaması (şirket para birimi) |
| `InvoicingName` | nvarchar |  | Faturadaki ad |
| `IsCorrection` | int |  | Düzeltme kaydı mı? |
| `LanguageId` | nvarchar |  | Dil kodu |
| `LedgerVoucher` | nvarchar |  | Muhasebe fişi numarası |
| `Listcode` | int |  | AB satış listesi kodu |
| `Log` | nvarchar |  | Günlük kaydı |
| `MCRDueAmount` | numeric |  | Vadesi gelen tutar (çağrı merkezi) |
| `MCREmail` | nvarchar |  | E-posta (çağrı merkezi) |
| `MCRPaymAmount` | numeric |  | Ödeme tutarı (çağrı merkezi) |
| `numberSequenceGroup` | nvarchar |  | Numara serisi grubu |
| `OLAPCostValue` | numeric |  | Analiz için hesaplanan maliyet |
| `OnAccountAmount` | numeric |  | Hakediş (ara ödeme) tutarı |
| `OneTimeCustomer` | int |  | Tek seferlik müşteri |
| `ParmId` | nvarchar |  | Kaydetme işlemi numarası |
| `PaymDayId` | nvarchar |  | Ödeme günü |
| `Payment` | nvarchar |  | Ödeme koşulu |
| `PaymentSched` | nvarchar |  | Ödeme planı |
| `PaymId` | nvarchar |  | Ödeme kimliği |
| `PostingProfile` | nvarchar |  | Kayıt profili |
| `Prepayment` | int |  | Avans (peşin ödeme) |
| `PrintedOriginals` | int |  | Yazdırılan asıl sayısı |
| `PrintMgmtSiteId` | nvarchar |  | Baskı yönetimi sitesi |
| `Proforma` | int |  | Proforma |
| `PurchaseOrder` | nvarchar |  | Satınalma siparişi |
| `Qty` | numeric |  | Miktar |
| `ReasonTableRef` | bigint |  | Neden referans kaydı |
| `RefNum` | int |  | Referans no |
| `ReturnItemNum` | nvarchar |  | İade numarası (RMA) |
| `ReturnReasonCodeId` | nvarchar |  | İade nedeni |
| `ReturnStatus` | int |  | İade durumu |
| `ReverseChargeAmount` | numeric |  | Ters yükümlülük vergi tutarı |
| `ReversedRecId` | bigint |  | Ters kaydı yapılan kayıt |
| `SalesBalance` | numeric |  | Satış bakiyesi |
| `SalesBalanceMST` | numeric |  | Satış bakiyesi (şirket para birimi) |
| `SalesId` | nvarchar |  | Satış siparişi numarası |
| `SalesOriginId` | nvarchar |  | Satış kaynağı |
| `SalesType` | int |  | Satış türü (0 günlük, 2 abonelik, 3 satış siparişi, 4 iade, 6 proje stok ihtiyacı) |
| `ShipCarrierBlindShipment` | int |  | Göndereni gizli sevkiyat |
| `SourceDocumentHeader` | bigint |  | Kaynak belge |
| `SourceDocumentLine` | bigint |  | Kaynak belge satırı kaydı |
| `SumLineDisc` | numeric |  | Satır indirimleri toplamı |
| `SumLineDiscMST` | numeric |  | Satır indirimleri toplamı (şirket para birimi) |
| `SumMarkup` | numeric |  | Masraf toplamı |
| `SumMarkupMST` | numeric |  | Masraf toplamı (şirket para birimi) |
| `SumTax` | numeric |  | Vergi toplamı |
| `SumTaxMST` | numeric |  | Vergi toplamı (şirket para birimi) |
| `TaxGroup` | nvarchar |  | Vergi grubu |
| `TaxInvoiceSalesId` | nvarchar |  | Vergi faturası numarası |
| `TaxItemGroup` | nvarchar |  | Stok vergi grubu |
| `TaxPrintOnInvoice` | int |  | Vergiyi faturada yazdır |
| `TaxSpecifyByLine` | int |  | Vergiyi satır bazında belirt |
| `TransportationDocument` | bigint |  | Taşıma belgesi |
| `Triangulation` | int |  | Üçgen işlem |
| `Updated` | int |  | Güncellendi |
| `VATNum` | nvarchar |  | Vergi numarası |
| `Volume` | numeric |  | Hacim |
| `Weight` | numeric |  | Ağırlık |
| `WorkerSalesTaker` | bigint |  | Siparişi alan çalışan |
| `SentElectronically` | int |  | Elektronik gönderildi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `OrderAccount` | [`CustTable`](#custtable) | AccountNum ile eşleşir |
| `CashDisc` | [`CashDisc`](05-satici.md#cashdisc) | CashDiscCode ile eşleşir |
| `CashDiscCode` | [`CashDisc`](05-satici.md#cashdisc) | CashDiscCode ile eşleşir |
| `ContactPersonId` | [`ContactPerson`](11-crm.md#contactperson) | ContactPersonId ile eşleşir |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `CustGroup` | [`CustGroup`](#custgroup) | CustGroup ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | RecId ile eşleşir |
| `DlvMode` | [`DlvMode`](09-satis.md#dlvmode) | Code ile eşleşir |
| `DlvTerm` | [`DlvTerm`](09-satis.md#dlvterm) | Code ile eşleşir |
| `inventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | InventLocationId ile eşleşir |
| `InvoiceAccount` | [`CustTable`](#custtable) | AccountNum ile eşleşir |
| `Payment` | [`PaymTerm`](05-satici.md#paymterm) | PaymTermId ile eşleşir |
| `PaymentSched` | [`PaymSched`](05-satici.md#paymsched) | Name ile eşleşir |
| `PostingProfile` | [`CustLedger`](#custledger) | PostingProfile ile eşleşir |
| `ReasonTableRef` | [`ReasonTableRef`](01-genel-muhasebe.md#reasontableref) | RecId ile eşleşir |
| `ReturnReasonCodeId` | [`ReturnReasonCode`](09-satis.md#returnreasoncode) | ReasonCodeId ile eşleşir |
| `SalesId` | [`SalesTable`](09-satis.md#salestable) | SalesId ile eşleşir |
| `SalesOriginId` | [`SalesOrigin`](09-satis.md#salesorigin) | OriginId ile eşleşir |
| `SourceDocumentHeader` | [`SourceDocumentHeader`](01-genel-muhasebe.md#sourcedocumentheader) | RecId ile eşleşir |
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | RecId ile eşleşir |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |

## CustInvoiceTrans

Müşteri faturası satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SalesId` | nvarchar |  | Satış siparişi numarası |
| `TaxGroup` | nvarchar |  | Vergi grubu |
| `InterCompanyInventTransId` | nvarchar |  | Karşı şirketteki lot kimliği |
| `AssetBookId` | nvarchar |  | Varlık defteri |
| `AssetId` | nvarchar |  | Varlık numarası |
| `BillingCode` | nvarchar |  | Fatura kodu |
| `CommissAmountCur` | numeric |  | İşlem para birimiyle komisyon tutarı |
| `CommissAmountMST` | numeric |  | Şirket para birimiyle komisyon tutarı |
| `CommissCalc` | int |  | Komisyon hesapla |
| `CountryRegionOfShipment` | nvarchar |  | Sevk ülkesi |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `CustInvoiceLineIdRef` | bigint |  | Müşteri faturası satırının kaydı |
| `CustomerLineNum` | int |  | Müşterinin satır numarası |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DeliveryPostalAddress` | bigint |  | Teslimat posta adresi |
| `DeliveryType` | int |  | Teslimat türü |
| `DiscAmount` | numeric |  | İndirim tutarı |
| `DiscPercent` | numeric |  | İndirim yüzdesi |
| `DlvDate` | datetime |  | Teslim tarihi |
| `EInvoiceAccountCode` | nvarchar |  | e-Fatura muhasebe hesap kodu |
| `ExternalItemId` | nvarchar |  | Karşı tarafın stok kodu |
| `IntrastatDispatchId` | nvarchar |  | Intrastat bildirim numarası |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `InventQty` | numeric |  | Stok miktarı |
| `InventRefId` | nvarchar |  | Referans belge numarası |
| `InventRefTransId` | nvarchar |  | Referans lot kimliği |
| `InventRefType` | int |  | Referans türü |
| `InventTransId` | nvarchar |  | Lot kimliği (stok hareketi bağlantısı) |
| `InvoiceDate` | datetime |  | Fatura tarihi |
| `InvoiceId` | nvarchar |  | Fatura numarası |
| `IntrastatCommodity` | bigint |  | Intrastat mal kodu kaydı |
| `ItemId` | nvarchar |  | Stok kodu |
| `LedgerDimension` | bigint |  | Hesap ve boyut birleşimi (LedgerDimension) |
| `LineAmount` | numeric |  | Satır tutarı |
| `LineAmountMST` | numeric |  | Satır tutarı (şirket para birimi) |
| `LineAmountTax` | numeric |  | Satırın vergi tutarı |
| `LineAmountTaxMST` | numeric |  | Satırın vergi tutarı (şirket para birimi) |
| `LineDisc` | numeric |  | Satır indirimi |
| `LineHeader` | nvarchar |  | Satır başlığı |
| `LineNum` | numeric |  | Satır numarası |
| `LinePercent` | numeric |  | Satır indirim yüzdesi |
| `MCRDeliveryName` | nvarchar |  | Teslimat adı (çağrı merkezi) |
| `MCRDlvMode` | nvarchar |  | Teslim şekli (çağrı merkezi) |
| `MultiLnDisc` | numeric |  | Çok satırlı indirim tutarı |
| `MultiLnPercent` | numeric |  | Çok satırlı indirim yüzdesi |
| `Name` | nvarchar |  | Ad |
| `numberSequenceGroup` | nvarchar |  | Numara serisi grubu |
| `OLAPCostValue` | numeric |  | Analiz için hesaplanan maliyet |
| `OrigCountryRegionId` | nvarchar |  | Menşe ülkesi |
| `OrigSalesId` | nvarchar |  | Asıl satış siparişi |
| `OrigState` | nvarchar |  | Çıkış ili |
| `ParentRecId` | bigint |  | Üst kayıt |
| `PartDelivery` | int |  | Kısmi teslimat |
| `PdsCWQty` | numeric |  | Miktar (değişken ağırlık) |
| `PdsCWQtyPhysical` | numeric |  | Fiziksel miktar (değişken ağırlık) |
| `PdsCWRemain` | numeric |  | Kalan miktar (değişken ağırlık) |
| `Port` | nvarchar |  | Liman |
| `PriceUnit` | numeric |  | Fiyat birimi |
| `Qty` | numeric |  | Miktar |
| `QtyPhysical` | numeric |  | Fiziksel miktar |
| `ReasonRefRecId` | bigint |  | Neden kaydı |
| `Remain` | numeric |  | Kalan |
| `RemainBefore` | numeric |  | Önceki kalan |
| `RetailCategory` | bigint |  | Perakende kategorisi |
| `ReturnArrivalDate` | datetime |  | İadenin varış tarihi |
| `ReturnClosedDate` | datetime |  | İadenin kapanış tarihi |
| `ReturnDispositionCodeId` | nvarchar |  | İade değerlendirme kodu (satır) |
| `ReversedRecId` | bigint |  | Ters kaydı yapılan kayıt |
| `SalesCategory` | bigint |  | Satış kategorisi |
| `SalesGroup` | nvarchar |  | Komisyon satış grubu |
| `SalesMarkup` | numeric |  | Satış masrafı |
| `SalesPrice` | numeric |  | Satış fiyatı |
| `SalesUnit` | nvarchar |  | Satış birimi |
| `SourceDocumentLine` | bigint |  | Kaynak belge satırı kaydı |
| `StatLineAmountMST` | numeric |  | İstatistik satır tutarı (şirket para birimi) |
| `StatProcId` | nvarchar |  | İstatistik işlem kodu |
| `StockedProduct` | int |  | Stoklu ürün |
| `SumLineDisc` | numeric |  | Satır indirimleri toplamı |
| `SumLineDiscMST` | numeric |  | Satır indirimleri toplamı (şirket para birimi) |
| `TaxAmount` | numeric |  | Vergi tutarı |
| `TaxAmountMST` | numeric |  | Vergi tutarı (şirket para birimi) |
| `TaxAutogenerated` | int |  | Vergi otomatik oluştu |
| `TaxItemGroup` | nvarchar |  | Stok vergi grubu |
| `TaxWriteCode` | nvarchar |  | Vergi yazma kodu |
| `TransactionCode` | nvarchar |  | İşlem kodu |
| `Transport` | nvarchar |  | Taşıma |
| `Weight` | numeric |  | Ağırlık |
| `ReverseChargeSalesList` | int |  | Ters yükümlülük satış listesi |
| `ItemCodeId` | nvarchar |  | Stok kapsamı kodu |
| `LineCreationSequenceNumber` | int |  | Satır oluşturma sırası |
| `RevRecRevenueScheduleId` | nvarchar |  | Gelir planı |
| `RevRecDeferred` | int |  | Ertelenmiş gelir |
| `RevRecDeferredProcessed` | int |  | Ertelenmiş gelir işlendi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SalesId` | [`SalesTable`](09-satis.md#salestable) | SalesId ile eşleşir |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `AssetBookId` | [`AssetBookTable`](08-duran-varlik.md#assetbooktable) | BookId ile eşleşir |
| `AssetId` | [`AssetTable`](08-duran-varlik.md#assettable) | AssetId ile eşleşir |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | RecId ile eşleşir |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |
| `MCRDlvMode` | [`DlvMode`](09-satis.md#dlvmode) | Code ile eşleşir |
| `OrigCountryRegionId` | [`LogisticsAddressCountryRegion`](22-kurulus-adres.md#logisticsaddresscountryregion) | CountryRegionId ile eşleşir |
| `ReturnDispositionCodeId` | [`ReturnDispositionCode`](09-satis.md#returndispositioncode) | DispositionCodeId ile eşleşir |
| `SalesGroup` | [`CommissionSalesGroup`](09-satis.md#commissionsalesgroup) | GroupId ile eşleşir |
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | RecId ile eşleşir |
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |

## CustInvoiceSalesLink

Fatura ile satış siparişi bağlantısı

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `salesId` | nvarchar |  | Satış siparişi numarası |
| `CustomerRef` | nvarchar |  | Müşteri referansı |
| `deliveryName` | nvarchar |  | Teslimat adı |
| `DeliveryPostalAddress` | bigint |  | Teslimat posta adresi |
| `invoiceAccount` | nvarchar |  | Fatura hesabı (faturanın kesildiği cari) |
| `invoiceDate` | datetime |  | Fatura tarihi |
| `invoiceId` | nvarchar |  | Fatura numarası |
| `InvoicePostalAddress` | bigint |  | Fatura posta adresi |
| `invoicingName` | nvarchar |  | Faturadaki ad |
| `orderAccount` | nvarchar |  | Siparişi veren cari |
| `origSalesId` | nvarchar |  | Asıl satış siparişi |
| `parmId` | nvarchar |  | Kaydetme işlemi numarası |
| `PurchaseOrder` | nvarchar |  | Satınalma siparişi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | RecId ile eşleşir |

## CustInvoiceTable

Serbest metin faturası başlığı

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `AdjustingInvoiceDate`, `ComplementedInvoiceId`, `CorrectionReasonCode`, `EInvoiceLineSpec`, `ForInterestAdjustment`, `InvoiceComplementaryType`, `MCRGiftCard`, `MCRLedgerVoucher`, `MCRNumberSequenceCode`, `MCRSalesID`, `ProjIntercompany`, `SubLedgerJournalStatus`, `OrderAccountRefRecId`, `CustomerInvoiceOriginId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OrderAccount` | nvarchar |  | Siparişi veren cari |
| `AccountingDistributionTemplate` | bigint |  | Muhasebe dağılımı şablonu |
| `BankCentralBankPurposeCode` | nvarchar |  | Merkez bankası amaç kodu |
| `BankCentralBankPurposeText` | nvarchar |  | Merkez bankası amaç metni |
| `CashDiscBaseDate` | datetime |  | Nakit indiriminin başladığı tarih |
| `CashDiscBaseDays` | int |  | Nakit indirimi gün esası |
| `CashDiscCode` | nvarchar |  | Nakit indirimi kodu |
| `CashDiscDate` | datetime |  | Nakit indiriminin son tarihi |
| `CashDiscPercent` | numeric |  | Nakit indirimi yüzdesi |
| `ContactPersonId` | nvarchar |  | İlgili kişi kodu |
| `CovStatus` | int |  | Karşılama durumu |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `CustBankAccountId` | nvarchar |  | Müşterinin banka hesabı kodu |
| `CustBillingClassification` | bigint |  | Müşteri fatura sınıfı |
| `CustGroup` | nvarchar |  | Müşteri grubu |
| `CustomerRef` | nvarchar |  | Müşteri referansı |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DeliveryPostalAddress` | bigint |  | Teslimat posta adresi |
| `DeliveryLocation` | bigint |  | Teslimat yeri |
| `DirectDebitMandate` | bigint |  | Doğrudan borçlandırma talimatı |
| `DlvTerm` | nvarchar |  | Teslim koşulu |
| `DocumentDate` | datetime |  | Belge tarihi |
| `DueDate` | datetime |  | Vade tarihi |
| `EInvoiceAccountCode` | nvarchar |  | e-Fatura muhasebe hesap kodu |
| `EnterpriseNumber` | nvarchar |  | Kurum numarası |
| `GiroType` | int |  | Ödeme formu türü |
| `InclTax` | int |  | Vergi dahil |
| `InterCompanyPosted` | int |  | Şirketler arası kayıt yapıldı |
| `InvoiceAccount` | nvarchar |  | Fatura hesabı (faturanın kesildiği cari) |
| `InvoiceDate` | datetime |  | Fatura tarihi |
| `InvoiceId` | nvarchar |  | Fatura numarası |
| `LanguageId` | nvarchar |  | Dil kodu |
| `Listcode` | int |  | AB satış listesi kodu |
| `Log` | nvarchar |  | Günlük kaydı |
| `Name` | nvarchar |  | Ad |
| `numberSequenceGroup` | nvarchar |  | Numara serisi grubu |
| `OneTimeCustomer` | int |  | Tek seferlik müşteri |
| `Payment` | nvarchar |  | Ödeme koşulu |
| `PaymentSched` | nvarchar |  | Ödeme planı |
| `PaymMode` | nvarchar |  | Ödeme yöntemi |
| `PaymSpec` | nvarchar |  | Ödeme belirtimi |
| `Port` | nvarchar |  | Liman |
| `PostalAddress` | bigint |  | Adres (posta) |
| `Posted` | int |  | Kaydedildi |
| `PostingProfile` | nvarchar |  | Kayıt profili |
| `PostponeVAT` | int |  | Vergiyi ertele |
| `PurchOrderFormNum` | nvarchar |  | Satınalma sipariş formu numarası |
| `ReleaseDate` | datetime |  | Serbest bırakma tarihi |
| `SalesId` | nvarchar |  | Satış siparişi numarası |
| `SourceDocumentHeader` | bigint |  | Kaynak belge |
| `SourceDocumentLine` | bigint |  | Kaynak belge satırı kaydı |
| `StatProcId` | nvarchar |  | İstatistik işlem kodu |
| `TaxGroup` | nvarchar |  | Vergi grubu |
| `TaxItemGroup` | nvarchar |  | Stok vergi grubu |
| `TaxWithholdCalculate` | int |  | Stopaj hesapla |
| `Touched` | int |  | Elle değiştirildi (işaret) |
| `TransactionCode` | nvarchar |  | İşlem kodu |
| `TransportationDocument` | bigint |  | Taşıma belgesi |
| `Transport` | nvarchar |  | Taşıma |
| `VATNum` | nvarchar |  | Vergi numarası |
| `WorkerSalesTaker` | bigint |  | Siparişi alan çalışan |
| `WorkflowApprovalState` | int |  | İş akışı onay durumu |
| `WorkflowApprovalStatus` | int |  | İş akışı onay durumu |
| `ExternalInvoiceId` | nvarchar |  | Karşı tarafın fatura numarası |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CashDiscCode` | [`CashDisc`](05-satici.md#cashdisc) | CashDiscCode ile eşleşir |
| `ContactPersonId` | [`ContactPerson`](11-crm.md#contactperson) | ContactPersonId ile eşleşir |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `CustGroup` | [`CustGroup`](#custgroup) | CustGroup ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | RecId ile eşleşir |
| `DlvTerm` | [`DlvTerm`](09-satis.md#dlvterm) | Code ile eşleşir |
| `Payment` | [`PaymTerm`](05-satici.md#paymterm) | PaymTermId ile eşleşir |
| `PaymentSched` | [`PaymSched`](05-satici.md#paymsched) | Name ile eşleşir |
| `PaymMode` | [`CustPaymModeTable`](#custpaymmodetable) | PaymMode ile eşleşir |
| `PostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | RecId ile eşleşir |
| `PostingProfile` | [`CustLedger`](#custledger) | PostingProfile ile eşleşir |
| `SalesId` | [`SalesTable`](09-satis.md#salestable) | SalesId ile eşleşir |
| `SourceDocumentHeader` | [`SourceDocumentHeader`](01-genel-muhasebe.md#sourcedocumentheader) | RecId ile eşleşir |
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | RecId ile eşleşir |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |

## CustInvoiceLine

Serbest metin faturası satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `AmountDetails`, `CustBillingCode`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OrigCountryRegionId` | nvarchar |  | Menşe ülkesi |
| `AccountingDistributionTemplate` | bigint |  | Muhasebe dağılımı şablonu |
| `AmountCur` | numeric |  | İşlem para birimiyle tutar |
| `AssetBookId` | nvarchar |  | Varlık defteri |
| `AssetId` | nvarchar |  | Varlık numarası |
| `BillingCode` | nvarchar |  | Fatura kodu |
| `CorrectedCustInvoiceLine` | bigint |  | Düzeltilen fatura satırı |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `CustInvoiceLineTemplate` | bigint |  | Fatura satırı şablonu |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DeliveryLocation` | bigint |  | Teslimat yeri |
| `Description` | nvarchar |  | Açıklama |
| `EInvoiceAccountCode` | nvarchar |  | e-Fatura muhasebe hesap kodu |
| `InvoiceTxt` | nvarchar |  | Fatura metni |
| `IntrastatCommodity` | bigint |  | Intrastat mal kodu kaydı |
| `LedgerDimension` | bigint |  | Hesap ve boyut birleşimi (LedgerDimension) |
| `LineNum` | numeric |  | Satır numarası |
| `OrigState` | nvarchar |  | Çıkış ili |
| `ParentRecId` | bigint |  | Üst kayıt |
| `Port` | nvarchar |  | Liman |
| `ProjCategoryId` | nvarchar |  | Proje kategorisi |
| `ProjFundingSource` | bigint |  | Proje finansman kaynağı |
| `ProjId` | nvarchar |  | Proje |
| `ProjTransId` | nvarchar |  | Proje hareketi numarası |
| `Quantity` | numeric |  | Adet miktarı |
| `ReasonRefRecId` | bigint |  | Neden kaydı |
| `SourceDocumentLine` | bigint |  | Kaynak belge satırı kaydı |
| `StatProcId` | nvarchar |  | İstatistik işlem kodu |
| `TaxAmount` | numeric |  | Vergi tutarı |
| `TaxAutogenerated` | int |  | Vergi otomatik oluştu |
| `TaxGroup` | nvarchar |  | Vergi grubu |
| `TaxItemGroup` | nvarchar |  | Stok vergi grubu |
| `TaxWithholdGroup` | nvarchar |  | Stopaj grubu |
| `TaxWriteCode` | nvarchar |  | Vergi yazma kodu |
| `TransactionCode` | nvarchar |  | İşlem kodu |
| `Transport` | nvarchar |  | Taşıma |
| `UnitPrice` | numeric |  | Birim fiyat |
| `Weight` | numeric |  | Ağırlık |
| `ItemCodeId` | nvarchar |  | Stok kapsamı kodu |
| `ExternalInvoiceId` | nvarchar |  | Karşı tarafın fatura numarası |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `OrigCountryRegionId` | [`LogisticsAddressCountryRegion`](22-kurulus-adres.md#logisticsaddresscountryregion) | CountryRegionId ile eşleşir |
| `AssetBookId` | [`AssetBookTable`](08-duran-varlik.md#assetbooktable) | BookId ile eşleşir |
| `AssetId` | [`AssetTable`](08-duran-varlik.md#assettable) | AssetId ile eşleşir |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |
| `ProjCategoryId` | [`ProjCategory`](18-proje.md#projcategory) | CategoryId ile eşleşir |
| `ProjFundingSource` | [`ProjFundingSource`](18-proje.md#projfundingsource) | RecId ile eşleşir |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | ProjId ile eşleşir |
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | RecId ile eşleşir |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |

## CustInvoiceTemplate

Yinelenen serbest metin faturası şablonları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `BillingClassification`, `TemplateDescription`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccountingDistributionTemplate` | bigint |  | Muhasebe dağılımı şablonu |
| `CashDiscCode` | nvarchar |  | Nakit indirimi kodu |
| `CashDiscPercent` | numeric |  | Nakit indirimi yüzdesi |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DlvTerm` | nvarchar |  | Teslim koşulu |
| `GiroType` | int |  | Ödeme formu türü |
| `InclTax` | int |  | Vergi dahil |
| `LanguageId` | nvarchar |  | Dil kodu |
| `Listcode` | int |  | AB satış listesi kodu |
| `Payment` | nvarchar |  | Ödeme koşulu |
| `PaymentSched` | nvarchar |  | Ödeme planı |
| `PaymMode` | nvarchar |  | Ödeme yöntemi |
| `PaymSpec` | nvarchar |  | Ödeme belirtimi |
| `PostingProfile` | nvarchar |  | Kayıt profili |
| `TaxGroup` | nvarchar |  | Vergi grubu |
| `TaxItemGroup` | nvarchar |  | Stok vergi grubu |
| `TemplateName` | nvarchar |  | Şablon adı |
| `WorkerSalesTaker` | bigint |  | Siparişi alan çalışan |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CashDiscCode` | [`CashDisc`](05-satici.md#cashdisc) | CashDiscCode ile eşleşir |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `DlvTerm` | [`DlvTerm`](09-satis.md#dlvterm) | Code ile eşleşir |
| `Payment` | [`PaymTerm`](05-satici.md#paymterm) | PaymTermId ile eşleşir |
| `PaymentSched` | [`PaymSched`](05-satici.md#paymsched) | Name ile eşleşir |
| `PaymMode` | [`CustPaymModeTable`](#custpaymmodetable) | PaymMode ile eşleşir |
| `PostingProfile` | [`CustLedger`](#custledger) | PostingProfile ile eşleşir |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |

## CustBankAccount

Müşterinin banka hesapları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `BankCIN`, `CustPaymentTextCode`, `LvDefaultBank`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccountID` | nvarchar |  | Hesap kimliği |
| `AccountNum` | nvarchar |  | Hesap numarası (cari veya hesap kodu) |
| `BankAccountType` | int |  | Banka hesabı türü |
| `BankCodeType` | int |  | Banka kodu türü |
| `BankConstantSymbol` | bigint |  | Sabit sembol (Çekya) |
| `BankContractAccount` | nvarchar |  | Banka sözleşme hesabı |
| `BankGroupId` | nvarchar |  | Banka grubu |
| `BankIBAN` | nvarchar |  | IBAN |
| `CellularPhone` | nvarchar |  | Cep telefonu |
| `ContactPerson` | nvarchar |  | İlgili kişi |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `CustAccount` | nvarchar |  | Müşteri hesabı |
| `Email` | nvarchar |  | E-posta |
| `ExchRate` | numeric |  | Döviz kuru |
| `ExchRateRef` | nvarchar |  | Kur referansı |
| `Location` | bigint |  | Konum |
| `MsgToBank` | nvarchar |  | Bankaya mesaj |
| `Name` | nvarchar |  | Ad |
| `Pager` | nvarchar |  | Çağrı cihazı |
| `Phone` | nvarchar |  | Telefon |
| `PhoneLocal` | nvarchar |  | Dahili telefon |
| `RegistrationNum` | nvarchar |  | Sicil numarası |
| `SMS` | nvarchar |  | SMS numarası |
| `SpecificSymbol` | nvarchar |  | Özel sembol (Çekya) |
| `SWIFTNo` | nvarchar |  | SWIFT kodu |
| `TeleFax` | nvarchar |  | Faks |
| `Telex` | nvarchar |  | Teleks |
| `URL` | nvarchar |  | Web adresi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BankGroupId` | [`BankGroup`](06-banka.md#bankgroup) | BankGroupId ile eşleşir |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `CustAccount` | [`CustTable`](#custtable) | AccountNum ile eşleşir |

## CustDefaultLocation

Müşterinin varsayılan adresleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccountNum` | nvarchar |  | Hesap numarası (cari veya hesap kodu) |
| `PartyLocationRole` | bigint |  | Taraf adresinin amacı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## CustPaymModeTable

Müşteri ödeme yöntemleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ClassIdIn`, `ERFormatMappingID`, `UseGERConfiguration`, `ERModelMappingTable`, `UseGERImport`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccountType` | int |  | Hesap türü |
| `BankCustPaymIdTable` | bigint |  | Müşteri ödeme numarası tanımı |
| `BankTransType` | nvarchar |  | Banka hareket türü |
| `ClassId` | int |  | Sınıf kimliği |
| `ClassIdFileAnalyze` | int |  | Dosya çözümleme sınıfı |
| `ClassIdRemittance` | int |  | Gönderi dosyası sınıfı |
| `ClassIdReturn` | int |  | Dönüş dosyası sınıfı |
| `DimCtrl` | int |  | Boyut denetimi |
| `DimensionAttributeSet` | bigint |  | Finansal boyut kümesi |
| `DimUse` | int |  | Boyutun kullanımı |
| `DiscGraceDays` | int |  | İndirim için ek gün |
| `ExportOnInvoice` | int |  | Faturada ihracat nedeni göster |
| `FurtherPosting` | int |  | İleri kayıt |
| `InterCompanyLedgerDimension` | bigint |  | Şirketler arası hesap |
| `IsSEPA` | int |  | SEPA ödemesi mi? |
| `LastSequenceNumber` | int |  | Son sıra numarası |
| `LastSequenceNumDate` | datetime |  | Son sıra numarası tarihi |
| `LastSequenceNumToday` | int |  | Bugünkü son sıra numarası |
| `Name` | nvarchar |  | Ad |
| `PaymentLedgerDimension` | bigint |  | Ödeme hesabı ve boyutları |
| `PaymentType` | int |  | Ödeme türü |
| `PaymJournalNameId` | nvarchar |  | Ödeme günlüğü adı |
| `PaymMode` | nvarchar |  | Ödeme yöntemi |
| `PaymOnInvoice` | int |  | Faturada ödeme bilgisi |
| `PaymStatus` | int |  | Ödemenin durumu |
| `PaymSumBy` | int |  | Ödemeleri toplama ölçütü |
| `PDCClearingPosting` | int |  | Vadeli çek ara hesap kaydı mı? |
| `TypeOfDraft` | int |  | Senet türü |
| `DirectDebit` | int |  | Doğrudan borçlandırma |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DimensionAttributeSet` | [`DimensionAttributeSet`](02-boyut.md#dimensionattributeset) | RecId ile eşleşir |
| `PaymJournalNameId` | [`LedgerJournalName`](01-genel-muhasebe.md#ledgerjournalname) | JournalName ile eşleşir |

## CustPaymSched

Müşteri ödeme planları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `MCRMiscchargeDist`, `MCRRefRecID`, `MCRRefTableID`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `ExtRecId` | bigint |  | Dış kayıt numarası |
| `ExtTableId` | int |  | Dış tablo numarası |
| `LowestAmount` | numeric |  | En düşük tutar |
| `Name` | nvarchar |  | Ad |
| `Notes` | nvarchar |  | Notlar |
| `NumOfPayment` | int |  | Taksit sayısı |
| `PaymentAmount` | numeric |  | Ödeme tutarı |
| `PaymSchedBy` | int |  | Ödeme planı esası |
| `PeriodUnit` | int |  | Dönem birimi |
| `QtyUnit` | int |  | Miktar birimi |
| `TaxDistribution` | int |  | Vergi dağıtımı |
| `CopyPreciselyToInvoice` | int |  | Faturaya olduğu gibi kopyala |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## CustPaymSchedLine

Müşteri ödeme planının satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `MCRAmountDueChanged`, `MCRContinuityPaymRecID`, `MCRInstallmentPaymRecID`, `MCRPercentChange`, `MCRRetAmount`, `CFMPrepayment`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DiscAmount` | numeric |  | İndirim tutarı |
| `DiscDate` | datetime |  | İndirim tarihi |
| `DueAmount` | numeric |  | Vadesi gelen tutar |
| `DueDate` | datetime |  | Vade tarihi |
| `LineNum` | numeric |  | Satır numarası |
| `MCRShipping` | int |  | Kargo (çağrı merkezi) |
| `ParentRecID` | bigint |  | Üst kayıt |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## CustAging

Müşteri yaşlandırma özeti

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `AgingPeriod1`, `AgingPeriod2`, `AgingPeriod3`, `AgingPeriod4`, `AgingPeriod5`, `AgingPeriod6`, `CustTable`, `FirstNonzeroBalancePeriod`, `StatRepInterval`, `AgingPeriod1ReportingCurrency`, `AgingPeriod2ReportingCurrency`, `AgingPeriod3ReportingCurrency`, `AgingPeriod4ReportingCurrency`, `AgingPeriod5ReportingCurrency`, `AgingPeriod6ReportingCurrency`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AgedBy` | int |  | Yaşlandırma esası |
| `AgingDate` | datetime |  | Yaşlandırma tarihi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## CustAgingLegalEntity

Yaşlandırmanın şirket bazındaki toplamları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `CustAging`, `DisputedTransactionBalanceMst`, `DisputedTransactionCount`, `SourceLegalEntity`, `MSTCurrency`, `AmountDueMstSecondary`, `MSTSecondaryCurrency`, `CredManOldestDebt`, `CredManOverdueAmount`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AmountDueMst` | numeric |  | Vadesi gelen tutar (şirket para birimi) |
| `CreditLimitMst` | numeric |  | Kredi limiti (şirket para birimi) |
| `CreditRemainingMst` | numeric |  | Kalan kredi (şirket para birimi) |
| `OpenOrderBalanceMst` | numeric |  | Açık sipariş bakiyesi (şirket para birimi) |
| `PackingSlipBalanceMst` | numeric |  | İrsaliye bakiyesi (şirket para birimi) |
| `NumOpenInvoices` | int |  | Açık fatura sayısı |
| `LastPaymentDate` | datetime |  | Son ödeme tarihi |
| `LastPaymentAmount` | numeric |  | Son ödeme tutarı |
| `CredManInCreditControl` | int |  | Kredi kontrolünde bekliyor mu? |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## CustAgingLine

Yaşlandırma dilimlerinin tutarları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `CustAgingLegalEntity`, `StatRepIntervalLineName`, `StatRepIntervalLineNum`, `OpenBalanceMstSecondary`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OpenBalanceMst` | numeric |  | Açık bakiye (şirket para birimi) |
| `Position` | int |  | Pozisyon |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## CustCollectionLetterTable

İhtar mektubu tanımları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CollectionLetterCourse` | nvarchar |  | İhtar mektubu sırası |
| `Name` | nvarchar |  | Ad |
| `PaymTermId` | nvarchar |  | Ödeme koşulu kodu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PaymTermId` | [`PaymTerm`](05-satici.md#paymterm) | PaymTermId ile eşleşir |

## CustCollectionLetterLine

İhtar aşamaları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Block` | int |  | Engelle |
| `CollectionLetterCode` | int |  | İhtar mektubu aşaması |
| `CollectionLetterCourse` | nvarchar |  | İhtar mektubu sırası |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `Fee` | numeric |  | Masraf (ücret) |
| `LedgerDimension` | bigint |  | Hesap ve boyut birleşimi (LedgerDimension) |
| `MinAmount` | numeric |  | En düşük tutar |
| `Notes` | nvarchar |  | Notlar |
| `NumOfDays` | int |  | Gün sayısı |
| `TaxItemGroup` | nvarchar |  | Stok vergi grubu |
| `Txt` | nvarchar |  | Açıklama metni |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |

## CustCollectionLetterJour

Gönderilen ihtar mektupları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `JournalPrinted`, `PrintDate`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccountNum` | nvarchar |  | Hesap numarası (cari veya hesap kodu) |
| `Block` | int |  | Engelle |
| `Canceled` | datetime |  | İptal tarihi |
| `CollectionLetterCode` | int |  | İhtar mektubu aşaması |
| `CollectionLetterDate` | datetime |  | İhtar mektubu tarihi |
| `CollectionLetterNum` | nvarchar |  | İhtar mektubu numarası |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `CustBillingClassification` | bigint |  | Müşteri fatura sınıfı |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DueDate` | datetime |  | Vade tarihi |
| `Fee` | numeric |  | Masraf (ücret) |
| `GiroType` | int |  | Ödeme formu türü |
| `LanguageId` | nvarchar |  | Dil kodu |
| `LedgerVoucher` | nvarchar |  | Muhasebe fişi numarası |
| `Name` | nvarchar |  | Ad |
| `Notes` | nvarchar |  | Notlar |
| `NumberSequenceTable` | bigint |  | Numara serisi |
| `PaymId` | nvarchar |  | Ödeme kimliği |
| `PaymTermId` | nvarchar |  | Ödeme koşulu kodu |
| `PostalAddress` | bigint |  | Adres (posta) |
| `PostingProfile` | nvarchar |  | Kayıt profili |
| `SentElectronically` | int |  | Elektronik gönderildi |
| `Status` | int |  | Durum |
| `TaxAmount` | numeric |  | Vergi tutarı |
| `TaxGroup` | nvarchar |  | Vergi grubu |
| `TaxItemGroup` | nvarchar |  | Stok vergi grubu |
| `TaxWriteCode` | nvarchar |  | Vergi yazma kodu |
| `Updated` | datetime |  | Güncellendi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `NumberSequenceTable` | [`NumberSequenceTable`](23-sistem.md#numbersequencetable) | RecId ile eşleşir |
| `PaymTermId` | [`PaymTerm`](05-satici.md#paymterm) | PaymTermId ile eşleşir |
| `PostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | RecId ile eşleşir |
| `PostingProfile` | [`CustLedger`](#custledger) | PostingProfile ile eşleşir |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |

## CustCollectionLetterTrans

İhtar mektubundaki hareketler

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `CollectionLetterIssued`, `CustTransOpenRecId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccountNum` | nvarchar |  | Hesap numarası (cari veya hesap kodu) |
| `CalculationAmount` | numeric |  | Hesaplanan tutar |
| `CollectionLetterCode` | int |  | İhtar mektubu aşaması |
| `CollectionLetterNum` | nvarchar |  | İhtar mektubu numarası |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `CustTransId` | bigint |  | Müşteri hareketi |
| `DueDate` | datetime |  | Vade tarihi |
| `Fee` | int |  | Masraf (ücret) |
| `Invoice` | nvarchar |  | Fatura |
| `RemainAmount` | numeric |  | Kalan tutar |
| `TransDate` | datetime |  | Hareket tarihi |
| `Txt` | nvarchar |  | Açıklama metni |
| `Voucher` | nvarchar |  | Fiş numarası |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |

## CustCollectionsAgent

Tahsilat sorumluları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `AllowShowAllPools`, `DefaultCustomerPool`, `DirPartyRelationship`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## CustCollectionsPool

Tahsilat müşteri havuzları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `Name` | nvarchar |  | Ad |
| `QueryPacked` | varbinary |  | Paketlenmiş sorgu |
| `Type` | int |  | Tür |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## CustInterest

Faiz kodları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `CustInterestType`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `InterestCode` | nvarchar |  | Faiz kodu |
| `Txt` | nvarchar |  | Açıklama metni |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## CustInterestVersion

Faiz kodunun geçerlilik sürümleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CustInterest` | bigint |  | Müşteri faizi |
| `GraceDays` | int |  | Ek süre (gün) |
| `ValidFrom` | datetime |  | Geçerlilik başlangıcı |
| `ValidTo` | datetime |  | Geçerlilik sonu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CustInterest` | [`CustInterest`](#custinterest) | RecId ile eşleşir |

## CustInterestJour

Faiz notu başlığı

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `FeeAdjustmentStatus`, `FeeLastAdjustmentInvoice`, `FeeVoucher`, `FeeWriteOffAmount`, `GiroAccountId`, `InterestCalcAccountChoice`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccountNum` | nvarchar |  | Hesap numarası (cari veya hesap kodu) |
| `Block` | int |  | Engelle |
| `Canceled` | datetime |  | İptal tarihi |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `CustBillingClassification` | bigint |  | Müşteri fatura sınıfı |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `Fee` | numeric |  | Masraf (ücret) |
| `FromDate` | datetime |  | Başlangıç günü |
| `GiroType` | int |  | Ödeme formu türü |
| `InterestNote` | nvarchar |  | Faiz notu |
| `LanguageId` | nvarchar |  | Dil kodu |
| `Name` | nvarchar |  | Ad |
| `Notes` | nvarchar |  | Notlar |
| `NumberSequenceTable` | bigint |  | Numara serisi |
| `PaymId` | nvarchar |  | Ödeme kimliği |
| `PostalAddress` | bigint |  | Adres (posta) |
| `PostingProfile` | nvarchar |  | Kayıt profili |
| `Printed` | int |  | Yazdırıldı |
| `Status` | int |  | Durum |
| `TaxAmount` | numeric |  | Vergi tutarı |
| `TaxGroup` | nvarchar |  | Vergi grubu |
| `TaxItemGroup` | nvarchar |  | Stok vergi grubu |
| `TaxWriteCode` | nvarchar |  | Vergi yazma kodu |
| `ToDate` | datetime |  | Bitiş günü |
| `Updated` | datetime |  | Güncellendi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `NumberSequenceTable` | [`NumberSequenceTable`](23-sistem.md#numbersequencetable) | RecId ile eşleşir |
| `PostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | RecId ile eşleşir |
| `PostingProfile` | [`CustLedger`](#custledger) | PostingProfile ile eşleşir |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |

## CustInterestTrans

Faiz notunun satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `AdjustmentStatus`, `CalcFrom`, `InterestCalculate`, `LastAdjustmentInvoice`, `WriteOffAmount`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `CustInvoiceLineIdRef` | bigint |  | Müşteri faturası satırının kaydı |
| `CustTransId` | bigint |  | Müşteri hareketi |
| `DueDate` | datetime |  | Vade tarihi |
| `GeneralJournalEntry` | bigint |  | Muhasebe fişi |
| `InterestAmount` | numeric |  | Faiz tutarı |
| `InterestDays` | int |  | Faiz günü |
| `InterestNote` | nvarchar |  | Faiz notu |
| `InterestPercent` | numeric |  | Faiz yüzdesi |
| `Invoice` | nvarchar |  | Fatura |
| `InvoiceAmount` | numeric |  | Fatura tutarı |
| `LineNum` | numeric |  | Satır numarası |
| `Notes` | nvarchar |  | Notlar |
| `RemainAmount` | numeric |  | Kalan tutar |
| `TransDate` | datetime |  | Hareket tarihi |
| `Txt` | nvarchar |  | Açıklama metni |
| `Voucher` | nvarchar |  | Fiş numarası |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `GeneralJournalEntry` | [`GeneralJournalEntry`](01-genel-muhasebe.md#generaljournalentry) | RecId ile eşleşir |

## CustBillOfExchangeJour

Alacak senetleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ApprovalDate` | datetime |  | Onay tarihi |
| `BillOfExchangeId` | nvarchar |  | Alacak senedi numarası |
| `BillOfExchangeSeqNum` | int |  | Alacak senedi sıra numarası |
| `CustAccount` | nvarchar |  | Müşteri hesabı |
| `DocumentDate` | datetime |  | Belge tarihi |
| `DocumentNum` | nvarchar |  | Belge numarası |
| `DueDate` | datetime |  | Vade tarihi |
| `LedgerJournalTransRecId` | bigint |  | Günlük satırının kaydı |
| `Open` | int |  | Açık |
| `RemittanceDate` | datetime |  | Bankaya gönderme tarihi |
| `Status` | int |  | Durum |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CustAccount` | [`CustTable`](#custtable) | AccountNum ile eşleşir |

## CustBillOfExchangeTrans

Alacak senedi hareketleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ProtestReason`, `RemittedToBankAccountId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AmountCur` | numeric |  | İşlem para birimiyle tutar |
| `BankRemittanceType` | int |  | Banka gönderi türü |
| `BillOfExchangeId` | nvarchar |  | Alacak senedi numarası |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `CustAccount` | nvarchar |  | Müşteri hesabı |
| `DueDate` | datetime |  | Vade tarihi |
| `SeqNum` | int |  | Sıra no |
| `Status` | int |  | Durum |
| `TransDate` | datetime |  | Hareket tarihi |
| `Voucher` | nvarchar |  | Fiş numarası |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `CustAccount` | [`CustTable`](#custtable) | AccountNum ile eşleşir |

## CustDirectDebitMandate

Doğrudan borçlandırma talimatları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `BankSubmissionDaysFirst`, `BankSubmissionDaysRecurring`, `CustomerAddress`, `ExpectedUsageCount`, `IsFirst`, `MandatePaymentType`, `MandateScheme`, `PreviousIBAN`, `SignatureLocation`, `UsageCount`, `LastLogNum`, `CreditorBankAccount`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BankAccount` | nvarchar |  | Banka hesabı |
| `CancellationDate` | datetime |  | İptal tarihi (talimat) |
| `CustAccount` | nvarchar |  | Müşteri hesabı |
| `ExpirationDate` | datetime |  | Geçerlilik bitiş tarihi |
| `MandateReference` | nvarchar |  | Talimat numarası |
| `PrenotificationDaysFirst` | int |  | İlk ön bildirim süresi (gün) |
| `PrenotificationDaysRecurring` | int |  | Sonraki ön bildirim süresi (gün) |
| `SignatureDate` | datetime |  | İmza tarihi |
| `Status` | int |  | Durum |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CustAccount` | [`CustTable`](#custtable) | AccountNum ile eşleşir |

## CustDispute

Müşteri itirazları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `CustTrans`, `TransactionBalance`, `IsAutomaticUpdate`, `LastPayment`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ReasonTableRef` | bigint |  | Neden referans kaydı |
| `Status` | int |  | Durum |
| `StatusChangedDate` | datetime |  | Durum değişiklik tarihi |
| `FollowUpDate` | datetime |  | Takip tarihi |
| `AmountCur` | numeric |  | İşlem para birimiyle tutar |
| `TransactionCurrency` | nvarchar |  | İşlem para birimi |
| `Note` | nvarchar |  | Not |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ReasonTableRef` | [`ReasonTableRef`](01-genel-muhasebe.md#reasontableref) | RecId ile eşleşir |

## CustStatisticsGroup

Müşteri istatistik grupları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `CustStatisticsGroup`, `StatGroupName`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## CustVendExternalItem

Müşteri ve satıcının stok kodları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ABCCategory`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CustVendRelation` | nvarchar |  | Cari ilişkisi (müşteri veya satıcı) |
| `Description` | nvarchar |  | Açıklama |
| `ExternalItemId` | nvarchar |  | Karşı tarafın stok kodu |
| `ExternalItemTxt` | nvarchar |  | Dış stok açıklaması |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `ItemId` | nvarchar |  | Stok kodu |
| `ModuleType` | int |  | Modül türü |
| `SHA256Hash` | nvarchar |  | Kaydı hızlı bulmak için SHA-256 özeti |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |

## CustVendItemGroup

Dış stok kodu grupları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GroupId` | nvarchar |  | Grup kodu |
| `Module` | int |  | Modül |
| `Name` | nvarchar |  | Ad |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## CustParameters

Alacaklar parametreleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `AccountConsumption`, `AccountPositions`, `AccountRevenue`, `AdjustmentDateToUse`, `B2BSchemeBankSubmissionDaysFirst`, `B2BSchemeBankSubmissionDaysRecurring`, `BillsJournalsValidations`, `CancelPaymentReasonReq`, `CollectionLetterCodeUpdate`, `CollectionLetterIgnoreCreditTransactionCodes`, `CollectionLetterGenerationLevel`, `CollectionsExcludeDisputedTransactions`, `CollectionsGeneralSysEmailId`, `CollectionsOMTeam`, `CollectionsSalespersonSysEmailId`, `CollectionsStatementSysEmailId`, `CollectionsStatRepInterval`, `CollectionsWriteOffLedgerJournalName`, `CollectionsWriteOffReasonTable`, `CollectionsWriteOffSeparateSalesTax`, `Cor1SchemeBankSubmissionDaysFirst`, `Cor1SchemeBankSubmissionDaysRecurring`, `CoreSchemeBankSubmissionDaysFirst`, `CoreSchemeBankSubmissionDaysRecurring`, `CreditCardCostCenterDimensionAttribute`, `CreditCardEstShippingChargeMax`, `CreditCardEstShippingChargeType`, `CreditCardEstShippingChargeValue`, `CreditCardNotes`, `CreditCardPostingAccountType`, `CreditCardPostingBankTransactionType`, `CreditCardPostingLedgerDimension`, `CreditCardPreapprovalLastNoOfDays`, `CreditCardPreAuthorization`, `CreditLimitCheckFreeInvoice`, `CreditLimitCheckSales`, `CreditNoteReasonReq`, `CustInterestCalc`, `CustNameFromVATNum`, `DefaultCust`, `EnableProject`, `InvoiceLinePriority`, `InvoiceReferenceNumberSequenceTable`, `MandateDefaultExpirationMonths`, `MarkOpenInvoiceLine`, `MaximumWaiveDays`, `MCRDefaultDimensionHierarchy`, `MinimumWaiveDays`, `MinRefund`, `PackagingWeightOnInvoice`, `PKWiUCodeRequirement`, `PostingProfileBills`, `PostingProfileBillsEndorsed`, `PostingProfileBillsProtested`, `PostingProfileBillsRemitCollection`, `PostingProfileBillsRemitDiscount`, `ProjLedgerAllowEdit`, `ProrationType`, `ReturnOrdersReasonReq`, `RTax25BadDebtReserveLedgerDimension`, `RTax25ProfitTable`, `RTax25ReceiptPct`, `RTax25UnrealisedExpenseLedgerDimension`, `SalesCycle`, `SpanBillingCodeAcrossInvoices`, `TAMDeductionRequireFullSettle`, `TAMDeductionType`, `TAMRebatePosting`, `TransReversalReasonReq`, `UsePriorityOnAutoSettlement`, `UseSettlementPriority`, `FreeTextInvoiceTimezonePreference`, `EnableReturnPostingProfiles`, `CustAgingSnapshotBatchLimit`, `CustTableChangeProposalIsEnabled`, `CustTableChangeProposalDataEntityBehavior`, `DefaultFilterForCustomerTransactions`, `SalesBookFormatMappingID`, `SalesBookAdditionalListFormatMappingID`, `RTax25DebtModel`, `RTax25DebtModelTax`, `EnableSingleLineTaxAdjustment`, `SuppressDepreciationOfPaymentSection`, `CheckForOverlapsAndGaps`, `CustCollectionManagerEnablePerfImprove`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PostingProfile` | nvarchar |  | Kayıt profili |
| `InvoicePeriod` | nvarchar |  | Fatura dönemi |
| `AccountDisc` | int |  | İndirim hesabı |
| `AutomaticTotalDiscount` | int |  | Toplam indirimi otomatik hesapla |
| `AutoSettle` | int |  | Otomatik kapatma |
| `BankCustPaymIdTable` | bigint |  | Müşteri ödeme numarası tanımı |
| `BudgetSettle` | nvarchar |  | Bütçe kapatıldı |
| `CashDisc` | int |  | Nakit indirimi |
| `CashDiscForCreditNote` | int |  | Alacak dekontunda nakit indirimi |
| `CashDiscForPartialPaym` | int |  | Kısmi ödemede nakit indirimi |
| `CashDiscVAT` | int |  | Nakit indiriminin vergisi |
| `ClearingLedgerDimension` | bigint |  | Takas (geçiş) hesabı |
| `CreditError` | int |  | Kredi denetimi hatası |
| `CreditInvoicingReport` | int |  | Alacak dekontu raporu |
| `CreditLineError` | int |  | Satırda kredi hatası |
| `CreditMaxCheck` | int |  | Kredi limiti zorunlu |
| `DoPrintTransportationDocument` | int |  | Taşıma belgesi yazdır |
| `Due2Payment` | nvarchar |  | Vadeden ödemeye geçen gün |
| `DueToTransDate` | int |  | Son hareket tarihi |
| `Invoice2Due` | nvarchar |  | Faturadan vadeye geçen gün |
| `Key` | int |  | Anahtar |
| `MandatoryInvoiceVATNum` | int |  | Faturada vergi numarası zorunlu |
| `MandatoryItemTaxGroup` | int |  | Stok vergi grubu zorunlu |
| `MandatoryTaxGroup` | int |  | Vergi grubu zorunlu |
| `MandatoryVATNum` | int |  | Vergi numarası zorunlu |
| `MatchedPackingSlipsInquiry` | int |  | Eşleşen irsaliyeler |
| `MaxMSTDiff` | numeric |  | En yüksek fark (şirket para birimi) |
| `MaxMSTOverUnder` | numeric |  | En yüksek fazla veya eksik ödeme |
| `MixedPayment` | int |  | Karma ödeme |
| `PrenotificationDaysFirst` | int |  | İlk ön bildirim süresi (gün) |
| `PrenotificationDaysRecurring` | int |  | Sonraki ön bildirim süresi (gün) |
| `PrepaymentPostingProfile` | nvarchar |  | Avans kayıt profili |
| `TaxOnPrepayment` | int |  | Avansta vergi |
| `UseFiscalInvoiceAccount` | int |  | Mali fatura hesabı mı kullanılsın? |
| `MCREnablePriceDetails` | int |  | Fiyat ayrıntılarını aç |
| `EnableCancelPostingProfiles` | int |  | İptal edilen kayıt profillerini kullan |
| `EditCashDiscountsWhenDueDateChanged` | int |  | Vade değişince nakit indirimini de değiştir |
| `SettlementWriteOffEnabled` | int |  | Kapatmada silme açık |
| `SettlementWriteOffLedgerDimension` | bigint |  | Kapatmada silme hesabı |
| `SettlementWriteOffReasonCode` | nvarchar |  | Kapatmada silme nedeni |
| `SettlementWriteOffJournalName` | nvarchar |  | Kapatmada silme günlüğü |
| `BypassValidationOfAccountingDistributions` | int |  | Muhasebe dağılımı doğrulamasını atla |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PostingProfile` | [`CustLedger`](#custledger) | PostingProfile ile eşleşir |

## CustBillingCode

Serbest metin faturasının fatura kodları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BillingCode` | nvarchar |  | Fatura kodu |
| `Description` | nvarchar |  | Açıklama |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## CustWriteOffFinancialReasonsSetup

Alacak silme nedenleri

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Company` | nvarchar |  | Şirket |
| `Reason` | nvarchar |  | Neden |
| `Description` | nvarchar |  | Açıklama |
| `IsDefault` | int |  | Varsayılan mı? |
| `WriteOffLedgerDimension` | bigint |  | Silme hesabı |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## CredManCreditLimitCustGroup

Kredi yönetimi müşteri grupları

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CreditLimitId` | nvarchar |  | Kredi limiti kodu |
| `CreditMax` | numeric |  | Kredi limiti |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `Description` | nvarchar |  | Açıklama |
| `ExpiryDate` | datetime |  | Son kullanma tarihi |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |

## CredManCustRiskScore

Müşteri risk puanları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `RiskScoreGroupId`, `NumericValue`, `IsNumericValue`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CustAccount` | nvarchar |  | Müşteri hesabı |
| `Value` | nvarchar |  | Değer |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CustAccount` | [`CustTable`](#custtable) | AccountNum ile eşleşir |

## CredManAccountStatusTable

Kredi yönetimi hesap durumları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `CustAccountStatusDescription`, `CustAccountStatusId`, `CustBlocked`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## CredManCreditLimitAdjTable

Kredi limiti düzeltmesi başlığı

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `AdjustmentType` | int |  | Düzeltme türü |
| `JournalId` | nvarchar |  | Günlük |
| `Posted` | int |  | Kaydedildi |
| `PostedDate` | datetime |  | Kaydetme tarihi |
| `Status` | int |  | Durum |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## CredManCreditLimitAdjTrans

Kredi limiti düzeltmesi satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `CreditMaxNew`, `CreditLimitAdvanced`, `CustCreditMaxAltNew`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CreditLimitId` | nvarchar |  | Kredi limiti kodu |
| `CreditMax` | numeric |  | Kredi limiti |
| `CustAccount` | nvarchar |  | Müşteri hesabı |
| `ExpiryDate` | datetime |  | Son kullanma tarihi |
| `FromDate` | datetime |  | Başlangıç günü |
| `JournalId` | nvarchar |  | Günlük |
| `LineNum` | numeric |  | Satır numarası |
| `Status` | int |  | Durum |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CustAccount` | [`CustTable`](#custtable) | AccountNum ile eşleşir |

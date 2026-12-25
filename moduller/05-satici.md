# Satıcı ve Borçlar Modülü

[← Ana sayfa](../README.md) · 37 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`VendTable`](#vendtable) | Satıcı (tedarikçi) kartı | 102 |
| [`VendGroup`](#vendgroup) | Satıcı grupları | 8 |
| [`VendTrans`](#vendtrans) | Satıcı hareketleri | 92 |
| [`VendTransOpen`](#vendtransopen) | Satıcının açık kalemleri ve vadeleri | 22 |
| [`VendSettlement`](#vendsettlement) | Satıcı hareketlerinin kapatılması | 35 |
| [`VendTransCashDisc`](#vendtranscashdisc) | Satıcı açık kalemlerinin nakit indirimi | 10 |
| [`VendLedger`](#vendledger) | Satıcı kayıt profilleri | 7 |
| [`VendLedgerAccounts`](#vendledgeraccounts) | Satıcı kayıt profilinin muhasebe hesapları | 8 |
| [`VendInvoiceJour`](#vendinvoicejour) | Satıcı faturası başlığı (kaydedilmiş) | 84 |
| [`VendInvoiceTrans`](#vendinvoicetrans) | Satıcı faturası satırları | 84 |
| [`VendInvoicePurchLink`](#vendinvoicepurchlink) | Fatura ile satınalma siparişi bağlantısı | 10 |
| [`VendInvoiceInfoTable`](#vendinvoiceinfotable) | Bekleyen satıcı faturası başlığı | 88 |
| [`VendInvoiceInfoLine`](#vendinvoiceinfoline) | Bekleyen satıcı faturası satırları | 67 |
| [`VendInvoiceInfoSubTable`](#vendinvoiceinfosubtable) | Bekleyen faturaya bağlı siparişler | 6 |
| [`VendInvoiceMatching`](#vendinvoicematching) | Fatura eşleştirme sonucu | 6 |
| [`VendInvoiceMatchingLine`](#vendinvoicematchingline) | Fatura eşleştirme sonucunun satırları | 11 |
| [`VendInvoicePackingSlipQuantityMatch`](#vendinvoicepackingslipquantitymatch) | Fatura ile irsaliye miktarlarının eşleşmesi | 2 |
| [`VendBankAccount`](#vendbankaccount) | Satıcının banka hesapları | 32 |
| [`VendDefaultLocation`](#venddefaultlocation) | Satıcının varsayılan adresleri | 4 |
| [`VendPaymModeTable`](#vendpaymmodetable) | Satıcı ödeme yöntemleri | 30 |
| [`VendPaymSched`](#vendpaymsched) | Satıcı ödeme planları | 17 |
| [`VendPaymSchedLine`](#vendpaymschedline) | Satıcı ödeme planının satırları | 10 |
| [`VendPromissoryNoteJour`](#vendpromissorynotejour) | Borç senetleri | 13 |
| [`VendPromissoryNoteTrans`](#vendpromissorynotetrans) | Borç senedi hareketleri | 12 |
| [`VendParameters`](#vendparameters) | Borçlar parametreleri | 42 |
| [`PurchPrepayTable`](#purchprepaytable) | Satınalma avansı tanımı | 10 |
| [`PaymTerm`](#paymterm) | Ödeme koşulları | 22 |
| [`CashDisc`](#cashdisc) | Nakit indirimi kodları | 10 |
| [`PaymSched`](#paymsched) | Ödeme planı tanımları | 12 |
| [`PaymDay`](#paymday) | Ödeme günü tanımları | 4 |
| [`PaymDayLine`](#paymdayline) | Ödeme günleri | 6 |
| [`MarkupTable`](#markuptable) | Masraf kodları | 13 |
| [`MarkupTrans`](#markuptrans) | Belgelere eklenen masraflar | 36 |
| [`MarkupGroup`](#markupgroup) | Masraf grupları | 5 |
| [`MarkupAutoTable`](#markupautotable) | Otomatik masraf kuralları | 10 |
| [`MarkupAutoLine`](#markupautoline) | Otomatik masraf kuralının satırları | 17 |
| [`SpecTrans`](#spectrans) | Kapatılmak üzere işaretlenen kalemler | 11 |

## VendTable

Satıcı (tedarikçi) kartı

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `LvPaymTransCodes`, `SecondTIN`, `Tax1099NameChoice`, `Tax1099RegNum`, `Tax1099Reports`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TaxWithholdGroup` | nvarchar |  | Stopaj grubu |
| `ResidenceForeignCountryRegionId` | nvarchar |  | Yabancı ikamet ülkesi |
| `PaymTermId` | nvarchar |  | Ödeme koşulu kodu |
| `LineDisc` | nvarchar |  | Satır indirimi |
| `AccountNum` | nvarchar |  | Hesap numarası (cari veya hesap kodu) |
| `BankAccount` | nvarchar |  | Banka hesabı |
| `BankCentralBankPurposeCode` | nvarchar |  | Merkez bankası amaç kodu |
| `BankCentralBankPurposeText` | nvarchar |  | Merkez bankası amaç metni |
| `BidOnly` | int |  | Yalnızca teklif |
| `BirthPlace` | nvarchar |  | Doğum yeri |
| `Blocked` | int |  | Bloke durumu |
| `BlockedReleaseDate` | datetime |  | Blokenin kalkacağı tarih |
| `CashDisc` | nvarchar |  | Nakit indirimi |
| `ChangeRequestAllowOverride` | int |  | Değişiklik yönetimi ayarı değiştirilebilir |
| `ChangeRequestEnabled` | int |  | Değişiklik yönetimi açık |
| `ChangeRequestOverride` | int |  | Değişiklik yönetimi ayarını geçersiz kıl |
| `CISCompanyRegNum` | nvarchar |  | İnşaat stopajı şirket sicil numarası (Birleşik Krallık) |
| `CISNationalInsuranceNum` | nvarchar |  | İnşaat stopajı sigorta numarası (Birleşik Krallık) |
| `CISStatus` | int |  | İnşaat stopajı durumu (Birleşik Krallık) |
| `CISUniqueTaxPayerRef` | nvarchar |  | İnşaat stopajı vergi mükellefi numarası (Birleşik Krallık) |
| `CISVerificationDate` | datetime |  | İnşaat stopajı doğrulama tarihi (Birleşik Krallık) |
| `CISVerificationNum` | nvarchar |  | İnşaat stopajı doğrulama numarası (Birleşik Krallık) |
| `ClearingPeriod` | nvarchar |  | Takas süresi |
| `CompanyChainId` | nvarchar |  | Şirket zinciri |
| `CompanyIdSiret` | nvarchar |  | SIRET işyeri numarası (Fransa) |
| `CompanyNAFCode` | bigint |  | Faaliyet kodu, NAF (Fransa) |
| `ContactPersonId` | nvarchar |  | İlgili kişi kodu |
| `CreditMax` | numeric |  | Kredi limiti |
| `CreditRating` | nvarchar |  | Kredi derecesi |
| `Currency` | nvarchar |  | Para birimi |
| `DBA` | nvarchar |  | Ticari unvan |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DefaultInventStatusId` | nvarchar |  | Varsayılan stok durumu |
| `DestinationCodeId` | nvarchar |  | Varış yeri kodu |
| `DisabledOwned` | int |  | Sahibi engelli mi? (ABD) |
| `DlvMode` | nvarchar |  | Teslim şekli |
| `DlvTerm` | nvarchar |  | Teslim koşulu |
| `EndDisc` | nvarchar |  | Fatura altı indirim |
| `EthnicOriginId` | nvarchar |  | Etnik köken kodu (ABD) |
| `FactoringAccount` | nvarchar |  | Faktoring hesabı |
| `FATCAFilingRequirement` | int |  | FATCA bildirimi gerekli mi? (ABD) |
| `FemaleOwned` | int |  | Sahibi kadın mı? (ABD) |
| `FiscalCode` | nvarchar |  | Mali kod |
| `ForeignEntityIndicator` | int |  | Yabancı kuruluş mu? |
| `FreightZone` | nvarchar |  | Navlun bölgesi |
| `HUBZone` | int |  | HUBZone işletmesi mi? (ABD) |
| `InclTax` | int |  | Vergi dahil |
| `InventLocation` | nvarchar |  | Depo kaydı |
| `InventSiteId` | nvarchar |  | Site (tesis) |
| `InvoiceAccount` | nvarchar |  | Fatura hesabı (faturanın kesildiği cari) |
| `ItemBuyerGroupId` | nvarchar |  | Alıcı grubu kodu |
| `LineOfBusinessId` | nvarchar |  | İş kolu |
| `LocallyOwned` | int |  | Yerel işletme mi? (ABD) |
| `MainContactWorker` | bigint |  | Ana ilgili çalışan |
| `MarkupGroup` | nvarchar |  | Masraf grubu |
| `MatchingPolicy` | int |  | Eşleştirme ilkesi |
| `Memo` | nvarchar |  | Not alanı |
| `MinorityOwned` | int |  | Azınlık işletmesi mi? (ABD) |
| `MultiLineDisc` | nvarchar |  | Çok satırlı indirim |
| `NameControl` | nvarchar |  | Vergi idaresi ad denetim kodu (ABD) |
| `numberSequenceGroup` | nvarchar |  | Numara serisi grubu |
| `OffsetAccountType` | int |  | Karşı hesap türü |
| `OffsetLedgerDimension` | bigint |  | Karşı hesap ve boyut birleşimi |
| `OneTimeVendor` | int |  | Tek seferlik satıcı |
| `OrganizationNumber` | nvarchar |  | Kuruluş numarası |
| `OrgId` | nvarchar |  | Kuruluş kimliği |
| `Party` | bigint |  | Taraf (kişi veya kuruluş kaydı) |
| `PaymDayId` | nvarchar |  | Ödeme günü |
| `PaymId` | nvarchar |  | Ödeme kimliği |
| `PaymMode` | nvarchar |  | Ödeme yöntemi |
| `PaymSched` | nvarchar |  | Ödeme planı kodu |
| `PaymSpec` | nvarchar |  | Ödeme belirtimi |
| `PriceGroup` | nvarchar |  | Fiyat grubu |
| `PurchAmountPurchaseOrder` | int |  | Satınalma siparişi tutarı |
| `PurchCalendarId` | nvarchar |  | Satınalma takvimi |
| `PurchPoolId` | nvarchar |  | Satınalma sipariş havuzu |
| `SegmentId` | nvarchar |  | Bölüm (segment) |
| `SmallBusiness` | int |  | Küçük işletme mi? |
| `SubsegmentId` | nvarchar |  | Alt bölüm (alt segment) |
| `SuppItemGroupId` | nvarchar |  | Ek ürün grubu |
| `TAMRebateGroupID` | nvarchar |  | Satıcı ciro primi grubu |
| `Tax1099Fields` | bigint |  | 1099 formundaki kutu (ABD) |
| `TaxGroup` | nvarchar |  | Vergi grubu |
| `TaxIDType` | int |  | Vergi numarası türü |
| `TaxWithholdCalculate` | int |  | Stopaj hesapla |
| `UseCashDisc` | int |  | Nakit indirimini kullan |
| `VATNum` | nvarchar |  | Vergi numarası |
| `VendExceptionGroup` | bigint |  | Satıcı istisna grubu |
| `VendGroup` | nvarchar |  | Satıcı grubu |
| `VendItemGroupId` | nvarchar |  | Satıcı stok grubu |
| `VendPriceToleranceGroupId` | nvarchar |  | Satıcı fiyat tolerans grubu |
| `VeteranOwned` | int |  | Sahibi gazi mi? (ABD) |
| `W9` | int |  | W-9 formu alındı mı? (ABD) |
| `W9Included` | int |  | W-9 formu denetlensin mi? (ABD) |
| `YourAccountNum` | nvarchar |  | Karşı taraftaki hesap numaramız |
| `VendVendorCollaborationType` | int |  | Satıcı iş birliği türü |
| `BirthDate` | datetime |  | Doğum tarihi |
| `EnterpriseCode` | nvarchar |  | Kurum kodu |
| `WorkflowState` | int |  | İş akışı durumu |
| `CXMLOrderEnable` | int |  | Siparişler cXML ile gönderilsin mi? |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PaymTermId` | [`PaymTerm`](#paymterm) | PaymTermId ile eşleşir |
| `CashDisc` | [`CashDisc`](#cashdisc) | CashDiscCode ile eşleşir |
| `ContactPersonId` | [`ContactPerson`](11-crm.md#contactperson) | ContactPersonId ile eşleşir |
| `Currency` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `DlvMode` | [`DlvMode`](09-satis.md#dlvmode) | Code ile eşleşir |
| `DlvTerm` | [`DlvTerm`](09-satis.md#dlvterm) | Code ile eşleşir |
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | SiteId ile eşleşir |
| `ItemBuyerGroupId` | [`InventBuyerGroup`](13-urun.md#inventbuyergroup) | Group ile eşleşir |
| `MarkupGroup` | [`MarkupGroup`](#markupgroup) | GroupId ile eşleşir |
| `OffsetLedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |
| `Party` | [`DirPartyTable`](22-kurulus-adres.md#dirpartytable) | RecId ile eşleşir |
| `PaymMode` | [`VendPaymModeTable`](#vendpaymmodetable) | PaymMode ile eşleşir |
| `PaymSched` | [`PaymSched`](#paymsched) | Name ile eşleşir |
| `PriceGroup` | [`PriceDiscGroup`](10-fiyat.md#pricediscgroup) | GroupId ile eşleşir |
| `PurchCalendarId` | [`WorkCalendarTable`](16-uretim.md#workcalendartable) | CalendarId ile eşleşir |
| `PurchPoolId` | [`PurchPool`](12-satinalma.md#purchpool) | PurchPoolId ile eşleşir |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `VendGroup` | [`VendGroup`](#vendgroup) | VendGroup ile eşleşir |

## VendGroup

Satıcı grupları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ClearingPeriod` | nvarchar |  | Takas süresi |
| `Name` | nvarchar |  | Ad |
| `PaymTermId` | nvarchar |  | Ödeme koşulu kodu |
| `TaxGroupId` | nvarchar |  | Vergi grubu kodu |
| `VendGroup` | nvarchar |  | Satıcı grubu |
| `VendAccountNumSeq` | bigint |  | Satıcı numarası serisi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PaymTermId` | [`PaymTerm`](#paymterm) | PaymTermId ile eşleşir |
| `TaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |

## VendTrans

Satıcı hareketleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PostingProfile` | nvarchar |  | Kayıt profili |
| `AccountingEvent` | bigint |  | Muhasebe olayı |
| `AccountNum` | nvarchar |  | Hesap numarası (cari veya hesap kodu) |
| `AmountCur` | numeric |  | İşlem para birimiyle tutar |
| `AmountMST` | numeric |  | Şirket para birimiyle tutar |
| `Approved` | int |  | Onaylandı |
| `ApprovedDate` | datetime |  | Onaylanma tarihi |
| `Approver` | bigint |  | Onaylayan |
| `Arrival` | int |  | Varış |
| `BankCentralBankPurposeCode` | nvarchar |  | Merkez bankası amaç kodu |
| `BankCentralBankPurposeText` | nvarchar |  | Merkez bankası amaç metni |
| `BankLCImportLine` | bigint |  | İthalat akreditifi satırı |
| `BankRemittanceFileId` | nvarchar |  | Banka gönderi dosyası |
| `Cancel` | int |  | İptal |
| `CashDiscBaseDate` | datetime |  | Nakit indiriminin başladığı tarih |
| `CashDiscCode` | nvarchar |  | Nakit indirimi kodu |
| `Closed` | datetime |  | Kapanış tarihi |
| `CompanyBankAccountId` | nvarchar |  | Şirketin banka hesabı |
| `Correct` | int |  | Düzeltme mi? |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DocumentDate` | datetime |  | Belge tarihi |
| `DocumentNum` | nvarchar |  | Belge numarası |
| `DueDate` | datetime |  | Vade tarihi |
| `EUROTriangulation` | int |  | Euro üzerinden çapraz kur |
| `ExchAdjustment` | numeric |  | Kur farkı |
| `ExchAdjustmentReporting` | numeric |  | Kur farkı (raporlama para birimi) |
| `ExchRate` | numeric |  | Döviz kuru |
| `ExchRateSecond` | numeric |  | İkinci kur |
| `FixedExchRate` | int |  | Sabit kur |
| `Invoice` | nvarchar |  | Fatura |
| `InvoiceProject` | int |  | Proje faturası |
| `InvoiceReleaseDate` | datetime |  | Faturanın serbest kalacağı tarih |
| `JournalNum` | nvarchar |  | Günlük numarası |
| `LastExchAdj` | datetime |  | Son kur değerleme tarihi |
| `LastExchAdjRate` | numeric |  | Son değerleme kuru |
| `LastExchAdjRateReporting` | numeric |  | Son değerleme kuru (raporlama) |
| `LastExchAdjVoucher` | nvarchar |  | Son kur değerleme fişi |
| `LastSettleAccountNum` | nvarchar |  | Son kapatmadaki hesap |
| `LastSettleCompany` | nvarchar |  | Son kapatmadaki şirket |
| `LastSettleDate` | datetime |  | Son kapatma tarihi |
| `LastSettleVoucher` | nvarchar |  | Son kapatma fişi |
| `OffsetRecid` | bigint |  | Karşı hareketin kaydı |
| `PaymId` | nvarchar |  | Ödeme kimliği |
| `PaymMode` | nvarchar |  | Ödeme yöntemi |
| `PaymReference` | nvarchar |  | Ödeme referans numarası |
| `PaymSpec` | nvarchar |  | Ödeme belirtimi |
| `PaymTermId` | nvarchar |  | Ödeme koşulu kodu |
| `PostingChangeVoucher` | nvarchar |  | Kayıtta fiş değişimi |
| `PostingProfileApprove` | nvarchar |  | Onay kayıt profili |
| `PostingProfileCancel` | nvarchar |  | İptal kayıt profili |
| `PostingProfileClose` | nvarchar |  | Kapatma kayıt profili |
| `PostingProfileReOpen` | nvarchar |  | Yeniden açma kayıt profili |
| `Prepayment` | int |  | Avans (peşin ödeme) |
| `PromissoryNoteID` | nvarchar |  | Borç senedi numarası bilgisi |
| `PromissoryNoteSeqNum` | int |  | Borç senedi sıra numarası |
| `PromissoryNoteStatus` | int |  | Borç senedinin durumu |
| `RBOVendTrans` | int |  | Mağazadan gelen satıcı hareketi mi? |
| `ReasonRefRecId` | bigint |  | Neden kaydı |
| `ReleaseDateComment` | nvarchar |  | Serbest bırakma tarihi açıklaması |
| `RemittanceAddress` | bigint |  | Ödeme gönderme adresi |
| `RemittanceLocation` | bigint |  | Ödeme gönderme yeri |
| `ReportingCurrencyAmount` | numeric |  | Raporlama para birimi tutarı |
| `ReportingCurrencyCrossRate` | numeric |  | Raporlama çapraz kuru |
| `ReportingExchAdjustmentRealized` | numeric |  | Gerçekleşen kur farkı (raporlama) |
| `ReportingExchAdjustmentUnrealized` | numeric |  | Gerçekleşmemiş kur farkı tutarı (raporlama) |
| `SettleAmountCur` | numeric |  | Kapatılan tutar (işlem para birimi) |
| `SettleAmountMST` | numeric |  | Kapatılan tutar (şirket para birimi) |
| `SettleAmountReporting` | numeric |  | Kapatılan tutar (raporlama) |
| `Settlement` | int |  | Kapatma |
| `SettleTax1099Amount` | numeric |  | Kapamada 1099 tutarı (ABD) |
| `SettleTax1099StateAmount` | numeric |  | Kapamada 1099 eyalet tutarı (ABD) |
| `Tax1099Amount` | numeric |  | 1099 formunda bildirilecek tutar (ABD) |
| `Tax1099Date` | datetime |  | 1099 tarihi (ABD) |
| `Tax1099Fields` | bigint |  | 1099 formundaki kutu (ABD) |
| `Tax1099Num` | nvarchar |  | 1099 numarası (ABD) |
| `Tax1099RecId` | bigint |  | 1099 kutu tanımının kaydı (ABD) |
| `Tax1099State` | nvarchar |  | 1099 eyaleti (ABD) |
| `Tax1099StateAmount` | numeric |  | 1099 eyalet tutarı (ABD) |
| `TaxInvoicePurchId` | nvarchar |  | Alış vergi faturası numarası |
| `ThirdPartyBankAccountId` | nvarchar |  | Üçüncü taraf banka hesabı |
| `TransDate` | datetime |  | Hareket tarihi |
| `TransType` | int |  | Hareket türü (1 virman, 2 satış, 3 satınalma, 4 stok, 5 üretim, 6 proje, 7 faiz, 8 müşteri, 9 kur farkı, 12 duran varlık, 13 ihtar, 14 satıcı, 15 ödeme, 16 vergi, 17 banka) |
| `Txt` | nvarchar |  | Açıklama metni |
| `VendExchAdjustmentRealized` | numeric |  | Gerçekleşen satıcı kur farkı |
| `VendExchAdjustmentUnrealized` | numeric |  | Gerçekleşmemiş satıcı kur farkı |
| `VendPaymentGroup` | nvarchar |  | Satıcı ödeme grubu |
| `Voucher` | nvarchar |  | Fiş numarası |
| `ReportingCurrencyExchRate` | numeric |  | Raporlama döviz kuru |
| `ReportingCurrencyExchRateSecondary` | numeric |  | Raporlama ikinci kuru |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PostingProfile` | [`VendLedger`](#vendledger) | PostingProfile ile eşleşir |
| `AccountingEvent` | [`AccountingEvent`](01-genel-muhasebe.md#accountingevent) | RecId ile eşleşir |
| `AccountNum` | [`VendTable`](#vendtable) | AccountNum ile eşleşir |
| `CashDiscCode` | [`CashDisc`](#cashdisc) | CashDiscCode ile eşleşir |
| `CompanyBankAccountId` | [`BankAccountTable`](06-banka.md#bankaccounttable) | AccountID ile eşleşir |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `JournalNum` | [`LedgerJournalTable`](01-genel-muhasebe.md#ledgerjournaltable) | JournalNum ile eşleşir |
| `PaymMode` | [`VendPaymModeTable`](#vendpaymmodetable) | PaymMode ile eşleşir |
| `PaymTermId` | [`PaymTerm`](#paymterm) | PaymTermId ile eşleşir |

## VendTransOpen

Satıcının açık kalemleri ve vadeleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `BankDiscNoticeDeadline`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccountNum` | nvarchar |  | Hesap numarası (cari veya hesap kodu) |
| `AmountCur` | numeric |  | İşlem para birimiyle tutar |
| `AmountMST` | numeric |  | Şirket para birimiyle tutar |
| `BankLCImportLine` | bigint |  | İthalat akreditifi satırı |
| `CashDiscDate` | datetime |  | Nakit indiriminin son tarihi |
| `CashDiscountLedgerDimension` | bigint |  | Nakit indirimi hesabı |
| `DueDate` | datetime |  | Vade tarihi |
| `ExchAdjUnrealized` | numeric |  | Gerçekleşmemiş kur farkı |
| `ExchAdjUnrealizedReporting` | numeric |  | Gerçekleşmemiş kur farkı (raporlama) |
| `LastInterestDateDummy` | datetime |  | Son faiz tarihi (yardımcı) |
| `PossibleCashDisc` | numeric |  | Kullanılabilecek nakit indirimi |
| `RefRecId` | bigint |  | Referans kaydın RecId değeri |
| `ReportingCurrencyAmount` | numeric |  | Raporlama para birimi tutarı |
| `Tax1099Amount` | numeric |  | 1099 formunda bildirilecek tutar (ABD) |
| `Tax1099StateAmount` | numeric |  | 1099 eyalet tutarı (ABD) |
| `ThirdPartyBankAccountId` | nvarchar |  | Üçüncü taraf banka hesabı |
| `TransDate` | datetime |  | Hareket tarihi |
| `UseCashDisc` | int |  | Nakit indirimini kullan |
| `CovStatus` | int |  | Karşılama durumu |
| `TaxDistribution` | int |  | Vergi dağıtımı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AccountNum` | [`VendTable`](#vendtable) | AccountNum ile eşleşir |
| `RefRecId` | [`VendTrans`](#vendtrans) | RecId ile eşleşir |

## VendSettlement

Satıcı hareketlerinin kapatılması

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccountNum` | nvarchar |  | Hesap numarası (cari veya hesap kodu) |
| `CanBeReversed` | int |  | Ters kaydı yapılabilir |
| `CashDiscountLedgerDimension` | bigint |  | Nakit indirimi hesabı |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DueDate` | datetime |  | Vade tarihi |
| `EUSalesList` | nvarchar |  | AB satış listesinde |
| `ExchAdjustment` | numeric |  | Kur farkı |
| `ExchAdjustmentReporting` | numeric |  | Kur farkı (raporlama para birimi) |
| `LastInterestDateDummy` | datetime |  | Son faiz tarihi (yardımcı) |
| `OffsetAccountNum` | nvarchar |  | Karşı hesap numarası |
| `OffsetCompany` | nvarchar |  | Karşı hesabın şirketi |
| `OffsetRecid` | bigint |  | Karşı hareketin kaydı |
| `OffsetTransVoucher` | nvarchar |  | Karşı hareketin fişi |
| `PennyDiff` | numeric |  | Kuruş farkı |
| `RemittanceAddress` | bigint |  | Ödeme gönderme adresi |
| `SettleAmountCur` | numeric |  | Kapatılan tutar (işlem para birimi) |
| `SettleAmountMST` | numeric |  | Kapatılan tutar (şirket para birimi) |
| `SettleAmountReporting` | numeric |  | Kapatılan tutar (raporlama) |
| `SettlementGroup` | bigint |  | Kapatma grubu |
| `SettlementVoucher` | nvarchar |  | Kapatma fişi numarası |
| `SettleTax1099Amount` | numeric |  | Kapamada 1099 tutarı (ABD) |
| `SettleTax1099StateAmount` | numeric |  | Kapamada 1099 eyalet tutarı (ABD) |
| `StatusVoucher` | nvarchar |  | Fişin durumu |
| `ThirdPartyBankAccountId` | nvarchar |  | Üçüncü taraf banka hesabı |
| `TransCompany` | nvarchar |  | Hareketin şirketi |
| `TransDate` | datetime |  | Hareket tarihi |
| `TransRecId` | bigint |  | Hareketin kaydı |
| `UtilizedCashDisc` | numeric |  | Kullanılan nakit indirimi |
| `VendCashDiscDate` | datetime |  | Satıcı iskonto tarihi |
| `VendPaymentGroup` | nvarchar |  | Satıcı ödeme grubu |
| `ClosedDate` | datetime |  | Kapanış tarihi |
| `TransOpen` | bigint |  | Açık hareket |
| `TransType` | int |  | Hareket türü |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |

## VendTransCashDisc

Satıcı açık kalemlerinin nakit indirimi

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
| `CashDiscCode` | [`CashDisc`](#cashdisc) | CashDiscCode ile eşleşir |

## VendLedger

Satıcı kayıt profilleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Cancel` | int |  | İptal |
| `Name` | nvarchar |  | Ad |
| `PostingProfile` | nvarchar |  | Kayıt profili |
| `PostingProfileClose` | nvarchar |  | Kapatma kayıt profili |
| `Settlement` | int |  | Kapatma |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## VendLedgerAccounts

Satıcı kayıt profilinin muhasebe hesapları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `PurchasingLedgerDimension`, `PurchasingOffsetLedgerDimension`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccountCode` | int |  | Cari veya hesap kapsamı (tek, grup, hepsi) |
| `ClearingLedgerDimension` | bigint |  | Takas (geçiş) hesabı |
| `Num` | nvarchar |  | Numara |
| `PostingProfile` | nvarchar |  | Kayıt profili |
| `SummaryLedgerDimension` | bigint |  | Özet hesap |
| `VATPrepaymentsLedgerDimension` | bigint |  | Avans vergisi hesabı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PostingProfile` | [`VendLedger`](#vendledger) | PostingProfile ile eşleşir |

## VendInvoiceJour

Satıcı faturası başlığı (kaydedilmiş)

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OrderAccount` | nvarchar |  | Siparişi veren cari |
| `BankLCImportLine` | bigint |  | İthalat akreditifi satırı |
| `CashDisc` | numeric |  | Nakit indirimi |
| `CashDiscCode` | nvarchar |  | Nakit indirimi kodu |
| `CashDiscDate` | datetime |  | Nakit indiriminin son tarihi |
| `CashDiscPercent` | numeric |  | Nakit indirimi yüzdesi |
| `CostLedgerVoucher` | nvarchar |  | Maliyet fişi |
| `CountryRegionId` | nvarchar |  | Ülke veya bölge |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DeliveryName` | nvarchar |  | Teslimat adı |
| `DeliveryPostalAddress` | bigint |  | Teslimat posta adresi |
| `Description` | nvarchar |  | Açıklama |
| `DlvMode` | nvarchar |  | Teslim şekli |
| `DlvTerm` | nvarchar |  | Teslim koşulu |
| `DocumentDate` | datetime |  | Belge tarihi |
| `DocumentNum` | nvarchar |  | Belge numarası |
| `DocumentOrigin` | int |  | Belgenin kaynağı |
| `DueDate` | datetime |  | Vade tarihi |
| `EndDisc` | numeric |  | Fatura altı indirim |
| `EndDiscMST` | numeric |  | Fatura altı indirim (şirket para birimi) |
| `EnterpriseNumber` | nvarchar |  | Kurum numarası |
| `EUSalesList` | nvarchar |  | AB satış listesinde |
| `ExchRate` | numeric |  | Döviz kuru |
| `ExchRateSecondary` | numeric |  | İkincil kur |
| `FixedDueDate` | datetime |  | Sabit vade tarihi |
| `InclTax` | int |  | Vergi dahil |
| `InterCompanyCompanyId` | nvarchar |  | Karşı şirketin kodu |
| `InterCompanyLedgerVoucher` | nvarchar |  | Şirketler arası fiş |
| `InterCompanyPosted` | int |  | Şirketler arası kayıt yapıldı |
| `InterCompanySalesId` | nvarchar |  | Karşı şirketteki satış siparişi |
| `InternalInvoiceId` | nvarchar |  | İç fatura numarası |
| `IntrastatDispatch` | nvarchar |  | Intrastat bildirim numarası |
| `InvoiceAccount` | nvarchar |  | Fatura hesabı (faturanın kesildiği cari) |
| `InvoiceAmount` | numeric |  | Fatura tutarı |
| `InvoiceAmountMST` | numeric |  | Fatura tutarı (şirket para birimi) |
| `InvoiceDate` | datetime |  | Fatura tarihi |
| `InvoiceId` | nvarchar |  | Fatura numarası |
| `InvoiceRoundOff` | numeric |  | Fatura yuvarlaması |
| `InvoiceType` | int |  | Fatura türü |
| `ItemBuyerGroupId` | nvarchar |  | Alıcı grubu kodu |
| `LanguageId` | nvarchar |  | Dil kodu |
| `LedgerVoucher` | nvarchar |  | Muhasebe fişi numarası |
| `Listcode` | int |  | AB satış listesi kodu |
| `LogisticsElectronicAddress` | bigint |  | Elektronik adres |
| `numberSequenceGroup` | nvarchar |  | Numara serisi grubu |
| `ParmId` | nvarchar |  | Kaydetme işlemi numarası |
| `PaymDayId` | nvarchar |  | Ödeme günü |
| `Payment` | nvarchar |  | Ödeme koşulu |
| `PaymentSched` | nvarchar |  | Ödeme planı |
| `PaymId` | nvarchar |  | Ödeme kimliği |
| `PostingProfile` | nvarchar |  | Kayıt profili |
| `Prepayment` | int |  | Avans (peşin ödeme) |
| `Proforma` | int |  | Proforma |
| `PurchaseType` | int |  | Satınalma türü |
| `PurchId` | nvarchar |  | Satınalma siparişi numarası |
| `Qty` | numeric |  | Miktar |
| `RemittanceAddress` | bigint |  | Ödeme gönderme adresi |
| `ReturnItemNum` | nvarchar |  | İade numarası (RMA) |
| `ReverseChargeAmount` | numeric |  | Ters yükümlülük vergi tutarı |
| `SalesBalance` | numeric |  | Satış bakiyesi |
| `SourceDocumentHeader` | bigint |  | Kaynak belge |
| `SourceDocumentLine` | bigint |  | Kaynak belge satırı kaydı |
| `SumLineDisc` | numeric |  | Satır indirimleri toplamı |
| `SumMarkup` | numeric |  | Masraf toplamı |
| `SumMarkupMST` | numeric |  | Masraf toplamı (şirket para birimi) |
| `SumTax` | numeric |  | Vergi toplamı |
| `TaxGroup` | nvarchar |  | Vergi grubu |
| `TaxInvoicePurchId` | nvarchar |  | Alış vergi faturası numarası |
| `TaxPrintOnInvoice` | int |  | Vergiyi faturada yazdır |
| `TaxRoundOff` | numeric |  | Vergi yuvarlaması |
| `TaxSpecifyByLine` | int |  | Vergiyi satır bazında belirt |
| `TransportationDocument` | bigint |  | Taşıma belgesi |
| `Triangulation` | int |  | Üçgen işlem |
| `VATNum` | nvarchar |  | Vergi numarası |
| `VendGroup` | nvarchar |  | Satıcı grubu |
| `VendInvoiceGroup` | nvarchar |  | Satıcı fatura grubu |
| `VendorRequestedWorkerEmail` | nvarchar |  | Talep edilen satıcı çalışanının e-postası |
| `VendPaymentGroup` | nvarchar |  | Satıcı ödeme grubu |
| `Volume` | numeric |  | Hacim |
| `Weight` | numeric |  | Ağırlık |
| `ReportingCurrencyExchangeRate` | numeric |  | Raporlama kuru |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `OrderAccount` | [`VendTable`](#vendtable) | AccountNum ile eşleşir |
| `CashDisc` | [`CashDisc`](#cashdisc) | CashDiscCode ile eşleşir |
| `CashDiscCode` | [`CashDisc`](#cashdisc) | CashDiscCode ile eşleşir |
| `CountryRegionId` | [`LogisticsAddressCountryRegion`](22-kurulus-adres.md#logisticsaddresscountryregion) | CountryRegionId ile eşleşir |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | RecId ile eşleşir |
| `DlvMode` | [`DlvMode`](09-satis.md#dlvmode) | Code ile eşleşir |
| `DlvTerm` | [`DlvTerm`](09-satis.md#dlvterm) | Code ile eşleşir |
| `InvoiceAccount` | [`VendTable`](#vendtable) | AccountNum ile eşleşir |
| `ItemBuyerGroupId` | [`InventBuyerGroup`](13-urun.md#inventbuyergroup) | Group ile eşleşir |
| `LogisticsElectronicAddress` | [`LogisticsElectronicAddress`](22-kurulus-adres.md#logisticselectronicaddress) | RecId ile eşleşir |
| `Payment` | [`PaymTerm`](#paymterm) | PaymTermId ile eşleşir |
| `PaymentSched` | [`PaymSched`](#paymsched) | Name ile eşleşir |
| `PostingProfile` | [`VendLedger`](#vendledger) | PostingProfile ile eşleşir |
| `PurchId` | [`PurchTable`](12-satinalma.md#purchtable) | PurchId ile eşleşir |
| `SourceDocumentHeader` | [`SourceDocumentHeader`](01-genel-muhasebe.md#sourcedocumentheader) | RecId ile eşleşir |
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | RecId ile eşleşir |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `VendGroup` | [`VendGroup`](#vendgroup) | VendGroup ile eşleşir |

## VendInvoiceTrans

Satıcı faturası satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PurchID` | nvarchar |  | Satınalma siparişi numarası |
| `DestCountryRegionId` | nvarchar |  | Varış ülkesi |
| `AdvanceApplicationId` | bigint |  | Peşin ödeme başvurusu |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DeliveryName` | nvarchar |  | Teslimat adı |
| `DeliveryPostalAddress` | bigint |  | Teslimat posta adresi |
| `Description` | nvarchar |  | Açıklama |
| `DestCounty` | nvarchar |  | Varış ilçesi |
| `DestState` | nvarchar |  | Varış ili |
| `DiscAmount` | numeric |  | İndirim tutarı |
| `DiscPercent` | numeric |  | İndirim yüzdesi |
| `ExternalItemId` | nvarchar |  | Karşı tarafın stok kodu |
| `InterCompanyInventTransId` | nvarchar |  | Karşı şirketteki lot kimliği |
| `InternalInvoiceId` | nvarchar |  | İç fatura numarası |
| `IntrastatDispatchId` | nvarchar |  | Intrastat bildirim numarası |
| `InventDate` | datetime |  | Stok tarihi |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `InventQty` | numeric |  | Stok miktarı |
| `InventRefId` | nvarchar |  | Referans belge numarası |
| `InventRefTransId` | nvarchar |  | Referans lot kimliği |
| `InventRefType` | int |  | Referans türü |
| `InventTransId` | nvarchar |  | Lot kimliği (stok hareketi bağlantısı) |
| `InvoiceDate` | datetime |  | Fatura tarihi |
| `InvoiceId` | nvarchar |  | Fatura numarası |
| `IsPwp` | int |  | Ödeme, müşteriden tahsilata bağlı mı? |
| `IntrastatCommodity` | bigint |  | Intrastat mal kodu kaydı |
| `ItemId` | nvarchar |  | Stok kodu |
| `LedgerDimension` | bigint |  | Hesap ve boyut birleşimi (LedgerDimension) |
| `LineAmount` | numeric |  | Satır tutarı |
| `LineAmountMST` | numeric |  | Satır tutarı (şirket para birimi) |
| `LineAmountTax` | numeric |  | Satırın vergi tutarı |
| `LineDisc` | numeric |  | Satır indirimi |
| `LineNum` | numeric |  | Satır numarası |
| `LinePercent` | numeric |  | Satır indirim yüzdesi |
| `LineType` | int |  | Satır türü |
| `MultiLnDisc` | numeric |  | Çok satırlı indirim tutarı |
| `MultiLnPercent` | numeric |  | Çok satırlı indirim yüzdesi |
| `Name` | nvarchar |  | Ad |
| `numberSequenceGroup` | nvarchar |  | Numara serisi grubu |
| `OrigCountryRegionId` | nvarchar |  | Menşe ülkesi |
| `OrigPurchId` | nvarchar |  | İlk satınalma siparişi |
| `OrigStateId` | nvarchar |  | Çıkış ili kodu |
| `PartDelivery` | int |  | Kısmi teslimat |
| `PdsCWQty` | numeric |  | Miktar (değişken ağırlık) |
| `PdsCWQtyPhysical` | numeric |  | Fiziksel miktar (değişken ağırlık) |
| `Port` | nvarchar |  | Liman |
| `PriceUnit` | numeric |  | Fiyat birimi |
| `ProcurementCategory` | bigint |  | Tedarik kategorisi |
| `PSAReleaseAmount` | numeric |  | Serbest bırakılan teminat tutarı |
| `PSARetainageAmount` | numeric |  | Alıkonan teminat tutarı |
| `PurchaseLineLineNumber` | bigint |  | Satınalma satır numarası |
| `PurchMarkup` | numeric |  | Satınalma masrafı |
| `PurchPrice` | numeric |  | Satınalma fiyatı |
| `PurchUnit` | nvarchar |  | Satınalma birimi |
| `Qty` | numeric |  | Miktar |
| `QtyPhysical` | numeric |  | Fiziksel miktar |
| `RBOPackageLineNum` | numeric |  | Paket satır numarası |
| `ReadyForPayment` | int |  | Ödemeye hazır |
| `ReasonTableRef` | bigint |  | Neden referans kaydı |
| `RetailPackageId` | nvarchar |  | Ürün paketi |
| `SettleTax1099Amount` | numeric |  | Kapamada 1099 tutarı (ABD) |
| `SettleTax1099StateAmount` | numeric |  | Kapamada 1099 eyalet tutarı (ABD) |
| `SourceDocumentLine` | bigint |  | Kaynak belge satırı kaydı |
| `StatProcId` | nvarchar |  | İstatistik işlem kodu |
| `StockedProduct` | int |  | Stoklu ürün |
| `Tax1099Amount` | numeric |  | 1099 formunda bildirilecek tutar (ABD) |
| `Tax1099Date` | datetime |  | 1099 tarihi (ABD) |
| `Tax1099Fields` | bigint |  | 1099 formundaki kutu (ABD) |
| `Tax1099Num` | nvarchar |  | 1099 numarası (ABD) |
| `Tax1099RecId` | bigint |  | 1099 kutu tanımının kaydı (ABD) |
| `Tax1099State` | nvarchar |  | 1099 eyaleti (ABD) |
| `Tax1099StateAmount` | numeric |  | 1099 eyalet tutarı (ABD) |
| `TaxAmount` | numeric |  | Vergi tutarı |
| `TaxAutogenerated` | int |  | Vergi otomatik oluştu |
| `TaxGroup` | nvarchar |  | Vergi grubu |
| `TaxItemGroup` | nvarchar |  | Stok vergi grubu |
| `TaxWriteCode` | nvarchar |  | Vergi yazma kodu |
| `TransactionCode` | nvarchar |  | İşlem kodu |
| `Transport` | nvarchar |  | Taşıma |
| `Weight` | numeric |  | Ağırlık |
| `ItemCodeId` | nvarchar |  | Stok kapsamı kodu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DestCountryRegionId` | [`LogisticsAddressCountryRegion`](22-kurulus-adres.md#logisticsaddresscountryregion) | CountryRegionId ile eşleşir |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | RecId ile eşleşir |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |
| `OrigCountryRegionId` | [`LogisticsAddressCountryRegion`](22-kurulus-adres.md#logisticsaddresscountryregion) | CountryRegionId ile eşleşir |
| `ReasonTableRef` | [`ReasonTableRef`](01-genel-muhasebe.md#reasontableref) | RecId ile eşleşir |
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | RecId ile eşleşir |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |

## VendInvoicePurchLink

Fatura ile satınalma siparişi bağlantısı

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `purchId` | nvarchar |  | Satınalma siparişi numarası |
| `internalInvoiceId` | nvarchar |  | İç fatura numarası |
| `invoiceAccount` | nvarchar |  | Fatura hesabı (faturanın kesildiği cari) |
| `invoiceDate` | datetime |  | Fatura tarihi |
| `invoiceId` | nvarchar |  | Fatura numarası |
| `orderAccount` | nvarchar |  | Siparişi veren cari |
| `origPurchId` | nvarchar |  | İlk satınalma siparişi |
| `parmId` | nvarchar |  | Kaydetme işlemi numarası |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## VendInvoiceInfoTable

Bekleyen satıcı faturası başlığı

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ErrorInvalidDistribution`, `VarianceApprover`, `ProcessingAdvanced`, `CreditCorrection`, `PerformFullInvoiceMatching`, `MobileWorkflowStatus`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PostingProfile` | nvarchar |  | Kayıt profili |
| `OrderAccount` | nvarchar |  | Siparişi veren cari |
| `AccountingDistributionTemplate` | bigint |  | Muhasebe dağılımı şablonu |
| `AddressRefRecId` | bigint |  | Adresin kaynak kaydı |
| `AddressRefTableId` | int |  | Adresin kaynak tablosu |
| `Approved` | int |  | Onaylandı |
| `Approver` | bigint |  | Onaylayan |
| `BankLCImportLine` | bigint |  | İthalat akreditifi satırı |
| `BatchAdministration` | int |  | Parti yönetimi var |
| `CashDisc` | numeric |  | Nakit indirimi |
| `CashDiscCode` | nvarchar |  | Nakit indirimi kodu |
| `CashDiscDate` | datetime |  | Nakit indiriminin son tarihi |
| `CashDiscPercent` | numeric |  | Nakit indirimi yüzdesi |
| `CountyOrigDest` | nvarchar |  | Çıkış veya varış ilçesi |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DeliveryName` | nvarchar |  | Teslimat adı |
| `DeliveryPostalAddress` | bigint |  | Teslimat posta adresi |
| `Description` | nvarchar |  | Açıklama |
| `DocumentDate` | datetime |  | Belge tarihi |
| `DocumentNum` | nvarchar |  | Belge numarası |
| `DocumentOrigin` | int |  | Belgenin kaynağı |
| `EndDateTime` | datetime |  | Bitiş tarihi ve saati |
| `EndDisc` | numeric |  | Fatura altı indirim |
| `EnterpriseNumber` | nvarchar |  | Kurum numarası |
| `EUROTriangulation` | int |  | Euro üzerinden çapraz kur |
| `ExchRate` | numeric |  | Döviz kuru |
| `ExchRateSecondary` | numeric |  | İkincil kur |
| `FixedDueDate` | datetime |  | Sabit vade tarihi |
| `FixedExchRate` | int |  | Sabit kur |
| `Hold` | int |  | Bekletme |
| `IgnoreCalculatedSalesTax` | int |  | Hesaplanan vergiyi yok say |
| `InclTax` | int |  | Vergi dahil |
| `InventLocationId` | nvarchar |  | Depo |
| `InventSiteId` | nvarchar |  | Site (tesis) |
| `InvoiceAccount` | nvarchar |  | Fatura hesabı (faturanın kesildiği cari) |
| `InvoiceReleaseDate` | datetime |  | Faturanın serbest kalacağı tarih |
| `InvoiceRoundOff` | numeric |  | Fatura yuvarlaması |
| `InvoiceType` | int |  | Fatura türü |
| `LastMatchVariance` | int |  | Son eşleşme farkı |
| `ListCode` | int |  | AB satış listesi kodu |
| `Log` | nvarchar |  | Günlük kaydı |
| `LogisticsElectronicAddress` | bigint |  | Elektronik adres |
| `MarkupGroup` | nvarchar |  | Masraf grubu |
| `MatchStatus` | int |  | Eşleştirme durumu |
| `Num` | nvarchar |  | Numara |
| `NumberSequenceGroup` | nvarchar |  | Numara serisi grubu |
| `Ordering` | int |  | Sipariş verme |
| `ParmId` | nvarchar |  | Kaydetme işlemi numarası |
| `ParmJobStatus` | int |  | Kaydetme işleminin durumu |
| `Payment` | nvarchar |  | Ödeme koşulu |
| `PaymentSched` | nvarchar |  | Ödeme planı |
| `PaymId` | nvarchar |  | Ödeme kimliği |
| `PaymMode` | nvarchar |  | Ödeme yöntemi |
| `PaymSpec` | nvarchar |  | Ödeme belirtimi |
| `PoolRecId` | bigint |  | Havuz kaydı |
| `Port` | nvarchar |  | Liman |
| `PurchId` | nvarchar |  | Satınalma siparişi numarası |
| `PurchName` | nvarchar |  | Satınalma siparişindeki ad |
| `ReCalculate` | int |  | Yeniden hesapla |
| `ReleaseDateComment` | nvarchar |  | Serbest bırakma tarihi açıklaması |
| `RemittanceLocation` | bigint |  | Ödeme gönderme yeri |
| `RequestStatus` | int |  | Talep durumu |
| `SettleVoucher` | int |  | Kapatma fişi |
| `SourceDocumentHeader` | bigint |  | Kaynak belge |
| `SourceDocumentLine` | bigint |  | Kaynak belge satırı kaydı |
| `StartDateTime` | datetime |  | Başlangıç tarihi ve saati |
| `StatProcId` | nvarchar |  | İstatistik işlem kodu |
| `Storno` | int |  | Ters kayıt (storno) |
| `TableRefId` | nvarchar |  | Referans tablo kimliği |
| `TaxGroup` | nvarchar |  | Vergi grubu |
| `TaxRoundOff` | numeric |  | Vergi yuvarlaması |
| `TransactionCode` | nvarchar |  | İşlem kodu |
| `TransDate` | datetime |  | Hareket tarihi |
| `Transport` | nvarchar |  | Taşıma |
| `TransportationDocument` | bigint |  | Taşıma belgesi |
| `VarianceApproved` | int |  | Fark onaylandı |
| `VarianceApprovedDateTime` | datetime |  | Fark onay zamanı |
| `VarianceComment` | nvarchar |  | Fark açıklaması |
| `VATNum` | nvarchar |  | Vergi numarası |
| `VendBankAccountID` | nvarchar |  | Satıcının banka hesabı kodu |
| `VendInvoiceGroup` | nvarchar |  | Satıcı fatura grubu |
| `VendInvoiceSaveStatus` | int |  | Satıcı faturasının kayıt durumu |
| `VendorRequestedWorkerEmail` | nvarchar |  | Talep edilen satıcı çalışanının e-postası |
| `VendPaymentGroup` | nvarchar |  | Satıcı ödeme grubu |
| `ReportingCurrencyExchangeRate` | numeric |  | Raporlama kuru |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PostingProfile` | [`VendLedger`](#vendledger) | PostingProfile ile eşleşir |
| `CashDisc` | [`CashDisc`](#cashdisc) | CashDiscCode ile eşleşir |
| `CashDiscCode` | [`CashDisc`](#cashdisc) | CashDiscCode ile eşleşir |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | RecId ile eşleşir |
| `InventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | InventLocationId ile eşleşir |
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | SiteId ile eşleşir |
| `LogisticsElectronicAddress` | [`LogisticsElectronicAddress`](22-kurulus-adres.md#logisticselectronicaddress) | RecId ile eşleşir |
| `MarkupGroup` | [`MarkupGroup`](#markupgroup) | GroupId ile eşleşir |
| `Payment` | [`PaymTerm`](#paymterm) | PaymTermId ile eşleşir |
| `PaymentSched` | [`PaymSched`](#paymsched) | Name ile eşleşir |
| `PaymMode` | [`VendPaymModeTable`](#vendpaymmodetable) | PaymMode ile eşleşir |
| `PurchId` | [`PurchTable`](12-satinalma.md#purchtable) | PurchId ile eşleşir |
| `SourceDocumentHeader` | [`SourceDocumentHeader`](01-genel-muhasebe.md#sourcedocumentheader) | RecId ile eşleşir |
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | RecId ile eşleşir |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |

## VendInvoiceInfoLine

Bekleyen satıcı faturası satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `PayrollLedgerDimension`, `PDSCalculatedUnitPrice`, `PdsCWRemainAfter`, `PSAIsFinal`, `PSAReleasePercent`, `PSARetainageBalance`, `PSARetainagePercent`, `Tax1099BoxDetail`, `TaxWithholdItemGroupHeadingId`, `InvoiceLineNum`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OrderAccount` | nvarchar |  | Siparişi veren cari |
| `AccountingDistributionTemplate` | bigint |  | Muhasebe dağılımı şablonu |
| `AdvanceApplicationId` | bigint |  | Peşin ödeme başvurusu |
| `AddressRefRecId` | bigint |  | Adresin kaynak kaydı |
| `AddressRefTableId` | int |  | Adresin kaynak tablosu |
| `changedManually` | int |  | Elle değiştirildi |
| `closed` | int |  | Kapalı |
| `CountyOrigDest` | nvarchar |  | Çıkış veya varış ilçesi |
| `currencyCode` | nvarchar |  | Para birimi kodu |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DeliveryName` | nvarchar |  | Teslimat adı |
| `DeliveryPostalAddress` | bigint |  | Teslimat posta adresi |
| `Description` | nvarchar |  | Açıklama |
| `DocumentOrigin` | int |  | Belgenin kaynağı |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `InventNow` | numeric |  | Şimdiki stok miktarı |
| `InventTransId` | nvarchar |  | Lot kimliği (stok hareketi bağlantısı) |
| `InvoiceAccount` | nvarchar |  | Fatura hesabı (faturanın kesildiği cari) |
| `ItemId` | nvarchar |  | Stok kodu |
| `LineAmount` | numeric |  | Satır tutarı |
| `LineDisc` | numeric |  | Satır indirimi |
| `LineNum` | numeric |  | Satır numarası |
| `LinePercent` | numeric |  | Satır indirim yüzdesi |
| `LineType` | int |  | Satır türü |
| `MultiLnDisc` | numeric |  | Çok satırlı indirim tutarı |
| `MultiLnPercent` | numeric |  | Çok satırlı indirim yüzdesi |
| `Ordering` | int |  | Sipariş verme |
| `OrigPurchId` | nvarchar |  | İlk satınalma siparişi |
| `ParmId` | nvarchar |  | Kaydetme işlemi numarası |
| `PDSCalculationId` | nvarchar |  | Hesaplama kimliği |
| `PdsCWReceiveNow` | numeric |  | Şimdi alınacak miktar (değişken ağırlık) |
| `PdsCWRemainBefore` | numeric |  | Önceki kalan miktar (değişken ağırlık) |
| `Port` | nvarchar |  | Liman |
| `PriceUnit` | numeric |  | Fiyat birimi |
| `ProcurementCategory` | bigint |  | Tedarik kategorisi |
| `PSAReleaseAmount` | numeric |  | Serbest bırakılan teminat tutarı |
| `PSARetainageAmount` | numeric |  | Alıkonan teminat tutarı |
| `PurchaseLineLineNumber` | bigint |  | Satınalma satır numarası |
| `PurchLineRecId` | bigint |  | Satınalma satırının kaydı |
| `PurchMarkup` | numeric |  | Satınalma masrafı |
| `PurchPrice` | numeric |  | Satınalma fiyatı |
| `PurchUnit` | nvarchar |  | Satınalma birimi |
| `ReasonTableRef` | bigint |  | Neden referans kaydı |
| `ReceiveNow` | numeric |  | Şimdi teslim alınacak miktar |
| `RemainAfter` | numeric |  | Sonraki kalan |
| `RemainAfterInvent` | numeric |  | Sonraki kalan stok |
| `RemainBefore` | numeric |  | Önceki kalan |
| `RemainBeforeInvent` | numeric |  | Önceki kalan stok |
| `RemainBeforeInventPhysical` | numeric |  | Önceki fiziksel kalan stok |
| `RequestStatus` | int |  | Talep durumu |
| `SourceDocumentLine` | bigint |  | Kaynak belge satırı kaydı |
| `StatProcId` | nvarchar |  | İstatistik işlem kodu |
| `TableRefId` | nvarchar |  | Referans tablo kimliği |
| `Tax1099Amount` | numeric |  | 1099 formunda bildirilecek tutar (ABD) |
| `Tax1099Fields` | bigint |  | 1099 formundaki kutu (ABD) |
| `Tax1099State` | nvarchar |  | 1099 eyaleti (ABD) |
| `Tax1099StateAmount` | numeric |  | 1099 eyalet tutarı (ABD) |
| `TaxGroup` | nvarchar |  | Vergi grubu |
| `TaxItemGroup` | nvarchar |  | Stok vergi grubu |
| `TaxWithholdGroup` | nvarchar |  | Stopaj grubu |
| `TransactionCode` | nvarchar |  | İşlem kodu |
| `Transport` | nvarchar |  | Taşıma |
| `IntrastatCommodity` | bigint |  | Intrastat mal kodu kaydı |
| `OrigCountryRegionId` | nvarchar |  | Menşe ülkesi |
| `OrigStateId` | nvarchar |  | Çıkış ili kodu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | RecId ile eşleşir |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `ReasonTableRef` | [`ReasonTableRef`](01-genel-muhasebe.md#reasontableref) | RecId ile eşleşir |
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | RecId ile eşleşir |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |
| `OrigCountryRegionId` | [`LogisticsAddressCountryRegion`](22-kurulus-adres.md#logisticsaddresscountryregion) | CountryRegionId ile eşleşir |

## VendInvoiceInfoSubTable

Bekleyen faturaya bağlı siparişler

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `SourceAccountingEvent`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OrigPurchId` | nvarchar |  | İlk satınalma siparişi |
| `ParmId` | nvarchar |  | Kaydetme işlemi numarası |
| `PurchName` | nvarchar |  | Satınalma siparişindeki ad |
| `TableRefId` | nvarchar |  | Referans tablo kimliği |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## VendInvoiceMatching

Fatura eşleştirme sonucu

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ExpectedBalance`, `ExpectedDocumentAmount`, `ExpectedRoundOff`, `ExpectedSalesTax`, `ExpectedTotalDiscount`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ExpectedMarkup` | numeric |  | Beklenen masraf |
| `ParmId` | nvarchar |  | Kaydetme işlemi numarası |
| `TableRefId` | nvarchar |  | Referans tablo kimliği |
| `TotalPriceTolerancePercentage` | numeric |  | Toplam fiyat toleransı (yüzde) |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## VendInvoiceMatchingLine

Fatura eşleştirme sonucunun satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ExpectedCurrencyCode`, `ExpectedLineDisc`, `ExpectedLinePercent`, `ExpectedMultiLnDisc`, `ExpectedMultiLnPercent`, `ExpectedPriceUnit`, `ExtendedPriceVarianceAmount`, `ExtendedPriceVarianceAmountMST`, `PriceTolerancePercentage`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ExpectedLineAmount` | numeric |  | Beklenen satır tutarı |
| `ExpectedMarkup` | numeric |  | Beklenen masraf |
| `ExpectedPrice` | numeric |  | Beklenen fiyat |
| `ExpectedQty` | numeric |  | Beklenen miktar |
| `ExtendedPriceToleranceAmount` | numeric |  | Toplam fiyat toleransı tutarı |
| `ExtendedPriceTolerancePercentage` | numeric |  | Toplam fiyat toleransı yüzdesi |
| `MatchingPolicy` | int |  | Eşleştirme ilkesi |
| `RefRecId` | bigint |  | Referans kaydın RecId değeri |
| `RefTableId` | int |  | Referans tablonun numarası |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## VendInvoicePackingSlipQuantityMatch

Fatura ile irsaliye miktarlarının eşleşmesi

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `InventQuantity`, `InvoiceSourceDocumentLIne`, `PackingSlipSourceDocumentLine`, `PdsCWQuantity`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Quantity` | numeric |  | Adet miktarı |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## VendBankAccount

Satıcının banka hesapları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ActiveDate`, `BankCIN`, `DirDunsNumber`, `IntermBankAccountId`, `LvDefaultBank`, `VendDuns4Number`, `VendPaymentTextCode`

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
| `BankGroupID` | nvarchar |  | Banka grubu |
| `BankIBAN` | nvarchar |  | IBAN |
| `CellularPhone` | nvarchar |  | Cep telefonu |
| `ContactPerson` | nvarchar |  | İlgili kişi |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `Email` | nvarchar |  | E-posta |
| `ExchRate` | numeric |  | Döviz kuru |
| `ExchRateRef` | nvarchar |  | Kur referansı |
| `ExpiryDate` | datetime |  | Son kullanma tarihi |
| `Location` | bigint |  | Konum |
| `LogisticsLocation` | bigint |  | Adres konumu |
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
| `VendAccount` | nvarchar |  | Satıcı hesabı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `LogisticsLocation` | [`LogisticsLocation`](22-kurulus-adres.md#logisticslocation) | RecId ile eşleşir |
| `VendAccount` | [`VendTable`](#vendtable) | AccountNum ile eşleşir |

## VendDefaultLocation

Satıcının varsayılan adresleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccountNum` | nvarchar |  | Hesap numarası (cari veya hesap kodu) |
| `PartyLocationRole` | bigint |  | Taraf adresinin amacı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## VendPaymModeTable

Satıcı ödeme yöntemleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `IsabelpaymentReference`, `ERFormatMappingID`, `UseGERConfiguration`, `ERModelMappingTable`, `UseGERConfigurationForReturn`, `ERReturnConfiguration`, `ERReturnConfigurationSecondary`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccountType` | int |  | Hesap türü |
| `AllowPaymentCopies` | int |  | Ödeme kopyasına izin ver |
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

## VendPaymSched

Satıcı ödeme planları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AmountCur` | numeric |  | İşlem para birimiyle tutar |
| `Description` | nvarchar |  | Açıklama |
| `ExtRecId` | bigint |  | Dış kayıt numarası |
| `ExtTableId` | int |  | Dış tablo numarası |
| `IsDeleted` | int |  | Silindi mi? |
| `IsModified` | int |  | Değiştirildi mi? |
| `LowestAmount` | numeric |  | En düşük tutar |
| `Name` | nvarchar |  | Ad |
| `Notes` | nvarchar |  | Notlar |
| `NumOfPayment` | int |  | Taksit sayısı |
| `PaymSchedBy` | int |  | Ödeme planı esası |
| `PeriodUnit` | int |  | Dönem birimi |
| `QtyUnit` | int |  | Miktar birimi |
| `TaxDistribution` | int |  | Vergi dağıtımı |
| `CopyPreciselyToInvoice` | int |  | Faturaya olduğu gibi kopyala |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## VendPaymSchedLine

Satıcı ödeme planının satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `FatherRecID`, `CFMPrepayment`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DiscAmount` | numeric |  | İndirim tutarı |
| `DiscDate` | datetime |  | İndirim tarihi |
| `DueAmount` | numeric |  | Vadesi gelen tutar |
| `DueDate` | datetime |  | Vade tarihi |
| `IsDeleted` | int |  | Silindi mi? |
| `IsModified` | int |  | Değiştirildi mi? |
| `LineNum` | numeric |  | Satır numarası |
| `MCRShipping` | int |  | Kargo (çağrı merkezi) |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## VendPromissoryNoteJour

Borç senetleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ApprovalDate` | datetime |  | Onay tarihi |
| `DocumentDate` | datetime |  | Belge tarihi |
| `DocumentNum` | nvarchar |  | Belge numarası |
| `DueDate` | datetime |  | Vade tarihi |
| `LedgerJournalTransRecId` | bigint |  | Günlük satırının kaydı |
| `Open` | int |  | Açık |
| `PromissoryNoteId` | nvarchar |  | Borç senedi numarası bilgisi |
| `PromissoryNoteSeqNum` | int |  | Borç senedi sıra numarası |
| `RemittanceDate` | datetime |  | Bankaya gönderme tarihi |
| `Status` | int |  | Durum |
| `VendAccount` | nvarchar |  | Satıcı hesabı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `VendAccount` | [`VendTable`](#vendtable) | AccountNum ile eşleşir |

## VendPromissoryNoteTrans

Borç senedi hareketleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `RemittedtoBankAccountId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AmountCur` | numeric |  | İşlem para birimiyle tutar |
| `BankPromissoryNoteNum` | nvarchar |  | Borç senedi numarası |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `DueDate` | datetime |  | Vade tarihi |
| `PromissoryNoteId` | nvarchar |  | Borç senedi numarası bilgisi |
| `SeqNum` | int |  | Sıra no |
| `Status` | int |  | Durum |
| `TransDate` | datetime |  | Hareket tarihi |
| `VendAccount` | nvarchar |  | Satıcı hesabı |
| `Voucher` | nvarchar |  | Fiş numarası |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `VendAccount` | [`VendTable`](#vendtable) | AccountNum ile eşleşir |

## VendParameters

Borçlar parametreleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `MCRRoyaltyJournalName`, `AccountReceipt`, `AdvancePostingProfile`, `CheckInvoice`, `CheckTaxInvoice`, `ConfirmingInvoices`, `CreditNoteSettlementType`, `DefaultVend`, `DisplayExtendedPriceToleranceIcon`, `DisplayMiscChargeToleranceIcon`, `DisplayPriceMatchIcon`, `DisplayTotalPriceMatchIcon`, `KeepSalesTaxAdjustmentsForPO`, `MatchingPolicyAllowOverride`, `MCRBrokerDifferentialJournal`, `MCRBrokerExpenseJournal`, `MCRBrokerManualJourPost`, `MCRProcurementCategory`, `MCRRoyaltyLedgerDimension`, `MCRRoyaltyOffsetLedgerDimension`, `MCRStartingDayOfWeekPeriod`, `MiscChargeTolerancePercentage`, `NotesJournalsValidations`, `PolicyViolationAction`, `PostChargeAccount`, `PostingProfileInvoiceRemit`, `PostingProfileNotes`, `PostingProfileRemitNotes`, `PostInvoiceMatchDiscrepancies`, `RTax25ProfitTable`, `RTax25UnrealisedRevenueLedgerDimension`, `UseDocumentDate`, `UseExtendedPriceMatching`, `UseInvoiceMatching`, `UseMiscChargeMatching`, `UseTotalPriceMatching`, `VendDiscountOffsetMethod_psn`, `VendInvoiceDefaultGroupType`, `VendInvoiceDocDate`, `VendInvoiceGroupingEnable`, `VendInvoiceInternalDefaultGroup`, `VendInvoicePolicy`, `VendInvoiceWebServiceDefaultGroup`, `VendNameFromVATNum`, `VendPaymentGroupingEnable`, `VendTaxRegisterApproval`, `W9Validation`, `MCRBrokerProcurementCategory`, `AutomaticHeaderMatching`, `PurchPrepayApplicationPolicy`, `CalculateInvoiceTotal`, `VendTableChangeProposalIsEnabled`, `ChangeProposalDataEntityBehavior`, `EnableElectronicPaymentNumber`, `DefaultFilterForVendorTransactions`, `PurchBookFormatMappingID`, `PurchBookAdditionalListFormatMappingID`, `VendInvoiceInUseRecoverEnable`, `MaxInvoicesPerBatch`, `MaxWaitTimeForInvoiceScheduledStatus_Hours`, `PollingInterval_Minutes`, `PreventDuplicateTaxId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `InvoicePeriod` | nvarchar |  | Fatura dönemi |
| `PostingProfile` | nvarchar |  | Kayıt profili |
| `AccountDisc` | int |  | İndirim hesabı |
| `AutoSettle` | int |  | Otomatik kapatma |
| `BudgetSettle` | nvarchar |  | Bütçe kapatıldı |
| `CashDisc` | int |  | Nakit indirimi |
| `CashDiscForCreditNote` | int |  | Alacak dekontunda nakit indirimi |
| `CashDiscForPartialPaym` | int |  | Kısmi ödemede nakit indirimi |
| `CashDiscVAT` | int |  | Nakit indiriminin vergisi |
| `ClearingLedgerDimension` | bigint |  | Takas (geçiş) hesabı |
| `CreditError` | int |  | Kredi denetimi hatası |
| `CreditInvoicingReport` | int |  | Alacak dekontu raporu |
| `CreditMaxCheck` | int |  | Kredi limiti zorunlu |
| `DoPrintTransportationDocument` | int |  | Taşıma belgesi yazdır |
| `Due2Payment` | nvarchar |  | Vadeden ödemeye geçen gün |
| `DueToTransDate` | int |  | Son hareket tarihi |
| `ExtendedPriceToleranceAmount` | numeric |  | Toplam fiyat toleransı tutarı |
| `ExtendedPriceTolerancePercentage` | numeric |  | Toplam fiyat toleransı yüzdesi |
| `IntracomVAT` | int |  | AB içi KDV |
| `Invoice2Due` | nvarchar |  | Faturadan vadeye geçen gün |
| `Key` | int |  | Anahtar |
| `MandatoryInvoiceVATNum` | int |  | Faturada vergi numarası zorunlu |
| `MandatoryTaxGroup` | int |  | Vergi grubu zorunlu |
| `MandatoryVATNum` | int |  | Vergi numarası zorunlu |
| `MatchedPackingSlipsInquiry` | int |  | Eşleşen irsaliyeler |
| `MatchingPolicy` | int |  | Eşleştirme ilkesi |
| `MaxMSTDiff` | numeric |  | En yüksek fark (şirket para birimi) |
| `MaxMSTOverUnder` | numeric |  | En yüksek fazla veya eksik ödeme |
| `MixedPayment` | int |  | Karma ödeme |
| `PostPackingSlip` | int |  | İrsaliyeyi muhasebeleştir |
| `PrepaymentPostingProfile` | nvarchar |  | Avans kayıt profili |
| `TaxOnPrepayment` | int |  | Avansta vergi |
| `TotalPriceTolerancePercentage` | numeric |  | Toplam fiyat toleransı (yüzde) |
| `UseFiscalInvoiceAccount` | int |  | Mali fatura hesabı mı kullanılsın? |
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
| `PostingProfile` | [`VendLedger`](#vendledger) | PostingProfile ile eşleşir |

## PurchPrepayTable

Satınalma avansı tanımı

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `PrepayApplicationRemaining`, `PrepayCategoryId`, `PurchTable`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Currency` | nvarchar |  | Para birimi |
| `Description` | nvarchar |  | Açıklama |
| `IsDeleted` | int |  | Silindi mi? |
| `IsModified` | int |  | Değiştirildi mi? |
| `PrepayAvailable` | numeric |  | Kullanılabilir avans |
| `PrepayLimit` | numeric |  | Avans sınırı |
| `Type` | int |  | Tür |
| `Value` | numeric |  | Değer |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `Currency` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |

## PaymTerm

Ödeme koşulları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AdditionalMonths` | int |  | Eklenen ay |
| `Cash` | int |  | Peşin mi? |
| `CashLedgerDimension` | bigint |  | Kasa hesabı |
| `CreditCardCreditCheck` | int |  | Kredi kartı limit denetimi türü |
| `CreditCardPaymentType` | int |  | Kredi kartıyla ödeme türü |
| `CustomerUpdateDueDate` | int |  | Müşteri vadesi yeniden hesaplansın mı? |
| `CutOffDay` | int |  | Kesim günü |
| `Description` | nvarchar |  | Açıklama |
| `NumOfDays` | int |  | Gün sayısı |
| `NumOfMonths` | int |  | Ay sayısı |
| `PaymDayId` | nvarchar |  | Ödeme günü |
| `PaymMethod` | int |  | Vade hesaplama yöntemi |
| `PaymSched` | nvarchar |  | Ödeme planı kodu |
| `PaymTermId` | nvarchar |  | Ödeme koşulu kodu |
| `PostOffsettingAR` | int |  | Karşı kayıt müşteri hesabına yazılsın mı? |
| `ShipCarrierAncillaryCharge` | int |  | Taşıyıcının ek ücreti |
| `ShipCarrierCertifiedCheck` | int |  | Taşıyıcı bloke çek istesin mi? |
| `VendorUpdateDueDate` | int |  | Satıcı vadesi yeniden hesaplansın mı? |
| `CFMPaymentRequestTypePayment` | bigint |  | Ödeme talebi türü: ödeme |
| `CFMPaymentRequestTypePrepayment` | bigint |  | Ödeme talebi türü: avans |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PaymSched` | [`PaymSched`](#paymsched) | Name ile eşleşir |

## CashDisc

Nakit indirimi kodları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `DiscMethod`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CashDiscCode` | nvarchar |  | Nakit indirimi kodu |
| `CashDiscCodeNext` | nvarchar |  | Sonraki iskonto kodu |
| `Description` | nvarchar |  | Açıklama |
| `NumOfDays` | int |  | Gün sayısı |
| `NumOfMonths` | int |  | Ay sayısı |
| `PaidLedgerDimension` | bigint |  | Verilen iskonto hesabı |
| `Percent` | numeric |  | Yüzde |
| `ReceivedLedgerDimension` | bigint |  | Alınan iskonto hesabı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## PaymSched

Ödeme planı tanımları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `MCRFlexiblePlan`, `MCRMaxNumInstallments`, `MCRMaxOrderValue`, `MCRMinNumInstallments`, `MCRMinOrderValue`, `MCRMiscChargeDist`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AmountCur` | numeric |  | İşlem para birimiyle tutar |
| `Description` | nvarchar |  | Açıklama |
| `LowestAmount` | numeric |  | En düşük tutar |
| `Name` | nvarchar |  | Ad |
| `Notes` | nvarchar |  | Notlar |
| `NumOfPayment` | int |  | Taksit sayısı |
| `PaymBy` | int |  | Taksit bölme yöntemi |
| `PeriodUnit` | int |  | Dönem birimi |
| `QtyUnit` | int |  | Miktar birimi |
| `TaxDistribution` | int |  | Vergi dağıtımı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## PaymDay

Ödeme günü tanımları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `PaymDayId` | nvarchar |  | Ödeme günü |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## PaymDayLine

Ödeme günleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `WeekMonth`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `MonthDay` | int |  | Ayın günü |
| `PaymDayId` | nvarchar |  | Ödeme günü |
| `WeekDay` | int |  | Haftanın günü |
| `LineNumber` | numeric |  | Satır no |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## MarkupTable

Masraf kodları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `CustPosting`, `MCRProRate`, `UseInMatching`, `VendPosting`, `IncludeIntoIntrastatInvoiceValue`, `IncludeIntoIntrastatStatisticalValue`, `IsShipping`, `Refundable`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CustomerLedgerDimension` | bigint |  | Müşteri tarafı hesabı |
| `CustType` | int |  | Müşteri tarafı türü |
| `MarkupCode` | nvarchar |  | Masraf kodu |
| `MaxAmount` | numeric |  | En yüksek tutar |
| `MCRBrokerContractFee` | int |  | Komisyoncu sözleşme ücreti |
| `ModuleType` | int |  | Modül türü |
| `TaxItemGroup` | nvarchar |  | Stok vergi grubu |
| `Txt` | nvarchar |  | Açıklama metni |
| `VendorLedgerDimension` | bigint |  | Satıcı tarafı hesabı |
| `VendType` | int |  | Satıcı tarafı türü |
| `TaxRateType` | bigint |  | Vergi oranı türü |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |

## MarkupTrans

Belgelere eklenen masraflar

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `CorrectedMarkupTrans`, `InterCompanyInvoiceId`, `InterCompanyMarkupUseValue`, `InterCompanyMarkupValue`, `InterCompanyRefRecId`, `IsAutoCharge`, `IsTieredCharge`, `MCRCouponMarkup`, `MCRInstallmentEligible`, `MCRMarkupTransCreatedBy`, `MCRMiscChargeOverride`, `MCROriginalMiscChargeValue`, `MCRRetailInfocodeId`, `MCRSavedRecID`, `MCRSavedTableID`, `OrigRecId`, `OrigTableId`, `MarkupAutoTableRecId`, `RetailShippingPromotionDiscount`, `IsAdvancedLineProrated`, `IsOverriddenProratedLine`, `MarkupAutoLineRecId`, `IsOverriddenLine`, `PreviousValue`, `PreviousOverriddenFieldValue`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CalculatedAmount` | numeric |  | Hesaplanan tutar |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `CustInvoiceLineIdRef` | bigint |  | Müşteri faturası satırının kaydı |
| `CustInvoiceLineTemplate` | bigint |  | Fatura satırı şablonu |
| `DocumentStatus` | int |  | Belge aşaması |
| `FromAmount` | numeric |  | Alt tutar sınırı |
| `InterCompanyCompanyId` | nvarchar |  | Karşı şirketin kodu |
| `InterCompanySkipUpdate` | int |  | Şirketler arası güncellemeyi atla |
| `IsDeleted` | int |  | Silindi mi? |
| `IsModified` | int |  | Değiştirildi mi? |
| `Keep` | int |  | Sakla |
| `LineNum` | numeric |  | Satır numarası |
| `MarkupCategory` | int |  | Masraf kategorisi |
| `MarkupCode` | nvarchar |  | Masraf kodu |
| `MCRBrokerContractFee` | int |  | Komisyoncu sözleşme ücreti |
| `MCRReasonCode` | nvarchar |  | Neden kodu (çağrı merkezi) |
| `ModuleCategory` | int |  | Modül kategorisi |
| `ModuleType` | int |  | Modül türü |
| `Posted` | numeric |  | Kaydedildi |
| `SourceDocumentLine` | bigint |  | Kaynak belge satırı kaydı |
| `TaxAmount` | numeric |  | Vergi tutarı |
| `TaxAutogenerated` | int |  | Vergi otomatik oluştu |
| `TaxGroup` | nvarchar |  | Vergi grubu |
| `TaxItemGroup` | nvarchar |  | Stok vergi grubu |
| `TaxWriteCode` | nvarchar |  | Vergi yazma kodu |
| `ToAmount` | numeric |  | Üst tutar sınırı |
| `TransDate` | datetime |  | Hareket tarihi |
| `TransRecId` | bigint |  | Hareketin kaydı |
| `TransTableId` | int |  | Hareketin tablosu |
| `Txt` | nvarchar |  | Açıklama metni |
| `Value` | numeric |  | Değer |
| `Voucher` | nvarchar |  | Fiş numarası |
| `TaxExemptPriceInclusiveOriginalPrice` | numeric |  | Muafiyette ilk vergi dahil fiyat |
| `TaxExemptPriceInclusiveReductionAmount` | numeric |  | Muafiyette düşülen vergi tutarı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | RecId ile eşleşir |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |

## MarkupGroup

Masraf grupları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GroupId` | nvarchar |  | Grup kodu |
| `Module` | int |  | Modül |
| `Txt` | nvarchar |  | Açıklama metni |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## MarkupAutoTable

Otomatik masraf kuralları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `DlvModeCode`, `DlvModeRelation`, `MarkupReturn`, `ReturnRelation`, `RetailConcessionFeeLegacy`, `RetailConcessionFee`, `RetailAdvancedChargesDeliveryProrate`, `RetailChannelCode`, `RetailChannelRelation`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccountCode` | int |  | Cari veya hesap kapsamı (tek, grup, hepsi) |
| `AccountRelation` | nvarchar |  | İlişkili hesap veya grup |
| `ItemCode` | int |  | Stok kapsamı (tek, grup, hepsi) |
| `ItemRelation` | nvarchar |  | Stok ilişkisi (stok veya grup) |
| `ModuleCategory` | int |  | Modül kategorisi |
| `ModuleType` | int |  | Modül türü |
| `SHA256Hash` | nvarchar |  | Kaydı hızlı bulmak için SHA-256 özeti |
| `Description` | nvarchar |  | Açıklama |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## MarkupAutoLine

Otomatik masraf kuralının satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `MarkupCurrencyCode`, `MCRReturnMarkup`, `TableRecId`, `TableTableId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `FromAmount` | numeric |  | Alt tutar sınırı |
| `Keep` | int |  | Sakla |
| `LineNum` | numeric |  | Satır numarası |
| `MarkupCategory` | int |  | Masraf kategorisi |
| `MarkupCode` | nvarchar |  | Masraf kodu |
| `ModuleCategory` | int |  | Modül kategorisi |
| `ModuleType` | int |  | Modül türü |
| `TaxGroup` | nvarchar |  | Vergi grubu |
| `TaxItemGroup` | nvarchar |  | Stok vergi grubu |
| `ToAmount` | numeric |  | Üst tutar sınırı |
| `Txt` | nvarchar |  | Açıklama metni |
| `Value` | numeric |  | Değer |
| `InventSiteId` | nvarchar |  | Site (tesis) |
| `InventLocationId` | nvarchar |  | Depo |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | SiteId ile eşleşir |
| `InventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | InventLocationId ile eşleşir |

## SpecTrans

Kapatılmak üzere işaretlenen kalemler

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `CashDiscToTake`, `CrossRate`, `FullSettlement`, `SelectedDateUsedToCalcCashDisc`, `SpecCompany`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Balance01` | numeric |  | Kapatılacak tutar |
| `Code` | nvarchar |  | Kod |
| `ErrorCodePayment` | nvarchar |  | Ödeme hata kodu |
| `Payment` | int |  | Ödeme koşulu |
| `PaymentStatus` | int |  | Ödeme durumu |
| `RefCompany` | nvarchar |  | Referans şirketi |
| `RefRecId` | bigint |  | Referans kaydın RecId değeri |
| `RefTableId` | int |  | Referans tablonun numarası |
| `SpecRecId` | bigint |  | Seçilen hareketin kaydı |
| `SpecTableId` | int |  | Seçilen hareketin tablosu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

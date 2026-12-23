# Satış Modülü

[← Ana sayfa](../README.md) · 31 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`SalesTable`](#salestable) | Satış siparişi başlığı | 159 |
| [`SalesLine`](#salesline) | Satış siparişi satırları | 183 |
| [`SalesQuotationTable`](#salesquotationtable) | Satış teklifi başlığı | 98 |
| [`SalesQuotationLine`](#salesquotationline) | Satış teklifi satırları | 108 |
| [`CustQuotationJour`](#custquotationjour) | Gönderilen teklif belgeleri | 49 |
| [`CustQuotationTrans`](#custquotationtrans) | Gönderilen teklifin satırları | 58 |
| [`CustConfirmJour`](#custconfirmjour) | Sipariş onay belgeleri | 39 |
| [`CustConfirmTrans`](#custconfirmtrans) | Sipariş onayının satırları | 39 |
| [`CustPackingSlipJour`](#custpackingslipjour) | Satış irsaliyesi başlığı | 62 |
| [`CustPackingSlipTrans`](#custpackingsliptrans) | Satış irsaliyesi satırları | 56 |
| [`CustPackingSlipSalesLink`](#custpackingslipsaleslink) | İrsaliye ile satış siparişi bağlantısı | 13 |
| [`SalesParmTable`](#salesparmtable) | Sipariş kaydetme işleminin başlıkları | 39 |
| [`SalesParmLine`](#salesparmline) | Sipariş kaydetme işleminin satırları | 36 |
| [`SalesPool`](#salespool) | Sipariş havuzları | 4 |
| [`SalesOrigin`](#salesorigin) | Sipariş kaynakları | 3 |
| [`SalesParameters`](#salesparameters) | Satış parametreleri | 39 |
| [`SalesAgreementHeader`](#salesagreementheader) | Satış sözleşmesi başlığı | 2 |
| [`SalesCarrier`](#salescarrier) | Taşıyıcılar | 3 |
| [`SalesBasket`](#salesbasket) | Satış sepeti | 23 |
| [`SalesTableDelete`](#salestabledelete) | İptal edilen satış siparişleri | 10 |
| [`ReturnReasonCode`](#returnreasoncode) | İade nedeni kodları | 3 |
| [`ReturnDispositionCode`](#returndispositioncode) | İade değerlendirme kodları | 3 |
| [`DlvMode`](#dlvmode) | Teslimat şekilleri | 10 |
| [`DlvTerm`](#dlvterm) | Teslim koşulları | 5 |
| [`DlvReason`](#dlvreason) | Teslimat nedenleri | 4 |
| [`CommissionSalesGroup`](#commissionsalesgroup) | Komisyon satış grupları | 4 |
| [`CommissionSalesRep`](#commissionsalesrep) | Komisyon alan satış temsilcileri | 5 |
| [`CommissionCalc`](#commissioncalc) | Komisyon hesaplama kuralları | 7 |
| [`CommissionTrans`](#commissiontrans) | Komisyon hareketleri | 11 |
| [`MCRHoldCodeTable`](#mcrholdcodetable) | Sipariş bekletme kodları | 3 |
| [`MCRHoldCodeTrans`](#mcrholdcodetrans) | Bekletilen siparişler | 5 |

## SalesTable

Satış siparişi başlığı

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `EInvoiceLineSpec`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LineDisc` | nvarchar |  | Satır indirimi |
| `SalesId` | nvarchar |  | Satış siparişi numarası |
| `AddressRefRecId` | bigint |  | Adresin kaynak kaydı |
| `AddressRefTableId` | int |  | Adresin kaynak tablosu |
| `AutoSummaryModuleType` | int |  | Toplu güncelleme modülü |
| `BankCentralBankPurposeCode` | nvarchar |  | Merkez bankası amaç kodu |
| `BankCentralBankPurposeText` | nvarchar |  | Merkez bankası amaç metni |
| `BankDocumentType` | int |  | Banka belgesi türü |
| `CashDisc` | nvarchar |  | Nakit indirimi |
| `CashDiscBaseDate` | datetime |  | Nakit indiriminin başladığı tarih |
| `CashDiscBaseDays` | int |  | Nakit indirimi gün esası |
| `CashDiscPercent` | numeric |  | Nakit indirimi yüzdesi |
| `CommissionGroup` | nvarchar |  | Komisyon grubu |
| `ContactPersonId` | nvarchar |  | İlgili kişi kodu |
| `CountyOrigDest` | nvarchar |  | Çıkış veya varış ilçesi |
| `CovStatus` | int |  | Karşılama durumu |
| `CreditCardApprovalAmount` | numeric |  | Kredi kartı onay tutarı |
| `CreditCardAuthorization` | nvarchar |  | Kredi kartı yetki numarası |
| `CreditCardAuthorizationError` | int |  | Kredi kartı yetki hatası |
| `CreditCardCustRefId` | bigint |  | Kredi kartı müşteri referansı |
| `CreditNoteReasonCode` | bigint |  | Alacak dekontu nedeni |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `CustAccount` | nvarchar |  | Müşteri hesabı |
| `CustGroup` | nvarchar |  | Müşteri grubu |
| `CustInvoiceId` | nvarchar |  | Müşteri faturası numarası |
| `CustomerRef` | nvarchar |  | Müşteri referansı |
| `Deadline` | datetime |  | Son tarih |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DeliveryDate` | datetime |  | Teslimat tarihi |
| `DeliveryDateControlType` | int |  | Teslimat tarihi denetimi |
| `DeliveryName` | nvarchar |  | Teslimat adı |
| `DeliveryPostalAddress` | bigint |  | Teslimat posta adresi |
| `DirectDebitMandate` | bigint |  | Doğrudan borçlandırma talimatı |
| `DiscPercent` | numeric |  | İndirim yüzdesi |
| `DlvMode` | nvarchar |  | Teslim şekli |
| `DlvReason` | nvarchar |  | Teslim nedeni |
| `DlvTerm` | nvarchar |  | Teslim koşulu |
| `DocumentStatus` | int |  | Belge aşaması |
| `EInvoiceAccountCode` | nvarchar |  | e-Fatura muhasebe hesap kodu |
| `Email` | nvarchar |  | E-posta |
| `EndDisc` | nvarchar |  | Fatura altı indirim |
| `EnterpriseNumber` | nvarchar |  | Kurum numarası |
| `Estimate` | numeric |  | Tahmin |
| `ExportReason` | nvarchar |  | İhracat nedeni |
| `FixedDueDate` | datetime |  | Sabit vade tarihi |
| `FixedExchRate` | numeric |  | Sabit kur |
| `FreightSlipType` | int |  | Navlun fişi türü |
| `FreightZone` | nvarchar |  | Navlun bölgesi |
| `GiroType` | int |  | Ödeme formu türü |
| `InclTax` | int |  | Vergi dahil |
| `InterCompanyAllowIndirectCreation` | int |  | Şirketler arası dolaylı oluşturmaya izin ver |
| `InterCompanyAllowIndirectCreationOrig` | int |  | Şirketler arası dolaylı oluşturma (ilk değer) |
| `InterCompanyAutoCreateOrders` | int |  | Şirketler arası siparişi otomatik aç |
| `InterCompanyCompanyId` | nvarchar |  | Karşı şirketin kodu |
| `InterCompanyDirectDelivery` | int |  | Şirketler arası doğrudan teslimat |
| `InterCompanyDirectDeliveryOrig` | int |  | Şirketler arası doğrudan teslimat (ilk değer) |
| `InterCompanyOrder` | int |  | Şirketler arası sipariş |
| `InterCompanyOrigin` | int |  | Şirketler arası siparişin kaynağı |
| `InterCompanyOriginalCustAccount` | nvarchar |  | İlk siparişteki müşteri |
| `InterCompanyOriginalSalesId` | nvarchar |  | İlk satış siparişi |
| `InterCompanyPurchId` | nvarchar |  | Karşı şirketteki satınalma siparişi |
| `InventLocationId` | nvarchar |  | Depo |
| `InventSiteId` | nvarchar |  | Site (tesis) |
| `InvoiceAccount` | nvarchar |  | Fatura hesabı (faturanın kesildiği cari) |
| `LanguageId` | nvarchar |  | Dil kodu |
| `Listcode` | int |  | AB satış listesi kodu |
| `ManualEntryChangepolicy` | bigint |  | Elle giriş değiştirme ilkesi |
| `MarkupGroup` | nvarchar |  | Masraf grubu |
| `MatchingAgreement` | bigint |  | Eşleşen sözleşme |
| `MCROrderStopped` | int |  | Sipariş durduruldu |
| `MultiLineDisc` | nvarchar |  | Çok satırlı indirim |
| `NumberSequenceGroup` | nvarchar |  | Numara serisi grubu |
| `OneTimeCustomer` | int |  | Tek seferlik müşteri |
| `Payment` | nvarchar |  | Ödeme koşulu |
| `PaymentSched` | nvarchar |  | Ödeme planı |
| `PaymMode` | nvarchar |  | Ödeme yöntemi |
| `PaymSpec` | nvarchar |  | Ödeme belirtimi |
| `PdsBatchAttribAutoRes` | int |  | Parti niteliğine göre otomatik rezervasyon |
| `PdsCustRebateGroupId` | nvarchar |  | Müşteri ciro primi grubu |
| `PdsRebateProgramTMAGroup` | nvarchar |  | Ciro primi programı grubu |
| `Port` | nvarchar |  | Liman |
| `PostingProfile` | nvarchar |  | Kayıt profili |
| `PriceGroupId` | nvarchar |  | Fiyat grubu kodu |
| `ProjId` | nvarchar |  | Proje |
| `PurchId` | nvarchar |  | Satınalma siparişi numarası |
| `PurchOrderFormNum` | nvarchar |  | Satınalma sipariş formu numarası |
| `QuotationId` | nvarchar |  | Teklif numarası |
| `ReceiptDateConfirmed` | datetime |  | Onaylanan teslim alma tarihi |
| `ReceiptDateRequested` | datetime |  | İstenen teslim alma tarihi |
| `ReleaseStatus` | int |  | Serbest bırakma durumu |
| `Reservation` | int |  | Rezervasyon yöntemi |
| `RetailChannelTable` | bigint |  | Satış kanalı kaydı |
| `ReturnDeadline` | datetime |  | İade son tarihi |
| `ReturnItemNum` | nvarchar |  | İade numarası (RMA) |
| `ReturnReasonCodeId` | nvarchar |  | İade nedeni |
| `ReturnReplacementCreated` | int |  | Değişim siparişi oluşturuldu |
| `ReturnReplacementId` | nvarchar |  | Değişim siparişi |
| `ReturnStatus` | int |  | İade durumu |
| `SalesGroup` | nvarchar |  | Komisyon satış grubu |
| `SalesName` | nvarchar |  | Satış siparişindeki ad |
| `SalesOriginId` | nvarchar |  | Satış kaynağı |
| `SalesPoolId` | nvarchar |  | Satış havuzu |
| `SalesStatus` | int |  | Satış durumu (0 boş, 1 açık sipariş, 2 teslim edildi, 3 faturalandı, 4 iptal) |
| `SalesType` | int |  | Satış türü (0 günlük, 2 abonelik, 3 satış siparişi, 4 iade, 6 proje stok ihtiyacı) |
| `SalesUnitId` | nvarchar |  | Satış birimi kodu |
| `SettleVoucher` | int |  | Kapatma fişi |
| `ShipCarrierAccount` | nvarchar |  | Taşıyıcıdaki hesap |
| `ShipCarrierAccountCode` | nvarchar |  | Taşıyıcı hesap kodu |
| `ShipCarrierBlindShipment` | int |  | Göndereni gizli sevkiyat |
| `ShipCarrierDeliveryContact` | nvarchar |  | Taşıyıcı teslimat ilgilisi |
| `ShipCarrierDlvType` | int |  | Taşıyıcı teslimat türü |
| `ShipCarrierExpeditedShipment` | int |  | Hızlı sevkiyat |
| `ShipCarrierFuelSurcharge` | int |  | Yakıt ek ücreti |
| `ShipCarrierId` | nvarchar |  | Taşıyıcı |
| `ShipCarrierName` | nvarchar |  | Taşıyıcı adı |
| `ShipCarrierPostalAddress` | bigint |  | Taşıyıcı posta adresi |
| `ShipCarrierResidential` | int |  | Konut adresine teslimat |
| `ShippingDateConfirmed` | datetime |  | Onaylanan sevk tarihi |
| `ShippingDateRequested` | datetime |  | İstenen sevk tarihi |
| `SkipUpdate` | int |  | Güncellemeyi atla |
| `smmCampaignId` | nvarchar |  | Pazarlama kampanyası |
| `smmSalesAmountTotal` | numeric |  | Fırsat toplam satış tutarı |
| `SourceDocumentHeader` | bigint |  | Kaynak belge |
| `StatProcId` | nvarchar |  | İstatistik işlem kodu |
| `SystemEntryChangePolicy` | bigint |  | Sistem kaydını değiştirme ilkesi |
| `SystemEntrySource` | int |  | Kaydı oluşturan sistem kaynağı |
| `TaxGroup` | nvarchar |  | Vergi grubu |
| `Touched` | int |  | Elle değiştirildi (işaret) |
| `TransactionCode` | nvarchar |  | İşlem kodu |
| `Transport` | nvarchar |  | Taşıma |
| `TransportationDocument` | bigint |  | Taşıma belgesi |
| `URL` | nvarchar |  | Web adresi |
| `VATNum` | nvarchar |  | Vergi numarası |
| `WorkerSalesResponsible` | bigint |  | Satıştan sorumlu çalışan |
| `WorkerSalesTaker` | bigint |  | Siparişi alan çalışan |
| `SkipCreateMarkup` | int |  | Masraf oluşturmayı atla |
| `SkipLineUpdate` | int |  | Satır güncellemesini atla |
| `AccountingDistributionTemplate` | bigint |  | Muhasebe dağılımı şablonu |
| `FundingSource` | bigint |  | Finansman kaynağı |
| `ReportingCurrencyFixedExchRate` | numeric |  | Sabit raporlama kuru |
| `ASOHOrderClass` | nvarchar |  | Sipariş sınıfı |
| `CredManExcludeSalesOrder` | int |  | Sipariş kredi kontrolü dışında mı? |
| `CredManReleasedFromCreditControl` | int |  | Sipariş kredi kontrolünden çıkarıldı mı? |
| `CredManRejected` | int |  | Kredi nedeniyle reddedildi mi? |
| `CredManId` | nvarchar |  | Kredi yönetimi kimliği |
| `CredManInCreditControl` | int |  | Kredi kontrolünde bekliyor mu? |
| `DOMIterations` | int |  | Dağıtık sipariş yönetimi: deneme sayısı |
| `DOMProcessed` | int |  | Dağıtık sipariş yönetimi: işlendi mi? |
| `DOMProcessedDateTime` | datetime |  | Dağıtık sipariş yönetimi: işlenme zamanı |
| `DOMIgnore` | int |  | Dağıtık sipariş yönetimi dışında mı? |
| `DOMExceptionType` | int |  | Dağıtık sipariş yönetimi: istisna türü |
| `RevRecFollowOriginalPricingMethod` | int |  | Gelir dağıtımında ilk fiyatlama yöntemi mi kullanılsın? |
| `RevRecContractEndDate` | datetime |  | Gelir sözleşmesi bitiş tarihi |
| `RevRecContractStartDate` | datetime |  | Gelir sözleşmesi başlangıç tarihi |
| `RevRecLatestReverseJournal` | bigint |  | Son gelir düzeltme günlüğü |
| `RevRecMultipleSOReallocation` | int |  | Birden çok siparişte gelir yeniden dağıtımı |
| `RevRecReallocationId` | nvarchar |  | Gelir yeniden dağıtım kimliği |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CashDisc` | [`CashDisc`](05-satici.md#cashdisc) | CashDiscCode ile eşleşir |
| `ContactPersonId` | [`ContactPerson`](11-crm.md#contactperson) | ContactPersonId ile eşleşir |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `CustAccount` | [`CustTable`](04-musteri.md#custtable) | AccountNum ile eşleşir |
| `CustGroup` | [`CustGroup`](04-musteri.md#custgroup) | CustGroup ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | RecId ile eşleşir |
| `DlvMode` | [`DlvMode`](#dlvmode) | Code ile eşleşir |
| `DlvTerm` | [`DlvTerm`](#dlvterm) | Code ile eşleşir |
| `InterCompanyOriginalCustAccount` | [`CustTable`](04-musteri.md#custtable) | AccountNum ile eşleşir |
| `InterCompanyPurchId` | [`PurchTable`](12-satinalma.md#purchtable) | PurchId ile eşleşir |
| `InventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | InventLocationId ile eşleşir |
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | SiteId ile eşleşir |
| `InvoiceAccount` | [`CustTable`](04-musteri.md#custtable) | AccountNum ile eşleşir |
| `MarkupGroup` | [`MarkupGroup`](05-satici.md#markupgroup) | GroupId ile eşleşir |
| `Payment` | [`PaymTerm`](05-satici.md#paymterm) | PaymTermId ile eşleşir |
| `PaymentSched` | [`PaymSched`](05-satici.md#paymsched) | Name ile eşleşir |
| `PaymMode` | [`CustPaymModeTable`](04-musteri.md#custpaymmodetable) | PaymMode ile eşleşir |
| `PostingProfile` | [`CustLedger`](04-musteri.md#custledger) | PostingProfile ile eşleşir |
| `PriceGroupId` | [`PriceDiscGroup`](10-fiyat.md#pricediscgroup) | GroupId ile eşleşir |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | ProjId ile eşleşir |
| `PurchId` | [`PurchTable`](12-satinalma.md#purchtable) | PurchId ile eşleşir |
| `ReturnReasonCodeId` | [`ReturnReasonCode`](#returnreasoncode) | ReasonCodeId ile eşleşir |
| `SalesGroup` | [`CommissionSalesGroup`](#commissionsalesgroup) | GroupId ile eşleşir |
| `SalesOriginId` | [`SalesOrigin`](#salesorigin) | OriginId ile eşleşir |
| `SalesPoolId` | [`SalesPool`](#salespool) | SalesPoolId ile eşleşir |
| `SalesUnitId` | [`smmSalesUnit`](11-crm.md#smmsalesunit) | SalesUnitId ile eşleşir |
| `SourceDocumentHeader` | [`SourceDocumentHeader`](01-genel-muhasebe.md#sourcedocumentheader) | RecId ile eşleşir |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |

## SalesLine

Satış siparişi satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ActivityNumber` | nvarchar |  | Aktivite numarası |
| `AddressRefRecId` | bigint |  | Adresin kaynak kaydı |
| `AddressRefTableId` | int |  | Adresin kaynak tablosu |
| `AgreementSkipAutoLink` | int |  | Sözleşmeye otomatik bağlama |
| `BarCode` | nvarchar |  | Barkod |
| `BarCodeType` | nvarchar |  | Barkod türü |
| `Blocked` | int |  | Bloke durumu |
| `Complete` | int |  | Tamamlandı |
| `ConfirmedDlv` | datetime |  | Onaylanan teslim tarihi |
| `CostPrice` | numeric |  | Birim maliyet |
| `CountyOrigDest` | nvarchar |  | Çıkış veya varış ilçesi |
| `CreditNoteReasonCode` | bigint |  | Alacak dekontu nedeni |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `CustAccount` | nvarchar |  | Müşteri hesabı |
| `CustGroup` | nvarchar |  | Müşteri grubu |
| `CustomerLineNum` | int |  | Müşterinin satır numarası |
| `CustomerRef` | nvarchar |  | Müşteri referansı |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DeliveryDateControlType` | int |  | Teslimat tarihi denetimi |
| `DeliveryName` | nvarchar |  | Teslimat adı |
| `DeliveryPostalAddress` | bigint |  | Teslimat posta adresi |
| `DeliveryType` | int |  | Teslimat türü |
| `DlvMode` | nvarchar |  | Teslim şekli |
| `DlvTerm` | nvarchar |  | Teslim koşulu |
| `EInvoiceAccountCode` | nvarchar |  | e-Fatura muhasebe hesap kodu |
| `ExpectedRetQty` | numeric |  | Beklenen iade miktarı |
| `ExternalItemId` | nvarchar |  | Karşı tarafın stok kodu |
| `InterCompanyInventTransId` | nvarchar |  | Karşı şirketteki lot kimliği |
| `InterCompanyOrigin` | int |  | Şirketler arası siparişin kaynağı |
| `InventDeliverNow` | numeric |  | Şimdi teslim edilecek miktar (stok birimi) |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `InventRefId` | nvarchar |  | Referans belge numarası |
| `InventRefTransId` | nvarchar |  | Referans lot kimliği |
| `InventRefType` | int |  | Referans türü |
| `InventTransId` | nvarchar |  | Lot kimliği (stok hareketi bağlantısı) |
| `InventTransIdReturn` | nvarchar |  | İade edilen lot kimliği |
| `ItemBOMId` | nvarchar |  | Stokun ürün ağacı |
| `ItemId` | nvarchar |  | Stok kodu |
| `ItemReplaced` | int |  | Yerine geçen stok |
| `ItemRouteId` | nvarchar |  | Stokun rotası |
| `LedgerDimension` | bigint |  | Hesap ve boyut birleşimi (LedgerDimension) |
| `LineAmount` | numeric |  | Satır tutarı |
| `LineDeliveryType` | int |  | Satır teslimat türü |
| `LineDisc` | numeric |  | Satır indirimi |
| `LineHeader` | nvarchar |  | Satır başlığı |
| `LineNum` | numeric |  | Satır numarası |
| `LinePercent` | numeric |  | Satır indirim yüzdesi |
| `ManualEntryChangepolicy` | bigint |  | Elle giriş değiştirme ilkesi |
| `MatchingAgreementLine` | bigint |  | Eşleşen sözleşme satırı |
| `MCROrderLine2PriceHistoryRef` | bigint |  | Fiyat geçmişi bağlantısı |
| `MultiLnDisc` | numeric |  | Çok satırlı indirim tutarı |
| `MultiLnPercent` | numeric |  | Çok satırlı indirim yüzdesi |
| `Name` | nvarchar |  | Ad |
| `OverDeliveryPct` | numeric |  | Fazla teslimat yüzdesi |
| `PackingUnit` | nvarchar |  | Paketleme birimi |
| `PackingUnitQty` | numeric |  | Paketleme birimi miktarı |
| `PdsBatchAttribAutoRes` | int |  | Parti niteliğine göre otomatik rezervasyon |
| `PdsCWExpectedRetQty` | numeric |  | Beklenen iade miktarı (değişken ağırlık) |
| `PdsCWInventDeliverNow` | numeric |  | Şimdi teslim edilecek stok (değişken ağırlık) |
| `PdsCWQty` | numeric |  | Miktar (değişken ağırlık) |
| `PdsCWRemainInventFinancial` | numeric |  | Finansal kalan stok (değişken ağırlık) |
| `PdsCWRemainInventPhysical` | numeric |  | Fiziksel kalan stok (değişken ağırlık) |
| `PdsExcludeFromRebate` | int |  | Ciro priminden hariç |
| `PdsItemRebateGroupId` | nvarchar |  | Stok ciro primi grubu |
| `PdsSameLot` | int |  | Aynı partiden karşıla |
| `PdsSameLotOverride` | int |  | Aynı parti kuralını geçersiz kıl |
| `Port` | nvarchar |  | Liman |
| `PriceUnit` | numeric |  | Fiyat birimi |
| `ProjCategoryId` | nvarchar |  | Proje kategorisi |
| `ProjId` | nvarchar |  | Proje |
| `ProjLinePropertyId` | nvarchar |  | Proje satır özelliği |
| `ProjTransId` | nvarchar |  | Proje hareketi numarası |
| `PSAContractLineNum` | nvarchar |  | Proje sözleşmesi satır numarası |
| `PSAProjProposalInventQty` | numeric |  | Fatura teklifi stok miktarı |
| `PSAProjProposalQty` | numeric |  | Fatura teklifi miktarı |
| `PurchorderFormNum` | nvarchar |  | Satınalma sipariş formu numarası |
| `QtyOrdered` | numeric |  | Sipariş miktarı |
| `ReceiptDateConfirmed` | datetime |  | Onaylanan teslim alma tarihi |
| `ReceiptDateRequested` | datetime |  | İstenen teslim alma tarihi |
| `RemainInventFinancial` | numeric |  | Finansal kalan stok |
| `RemainInventPhysical` | numeric |  | Fiziksel kalan stok |
| `RemainSalesFinancial` | numeric |  | Satışta finansal kalan |
| `RemainSalesPhysical` | numeric |  | Satışta fiziksel kalan |
| `Reservation` | int |  | Rezervasyon yöntemi |
| `RetailBlockQty` | numeric |  | Perakende engellenen miktar |
| `RetailVariantId` | nvarchar |  | Perakende varyant numarası |
| `ReturnAllowReservation` | int |  | İadede rezervasyona izin ver |
| `ReturnArrivalDate` | datetime |  | İadenin varış tarihi |
| `ReturnClosedDate` | datetime |  | İadenin kapanış tarihi |
| `ReturnDeadline` | datetime |  | İade son tarihi |
| `ReturnDispositionCodeId` | nvarchar |  | İade değerlendirme kodu (satır) |
| `ReturnStatus` | int |  | İade durumu |
| `SalesCategory` | bigint |  | Satış kategorisi |
| `SalesDeliverNow` | numeric |  | Şimdi teslim edilecek satış miktarı |
| `SalesGroup` | nvarchar |  | Komisyon satış grubu |
| `SalesId` | nvarchar |  | Satış siparişi numarası |
| `SalesMarkup` | numeric |  | Satış masrafı |
| `SalesPrice` | numeric |  | Satış fiyatı |
| `SalesQty` | numeric |  | Satış miktarı |
| `SalesStatus` | int |  | Satış durumu (0 boş, 1 açık sipariş, 2 teslim edildi, 3 faturalandı, 4 iptal) |
| `SalesType` | int |  | Satış türü (0 günlük, 2 abonelik, 3 satış siparişi, 4 iade, 6 proje stok ihtiyacı) |
| `SalesUnit` | nvarchar |  | Satış birimi |
| `Scrap` | int |  | Fire |
| `ServiceOrderId` | nvarchar |  | Servis emri |
| `ShipCarrierAccount` | nvarchar |  | Taşıyıcıdaki hesap |
| `ShipCarrierAccountCode` | nvarchar |  | Taşıyıcı hesap kodu |
| `ShipCarrierDlvType` | int |  | Taşıyıcı teslimat türü |
| `ShipCarrierId` | nvarchar |  | Taşıyıcı |
| `ShipCarrierName` | nvarchar |  | Taşıyıcı adı |
| `ShipCarrierPostalAddress` | bigint |  | Taşıyıcı posta adresi |
| `ShippingDateConfirmed` | datetime |  | Onaylanan sevk tarihi |
| `ShippingDateRequested` | datetime |  | İstenen sevk tarihi |
| `SkipUpdate` | int |  | Güncellemeyi atla |
| `SourceDocumentLine` | bigint |  | Kaynak belge satırı kaydı |
| `StatProcId` | nvarchar |  | İstatistik işlem kodu |
| `StatTriangularDeal` | int |  | Üçgen ticaret |
| `StockedProduct` | int |  | Stoklu ürün |
| `SystemEntryChangePolicy` | bigint |  | Sistem kaydını değiştirme ilkesi |
| `SystemEntrySource` | int |  | Kaydı oluşturan sistem kaynağı |
| `TaxAutogenerated` | int |  | Vergi otomatik oluştu |
| `TaxGroup` | nvarchar |  | Vergi grubu |
| `TaxItemGroup` | nvarchar |  | Stok vergi grubu |
| `TaxWithholdGroup` | nvarchar |  | Stopaj grubu |
| `TransactionCode` | nvarchar |  | İşlem kodu |
| `Transport` | nvarchar |  | Taşıma |
| `UnderDeliveryPct` | numeric |  | Eksik teslimat yüzdesi |
| `IntrastatCommodity` | bigint |  | Intrastat mal kodu kaydı |
| `OrigCountryRegionId` | nvarchar |  | Menşe ülkesi |
| `OrigStateId` | nvarchar |  | Çıkış ili kodu |
| `QuantityErrorCorrectionMethods` | varbinary |  | Miktar hatası düzeltme yöntemleri |
| `SkipCreateMarkup` | int |  | Masraf oluşturmayı atla |
| `SourcingCompanyId` | nvarchar |  | Tedarik eden şirket |
| `SourcingInventSiteId` | nvarchar |  | Tedarik sitesi |
| `SourcingInventLocationId` | nvarchar |  | Tedarik deposu |
| `SourcingVendAccount` | nvarchar |  | Tedarik satıcısı |
| `SourcingOrigin` | int |  | Tedarikin kaynağı |
| `SkipDefaultingSourcingVendor` | int |  | Kaynak satıcı kendiliğinden atanmasın mı? |
| `SkipIntercompanyPurchOrderAccountingDistribution` | int |  | Şirketler arası siparişte muhasebe dağıtımı atlansın mı? |
| `LineCreationSequenceNumber` | int |  | Satır oluşturma sırası |
| `SyncPurchLine` | int |  | Satınalma satırını eşitle |
| `SyncIntercompanyPurchLine` | int |  | Karşı şirketteki satınalma satırını eşitle |
| `SkipDeliveryScheduleUpdate` | int |  | Teslimat planı güncellemesini atla |
| `SkipAssignInventTransId` | int |  | Lot atamayı atla |
| `AutoCreateInterCompanyOrders` | int |  | Şirketler arası siparişi otomatik oluştur |
| `AccountingDistributionTemplate` | bigint |  | Muhasebe dağılımı şablonu |
| `SkipPriceDiscCalc` | int |  | Fiyat ve iskonto hesaplamasını atla |
| `McrMarginPercent` | numeric |  | Marj yüzdesi |
| `McrMarginUpdated` | int |  | Marj güncellendi |
| `SalesSalesOrderCreationMethod` | int |  | Siparişin oluşturulma biçimi |
| `BillSchProrate` | int |  | Faturalama planı gün bazında bölünsün mü? |
| `BillSchIsActualDate` | int |  | Faturalama planında gerçek tarih mi kullanılsın? |
| `BillSchPercent` | int |  | Faturalama planı yüzdesi |
| `BillSchFrequency` | int |  | Faturalama sıklığı |
| `BillSchRenewable` | int |  | Faturalama planı yenilenir mi? |
| `BillSchRenewalDate` | datetime |  | Faturalama planının yenilenme tarihi |
| `BillSchNumberOfInstallments` | int |  | Taksit sayısı |
| `DOMIterations` | int |  | Dağıtık sipariş yönetimi: deneme sayısı |
| `DOMProcessed` | int |  | Dağıtık sipariş yönetimi: işlendi mi? |
| `DOMProcessedDateTime` | datetime |  | Dağıtık sipariş yönetimi: işlenme zamanı |
| `DOMRecVersion` | int |  | Dağıtık sipariş yönetimi: kayıt sürümü |
| `DOMIgnore` | int |  | Dağıtık sipariş yönetimi dışında mı? |
| `DOMExceptionType` | int |  | Dağıtık sipariş yönetimi: istisna türü |
| `RevRecRevenueScheduleID` | nvarchar |  | Gelir planı |
| `RevRecOccurrences` | int |  | Gelir planı yinelenme sayısı |
| `RevRecBundle` | int |  | Gelir paketi |
| `RevRecIsBundleComponent` | int |  | Paket bileşeni mi? |
| `RevRecBundleNetAmount` | numeric |  | Paket net tutarı |
| `RevRecBundleParent` | nvarchar |  | Paketin üst satırı |
| `RevRecBundleQty` | numeric |  | Paket miktarı |
| `RevRecBundleRatio` | numeric |  | Paket oranı |
| `RevRecContractEndDate` | datetime |  | Gelir sözleşmesi bitiş tarihi |
| `RevRecContractStartDate` | datetime |  | Gelir sözleşmesi başlangıç tarihi |
| `RevRecBundleLineDisc` | numeric |  | Paket satır indirimi |
| `RevRecBundleLinePercent` | numeric |  | Paket satır indirim yüzdesi |
| `RevRecBundleQtyOrdered` | numeric |  | Paket sipariş miktarı |
| `RevRecBundleRemainInventPhysical` | numeric |  | Pakette fiziksel kalan stok |
| `RevRecBundleRemainSalesPhysical` | numeric |  | Pakette fiziksel kalan satış |
| `RevRecBundleSalesPrice` | numeric |  | Paket satış fiyatı |
| `RevRecBundleSalesStatus` | int |  | Paket satış durumu |
| `RevRecBundleMainParent` | nvarchar |  | Paketin ana satırı |
| `BillSchRevRecArrears` | int |  | Gelir dönem sonunda mı tahakkuk etsin? |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BarCodeType` | [`BarcodeSetup`](13-urun.md#barcodesetup) | barcodeSetupId ile eşleşir |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `CustAccount` | [`CustTable`](04-musteri.md#custtable) | AccountNum ile eşleşir |
| `CustGroup` | [`CustGroup`](04-musteri.md#custgroup) | CustGroup ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | RecId ile eşleşir |
| `DlvMode` | [`DlvMode`](#dlvmode) | Code ile eşleşir |
| `DlvTerm` | [`DlvTerm`](#dlvterm) | Code ile eşleşir |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemBOMId` | [`BOMTable`](16-uretim.md#bomtable) | BOMId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `ItemRouteId` | [`RouteTable`](16-uretim.md#routetable) | RouteId ile eşleşir |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |
| `ProjCategoryId` | [`ProjCategory`](18-proje.md#projcategory) | CategoryId ile eşleşir |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | ProjId ile eşleşir |
| `ProjLinePropertyId` | [`ProjLineProperty`](18-proje.md#projlineproperty) | LinePropertyId ile eşleşir |
| `ReturnDispositionCodeId` | [`ReturnDispositionCode`](#returndispositioncode) | DispositionCodeId ile eşleşir |
| `SalesGroup` | [`CommissionSalesGroup`](#commissionsalesgroup) | GroupId ile eşleşir |
| `SalesId` | [`SalesTable`](#salestable) | SalesId ile eşleşir |
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | RecId ile eşleşir |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |
| `OrigCountryRegionId` | [`LogisticsAddressCountryRegion`](22-kurulus-adres.md#logisticsaddresscountryregion) | CountryRegionId ile eşleşir |
| `SourcingVendAccount` | [`VendTable`](05-satici.md#vendtable) | AccountNum ile eşleşir |

## SalesQuotationTable

Satış teklifi başlığı

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `PSAEstdProjDuration`, `PSAEstProjEndDate`, `PSAEstProjStartDate`, `PSAExternalDescription`, `PSAInternalDescription`, `PSAWizardNotOk`, `ServiceId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LineDisc` | nvarchar |  | Satır indirimi |
| `QuotationId` | nvarchar |  | Teklif numarası |
| `AddressRefRecId` | bigint |  | Adresin kaynak kaydı |
| `AddressRefTableId` | int |  | Adresin kaynak tablosu |
| `BankDocumentType` | int |  | Banka belgesi türü |
| `BusRelAccount` | nvarchar |  | İş ortağı hesabı |
| `CallListID` | nvarchar |  | Arama listesi |
| `CampaignId` | nvarchar |  | Kampanya |
| `CashDisc` | nvarchar |  | Nakit indirimi |
| `CashDiscPercent` | numeric |  | Nakit indirimi yüzdesi |
| `CommissionGroup` | nvarchar |  | Komisyon grubu |
| `ConfirmDate` | datetime |  | Onay günü |
| `ContactPersonId` | nvarchar |  | İlgili kişi kodu |
| `CountyOrigDest` | nvarchar |  | Çıkış veya varış ilçesi |
| `CovStatus` | int |  | Karşılama durumu |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `CustAccount` | nvarchar |  | Müşteri hesabı |
| `CustomerRef` | nvarchar |  | Müşteri referansı |
| `CustPurchaseOrder` | nvarchar |  | Müşterinin satınalma siparişi |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DeliveryDateControlType` | int |  | Teslimat tarihi denetimi |
| `DeliveryName` | nvarchar |  | Teslimat adı |
| `DeliveryPostalAddress` | bigint |  | Teslimat posta adresi |
| `DiscPercent` | numeric |  | İndirim yüzdesi |
| `DlvMode` | nvarchar |  | Teslim şekli |
| `DlvReason` | nvarchar |  | Teslim nedeni |
| `DlvTerm` | nvarchar |  | Teslim koşulu |
| `DocuConclusion` | nvarchar |  | Belge kapanış metni |
| `DocuIntro` | nvarchar |  | Belge giriş metni |
| `DocuTitle` | nvarchar |  | Belge başlığı |
| `Email` | nvarchar |  | E-posta |
| `EndDisc` | nvarchar |  | Fatura altı indirim |
| `EnterpriseNumber` | nvarchar |  | Kurum numarası |
| `Estimate` | numeric |  | Tahmin |
| `ExportReason` | nvarchar |  | İhracat nedeni |
| `FixedDueDate` | datetime |  | Sabit vade tarihi |
| `FixedExchRate` | numeric |  | Sabit kur |
| `ReportingCurrencyFixedExchRate` | numeric |  | Sabit raporlama kuru |
| `FreightSlipType` | int |  | Navlun fişi türü |
| `FreightZone` | nvarchar |  | Navlun bölgesi |
| `InclTax` | int |  | Vergi dahil |
| `InventLocationId` | nvarchar |  | Depo |
| `InventSiteId` | nvarchar |  | Site (tesis) |
| `InvoiceAccount` | nvarchar |  | Fatura hesabı (faturanın kesildiği cari) |
| `LanguageId` | nvarchar |  | Dil kodu |
| `Listcode` | int |  | AB satış listesi kodu |
| `ManualEntryChangepolicy` | bigint |  | Elle giriş değiştirme ilkesi |
| `MarkupGroup` | nvarchar |  | Masraf grubu |
| `ModelId` | nvarchar |  | Model kodu |
| `MultiLineDisc` | nvarchar |  | Çok satırlı indirim |
| `NumberSequenceGroup` | nvarchar |  | Numara serisi grubu |
| `OpportunityId` | nvarchar |  | Fırsat numarası |
| `OrigQuotationId` | nvarchar |  | Kaynak teklif numarası |
| `Payment` | nvarchar |  | Ödeme koşulu |
| `PaymMode` | nvarchar |  | Ödeme yöntemi |
| `PaymSpec` | nvarchar |  | Ödeme belirtimi |
| `Port` | nvarchar |  | Liman |
| `PostingProfile` | nvarchar |  | Kayıt profili |
| `PriceGroupId` | nvarchar |  | Fiyat grubu kodu |
| `ProjIdRef` | nvarchar |  | Bağlı proje |
| `ProjInvoiceProjId` | nvarchar |  | Faturalanan proje sözleşmesi |
| `PSASchedCalendarId` | nvarchar |  | Plan takvimi |
| `PSASchedIgnoreCalendar` | int |  | Plan takvimini yok say |
| `QuotationCategory` | nvarchar |  | Teklif kategorisi |
| `QuotationExpiryDate` | datetime |  | Teklifin geçerlilik sonu |
| `QuotationFollowupActivity` | nvarchar |  | Teklif takip aktivitesi |
| `QuotationFollowUpDate` | datetime |  | Teklif takip tarihi |
| `QuotationName` | nvarchar |  | Teklif adı |
| `QuotationStatus` | int |  | Teklif durumu |
| `QuotationType` | int |  | Teklif türü bilgisi |
| `ReasonId` | nvarchar |  | Neden kodu |
| `ReceiptDateRequested` | datetime |  | İstenen teslim alma tarihi |
| `RetailChannelTable` | bigint |  | Satış kanalı kaydı |
| `SalesGroup` | nvarchar |  | Komisyon satış grubu |
| `SalesIdRef` | nvarchar |  | Tekliften oluşan sipariş |
| `SalesOriginId` | nvarchar |  | Satış kaynağı |
| `SalesPoolId` | nvarchar |  | Satış havuzu |
| `SalesUnitId` | nvarchar |  | Satış birimi kodu |
| `SettleVoucher` | int |  | Kapatma fişi |
| `ShippingDateRequested` | datetime |  | İstenen sevk tarihi |
| `StatProcId` | nvarchar |  | İstatistik işlem kodu |
| `SystemEntryChangePolicy` | bigint |  | Sistem kaydını değiştirme ilkesi |
| `SystemEntrySource` | int |  | Kaydı oluşturan sistem kaynağı |
| `TaxGroup` | nvarchar |  | Vergi grubu |
| `TemplateActive` | int |  | Şablon etkin mi? |
| `TemplateGroupId` | nvarchar |  | Şablon grubu |
| `TemplateName` | nvarchar |  | Şablon adı |
| `Touched` | int |  | Elle değiştirildi (işaret) |
| `TransactionCode` | nvarchar |  | İşlem kodu |
| `TransferredToForecast` | int |  | Tahmine aktarıldı mı? |
| `TransferredToItemReq` | int |  | Malzeme ihtiyacına aktarıldı mı? |
| `Transport` | nvarchar |  | Taşıma |
| `URL` | nvarchar |  | Web adresi |
| `VATNum` | nvarchar |  | Vergi numarası |
| `WorkerSalesResponsible` | bigint |  | Satıştan sorumlu çalışan |
| `WorkerSalesTaker` | bigint |  | Siparişi alan çalışan |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CashDisc` | [`CashDisc`](05-satici.md#cashdisc) | CashDiscCode ile eşleşir |
| `ContactPersonId` | [`ContactPerson`](11-crm.md#contactperson) | ContactPersonId ile eşleşir |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `CustAccount` | [`CustTable`](04-musteri.md#custtable) | AccountNum ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | RecId ile eşleşir |
| `DlvMode` | [`DlvMode`](#dlvmode) | Code ile eşleşir |
| `DlvTerm` | [`DlvTerm`](#dlvterm) | Code ile eşleşir |
| `InventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | InventLocationId ile eşleşir |
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | SiteId ile eşleşir |
| `MarkupGroup` | [`MarkupGroup`](05-satici.md#markupgroup) | GroupId ile eşleşir |
| `ModelId` | [`ForecastModel`](17-planlama.md#forecastmodel) | ModelId ile eşleşir |
| `Payment` | [`PaymTerm`](05-satici.md#paymterm) | PaymTermId ile eşleşir |
| `PaymMode` | [`CustPaymModeTable`](04-musteri.md#custpaymmodetable) | PaymMode ile eşleşir |
| `PostingProfile` | [`CustLedger`](04-musteri.md#custledger) | PostingProfile ile eşleşir |
| `PriceGroupId` | [`PriceDiscGroup`](10-fiyat.md#pricediscgroup) | GroupId ile eşleşir |
| `ProjInvoiceProjId` | [`ProjInvoiceTable`](18-proje.md#projinvoicetable) | ProjInvoiceProjId ile eşleşir |
| `SalesGroup` | [`CommissionSalesGroup`](#commissionsalesgroup) | GroupId ile eşleşir |
| `SalesOriginId` | [`SalesOrigin`](#salesorigin) | OriginId ile eşleşir |
| `SalesPoolId` | [`SalesPool`](#salespool) | SalesPoolId ile eşleşir |
| `SalesUnitId` | [`smmSalesUnit`](11-crm.md#smmsalesunit) | SalesUnitId ile eşleşir |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |

## SalesQuotationLine

Satış teklifi satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OffsetCompany` | nvarchar |  | Karşı hesabın şirketi |
| `AccountType` | int |  | Hesap türü |
| `AddressRefRecId` | bigint |  | Adresin kaynak kaydı |
| `AddressRefTableId` | int |  | Adresin kaynak tablosu |
| `BarCode` | nvarchar |  | Barkod |
| `BarCodeType` | nvarchar |  | Barkod türü |
| `Company` | nvarchar |  | Şirket |
| `ConfirmedDlv` | datetime |  | Onaylanan teslim tarihi |
| `CostPrice` | numeric |  | Birim maliyet |
| `CountyOrigDest` | nvarchar |  | Çıkış veya varış ilçesi |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `CustAccount` | nvarchar |  | Müşteri hesabı |
| `CustomerRef` | nvarchar |  | Müşteri referansı |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DeliveryDateControlType` | int |  | Teslimat tarihi denetimi |
| `DeliveryName` | nvarchar |  | Teslimat adı |
| `DeliveryPostalAddress` | bigint |  | Teslimat posta adresi |
| `DlvMode` | nvarchar |  | Teslim şekli |
| `DlvTerm` | nvarchar |  | Teslim koşulu |
| `EndDate` | datetime |  | Bitiş tarihi |
| `ExternalItemId` | nvarchar |  | Karşı tarafın stok kodu |
| `InventDeliverNow` | numeric |  | Şimdi teslim edilecek miktar (stok birimi) |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `InventRefId` | nvarchar |  | Referans belge numarası |
| `InventRefTransId` | nvarchar |  | Referans lot kimliği |
| `InventRefType` | int |  | Referans türü |
| `InventTransId` | nvarchar |  | Lot kimliği (stok hareketi bağlantısı) |
| `ItemBOMId` | nvarchar |  | Stokun ürün ağacı |
| `ItemId` | nvarchar |  | Stok kodu |
| `ItemRouteId` | nvarchar |  | Stokun rotası |
| `LedgerDimension` | bigint |  | Hesap ve boyut birleşimi (LedgerDimension) |
| `LineAmount` | numeric |  | Satır tutarı |
| `LineDeliveryType` | int |  | Satır teslimat türü |
| `LineDisc` | numeric |  | Satır indirimi |
| `LineHeader` | nvarchar |  | Satır başlığı |
| `LineNum` | numeric |  | Satır numarası |
| `LinePercent` | numeric |  | Satır indirim yüzdesi |
| `LinePropertyId` | nvarchar |  | Satır özelliği |
| `ManualEntryChangepolicy` | bigint |  | Elle giriş değiştirme ilkesi |
| `MCROrderLine2PriceHistoryRef` | bigint |  | Fiyat geçmişi bağlantısı |
| `MultiLnDisc` | numeric |  | Çok satırlı indirim tutarı |
| `MultiLnPercent` | numeric |  | Çok satırlı indirim yüzdesi |
| `Name` | nvarchar |  | Ad |
| `NewSalesPrice` | numeric |  | Yeni satış fiyatı |
| `NewTotalContributionRatio` | numeric |  | Yeni toplam katkı oranı |
| `OffsetAccountType` | int |  | Karşı hesap türü |
| `OffsetLedgerDimension` | bigint |  | Karşı hesap ve boyut birleşimi |
| `OffsetTxt` | nvarchar |  | Karşı hareket metni |
| `OrigCostPrice` | numeric |  | İlk maliyet fiyatı |
| `OverDeliveryPct` | numeric |  | Fazla teslimat yüzdesi |
| `PackingUnit` | nvarchar |  | Paketleme birimi |
| `PackingUnitQty` | numeric |  | Paketleme birimi miktarı |
| `PdsCWDeliverNow` | numeric |  | Şimdi teslim edilecek (değişken ağırlık) |
| `PdsCWQty` | numeric |  | Miktar (değişken ağırlık) |
| `PdsCWRemainInventPhysical` | numeric |  | Fiziksel kalan stok (değişken ağırlık) |
| `Port` | nvarchar |  | Liman |
| `PriceCalcId` | nvarchar |  | Fiyat hesaplama kimliği |
| `PriceUnit` | numeric |  | Fiyat birimi |
| `ProjActivity` | nvarchar |  | Proje aktivitesi |
| `ProjCategoryId` | nvarchar |  | Proje kategorisi |
| `ProjDescription` | nvarchar |  | Proje açıklaması |
| `ProjectResource` | bigint |  | Proje kaynağı |
| `ProjTransType` | int |  | Proje hareket türü |
| `PSARefRecId` | bigint |  | Proje referans kaydı |
| `QtyOrdered` | numeric |  | Sipariş miktarı |
| `QuotationId` | nvarchar |  | Teklif numarası |
| `QuotationStatus` | int |  | Teklif durumu |
| `QuotationType` | int |  | Teklif türü bilgisi |
| `ReceiptDateRequested` | datetime |  | İstenen teslim alma tarihi |
| `RemainInventPhysical` | numeric |  | Fiziksel kalan stok |
| `RemainSalesFinancial` | numeric |  | Satışta finansal kalan |
| `RemainSalesPhysical` | numeric |  | Satışta fiziksel kalan |
| `RetailVariantId` | nvarchar |  | Perakende varyant numarası |
| `SalesCategory` | bigint |  | Satış kategorisi |
| `SalesDeliverNow` | numeric |  | Şimdi teslim edilecek satış miktarı |
| `SalesGroup` | nvarchar |  | Komisyon satış grubu |
| `SalesMarkup` | numeric |  | Satış masrafı |
| `SalesPrice` | numeric |  | Satış fiyatı |
| `SalesQty` | numeric |  | Satış miktarı |
| `SalesUnit` | nvarchar |  | Satış birimi |
| `ShippingDateRequested` | datetime |  | İstenen sevk tarihi |
| `StartDate` | datetime |  | Başlangıç tarihi |
| `StatProcId` | nvarchar |  | İstatistik işlem kodu |
| `StatTriangularDeal` | int |  | Üçgen ticaret |
| `StockedProduct` | int |  | Stoklu ürün |
| `SystemEntryChangePolicy` | bigint |  | Sistem kaydını değiştirme ilkesi |
| `SystemEntrySource` | int |  | Kaydı oluşturan sistem kaynağı |
| `TaxAutoGenerated` | int |  | Vergi otomatik oluştu |
| `TaxGroup` | nvarchar |  | Vergi grubu |
| `TaxItemGroup` | nvarchar |  | Stok vergi grubu |
| `TransactionCode` | nvarchar |  | İşlem kodu |
| `TransDate` | datetime |  | Hareket tarihi |
| `Transferred2Forecast` | int |  | Tahmine aktarıldı mı? |
| `Transferred2ItemReq` | int |  | Malzeme ihtiyacına aktarıldı mı? |
| `Transferred2Journal` | int |  | Günlüğe aktarıldı mı? |
| `Transport` | nvarchar |  | Taşıma |
| `UnderDeliveryPct` | numeric |  | Eksik teslimat yüzdesi |
| `IntrastatCommodity` | bigint |  | Intrastat mal kodu kaydı |
| `OrigCountryRegionId` | nvarchar |  | Menşe ülkesi |
| `OrigStateId` | nvarchar |  | Çıkış ili kodu |
| `LineCreationSequenceNumber` | int |  | Satır oluşturma sırası |
| `SkipDeliveryScheduleUpdate` | int |  | Teslimat planı güncellemesini atla |
| `SkipAssignInventTransId` | int |  | Lot atamayı atla |
| `SkipDefaultingCostPrice` | int |  | Maliyet fiyatı kendiliğinden gelmesin mi? |
| `SkipDefaultingSalesPrice` | int |  | Satış fiyatı kendiliğinden gelmesin mi? |
| `QuantityErrorCorrectionMethods` | varbinary |  | Miktar hatası düzeltme yöntemleri |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BarCodeType` | [`BarcodeSetup`](13-urun.md#barcodesetup) | barcodeSetupId ile eşleşir |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `CustAccount` | [`CustTable`](04-musteri.md#custtable) | AccountNum ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | RecId ile eşleşir |
| `DlvMode` | [`DlvMode`](#dlvmode) | Code ile eşleşir |
| `DlvTerm` | [`DlvTerm`](#dlvterm) | Code ile eşleşir |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemBOMId` | [`BOMTable`](16-uretim.md#bomtable) | BOMId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `ItemRouteId` | [`RouteTable`](16-uretim.md#routetable) | RouteId ile eşleşir |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |
| `LinePropertyId` | [`ProjLineProperty`](18-proje.md#projlineproperty) | LinePropertyId ile eşleşir |
| `OffsetLedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |
| `ProjCategoryId` | [`ProjCategory`](18-proje.md#projcategory) | CategoryId ile eşleşir |
| `SalesGroup` | [`CommissionSalesGroup`](#commissionsalesgroup) | GroupId ile eşleşir |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |
| `OrigCountryRegionId` | [`LogisticsAddressCountryRegion`](22-kurulus-adres.md#logisticsaddresscountryregion) | CountryRegionId ile eşleşir |

## CustQuotationJour

Gönderilen teklif belgeleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `Assessment`, `QuotationAmount`, `QuotationAmountMST`, `QuotationDocNum`, `RespiteDate`, `RoundOffMST`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OrderAccount` | nvarchar |  | Siparişi veren cari |
| `BusRelAccount` | nvarchar |  | İş ortağı hesabı |
| `CampaignId` | nvarchar |  | Kampanya |
| `CashDiscCode` | nvarchar |  | Nakit indirimi kodu |
| `CashDiscPercent` | numeric |  | Nakit indirimi yüzdesi |
| `CostValue` | numeric |  | Maliyet değeri |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `CustGroup` | nvarchar |  | Müşteri grubu |
| `CustomerRef` | nvarchar |  | Müşteri referansı |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DeliveryName` | nvarchar |  | Teslimat adı |
| `DeliveryPostalAddress` | bigint |  | Teslimat posta adresi |
| `DlvMode` | nvarchar |  | Teslim şekli |
| `DlvTerm` | nvarchar |  | Teslim koşulu |
| `EndDisc` | numeric |  | Fatura altı indirim |
| `EndDiscMST` | numeric |  | Fatura altı indirim (şirket para birimi) |
| `ExchRate` | numeric |  | Döviz kuru |
| `ExchRateSecondary` | numeric |  | İkincil kur |
| `FixedDueDate` | datetime |  | Sabit vade tarihi |
| `InclTax` | int |  | Vergi dahil |
| `InterCompanyPosted` | int |  | Şirketler arası kayıt yapıldı |
| `InvoiceAccount` | nvarchar |  | Fatura hesabı (faturanın kesildiği cari) |
| `LanguageId` | nvarchar |  | Dil kodu |
| `ModelId` | nvarchar |  | Model kodu |
| `ParmId` | nvarchar |  | Kaydetme işlemi numarası |
| `Payment` | nvarchar |  | Ödeme koşulu |
| `ProjIdRef` | nvarchar |  | Bağlı proje |
| `ProjInvoiceProjId` | nvarchar |  | Faturalanan proje sözleşmesi |
| `PurchaseOrder` | nvarchar |  | Satınalma siparişi |
| `Qty` | numeric |  | Miktar |
| `QuotationDate` | datetime |  | Teklif tarihi |
| `QuotationId` | nvarchar |  | Teklif numarası |
| `QuotationType` | int |  | Teklif türü bilgisi |
| `RoundOff` | numeric |  | Yuvarlama |
| `SalesBalance` | numeric |  | Satış bakiyesi |
| `SalesBalanceMST` | numeric |  | Satış bakiyesi (şirket para birimi) |
| `SalesId` | nvarchar |  | Satış siparişi numarası |
| `SumLineDisc` | numeric |  | Satır indirimleri toplamı |
| `SumLineDiscMST` | numeric |  | Satır indirimleri toplamı (şirket para birimi) |
| `SumMarkup` | numeric |  | Masraf toplamı |
| `SumMarkupMST` | numeric |  | Masraf toplamı (şirket para birimi) |
| `SumTax` | numeric |  | Vergi toplamı |
| `SumTaxMST` | numeric |  | Vergi toplamı (şirket para birimi) |
| `Triangulation` | int |  | Üçgen işlem |
| `Volume` | numeric |  | Hacim |
| `Weight` | numeric |  | Ağırlık |
| `WorkerSalesTaker` | bigint |  | Siparişi alan çalışan |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CashDiscCode` | [`CashDisc`](05-satici.md#cashdisc) | CashDiscCode ile eşleşir |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `CustGroup` | [`CustGroup`](04-musteri.md#custgroup) | CustGroup ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | RecId ile eşleşir |
| `DlvMode` | [`DlvMode`](#dlvmode) | Code ile eşleşir |
| `DlvTerm` | [`DlvTerm`](#dlvterm) | Code ile eşleşir |
| `ModelId` | [`ForecastModel`](17-planlama.md#forecastmodel) | ModelId ile eşleşir |
| `Payment` | [`PaymTerm`](05-satici.md#paymterm) | PaymTermId ile eşleşir |
| `ProjInvoiceProjId` | [`ProjInvoiceTable`](18-proje.md#projinvoicetable) | ProjInvoiceProjId ile eşleşir |
| `SalesId` | [`SalesTable`](#salestable) | SalesId ile eşleşir |

## CustQuotationTrans

Gönderilen teklifin satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OffsetCompany` | nvarchar |  | Karşı hesabın şirketi |
| `AccountType` | int |  | Hesap türü |
| `ActivityId` | nvarchar |  | Aktivite kimliği |
| `Company` | nvarchar |  | Şirket |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DiscAmount` | numeric |  | İndirim tutarı |
| `DiscPercent` | numeric |  | İndirim yüzdesi |
| `DlvDate` | datetime |  | Teslim tarihi |
| `DlvTerm` | nvarchar |  | Teslim koşulu |
| `EndDate` | datetime |  | Bitiş tarihi |
| `ExternalItemId` | nvarchar |  | Karşı tarafın stok kodu |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `InventQty` | numeric |  | Stok miktarı |
| `InventTransId` | nvarchar |  | Lot kimliği (stok hareketi bağlantısı) |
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
| `LinePropertyId` | nvarchar |  | Satır özelliği |
| `MultiLnDisc` | numeric |  | Çok satırlı indirim tutarı |
| `MultiLnPercent` | numeric |  | Çok satırlı indirim yüzdesi |
| `Name` | nvarchar |  | Ad |
| `OffsetAccountType` | int |  | Karşı hesap türü |
| `OffsetTxt` | nvarchar |  | Karşı hareket metni |
| `origQuotationId` | nvarchar |  | Kaynak teklif numarası |
| `OrigSalesId` | nvarchar |  | Asıl satış siparişi |
| `PdsCWQty` | numeric |  | Miktar (değişken ağırlık) |
| `PriceUnit` | numeric |  | Fiyat birimi |
| `ProjCategoryId` | nvarchar |  | Proje kategorisi |
| `ProjDescription` | nvarchar |  | Proje açıklaması |
| `ProjectResource` | bigint |  | Proje kaynağı |
| `ProjTransType` | int |  | Proje hareket türü |
| `Qty` | numeric |  | Miktar |
| `QuotationDate` | datetime |  | Teklif tarihi |
| `QuotationId` | nvarchar |  | Teklif numarası |
| `SalesCategory` | bigint |  | Satış kategorisi |
| `SalesGroup` | nvarchar |  | Komisyon satış grubu |
| `SalesId` | nvarchar |  | Satış siparişi numarası |
| `SalesMarkup` | numeric |  | Satış masrafı |
| `SalesPrice` | numeric |  | Satış fiyatı |
| `SalesUnit` | nvarchar |  | Satış birimi |
| `StartDate` | datetime |  | Başlangıç tarihi |
| `StockedProduct` | int |  | Stoklu ürün |
| `TaxAmount` | numeric |  | Vergi tutarı |
| `TaxAmountMST` | numeric |  | Vergi tutarı (şirket para birimi) |
| `TaxGroup` | nvarchar |  | Vergi grubu |
| `TaxItemGroup` | nvarchar |  | Stok vergi grubu |
| `TaxWriteCode` | nvarchar |  | Vergi yazma kodu |
| `TransDate` | datetime |  | Hareket tarihi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `DlvTerm` | [`DlvTerm`](#dlvterm) | Code ile eşleşir |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |
| `LinePropertyId` | [`ProjLineProperty`](18-proje.md#projlineproperty) | LinePropertyId ile eşleşir |
| `ProjCategoryId` | [`ProjCategory`](18-proje.md#projcategory) | CategoryId ile eşleşir |
| `SalesGroup` | [`CommissionSalesGroup`](#commissionsalesgroup) | GroupId ile eşleşir |
| `SalesId` | [`SalesTable`](#salestable) | SalesId ile eşleşir |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |

## CustConfirmJour

Sipariş onay belgeleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ConfirmAmount`, `ConfirmDocNum`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OrderAccount` | nvarchar |  | Siparişi veren cari |
| `CashDiscCode` | nvarchar |  | Nakit indirimi kodu |
| `CashDiscPercent` | numeric |  | Nakit indirimi yüzdesi |
| `ConfirmDate` | datetime |  | Onay günü |
| `ConfirmId` | nvarchar |  | Onay kimliği |
| `CostValue` | numeric |  | Maliyet değeri |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `CustGroup` | nvarchar |  | Müşteri grubu |
| `CustomerRef` | nvarchar |  | Müşteri referansı |
| `Deadline` | datetime |  | Son tarih |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DeliveryName` | nvarchar |  | Teslimat adı |
| `DeliveryPostalAddress` | bigint |  | Teslimat posta adresi |
| `DlvMode` | nvarchar |  | Teslim şekli |
| `DlvTerm` | nvarchar |  | Teslim koşulu |
| `EndDisc` | numeric |  | Fatura altı indirim |
| `ExchRate` | numeric |  | Döviz kuru |
| `ExchRateSecondary` | numeric |  | İkincil kur |
| `FixedDueDate` | datetime |  | Sabit vade tarihi |
| `InclTax` | int |  | Vergi dahil |
| `InterCompanyPosted` | int |  | Şirketler arası kayıt yapıldı |
| `InvoiceAccount` | nvarchar |  | Fatura hesabı (faturanın kesildiği cari) |
| `LanguageId` | nvarchar |  | Dil kodu |
| `ParmId` | nvarchar |  | Kaydetme işlemi numarası |
| `Payment` | nvarchar |  | Ödeme koşulu |
| `PurchaseOrder` | nvarchar |  | Satınalma siparişi |
| `Qty` | numeric |  | Miktar |
| `RoundOff` | numeric |  | Yuvarlama |
| `SalesBalance` | numeric |  | Satış bakiyesi |
| `SalesId` | nvarchar |  | Satış siparişi numarası |
| `SumLineDisc` | numeric |  | Satır indirimleri toplamı |
| `SumMarkup` | numeric |  | Masraf toplamı |
| `SumTax` | numeric |  | Vergi toplamı |
| `Triangulation` | int |  | Üçgen işlem |
| `Volume` | numeric |  | Hacim |
| `Weight` | numeric |  | Ağırlık |
| `WorkerSalesTaker` | bigint |  | Siparişi alan çalışan |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CashDiscCode` | [`CashDisc`](05-satici.md#cashdisc) | CashDiscCode ile eşleşir |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `CustGroup` | [`CustGroup`](04-musteri.md#custgroup) | CustGroup ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | RecId ile eşleşir |
| `DlvMode` | [`DlvMode`](#dlvmode) | Code ile eşleşir |
| `DlvTerm` | [`DlvTerm`](#dlvterm) | Code ile eşleşir |
| `Payment` | [`PaymTerm`](05-satici.md#paymterm) | PaymTermId ile eşleşir |
| `SalesId` | [`SalesTable`](#salestable) | SalesId ile eşleşir |

## CustConfirmTrans

Sipariş onayının satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ConfirmDate` | datetime |  | Onay günü |
| `ConfirmId` | nvarchar |  | Onay kimliği |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DiscAmount` | numeric |  | İndirim tutarı |
| `DiscPercent` | numeric |  | İndirim yüzdesi |
| `DlvDate` | datetime |  | Teslim tarihi |
| `DlvTerm` | nvarchar |  | Teslim koşulu |
| `ExternalItemId` | nvarchar |  | Karşı tarafın stok kodu |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `InventQty` | numeric |  | Stok miktarı |
| `InventTransId` | nvarchar |  | Lot kimliği (stok hareketi bağlantısı) |
| `ItemId` | nvarchar |  | Stok kodu |
| `LineAmount` | numeric |  | Satır tutarı |
| `LineAmountTax` | numeric |  | Satırın vergi tutarı |
| `LineDisc` | numeric |  | Satır indirimi |
| `LineHeader` | nvarchar |  | Satır başlığı |
| `LineNum` | numeric |  | Satır numarası |
| `LinePercent` | numeric |  | Satır indirim yüzdesi |
| `MultiLnDisc` | numeric |  | Çok satırlı indirim tutarı |
| `MultiLnPercent` | numeric |  | Çok satırlı indirim yüzdesi |
| `Name` | nvarchar |  | Ad |
| `OrigSalesId` | nvarchar |  | Asıl satış siparişi |
| `PdsCWQty` | numeric |  | Miktar (değişken ağırlık) |
| `PriceUnit` | numeric |  | Fiyat birimi |
| `Qty` | numeric |  | Miktar |
| `SalesCategory` | bigint |  | Satış kategorisi |
| `SalesGroup` | nvarchar |  | Komisyon satış grubu |
| `SalesId` | nvarchar |  | Satış siparişi numarası |
| `SalesMarkup` | numeric |  | Satış masrafı |
| `SalesPrice` | numeric |  | Satış fiyatı |
| `SalesUnit` | nvarchar |  | Satış birimi |
| `StockedProduct` | int |  | Stoklu ürün |
| `TaxAmount` | numeric |  | Vergi tutarı |
| `TaxGroup` | nvarchar |  | Vergi grubu |
| `TaxItemGroup` | nvarchar |  | Stok vergi grubu |
| `TaxWriteCode` | nvarchar |  | Vergi yazma kodu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `DlvTerm` | [`DlvTerm`](#dlvterm) | Code ile eşleşir |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `SalesGroup` | [`CommissionSalesGroup`](#commissionsalesgroup) | GroupId ile eşleşir |
| `SalesId` | [`SalesTable`](#salestable) | SalesId ile eşleşir |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |

## CustPackingSlipJour

Satış irsaliyesi başlığı

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OrderAccount` | nvarchar |  | Siparişi veren cari |
| `BillOfLadingId` | nvarchar |  | Konşimento numarası |
| `BOLAddress` | nvarchar |  | Taşıma belgesindeki adres |
| `BOLCarrierName` | nvarchar |  | Konşimentodaki taşıyıcı |
| `BOLFreightedBy` | int |  | Navlunu ödeyen |
| `BOLPackageAppearance` | nvarchar |  | Taşıma belgesinde ambalajın görünüşü |
| `Compiler` | bigint |  | Belgeyi hazırlayan |
| `ContactPersonId` | nvarchar |  | İlgili kişi kodu |
| `CustomerRef` | nvarchar |  | Müşteri referansı |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DeliveryDate` | datetime |  | Teslimat tarihi |
| `DeliveryName` | nvarchar |  | Teslimat adı |
| `DeliveryPostalAddress` | bigint |  | Teslimat posta adresi |
| `DlvMode` | nvarchar |  | Teslim şekli |
| `DlvReason` | nvarchar |  | Teslim nedeni |
| `DlvTerm` | nvarchar |  | Teslim koşulu |
| `DocumentDate` | datetime |  | Belge tarihi |
| `ExportReason` | nvarchar |  | İhracat nedeni |
| `FreightSlipNum` | nvarchar |  | Navlun fişi numarası |
| `FreightSlipType` | int |  | Navlun fişi türü |
| `InterCompanyCompanyId` | nvarchar |  | Karşı şirketin kodu |
| `InterCompanyPosted` | int |  | Şirketler arası kayıt yapıldı |
| `InterCompanyPurchId` | nvarchar |  | Karşı şirketteki satınalma siparişi |
| `InternalPackingSlipId` | nvarchar |  | İç irsaliye numarası |
| `IntrastatDispatch` | nvarchar |  | Intrastat bildirim numarası |
| `inventLocationId` | nvarchar |  | Depo |
| `InvoiceAccount` | nvarchar |  | Fatura hesabı (faturanın kesildiği cari) |
| `InvoicePostalAddress` | bigint |  | Fatura posta adresi |
| `InvoicingName` | nvarchar |  | Faturadaki ad |
| `LanguageId` | nvarchar |  | Dil kodu |
| `LedgerVoucher` | nvarchar |  | Muhasebe fişi numarası |
| `ListCode` | int |  | AB satış listesi kodu |
| `NumberSequenceGroup` | nvarchar |  | Numara serisi grubu |
| `PackingSlipId` | nvarchar |  | İrsaliye numarası |
| `ParmId` | nvarchar |  | Kaydetme işlemi numarası |
| `PdsCWQty` | numeric |  | Miktar (değişken ağırlık) |
| `Printed` | int |  | Yazdırıldı |
| `PrintMgmtSiteId` | nvarchar |  | Baskı yönetimi sitesi |
| `PurchaseOrder` | nvarchar |  | Satınalma siparişi |
| `Qty` | numeric |  | Miktar |
| `RefNum` | int |  | Referans no |
| `ReturnItemNum` | nvarchar |  | İade numarası (RMA) |
| `ReturnPackingSlipId` | nvarchar |  | İade irsaliyesi numarası |
| `SalesId` | nvarchar |  | Satış siparişi numarası |
| `SalesType` | int |  | Satış türü (0 günlük, 2 abonelik, 3 satış siparişi, 4 iade, 6 proje stok ihtiyacı) |
| `ShipCarrierAccount` | nvarchar |  | Taşıyıcıdaki hesap |
| `ShipCarrierBlindShipment` | int |  | Göndereni gizli sevkiyat |
| `ShipCarrierDeliveryContact` | nvarchar |  | Taşıyıcı teslimat ilgilisi |
| `ShipCarrierEmail` | nvarchar |  | Taşıyıcının e-postası |
| `ShipCarrierId` | nvarchar |  | Taşıyıcı |
| `ShipCarrierPhone` | nvarchar |  | Taşıyıcının telefonu |
| `SourceDocumentHeader` | bigint |  | Kaynak belge |
| `TransportationDeliveryContractor` | bigint |  | Taşıma işini veren |
| `TransportationDeliveryLoader` | bigint |  | Yükleyen |
| `TransportationDeliveryOwner` | bigint |  | Malın sahibi |
| `TransportationDocument` | bigint |  | Taşıma belgesi |
| `Volume` | numeric |  | Hacim |
| `Weight` | numeric |  | Ağırlık |
| `WorkerSalesTaker` | bigint |  | Siparişi alan çalışan |
| `BankLCExportLine` | bigint |  | İhracat akreditifi satırı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ContactPersonId` | [`ContactPerson`](11-crm.md#contactperson) | ContactPersonId ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | RecId ile eşleşir |
| `DlvMode` | [`DlvMode`](#dlvmode) | Code ile eşleşir |
| `DlvTerm` | [`DlvTerm`](#dlvterm) | Code ile eşleşir |
| `inventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | InventLocationId ile eşleşir |
| `SalesId` | [`SalesTable`](#salestable) | SalesId ile eşleşir |
| `SourceDocumentHeader` | [`SourceDocumentHeader`](01-genel-muhasebe.md#sourcedocumentheader) | RecId ile eşleşir |

## CustPackingSlipTrans

Satış irsaliyesi satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AmountCur` | numeric |  | İşlem para birimiyle tutar |
| `CountryRegionOfShipment` | nvarchar |  | Sevk ülkesi |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DeliveryDate` | datetime |  | Teslimat tarihi |
| `DeliveryPostalAddress` | bigint |  | Teslimat posta adresi |
| `DeliveryType` | int |  | Teslimat türü |
| `DlvTerm` | nvarchar |  | Teslim koşulu |
| `ExternalItemId` | nvarchar |  | Karşı tarafın stok kodu |
| `FullyMatched` | int |  | Tamamen eşleşti |
| `InterCompanyInventTransId` | nvarchar |  | Karşı şirketteki lot kimliği |
| `IntrastatDispatchId` | nvarchar |  | Intrastat bildirim numarası |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `inventQty` | numeric |  | Stok miktarı |
| `InventRefId` | nvarchar |  | Referans belge numarası |
| `InventRefTransId` | nvarchar |  | Referans lot kimliği |
| `InventRefType` | int |  | Referans türü |
| `InventTransId` | nvarchar |  | Lot kimliği (stok hareketi bağlantısı) |
| `InvoiceTransRefRecId` | bigint |  | Fatura satırının kaydı |
| `IntrastatCommodity` | bigint |  | Intrastat mal kodu kaydı |
| `ItemId` | nvarchar |  | Stok kodu |
| `LineHeader` | nvarchar |  | Satır başlığı |
| `LineNum` | numeric |  | Satır numarası |
| `Name` | nvarchar |  | Ad |
| `NumberSequenceGroup` | nvarchar |  | Numara serisi grubu |
| `Ordered` | numeric |  | Sipariş edilen miktar |
| `OrigCountryRegionId` | nvarchar |  | Menşe ülkesi |
| `OrigSalesId` | nvarchar |  | Asıl satış siparişi |
| `OrigStateId` | nvarchar |  | Çıkış ili kodu |
| `PackingSlipId` | nvarchar |  | İrsaliye numarası |
| `PdsCWQty` | numeric |  | Miktar (değişken ağırlık) |
| `PdsCWRemain` | numeric |  | Kalan miktar (değişken ağırlık) |
| `Port` | nvarchar |  | Liman |
| `PriceUnit` | numeric |  | Fiyat birimi |
| `Qty` | numeric |  | Miktar |
| `Remain` | numeric |  | Kalan |
| `RemainInvent` | numeric |  | Kalan miktar (stok birimi) |
| `SalesCategory` | bigint |  | Satış kategorisi |
| `SalesGroup` | nvarchar |  | Komisyon satış grubu |
| `SalesId` | nvarchar |  | Satış siparişi numarası |
| `SalesLineShippingDateConfirmed` | datetime |  | Sipariş satırının onaylanan sevk tarihi |
| `SalesLineShippingDateRequested` | datetime |  | Sipariş satırının istenen sevk tarihi |
| `SalesUnit` | nvarchar |  | Satış birimi |
| `Scrap` | int |  | Fire |
| `SourceDocumentLine` | bigint |  | Kaynak belge satırı kaydı |
| `StatProcId` | nvarchar |  | İstatistik işlem kodu |
| `StatValueMST` | numeric |  | İstatistiki değer, yerel para birimi |
| `StockedProduct` | int |  | Stoklu ürün |
| `TransactionCode` | nvarchar |  | İşlem kodu |
| `Transport` | nvarchar |  | Taşıma |
| `ValueMST` | numeric |  | Değer (şirket para birimi) |
| `Weight` | numeric |  | Ağırlık |
| `ItemCodeId` | nvarchar |  | Stok kapsamı kodu |
| `ParmLine` | bigint |  | Kayıt parametresi satırı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | RecId ile eşleşir |
| `DlvTerm` | [`DlvTerm`](#dlvterm) | Code ile eşleşir |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `OrigCountryRegionId` | [`LogisticsAddressCountryRegion`](22-kurulus-adres.md#logisticsaddresscountryregion) | CountryRegionId ile eşleşir |
| `SalesGroup` | [`CommissionSalesGroup`](#commissionsalesgroup) | GroupId ile eşleşir |
| `SalesId` | [`SalesTable`](#salestable) | SalesId ile eşleşir |
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | RecId ile eşleşir |

## CustPackingSlipSalesLink

İrsaliye ile satış siparişi bağlantısı

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CustomerRef` | nvarchar |  | Müşteri referansı |
| `deliveryDate` | datetime |  | Teslimat tarihi |
| `deliveryName` | nvarchar |  | Teslimat adı |
| `DeliveryPostalAddress` | bigint |  | Teslimat posta adresi |
| `invoiceAccount` | nvarchar |  | Fatura hesabı (faturanın kesildiği cari) |
| `orderAccount` | nvarchar |  | Siparişi veren cari |
| `origSalesId` | nvarchar |  | Asıl satış siparişi |
| `packingSlipId` | nvarchar |  | İrsaliye numarası |
| `parmId` | nvarchar |  | Kaydetme işlemi numarası |
| `PurchaseOrder` | nvarchar |  | Satınalma siparişi |
| `salesId` | nvarchar |  | Satış siparişi numarası |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | RecId ile eşleşir |

## SalesParmTable

Sipariş kaydetme işleminin başlıkları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `BatchType`, `CustPackingSlipJour`, `AllowLineLevelTaxAdjustments`, `CredManReleaseReasonId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BankLCExportLine` | bigint |  | İhracat akreditifi satırı |
| `BatchAdministration` | int |  | Parti yönetimi var |
| `CashDiscBaseDate` | datetime |  | Nakit indiriminin başladığı tarih |
| `CashDiscBaseDays` | int |  | Nakit indirimi gün esası |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `CustAccount` | nvarchar |  | Müşteri hesabı |
| `CustBankAccountId` | nvarchar |  | Müşterinin banka hesabı kodu |
| `DeliveryName` | nvarchar |  | Teslimat adı |
| `DeliveryPostalAddress` | bigint |  | Teslimat posta adresi |
| `DlvMode` | nvarchar |  | Teslim şekli |
| `DlvTerm` | nvarchar |  | Teslim koşulu |
| `DocumentDate` | datetime |  | Belge tarihi |
| `EndDateTime` | datetime |  | Bitiş tarihi ve saati |
| `FixedDueDate` | datetime |  | Sabit vade tarihi |
| `InventSiteId` | nvarchar |  | Site (tesis) |
| `InvoiceAccount` | nvarchar |  | Fatura hesabı (faturanın kesildiği cari) |
| `Log` | nvarchar |  | Günlük kaydı |
| `MCRPackingBoxName` | nvarchar |  | Paket kutusu adı |
| `Ordering` | int |  | Sipariş verme |
| `ParmId` | nvarchar |  | Kaydetme işlemi numarası |
| `ParmJobStatus` | int |  | Kaydetme işleminin durumu |
| `PostponeVAT` | int |  | Vergiyi ertele |
| `ProjId` | nvarchar |  | Proje |
| `ReturnDeadline` | datetime |  | İade son tarihi |
| `ReturnItemNum` | nvarchar |  | İade numarası (RMA) |
| `ReturnPackingSlipId` | nvarchar |  | İade irsaliyesi numarası |
| `ReturnStatus` | int |  | İade durumu |
| `SalesId` | nvarchar |  | Satış siparişi numarası |
| `SalesName` | nvarchar |  | Satış siparişindeki ad |
| `ShipCarrierAccount` | nvarchar |  | Taşıyıcıdaki hesap |
| `ShipCarrierId` | nvarchar |  | Taşıyıcı |
| `ShipCarrierPostalAddress` | bigint |  | Taşıyıcı posta adresi |
| `StartDateTime` | datetime |  | Başlangıç tarihi ve saati |
| `Storno` | int |  | Ters kayıt (storno) |
| `TableRefId` | nvarchar |  | Referans tablo kimliği |
| `Transdate` | datetime |  | Hareket tarihi |
| `TransportationDocument` | bigint |  | Taşıma belgesi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `CustAccount` | [`CustTable`](04-musteri.md#custtable) | AccountNum ile eşleşir |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | RecId ile eşleşir |
| `DlvMode` | [`DlvMode`](#dlvmode) | Code ile eşleşir |
| `DlvTerm` | [`DlvTerm`](#dlvterm) | Code ile eşleşir |
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | SiteId ile eşleşir |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | ProjId ile eşleşir |
| `SalesId` | [`SalesTable`](#salestable) | SalesId ile eşleşir |

## SalesParmLine

Sipariş kaydetme işleminin satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `DeliverNow`, `PdsCWPreviousDeliverNow`, `PreviousDeliverNow`, `SalesLineRecId`, `BillSchFromBillingSchedules`, `BillSchFromBillingSchedulesNotProcessed`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `changedManually` | int |  | Elle değiştirildi |
| `closed` | int |  | Kapalı |
| `Complete` | int |  | Tamamlandı |
| `CustAccount` | nvarchar |  | Müşteri hesabı |
| `DeliveryName` | nvarchar |  | Teslimat adı |
| `DeliveryPostalAddress` | bigint |  | Teslimat posta adresi |
| `DlvMode` | nvarchar |  | Teslim şekli |
| `DlvTerm` | nvarchar |  | Teslim koşulu |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `InventNow` | numeric |  | Şimdiki stok miktarı |
| `InventTransId` | nvarchar |  | Lot kimliği (stok hareketi bağlantısı) |
| `InvoiceAccount` | nvarchar |  | Fatura hesabı (faturanın kesildiği cari) |
| `ItemId` | nvarchar |  | Stok kodu |
| `LineAmount` | numeric |  | Satır tutarı |
| `LineNum` | numeric |  | Satır numarası |
| `OrigSalesId` | nvarchar |  | Asıl satış siparişi |
| `PackingUnit` | nvarchar |  | Paketleme birimi |
| `PackingUnitQty` | numeric |  | Paketleme birimi miktarı |
| `ParmId` | nvarchar |  | Kaydetme işlemi numarası |
| `PdsCWDeliverNow` | numeric |  | Şimdi teslim edilecek (değişken ağırlık) |
| `PdsCWRemainAfterInvent` | numeric |  | Sonraki kalan stok (değişken ağırlık) |
| `PdsCWRemainBefore` | numeric |  | Önceki kalan miktar (değişken ağırlık) |
| `PreviousInventNow` | numeric |  | Önceki stok miktarı |
| `RemainAfter` | numeric |  | Sonraki kalan |
| `RemainAfterInvent` | numeric |  | Sonraki kalan stok |
| `RemainBefore` | numeric |  | Önceki kalan |
| `RemainBeforeInvent` | numeric |  | Önceki kalan stok |
| `RemainBeforeInventPhysical` | numeric |  | Önceki fiziksel kalan stok |
| `SalesCategory` | bigint |  | Satış kategorisi |
| `Scrap` | int |  | Fire |
| `ShipCarrierAccount` | nvarchar |  | Taşıyıcıdaki hesap |
| `ShipCarrierId` | nvarchar |  | Taşıyıcı |
| `ShipCarrierPostalAddress` | bigint |  | Taşıyıcı posta adresi |
| `TableRefId` | nvarchar |  | Referans tablo kimliği |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CustAccount` | [`CustTable`](04-musteri.md#custtable) | AccountNum ile eşleşir |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | RecId ile eşleşir |
| `DlvMode` | [`DlvMode`](#dlvmode) | Code ile eşleşir |
| `DlvTerm` | [`DlvTerm`](#dlvterm) | Code ile eşleşir |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |

## SalesPool

Sipariş havuzları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Name` | nvarchar |  | Ad |
| `SalesPoolId` | nvarchar |  | Satış havuzu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## SalesOrigin

Sipariş kaynakları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `OriginId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## SalesParameters

Satış parametreleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ApplySmartRoundingAfterConversion`, `BillOfLading`, `BOLfreightChargeTerms`, `BOLfreightCounted`, `BOLlanguageId`, `BOLtrailerLoaded`, `CancelSales`, `CustQuotationTypeId`, `DeleteHeading`, `DeleteLine`, `DeliveryDateUpdateInLines`, `EmplPhoneTypeId`, `EPSalesOriginId`, `LeadTimeSalesDefault`, `MCRAcceptableSalesMargin`, `MCRAllowOutOfBalance`, `MCRCheckHoldNumberOfDays`, `MCRCheckHoldThresholdAmt`, `MCRCopyNotes`, `MCRDefQuoteConvHoldCode`, `MCRHoldCodeNoteType`, `MCRHoldOrderDisplayColor`, `MCROverpaidReviewThreshold`, `MCROverUnderPaymentPrompt`, `MCRPickStagingUseReservation`, `MCRPromptForItemList`, `MCRQuestionableSalesMargin`, `MCRUnderpaidReviewThreshold`, `OrderEntryStatistics`, `PickinglistDefaultLanguage`, `PickRouteStatusOnUpdate`, `PrePrintLevelShippingLabel`, `QuotationNumOfDaysExpiryDate`, `QuotationNumOfDaysFollowUpDate`, `ReduceInvoice`, `ReducePackingSlip`, `ReducePickingList`, `ReturnPeriodOfValidity`, `ShippingStat`, `SplitDeliveryConfirmation`, `SplitDeliveryInvoice`, `SplitDeliveryPackingSlip`, `SplitDeliveryPickingList`, `SplitSiteInvoice`, `SplitSitePackingSlip`, `SplitSitePickingList`, `TransportationDocumentOnPackingSlip`, `UseSettleExchRate`, `ValidDays`, `DocumentTimezonePreference`, `InvoiceTimezonePreference`, `PackingSlipTimezonePreference`, `ERFormatMappingSalesInvoice`, `ERFormatMappingSalesCreditNote`, `ERFormatMappingProjectInvoice`, `ERFormatMappingProjectCreditNote`, `ERFormatMappingCollection`, `DeferDirectDeliveryCreation`, `CheckMultipleWareHouses`, `ASOHDefaultCheck`, `ASOHMandatoryCheck`, `ASOHMandatoryHold`, `ASOHHoldsControl`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccesLevelInvoiced` | int |  | Faturalanan erişim düzeyi |
| `ATPApplyDemandTimeFence` | int |  | ATP: geciken çıkışın sayılacağı gün kayması |
| `ATPApplySupplyTimeFence` | int |  | ATP: geciken girişin sayılacağı gün kayması |
| `ATPBackwardDemandTimeFence` | int |  | ATP: geciken çıkışların geriye dönük süresi, gün |
| `ATPBackwardSupplyTimeFence` | int |  | ATP: geciken girişlerin geriye dönük süresi, gün |
| `ATPInclPlannedOrders` | int |  | ATP hesabına planlı siparişler katılsın mı? |
| `ATPTimeFence` | int |  | Taahhüt edilebilir miktar (ATP) hesap süresi, gün |
| `BOLcarrierName` | nvarchar |  | Konşimentodaki taşıyıcı |
| `BOLFreightedBy` | int |  | Navlunu ödeyen |
| `Delivery2Invoice` | nvarchar |  | Teslimattan faturaya kadar geçen gün |
| `DeliveryDateControlType` | int |  | Teslimat tarihi denetimi |
| `Disc` | int |  | İndirim |
| `ExchangeRateType` | bigint |  | Kur türü |
| `GenericCurrency` | nvarchar |  | Genel para birimi |
| `IsMatchingAgreementSearchEnabled` | int |  | Uygun sözleşme aransın mı? |
| `Key` | int |  | Anahtar |
| `MarkupHeading` | int |  | Masrafı başlığa ekle |
| `MarkupLine` | int |  | Masrafı satıra ekle |
| `MCREnableMarginAlert` | int |  | Marj uyarısını aç |
| `OrderBatchTaskSize` | int |  | Sipariş toplu iş boyutu |
| `OrderType` | int |  | Sipariş türü |
| `OverDelivery` | int |  | Fazla teslimat |
| `PdsBatchAttribAutoRes` | int |  | Parti niteliğine göre otomatik rezervasyon |
| `PostPackingSlip` | int |  | İrsaliyeyi muhasebeleştir |
| `PriceDateType` | int |  | Fiyat tarihi türü |
| `PromptQty` | int |  | Miktarı sor |
| `PromptTransfer` | int |  | Aktarımı sor |
| `Reservation` | int |  | Rezervasyon yöntemi |
| `SalesOriginId` | nvarchar |  | Satış kaynağı |
| `SalesPoolId` | nvarchar |  | Satış havuzu |
| `SettleVoucher` | int |  | Kapatma fişi |
| `SubDelivery` | int |  | Kısmi teslimat numarası |
| `SummaryErrorTolerance` | int |  | Özet hata toleransı |
| `SummaryUpdateBy` | int |  | Toplu güncelleme ölçütü |
| `CalendarDays` | int |  | Takvim günü olarak süre |
| `DecimalPrecisionCheckQty` | int |  | Miktar ondalık denetimi |
| `DefaultLanguage` | int |  | Varsayılan dil |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ExchangeRateType` | [`ExchangeRateType`](22-kurulus-adres.md#exchangeratetype) | RecId ile eşleşir |
| `SalesOriginId` | [`SalesOrigin`](#salesorigin) | OriginId ile eşleşir |
| `SalesPoolId` | [`SalesPool`](#salespool) | SalesPoolId ile eşleşir |

## SalesAgreementHeader

Satış sözleşmesi başlığı

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `CustomerDataAreaId`, `SalesNumberSequence`, `SellingLegalEntity`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CustAccount` | nvarchar |  | Müşteri hesabı |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CustAccount` | [`CustTable`](04-musteri.md#custtable) | AccountNum ile eşleşir |

## SalesCarrier

Taşıyıcılar

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `CarrierName`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Location` | bigint |  | Konum |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## SalesBasket

Satış sepeti

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ECPCustSignUpId`, `Guest`, `InternalExternal`, `PriceCalc`, `SalesBasketId`, `Touch`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PriceGroupId` | nvarchar |  | Fiyat grubu kodu |
| `ContactPersonId` | nvarchar |  | İlgili kişi kodu |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `CustAccount` | nvarchar |  | Müşteri hesabı |
| `CustomerRef` | nvarchar |  | Müşteri referansı |
| `DeliveryDate` | datetime |  | Teslimat tarihi |
| `DeliveryLocation` | bigint |  | Teslimat yeri |
| `DeliveryName` | nvarchar |  | Teslimat adı |
| `DiscPercent` | numeric |  | İndirim yüzdesi |
| `EndDisc` | nvarchar |  | Fatura altı indirim |
| `InclTax` | int |  | Vergi dahil |
| `InventLocationId` | nvarchar |  | Depo |
| `InventSiteId` | nvarchar |  | Site (tesis) |
| `LineDisc` | nvarchar |  | Satır indirimi |
| `ManualEntryChangepolicy` | bigint |  | Elle giriş değiştirme ilkesi |
| `MultiLineDisc` | nvarchar |  | Çok satırlı indirim |
| `PurchOrderFormNum` | nvarchar |  | Satınalma sipariş formu numarası |
| `SalesType` | int |  | Satış türü (0 günlük, 2 abonelik, 3 satış siparişi, 4 iade, 6 proje stok ihtiyacı) |
| `SessionId` | int |  | Oturum |
| `SystemEntryChangePolicy` | bigint |  | Sistem kaydını değiştirme ilkesi |
| `SystemEntrySource` | int |  | Kaydı oluşturan sistem kaynağı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PriceGroupId` | [`PriceDiscGroup`](10-fiyat.md#pricediscgroup) | GroupId ile eşleşir |
| `ContactPersonId` | [`ContactPerson`](11-crm.md#contactperson) | ContactPersonId ile eşleşir |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `CustAccount` | [`CustTable`](04-musteri.md#custtable) | AccountNum ile eşleşir |
| `InventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | InventLocationId ile eşleşir |
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | SiteId ile eşleşir |

## SalesTableDelete

İptal edilen satış siparişleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Cancelled` | int |  | İptal edilmiş |
| `CustAccount` | nvarchar |  | Müşteri hesabı |
| `InvoiceAccount` | nvarchar |  | Fatura hesabı (faturanın kesildiği cari) |
| `ProjId` | nvarchar |  | Proje |
| `SalesId` | nvarchar |  | Satış siparişi numarası |
| `SalesName` | nvarchar |  | Satış siparişindeki ad |
| `SalesTable` | varbinary |  | Satış siparişi kaydı |
| `SalesType` | int |  | Satış türü (0 günlük, 2 abonelik, 3 satış siparişi, 4 iade, 6 proje stok ihtiyacı) |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CustAccount` | [`CustTable`](04-musteri.md#custtable) | AccountNum ile eşleşir |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | ProjId ile eşleşir |
| `SalesId` | [`SalesTable`](#salestable) | SalesId ile eşleşir |

## ReturnReasonCode

İade nedeni kodları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ReasonCodeGroupId`, `ReasonCodeId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## ReturnDispositionCode

İade değerlendirme kodları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `DispositionAction`, `DispositionCodeId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## DlvMode

Teslimat şekilleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `MCRExpedite`, `DOMPriority`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar |  | Kod |
| `MarkupGroup` | nvarchar |  | Masraf grubu |
| `ShipCarrierAccountCode` | nvarchar |  | Taşıyıcı hesap kodu |
| `ShipCarrierDlvType` | int |  | Taşıyıcı teslimat türü |
| `ShipCarrierId` | nvarchar |  | Taşıyıcı |
| `ShipCarrierName` | nvarchar |  | Taşıyıcı adı |
| `Transport` | nvarchar |  | Taşıma |
| `Txt` | nvarchar |  | Açıklama metni |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `MarkupGroup` | [`MarkupGroup`](05-satici.md#markupgroup) | GroupId ile eşleşir |

## DlvTerm

Teslim koşulları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ShipCarrierApplyFreeMinimum`, `ShipCarrierFreeMinimum`, `ShipCarrierFreightApplied`, `TaxLocationRole`, `FreightChargeTerm`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar |  | Kod |
| `IntrastatCode` | nvarchar |  | Intrastat kodu |
| `Txt` | nvarchar |  | Açıklama metni |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## DlvReason

Teslimat nedenleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar |  | Kod |
| `Txt` | nvarchar |  | Açıklama metni |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## CommissionSalesGroup

Komisyon satış grupları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GroupId` | nvarchar |  | Grup kodu |
| `Name` | nvarchar |  | Ad |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## CommissionSalesRep

Komisyon alan satış temsilcileri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `CustomersContact`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GroupId` | nvarchar |  | Grup kodu |
| `Person` | bigint |  | Kişi |
| `Proportion` | numeric |  | Komisyon payı (yüzde) |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## CommissionCalc

Komisyon hesaplama kuralları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `CommissionBase`, `CommissionBasis`, `CustomerCode`, `CustomerRelation`, `DiscLevel`, `SalesRepCode`, `SalesRepRelation`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FromDate` | datetime |  | Başlangıç günü |
| `ItemCode` | int |  | Stok kapsamı (tek, grup, hepsi) |
| `ItemRelation` | nvarchar |  | Stok ilişkisi (stok veya grup) |
| `SearchAgain` | int |  | Yeniden ara |
| `ToDate` | datetime |  | Bitiş günü |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## CommissionTrans

Komisyon hareketleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AmountCur` | numeric |  | İşlem para birimiyle tutar |
| `AmountMST` | numeric |  | Şirket para birimiyle tutar |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `InvoiceDate` | datetime |  | Fatura tarihi |
| `InvoiceId` | nvarchar |  | Fatura numarası |
| `ItemId` | nvarchar |  | Stok kodu |
| `Person` | bigint |  | Kişi |
| `SalesCategory` | bigint |  | Satış kategorisi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |

## MCRHoldCodeTable

Sipariş bekletme kodları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `MCRAvailCalc`, `MCRDefaultSOHoldCode`, `MCRHoldCodeDescription`, `MCRHoldCodeDisplayColor`, `MCRUnReserve`, `RoleRefRecID`, `ASOHAutoFollowingHold`, `ASOHOrderEventType`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `MCRHoldCode` | nvarchar |  | Bekletme kodu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## MCRHoldCodeTrans

Bekletilen siparişler

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `MCRUser`, `MCRCheckedOut`, `MCRCheckedOutDateTime`, `MCRCheckedOutTo`, `MCRCleared`, `MCRClearedUser`, `MCRComment`, `MCRHoldClearDateTime`, `MCRHoldCodeComment`, `MCRHoldDateTime`, `MCRHoldUser`, `RetailInfocodeId`, `ASOHFollowingHold`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `InventRefId` | nvarchar |  | Referans belge numarası |
| `MCRHoldCode` | nvarchar |  | Bekletme kodu |
| `MCRReasonCode` | nvarchar |  | Neden kodu (çağrı merkezi) |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

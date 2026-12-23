# Satınalma Modülü

[← Ana sayfa](../README.md) · 27 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`PurchTable`](#purchtable) | Satınalma siparişi başlığı | 124 |
| [`PurchLine`](#purchline) | Satınalma siparişi satırları | 159 |
| [`PurchTableHistory`](#purchtablehistory) | Satınalma siparişi sürümleri | 102 |
| [`PurchLineHistory`](#purchlinehistory) | Satınalma siparişi satırlarının sürümleri | 127 |
| [`PurchReqTable`](#purchreqtable) | Satınalma talebi başlığı | 20 |
| [`PurchReqLine`](#purchreqline) | Satınalma talebi satırları | 88 |
| [`PurchReqBusinessJustificationCodes`](#purchreqbusinessjustificationcodes) | Satınalma gerekçe kodları | 3 |
| [`PurchRFQCaseTable`](#purchrfqcasetable) | Teklif isteği başlığı | 35 |
| [`PurchRFQCaseLine`](#purchrfqcaseline) | Teklif isteği satırları | 58 |
| [`PurchRFQTable`](#purchrfqtable) | Satıcıya gönderilen teklif isteği | 57 |
| [`PurchRFQLine`](#purchrfqline) | Satıcıya gönderilen isteğin satırları | 61 |
| [`PurchRFQReplyTable`](#purchrfqreplytable) | Satıcı teklifi başlığı | 16 |
| [`PurchRFQReplyLine`](#purchrfqreplyline) | Satıcı teklifi satırları | 27 |
| [`VendPurchOrderJour`](#vendpurchorderjour) | Satınalma siparişi onay belgeleri | 24 |
| [`VendPackingSlipJour`](#vendpackingslipjour) | Mal kabul (satıcı irsaliyesi) başlığı | 30 |
| [`VendPackingSlipTrans`](#vendpackingsliptrans) | Mal kabul satırları | 55 |
| [`VendPackingSlipPurchLink`](#vendpackingslippurchlink) | Mal kabul ile sipariş bağlantısı | 8 |
| [`VendReceiptsListJour`](#vendreceiptslistjour) | Kabul listesi başlığı | 17 |
| [`VendReceiptsListTrans`](#vendreceiptslisttrans) | Kabul listesi satırları | 19 |
| [`PurchParmTable`](#purchparmtable) | Satınalma kaydetme işleminin başlıkları | 72 |
| [`PurchParmLine`](#purchparmline) | Satınalma kaydetme işleminin satırları | 54 |
| [`PurchPool`](#purchpool) | Satınalma sipariş havuzları | 4 |
| [`PurchParameters`](#purchparameters) | Satınalma parametreleri | 25 |
| [`PurchAgreementHeader`](#purchagreementheader) | Satınalma sözleşmesi başlığı | 6 |
| [`VendCategory`](#vendcategory) | Satıcının tedarik kategorileri | 3 |
| [`ConsignmentReplenishmentOrderHeader`](#consignmentreplenishmentorderheader) | Konsinye ikmal siparişi başlığı | 10 |
| [`ConsignmentReplenishmentOrderLine`](#consignmentreplenishmentorderline) | Konsinye ikmal siparişi satırları | 13 |

## PurchTable

Satınalma siparişi başlığı

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `RetailDriverDetails`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OrderAccount` | nvarchar |  | Siparişi veren cari |
| `LineDisc` | nvarchar |  | Satır indirimi |
| `AccountingDate` | datetime |  | Muhasebe tarihi |
| `AccountingDistributionTemplate` | bigint |  | Muhasebe dağılımı şablonu |
| `AddressRefRecId` | bigint |  | Adresin kaynak kaydı |
| `AddressRefTableId` | int |  | Adresin kaynak tablosu |
| `AutoSummaryModuleType` | int |  | Toplu güncelleme modülü |
| `AvailSalesDate` | datetime |  | Satışa uygun olduğu tarih |
| `BankCentralBankPurposeCode` | nvarchar |  | Merkez bankası amaç kodu |
| `BankCentralBankPurposeText` | nvarchar |  | Merkez bankası amaç metni |
| `BankDocumentType` | int |  | Banka belgesi türü |
| `CashDisc` | nvarchar |  | Nakit indirimi |
| `CashDiscPercent` | numeric |  | Nakit indirimi yüzdesi |
| `ChangeRequestRequired` | int |  | Değişiklik talebi gerekli |
| `ConfirmedDlv` | datetime |  | Onaylanan teslim tarihi |
| `ConfirmedDlvEarliest` | datetime |  | Onaylanan en erken teslim tarihi |
| `ConfirmingPO` | bigint |  | Onaylanan satınalma siparişi |
| `ContactPersonId` | nvarchar |  | İlgili kişi kodu |
| `CountyOrigDest` | nvarchar |  | Çıkış veya varış ilçesi |
| `CovStatus` | int |  | Karşılama durumu |
| `CrossDockingDate` | datetime |  | Çapraz sevkiyat tarihi |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DeliveryDate` | datetime |  | Teslimat tarihi |
| `DeliveryName` | nvarchar |  | Teslimat adı |
| `DeliveryPostalAddress` | bigint |  | Teslimat posta adresi |
| `DeliveryType` | int |  | Teslimat türü |
| `DiscPercent` | numeric |  | İndirim yüzdesi |
| `DlvMode` | nvarchar |  | Teslim şekli |
| `DlvTerm` | nvarchar |  | Teslim koşulu |
| `DocumentState` | int |  | Belge durumu |
| `DocumentStatus` | int |  | Belge aşaması |
| `Email` | nvarchar |  | E-posta |
| `EndDisc` | nvarchar |  | Fatura altı indirim |
| `EnterpriseNumber` | nvarchar |  | Kurum numarası |
| `ExchangeRateDate` | datetime |  | Kur tarihi |
| `FinalizeClosingDate` | datetime |  | Kapanış tarihini kesinleştir |
| `FixedDueDate` | datetime |  | Sabit vade tarihi |
| `FixedExchRate` | numeric |  | Sabit kur |
| `FreightSlipType` | int |  | Navlun fişi türü |
| `FreightZone` | nvarchar |  | Navlun bölgesi |
| `FSHAutoCreated` | int |  | Kendiliğinden mi oluşturuldu? |
| `InclTax` | int |  | Vergi dahil |
| `InterCompanyAllowIndirectCreation` | int |  | Şirketler arası dolaylı oluşturmaya izin ver |
| `InterCompanyCompanyId` | nvarchar |  | Karşı şirketin kodu |
| `InterCompanyCustPurchOrderFormNum` | nvarchar |  | Karşı şirketteki müşteri sipariş numarası |
| `InterCompanyDirectDelivery` | int |  | Şirketler arası doğrudan teslimat |
| `InterCompanyOrder` | int |  | Şirketler arası sipariş |
| `InterCompanyOrigin` | int |  | Şirketler arası siparişin kaynağı |
| `InterCompanyOriginalCustAccount` | nvarchar |  | İlk siparişteki müşteri |
| `InterCompanyOriginalSalesId` | nvarchar |  | İlk satış siparişi |
| `InterCompanySalesId` | nvarchar |  | Karşı şirketteki satış siparişi |
| `InventLocationId` | nvarchar |  | Depo |
| `InventSiteId` | nvarchar |  | Site (tesis) |
| `InvoiceAccount` | nvarchar |  | Fatura hesabı (faturanın kesildiği cari) |
| `IsEncumbranceRequired` | int |  | Taahhüt kaydı gerekli mi? |
| `IsModified` | int |  | Değiştirildi mi? |
| `ItemBuyerGroupId` | nvarchar |  | Alıcı grubu kodu |
| `LanguageId` | nvarchar |  | Dil kodu |
| `ListCode` | int |  | AB satış listesi kodu |
| `LocalDeliveryDate` | datetime |  | Yerel teslimat tarihi |
| `ManualEntryChangepolicy` | bigint |  | Elle giriş değiştirme ilkesi |
| `MarkupGroup` | nvarchar |  | Masraf grubu |
| `MatchingAgreement` | bigint |  | Eşleşen sözleşme |
| `MCRDropShipment` | int |  | Doğrudan sevkiyat |
| `MultiLineDisc` | nvarchar |  | Çok satırlı indirim |
| `NumberSequenceGroup` | nvarchar |  | Numara serisi grubu |
| `OneTimeSupplier` | int |  | Tek seferlik tedarikçi |
| `OneTimeVendor` | int |  | Tek seferlik satıcı |
| `Payment` | nvarchar |  | Ödeme koşulu |
| `PaymentSched` | nvarchar |  | Ödeme planı |
| `PaymMode` | nvarchar |  | Ödeme yöntemi |
| `PaymSpec` | nvarchar |  | Ödeme belirtimi |
| `Port` | nvarchar |  | Liman |
| `PostingProfile` | nvarchar |  | Kayıt profili |
| `PriceGroupId` | nvarchar |  | Fiyat grubu kodu |
| `ProjId` | nvarchar |  | Proje |
| `PurchaseType` | int |  | Satınalma türü |
| `PurchId` | nvarchar |  | Satınalma siparişi numarası |
| `PurchName` | nvarchar |  | Satınalma siparişindeki ad |
| `PurchPoolId` | nvarchar |  | Satınalma sipariş havuzu |
| `PurchStatus` | int |  | Satınalma durumu (0 boş, 1 açık sipariş, 2 teslim alındı, 3 faturalandı, 4 iptal) |
| `ReasonTableRef` | bigint |  | Neden referans kaydı |
| `ReceiptDateConfirmed` | datetime |  | Onaylanan teslim alma tarihi |
| `ReplenishmentLocation` | nvarchar |  | İkmal konumu |
| `ReqAttention` | nvarchar |  | İlgilisine |
| `Requester` | bigint |  | Talep eden |
| `RetailRetailStatusType` | int |  | Perakende sipariş durumu |
| `ReturnItemNum` | nvarchar |  | İade numarası (RMA) |
| `ReturnReasonCodeId` | nvarchar |  | İade nedeni |
| `ReturnReplacementCreated` | int |  | Değişim siparişi oluşturuldu |
| `ServiceAddress` | nvarchar |  | Hizmet adresi |
| `ServiceCategory` | nvarchar |  | Hizmet kategorisi |
| `ServiceDate` | datetime |  | Hizmet tarihi |
| `ServiceName` | nvarchar |  | Hizmet adı |
| `SettleVoucher` | int |  | Kapatma fişi |
| `ShippingDateConfirmed` | datetime |  | Onaylanan sevk tarihi |
| `ShippingDateRequested` | datetime |  | İstenen sevk tarihi |
| `SkipUpdate` | int |  | Güncellemeyi atla |
| `SourceDocumentHeader` | bigint |  | Kaynak belge |
| `SourceDocumentLine` | bigint |  | Kaynak belge satırı kaydı |
| `StatProcId` | nvarchar |  | İstatistik işlem kodu |
| `SystemEntryChangePolicy` | bigint |  | Sistem kaydını değiştirme ilkesi |
| `SystemEntrySource` | int |  | Kaydı oluşturan sistem kaynağı |
| `TAMVendRebateGroupId` | nvarchar |  | Satıcı ciro primi grubu |
| `TaxGroup` | nvarchar |  | Vergi grubu |
| `TransactionCode` | nvarchar |  | İşlem kodu |
| `Transport` | nvarchar |  | Taşıma |
| `TransportationDocument` | bigint |  | Taşıma belgesi |
| `URL` | nvarchar |  | Web adresi |
| `VATNum` | nvarchar |  | Vergi numarası |
| `VendGroup` | nvarchar |  | Satıcı grubu |
| `VendorRef` | nvarchar |  | Satıcı referansı |
| `WorkerPurchPlacer` | bigint |  | Siparişi veren çalışan |
| `SkipCreateMarkup` | int |  | Masraf oluşturmayı atla |
| `SkipVersioning` | int |  | Sürüm oluşturmayı atla |
| `PurchaseOrderHeaderCreationMethod` | int |  | Sipariş başlığının oluşma biçimi |
| `PurchOrderFormNum` | nvarchar |  | Satınalma sipariş formu numarası |
| `BillToAddress` | bigint |  | Fatura adresi |
| `ReportingCurrencyFixedExchRate` | numeric |  | Sabit raporlama kuru |
| `CXMLOrderEnable` | int |  | Siparişler cXML ile gönderilsin mi? |
| `ExtensionQuantity` | numeric |  | Uzatma miktarı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `OrderAccount` | [`VendTable`](05-satici.md#vendtable) | AccountNum ile eşleşir |
| `CashDisc` | [`CashDisc`](05-satici.md#cashdisc) | CashDiscCode ile eşleşir |
| `ContactPersonId` | [`ContactPerson`](11-crm.md#contactperson) | ContactPersonId ile eşleşir |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | RecId ile eşleşir |
| `DlvMode` | [`DlvMode`](09-satis.md#dlvmode) | Code ile eşleşir |
| `DlvTerm` | [`DlvTerm`](09-satis.md#dlvterm) | Code ile eşleşir |
| `InterCompanySalesId` | [`SalesTable`](09-satis.md#salestable) | SalesId ile eşleşir |
| `InventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | InventLocationId ile eşleşir |
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | SiteId ile eşleşir |
| `InvoiceAccount` | [`VendTable`](05-satici.md#vendtable) | AccountNum ile eşleşir |
| `ItemBuyerGroupId` | [`InventBuyerGroup`](13-urun.md#inventbuyergroup) | Group ile eşleşir |
| `MarkupGroup` | [`MarkupGroup`](05-satici.md#markupgroup) | GroupId ile eşleşir |
| `Payment` | [`PaymTerm`](05-satici.md#paymterm) | PaymTermId ile eşleşir |
| `PaymentSched` | [`PaymSched`](05-satici.md#paymsched) | Name ile eşleşir |
| `PaymMode` | [`VendPaymModeTable`](05-satici.md#vendpaymmodetable) | PaymMode ile eşleşir |
| `PostingProfile` | [`VendLedger`](05-satici.md#vendledger) | PostingProfile ile eşleşir |
| `PriceGroupId` | [`PriceDiscGroup`](10-fiyat.md#pricediscgroup) | GroupId ile eşleşir |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | ProjId ile eşleşir |
| `PurchPoolId` | [`PurchPool`](#purchpool) | PurchPoolId ile eşleşir |
| `ReasonTableRef` | [`ReasonTableRef`](01-genel-muhasebe.md#reasontableref) | RecId ile eşleşir |
| `ReturnReasonCodeId` | [`ReturnReasonCode`](09-satis.md#returnreasoncode) | ReasonCodeId ile eşleşir |
| `SourceDocumentHeader` | [`SourceDocumentHeader`](01-genel-muhasebe.md#sourcedocumentheader) | RecId ile eşleşir |
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | RecId ile eşleşir |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `VendGroup` | [`VendGroup`](05-satici.md#vendgroup) | VendGroup ile eşleşir |

## PurchLine

Satınalma siparişi satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `RetailLineNumEx1`, `RetailTempValueEx2`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TaxItemGroup` | nvarchar |  | Stok vergi grubu |
| `TaxGroup` | nvarchar |  | Vergi grubu |
| `AccountingDistributionTemplate` | bigint |  | Muhasebe dağılımı şablonu |
| `ActivityNumber` | nvarchar |  | Aktivite numarası |
| `AddressRefRecId` | bigint |  | Adresin kaynak kaydı |
| `AddressRefTableId` | int |  | Adresin kaynak tablosu |
| `AgreementSkipAutoLink` | int |  | Sözleşmeye otomatik bağlama |
| `AssetBookId` | nvarchar |  | Varlık defteri |
| `AssetGroup` | nvarchar |  | Varlık grubu |
| `AssetId` | nvarchar |  | Varlık numarası |
| `AssetTransTypePurch` | int |  | Satınalmadaki varlık hareket türü |
| `BarCode` | nvarchar |  | Barkod |
| `BarCodeType` | nvarchar |  | Barkod türü |
| `Blocked` | int |  | Bloke durumu |
| `Complete` | int |  | Tamamlandı |
| `ConfirmedDlv` | datetime |  | Onaylanan teslim tarihi |
| `ConfirmedTaxAmount` | numeric |  | Onaylanan vergi tutarı |
| `ConfirmedTaxWriteCode` | nvarchar |  | Onaylanan vergi yazma kodu |
| `CountyOrigDest` | nvarchar |  | Çıkış veya varış ilçesi |
| `CovRef` | int |  | Karşılama referansı |
| `CreateFixedAsset` | int |  | Sabit kıymet oluştur |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `CustomerRef` | nvarchar |  | Müşteri referansı |
| `CustPurchaseOrderFormNum` | nvarchar |  | Müşterinin sipariş formu numarası |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DeliveryDate` | datetime |  | Teslimat tarihi |
| `DeliveryName` | nvarchar |  | Teslimat adı |
| `DeliveryPostalAddress` | bigint |  | Teslimat posta adresi |
| `DeliveryType` | int |  | Teslimat türü |
| `DepreciationStartDate` | datetime |  | Amortisman başlangıç tarihi |
| `DiscAmount` | numeric |  | İndirim tutarı |
| `DiscPercent` | numeric |  | İndirim yüzdesi |
| `EditableInWorkflow` | int |  | İş akışında düzenlenebilir |
| `ExternalItemId` | nvarchar |  | Karşı tarafın stok kodu |
| `InterCompanyInventTransId` | nvarchar |  | Karşı şirketteki lot kimliği |
| `InterCompanyOrigin` | int |  | Şirketler arası siparişin kaynağı |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `InventInvoiceNow` | numeric |  | Şimdi faturalanacak miktar (stok birimi) |
| `InventReceivedNow` | numeric |  | Şimdi teslim alınan miktar (stok birimi) |
| `InventRefId` | nvarchar |  | Referans belge numarası |
| `InventRefTransId` | nvarchar |  | Referans lot kimliği |
| `InventTransId` | nvarchar |  | Lot kimliği (stok hareketi bağlantısı) |
| `IsDeleted` | int |  | Silindi mi? |
| `IsFinalized` | int |  | Kesinleşti mi? |
| `IsInvoiceMatched` | int |  | Fatura eşleşti mi? |
| `IsModified` | int |  | Değiştirildi mi? |
| `IsPwp` | int |  | Ödeme, müşteriden tahsilata bağlı mı? |
| `ItemBOMId` | nvarchar |  | Stokun ürün ağacı |
| `ItemId` | nvarchar |  | Stok kodu |
| `ItemRefType` | int |  | Stok referans türü |
| `ItemRouteId` | nvarchar |  | Stokun rotası |
| `LedgerDimension` | bigint |  | Hesap ve boyut birleşimi (LedgerDimension) |
| `LineAmount` | numeric |  | Satır tutarı |
| `LineDeliveryType` | int |  | Satır teslimat türü |
| `LineDisc` | numeric |  | Satır indirimi |
| `LineHeader` | nvarchar |  | Satır başlığı |
| `LineNumber` | bigint |  | Satır no |
| `LinePercent` | numeric |  | Satır indirim yüzdesi |
| `ManualEntryChangepolicy` | bigint |  | Elle giriş değiştirme ilkesi |
| `ManualModifiedField` | int |  | Elle değiştirilen alan |
| `MatchingAgreementLine` | bigint |  | Eşleşen sözleşme satırı |
| `MatchingPolicy` | int |  | Eşleştirme ilkesi |
| `MCRDropShipComment` | nvarchar |  | Doğrudan sevkiyat notu |
| `MCRDropShipment` | int |  | Doğrudan sevkiyat |
| `MCRDropShipStatus` | int |  | Doğrudan sevkiyat durumu |
| `MCROrderLine2PriceHistoryRef` | bigint |  | Fiyat geçmişi bağlantısı |
| `MultiLnDisc` | numeric |  | Çok satırlı indirim tutarı |
| `MultiLnPercent` | numeric |  | Çok satırlı indirim yüzdesi |
| `Name` | nvarchar |  | Ad |
| `OverDeliveryPct` | numeric |  | Fazla teslimat yüzdesi |
| `PackedWHSLine` | varbinary |  | Paketlenmiş depo satırı |
| `PDSCalculationId` | nvarchar |  | Hesaplama kimliği |
| `PdsCWInventReceivedNow` | numeric |  | Şimdi teslim alınan stok (değişken ağırlık) |
| `PdsCWQty` | numeric |  | Miktar (değişken ağırlık) |
| `PdsCWRemainInventFinancial` | numeric |  | Finansal kalan stok (değişken ağırlık) |
| `PdsCWRemainInventPhysical` | numeric |  | Fiziksel kalan stok (değişken ağırlık) |
| `PlanReference` | bigint |  | Plan referansı |
| `Port` | nvarchar |  | Liman |
| `PriceUnit` | numeric |  | Fiyat birimi |
| `ProcurementCategory` | bigint |  | Tedarik kategorisi |
| `ProjCategoryId` | nvarchar |  | Proje kategorisi |
| `ProjId` | nvarchar |  | Proje |
| `ProjLinePropertyId` | nvarchar |  | Proje satır özelliği |
| `ProjSalesCurrencyId` | nvarchar |  | Proje satış para birimi |
| `ProjSalesPrice` | numeric |  | Proje satış fiyatı |
| `ProjSalesUnitId` | nvarchar |  | Proje satış birimi |
| `ProjTaxGroupId` | nvarchar |  | Proje vergi grubu |
| `ProjTaxItemGroupId` | nvarchar |  | Proje stok vergi grubu |
| `ProjTransId` | nvarchar |  | Proje hareketi numarası |
| `ProjWorker` | bigint |  | Projedeki çalışan |
| `PSARetainScheduleId` | nvarchar |  | Teminat kesinti planı |
| `PSATotalRetainAmount` | numeric |  | Toplam teminat kesintisi |
| `PurchaseType` | int |  | Satınalma türü |
| `PurchId` | nvarchar |  | Satınalma siparişi numarası |
| `PurchMarkup` | numeric |  | Satınalma masrafı |
| `PurchPrice` | numeric |  | Satınalma fiyatı |
| `PurchQty` | numeric |  | Satınalma miktarı |
| `PurchReceivedNow` | numeric |  | Şimdi teslim alınan satınalma miktarı |
| `PurchReqId` | nvarchar |  | Satınalma talebi numarası |
| `PurchReqLineRefId` | uniqueidentifier |  | Satınalma talebi satırı |
| `PurchStatus` | int |  | Satınalma durumu (0 boş, 1 açık sipariş, 2 teslim alındı, 3 faturalandı, 4 iptal) |
| `PurchUnit` | nvarchar |  | Satınalma birimi |
| `QtyOrdered` | numeric |  | Sipariş miktarı |
| `RBOPackageLineNum` | numeric |  | Paket satır numarası |
| `Remainder` | numeric |  | Artan |
| `RemainInventFinancial` | numeric |  | Finansal kalan stok |
| `RemainInventPhysical` | numeric |  | Fiziksel kalan stok |
| `RemainPurchFinancial` | numeric |  | Satınalmada finansal kalan |
| `RemainPurchPhysical` | numeric |  | Satınalmada fiziksel kalan |
| `ReqAttention` | nvarchar |  | İlgilisine |
| `ReqPlanIdSched` | nvarchar |  | Çizelgeleme planı |
| `ReqPOId` | nvarchar |  | Planlı sipariş numarası |
| `Requester` | bigint |  | Talep eden |
| `RetailPackageId` | nvarchar |  | Ürün paketi |
| `ReturnActionId` | nvarchar |  | İade işlem kodu |
| `ReturnDispositionCodeId` | nvarchar |  | İade değerlendirme kodu (satır) |
| `ReturnStatus` | int |  | İade durumu |
| `Scrap` | int |  | Fire |
| `ServiceAddress` | nvarchar |  | Hizmet adresi |
| `ServiceDate` | datetime |  | Hizmet tarihi |
| `ShippingDateConfirmed` | datetime |  | Onaylanan sevk tarihi |
| `ShippingDateRequested` | datetime |  | İstenen sevk tarihi |
| `SkipUpdate` | int |  | Güncellemeyi atla |
| `SourceDocumentLine` | bigint |  | Kaynak belge satırı kaydı |
| `StatProcId` | nvarchar |  | İstatistik işlem kodu |
| `StatTriangularDeal` | int |  | Üçgen ticaret |
| `StockedProduct` | int |  | Stoklu ürün |
| `SystemEntryChangePolicy` | bigint |  | Sistem kaydını değiştirme ilkesi |
| `SystemEntrySource` | int |  | Kaydı oluşturan sistem kaynağı |
| `TAMItemVendRebateGroupId` | nvarchar |  | Satıcı ciro primi ürün grubu |
| `Tax1099Amount` | numeric |  | 1099 formunda bildirilecek tutar (ABD) |
| `Tax1099Fields` | bigint |  | 1099 formundaki kutu (ABD) |
| `Tax1099RecId` | bigint |  | 1099 kutu tanımının kaydı (ABD) |
| `Tax1099State` | nvarchar |  | 1099 eyaleti (ABD) |
| `Tax1099StateAmount` | numeric |  | 1099 eyalet tutarı (ABD) |
| `TaxAutogenerated` | int |  | Vergi otomatik oluştu |
| `TransactionCode` | nvarchar |  | İşlem kodu |
| `Transport` | nvarchar |  | Taşıma |
| `UnderDeliveryPct` | numeric |  | Eksik teslimat yüzdesi |
| `VariantId` | nvarchar |  | Varyant numarası |
| `VendAccount` | nvarchar |  | Satıcı hesabı |
| `VendGroup` | nvarchar |  | Satıcı grubu |
| `WfDeliveryDueState` | int |  | Teslimat son tarihi iş akışı durumu |
| `WfInvReceivedState` | int |  | Fatura alındı iş akışı durumu |
| `WorkflowState` | int |  | İş akışı durumu |
| `CreditedVendInvoiceTrans` | bigint |  | Alacaklandırılan satıcı faturası satırı |
| `IntrastatCommodity` | bigint |  | Intrastat mal kodu kaydı |
| `OrigCountryRegionId` | nvarchar |  | Menşe ülkesi |
| `OrigStateId` | nvarchar |  | Çıkış ili kodu |
| `SkipCreateMarkup` | int |  | Masraf oluşturmayı atla |
| `IntercompanyOSOSourcingInventSiteId` | nvarchar |  | Şirketler arası tedarik sitesi |
| `IntercompanyOSOSourcingInventLocationId` | nvarchar |  | Şirketler arası tedarik deposu |
| `PurchaseOrderLineCreationMethod` | int |  | Sipariş satırının oluşma biçimi |
| `SyncIntercompanySalesLine` | int |  | Karşı şirketteki satış satırını eşitle |
| `SkipDeliveryScheduleUpdate` | int |  | Teslimat planı güncellemesini atla |
| `SkipPriceDiscCalc` | int |  | Fiyat ve iskonto hesaplamasını atla |
| `PurchSupplierAuxId` | nvarchar |  | Satıcının yardımcı parça kodu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `AssetBookId` | [`AssetBookTable`](08-duran-varlik.md#assetbooktable) | BookId ile eşleşir |
| `AssetGroup` | [`AssetGroup`](08-duran-varlik.md#assetgroup) | GroupId ile eşleşir |
| `AssetId` | [`AssetTable`](08-duran-varlik.md#assettable) | AssetId ile eşleşir |
| `BarCodeType` | [`BarcodeSetup`](13-urun.md#barcodesetup) | barcodeSetupId ile eşleşir |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | RecId ile eşleşir |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemBOMId` | [`BOMTable`](16-uretim.md#bomtable) | BOMId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `ItemRouteId` | [`RouteTable`](16-uretim.md#routetable) | RouteId ile eşleşir |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |
| `ProjCategoryId` | [`ProjCategory`](18-proje.md#projcategory) | CategoryId ile eşleşir |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | ProjId ile eşleşir |
| `ProjLinePropertyId` | [`ProjLineProperty`](18-proje.md#projlineproperty) | LinePropertyId ile eşleşir |
| `ProjTaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `ProjTaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |
| `PurchId` | [`PurchTable`](#purchtable) | PurchId ile eşleşir |
| `ReturnDispositionCodeId` | [`ReturnDispositionCode`](09-satis.md#returndispositioncode) | DispositionCodeId ile eşleşir |
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | RecId ile eşleşir |
| `VendAccount` | [`VendTable`](05-satici.md#vendtable) | AccountNum ile eşleşir |
| `VendGroup` | [`VendGroup`](05-satici.md#vendgroup) | VendGroup ile eşleşir |
| `OrigCountryRegionId` | [`LogisticsAddressCountryRegion`](22-kurulus-adres.md#logisticsaddresscountryregion) | CountryRegionId ile eşleşir |

## PurchTableHistory

Satınalma siparişi sürümleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LineDisc` | nvarchar |  | Satır indirimi |
| `OrderAccount` | nvarchar |  | Siparişi veren cari |
| `AccountingDate` | datetime |  | Muhasebe tarihi |
| `AccountingDistributionTemplate` | bigint |  | Muhasebe dağılımı şablonu |
| `AddressRefRecId` | bigint |  | Adresin kaynak kaydı |
| `AddressRefTableId` | int |  | Adresin kaynak tablosu |
| `AutoSummaryModuleType` | int |  | Toplu güncelleme modülü |
| `BankCentralBankPurposeCode` | nvarchar |  | Merkez bankası amaç kodu |
| `BankCentralBankPurposeText` | nvarchar |  | Merkez bankası amaç metni |
| `BankDocumentType` | int |  | Banka belgesi türü |
| `CashDisc` | nvarchar |  | Nakit indirimi |
| `CashDiscPercent` | numeric |  | Nakit indirimi yüzdesi |
| `ConfirmedDlvEarliest` | datetime |  | Onaylanan en erken teslim tarihi |
| `ConfirmingPO` | bigint |  | Onaylanan satınalma siparişi |
| `ContactPersonId` | nvarchar |  | İlgili kişi kodu |
| `CountyOrigDest` | nvarchar |  | Çıkış veya varış ilçesi |
| `CovStatus` | int |  | Karşılama durumu |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DeliveryDate` | datetime |  | Teslimat tarihi |
| `DeliveryName` | nvarchar |  | Teslimat adı |
| `DeliveryPostalAddress` | bigint |  | Teslimat posta adresi |
| `DeliveryType` | int |  | Teslimat türü |
| `DiscPercent` | numeric |  | İndirim yüzdesi |
| `DlvMode` | nvarchar |  | Teslim şekli |
| `DlvTerm` | nvarchar |  | Teslim koşulu |
| `DocumentState` | int |  | Belge durumu |
| `DocumentStatus` | int |  | Belge aşaması |
| `Email` | nvarchar |  | E-posta |
| `EndDisc` | nvarchar |  | Fatura altı indirim |
| `EnterpriseNumber` | nvarchar |  | Kurum numarası |
| `FinalizeClosingDate` | datetime |  | Kapanış tarihini kesinleştir |
| `FixedDueDate` | datetime |  | Sabit vade tarihi |
| `FixedExchRate` | numeric |  | Sabit kur |
| `FreightSlipType` | int |  | Navlun fişi türü |
| `FreightZone` | nvarchar |  | Navlun bölgesi |
| `InclTax` | int |  | Vergi dahil |
| `InterCompanyAllowIndirectCreation` | int |  | Şirketler arası dolaylı oluşturmaya izin ver |
| `InterCompanyCompanyId` | nvarchar |  | Karşı şirketin kodu |
| `InterCompanyCustPurchOrderFormNum` | nvarchar |  | Karşı şirketteki müşteri sipariş numarası |
| `InterCompanyDirectDelivery` | int |  | Şirketler arası doğrudan teslimat |
| `InterCompanyOrder` | int |  | Şirketler arası sipariş |
| `InterCompanyOrigin` | int |  | Şirketler arası siparişin kaynağı |
| `InterCompanyOriginalCustAccount` | nvarchar |  | İlk siparişteki müşteri |
| `InterCompanyOriginalSalesId` | nvarchar |  | İlk satış siparişi |
| `InterCompanySalesId` | nvarchar |  | Karşı şirketteki satış siparişi |
| `InventLocationId` | nvarchar |  | Depo |
| `InventSiteId` | nvarchar |  | Site (tesis) |
| `InvoiceAccount` | nvarchar |  | Fatura hesabı (faturanın kesildiği cari) |
| `IsEncumbranceRequired` | int |  | Taahhüt kaydı gerekli mi? |
| `ItemBuyerGroupId` | nvarchar |  | Alıcı grubu kodu |
| `LanguageId` | nvarchar |  | Dil kodu |
| `Listcode` | int |  | AB satış listesi kodu |
| `MarkupGroup` | nvarchar |  | Masraf grubu |
| `MatchingAgreement` | bigint |  | Eşleşen sözleşme |
| `MultiLineDisc` | nvarchar |  | Çok satırlı indirim |
| `NumberSequenceGroup` | nvarchar |  | Numara serisi grubu |
| `OneTimeVendor` | int |  | Tek seferlik satıcı |
| `Payment` | nvarchar |  | Ödeme koşulu |
| `PaymentSched` | nvarchar |  | Ödeme planı |
| `PaymMode` | nvarchar |  | Ödeme yöntemi |
| `PaymSpec` | nvarchar |  | Ödeme belirtimi |
| `Port` | nvarchar |  | Liman |
| `PostingProfile` | nvarchar |  | Kayıt profili |
| `PriceGroupId` | nvarchar |  | Fiyat grubu kodu |
| `ProjId` | nvarchar |  | Proje |
| `PurchaseType` | int |  | Satınalma türü |
| `PurchId` | nvarchar |  | Satınalma siparişi numarası |
| `PurchName` | nvarchar |  | Satınalma siparişindeki ad |
| `PurchPoolId` | nvarchar |  | Satınalma sipariş havuzu |
| `PurchStatus` | int |  | Satınalma durumu (0 boş, 1 açık sipariş, 2 teslim alındı, 3 faturalandı, 4 iptal) |
| `ReasonTableRef` | bigint |  | Neden referans kaydı |
| `ReceiptDateConfirmed` | datetime |  | Onaylanan teslim alma tarihi |
| `ReqAttention` | nvarchar |  | İlgilisine |
| `Requester` | bigint |  | Talep eden |
| `ReturnItemNum` | nvarchar |  | İade numarası (RMA) |
| `ReturnReasonCodeId` | nvarchar |  | İade nedeni |
| `ReturnReplacementCreated` | int |  | Değişim siparişi oluşturuldu |
| `SettleVoucher` | int |  | Kapatma fişi |
| `ShippingDateConfirmed` | datetime |  | Onaylanan sevk tarihi |
| `ShippingDateRequested` | datetime |  | İstenen sevk tarihi |
| `SkipUpdate` | int |  | Güncellemeyi atla |
| `SourceDocumentHeader` | bigint |  | Kaynak belge |
| `SourceDocumentLine` | bigint |  | Kaynak belge satırı kaydı |
| `StatProcId` | nvarchar |  | İstatistik işlem kodu |
| `TaxGroup` | nvarchar |  | Vergi grubu |
| `TransactionCode` | nvarchar |  | İşlem kodu |
| `Transport` | nvarchar |  | Taşıma |
| `TransportationDocument` | bigint |  | Taşıma belgesi |
| `URL` | nvarchar |  | Web adresi |
| `ValidFrom` | datetime |  | Geçerlilik başlangıcı |
| `ValidTo` | datetime |  | Geçerlilik sonu |
| `VATNum` | nvarchar |  | Vergi numarası |
| `VendGroup` | nvarchar |  | Satıcı grubu |
| `VendorRef` | nvarchar |  | Satıcı referansı |
| `WorkerPurchPlacer` | bigint |  | Siparişi veren çalışan |
| `PurchaseOrderHeaderCreationMethod` | int |  | Sipariş başlığının oluşma biçimi |
| `PurchOrderFormNum` | nvarchar |  | Satınalma sipariş formu numarası |
| `ReportingCurrencyFixedExchRate` | numeric |  | Sabit raporlama kuru |
| `CXMLOrderEnable` | int |  | Siparişler cXML ile gönderilsin mi? |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CashDisc` | [`CashDisc`](05-satici.md#cashdisc) | CashDiscCode ile eşleşir |
| `ContactPersonId` | [`ContactPerson`](11-crm.md#contactperson) | ContactPersonId ile eşleşir |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | RecId ile eşleşir |
| `DlvMode` | [`DlvMode`](09-satis.md#dlvmode) | Code ile eşleşir |
| `DlvTerm` | [`DlvTerm`](09-satis.md#dlvterm) | Code ile eşleşir |
| `InventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | InventLocationId ile eşleşir |
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | SiteId ile eşleşir |
| `ItemBuyerGroupId` | [`InventBuyerGroup`](13-urun.md#inventbuyergroup) | Group ile eşleşir |
| `MarkupGroup` | [`MarkupGroup`](05-satici.md#markupgroup) | GroupId ile eşleşir |
| `Payment` | [`PaymTerm`](05-satici.md#paymterm) | PaymTermId ile eşleşir |
| `PaymentSched` | [`PaymSched`](05-satici.md#paymsched) | Name ile eşleşir |
| `PaymMode` | [`VendPaymModeTable`](05-satici.md#vendpaymmodetable) | PaymMode ile eşleşir |
| `PostingProfile` | [`VendLedger`](05-satici.md#vendledger) | PostingProfile ile eşleşir |
| `PriceGroupId` | [`PriceDiscGroup`](10-fiyat.md#pricediscgroup) | GroupId ile eşleşir |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | ProjId ile eşleşir |
| `PurchId` | [`PurchTable`](#purchtable) | PurchId ile eşleşir |
| `PurchPoolId` | [`PurchPool`](#purchpool) | PurchPoolId ile eşleşir |
| `ReasonTableRef` | [`ReasonTableRef`](01-genel-muhasebe.md#reasontableref) | RecId ile eşleşir |
| `ReturnReasonCodeId` | [`ReturnReasonCode`](09-satis.md#returnreasoncode) | ReasonCodeId ile eşleşir |
| `SourceDocumentHeader` | [`SourceDocumentHeader`](01-genel-muhasebe.md#sourcedocumentheader) | RecId ile eşleşir |
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | RecId ile eşleşir |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `VendGroup` | [`VendGroup`](05-satici.md#vendgroup) | VendGroup ile eşleşir |

## PurchLineHistory

Satınalma siparişi satırlarının sürümleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TaxItemGroup` | nvarchar |  | Stok vergi grubu |
| `TaxGroup` | nvarchar |  | Vergi grubu |
| `AccountingDistributionTemplate` | bigint |  | Muhasebe dağılımı şablonu |
| `ActivityNumber` | nvarchar |  | Aktivite numarası |
| `AddressRefRecId` | bigint |  | Adresin kaynak kaydı |
| `AddressRefTableId` | int |  | Adresin kaynak tablosu |
| `AgreementSkipAutoLink` | int |  | Sözleşmeye otomatik bağlama |
| `AssetBookId` | nvarchar |  | Varlık defteri |
| `AssetGroup` | nvarchar |  | Varlık grubu |
| `AssetId` | nvarchar |  | Varlık numarası |
| `AssetTransTypePurch` | int |  | Satınalmadaki varlık hareket türü |
| `BarCode` | nvarchar |  | Barkod |
| `BarCodeType` | nvarchar |  | Barkod türü |
| `Blocked` | int |  | Bloke durumu |
| `Complete` | int |  | Tamamlandı |
| `ConfirmedDlv` | datetime |  | Onaylanan teslim tarihi |
| `ConfirmedTaxAmount` | numeric |  | Onaylanan vergi tutarı |
| `ConfirmedTaxWriteCode` | nvarchar |  | Onaylanan vergi yazma kodu |
| `CountyOrigDest` | nvarchar |  | Çıkış veya varış ilçesi |
| `CovRef` | int |  | Karşılama referansı |
| `CreateFixedAsset` | int |  | Sabit kıymet oluştur |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `CustomerRef` | nvarchar |  | Müşteri referansı |
| `CustPurchaseOrderFormNum` | nvarchar |  | Müşterinin sipariş formu numarası |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DeliveryDate` | datetime |  | Teslimat tarihi |
| `DeliveryName` | nvarchar |  | Teslimat adı |
| `DeliveryPostalAddress` | bigint |  | Teslimat posta adresi |
| `DeliveryType` | int |  | Teslimat türü |
| `DepreciationStartDate` | datetime |  | Amortisman başlangıç tarihi |
| `DiscAmount` | numeric |  | İndirim tutarı |
| `DiscPercent` | numeric |  | İndirim yüzdesi |
| `ExternalItemId` | nvarchar |  | Karşı tarafın stok kodu |
| `InterCompanyInventTransId` | nvarchar |  | Karşı şirketteki lot kimliği |
| `InterCompanyOrigin` | int |  | Şirketler arası siparişin kaynağı |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `InventReceivedNow` | numeric |  | Şimdi teslim alınan miktar (stok birimi) |
| `InventRefId` | nvarchar |  | Referans belge numarası |
| `InventRefTransId` | nvarchar |  | Referans lot kimliği |
| `InventTransId` | nvarchar |  | Lot kimliği (stok hareketi bağlantısı) |
| `IsFinalized` | int |  | Kesinleşti mi? |
| `ItemBOMId` | nvarchar |  | Stokun ürün ağacı |
| `ItemId` | nvarchar |  | Stok kodu |
| `ItemRefType` | int |  | Stok referans türü |
| `ItemRouteId` | nvarchar |  | Stokun rotası |
| `LedgerDimension` | bigint |  | Hesap ve boyut birleşimi (LedgerDimension) |
| `LineAmount` | numeric |  | Satır tutarı |
| `LineDeliveryType` | int |  | Satır teslimat türü |
| `LineDisc` | numeric |  | Satır indirimi |
| `LineHeader` | nvarchar |  | Satır başlığı |
| `LineNumber` | bigint |  | Satır no |
| `LinePercent` | numeric |  | Satır indirim yüzdesi |
| `MatchingAgreementLine` | bigint |  | Eşleşen sözleşme satırı |
| `MatchingPolicy` | int |  | Eşleştirme ilkesi |
| `MCRDropShipComment` | nvarchar |  | Doğrudan sevkiyat notu |
| `MCRDropShipment` | int |  | Doğrudan sevkiyat |
| `MCRDropShipStatus` | int |  | Doğrudan sevkiyat durumu |
| `MultiLnDisc` | numeric |  | Çok satırlı indirim tutarı |
| `MultiLnPercent` | numeric |  | Çok satırlı indirim yüzdesi |
| `Name` | nvarchar |  | Ad |
| `OverDeliveryPct` | numeric |  | Fazla teslimat yüzdesi |
| `PdsCWInventReceivedNow` | numeric |  | Şimdi teslim alınan stok (değişken ağırlık) |
| `PdsCWQty` | numeric |  | Miktar (değişken ağırlık) |
| `PdsCWRemainInventFinancial` | numeric |  | Finansal kalan stok (değişken ağırlık) |
| `PdsCWRemainInventPhysical` | numeric |  | Fiziksel kalan stok (değişken ağırlık) |
| `Port` | nvarchar |  | Liman |
| `PriceUnit` | numeric |  | Fiyat birimi |
| `ProcurementCategory` | bigint |  | Tedarik kategorisi |
| `ProjCategoryId` | nvarchar |  | Proje kategorisi |
| `ProjId` | nvarchar |  | Proje |
| `ProjLinePropertyId` | nvarchar |  | Proje satır özelliği |
| `ProjSalesCurrencyId` | nvarchar |  | Proje satış para birimi |
| `ProjSalesPrice` | numeric |  | Proje satış fiyatı |
| `ProjSalesUnitId` | nvarchar |  | Proje satış birimi |
| `ProjTaxGroupId` | nvarchar |  | Proje vergi grubu |
| `ProjTaxItemGroupId` | nvarchar |  | Proje stok vergi grubu |
| `ProjTransId` | nvarchar |  | Proje hareketi numarası |
| `ProjWorker` | bigint |  | Projedeki çalışan |
| `PurchaseType` | int |  | Satınalma türü |
| `PurchId` | nvarchar |  | Satınalma siparişi numarası |
| `PurchMarkup` | numeric |  | Satınalma masrafı |
| `PurchPrice` | numeric |  | Satınalma fiyatı |
| `PurchQty` | numeric |  | Satınalma miktarı |
| `PurchReceivedNow` | numeric |  | Şimdi teslim alınan satınalma miktarı |
| `PurchReqId` | nvarchar |  | Satınalma talebi numarası |
| `PurchReqLineRefId` | uniqueidentifier |  | Satınalma talebi satırı |
| `PurchStatus` | int |  | Satınalma durumu (0 boş, 1 açık sipariş, 2 teslim alındı, 3 faturalandı, 4 iptal) |
| `PurchUnit` | nvarchar |  | Satınalma birimi |
| `QtyOrdered` | numeric |  | Sipariş miktarı |
| `RemainInventFinancial` | numeric |  | Finansal kalan stok |
| `RemainInventPhysical` | numeric |  | Fiziksel kalan stok |
| `RemainPurchFinancial` | numeric |  | Satınalmada finansal kalan |
| `RemainPurchPhysical` | numeric |  | Satınalmada fiziksel kalan |
| `ReqAttention` | nvarchar |  | İlgilisine |
| `ReqPlanIdSched` | nvarchar |  | Çizelgeleme planı |
| `ReqPOId` | nvarchar |  | Planlı sipariş numarası |
| `Requester` | bigint |  | Talep eden |
| `ReturnActionId` | nvarchar |  | İade işlem kodu |
| `ReturnDispositionCodeId` | nvarchar |  | İade değerlendirme kodu (satır) |
| `ReturnStatus` | int |  | İade durumu |
| `Scrap` | int |  | Fire |
| `ShippingDateConfirmed` | datetime |  | Onaylanan sevk tarihi |
| `ShippingDateRequested` | datetime |  | İstenen sevk tarihi |
| `SkipUpdate` | int |  | Güncellemeyi atla |
| `SourceDocumentLine` | bigint |  | Kaynak belge satırı kaydı |
| `StatProcId` | nvarchar |  | İstatistik işlem kodu |
| `StatTriangularDeal` | int |  | Üçgen ticaret |
| `StockedProduct` | int |  | Stoklu ürün |
| `Tax1099Amount` | numeric |  | 1099 formunda bildirilecek tutar (ABD) |
| `Tax1099Fields` | bigint |  | 1099 formundaki kutu (ABD) |
| `Tax1099RecId` | bigint |  | 1099 kutu tanımının kaydı (ABD) |
| `Tax1099State` | nvarchar |  | 1099 eyaleti (ABD) |
| `Tax1099StateAmount` | numeric |  | 1099 eyalet tutarı (ABD) |
| `TaxAutogenerated` | int |  | Vergi otomatik oluştu |
| `TransactionCode` | nvarchar |  | İşlem kodu |
| `Transport` | nvarchar |  | Taşıma |
| `UnderDeliveryPct` | numeric |  | Eksik teslimat yüzdesi |
| `ValidFrom` | datetime |  | Geçerlilik başlangıcı |
| `ValidTo` | datetime |  | Geçerlilik sonu |
| `VendAccount` | nvarchar |  | Satıcı hesabı |
| `VendGroup` | nvarchar |  | Satıcı grubu |
| `IntrastatCommodity` | bigint |  | Intrastat mal kodu kaydı |
| `OrigCountryRegionId` | nvarchar |  | Menşe ülkesi |
| `OrigStateId` | nvarchar |  | Çıkış ili kodu |
| `PurchaseOrderLineCreationMethod` | int |  | Sipariş satırının oluşma biçimi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `AssetBookId` | [`AssetBookTable`](08-duran-varlik.md#assetbooktable) | BookId ile eşleşir |
| `AssetGroup` | [`AssetGroup`](08-duran-varlik.md#assetgroup) | GroupId ile eşleşir |
| `AssetId` | [`AssetTable`](08-duran-varlik.md#assettable) | AssetId ile eşleşir |
| `BarCodeType` | [`BarcodeSetup`](13-urun.md#barcodesetup) | barcodeSetupId ile eşleşir |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | RecId ile eşleşir |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemBOMId` | [`BOMTable`](16-uretim.md#bomtable) | BOMId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `ItemRouteId` | [`RouteTable`](16-uretim.md#routetable) | RouteId ile eşleşir |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |
| `ProjCategoryId` | [`ProjCategory`](18-proje.md#projcategory) | CategoryId ile eşleşir |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | ProjId ile eşleşir |
| `ProjLinePropertyId` | [`ProjLineProperty`](18-proje.md#projlineproperty) | LinePropertyId ile eşleşir |
| `ProjTaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `ProjTaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |
| `ReturnDispositionCodeId` | [`ReturnDispositionCode`](09-satis.md#returndispositioncode) | DispositionCodeId ile eşleşir |
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | RecId ile eşleşir |
| `VendAccount` | [`VendTable`](05-satici.md#vendtable) | AccountNum ile eşleşir |
| `VendGroup` | [`VendGroup`](05-satici.md#vendgroup) | VendGroup ile eşleşir |

## PurchReqTable

Satınalma talebi başlığı

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BusinessJustification` | bigint |  | İş gerekçesi |
| `CompanyInfoDefault` | bigint |  | Varsayılan alıcı şirket |
| `HoldExplanation` | nvarchar |  | Bekletme açıklaması |
| `IsModified` | int |  | Değiştirildi mi? |
| `IsWorkflowToBeResubmitted` | int |  | İş akışına yeniden gönderilecek mi? |
| `OnHold` | int |  | Beklemede mi? |
| `Originator` | bigint |  | Başlatan |
| `ProjId` | nvarchar |  | Proje |
| `ProjIdDataArea` | nvarchar |  | Proje numarasının şirketi |
| `PurchReqId` | nvarchar |  | Satınalma talebi numarası |
| `PurchReqName` | nvarchar |  | Satınalma talebi adı |
| `PurchReqType` | int |  | Satınalma talebi türü |
| `RequiredDate` | datetime |  | Gereken tarih |
| `RequisitionPurpose` | int |  | Talep amacı |
| `RequisitionStatus` | int |  | Talebin durumu |
| `SourceDocumentHeader` | bigint |  | Kaynak belge |
| `SubmittedBy` | nvarchar |  | Gönderen |
| `SubmittedDateTime` | datetime |  | Gönderilme zamanı |
| `TransDate` | datetime |  | Hareket tarihi |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | ProjId ile eşleşir |
| `SourceDocumentHeader` | [`SourceDocumentHeader`](01-genel-muhasebe.md#sourcedocumentheader) | RecId ile eşleşir |

## PurchReqLine

Satınalma talebi satırları

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `AssetRuleQualifierOptionLocal`, `AssetRuleQualifierOptionName`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccountingDistributionTemplate` | bigint |  | Muhasebe dağılımı şablonu |
| `ActivityNumber` | nvarchar |  | Aktivite numarası |
| `ActivityNumberDataArea` | nvarchar |  | Aktivitenin şirketi |
| `AddressRefRecId` | bigint |  | Adresin kaynak kaydı |
| `AddressRefTableId` | int |  | Adresin kaynak tablosu |
| `AssetGroup` | nvarchar |  | Varlık grubu |
| `AssetGroupDataArea` | nvarchar |  | Varlık grubunun şirketi |
| `AssetRuleQualifierOption` | bigint |  | Varlık seçim kuralı seçeneği |
| `Attention` | nvarchar |  | Dikkatine |
| `BusinessJustification` | bigint |  | İş gerekçesi |
| `BuyingLegalEntity` | bigint |  | Alıcı şirket |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DeliveryName` | nvarchar |  | Teslimat adı |
| `DeliveryPostalAddress` | bigint |  | Teslimat posta adresi |
| `ExternalItemId` | nvarchar |  | Karşı tarafın stok kodu |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `InventDimIdDataArea` | nvarchar |  | Stok boyutunun şirketi |
| `InventLocationId` | nvarchar |  | Depo |
| `InventLocationIdDataArea` | nvarchar |  | Deponun şirketi |
| `IsModified` | int |  | Değiştirildi mi? |
| `IsPreEncumbranceRequired` | int |  | Ön ödenek ayırma gerekli mi? |
| `IsPrepayment` | int |  | Avans mı? |
| `IsPurchaseOrderGenerationManual` | int |  | Satınalma siparişi elle mi oluşturulacak? |
| `IsSaved` | int |  | Kaydedildi mi? |
| `ItemId` | nvarchar |  | Stok kodu |
| `ItemIdDataArea` | nvarchar |  | Stok kodunun şirketi |
| `ItemIdNonCatalog` | nvarchar |  | Katalog dışı ürün kodu |
| `LineAmount` | numeric |  | Satır tutarı |
| `LineComplete` | int |  | Satır tamamlandı mı? |
| `LineDisc` | numeric |  | Satır indirimi |
| `LineNum` | numeric |  | Satır numarası |
| `LinePercent` | numeric |  | Satır indirim yüzdesi |
| `LineRefId` | uniqueidentifier |  | Satır referansı |
| `LineType` | int |  | Satır türü |
| `Name` | nvarchar |  | Ad |
| `PrePaymentDetails` | nvarchar |  | Avans açıklaması |
| `PriceDiscountTransfer` | int |  | Fiyat ve indirim siparişe aktarılsın mı? |
| `PriceUnit` | numeric |  | Fiyat birimi |
| `ProcurementCategory` | bigint |  | Tedarik kategorisi |
| `ProjCategoryId` | nvarchar |  | Proje kategorisi |
| `ProjCategoryIdDataArea` | nvarchar |  | Proje kategorisinin şirketi |
| `ProjId` | nvarchar |  | Proje |
| `ProjIdDataArea` | nvarchar |  | Proje numarasının şirketi |
| `ProjLinePropertyId` | nvarchar |  | Proje satır özelliği |
| `ProjLinePropertyIdDataArea` | nvarchar |  | Proje satır özelliğinin şirketi |
| `ProjSalesCurrencyId` | nvarchar |  | Proje satış para birimi |
| `ProjSalesPrice` | numeric |  | Proje satış fiyatı |
| `ProjSalesUnitOfMeasure` | bigint |  | Proje satış birimi |
| `ProjTaxGroupId` | nvarchar |  | Proje vergi grubu |
| `ProjTaxGroupIdDataArea` | nvarchar |  | Proje vergi grubunun şirketi |
| `ProjTaxItemGroupId` | nvarchar |  | Proje stok vergi grubu |
| `ProjTaxItemGroupIdDataArea` | nvarchar |  | Proje ürün vergi grubunun şirketi |
| `ProjTransId` | nvarchar |  | Proje hareketi numarası |
| `ProjTransIdDataArea` | nvarchar |  | Proje hareketinin şirketi |
| `PurchAgreement` | bigint |  | Satınalma anlaşması |
| `PurchId` | nvarchar |  | Satınalma siparişi numarası |
| `PurchIdDataArea` | nvarchar |  | Satınalma siparişinin şirketi |
| `PurchLineCreated` | int |  | Satınalma satırı oluşturuldu mu? |
| `PurchMarkup` | numeric |  | Satınalma masrafı |
| `PurchPrice` | numeric |  | Satınalma fiyatı |
| `PurchQty` | numeric |  | Satınalma miktarı |
| `PurchReqConsolidationStatus` | int |  | Talep birleştirme durumu |
| `PurchReqTable` | bigint |  | Satınalma talebi başlığı |
| `PurchRFQCaseId` | nvarchar |  | Teklif talebi dosyası |
| `PurchRFQCaseIdDataArea` | nvarchar |  | Teklif talebi dosyasının şirketi |
| `PurchUnitOfMeasure` | bigint |  | Satınalma birimi |
| `ReasonRefRecId` | bigint |  | Neden kaydı |
| `ReceivingOperatingUnit` | bigint |  | Teslim alan birim |
| `RequiredDate` | datetime |  | Gereken tarih |
| `Requisitioner` | bigint |  | Talep eden çalışan |
| `RequisitionPurpose` | int |  | Talep amacı |
| `RequisitionStatus` | int |  | Talebin durumu |
| `RFQRequirement` | int |  | Teklif istenmesi gerekli mi? |
| `SequenceNumber` | int |  | Sıra numarası |
| `SourceDocumentLine` | bigint |  | Kaynak belge satırı kaydı |
| `TaxGroup` | nvarchar |  | Vergi grubu |
| `TaxGroupDataArea` | nvarchar |  | Vergi grubunun şirketi |
| `TaxItemGroup` | nvarchar |  | Stok vergi grubu |
| `TaxItemGroupDataArea` | nvarchar |  | Ürün vergi grubunun şirketi |
| `TransDate` | datetime |  | Hareket tarihi |
| `URL` | nvarchar |  | Web adresi |
| `VendAccount` | nvarchar |  | Satıcı hesabı |
| `VendAccountDataArea` | nvarchar |  | Satıcının şirketi |
| `VendQuoteNumber` | nvarchar |  | Satıcının teklif numarası |
| `IsPriceDiscCalculated` | int |  | Fiyat ve indirim hesaplandı mı? |
| `PurchSupplierAuxId` | nvarchar |  | Satıcının yardımcı parça kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AssetGroup` | [`AssetGroup`](08-duran-varlik.md#assetgroup) | GroupId ile eşleşir |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | RecId ile eşleşir |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `InventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | InventLocationId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `ProjCategoryId` | [`ProjCategory`](18-proje.md#projcategory) | CategoryId ile eşleşir |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | ProjId ile eşleşir |
| `ProjLinePropertyId` | [`ProjLineProperty`](18-proje.md#projlineproperty) | LinePropertyId ile eşleşir |
| `ProjTaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `ProjTaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |
| `PurchId` | [`PurchTable`](#purchtable) | PurchId ile eşleşir |
| `PurchReqTable` | [`PurchReqTable`](#purchreqtable) | RecId ile eşleşir |
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | RecId ile eşleşir |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |
| `VendAccount` | [`VendTable`](05-satici.md#vendtable) | AccountNum ile eşleşir |

## PurchReqBusinessJustificationCodes

Satınalma gerekçe kodları

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | nvarchar |  | Açıklama |
| `Reason` | nvarchar |  | Neden |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## PurchRFQCaseTable

Teklif isteği başlığı

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `AllowAlternates`, `AllowBidByInvitationOnly`, `isAmended`, `IsSealed`, `RFQCloseVisibilityType`, `RFQReplyHeaderCurrencyCode`, `RFQReplyHeaderDeliveryDate`, `RFQReplyHeaderDlvTerm`, `RFQReplyHeaderDocumentation`, `RFQReplyHeaderEndDiscPct`, `RFQReplyHeaderMarkup`, `RFQReplyHeaderPayment`, `RFQReplyHeaderValidFromDate`, `RFQReplyHeaderValidToDate`, `RFQReplyHeaderVendRef`, `RFQReplyLineDeliveryDate`, `RFQReplyLineDocumentation`, `RFQReplyLineExternalItemFreeTxt`, `RFQReplyLineExternalItemId`, `RFQReplyLineLeadTime`, `RFQReplyLineLineDisc`, `RFQReplyLineMarkup`, `RFQReplyLineMultiLnDisc`, `RFQReplyLineMultiLnPercent`, `RFQReplyLinePercent`, `RFQReplyLinePriceUnit`, `RFQReplyLineQuantity`, `RFQReplyLineUnit`, `RFQReplyLineValidFromDate`, `RFQReplyLineValidToDate`, `RFQReplyLineWorkingdays`, `RFQVendNum`, `ShowRFQReplyLineLineDiscEP`, `ShowRFQReplyLineMarkupEP`, `ShowRFQReplyLineMultiLnDiscEP`, `ShowRFQReplyLineMultiLnPercentEP`, `ShowRFQReplyLinePercentEP`, `ShowRFQReplyLinePriceUnitEP`, `SitesEmailId`, `SitesSvcPage`, `UnsealedDateTime`, `CancellationReason`, `CanceledDateTime`, `CanceledPurchReqId`, `CancelledDateTime`, `CancelledPurchReqId`, `IsVendorQuestionEnabled`, `VendorQuestionCutoffDateTime`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccountingDistributionTemplate` | bigint |  | Muhasebe dağılımı şablonu |
| `AddressRefRecId` | bigint |  | Adresin kaynak kaydı |
| `AddressRefTableId` | int |  | Adresin kaynak tablosu |
| `BidType` | int |  | Teklif türü |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DeliveryDate` | datetime |  | Teslimat tarihi |
| `DeliveryName` | nvarchar |  | Teslimat adı |
| `DeliveryPostalAddress` | bigint |  | Teslimat posta adresi |
| `DlvMode` | nvarchar |  | Teslim şekli |
| `DlvTerm` | nvarchar |  | Teslim koşulu |
| `ExpiryDateTime` | datetime |  | Geçerlilik bitiş zamanı |
| `InclTax` | int |  | Vergi dahil |
| `InventLocationId` | nvarchar |  | Depo |
| `InventSiteId` | nvarchar |  | Site (tesis) |
| `ItemBuyerGroup` | nvarchar |  | Alıcı grubu |
| `LanguageId` | nvarchar |  | Dil kodu |
| `Name` | nvarchar |  | Ad |
| `NumberSequenceGroup` | nvarchar |  | Numara serisi grubu |
| `Payment` | nvarchar |  | Ödeme koşulu |
| `PaymMode` | nvarchar |  | Ödeme yöntemi |
| `ProjId` | nvarchar |  | Proje |
| `Requester` | bigint |  | Talep eden |
| `RequestingDepartment` | nvarchar |  | Talep eden departman |
| `ResponsibleWorkerId` | bigint |  | Sorumlu çalışanın kodu |
| `RFQCaseId` | nvarchar |  | Teklif isteği dosyası |
| `RFQType` | int |  | Teklif isteği türü |
| `SolicitationType` | bigint |  | Teklif isteme türü |
| `StatusHigh` | int |  | En yüksek belge durumu |
| `StatusLow` | int |  | En düşük belge durumu |
| `ValidityDateEnd` | datetime |  | Geçerliliğin bitiş tarihi |
| `ValidityDateStart` | datetime |  | Geçerliliğin başlangıç tarihi |
| `AgreementClassification` | bigint |  | Sözleşme sınıfı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | RecId ile eşleşir |
| `DlvMode` | [`DlvMode`](09-satis.md#dlvmode) | Code ile eşleşir |
| `DlvTerm` | [`DlvTerm`](09-satis.md#dlvterm) | Code ile eşleşir |
| `InventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | InventLocationId ile eşleşir |
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | SiteId ile eşleşir |
| `Payment` | [`PaymTerm`](05-satici.md#paymterm) | PaymTermId ile eşleşir |
| `PaymMode` | [`VendPaymModeTable`](05-satici.md#vendpaymmodetable) | PaymMode ile eşleşir |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | ProjId ile eşleşir |
| `AgreementClassification` | [`AgreementClassification`](10-fiyat.md#agreementclassification) | RecId ile eşleşir |

## PurchRFQCaseLine

Teklif isteği satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `LineItemType`, `PdsCWRemainPurchPhysical`, `reqLineRefId`, `ToBeDeleted`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccountingDistributionTemplate` | bigint |  | Muhasebe dağılımı şablonu |
| `ActivityNumber` | nvarchar |  | Aktivite numarası |
| `AddressRefRecId` | bigint |  | Adresin kaynak kaydı |
| `AddressRefTableId` | int |  | Adresin kaynak tablosu |
| `AssetBookId` | nvarchar |  | Varlık defteri |
| `AssetId` | nvarchar |  | Varlık numarası |
| `AssetTransTypePurch` | int |  | Satınalmadaki varlık hareket türü |
| `CategoryId` | bigint |  | Kategori kodu |
| `ConfirmedDlv` | datetime |  | Onaylanan teslim tarihi |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DeliveryDate` | datetime |  | Teslimat tarihi |
| `DeliveryName` | nvarchar |  | Teslimat adı |
| `DeliveryPostalAddress` | bigint |  | Teslimat posta adresi |
| `ExpiryDateTime` | datetime |  | Geçerlilik bitiş zamanı |
| `ExternalItemId` | nvarchar |  | Karşı tarafın stok kodu |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `InventRefId` | nvarchar |  | Referans belge numarası |
| `InventRefTransId` | nvarchar |  | Referans lot kimliği |
| `InventTransId` | nvarchar |  | Lot kimliği (stok hareketi bağlantısı) |
| `ItemId` | nvarchar |  | Stok kodu |
| `ItemName` | nvarchar |  | Stok adı |
| `ItemRefType` | int |  | Stok referans türü |
| `LineAmount` | numeric |  | Satır tutarı |
| `LineDisc` | numeric |  | Satır indirimi |
| `LineNum` | numeric |  | Satır numarası |
| `LineNumber` | bigint |  | Satır no |
| `LinePercent` | numeric |  | Satır indirim yüzdesi |
| `MultiLnDisc` | numeric |  | Çok satırlı indirim tutarı |
| `MultiLnPercent` | numeric |  | Çok satırlı indirim yüzdesi |
| `Name` | nvarchar |  | Ad |
| `PdsCWQty` | numeric |  | Miktar (değişken ağırlık) |
| `PdsCWRemainInventPhysical` | numeric |  | Fiziksel kalan stok (değişken ağırlık) |
| `PriceUnit` | numeric |  | Fiyat birimi |
| `ProjCategoryId` | nvarchar |  | Proje kategorisi |
| `ProjId` | nvarchar |  | Proje |
| `ProjLinePropertyId` | nvarchar |  | Proje satır özelliği |
| `ProjSalesCurrencyId` | nvarchar |  | Proje satış para birimi |
| `ProjSalesPrice` | numeric |  | Proje satış fiyatı |
| `ProjSalesUnitId` | nvarchar |  | Proje satış birimi |
| `ProjTaxGroupId` | nvarchar |  | Proje vergi grubu |
| `ProjTaxItemGroupId` | nvarchar |  | Proje stok vergi grubu |
| `ProjTransId` | nvarchar |  | Proje hareketi numarası |
| `PurchMarkup` | numeric |  | Satınalma masrafı |
| `PurchPrice` | numeric |  | Satınalma fiyatı |
| `PurchQty` | numeric |  | Satınalma miktarı |
| `PurchUnit` | nvarchar |  | Satınalma birimi |
| `QtyOrdered` | numeric |  | Sipariş miktarı |
| `RemainInventPhysical` | numeric |  | Fiziksel kalan stok |
| `RemainPurchPhysical` | numeric |  | Satınalmada fiziksel kalan |
| `ReqPlanIdSched` | nvarchar |  | Çizelgeleme planı |
| `ReqPOId` | nvarchar |  | Planlı sipariş numarası |
| `RFQCaseId` | nvarchar |  | Teklif isteği dosyası |
| `RFQType` | int |  | Teklif isteği türü |
| `StatusHigh` | int |  | En yüksek belge durumu |
| `StatusLow` | int |  | En düşük belge durumu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AssetBookId` | [`AssetBookTable`](08-duran-varlik.md#assetbooktable) | BookId ile eşleşir |
| `AssetId` | [`AssetTable`](08-duran-varlik.md#assettable) | AssetId ile eşleşir |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | RecId ile eşleşir |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `ProjCategoryId` | [`ProjCategory`](18-proje.md#projcategory) | CategoryId ile eşleşir |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | ProjId ile eşleşir |
| `ProjLinePropertyId` | [`ProjLineProperty`](18-proje.md#projlineproperty) | LinePropertyId ile eşleşir |
| `ProjTaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `ProjTaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |

## PurchRFQTable

Satıcıya gönderilen teklif isteği

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `VendPriceGroupId`, `SitesPageURL`, `ReplySubmittedBy`, `IsBidInProgress`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccountingDistributionTemplate` | bigint |  | Muhasebe dağılımı şablonu |
| `AddressRefRecId` | bigint |  | Adresin kaynak kaydı |
| `AddressRefTableId` | int |  | Adresin kaynak tablosu |
| `AgreementId` | nvarchar |  | Sözleşme kimliği |
| `BidType` | int |  | Teklif türü |
| `CashDisc` | nvarchar |  | Nakit indirimi |
| `ContactPerson` | nvarchar |  | İlgili kişi |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DeliveryDate` | datetime |  | Teslimat tarihi |
| `DeliveryName` | nvarchar |  | Teslimat adı |
| `DeliveryPostalAddress` | bigint |  | Teslimat posta adresi |
| `DiscPercent` | numeric |  | İndirim yüzdesi |
| `DlvMode` | nvarchar |  | Teslim şekli |
| `DlvTerm` | nvarchar |  | Teslim koşulu |
| `Email` | nvarchar |  | E-posta |
| `EndDisc` | nvarchar |  | Fatura altı indirim |
| `EnterpriseNumber` | nvarchar |  | Kurum numarası |
| `ExpiryDateTime` | datetime |  | Geçerlilik bitiş zamanı |
| `InclTax` | int |  | Vergi dahil |
| `InventLocationId` | nvarchar |  | Depo |
| `InventSiteId` | nvarchar |  | Site (tesis) |
| `ItemBuyerGroup` | nvarchar |  | Alıcı grubu |
| `LanguageId` | nvarchar |  | Dil kodu |
| `LineDisc` | nvarchar |  | Satır indirimi |
| `MarkupGroup` | nvarchar |  | Masraf grubu |
| `MultiLineDisc` | nvarchar |  | Çok satırlı indirim |
| `Name` | nvarchar |  | Ad |
| `NumberSequenceGroup` | nvarchar |  | Numara serisi grubu |
| `Payment` | nvarchar |  | Ödeme koşulu |
| `PaymentSched` | nvarchar |  | Ödeme planı |
| `PaymMode` | nvarchar |  | Ödeme yöntemi |
| `PaymSpec` | nvarchar |  | Ödeme belirtimi |
| `Phone` | nvarchar |  | Telefon |
| `PriceGroup` | nvarchar |  | Fiyat grubu |
| `ProjId` | nvarchar |  | Proje |
| `PurchId` | nvarchar |  | Satınalma siparişi numarası |
| `ReasonId` | nvarchar |  | Neden kodu |
| `ReasonRef` | bigint |  | Nedenin referansı |
| `Requester` | bigint |  | Talep eden |
| `ResponsibleWorkerId` | bigint |  | Sorumlu çalışanın kodu |
| `RFQCaseId` | nvarchar |  | Teklif isteği dosyası |
| `RFQId` | nvarchar |  | Teklif isteği |
| `RFQName` | nvarchar |  | Teklif isteğinin adı |
| `RFQType` | int |  | Teklif isteği türü |
| `SolicitationType` | bigint |  | Teklif isteme türü |
| `StatusHigh` | int |  | En yüksek belge durumu |
| `StatusLow` | int |  | En düşük belge durumu |
| `TaxGroup` | nvarchar |  | Vergi grubu |
| `ValidityDateEnd` | datetime |  | Geçerliliğin bitiş tarihi |
| `ValidityDateStart` | datetime |  | Geçerliliğin başlangıç tarihi |
| `VATNum` | nvarchar |  | Vergi numarası |
| `VendAccount` | nvarchar |  | Satıcı hesabı |
| `VendReplyDate` | datetime |  | Satıcının yanıt tarihi |
| `RequestingDepartment` | nvarchar |  | Talep eden departman |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CashDisc` | [`CashDisc`](05-satici.md#cashdisc) | CashDiscCode ile eşleşir |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | RecId ile eşleşir |
| `DlvMode` | [`DlvMode`](09-satis.md#dlvmode) | Code ile eşleşir |
| `DlvTerm` | [`DlvTerm`](09-satis.md#dlvterm) | Code ile eşleşir |
| `InventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | InventLocationId ile eşleşir |
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | SiteId ile eşleşir |
| `MarkupGroup` | [`MarkupGroup`](05-satici.md#markupgroup) | GroupId ile eşleşir |
| `Payment` | [`PaymTerm`](05-satici.md#paymterm) | PaymTermId ile eşleşir |
| `PaymentSched` | [`PaymSched`](05-satici.md#paymsched) | Name ile eşleşir |
| `PaymMode` | [`VendPaymModeTable`](05-satici.md#vendpaymmodetable) | PaymMode ile eşleşir |
| `PriceGroup` | [`PriceDiscGroup`](10-fiyat.md#pricediscgroup) | GroupId ile eşleşir |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | ProjId ile eşleşir |
| `PurchId` | [`PurchTable`](#purchtable) | PurchId ile eşleşir |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `VendAccount` | [`VendTable`](05-satici.md#vendtable) | AccountNum ile eşleşir |

## PurchRFQLine

Satıcıya gönderilen isteğin satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `RFQCaseLineLineNumber`, `RFQCaseLineRefRecId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ProjSalesCurrencyId` | nvarchar |  | Proje satış para birimi |
| `AccountingDistributionTemplate` | bigint |  | Muhasebe dağılımı şablonu |
| `ActivityNumber` | nvarchar |  | Aktivite numarası |
| `AddressRefRecId` | bigint |  | Adresin kaynak kaydı |
| `AddressRefTableId` | int |  | Adresin kaynak tablosu |
| `AgreementId` | nvarchar |  | Sözleşme kimliği |
| `AssetBookId` | nvarchar |  | Varlık defteri |
| `AssetId` | nvarchar |  | Varlık numarası |
| `AssetTransTypePurch` | int |  | Satınalmadaki varlık hareket türü |
| `CategoryId` | bigint |  | Kategori kodu |
| `ConfirmedDlv` | datetime |  | Onaylanan teslim tarihi |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DeliveryDate` | datetime |  | Teslimat tarihi |
| `DeliveryName` | nvarchar |  | Teslimat adı |
| `DeliveryPostalAddress` | bigint |  | Teslimat posta adresi |
| `ExpiryDateTime` | datetime |  | Geçerlilik bitiş zamanı |
| `ExternalItemId` | nvarchar |  | Karşı tarafın stok kodu |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `InventRefId` | nvarchar |  | Referans belge numarası |
| `InventRefTransId` | nvarchar |  | Referans lot kimliği |
| `InventRefType` | int |  | Referans türü |
| `InventTransId` | nvarchar |  | Lot kimliği (stok hareketi bağlantısı) |
| `IsAlternate` | int |  | Alternatif mi? |
| `ItemId` | nvarchar |  | Stok kodu |
| `ItemName` | nvarchar |  | Stok adı |
| `LineAmount` | numeric |  | Satır tutarı |
| `LineDisc` | numeric |  | Satır indirimi |
| `LineNum` | numeric |  | Satır numarası |
| `LinePercent` | numeric |  | Satır indirim yüzdesi |
| `LineType` | int |  | Satır türü |
| `MultiLnDisc` | numeric |  | Çok satırlı indirim tutarı |
| `MultiLnPercent` | numeric |  | Çok satırlı indirim yüzdesi |
| `Name` | nvarchar |  | Ad |
| `PdsCWQty` | numeric |  | Miktar (değişken ağırlık) |
| `PriceUnit` | numeric |  | Fiyat birimi |
| `ProjCategoryId` | nvarchar |  | Proje kategorisi |
| `ProjId` | nvarchar |  | Proje |
| `ProjLinePropertyId` | nvarchar |  | Proje satır özelliği |
| `ProjSalesPrice` | numeric |  | Proje satış fiyatı |
| `ProjSalesUnitId` | nvarchar |  | Proje satış birimi |
| `ProjTaxGroupId` | nvarchar |  | Proje vergi grubu |
| `ProjTaxItemGroupId` | nvarchar |  | Proje stok vergi grubu |
| `ProjTransId` | nvarchar |  | Proje hareketi numarası |
| `PurchId` | nvarchar |  | Satınalma siparişi numarası |
| `PurchMarkup` | numeric |  | Satınalma masrafı |
| `PurchPrice` | numeric |  | Satınalma fiyatı |
| `PurchQty` | numeric |  | Satınalma miktarı |
| `PurchUnit` | nvarchar |  | Satınalma birimi |
| `QtyOrdered` | numeric |  | Sipariş miktarı |
| `ReasonId` | nvarchar |  | Neden kodu |
| `ReasonRef` | bigint |  | Nedenin referansı |
| `ReqPlanIdSched` | nvarchar |  | Çizelgeleme planı |
| `ReqPOId` | nvarchar |  | Planlı sipariş numarası |
| `RFQId` | nvarchar |  | Teklif isteği |
| `RFQType` | int |  | Teklif isteği türü |
| `Status` | int |  | Durum |
| `TaxGroup` | nvarchar |  | Vergi grubu |
| `TaxItemGroup` | nvarchar |  | Stok vergi grubu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AssetBookId` | [`AssetBookTable`](08-duran-varlik.md#assetbooktable) | BookId ile eşleşir |
| `AssetId` | [`AssetTable`](08-duran-varlik.md#assettable) | AssetId ile eşleşir |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | RecId ile eşleşir |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `ProjCategoryId` | [`ProjCategory`](18-proje.md#projcategory) | CategoryId ile eşleşir |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | ProjId ile eşleşir |
| `ProjLinePropertyId` | [`ProjLineProperty`](18-proje.md#projlineproperty) | LinePropertyId ile eşleşir |
| `ProjTaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `ProjTaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |
| `PurchId` | [`PurchTable`](#purchtable) | PurchId ile eşleşir |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |

## PurchRFQReplyTable

Satıcı teklifi başlığı

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `TotalScore`, `VendRef`, `ReplyProgressStatus`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `DeliveryDate` | datetime |  | Teslimat tarihi |
| `DiscPercent` | numeric |  | İndirim yüzdesi |
| `DlvMode` | nvarchar |  | Teslim şekli |
| `DlvTerm` | nvarchar |  | Teslim koşulu |
| `DoSeal` | int |  | Mühürle |
| `Payment` | nvarchar |  | Ödeme koşulu |
| `Rank` | int |  | Sıralama değeri |
| `RFQId` | nvarchar |  | Teklif isteği |
| `RFQMark` | int |  | Teklif isteği işareti |
| `ValidFrom` | datetime |  | Geçerlilik başlangıcı |
| `ValidityDateEnd` | datetime |  | Geçerliliğin bitiş tarihi |
| `ValidityDateStart` | datetime |  | Geçerliliğin başlangıç tarihi |
| `ValidTo` | datetime |  | Geçerlilik sonu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `DlvMode` | [`DlvMode`](09-satis.md#dlvmode) | Code ile eşleşir |
| `DlvTerm` | [`DlvTerm`](09-satis.md#dlvterm) | Code ile eşleşir |
| `Payment` | [`PaymTerm`](05-satici.md#paymterm) | PaymTermId ile eşleşir |

## PurchRFQReplyLine

Satıcı teklifi satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ReplyReceived`, `RFQLineRecId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CalendarDays` | int |  | Takvim günü olarak süre |
| `Comment` | nvarchar |  | Yorum |
| `DeliveryDate` | datetime |  | Teslimat tarihi |
| `DoSeal` | int |  | Mühürle |
| `ExternalItemId` | nvarchar |  | Karşı tarafın stok kodu |
| `IsAlternate` | int |  | Alternatif mi? |
| `LeadTime` | int |  | Tedarik süresi |
| `LineAmount` | numeric |  | Satır tutarı |
| `LineDisc` | numeric |  | Satır indirimi |
| `LineNum` | numeric |  | Satır numarası |
| `LinePercent` | numeric |  | Satır indirim yüzdesi |
| `MultiLnDisc` | numeric |  | Çok satırlı indirim tutarı |
| `MultiLnPercent` | numeric |  | Çok satırlı indirim yüzdesi |
| `Name` | nvarchar |  | Ad |
| `PdsCWQty` | numeric |  | Miktar (değişken ağırlık) |
| `PriceUnit` | numeric |  | Fiyat birimi |
| `PurchMarkup` | numeric |  | Satınalma masrafı |
| `PurchPrice` | numeric |  | Satınalma fiyatı |
| `PurchQty` | numeric |  | Satınalma miktarı |
| `PurchUnit` | nvarchar |  | Satınalma birimi |
| `QtyOrdered` | numeric |  | Sipariş miktarı |
| `RFQId` | nvarchar |  | Teklif isteği |
| `RFQMark` | int |  | Teklif isteği işareti |
| `ValidFrom` | datetime |  | Geçerlilik başlangıcı |
| `ValidTo` | datetime |  | Geçerlilik sonu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## VendPurchOrderJour

Satınalma siparişi onay belgeleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `AmountPrepay`, `AmountPurchaseOrder`, `IsPrepay`, `PurchaseOrderId`, `PurchaseOrderVoucher`, `PurchOrderDate`, `PurchOrderDocNum`, `PurchTableHistory`, `PurchTableVersion`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Amount` | numeric |  | Tutar |
| `ConfirmingPO` | bigint |  | Onaylanan satınalma siparişi |
| `CountryRegionId` | nvarchar |  | Ülke veya bölge |
| `DeliveryName` | nvarchar |  | Teslimat adı |
| `DeliveryPostalAddress` | bigint |  | Teslimat posta adresi |
| `EndDisc` | numeric |  | Fatura altı indirim |
| `ExchRate` | numeric |  | Döviz kuru |
| `ExchRateSecondary` | numeric |  | İkincil kur |
| `InterCompanyPosted` | int |  | Şirketler arası kayıt yapıldı |
| `OrderAccount` | nvarchar |  | Siparişi veren cari |
| `ParmId` | nvarchar |  | Kaydetme işlemi numarası |
| `PurchId` | nvarchar |  | Satınalma siparişi numarası |
| `Qty` | numeric |  | Miktar |
| `RoundOff` | numeric |  | Yuvarlama |
| `SalesOrderbalance` | numeric |  | Satış siparişi bakiyesi |
| `SumLineDisc` | numeric |  | Satır indirimleri toplamı |
| `SumMarkup` | numeric |  | Masraf toplamı |
| `SumTax` | numeric |  | Vergi toplamı |
| `Triangulation` | int |  | Üçgen işlem |
| `Volume` | numeric |  | Hacim |
| `Weight` | numeric |  | Ağırlık |
| `TransportationDocument` | bigint |  | Taşıma belgesi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CountryRegionId` | [`LogisticsAddressCountryRegion`](22-kurulus-adres.md#logisticsaddresscountryregion) | CountryRegionId ile eşleşir |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | RecId ile eşleşir |
| `PurchId` | [`PurchTable`](#purchtable) | PurchId ile eşleşir |

## VendPackingSlipJour

Mal kabul (satıcı irsaliyesi) başlığı

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OrderAccount` | nvarchar |  | Siparişi veren cari |
| `CountryRegionId` | nvarchar |  | Ülke veya bölge |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DeliveryDate` | datetime |  | Teslimat tarihi |
| `DeliveryName` | nvarchar |  | Teslimat adı |
| `DeliveryPostalAddress` | bigint |  | Teslimat posta adresi |
| `DeliveryType` | int |  | Teslimat türü |
| `DlvMode` | nvarchar |  | Teslim şekli |
| `DlvTerm` | nvarchar |  | Teslim koşulu |
| `DocumentDate` | datetime |  | Belge tarihi |
| `FreightSlipNum` | nvarchar |  | Navlun fişi numarası |
| `FreightSlipType` | int |  | Navlun fişi türü |
| `InterCompanyCompanyId` | nvarchar |  | Karşı şirketin kodu |
| `InterCompanyPosted` | int |  | Şirketler arası kayıt yapıldı |
| `InterCompanySalesId` | nvarchar |  | Karşı şirketteki satış siparişi |
| `IntrastatDispatch` | nvarchar |  | Intrastat bildirim numarası |
| `InvoiceAccount` | nvarchar |  | Fatura hesabı (faturanın kesildiği cari) |
| `ItemBuyerGroupId` | nvarchar |  | Alıcı grubu kodu |
| `LanguageId` | nvarchar |  | Dil kodu |
| `NumberSequenceGroup` | nvarchar |  | Numara serisi grubu |
| `PackingSlipId` | nvarchar |  | İrsaliye numarası |
| `PurchaseType` | int |  | Satınalma türü |
| `PurchId` | nvarchar |  | Satınalma siparişi numarası |
| `ReqAttention` | nvarchar |  | İlgilisine |
| `Requester` | bigint |  | Talep eden |
| `ReturnItemNum` | nvarchar |  | İade numarası (RMA) |
| `SourceDocumentHeader` | bigint |  | Kaynak belge |
| `TransportationDocument` | bigint |  | Taşıma belgesi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CountryRegionId` | [`LogisticsAddressCountryRegion`](22-kurulus-adres.md#logisticsaddresscountryregion) | CountryRegionId ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | RecId ile eşleşir |
| `DlvMode` | [`DlvMode`](09-satis.md#dlvmode) | Code ile eşleşir |
| `DlvTerm` | [`DlvTerm`](09-satis.md#dlvterm) | Code ile eşleşir |
| `ItemBuyerGroupId` | [`InventBuyerGroup`](13-urun.md#inventbuyergroup) | Group ile eşleşir |
| `PurchId` | [`PurchTable`](#purchtable) | PurchId ile eşleşir |
| `SourceDocumentHeader` | [`SourceDocumentHeader`](01-genel-muhasebe.md#sourcedocumentheader) | RecId ile eşleşir |

## VendPackingSlipTrans

Mal kabul satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DestCountryRegionId` | nvarchar |  | Varış ülkesi |
| `AccountingDate` | datetime |  | Muhasebe tarihi |
| `CostLedgerVoucher` | nvarchar |  | Maliyet fişi |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DeliveryDate` | datetime |  | Teslimat tarihi |
| `DestCounty` | nvarchar |  | Varış ilçesi |
| `DestState` | nvarchar |  | Varış ili |
| `ExternalItemId` | nvarchar |  | Karşı tarafın stok kodu |
| `FullyMatched` | int |  | Tamamen eşleşti |
| `InterCompanyInventTransId` | nvarchar |  | Karşı şirketteki lot kimliği |
| `IntrastatDispatchId` | nvarchar |  | Intrastat bildirim numarası |
| `InventDate` | datetime |  | Stok tarihi |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `InventQty` | numeric |  | Stok miktarı |
| `InventRefId` | nvarchar |  | Referans belge numarası |
| `InventRefTransId` | nvarchar |  | Referans lot kimliği |
| `InventRefType` | int |  | Referans türü |
| `InventTransId` | nvarchar |  | Lot kimliği (stok hareketi bağlantısı) |
| `InvoiceTransRefRecId` | bigint |  | Fatura satırının kaydı |
| `IntrastatCommodity` | bigint |  | Intrastat mal kodu kaydı |
| `ItemId` | nvarchar |  | Stok kodu |
| `LineNum` | numeric |  | Satır numarası |
| `Name` | nvarchar |  | Ad |
| `NumberSequenceGroup` | nvarchar |  | Numara serisi grubu |
| `Ordered` | numeric |  | Sipariş edilen miktar |
| `OrigCountryRegionId` | nvarchar |  | Menşe ülkesi |
| `OrigPurchid` | nvarchar |  | İlk satınalma siparişi |
| `OrigStateId` | nvarchar |  | Çıkış ili kodu |
| `PackingSlipId` | nvarchar |  | İrsaliye numarası |
| `PdsCWOrdered` | numeric |  | Sipariş edilen miktar (değişken ağırlık) |
| `PdsCWQty` | numeric |  | Miktar (değişken ağırlık) |
| `PdsCWRemain` | numeric |  | Kalan miktar (değişken ağırlık) |
| `Port` | nvarchar |  | Liman |
| `PriceUnit` | numeric |  | Fiyat birimi |
| `ProcurementCategory` | bigint |  | Tedarik kategorisi |
| `PurchaseLineExpectedDeliveryDate` | datetime |  | Satınalma satırının beklenen teslim tarihi |
| `PurchaseLineLineNumber` | bigint |  | Satınalma satır numarası |
| `PurchUnit` | nvarchar |  | Satınalma birimi |
| `Qty` | numeric |  | Miktar |
| `ReasonTableRef` | bigint |  | Neden referans kaydı |
| `Remain` | numeric |  | Kalan |
| `RemainInvent` | numeric |  | Kalan miktar (stok birimi) |
| `ReturnActionId` | nvarchar |  | İade işlem kodu |
| `SourceDocumentLine` | bigint |  | Kaynak belge satırı kaydı |
| `StatProcId` | nvarchar |  | İstatistik işlem kodu |
| `StockedProduct` | int |  | Stoklu ürün |
| `TransactionCode` | nvarchar |  | İşlem kodu |
| `Transport` | nvarchar |  | Taşıma |
| `ValueMST` | numeric |  | Değer (şirket para birimi) |
| `VendPackingSlipJour` | bigint |  | Mal kabul belgesi |
| `Weight` | numeric |  | Ağırlık |
| `WorkerPurchaser` | bigint |  | Satınalmacı |
| `ItemCodeId` | nvarchar |  | Stok kapsamı kodu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DestCountryRegionId` | [`LogisticsAddressCountryRegion`](22-kurulus-adres.md#logisticsaddresscountryregion) | CountryRegionId ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `OrigCountryRegionId` | [`LogisticsAddressCountryRegion`](22-kurulus-adres.md#logisticsaddresscountryregion) | CountryRegionId ile eşleşir |
| `ReasonTableRef` | [`ReasonTableRef`](01-genel-muhasebe.md#reasontableref) | RecId ile eşleşir |
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | RecId ile eşleşir |
| `VendPackingSlipJour` | [`VendPackingSlipJour`](#vendpackingslipjour) | RecId ile eşleşir |

## VendPackingSlipPurchLink

Mal kabul ile sipariş bağlantısı

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `deliveryDate` | datetime |  | Teslimat tarihi |
| `invoiceAccount` | nvarchar |  | Fatura hesabı (faturanın kesildiği cari) |
| `orderAccount` | nvarchar |  | Siparişi veren cari |
| `origPurchId` | nvarchar |  | İlk satınalma siparişi |
| `packingSlipId` | nvarchar |  | İrsaliye numarası |
| `VendPackingSlipJour` | bigint |  | Mal kabul belgesi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `VendPackingSlipJour` | [`VendPackingSlipJour`](#vendpackingslipjour) | RecId ile eşleşir |

## VendReceiptsListJour

Kabul listesi başlığı

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `VendAccount` | nvarchar |  | Satıcı hesabı |
| `DeliveryDate` | datetime |  | Teslimat tarihi |
| `DeliveryName` | nvarchar |  | Teslimat adı |
| `DeliveryPostalAddress` | bigint |  | Teslimat posta adresi |
| `DlvMode` | nvarchar |  | Teslim şekli |
| `DlvTerm` | nvarchar |  | Teslim koşulu |
| `InterCompanyPosted` | int |  | Şirketler arası kayıt yapıldı |
| `InvoiceAccount` | nvarchar |  | Fatura hesabı (faturanın kesildiği cari) |
| `LanguageId` | nvarchar |  | Dil kodu |
| `ParmId` | nvarchar |  | Kaydetme işlemi numarası |
| `PurchId` | nvarchar |  | Satınalma siparişi numarası |
| `ReceiptsListDate` | datetime |  | Kabul listesi tarihi |
| `ReceiptsListId` | nvarchar |  | Kabul listesi numarası |
| `ReqAttention` | nvarchar |  | İlgilisine |
| `Requester` | bigint |  | Talep eden |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `VendAccount` | [`VendTable`](05-satici.md#vendtable) | AccountNum ile eşleşir |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | RecId ile eşleşir |
| `DlvMode` | [`DlvMode`](09-satis.md#dlvmode) | Code ile eşleşir |
| `DlvTerm` | [`DlvTerm`](09-satis.md#dlvterm) | Code ile eşleşir |
| `PurchId` | [`PurchTable`](#purchtable) | PurchId ile eşleşir |

## VendReceiptsListTrans

Kabul listesi satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `PdsCWInventQty`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DeliveryDate` | datetime |  | Teslimat tarihi |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `InventQty` | numeric |  | Stok miktarı |
| `InventTransId` | nvarchar |  | Lot kimliği (stok hareketi bağlantısı) |
| `ItemId` | nvarchar |  | Stok kodu |
| `LineNum` | numeric |  | Satır numarası |
| `Name` | nvarchar |  | Ad |
| `OrigPurchId` | nvarchar |  | İlk satınalma siparişi |
| `ProcurementCategory` | bigint |  | Tedarik kategorisi |
| `PurchaseLineLineNumber` | bigint |  | Satınalma satır numarası |
| `PurchId` | nvarchar |  | Satınalma siparişi numarası |
| `PurchQty` | numeric |  | Satınalma miktarı |
| `PurchUnit` | nvarchar |  | Satınalma birimi |
| `ReasonTableRef` | bigint |  | Neden referans kaydı |
| `ReceiptsListDate` | datetime |  | Kabul listesi tarihi |
| `ReceiptsListId` | nvarchar |  | Kabul listesi numarası |
| `StockedProduct` | int |  | Stoklu ürün |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `PurchId` | [`PurchTable`](#purchtable) | PurchId ile eşleşir |
| `ReasonTableRef` | [`ReasonTableRef`](01-genel-muhasebe.md#reasontableref) | RecId ile eşleşir |

## PurchParmTable

Satınalma kaydetme işleminin başlıkları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OrderAccount` | nvarchar |  | Siparişi veren cari |
| `BankLCImportLine` | bigint |  | İthalat akreditifi satırı |
| `BatchAdministration` | int |  | Parti yönetimi var |
| `CashDisc` | numeric |  | Nakit indirimi |
| `CashDiscCode` | nvarchar |  | Nakit indirimi kodu |
| `CashDiscDate` | datetime |  | Nakit indiriminin son tarihi |
| `CashDiscPercent` | numeric |  | Nakit indirimi yüzdesi |
| `CountyOrigDest` | nvarchar |  | Çıkış veya varış ilçesi |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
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
| `InvoiceAccount` | nvarchar |  | Fatura hesabı (faturanın kesildiği cari) |
| `InvoiceReleaseDate` | datetime |  | Faturanın serbest kalacağı tarih |
| `InvoiceRoundOff` | numeric |  | Fatura yuvarlaması |
| `LastMatchVariance` | int |  | Son eşleşme farkı |
| `Log` | nvarchar |  | Günlük kaydı |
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
| `Port` | nvarchar |  | Liman |
| `PostingProfile` | nvarchar |  | Kayıt profili |
| `PurchId` | nvarchar |  | Satınalma siparişi numarası |
| `PurchName` | nvarchar |  | Satınalma siparişindeki ad |
| `ReCalculate` | int |  | Yeniden hesapla |
| `ReleaseDateComment` | nvarchar |  | Serbest bırakma tarihi açıklaması |
| `RemittanceLocation` | bigint |  | Ödeme gönderme yeri |
| `SettleVoucher` | int |  | Kapatma fişi |
| `StartDateTime` | datetime |  | Başlangıç tarihi ve saati |
| `StatProcId` | nvarchar |  | İstatistik işlem kodu |
| `Storno` | int |  | Ters kayıt (storno) |
| `TableRefId` | nvarchar |  | Referans tablo kimliği |
| `TaxGroup` | nvarchar |  | Vergi grubu |
| `TaxRoundOff` | numeric |  | Vergi yuvarlaması |
| `TransactionCode` | nvarchar |  | İşlem kodu |
| `TransDate` | datetime |  | Hareket tarihi |
| `Transport` | nvarchar |  | Taşıma |
| `VarianceApproved` | int |  | Fark onaylandı |
| `VarianceApprovedDateTime` | datetime |  | Fark onay zamanı |
| `VarianceComment` | nvarchar |  | Fark açıklaması |
| `VATNum` | nvarchar |  | Vergi numarası |
| `VendBankAccountID` | nvarchar |  | Satıcının banka hesabı kodu |
| `VendInvoiceGroup` | nvarchar |  | Satıcı fatura grubu |
| `VendInvoiceSaveStatus` | int |  | Satıcı faturasının kayıt durumu |
| `VendPackingSlipJour` | bigint |  | Mal kabul belgesi |
| `VendPaymentGroup` | nvarchar |  | Satıcı ödeme grubu |
| `WorkflowState` | int |  | İş akışı durumu |
| `ReportingCurrencyExchangeRate` | numeric |  | Raporlama kuru |
| `LoadId` | nvarchar |  | Yük numarası |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CashDisc` | [`CashDisc`](05-satici.md#cashdisc) | CashDiscCode ile eşleşir |
| `CashDiscCode` | [`CashDisc`](05-satici.md#cashdisc) | CashDiscCode ile eşleşir |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | RecId ile eşleşir |
| `Payment` | [`PaymTerm`](05-satici.md#paymterm) | PaymTermId ile eşleşir |
| `PaymentSched` | [`PaymSched`](05-satici.md#paymsched) | Name ile eşleşir |
| `PaymMode` | [`VendPaymModeTable`](05-satici.md#vendpaymmodetable) | PaymMode ile eşleşir |
| `PostingProfile` | [`VendLedger`](05-satici.md#vendledger) | PostingProfile ile eşleşir |
| `PurchId` | [`PurchTable`](#purchtable) | PurchId ile eşleşir |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `VendPackingSlipJour` | [`VendPackingSlipJour`](#vendpackingslipjour) | RecId ile eşleşir |
| `LoadId` | [`WHSLoadTable`](15-depo.md#whsloadtable) | LoadId ile eşleşir |

## PurchParmLine

Satınalma kaydetme işleminin satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `PdsCWPreviousReceiveNow`, `PdsCWRemainBeforeInvent`, `PreviousDeviationQty`, `PreviousReceiveNow`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OrderAccount` | nvarchar |  | Siparişi veren cari |
| `changedManually` | int |  | Elle değiştirildi |
| `closed` | int |  | Kapalı |
| `currencyCode` | nvarchar |  | Para birimi kodu |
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
| `MultiLnDisc` | numeric |  | Çok satırlı indirim tutarı |
| `MultiLnPercent` | numeric |  | Çok satırlı indirim yüzdesi |
| `Ordering` | int |  | Sipariş verme |
| `OrigPurchId` | nvarchar |  | İlk satınalma siparişi |
| `ParmId` | nvarchar |  | Kaydetme işlemi numarası |
| `PdsCountryOfOrigin1` | nvarchar |  | Menşe ülkesi 1 |
| `PdsCountryOfOrigin2` | nvarchar |  | Menşe ülkesi 2 |
| `PdsCWReceiveNow` | numeric |  | Şimdi alınacak miktar (değişken ağırlık) |
| `PdsCWRemainAfterInvent` | numeric |  | Sonraki kalan stok (değişken ağırlık) |
| `PdsUseVendBatchDate` | int |  | Satıcının parti tarihini kullan |
| `PdsUseVendBatchExp` | int |  | Satıcının son kullanma tarihini kullan |
| `PdsVendBatchDate` | datetime |  | Satıcının parti tarihi |
| `PdsVendBatchId` | nvarchar |  | Satıcının parti numarası |
| `PdsVendExpiryDate` | datetime |  | Satıcının son kullanma tarihi |
| `PreviousInventNow` | numeric |  | Önceki stok miktarı |
| `PriceUnit` | numeric |  | Fiyat birimi |
| `ProcurementCategory` | bigint |  | Tedarik kategorisi |
| `PurchaseLineLineNumber` | bigint |  | Satınalma satır numarası |
| `PurchLineRecId` | bigint |  | Satınalma satırının kaydı |
| `PurchMarkup` | numeric |  | Satınalma masrafı |
| `PurchPrice` | numeric |  | Satınalma fiyatı |
| `ReasonTableRef` | bigint |  | Neden referans kaydı |
| `ReceiveNow` | numeric |  | Şimdi teslim alınacak miktar |
| `RemainAfter` | numeric |  | Sonraki kalan |
| `RemainAfterInvent` | numeric |  | Sonraki kalan stok |
| `RemainBefore` | numeric |  | Önceki kalan |
| `RemainBeforeInvent` | numeric |  | Önceki kalan stok |
| `RemainBeforeInventPhysical` | numeric |  | Önceki fiziksel kalan stok |
| `TableRefId` | nvarchar |  | Referans tablo kimliği |
| `Tax1099Amount` | numeric |  | 1099 formunda bildirilecek tutar (ABD) |
| `Tax1099Fields` | bigint |  | 1099 formundaki kutu (ABD) |
| `Tax1099State` | nvarchar |  | 1099 eyaleti (ABD) |
| `Tax1099StateAmount` | numeric |  | 1099 eyalet tutarı (ABD) |
| `TaxGroup` | nvarchar |  | Vergi grubu |
| `TaxItemGroup` | nvarchar |  | Stok vergi grubu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | RecId ile eşleşir |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |
| `ReasonTableRef` | [`ReasonTableRef`](01-genel-muhasebe.md#reasontableref) | RecId ile eşleşir |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |

## PurchPool

Satınalma sipariş havuzları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Name` | nvarchar |  | Ad |
| `PurchPoolId` | nvarchar |  | Satınalma sipariş havuzu |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## PurchParameters

Satınalma parametreleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `CheckPackingSlip`, `Include3wayMatch`, `IntercompanyAgreementAutoSearch`, `MCRAutoDropShip`, `MCRMarginAlertsThreshold`, `PrintAmountOnPurchaseOrder`, `PSABlankItemId`, `PurchaseCycle`, `ReturnActionDefault`, `ProductReceiptCharges`, `DisallowLineRenumbering`, `PurchRegisteredQuantitySelectionRule`, `EnableBillToAddress`, `ERModelMappingVendInvoice`, `DoSetReleasedPOToDraft`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccesLevelInvoiced` | int |  | Faturalanan erişim düzeyi |
| `AutomaticTotalDiscount` | int |  | Toplam indirimi otomatik hesapla |
| `ChangeRequestAllowOverride` | int |  | Değişiklik yönetimi ayarı değiştirilebilir |
| `ChangeRequestEnabled` | int |  | Değişiklik yönetimi açık |
| `Delivery2Invoice` | nvarchar |  | Teslimattan faturaya kadar geçen gün |
| `Disc` | int |  | İndirim |
| `IsMatchingAgreementSearchEnabled` | int |  | Uygun sözleşme aransın mı? |
| `Key` | int |  | Anahtar |
| `MarkupHeading` | int |  | Masrafı başlığa ekle |
| `MarkupLine` | int |  | Masrafı satıra ekle |
| `MCREnableMarginAlert` | int |  | Marj uyarısını aç |
| `MCREnablePriceDetails` | int |  | Fiyat ayrıntılarını aç |
| `OrderBatchTaskSize` | int |  | Sipariş toplu iş boyutu |
| `OverDelivery` | int |  | Fazla teslimat |
| `PriceDateType` | int |  | Fiyat tarihi türü |
| `PromptQty` | int |  | Miktarı sor |
| `PromptTransfer` | int |  | Aktarımı sor |
| `PurchaseType` | int |  | Satınalma türü |
| `PurchPoolId` | nvarchar |  | Satınalma sipariş havuzu |
| `SubDelivery` | int |  | Kısmi teslimat numarası |
| `SummaryErrorTolerance` | int |  | Özet hata toleransı |
| `SummaryUpdateBy` | int |  | Toplu güncelleme ölçütü |
| `DecimalPrecisionCheckQty` | int |  | Miktar ondalık denetimi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PurchPoolId` | [`PurchPool`](#purchpool) | PurchPoolId ile eşleşir |

## PurchAgreementHeader

Satınalma sözleşmesi başlığı

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `PurchNumberSequence`, `VendorDataAreaId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BuyingLegalEntity` | bigint |  | Alıcı şirket |
| `VendAccount` | nvarchar |  | Satıcı hesabı |
| `PrimaryResponsibleWorker` | bigint |  | Birincil sorumlu çalışan |
| `SecondaryResponsibleWorker` | bigint |  | İkinci sorumlu çalışan |
| `MatchingPolicy` | int |  | Eşleştirme ilkesi |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `VendAccount` | [`VendTable`](05-satici.md#vendtable) | AccountNum ile eşleşir |

## VendCategory

Satıcının tedarik kategorileri

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `VendorDataArea`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Category` | bigint |  | Kategori |
| `VendorAccount` | nvarchar |  | Satıcının hesap numarası |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `VendorAccount` | [`VendTable`](05-satici.md#vendtable) | AccountNum ile eşleşir |

## ConsignmentReplenishmentOrderHeader

Konsinye ikmal siparişi başlığı

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `DefaultReceivingSiteId`, `DefaultReceivingWarehouseId`, `OrderVendorAccountNumber`, `ReplenishmentOrderStatus`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AddressRefTableId` | int |  | Adresin kaynak tablosu |
| `AddressRefRecId` | bigint |  | Adresin kaynak kaydı |
| `ContactPersonId` | nvarchar |  | İlgili kişi kodu |
| `DeliveryAddressName` | nvarchar |  | Teslimat adresindeki ad |
| `DeliveryPostalAddress` | bigint |  | Teslimat posta adresi |
| `ReplenishmentOrderNumber` | nvarchar |  | İkmal emri numarası |
| `ConfirmedDeliveryDate` | datetime |  | Onaylanan teslimat tarihi |
| `RequestedDeliveryDate` | datetime |  | İstenen teslimat tarihi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ContactPersonId` | [`ContactPerson`](11-crm.md#contactperson) | ContactPersonId ile eşleşir |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | RecId ile eşleşir |

## ConsignmentReplenishmentOrderLine

Konsinye ikmal siparişi satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ReplenishmentInventoryQuantity`, `ReplenishmentOrderLineStatus`, `ReplenishmentQuantity`, `ReplenishmentUnitId`, `RemainingInventoryPhysicalQuantity`, `RemainingReplenishmentPhysicalQuantity`, `ReceiveReplenishmentQuantityNow`, `ReceiveInventoryQuantityNow`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AddressRefTableId` | int |  | Adresin kaynak tablosu |
| `AddressRefRecId` | bigint |  | Adresin kaynak kaydı |
| `ConfirmedDeliveryDate` | datetime |  | Onaylanan teslimat tarihi |
| `DeliveryAddressName` | nvarchar |  | Teslimat adresindeki ad |
| `DeliveryPostalAddress` | bigint |  | Teslimat posta adresi |
| `InventDimId` | nvarchar |  | Stok boyutu kimliği |
| `ItemId` | nvarchar |  | Stok kodu |
| `InventTransId` | nvarchar |  | Lot kimliği (stok hareketi bağlantısı) |
| `LineNumber` | bigint |  | Satır no |
| `ReplenishmentOrderNumber` | nvarchar |  | İkmal emri numarası |
| `RequestedDeliveryDate` | datetime |  | İstenen teslimat tarihi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | RecId ile eşleşir |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | inventDimId ile eşleşir |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | ItemId ile eşleşir |

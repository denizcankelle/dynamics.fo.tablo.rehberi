# Kasa ve Banka Modülü

[← Ana sayfa](../README.md) · 18 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`BankAccountTable`](#bankaccounttable) | Şirketin banka hesapları | 73 |
| [`BankAccountTrans`](#bankaccounttrans) | Banka hareketleri | 34 |
| [`BankAccountStatement`](#bankaccountstatement) | Banka mutabakatı ekstreleri | 8 |
| [`BankGroup`](#bankgroup) | Banka grupları | 24 |
| [`BankTransType`](#banktranstype) | Banka hareket türleri | 5 |
| [`BankChequeTable`](#bankchequetable) | Çekler | 21 |
| [`BankChequePaymTrans`](#bankchequepaymtrans) | Çekin ödediği hareketler | 16 |
| [`BankDeposit`](#bankdeposit) | Banka para yatırma fişleri | 28 |
| [`BankStmtISOAccountStatement`](#bankstmtisoaccountstatement) | İçe aktarılan banka ekstreleri | 17 |
| [`BankStmtISOReportEntry`](#bankstmtisoreportentry) | Banka ekstresi satırları | 11 |
| [`BankReconciliationHeader`](#bankreconciliationheader) | Gelişmiş banka mutabakatı başlığı | 13 |
| [`BankReconciliationMatchRule`](#bankreconciliationmatchrule) | Banka mutabakatı eşleştirme kuralları | 4 |
| [`BankLC`](#banklc) | Akreditifler | 6 |
| [`BankLCLine`](#banklcline) | Akreditif satırları | 4 |
| [`BankLGGuarantee`](#banklgguarantee) | Teminat mektupları | 5 |
| [`BankParameters`](#bankparameters) | Kasa ve banka parametreleri | 4 |
| [`LedgerCov`](#ledgercov) | Nakit akış tahmini hareketleri | 11 |
| [`LedgerLiquidity`](#ledgerliquidity) | Nakit akış tahmini hesapları | 3 |

## BankAccountTable

Şirketin banka hesapları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `BankCIN`, `LvDefaultBank`, `LvPayOrderType`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `NsfLedgerJournalName` | nvarchar |  | Karşılıksız çek günlüğü |
| `AccountID` | nvarchar |  | Hesap kimliği |
| `AccountNum` | nvarchar |  | Hesap numarası (cari veya hesap kodu) |
| `ActiveFrom` | datetime |  | Etkinlik başlangıcı |
| `ActiveTo` | datetime |  | Etkinlik bitişi |
| `BankAccountStatus` | int |  | Banka hesabının durumu |
| `BankClearingCode` | nvarchar |  | Banka takas kodu |
| `BankCodeType` | int |  | Banka kodu türü |
| `BankCompanyStatementName` | nvarchar |  | Ekstrede görünen şirket adı |
| `BankConstantSymbol` | bigint |  | Sabit sembol (Çekya) |
| `BankContractAccount` | nvarchar |  | Banka sözleşme hesabı |
| `BankDestinationName` | nvarchar |  | Hedef banka adı |
| `BankGroupId` | nvarchar |  | Banka grubu |
| `BankMultiCurrency` | int |  | Çok para birimli |
| `BankPositivePayFormatName` | nvarchar |  | Çek bildirim dosyası biçiminin adı |
| `BankPositivePayStartDate` | datetime |  | Çek bildiriminin başlangıç tarihi |
| `BankReconAllowedPennyDifference` | numeric |  | Banka mutabakatında izin verilen küçük fark |
| `BankReconciliationEnabled` | int |  | Gelişmiş banka mutabakatı açık mı? |
| `BankReconciliationMatchRuleSet` | bigint |  | Mutabakat eşleştirme kuralları takımı |
| `BankReconciliationStmtAsPaymConfirm` | int |  | Banka ekstresi ödeme onayı sayılsın mı? |
| `BankReconMatchAutoAfterImport` | int |  | Ekstre alındıktan sonra otomatik eşleştirilsin mi? |
| `BankReconMatchRuleManualMatch` | bigint |  | Elle eşleştirmede kullanılan kural |
| `BankReconMatchRuleManualReversal` | bigint |  | Elle iptalde kullanılan kural |
| `BankSortCode` | nvarchar |  | Banka şube kodu |
| `BankStatementFormat` | bigint |  | Banka ekstresi biçimi |
| `BankStatementName` | nvarchar |  | Banka ekstresi adı |
| `BankSuffix` | nvarchar |  | Banka hesap son eki |
| `BankTransferCode` | nvarchar |  | Banka transfer kodu |
| `CellularPhone` | nvarchar |  | Cep telefonu |
| `CompanyPaymId` | nvarchar |  | Şirketin ödeme kimliği |
| `ContactPerson` | nvarchar |  | İlgili kişi |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `CustomerPaymentFeeLedgerDimension` | bigint |  | Müşteri ödeme masrafı hesabı |
| `CustPaymFeePost` | int |  | Müşteri ödeme masrafı kaydedildi |
| `DebitDirectId` | nvarchar |  | Doğrudan borçlandırma kimliği |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DiscCreditMaxMST` | numeric |  | En yüksek nakit indirimi (şirket para birimi) |
| `DivisionPaymId` | nvarchar |  | Bölüm ödeme numarası |
| `Email` | nvarchar |  | E-posta |
| `FeeContractAccount` | nvarchar |  | Masraf sözleşme hesabı |
| `GiroContract` | nvarchar |  | Giro sözleşme numarası |
| `GiroContractAccount` | nvarchar |  | Giro sözleşme hesabı |
| `IBAN` | nvarchar |  | IBAN numarası |
| `InvoiceRemitAmount` | numeric |  | Gönderilen fatura tutarı |
| `InvoiceRemittanceLedgerDimension` | bigint |  | Fatura gönderme hesabı |
| `isBankPrenote` | int |  | Hesap önce deneme ödemesiyle doğrulansın mı? |
| `LedgerDimension` | bigint |  | Hesap ve boyut birleşimi (LedgerDimension) |
| `LedgerJournalNameId` | nvarchar |  | Günlük adının kodu |
| `Location` | bigint |  | Konum |
| `Name` | nvarchar |  | Ad |
| `NsfFeeMarkupGroupId` | nvarchar |  | Karşılıksız çek masraf grubu |
| `NsfFeeMarkupGroupModule` | int |  | Karşılıksız çek masraf modülü |
| `OverDraftLimit` | numeric |  | Eksi bakiye sınırı |
| `Pager` | nvarchar |  | Çağrı cihazı |
| `Phone` | nvarchar |  | Telefon |
| `PhoneLocal` | nvarchar |  | Dahili telefon |
| `PrenoteResponseDays` | int |  | Deneme ödemesine yanıt süresi, gün |
| `RegistrationNum` | nvarchar |  | Sicil numarası |
| `RemitCollectionAmount` | numeric |  | Tahsile verilen tutar |
| `RemitDiscountAmount` | numeric |  | İskontoya verilen tutar |
| `RemittanceCollectionLedgerDimension` | bigint |  | Tahsile verme hesabı |
| `RemittanceDiscountLedgerDimension` | bigint |  | İskontoya verme hesabı |
| `SMS` | nvarchar |  | SMS numarası |
| `SpecificSymbol` | nvarchar |  | Özel sembol (Çekya) |
| `SWIFTNo` | nvarchar |  | SWIFT kodu |
| `TeleFax` | nvarchar |  | Faks |
| `Telex` | nvarchar |  | Teleks |
| `URL` | nvarchar |  | Web adresi |
| `BankPositivePayFormat` | bigint |  | Çek bildirim dosyası biçimi |
| `IsNACHAFileBlocked` | int |  | NACHA dosyası bloklara bölünsün mü? (ABD) |
| `CFMBankBalanceMinimum` | numeric |  | En düşük banka bakiyesi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BankGroupId` | [`BankGroup`](#bankgroup) | BankGroupId ile eşleşir |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |

## BankAccountTrans

Banka hareketleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `AccountId` | nvarchar |  | Hesap kimliği |
| `AccountStatement` | nvarchar |  | Hesap ekstresi |
| `AccountStatementDate` | datetime |  | Hesap ekstresi tarihi |
| `AcknowledgementDate` | datetime |  | Onay bildirimi tarihi |
| `AmountCorrect` | numeric |  | Düzeltme tutarı |
| `AmountCur` | numeric |  | İşlem para birimiyle tutar |
| `AmountMST` | numeric |  | Şirket para birimiyle tutar |
| `BankTransAmountCur` | numeric |  | Banka hareketinin tutarı |
| `BankTransCurrencyCode` | nvarchar |  | Banka hareketinin para birimi |
| `BankTransType` | nvarchar |  | Banka hareket türü |
| `Cancel` | int |  | İptal |
| `CancelPending` | int |  | İptal bekliyor |
| `ChequeNum` | nvarchar |  | Çekin numarası |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DepositNum` | nvarchar |  | Yatırma fişi numarası |
| `Included` | int |  | Dahil |
| `LedgerDimension` | bigint |  | Hesap ve boyut birleşimi (LedgerDimension) |
| `LedgerTransType` | int |  | Muhasebe hareket türü (1 virman, 2 satış, 3 satınalma, 4 stok, 5 üretim, 6 proje, 7 faiz, 8 müşteri, 9 kur farkı, 12 duran varlık, 13 ihtar, 14 satıcı, 15 ödeme, 16 vergi, 17 banka) |
| `Manual` | int |  | Elle |
| `PaymentMode` | nvarchar |  | Ödeme şekli |
| `PaymReference` | nvarchar |  | Ödeme referans numarası |
| `ReasonRefRecID` | bigint |  | Neden kaydı |
| `Reconciled` | int |  | Mutabakatı yapıldı |
| `SourceRecId` | bigint |  | Kaynak kayıt |
| `SourceTableId` | int |  | Kaynak tablo |
| `TaxGroup` | nvarchar |  | Vergi grubu |
| `TaxItemGroup` | nvarchar |  | Stok vergi grubu |
| `TransDate` | datetime |  | Hareket tarihi |
| `Txt` | nvarchar |  | Açıklama metni |
| `Voucher` | nvarchar |  | Fiş numarası |
| `AmountReportingCurrency` | numeric |  | Raporlama para birimiyle tutar |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `AccountId` | [`BankAccountTable`](#bankaccounttable) | AccountID ile eşleşir |
| `BankTransCurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |
| `ReasonRefRecID` | [`ReasonTableRef`](01-genel-muhasebe.md#reasontableref) | RecId ile eşleşir |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | TaxGroup ile eşleşir |
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | TaxItemGroup ile eşleşir |

## BankAccountStatement

Banka mutabakatı ekstreleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `CancelDate`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccountId` | nvarchar |  | Hesap kimliği |
| `AccountStatementDate` | datetime |  | Hesap ekstresi tarihi |
| `AccountStatementNum` | nvarchar |  | Ekstre numarası |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `EndingBalance` | numeric |  | Kapanış bakiyesi |
| `ReconcileDate` | datetime |  | Mutabakat tarihi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AccountId` | [`BankAccountTable`](#bankaccounttable) | AccountID ile eşleşir |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |

## BankGroup

Banka grupları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `TemplateRefRecId`, `CurrencyTemplateRefRecId`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BankCodeType` | int |  | Banka kodu türü |
| `BankContractAccount` | nvarchar |  | Banka sözleşme hesabı |
| `BankGroupId` | nvarchar |  | Banka grubu |
| `BankStatementFormat` | bigint |  | Banka ekstresi biçimi |
| `BankStatementName` | nvarchar |  | Banka ekstresi adı |
| `BankSuffix` | nvarchar |  | Banka hesap son eki |
| `BankTransferCode` | nvarchar |  | Banka transfer kodu |
| `CellularPhone` | nvarchar |  | Cep telefonu |
| `CompanyPaymId` | nvarchar |  | Şirketin ödeme kimliği |
| `ContactPerson` | nvarchar |  | İlgili kişi |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `Email` | nvarchar |  | E-posta |
| `Location` | bigint |  | Konum |
| `Name` | nvarchar |  | Ad |
| `Pager` | nvarchar |  | Çağrı cihazı |
| `Phone` | nvarchar |  | Telefon |
| `PhoneLocal` | nvarchar |  | Dahili telefon |
| `RegistrationNum` | nvarchar |  | Sicil numarası |
| `SMS` | nvarchar |  | SMS numarası |
| `Telefax` | nvarchar |  | Faks |
| `Telex` | nvarchar |  | Teleks |
| `URL` | nvarchar |  | Web adresi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |

## BankTransType

Banka hareket türleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BankTransType` | nvarchar |  | Banka hareket türü |
| `LedgerDimension` | bigint |  | Hesap ve boyut birleşimi (LedgerDimension) |
| `Name` | nvarchar |  | Ad |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | RecId ile eşleşir |

## BankChequeTable

Çekler

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ProcessedByPositivePay`, `RecipientTransVoucher`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccountID` | nvarchar |  | Hesap kimliği |
| `AmountCur` | numeric |  | İşlem para birimiyle tutar |
| `BankCurrency` | nvarchar |  | Banka hesabının para birimi |
| `BankCurrencyAmount` | numeric |  | Banka para birimiyle tutar |
| `BankNegInstRecipientName` | nvarchar |  | Senedin alıcısı |
| `ChequeNum` | nvarchar |  | Çekin numarası |
| `ChequeStatus` | int |  | Çek durumu |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `ReasonRefRecID` | bigint |  | Neden kaydı |
| `RecipientAccountNum` | nvarchar |  | Alıcı hesap numarası |
| `RecipientCompany` | nvarchar |  | Alıcının şirketi |
| `RecipientType` | int |  | Alıcı türü |
| `RemittanceAddress` | bigint |  | Ödeme gönderme adresi |
| `ReversalRecId` | bigint |  | Ters kaydın kayıt numarası |
| `ReversalTableId` | int |  | Ters kaydın tablosu |
| `SourceRecId` | bigint |  | Kaynak kayıt |
| `SourceTableId` | int |  | Kaynak tablo |
| `TransDate` | datetime |  | Hareket tarihi |
| `Voucher` | nvarchar |  | Fiş numarası |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `ReasonRefRecID` | [`ReasonTableRef`](01-genel-muhasebe.md#reasontableref) | RecId ile eşleşir |

## BankChequePaymTrans

Çekin ödediği hareketler

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `CashDiscAmountCur`, `InvoiceAccountNum`, `InvoiceCompany`, `InvoiceTransDate`, `InvoiceVoucher`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccountId` | nvarchar |  | Hesap kimliği |
| `ChequeNum` | nvarchar |  | Çekin numarası |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `InvoiceAmountCur` | numeric |  | Fatura tutarı (işlem para birimi) |
| `InvoiceDate` | datetime |  | Fatura tarihi |
| `InvoiceId` | nvarchar |  | Fatura numarası |
| `PaymentAmountCur` | numeric |  | Ödeme tutarı (işlem para birimi) |
| `RecipientAccountNum` | nvarchar |  | Alıcı hesap numarası |
| `RecipientCompany` | nvarchar |  | Alıcının şirketi |
| `RecipientType` | int |  | Alıcı türü |
| `RemittanceAddress` | bigint |  | Ödeme gönderme adresi |
| `TransDate` | datetime |  | Hareket tarihi |
| `VendPaymentGroup` | nvarchar |  | Satıcı ödeme grubu |
| `Voucher` | nvarchar |  | Fiş numarası |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AccountId` | [`BankAccountTable`](#bankaccounttable) | AccountID ile eşleşir |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |

## BankDeposit

Banka para yatırma fişleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `BankDepositDocument`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `AccountId` | nvarchar |  | Hesap kimliği |
| `AmountCur` | numeric |  | İşlem para birimiyle tutar |
| `AmountMST` | numeric |  | Şirket para birimiyle tutar |
| `BankTransAmountCur` | numeric |  | Banka hareketinin tutarı |
| `BankTransCurrencyCode` | nvarchar |  | Banka hareketinin para birimi |
| `BankTransType` | nvarchar |  | Banka hareket türü |
| `Canceled` | int |  | İptal edildi |
| `CancelPending` | int |  | İptal bekliyor |
| `CustAccount` | nvarchar |  | Müşteri hesabı |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DepositNum` | nvarchar |  | Yatırma fişi numarası |
| `LedgerTransType` | int |  | Muhasebe hareket türü |
| `PaymMode` | nvarchar |  | Ödeme yöntemi |
| `PaymReference` | nvarchar |  | Ödeme referans numarası |
| `ReasonRefRecID` | bigint |  | Neden kaydı |
| `RefCompany` | nvarchar |  | Referans şirketi |
| `RefRecId` | bigint |  | Referans kaydın RecId değeri |
| `ReversalRecId` | bigint |  | Ters kaydın kayıt numarası |
| `ReversalTableId` | int |  | Ters kaydın tablosu |
| `SourceRecId` | bigint |  | Kaynak kayıt |
| `SourceTableId` | int |  | Kaynak tablo |
| `TransDate` | datetime |  | Hareket tarihi |
| `Txt` | nvarchar |  | Açıklama metni |
| `Voucher` | nvarchar |  | Fiş numarası |
| `AmountReportingCurrency` | numeric |  | Raporlama para birimiyle tutar |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `AccountId` | [`BankAccountTable`](#bankaccounttable) | AccountID ile eşleşir |
| `BankTransCurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `CustAccount` | [`CustTable`](04-musteri.md#custtable) | AccountNum ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `ReasonRefRecID` | [`ReasonTableRef`](01-genel-muhasebe.md#reasontableref) | RecId ile eşleşir |

## BankStmtISOAccountStatement

İçe aktarılan banka ekstreleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `AccountIdOtherId`, `AdditionalStatementInfo`, `AsOfDateModifier`, `BankAccountTable`, `BankStatementType`, `BankStmtISODocument`, `GroupControlTotal`, `GroupStatus`, `OriginatorId`, `RegistrationId`, `TotalAccountsInGroup`, `TotalEntriesNumberOfEntries`, `TotalRecordsInGroup`, `UltimateReceiverId`, `ValidatedBy`, `ValidatedDate`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccountCurrency` | nvarchar |  | Hesap para birimi |
| `AccountingDate` | datetime |  | Muhasebe tarihi |
| `AccountingDistributionTemplate` | bigint |  | Muhasebe dağılımı şablonu |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `FromDateTime` | datetime |  | Başlangıç zamanı (ekstre) |
| `IBAN` | nvarchar |  | IBAN numarası |
| `Identification` | nvarchar |  | Kimlik bilgisi |
| `Manual` | int |  | Elle |
| `Posted` | int |  | Kaydedildi |
| `SequenceNumber` | nvarchar |  | Sıra numarası |
| `SourceDocumentHeader` | bigint |  | Kaynak belge |
| `Status` | int |  | Durum |
| `SwiftNo` | nvarchar |  | SWIFT kodu |
| `ToDateTime` | datetime |  | Bitiş zamanı (ekstre) |
| `Voucher` | nvarchar |  | Fiş numarası |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `SourceDocumentHeader` | [`SourceDocumentHeader`](01-genel-muhasebe.md#sourcedocumentheader) | RecId ile eşleşir |

## BankStmtISOReportEntry

Banka ekstresi satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `AccountServicerReference`, `AdditionalEntryInformation`, `BankDocumentNumber`, `BankStatementCounterCurrency`, `BankStatementCounterCurrencyAmount`, `BankStatementCounterExchangeRate`, `BankStatementLineStatus`, `BankStmtISOAccountStatement`, `ChargeRate`, `InterestRate`, `IsNewBankDocument`, `ParentBankStmtISOReportEntry`, `ProprietaryBankTransactionCode`, `RelatedBankAccount`, `RelatedBankName`, `ReversalIndicator`, `TaxRate`, `TradingParty`, `BankStatementInstructedCurrency`, `BankStatementInstructedCurrencyAmt`, `BankStatementInstructedExchangeRate`, `CreditorReferenceInformation`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Amount` | numeric |  | Tutar |
| `AmountCreditDebitIndicator` | int |  | Borç/alacak göstergesi |
| `BookingDateTime` | datetime |  | Kayıt zamanı (banka) |
| `EntryReference` | nvarchar |  | Hareket referansı |
| `Reconciled` | int |  | Mutabakatı yapıldı |
| `ReferenceNumber` | nvarchar |  | Referans numarası |
| `SourceDocumentLine` | bigint |  | Kaynak belge satırı kaydı |
| `TaxAmount` | numeric |  | Vergi tutarı |
| `TaxId` | nvarchar |  | Vergi kimlik numarası |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | RecId ile eşleşir |

## BankReconciliationHeader

Gelişmiş banka mutabakatı başlığı

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `BankReconciliationApprovalWFStatus`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AccountId` | nvarchar |  | Hesap kimliği |
| `CutOffDate` | datetime |  | Kesim tarihi |
| `Description` | nvarchar |  | Açıklama |
| `InUseBy` | nvarchar |  | Kullanan |
| `IsReconciled` | int |  | Mutabık mı? |
| `Log` | nvarchar |  | Günlük kaydı |
| `ReconciledDate` | datetime |  | Mutabakatın yapıldığı tarih |
| `ReconciliationId` | nvarchar |  | Mutabakat numarası |
| `SessionId` | int |  | Oturum |
| `SessionLoginDateTime` | datetime |  | Oturum açma zamanı |
| `SystemBlocked` | int |  | Sistem engelledi |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AccountId` | [`BankAccountTable`](#bankaccounttable) | AccountID ile eşleşir |

## BankReconciliationMatchRule

Banka mutabakatı eşleştirme kuralları

> Bütün şirketlerde ortaktır, `DataAreaId` sütunu yoktur.

> Açıklaması yazılmayan alanlar: `MatchActionType`, `SearchMatchingEntry`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `IsActive` | int |  | Etkin mi? |
| `Name` | nvarchar |  | Ad |
| `RuleId` | nvarchar |  | Kural |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## BankLC

Akreditifler

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `DocumentaryCreditNature`, `DocumentaryCreditType`, `IssueDateTime`, `PlaceOfExpiry`, `ToleranceAmountCur`, `TolerancePercentage`, `ToleranceType`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BankLCNumber` | nvarchar |  | Akreditif numarası |
| `ExpiryDateTime` | datetime |  | Geçerlilik bitiş zamanı |
| `InstanceRelationType` | bigint |  | Kaydın gerçek (alt) tablo numarası |
| `Version` | int |  | Sürüm |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## BankLCLine

Akreditif satırları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `ActualMaturityDateTime`, `BankLC`, `ShipmentAmountCur`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `InstanceRelationType` | bigint |  | Kaydın gerçek (alt) tablo numarası |
| `LineNum` | int |  | Satır numarası |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## BankLGGuarantee

Teminat mektupları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `BankAccountCurrencyExpenseAmount`, `BankAccountCurrencyGuaranteeAmount`, `BankAccountCurrencyMarginAmount`, `BankNum`, `CancellationReason`, `CurrentAction`, `FacilityAgreementLine`, `FacilityStatus`, `LastExecutionAction`, `Number`, `OriginType`, `PreFacilityStatus`, `PreStatus`, `RequestReason`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ExpiryDateTime` | datetime |  | Geçerlilik bitiş zamanı |
| `Status` | int |  | Durum |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |

## BankParameters

Kasa ve banka parametreleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `AllowBankLedgerCheck`, `AllowCheckReuse`, `AllowedReconciliationMatchingMaxDiffDays`, `AllowInactiveBankPrenote`, `BankLCExportEnable`, `BankLCImportEnable`, `BankLGEnable`, `BankLGJournalName`, `BankStatementShowDrCrAmount`, `CheckReconciliationMatchingDiffDays`, `CheckReconciliationMatchingTransType`, `CreditLimitTolerance`, `EnablePDC`, `GeneralJournalNamePDC`, `IssueClearingPDC`, `NSFTransactionType`, `PostTransPDC`, `ReceiptClearingPDC`, `RequireChequeReversalJour`, `RequireChequeReversalReason`, `RequireDepositCancelJour`, `RequireDepositCancelReason`, `VendPaymentJournalPDC`, `WHTClearingPDC`, `LoadReconciliationWorksheetExtensible`, `ERModelMappingID`, `TaxEnablePDCConditionalTax`, `AllowBankCurrencyReval`, `AllowEditBankAccountStatement`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AllowPaymentCopies` | int |  | Ödeme kopyasına izin ver |
| `Key` | int |  | Anahtar |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

## LedgerCov

Nakit akış tahmini hareketleri

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `Crediting`, `Posting`, `EnterpriseCurrencyAmount`, `IsBeginningBalance`, `BankAccountCurrencyAmount`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AmountCur` | numeric |  | İşlem para birimiyle tutar |
| `AmountMST` | numeric |  | Şirket para birimiyle tutar |
| `CurrencyCode` | nvarchar |  | Para birimi kodu |
| `DefaultDimension` | bigint |  | Varsayılan finansal boyutlar |
| `MainAccount` | bigint |  | Ana hesap |
| `TransDate` | datetime |  | Hareket tarihi |
| `TransRecId` | bigint |  | Hareketin kaydı |
| `TransTableId` | int |  | Hareketin tablosu |
| `BankAccount` | nvarchar |  | Banka hesabı |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | CurrencyCode ile eşleşir |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | RecId ile eşleşir |
| `MainAccount` | [`MainAccount`](01-genel-muhasebe.md#mainaccount) | RecId ile eşleşir |

## LedgerLiquidity

Nakit akış tahmini hesapları

> Şirkete özeldir: `DataAreaId` süzgeci yazın.

> Açıklaması yazılmayan alanlar: `CFMRemittanceEnRouteAccountType`

**Birincil anahtar:** `RecId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `MainAccount` | bigint |  | Ana hesap |
| `DataAreaId` | nvarchar | 4 | Şirket kodu |
| `RecId` | bigint |  | Kayıt numarası (birincil anahtar) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `MainAccount` | [`MainAccount`](01-genel-muhasebe.md#mainaccount) | RecId ile eşleşir |

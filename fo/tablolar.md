# En Çok Kullanılan Tablolar ve Kodlar

[← Ana sayfa](../README.md)

## Nereden başlamalı?

| Aradığınız | Tablo |
|---|---|
| Müşteri, satıcı | [`CustTable`](../moduller/04-musteri.md#custtable), [`VendTable`](../moduller/05-satici.md#vendtable); adları [`DirPartyTable`](../moduller/22-kurulus-adres.md#dirpartytable) |
| Adres, telefon, e-posta | [`LogisticsPostalAddress`](../moduller/22-kurulus-adres.md#logisticspostaladdress), [`LogisticsElectronicAddress`](../moduller/22-kurulus-adres.md#logisticselectronicaddress) |
| Stok kartı, ürün adı | [`InventTable`](../moduller/13-urun.md#inventtable), [`EcoResProductTranslation`](../moduller/13-urun.md#ecoresproducttranslation) |
| Eldeki stok | [`InventSum`](../moduller/14-stok.md#inventsum), boyutları [`InventDim`](../moduller/14-stok.md#inventdim) |
| Stok hareketi | [`InventTrans`](../moduller/14-stok.md#inventtrans), kaynağı [`InventTransOrigin`](../moduller/14-stok.md#inventtransorigin) |
| Satış siparişi | [`SalesTable`](../moduller/09-satis.md#salestable), [`SalesLine`](../moduller/09-satis.md#salesline) |
| Satış faturası, irsaliye | [`CustInvoiceJour`](../moduller/04-musteri.md#custinvoicejour), [`CustInvoiceTrans`](../moduller/04-musteri.md#custinvoicetrans), [`CustPackingSlipJour`](../moduller/09-satis.md#custpackingslipjour) |
| Satınalma siparişi | [`PurchTable`](../moduller/12-satinalma.md#purchtable), [`PurchLine`](../moduller/12-satinalma.md#purchline) |
| Alış faturası, mal kabul | [`VendInvoiceJour`](../moduller/05-satici.md#vendinvoicejour), [`VendInvoiceTrans`](../moduller/05-satici.md#vendinvoicetrans), [`VendPackingSlipJour`](../moduller/12-satinalma.md#vendpackingslipjour) |
| Cari hareket, açık kalem | [`CustTrans`](../moduller/04-musteri.md#custtrans), [`CustTransOpen`](../moduller/04-musteri.md#custtransopen), [`VendTrans`](../moduller/05-satici.md#vendtrans), [`VendTransOpen`](../moduller/05-satici.md#vendtransopen) |
| Hangi ödeme hangi faturayı kapattı? | [`CustSettlement`](../moduller/04-musteri.md#custsettlement), [`VendSettlement`](../moduller/05-satici.md#vendsettlement) |
| Muhasebe fişi | [`GeneralJournalEntry`](../moduller/01-genel-muhasebe.md#generaljournalentry), [`GeneralJournalAccountEntry`](../moduller/01-genel-muhasebe.md#generaljournalaccountentry) |
| Günlükler | [`LedgerJournalTable`](../moduller/01-genel-muhasebe.md#ledgerjournaltable), [`LedgerJournalTrans`](../moduller/01-genel-muhasebe.md#ledgerjournaltrans) |
| Hesap planı, finansal boyut | [`MainAccount`](../moduller/01-genel-muhasebe.md#mainaccount), [`DimensionAttributeValueCombination`](../moduller/02-boyut.md#dimensionattributevaluecombination) |
| Vergi | [`TaxTrans`](../moduller/07-vergi.md#taxtrans), [`TaxTable`](../moduller/07-vergi.md#taxtable) |
| Banka | [`BankAccountTable`](../moduller/06-banka.md#bankaccounttable), [`BankAccountTrans`](../moduller/06-banka.md#bankaccounttrans) |
| Üretim emri, reçete | [`ProdTable`](../moduller/16-uretim.md#prodtable), [`BOMTable`](../moduller/16-uretim.md#bomtable), [`BOM`](../moduller/16-uretim.md#bom), [`BOMVersion`](../moduller/16-uretim.md#bomversion) |
| Planlı sipariş | [`ReqPO`](../moduller/17-planlama.md#reqpo), [`ReqTrans`](../moduller/17-planlama.md#reqtrans) |
| Depo işi, yük, sevkiyat | [`WHSWorkTable`](../moduller/15-depo.md#whsworktable), [`WHSLoadTable`](../moduller/15-depo.md#whsloadtable), [`WHSShipmentTable`](../moduller/15-depo.md#whsshipmenttable) |
| Duran varlık | [`AssetTable`](../moduller/08-duran-varlik.md#assettable), [`AssetBook`](../moduller/08-duran-varlik.md#assetbook), [`AssetTrans`](../moduller/08-duran-varlik.md#assettrans) |
| Proje | [`ProjTable`](../moduller/18-proje.md#projtable), [`ProjEmplTrans`](../moduller/18-proje.md#projempltrans), [`ProjCostTrans`](../moduller/18-proje.md#projcosttrans), [`ProjItemTrans`](../moduller/18-proje.md#projitemtrans) |
| Şirketler | [`CompanyInfo`](../moduller/22-kurulus-adres.md#companyinfo), [`DataArea`](../moduller/22-kurulus-adres.md#dataarea) |
| Kullanıcı, değişiklik günlüğü | [`UserInfo`](../moduller/23-sistem.md#userinfo), [`SysDataBaseLog`](../moduller/23-sistem.md#sysdatabaselog) |

## Verilere nasıl ulaşılır?

Bulut sürümünde üretim (production) veritabanına SQL ile bağlanılamaz. Aynı tablo ve alan adlarını şu yollardan görürsünüz:

- **Azure Synapse Link veya Microsoft Fabric bağlantısı:** seçtiğiniz tablolar veri gölüne aktarılır, sorgular orada çalışır.
- **Kendi veritabanınız (BYOD):** tablolar değil, veri varlıkları (data entity) aktarılır; adlar farklıdır.
- **Test (UAT) ortamı:** geçici erişim izniyle SQL Server Management Studio kullanılabilir.
- **Geliştirme ortamı ve kendi sunucunuzdaki kurulum:** `AxDB` veritabanına doğrudan bağlanılır.
- **Dynamics AX 2012:** ana tabloların çoğu aynı adı taşır, hazır sorguların çoğu orada da çalışır. Yeni modüllerin tabloları yoktur.

## Temel kavramlar

### Şirket: `DataAreaId`

Şirkete özel tablolarda dört harflik şirket kodu `DataAreaId` sütunundadır (örnek: `usmf`). Süzmezseniz bütün şirketlerin kayıtları gelir; birleştirmelerde de eşitlenmelidir. Ürün, taraf, adres, muhasebe fişi ve ana hesap tabloları ortaktır, bu sütunu taşımaz. Ortak ve özel tablolar her tablonun notunda yazar.

### `RecId` ve kod ile bağlantı

Her tabloda `RecId` vardır ve birincil anahtardır. Eski tablolar birbirine kodla bağlanır (`SalesLine.SalesId`, `CustTrans.AccountNum`), yeni tablolar `RecId` ile (`GeneralJournalAccountEntry.GeneralJournalEntry`).

### Ad nerede?

Müşteri ve satıcı kartında ad yoktur. `Party` alanı [`DirPartyTable`](../moduller/22-kurulus-adres.md#dirpartytable) kaydını gösterir, ad oradaki `Name` sütunundadır. Ürün adı da [`InventTable`](../moduller/13-urun.md#inventtable) içinde değil, dile göre [`EcoResProductTranslation`](../moduller/13-urun.md#ecoresproducttranslation) tablosundadır:

```sql
SELECT i.ItemId, c.Name
FROM InventTable i
LEFT JOIN EcoResProductTranslation c ON c.Product = i.Product AND c.LanguageId = 'tr'
WHERE i.DataAreaId = 'usmf';
```

### Stok boyutları

Site, depo, konum, parti, seri, renk ve beden tek tek değil, bir numara ile tutulur: `InventDimId`. Anlamını [`InventDim`](../moduller/14-stok.md#inventdim) tablosu verir.

### Muhasebe hesabı ve finansal boyutlar

`LedgerDimension` alanı hesap ile boyutların birleşimini gösterir ([`DimensionAttributeValueCombination`](../moduller/02-boyut.md#dimensionattributevaluecombination)). `DefaultDimension` yalnızca boyutları tutar ([`DimensionAttributeValueSet`](../moduller/02-boyut.md#dimensionattributevalueset)). Muhasebe satırında ana hesap ayrıca `MainAccount`, okunabilir metin `LedgerAccount` sütunundadır.

### Tutar adları

`MST` ile biten alan şirketin para birimindedir, `Cur` ile biten alan işlemin para birimindedir. `Reporting` geçen alan raporlama para birimidir.

### Boş değerler

Boş tarih `1900-01-01`, boş metin `''`, boş bağlantı `0` olarak yazılır. `NULL` neredeyse hiç kullanılmaz.

## Kod listeleri

### `SalesTable.SalesStatus`, `SalesLine.SalesStatus`: satış durumu

| Kod | Anlamı |
|---|---|
| 0 | Boş |
| 1 | Açık sipariş |
| 2 | Teslim edildi |
| 3 | Faturalandı |
| 4 | İptal |

Satınalmadaki `PurchStatus` aynı sayıları kullanır; 2 "teslim alındı" demektir.

### `SalesTable.SalesType`: sipariş türü

| Kod | Anlamı |
|---|---|
| 0 | Günlük (taslak) |
| 2 | Abonelik |
| 3 | Satış siparişi |
| 4 | İade siparişi |
| 6 | Proje stok ihtiyacı |

### `InventTrans.StatusIssue` ve `StatusReceipt`: stok hareketi durumu *

| Kod | Çıkış (`StatusIssue`) | Giriş (`StatusReceipt`) |
|---|---|---|
| 0 | Çıkış değil | Giriş değil |
| 1 | Satıldı (faturalandı) | Satın alındı (faturalandı) |
| 2 | Düşüldü (sevk edildi) | Teslim alındı |
| 3 | Toplandı | Tescil edildi |
| 4 | Fiziksel rezerve | Vardı |
| 5 | Siparişten rezerve | Sipariş edildi |
| 6 | Siparişte | Teklif |
| 7 | Teklif | |

### `InventTransOrigin.ReferenceCategory`: hareketin kaynağı

| Kod | Anlamı | Kod | Anlamı |
|---|---|---|---|
| 0 | Satış siparişi | 9 | Ürün ağacı satırı |
| 2 | Üretim | 10 | Ürün ağacı |
| 3 | Satınalma siparişi | 12 | Proje |
| 4 | Stok hareketi | 13 | Sayım |
| 5 | Stok düzeltme | 15 | Karantina |
| 6 | Transfer günlüğü | 20 | Duran varlık |
| 7 | Ağırlıklı ortalama kapanışı | 21 | Transfer emri sevki |
| 8 | Üretim malzemesi | | |

### `ProdTable.ProdStatus`: üretim emri durumu

| Kod | Anlamı |
|---|---|
| 0 | Oluşturuldu |
| 1 | Tahmin edildi |
| 2 | Planlandı |
| 3 | Serbest bırakıldı |
| 4 | Başladı |
| 5 | Bitti olarak bildirildi |
| 7 | Sona erdi |

### `CustTrans.TransType`, `VendTrans.TransType`, `BankAccountTrans.LedgerTransType`

| Kod | Anlamı | Kod | Anlamı |
|---|---|---|---|
| 0 | Boş | 8 | Müşteri |
| 1 | Virman | 9 | Kur farkı |
| 2 | Satış siparişi | 12 | Duran varlık |
| 3 | Satınalma siparişi | 13 | İhtar mektubu |
| 4 | Stok | 14 | Satıcı |
| 5 | Üretim | 15 | Ödeme |
| 6 | Proje | 16 | Vergi |
| 7 | Faiz | 17 | Banka |

### `LedgerJournalTrans.AccountType`: günlük satırının hesap türü

| Kod | Anlamı |
|---|---|
| 0 | Muhasebe hesabı |
| 1 | Müşteri |
| 2 | Satıcı |
| 3 | Proje |
| 5 | Duran varlık |
| 6 | Banka |

Kodların sayıları Microsoft'un AX 2012 başvuru sayfalarından alındı ve Finance & Operations'ta aynı kalmıştır. `*` ile işaretli liste orada doğrulanamadı. Başka bir alanın kodlarını kendi sisteminizde şu sorguyla görebilirsiniz:

```sql
SELECT t.NAME, v.ENUMVALUE, v.NAME AS KOD
FROM ENUMIDTABLE t
JOIN ENUMVALUETABLE v ON v.ENUMID = t.ID
WHERE t.NAME = 'SalesStatus'
ORDER BY v.ENUMVALUE;
```

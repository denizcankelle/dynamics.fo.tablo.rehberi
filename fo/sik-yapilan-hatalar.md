# Sık Yapılan Hatalar

[← Ana sayfa](../README.md)

## 1. `DataAreaId` koşulunu unutmak

Aynı müşteri veya stok kodu birden çok şirkette olabilir. Hem `WHERE` koşuluna hem `JOIN` koşullarına `DataAreaId` yazın.

## 2. Muhasebe fişinde `DataAreaId` aramak

[`GeneralJournalEntry`](../moduller/01-genel-muhasebe.md#generaljournalentry) şirketi `Ledger` alanıyla gösterir. [`Ledger`](../moduller/01-genel-muhasebe.md#ledger) tablosundaki `Name` şirket kodudur.

## 3. Müşteri adını `CustTable` içinde aramak

Ad [`DirPartyTable`](../moduller/22-kurulus-adres.md#dirpartytable) tablosundadır: `DirPartyTable.RecId = CustTable.Party`. Satıcı ve çalışan için de aynıdır.

## 4. Satıcı bakiyesinin işareti

Satıcı faturaları [`VendTrans`](../moduller/05-satici.md#vendtrans) tablosunda eksi, ödemeler artı yazılır. Müşteride tersidir.

## 5. Açık tutarı faturadan okumak

[`CustInvoiceJour`](../moduller/04-musteri.md#custinvoicejour) faturanın ilk hâlidir, ödemeyle değişmez. Kalan tutar [`CustTransOpen`](../moduller/04-musteri.md#custtransopen) tablosundadır; tamamen kapanan hareketin orada satırı kalmaz.

## 6. Stok miktarını `InventTrans` toplamından almak

[`InventTrans`](../moduller/14-stok.md#inventtrans) henüz gerçekleşmemiş siparişleri de içerir. Güncel miktar için [`InventSum`](../moduller/14-stok.md#inventsum) kullanın. Hareketlerden hesaplayacaksanız yalnızca `StatusIssue IN (1, 2, 3)` ve `StatusReceipt IN (1, 2, 3)` satırlarını alın.

## 7. `InventSum` satırlarını toplamamak

Her stok boyutu birleşimi ayrı satırdır. Depo toplamı için [`InventDim`](../moduller/14-stok.md#inventdim) ile bağlayıp gruplayın ve `Closed = 0` yazın.

## 8. Stok maliyetini yalnızca `CostAmountPosted` ile hesaplamak

Stok kapanışının düzeltmeleri `CostAmountAdjustment` alanındadır. Finansal maliyet ikisinin toplamıdır.

## 9. Boş tarihi `NULL` sanmak

Boş tarih `1900-01-01` olarak durur. Süresiz geçerlilik çoğunlukla `2154-12-31` ile yazılır.

## 10. Eski adresleri saymak

[`LogisticsPostalAddress`](../moduller/22-kurulus-adres.md#logisticspostaladdress) değişen adresin eski hâlini de saklar. Bugün `ValidFrom` ile `ValidTo` arasında olanı alın.

## 11. Saatleri yerel sanmak

Tarih ve saat tutan alanlar (`CreatedDateTime`, `ModifiedDateTime`, `...UTCDateTime`) UTC'dir. Yalnızca tarih tutan `TransDate`, `InvoiceDate` gibi alanlar çevrilmez.

## 12. Muhasebe katmanını karıştırmak

[`GeneralJournalEntry`](../moduller/01-genel-muhasebe.md#generaljournalentry) tablosunda vergi ve operasyon katmanı kayıtları da olabilir. Olağan raporlarda `PostingLayer = 0` yazın.

## 13. Veri varlığı ile tabloyu karıştırmak

Excel ve veri aktarımı ekranında gördüğünüz `CustomersV3`, `SalesOrderHeadersV2` gibi adlar veri varlığıdır, tablo değildir. Bir varlık birkaç tabloyu birleştirir.

## 14. Tabloya doğrudan yazmak

`RecId` ve sürüm numaraları uygulamada üretilir, iş kuralları orada çalışır. Veri girişini veri varlıkları veya OData ile yapın.

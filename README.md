[English](en/README.md)

# Dynamics 365 Finance & Operations Tablo Rehberi

Microsoft Dynamics 365 Finance ve Supply Chain Management (eski adıyla Dynamics AX, Axapta) için modüllere ayrılmış Türkçe başvuru kaynağı. 675 tablo ve 11.612 alan; tipleri, açıklamaları, kodları ve ilişkileriyle burada.

> **Not:** Açıklamalar yapay zekâ yardımıyla hazırlanmıştır. Bu proje Microsoft'un resmî dokümanı değildir ve hata içerebilir. Tablolar sürüme ve eklentilere göre değişir; kullanmadan önce kendi sisteminizde kontrol edin.

**[Tablo, alan veya hazır sorgu arayın](https://denizcankelle.github.io/dynamics.fo.tablo.rehberi/)** (telefonda da çalışır). Şirket kodunuzu yazınca hazır sorgular ona göre değişir.

Business Central (eski Navision) ayrı bir programdır, rehberi de ayrıdır: [Business Central Tablo Rehberi](https://denizcankelle.github.io/dynamics.bc.tablo.rehberi/).

## Modüller

| Modül | Tablo sayısı |
|---|---|
| [Genel Muhasebe](moduller/01-genel-muhasebe.md) | 57 |
| [Finansal Boyutlar](moduller/02-boyut.md) | 20 |
| [Bütçe](moduller/03-butce.md) | 16 |
| [Müşteri ve Alacaklar](moduller/04-musteri.md) | 47 |
| [Satıcı ve Borçlar](moduller/05-satici.md) | 37 |
| [Kasa ve Banka](moduller/06-banka.md) | 18 |
| [Vergi](moduller/07-vergi.md) | 24 |
| [Duran Varlık](moduller/08-duran-varlik.md) | 19 |
| [Satış](moduller/09-satis.md) | 31 |
| [Fiyat ve İskonto](moduller/10-fiyat.md) | 13 |
| [Satış ve Pazarlama (CRM)](moduller/11-crm.md) | 15 |
| [Satınalma](moduller/12-satinalma.md) | 27 |
| [Ürün Bilgisi](moduller/13-urun.md) | 43 |
| [Stok Yönetimi](moduller/14-stok.md) | 39 |
| [Depo Yönetimi](moduller/15-depo.md) | 47 |
| [Üretim](moduller/16-uretim.md) | 48 |
| [Ana Planlama](moduller/17-planlama.md) | 20 |
| [Proje Yönetimi](moduller/18-proje.md) | 37 |
| [Servis ve Varlık Bakımı](moduller/19-servis.md) | 10 |
| [İnsan Kaynakları ve Masraf](moduller/20-insan-kaynaklari.md) | 16 |
| [Perakende ve Ticaret](moduller/21-perakende.md) | 32 |
| [Kuruluş, Adres ve Para Birimi](moduller/22-kurulus-adres.md) | 33 |
| [Sistem, Yetki ve İş Akışı](moduller/23-sistem.md) | 26 |

## Diğer dosyalar

- [Bütün tabloların listesi](https://denizcankelle.github.io/dynamics.fo.tablo.rehberi/tablolar.html): her tablo için ayrı sayfa
- [Hızlı başlangıç: en çok kullanılan tablolar, verilere ulaşma yolları, temel kavramlar ve kod listeleri](fo/tablolar.md)
- [Hazır raporlar](fo/raporlar/README.md): yaşlandırma, cari bakiye, mizan, muavin, stok, açık siparişler, aylık satış, hareketsiz stok, üretim, vergi, duran varlık, banka, kârlılık, stok devir hızı, satınalma performansı, KDV kontrolü
- Nasıl yapılır? [Dynamics 365 F&O (AX) açık satış siparişleri sorgusu](https://denizcankelle.github.io/erp.tablo.rehberi/nasil/dynamics-365-fo-acik-siparisler.html), [Dynamics 365 F&O (AX) müşteri bakiyesi sorgusu](https://denizcankelle.github.io/erp.tablo.rehberi/nasil/dynamics-365-fo-musteri-bakiyesi.html), [Dynamics 365 F&O (AX) eldeki stok hangi tabloda?](https://denizcankelle.github.io/erp.tablo.rehberi/nasil/dynamics-365-fo-stok-miktari.html)
- [Tablo ilişki şeması](fo/iliski-semasi.md) ([sitede görün](https://denizcankelle.github.io/erp.tablo.rehberi/sema/dynamics-365-fo.html))
- [Sık yapılan hatalar](fo/sik-yapilan-hatalar.md)
- [Kendi sisteminizle doğrulama](dogrulama/README.md)
- [Sürüm ve değişiklikler](DEGISIKLIKLER.md)

Bütün programlarda birden arama ve tablo karşılıkları: [ERP Tablo Rehberi](https://denizcankelle.github.io/erp.tablo.rehberi/)

Claude gibi yapay zekâ araçları tablo ve alan adlarını doğrudan bu rehberden okuyabilir: [yapay zekâ bağlantısı (MCP)](https://github.com/denizcankelle/erp.tablo.rehberi/blob/main/mcp/README.md)

## Okuma notları

- **Adlar:** tablo ve alan adları uygulamadaki yazımla verilir. SQL'de çoğunlukla büyük harfle görünür (`SALESTABLE`); SQL Server büyük küçük harf ayırmaz.
- **Şirket:** `DataAreaId` yalnızca şirkete özel tablolarda vardır; her tablonun notunda yazar.
- **Sistem alanları:** `RecId`, `Partition` ve `RecVersion` her tabloda vardır. `CreatedDateTime`, `CreatedBy`, `ModifiedDateTime` ve `ModifiedBy` açıksa bulunur.
- **Açıklanmayan alanlar:** bazı tablolarda az kullanılan alanların yalnızca adı, tablonun notunda yazılıdır.
- **Alınmayanlar:** ülkelere özel alan ve tablolar (`_IN`, `_BR`, `_RU` gibi), geçici tablolar, veri varlıkları, iş ortağı eklentileri. Kaynakta 6.023 tablo vardır; burada en çok kullanılanlar seçildi.
- **`*` işareti:** kaynakta doğrulanamayan, yaygın bilinen bilgidir. 15 tabloda (örneğin `HcmWorker`, `UnitOfMeasure`, `UserInfo`) alanlar bu işaretle ve kısaca yazıldı.
- "Kapatma" `Settlement`, "günlük" `Journal`, "fiş" `Voucher`, "taraf" `Party`, "kayıt profili" `Posting profile` karşılığıdır.
- Örnek sorgular SQL Server içindir ve yalnızca okuma yapar.

## Nasıl hazırlandı?

Tablo, alan, tip ve ilişkili tablolar Microsoft'un Common Data Model deposundaki Finance & Operations tanımlarından bir betikle okundu. İlişki satırlarında, hedef tablo bu kaynakta yazılı olanlar alındı; hangi alanla bağlandığı alan adına ve anahtar alana göre eşleştirildi. Kod sayıları Microsoft Learn'deki başvuru sayfalarından alındı. Hazır raporlar uydurma veriyle DuckDB üzerinde (T-SQL'den çevrilerek) çalıştırıldı ve sonuçlar elle hesaplanan değerlerle karşılaştırıldı.

## Kaynaklar

- [microsoft/CDM](https://github.com/microsoft/CDM), `schemaDocuments/core/operationsCommon` (`dd21d715`, Ocak 2025), Creative Commons Attribution 4.0: tablo ve alan adları, tipler, ilişkili tablolar
- [Microsoft Learn, AX 2012 enum başvuruları](https://learn.microsoft.com/previous-versions/dynamics/ax-2012/reference/): kod sayıları

Açıklamalar bu rehber için yazıldı; kaynaktan açıklama metni alınmadı.

## Katkı

Eksik veya hatalı bir açıklama görürseniz [düzeltme formunu](https://github.com/denizcankelle/dynamics.fo.tablo.rehberi/issues/new?template=aciklama-duzeltme.yml) doldurun ya da Pull Request açın. Gerçek şirket verisi, şifre veya bağlantı bilgisi paylaşmayın; Microsoft dokümanından metin kopyalamayın. Modül sayfalarını veya raporları değiştirdikten sonra `python arac/veri_uret.py`, `python arac/en_uret.py`, `python arac/sayfa_uret.py` ve `python arac/denetle.py` komutlarını sırayla çalıştırın; aynı denetim GitHub'da da kendiliğinden yapılır.

## Lisans

[Apache 2.0](LICENSE). Kaynaktan alınan ad ve ilişki bilgileri CC BY 4.0 kapsamındadır; bildirimler [NOTICE](NOTICE) dosyasındadır.

Microsoft, Dynamics 365, Dynamics AX, Azure ve SQL Server, Microsoft Corporation'ın markalarıdır. Bu proje Microsoft ile bağlantılı değildir.

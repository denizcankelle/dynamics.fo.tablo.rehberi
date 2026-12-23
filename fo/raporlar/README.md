# Hazır Raporlar

[← Ana sayfa](../../README.md)

| Rapor | Ne gösterir |
|---|---|
| [Müşteri yaşlandırma](01-musteri-yaslandirma.sql) | Açık alacağın vadeye göre 30/60/90 gün dağılımı |
| [Satıcı açık kalemleri](02-satici-acik-kalemler.sql) | Ödenecek faturalar, vade ve gecikme |
| [Müşteri ve satıcı bakiyeleri](03-cari-bakiye.sql) | Açık kalemlerden güncel cari bakiyeler |
| [Mizan](04-mizan.sql) | Ana hesap bazında devir, borç, alacak ve bakiye |
| [Hesap hareketleri (muavin)](05-muavin.sql) | Bir ana hesabın fiş satırları |
| [Stok durumu](06-stok-durumu.sql) | Depo bazında fiziksel, rezerve, kullanılabilir miktar ve değer |
| [Açık satış siparişleri](07-acik-satis-siparisleri.sql) | Teslim edilmemiş sipariş satırları |
| [Açık satınalma siparişleri](08-acik-satinalma-siparisleri.sql) | Teslim alınmamış sipariş satırları |
| [Aylık satış](09-aylik-satis.sql) | Ay bazında satış, iade ve net satış |
| [En çok satan ürünler](10-en-cok-satan-urunler.sql) | İadeler düşülmüş miktar ve tutar |
| [Hareketsiz stok](11-hareketsiz-stok.sql) | Uzun süredir çıkışı olmayan stoklar |
| [Açık üretim emirleri](12-acik-uretim-emirleri.sql) | Planlanan, başlatılan, kalan miktar ve gecikme |
| [Vergi özeti](13-vergi-ozeti.sql) | Ay ve vergi kodu bazında matrah ve vergi |
| [Duran varlık net değeri](14-duran-varlik-degeri.sql) | Varlık ve defter bazında hareketlerin toplamı |
| [Banka bakiyeleri](15-banka-bakiyeleri.sql) | Banka hesaplarının seçilen tarihteki bakiyesi |
| [Müşteri iletişim listesi](16-musteri-iletisim.sql) | Müşterilerin ana adresi, telefonu ve e-postası |
| [Ürün kârlılığı](17-urun-karliligi.sql) | Ürün bazında net satış, maliyet, kâr ve kâr yüzdesi |
| [Stok devir hızı](18-stok-devir-hizi.sql) | Dönem çıkışının ortalama stoka oranı ve stokta kalma günü |
| [Satınalma performansı](19-satinalma-performansi.sql) | Satıcı bazında zamanında teslim, gecikme ve karşılama oranı |
| [KDV kontrolü](20-kdv-kontrolu.sql) | Kayıtlı KDV ile orandan hesaplanan KDV arasındaki farklar |

## Çalıştırmadan önce

- Sorgular **SQL Server** (T-SQL) içindir. Synapse Link veya Fabric üzerinde de aynı adlarla çalışır; yalnızca aktardığınız tablolar bulunur.
- `usmf` yerine kendi şirket kodunuzu yazın. Şirket kodları: `SELECT ID, NAME FROM DATAAREA`.
- Tarihleri her sorgunun başındaki `p` bölümünden değiştirin.
- Birden çok bölüm (partition) kullanıyorsanız `PARTITION` koşulu ekleyin.
- Üretim veritabanına doğrudan bağlanılamaz: [verilere ulaşma yolları](../tablolar.md#verilere-nasıl-ulaşılır).
- Büyük veritabanlarında önce kısa bir tarih aralığıyla deneyin. Sorgular yalnızca okuma yapar.
- Sorgular gerçek bir veritabanında değil, uydurma veriyle sınandı.

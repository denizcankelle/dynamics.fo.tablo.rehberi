# Kendi Sisteminizle Doğrulama

[← Ana sayfa](../README.md)

Rehberdeki tablo ve sütunları kendi veritabanınızla karşılaştırabilirsiniz. Geliştirme, test (UAT) veya kendi sunucunuzdaki ortamda çalışır; bulut üretim veritabanına bağlanılamaz.

1. [semayi-listele.sql](semayi-listele.sql) sorgusunu SQL Server Management Studio'da `AxDB` veritabanında (AX 2012'de şirketinizin veritabanında) çalıştırın.
2. Sonucu başlıklarıyla CSV olarak kaydedin.
3. Python 3.9 veya üstü yüklüyse karşılaştırın:

```
python dogrulama/karsilastir.py sema.csv
```

Araç; sizde olmayan sütunları ve farklı tipleri `fark-raporu.md` dosyasına yazar. Büyük küçük harf ayrımı yapmaz. Adları doğrular, açıklamaların doğruluğunu göstermez.

## Veritabanına bağlanamıyorsanız

Tarayıcıda adresin sonuna `&mi=SysTableBrowser&tableName=CustTable` ekleyerek tablo tarayıcısını açabilirsiniz; bunun için yetki gerekir.

> Sorgu kayıt içeriği okumaz ama şirketinize özel tablo ve alan adları çıktıda görünebilir. CSV'yi herkese açık paylaşmadan önce gözden geçirin.

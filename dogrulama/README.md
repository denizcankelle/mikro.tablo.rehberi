# Kendi Sisteminizle Doğrulama

[← Ana sayfa](../README.md)

Rehberdeki tablo, alan, tip ve anahtarları kendi Mikro sürümünüzle karşılaştırabilirsiniz.

1. SQL Server Management Studio'da firma veritabanınızı seçin ve [semayi-listele.sql](semayi-listele.sql) sorgusunu çalıştırın.
2. Sonucu başlıklarıyla CSV olarak kaydedin.
3. Aynı sorguyu ana veritabanında (örneğin `MikroDB_V16`) çalıştırıp satırları aynı dosyanın sonuna ekleyin. Kullanıcı ve kur tabloları oradadır.
4. Python 3.9 veya üstü yüklüyse karşılaştırın:

```
python dogrulama/karsilastir.py sema.csv
```

Araç; sizde olmayan alanları, farklı tip ve anahtarları `fark-raporu.md` dosyasına yazar. Büyük ve küçük harf farkı sayılmaz. Adları doğrular, açıklamaların doğruluğunu göstermez.

v15 kullanıyorsanız `Guid` ve `_uid` alanlarının çıktıda bulunmaması normaldir; [sürüm farklarına](../mikro/surum-farklari.md) bakın.

> Sorgu kayıt içeriği okumaz ama sonu `_USER` ile biten tablolardaki özel alan adlarınız çıktıda görünebilir. CSV'yi herkese açık paylaşmadan önce gözden geçirin.

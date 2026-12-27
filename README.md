[English](en/README.md)

# Mikro Tablo Rehberi

Mikro ERP'nin (Jump, Fly, v15, v16 ve v17) SQL Server veritabanı için modüllere ayrılmış Türkçe başvuru kaynağı. 425 tablo ve 7.631 alan; anahtarları, tipleri, açıklamaları ve ilişkileriyle burada. Ayrıca 2 tablonun adı ve ne işe yaradığı da listelenir.

> **Not:** Açıklamalar yapay zekâ yardımıyla hazırlanmıştır. Bu proje Mikro Yazılım'ın resmî dokümanı değildir ve hata içerebilir. Tablolar sürüme ve kuruluma göre değişir; kullanmadan önce kendi sisteminizde kontrol edin.

**[Tablo, alan veya hazır sorgu arayın](https://denizcankelle.github.io/mikro.tablo.rehberi/)** (telefonda da çalışır)

## Modüller

| Modül | Tablo sayısı |
|---|---|
| [Cari Hesaplar](moduller/01-cari-hesaplar.md) | 11 |
| [Cari Hareketler ve Ödeme](moduller/02-cari-hareketler.md) | 7 |
| [Stok Kartları](moduller/03-stok-kartlari.md) | 24 |
| [Stok Hareketleri ve Depo](moduller/04-stok-hareketleri-ve-depo.md) | 10 |
| [Fiyat ve Ticari Koşullar](moduller/05-fiyat-ve-kosullar.md) | 8 |
| [Sipariş ve Teklif](moduller/06-siparis-ve-teklif.md) | 7 |
| [Kasa, Banka ve Kredi](moduller/07-kasa-ve-banka.md) | 7 |
| [Muhasebe](moduller/08-muhasebe.md) | 7 |
| [Üretim](moduller/09-uretim.md) | 12 |
| [Hizmet, Masraf ve Demirbaş](moduller/10-hizmet-masraf-demirbas.md) | 6 |
| [E-Belge](moduller/11-e-belge.md) | 2 |
| [Dış Ticaret, Servis ve Bakım](moduller/12-dis-ticaret-ve-servis.md) | 7 |
| [Personel ve Bordro](moduller/13-personel.md) | 9 |
| [Firma, Kullanıcı ve Genel Tanımlar](moduller/14-genel-tanimlar.md) | 26 |
| [Diğer Tablolar](moduller/15-diger-tablolar.md) | 81 |
| [İnsan Kaynakları ve Eğitim](moduller/16-insan-kaynaklari-ve-egitim.md) | 58 |
| [Kira, AVM ve Akaryakıt İstasyonu](moduller/17-kira-avm-ve-istasyon.md) | 28 |
| [Üretim, Bakım ve Servis Ek Tabloları](moduller/18-uretim-bakim-ve-servis-ek.md) | 29 |
| [Muhasebe, Vergi ve UFRS Ek Tabloları](moduller/19-muhasebe-vergi-ve-ufrs-ek.md) | 37 |
| [Satış, Stok ve Sistem Ek Tabloları](moduller/20-satis-stok-ve-sistem-ek.md) | 51 |

Her tabloda öne çıkan alanlar bulunur, alanların tamamı değil. Kendi veritabanınızın tam listesini [şema sorgusuyla](dogrulama/README.md) alabilirsiniz.

## Diğer dosyalar

- [Bütün tabloların listesi](https://denizcankelle.github.io/mikro.tablo.rehberi/tablolar.html): her tablo için ayrı sayfa
- [Sürüm ve değişiklikler](DEGISIKLIKLER.md)
- [Hızlı başlangıç: en çok kullanılan tablolar, alan önekleri ve kod listeleri](mikro/tablolar.md)
- [Sürümler ve veritabanları](mikro/surum-farklari.md): ana veritabanı ile firma veritabanı, v15 ile v16 arasındaki anahtar farkı, sistem alanları
- [Hazır raporlar](mikro/raporlar/README.md): yaşlandırma, cari bakiye ve ekstre, stok, açık siparişler, aylık satış, temsilci satışları, hareketsiz stok, çek ve senet, kasa ve banka, mizan, iş emri ilerlemesi, kârlılık, stok devir hızı, satınalma performansı, KDV kontrolü
- Nasıl yapılır? [Mikro cari bakiye sorgusu](https://denizcankelle.github.io/erp.tablo.rehberi/nasil/mikro-cari-bakiye.html), [Mikro satış faturası satırları hangi tabloda?](https://denizcankelle.github.io/erp.tablo.rehberi/nasil/mikro-satis-faturasi-satirlari.html), [Mikro stok miktarı nasıl hesaplanır?](https://denizcankelle.github.io/erp.tablo.rehberi/nasil/mikro-stok-miktari.html)
- [Tablo ilişki şeması](mikro/iliski-semasi.md) ([sitede görün](https://denizcankelle.github.io/erp.tablo.rehberi/sema/mikro.html))
- [Sık yapılan hatalar](mikro/sik-yapilan-hatalar.md): peşin fatura, vade alanı, depo miktarı, iade, KDV sırası
- [Kendi sisteminizle doğrulama](dogrulama/README.md)

Bütün programlarda birden arama ve tablo karşılıkları: [ERP Tablo Rehberi](https://denizcankelle.github.io/erp.tablo.rehberi/)

Claude gibi yapay zekâ araçları tablo ve alan adlarını doğrudan bu rehberden okuyabilir: [yapay zekâ bağlantısı (MCP)](https://github.com/denizcankelle/erp.tablo.rehberi/blob/main/mcp/README.md)

## Okuma notları

- Sonunda `*` olan alanların anlamı, `-` olan tipler açık kaynaklarda doğrulanamadı. Kullanmadan önce kendi veritabanınızda kontrol edin.
- Bütün alan adları en az bir herkese açık kaynakta denetlendi. Alanların yaklaşık üçte biri açık lisanslı projelerde, kalanı lisansı belirtilmemiş herkese açık projelerde görüldü.
- Tipler SQL Server tipidir. 1.500 kadarı herkese açık bir projedeki veri modeliyle karşılaştırıldı; kalanların bir kısmı alanın adından ve benzer alanlardan çıkarıldı. Uzunluk yazılmadı; metin alanlarının uzunluğu sürüme göre değişir.
- Alan adları v16 ve sonrasına göredir. v15'te `Guid` ve `_uid` alanları yerine numara alanları bulunur; [sürüm farklarına](mikro/surum-farklari.md) bakın.
- Alan adlarında büyük ve küçük harf karışıktır (`cha_normal_Iade` gibi). SQL Server'ın olağan kurulumunda bu fark sorun olmaz.
- Örnek sorgular yalnızca okuma yapar.

## Kaynaklar

Tablo ve alan adları şu açık lisanslı projelerle karşılaştırıldı. Açıklamalar bu rehber için Türkçe yazıldı, kaynaklardan metin veya kod alınmadı.

- [Retrosero/mikro_sync](https://github.com/Retrosero/mikro_sync), MIT: cari, stok, hareket, fiyat ve çek/senet alanları (v15)
- [ahmetdeveci3112-crypto/mikro-erp-sql-rehberi](https://github.com/ahmetdeveci3112-crypto/mikro-erp-sql-rehberi), MIT
- [gulmezeren2-byte/erp-report-engine](https://github.com/gulmezeren2-byte/erp-report-engine), MIT
- [trendsenfoni/b4b-server](https://github.com/trendsenfoni/b4b-server), Apache 2.0: sipariş alanları
- [thisisalitek/baharoglu](https://github.com/thisisalitek/baharoglu) ve [mrteksoftwares/baharoglu2026](https://github.com/mrteksoftwares/baharoglu2026), MIT

293 tablonun alan adları ve tipleri [RaporZone](https://mikro.raporzone.com/tablolar/) sitesinde herkese açık yayımlanan Mikro tablo listesinden alındı. Siteden açıklama metni alınmadı; açıklamalar alan adlarından yola çıkılarak bu rehber için yazıldı.

Bu projelerde geçmeyen adların varlığı, herkese açık başka projelerde arandı. Kod anlamları bu projelerdeki kullanımla karşılaştırıldı; doğrulanamayanlar `*` ile işaretlendi. Mikro'nun kendi dokümanı kaynak olarak kullanılmadı.

## Katkı

Eksik veya hatalı bir açıklama görürseniz [düzeltme formunu](https://github.com/denizcankelle/mikro.tablo.rehberi/issues/new?template=aciklama-duzeltme.yml) doldurun ya da Pull Request açın. Gerçek şirket verisi, şifre veya bağlantı bilgisi paylaşmayın; Mikro dokümanından metin kopyalamayın. Modül sayfalarını veya raporları değiştirdikten sonra `python arac/veri_uret.py`, `python arac/en_uret.py`, `python arac/sayfa_uret.py` ve `python arac/denetle.py` komutlarını sırayla çalıştırın; aynı denetim GitHub'da da kendiliğinden yapılır. Değişikliği [DEGISIKLIKLER.md](DEGISIKLIKLER.md) dosyasına yazın.

## Lisans

[Apache 2.0](LICENSE). Bildirimler [NOTICE](NOTICE) dosyasındadır.

Mikro, Mikro Jump ve Mikro Fly, Mikro Yazılım'ın markalarıdır. Bu proje Mikro Yazılım ile bağlantılı değildir.

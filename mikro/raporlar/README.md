# Hazır Raporlar

[← Ana sayfa](../../README.md)

| Rapor | Ne gösterir |
|---|---|
| [Cari yaşlandırma](01-cari-yaslandirma.sql) | Kapanmamış alacağın vadeye göre 30/60/90 gün dağılımı |
| [Cari bakiyeleri](02-cari-bakiyeleri.sql) | Carilerin borç, alacak ve bakiyesi |
| [Stok durumu](03-stok-durumu.sql) | Depo bazında eldeki miktar |
| [Açık satış siparişleri](04-acik-satis-siparisleri.sql) | Teslim edilmemiş müşteri siparişleri ve gecikme |
| [Açık satınalma siparişleri](05-acik-satinalma-siparisleri.sql) | Gelmemiş satıcı siparişleri ve gecikme |
| [Aylık satış](06-aylik-satis.sql) | Ay bazında satış, iade ve net satış |
| [En çok satan ürünler](07-en-cok-satan-urunler.sql) | İadeler düşülmüş miktar ve tutara göre ilk 50 ürün |
| [Hareketsiz stok](08-hareketsiz-stok.sql) | Uzun süredir çıkışı olmayan ürünler |
| [Çek ve senet portföyü](09-cek-senet-portfoyu.sql) | Kapanmamış müşteri çek ve senetleri, vadesi ve bulunduğu yer |
| [Kasa ve banka bakiyeleri](10-kasa-ve-banka-bakiyeleri.sql) | Kasa ve banka hesaplarına giren, çıkan ve kalan tutar |
| [Mizan](11-mizan.sql) | Hesap bazında borç, alacak ve bakiye |
| [En az stok altındakiler](12-en-az-stok-altindakiler.sql) | En az stok düzeyinin altına düşen ürünler ve yoldaki siparişler |
| [Cari ekstre](13-cari-ekstre.sql) | Bir carinin devri, dönem hareketleri ve yürüyen bakiyesi |
| [Temsilci satışları](14-temsilci-satislari.sql) | Satış temsilcisi bazında satış, iade ve müşteri sayısı |
| [Faturalanmamış irsaliyeler](15-faturalanmamis-irsaliyeler.sql) | Faturaya bağlanmamış çıkış ve giriş irsaliyeleri, bekleme süresi |
| [Firma çek ödeme takvimi](16-firma-cek-odeme-takvimi.sql) | Kendi çek ve senetlerimizin ay bazında ödeme tutarı |
| [Son alış ve satış fiyatı](17-son-alis-ve-satis-fiyati.sql) | Son alış fiyatı ile liste satış fiyatının karşılaştırması |
| [İş emri ilerlemesi](18-is-emri-ilerleme.sql) | Aktif iş emirlerinde operasyon bazında planlanan ve tamamlanan miktar |
| [Ürün kârlılığı](19-urun-karliligi.sql) | Ürün bazında net satış, maliyet, kâr ve kâr yüzdesi |
| [Stok devir hızı](20-stok-devir-hizi.sql) | Dönem çıkışının ortalama stoka oranı ve stokta kalma günü |
| [Satınalma performansı](21-satinalma-performansi.sql) | Satıcı bazında zamanında teslim, gecikme ve karşılama oranı |
| [KDV kontrolü](22-kdv-kontrolu.sql) | Bilinen KDV oranlarına uymayan stok satırları |

## Çalıştırmadan önce

- Sorgular **SQL Server (T-SQL)** içindir ve firma veritabanında çalışır, örneğin `MikroDB_V16_FIRMA`. Önce `USE` ile veritabanınızı seçin.
- Tarih ve benzeri değerleri her sorgunun başındaki `DECLARE` satırından değiştirin.
- Sorgular v16 ve sonrası adlarıyla yazıldı. Faturalanmamış irsaliyeler dışındakiler `Guid` alanı kullanmaz, bu yüzden v15'te de aynı alanlara dayanır; ama v15'te denenmedi.
- Firma her mali yıl için ayrı veritabanı kullanıyorsa rapor yalnızca bağlı olduğunuz yılı görür. Önceki yıldan devir, açılış fişiyle gelir.
- Birden çok firma veya şube aynı veritabanındaysa `cha_firmano`, `cha_subeno`, `sth_firmano`, `sth_subeno` gibi alanlarla süzün.
- TL karşılıkları hareketteki kurla (`cha_d_kur`, `sth_har_doviz_kuru`) bulunur. Dövizli carinin bakiyesini kendi dövizinde görmek için tutarı kurla çarpmayın ve `cha_d_cins` alanına göre gruplayın.
- Sorgular yalnızca okuma yapar.
- Sorgular gerçek bir Mikro sisteminde değil, uydurma örnek veriyle DuckDB üzerinde sınandı. Sonucu Mikro'nun kendi cari bakiye, envanter, sipariş ve mizan raporlarıyla karşılaştırmadan kullanmayın.

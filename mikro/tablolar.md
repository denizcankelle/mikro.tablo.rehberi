# En Çok Kullanılan Tablolar ve Kodlar

[← Ana sayfa](../README.md)

## Nereden başlamalı?

| Aradığınız | Tablo |
|---|---|
| Müşteri veya satıcı kartı | [`CARI_HESAPLAR`](../moduller/01-cari-hesaplar.md#cari_hesaplar), adresleri [`CARI_HESAP_ADRESLERI`](../moduller/01-cari-hesaplar.md#cari_hesap_adresleri), yetkilileri [`CARI_HESAP_YETKILILERI`](../moduller/01-cari-hesaplar.md#cari_hesap_yetkilileri) |
| Cari bakiye, ekstre, tahsilat, tediye | [`CARI_HESAP_HAREKETLERI`](../moduller/02-cari-hareketler.md#cari_hesap_hareketleri) |
| Stok kartı | [`STOKLAR`](../moduller/03-stok-kartlari.md#stoklar) |
| Barkod | [`BARKOD_TANIMLARI`](../moduller/03-stok-kartlari.md#barkod_tanimlari) |
| Satış fiyatı | [`STOK_SATIS_FIYAT_LISTELERI`](../moduller/05-fiyat-ve-kosullar.md#stok_satis_fiyat_listeleri), listenin tanımı [`STOK_SATIS_FIYAT_LISTE_TANIMLARI`](../moduller/05-fiyat-ve-kosullar.md#stok_satis_fiyat_liste_tanimlari) |
| Eldeki miktar, irsaliye ve fatura satırı | [`STOK_HAREKETLERI`](../moduller/04-stok-hareketleri-ve-depo.md#stok_hareketleri) |
| Fatura başlığı | [`CARI_HESAP_HAREKETLERI`](../moduller/02-cari-hareketler.md#cari_hesap_hareketleri) (`cha_evrak_tip` 63 satış, 0 alış) |
| Satış ve satınalma siparişi | [`SIPARISLER`](../moduller/06-siparis-ve-teklif.md#siparisler) |
| Teklif | [`VERILEN_TEKLIFLER`](../moduller/06-siparis-ve-teklif.md#verilen_teklifler) |
| Satınalma talebi | [`SATINALMA_TALEPLERI`](../moduller/06-siparis-ve-teklif.md#satinalma_talepleri) |
| Çek ve senet | [`ODEME_EMIRLERI`](../moduller/02-cari-hareketler.md#odeme_emirleri) |
| Kasa ve banka kartı | [`KASALAR`](../moduller/07-kasa-ve-banka.md#kasalar), [`BANKALAR`](../moduller/07-kasa-ve-banka.md#bankalar) |
| Muhasebe fişi, mizan | [`MUHASEBE_FISLERI`](../moduller/08-muhasebe.md#muhasebe_fisleri), hesap planı [`MUHASEBE_HESAP_PLANI`](../moduller/08-muhasebe.md#muhasebe_hesap_plani) |
| Hizmet ve masraf kartı | [`HIZMET_HESAPLARI`](../moduller/10-hizmet-masraf-demirbas.md#hizmet_hesaplari), [`MASRAF_HESAPLARI`](../moduller/10-hizmet-masraf-demirbas.md#masraf_hesaplari) |
| Parti, lot ve seri numarası | [`PARTILOT`](../moduller/03-stok-kartlari.md#partilot), [`STOK_SERINO_TANIMLARI`](../moduller/03-stok-kartlari.md#stok_serino_tanimlari), [`CIHAZ_HAREKETLERI`](../moduller/12-dis-ticaret-ve-servis.md#cihaz_hareketleri) |
| Ürün reçetesi ve iş emri | [`URUN_RECETELERI`](../moduller/09-uretim.md#urun_receteleri), [`ISEMIRLERI`](../moduller/09-uretim.md#isemirleri), [`URETIM_MALZEME_PLANLAMA`](../moduller/09-uretim.md#uretim_malzeme_planlama) |
| Depo | [`DEPOLAR`](../moduller/04-stok-hareketleri-ve-depo.md#depolar), depolar arası sipariş [`DEPOLAR_ARASI_SIPARISLER`](../moduller/04-stok-hareketleri-ve-depo.md#depolar_arasi_siparisler) |
| Sayım | [`SAYIM_SONUCLARI`](../moduller/04-stok-hareketleri-ve-depo.md#sayim_sonuclari) |
| Satış temsilcisi | [`CARI_PERSONEL_TANIMLARI`](../moduller/01-cari-hesaplar.md#cari_personel_tanimlari) (bordro personeli [`PERSONELLER`](../moduller/13-personel.md#personeller)) |
| e-Fatura numarası ve ETTN | [`E_FATURA_DETAYLARI`](../moduller/11-e-belge.md#e_fatura_detaylari) |
| Evrak altı açıklamaları | [`EVRAK_ACIKLAMALARI`](../moduller/06-siparis-ve-teklif.md#evrak_aciklamalari) |
| Program kullanıcısı | [`KULLANICILAR`](../moduller/14-genel-tanimlar.md#kullanicilar) |
| Döviz kuru | [`DOVIZ_KURLARI`](../moduller/14-genel-tanimlar.md#doviz_kurlari), döviz adları [`KUR_ISIMLERI`](../moduller/14-genel-tanimlar.md#kur_isimleri) |

## Alan önekleri

Mikro'da her tablonun alanları kendi önekiyle başlar. Öneki bilmek, sorguda gördüğünüz alanın hangi tablodan geldiğini gösterir.

| Önek | Tablo | Önek | Tablo |
|---|---|---|---|
| `cari_` | `CARI_HESAPLAR` | `sto_` | `STOKLAR` |
| `cari_per_` | `CARI_PERSONEL_TANIMLARI` | `sth_` | `STOK_HAREKETLERI` |
| `adr_` | `CARI_HESAP_ADRESLERI` | `bar_` | `BARKOD_TANIMLARI` |
| `mye_` | `CARI_HESAP_YETKILILERI` | `sfiyat_` | `STOK_SATIS_FIYAT_LISTELERI` |
| `cha_` | `CARI_HESAP_HAREKETLERI` | `sfl_` | `STOK_SATIS_FIYAT_LISTE_TANIMLARI` |
| `sck_` | `ODEME_EMIRLERI` | `dep_` | `DEPOLAR` |
| `odp_` | `ODEME_PLANLARI` | `sip_` | `SIPARISLER` |
| `kas_`, `ban_` | `KASALAR`, `BANKALAR` | `ssip_` | `DEPOLAR_ARASI_SIPARISLER` |
| `fis_`, `muh_` | `MUHASEBE_FISLERI`, `MUHASEBE_HESAP_PLANI` | `tkl_` | `VERILEN_TEKLIFLER` |
| `hiz_`, `his_` | `HIZMET_HESAPLARI`, `MASRAF_HESAPLARI` | `rec_`, `is_` | `URUN_RECETELERI`, `ISEMIRLERI` |

`pro_` öneki hem `PROJELER` hem `PROFORMA_SIPARISLER` tablosunda kullanılır.

## Evrak numarası

Mikro'da sipariş, stok ve cari hareketlerinde ayrı bir başlık tablosu yoktur. Aynı evrakın satırları tip, seri ve sıra ile bir araya gelir.

| Evrak | Birlikte okunacak alanlar |
|---|---|
| Stok evrakı | `sth_tip`, `sth_cins`, `sth_normal_iade`, `sth_evraktip`, `sth_evrakno_seri`, `sth_evrakno_sira` |
| Cari evrakı | `cha_evrak_tip`, `cha_evrakno_seri`, `cha_evrakno_sira` |
| Sipariş | `sip_tip`, `sip_cins`, `sip_evrakno_seri`, `sip_evrakno_sira` |
| Muhasebe fişi | `fis_maliyil`, `fis_tarih`, `fis_tur`, `fis_sira_no` |

`sth_belge_no` ve `cha_belge_no` ise belgenin üzerindeki numaradır.

## Kod listeleri

### `sth_tip`: stok hareketinin yönü

| Kod | Anlamı |
|---|---|
| 0 | Giriş |
| 1 | Çıkış |
| 2 | Depolar arası transfer |

### `sth_cins`: stok hareketinin cinsi

| Kod | Anlamı | Kod | Anlamı |
|---|---|---|---|
| 0 | Toptan | 7 | Üretim |
| 1 | Perakende | 8 | Fason |
| 2 | Dış ticaret | 9 | Değer farkı |
| 3 | Stok virmanı | 10 | Sayım |
| 4 | Fire | 11 | Açılış |
| 5 | Sarf | 12 | İthalat ve ihracat |
| 6 | Transfer | 13 | Hal |

13'ten sonraki kodlar müstahsil, kabzımal ve gider pusulası içindir; numaraları sürüme göre denetleyin.

### `sth_evraktip`: stok evrakının türü

| Kod | Anlamı | Kod | Anlamı |
|---|---|---|---|
| 0 | Depo çıkış fişi | 10 | Antrepodan millileştirme |
| 1 | Çıkış irsaliyesi | 11 | Antrepolar arası transfer |
| 2 | Depo transfer fişi | 12 | Depo giriş fişi |
| 3 | Giriş faturası | 13 | Giriş irsaliyesi |
| 4 | Çıkış faturası | 14 | Fason giriş ve çıkış fişi |
| 5 | İthalat masrafı yansıtma | 15 | Depolar arası satış fişi |
| 6 | Stok virman fişi | 16 | Gider pusulası |
| 7 | Üretim fişi | 17 | Depolar arası nakliye fişi |
| 8 | Enflasyon maliyeti | 18 | Demirbaşa virman |
| 9 | İlave maliyet yedirme | | |

### `sth_normal_iade` ve `cha_normal_Iade`

0 normal, 1 iade. İadenin kimden kime olduğunu yön gösterir:

| Durum | `sth_tip` | `sth_normal_iade` | `sth_evraktip` | `cha_evrak_tip` | `cha_tip` |
|---|---|---|---|---|---|
| Satış faturası | 1 | 0 | 4 | 63 | 0 |
| Alış faturası | 0 | 0 | 3 | 0 | 1 |
| Müşteriden iade (mal girer) | 0 | 1 | 3 | 0 | 1 |
| Satıcıya iade (mal çıkar) | 1 | 1 | 4 | 63 | 0 |

### `cha_tip` ve `cha_tpoz`

- `cha_tip`: 0 borç, 1 alacak.
- `cha_tpoz`: 0 açık (cari hesaba işlenir), 1 kapalı (peşin; kasa, banka gibi bir hesaba işlenir).

### `cha_cari_cins` ve `cha_kasa_hizmet`: hesabın cinsi

| Kod | Anlamı | Kod | Anlamı |
|---|---|---|---|
| 0 | Cari | 7 | Personel |
| 1 | Cari personel (temsilci) | 8 | Demirbaş |
| 2 | Banka | 9 | İthalat dosyası |
| 3 | Hizmet | 10 | Finansal sözleşme |
| 4 | Kasa | 11 | Kredi sözleşmesi |
| 5 | Gider | 12 | Dönemsel hizmet |
| 6 | Muhasebe hesabı | 13 | Kredi kartı |

### `cha_evrak_tip`: cari evrakının türü (sık kullanılanlar)

| Kod | Anlamı | Kod | Anlamı |
|---|---|---|---|
| 0 | Alış faturası | 34 | Gelen havale |
| 1 | Tahsilat makbuzu | 35 | Gönderilen havale |
| 2 | Kasa tahsilat fişi | 36 | Firma senedinin bankadan ödenmesi |
| 3 | Senet giriş bordrosu | 37 | Kasa masraf fişi |
| 4 | Çek giriş bordrosu | 38 | Firma çekinin bankadan ödenmesi |
| 19 | Teminata çek çıkışı | 57 | Cari hesaplar arası virman |
| 29 | Açılış fişi | 58 | Bankalar arası virman |
| 31 | Borç dekontu | 59 | Kur farkı virmanı |
| 32 | Alacak dekontu | 63 | Satış faturası |
| 33 | Genel amaçlı virman | 64 | Tediye makbuzu |
| 65 | Kasa tediye fişi | 110 | Kasalar arası virman |

Liste 130'un üzerinde kod içerir. Kendi verinizde geçenleri şu sorguyla görebilirsiniz:

```sql
SELECT cha_evrak_tip, cha_cinsi, cha_tip, COUNT(*) AS ADET
FROM dbo.CARI_HESAP_HAREKETLERI
GROUP BY cha_evrak_tip, cha_cinsi, cha_tip
ORDER BY ADET DESC;
```

### `cha_cinsi`: cari hareketinin cinsi (sık kullanılanlar)

| Kod | Anlamı | Kod | Anlamı |
|---|---|---|---|
| 0 | Nakit | 11 | Kur farkı faturası |
| 1 | Müşteri çeki | 12 | Fason faturası |
| 2 | Müşteri senedi | 13 | Dış ticaret faturası |
| 3 | Firma çeki | 14 | Demirbaş faturası |
| 4 | Firma senedi | 15 | Değer farkı faturası |
| 5 | Dekont | 16 | Açılış |
| 6 | Toptan fatura | 17 | Müşteri havale sözü |
| 7 | Perakende fatura | 19 | Müşteri kredi kartı |
| 8 | Hizmet faturası | 20 | Firma havale emri |
| 9 | Serbest meslek makbuzu | 22 | Firma kredi kartı |
| 10 | Vade farkı faturası | 27 | Gider pusulası |

### `cha_vade`: vade

Tamsayıdır, tarih tipinde değildir.

| Değer | Anlamı |
|---|---|
| 0 | Peşin; vade hareket tarihidir |
| Eksi sayı | Gün cinsinden vade (`-30` = 30 gün) |
| 19000101 ve üstü | `YYYYMMDD` biçiminde vade tarihi |

`sip_opno` ve `sth_odeme_op` alanlarında artı küçük sayı, [`ODEME_PLANLARI`](../moduller/02-cari-hareketler.md#odeme_planlari) tablosundaki plan numarasıdır.

### `sip_tip`: siparişin yönü

| Kod | Anlamı |
|---|---|
| 0 | Talep: müşteriden alınan sipariş |
| 1 | Temin: satıcıya verilen sipariş |

İnternetteki bazı örneklerde bu iki kod ters yazılmıştır. Bildiğiniz bir müşteri siparişiyle deneyin.

### `sip_cins`: siparişin cinsi

| Kod | Anlamı | Kod | Anlamı |
|---|---|---|---|
| 0 | Normal | 6 | Depolar arası |
| 1 | Konsinye | 7 | Satınalma talebi |
| 2 | Proforma | 8 | Üretim talebi |
| 3 | Dış ticaret | 9 | İş emri |
| 4 | Fason | 10 | Fason talebi |
| 5 | Dahili sarf | | |

### `sck_tip`: çek, senet ve ödeme kaydının türü

| Kod | Anlamı | Kod | Anlamı |
|---|---|---|---|
| 0 | Müşteri çeki | 7 | Firma havale emri |
| 1 | Müşteri senedi | 8 | Firma ödeme emri |
| 2 | Firma çeki | 9 | Firma kredi kartı |
| 3 | Firma senedi | 10 | Müşteri teminat mektubu |
| 4 | Müşteri havale sözü | 11 | Firma teminat mektubu |
| 5 | Müşteri ödeme sözü | 12 | Depozito çeki |
| 6 | Müşteri kredi kartı | 13 | Depozito senedi |

### `sck_sonpoz` ve `cha_sntck_poz`: çek ve senedin pozisyonu

| Kod | Anlamı | Kod | Anlamı |
|---|---|---|---|
| 0 | Portföyde | 6 | Ödenmedi, portföyde |
| 1 | Ciro edildi | 7 | Ödenmedi, iade edildi |
| 2 | Tahsilde | 8 | İcrada |
| 3 | Teminatta | 9 | Kısmen ödendi |
| 4 | İade edildi | 10 | Ödendi |
| 5 | Diğer | | |

### `fis_tur`: muhasebe fişinin türü

0 mahsup, 1 tahsil, 2 tediye, 3 açılış, 4 kapanış.

## Mikro'nun hazır fonksiyonları

Veritabanında programın kendi kurduğu fonksiyonlar vardır. Aşağıdakilerin adı açık kaynak projelerdeki sorgularda geçiyor. Parametreleri sürüme göre değişebildiği için SQL Server Management Studio'da tanımına bakın.

| Fonksiyon | Ne verir |
|---|---|
| `fn_EldekiMiktar` | Stokun bütün depolardaki miktarı |
| `fn_DepodakiMiktar` | Stokun bir depodaki, bir tarihteki miktarı |
| `fn_CariHesapAnaDovizBakiye` | Carinin ana döviz cinsinden bakiyesi |
| `fn_StokSatisFiyati` | Stokun satış fiyatı |
| `fn_SiparisNetTutar` | Sipariş satırının net tutarı |
| `fn_VergiYuzde` | Vergi sıra numarasının oranı |
| `fn_KurBul` | Bir tarihteki döviz kuru |
| `fn_DovizSembolu` | Döviz numarasının sembolü |
| `fn_StokIsmi`, `fn_CarininIsminiBul` | Koddan stok veya hesap adı |

Bu fonksiyonlar her satır için ayrı çalışır. Binlerce satırlık raporda toplamı kendiniz almak çok daha hızlıdır; fonksiyonu sonucu denetlemek için kullanın.

# Satış, Stok ve Sistem Ek Tabloları Modülü

[← Ana sayfa](../README.md) · 51 tablo

Alan adları ve tipleri herkese açık bir tablo listesinden alındı, açıklamalar bu rehber için yazıldı. Çok sayıda numaralı alanı olan tablolarda her dizinin yalnızca ilk alanı gösterilir.
| Tablo | Açıklama | Alan |
|---|---|---|
| [`STOK_KOD_ALTERNATIFLERI`](#stok_kod_alternatifleri) | Stokların alternatif kodları | 5 |
| [`STOK_CARI_KAMPANYA_TANIMLARI`](#stok_cari_kampanya_tanimlari) | Stok ve cari kampanyaları | 7 |
| [`STOK_HAREKET_MALIYET_DETAYLARI`](#stok_hareket_maliyet_detaylari) | Stok hareketlerinin maliyet ayrıntıları | 10 |
| [`STOK_HAREKETLERINE_MALIYET_YANSITMA`](#stok_hareketlerine_maliyet_yansitma) | Stok hareketlerine yansıtılan maliyetler | 10 |
| [`ASORTI_TANIM_KODLARI`](#asorti_tanim_kodlari) | Asorti kodları | 3 |
| [`KONSINYE_HAREKETLERI_OZET`](#konsinye_hareketleri_ozet) | Konsinye hareketlerinin özetleri | 21 |
| [`CIRO_PRIMLERI`](#ciro_primleri) | Ciro primleri | 46 |
| [`PROFORMA_FIYAT_DEGISIKLIKLERI`](#proforma_fiyat_degisiklikleri) | Proformalardaki fiyat değişiklikleri | 26 |
| [`TRANSFER_SIPARISLERI`](#transfer_siparisleri) | Transfer siparişleri | 55 |
| [`TRANSFER_IRSALIYELERI`](#transfer_irsaliyeleri) | Transfer irsaliyeleri | 59 |
| [`CEKI_LISTESI`](#ceki_listesi) | Çeki listesi | 9 |
| [`CARI_DEGERLENDIRME_FORMU`](#cari_degerlendirme_formu) | Cari değerlendirme formları | 8 |
| [`CARI_PERFORMANS_KRITERLERI`](#cari_performans_kriterleri) | Cari performans ölçütleri | 10 |
| [`CARI_EVRAKFORMLARI`](#cari_evrakformlari) | Cariye özel evrak tasarımları | 5 |
| [`SHOP_PROMOSYON_TANIMLARI`](#shop_promosyon_tanimlari) | Mağaza promosyonları | 18 |
| [`SHOP_PROMOSYON_UYGULAMA_TANIMLARI`](#shop_promosyon_uygulama_tanimlari) | Mağaza promosyonlarının uygulanma kuralları | 17 |
| [`PUAN_HEDIYE_CEKI_HAREKETLERI`](#puan_hediye_ceki_hareketleri) | Puan ve hediye çeki hareketleri | 27 |
| [`POS_ODEME_TANIMLARI`](#pos_odeme_tanimlari) | Satış noktası ödeme türleri | 17 |
| [`POS_SOZLESME_TANIMLARI`](#pos_sozlesme_tanimlari) | POS sözleşmeleri | 13 |
| [`OKC_HAREKETLERI`](#okc_hareketleri) | Ödeme kaydedici cihaz (yazar kasa) hareketleri | 8 |
| [`TERAZILER`](#teraziler) | Teraziler | 12 |
| [`GUMRUK_TANIMLARI`](#gumruk_tanimlari) | Gümrükler | 4 |
| [`EDI_TCGB_BELGE_TANIMLARI`](#edi_tcgb_belge_tanimlari) | Gümrük beyannamesi (TCGB) belge tanımları | 3 |
| [`EDI_TCGB_KALEMLERI`](#edi_tcgb_kalemleri) | Gümrük beyannamesi kalemleri | 43 |
| [`EDI_TCGB_OLCU_BIRIMLERI`](#edi_tcgb_olcu_birimleri) | Gümrük beyannamesi ölçü birimleri | 3 |
| [`EDI_MUAFIYET_TANIMLARI`](#edi_muafiyet_tanimlari) | Gümrük muafiyet tanımları | 3 |
| [`EBIRLIK_AMBALAJ_TANIMLARI`](#ebirlik_ambalaj_tanimlari) | İhracatçı birliği (e-Birlik) ambalaj türleri | 3 |
| [`ONAYLI_EVRAKLAR`](#onayli_evraklar) | Onaylanmış evraklar | 35 |
| [`EVRAK_BELGE_RESIMLERI`](#evrak_belge_resimleri) | Evraklara eklenen belge resimleri | 9 |
| [`GRUP_KULLANICILARI`](#grup_kullanicilari) | Kullanıcı gruplarının üyeleri | 3 |
| [`KULLANICI_AKSIYONLARI`](#kullanici_aksiyonlari) | Kullanıcı işlemleri | 21 |
| [`HATIRLATMALAR`](#hatirlatmalar) | Hatırlatmalar | 12 |
| [`KISA_MESAJ_SABLONLARI`](#kisa_mesaj_sablonlari) | Kısa mesaj (SMS) şablonları | 14 |
| [`PROGRAM_LOGLARI`](#program_loglari) | Program log kayıtları | 9 |
| [`MULTIKOD_TANIMLARI`](#multikod_tanimlari) | Çoklu kod tanımları | 7 |
| [`UNITCODE_TANIMLARI`](#unitcode_tanimlari) | Uluslararası birim kodları | 5 |
| [`VERI_AMBARI_PARAMETRELERI`](#veri_ambari_parametreleri) | Veri ambarı parametreleri | 4 |
| [`CARI_GRUPLARI_SATIS_FATURALARI_KUPU`](#cari_gruplari_satis_faturalari_kupu) | Cari gruplarına göre satış faturaları analiz küpü | 29 |
| [`MASRAF_HESAPLARI_ANALIZ_KUPU`](#masraf_hesaplari_analiz_kupu) | Masraf hesapları analiz küpü | 36 |
| [`STOK_ENVANTER_SATIS_DEVIR_HIZI_KUPU`](#stok_envanter_satis_devir_hizi_kupu) | Stok envanteri, satış ve devir hızı analiz küpü | 45 |
| [`STOK_HIZMET_CARI_GRUP_SATIS_ANALIZ_KUPU`](#stok_hizmet_cari_grup_satis_analiz_kupu) | Stok, hizmet ve cari grubuna göre satış analiz küpü | 69 |
| [`STOK_IHTIYAC_ANALIZ_KUPU`](#stok_ihtiyac_analiz_kupu) | Stok ihtiyaç analiz küpü: girecek ve çıkacak miktarlar | 25 |
| [`STOK_MASRAF_CARI_GRUP_ALIS_ANALIZ_KUPU`](#stok_masraf_cari_grup_alis_analiz_kupu) | Stok, masraf ve cari grubuna göre alış analiz küpü | 69 |
| [`STOK_MUSTERI_GRUP_SATIS_KARLILIK_KUPU`](#stok_musteri_grup_satis_karlilik_kupu) | Stok ve müşteri grubuna göre satış kârlılığı analiz küpü | 65 |
| [`ETIKET`](#etiket) | Etiketi basılacak stokların listesi | 6 |
| [`ETIKETBAS`](#etiketbas) | Etiket basım evrakları | 17 |
| [`ILISKILER`](#iliskiler) | Cari hesaplarla yapılan görüşme ve ilişki kayıtları | 15 |
| [`PCARIHAR`](#pcarihar) | Kasadan (POS) aktarılan satış fişleri | 67 |
| [`POS_ONLINE_TRANSFER_LOGLARI`](#pos_online_transfer_loglari) | Kasalara yapılan çevrimiçi aktarımların kaydı | 6 |
| [`POZISYON_BAYRAKLARI`](#pozisyon_bayraklari) | Stokun satış, sipariş ve mal kabul durumunu belirleyen bayraklar | 26 |
| [`SHOP_PROMOSYON_SORGULARI`](#shop_promosyon_sorgulari) | Mağaza promosyonlarında kullanılan sorgular | 6 |

## STOK_KOD_ALTERNATIFLERI

Stokların alternatif kodları

**Birincil anahtar:** `sak_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `sak_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `sak_altgrupno` | smallint |  | Alternatif kod grubunun numarası |
| `sak_altalanno` | smallint |  | Alternatif kod alanının numarası |
| `sak_altkodu` | nvarchar |  | Alternatif kod |
| `sak_altaciklama` | nvarchar |  | Alternatif açıklama |

## STOK_CARI_KAMPANYA_TANIMLARI

Stok ve cari kampanyaları

**Birincil anahtar:** `kampanya_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `kampanya_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `kampanya_stok_kod` | nvarchar |  | Stok kodu |
| `kampanya_cari_kod` | nvarchar |  | Cari kodu |
| `kampanya_aciklama` | nvarchar |  | Açıklama |
| `kampanya_ilave_vade` | int |  | İlave vade günü |
| `kampanya_ilave_iskonto` | float |  | İlave iskonto |
| `kampanya_iskonto_no` | tinyint |  | İskonto numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `kampanya_stok_kod` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | `sto_kod = kampanya_stok_kod` |
| `kampanya_cari_kod` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | `cari_kod = kampanya_cari_kod` |

## STOK_HAREKET_MALIYET_DETAYLARI

Stok hareketlerinin maliyet ayrıntıları

**Birincil anahtar:** `shd_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `shd_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `shd_tipi` | tinyint |  | Tip |
| `shd_hesap_kodu` | nvarchar |  | Hesap kodu |
| `shd_srm_merkezi` | nvarchar |  | Sorumluluk merkezi |
| `shd_yuklenen_maliyet_ana` | float |  | Yüklenen maliyet, ana döviz |
| `shd_yuklenen_maliyet_alt` | float |  | Yüklenen maliyet, alternatif döviz |
| `shd_yuklenen_maliyet_orj` | float |  | Yüklenen maliyet, orijinal döviz |
| `shd_stok_hareket_uid` | uniqueidentifier |  | Stok hareketinin anahtarı |
| `shd_tuketim_stok_giris_recno` | int |  | Tüketilen stokun giriş kaydı |
| `shd_tuketim_stok_miktari` | float |  | Tüketilen stok miktarı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `shd_hesap_kodu` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | `muh_hesap_kod = shd_hesap_kodu` |
| `shd_srm_merkezi` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | `som_kod = shd_srm_merkezi` |
| `shd_stok_hareket_uid` | [`STOK_HAREKETLERI`](04-stok-hareketleri-ve-depo.md#stok_hareketleri) | `sth_Guid = shd_stok_hareket_uid` |

## STOK_HAREKETLERINE_MALIYET_YANSITMA

Stok hareketlerine yansıtılan maliyetler

**Birincil anahtar:** `shmy_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `shmy_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `shmy_tarihi` | datetime |  | Tarih |
| `shmy_evrakno_seri` | nvarchar |  | Evrak serisi |
| `shmy_evrakno_sira` | int |  | Evrak sıra numarası |
| `shmy_satirno` | int |  | Satır numarası |
| `shmy_har_uid` | uniqueidentifier |  | Bağlı hareketin anahtarı |
| `shmy_ilave_maliyet_ana` | float |  | İlave maliyet, ana döviz |
| `shmy_ilave_maliyet_alt` | float |  | İlave maliyet, alternatif döviz |
| `shmy_ilave_maliyet_orj` | float |  | İlave maliyet, orijinal döviz |
| `shmy_aciklama` | nvarchar |  | Açıklama |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `shmy_har_uid` | [`STOK_HAREKETLERI`](04-stok-hareketleri-ve-depo.md#stok_hareketleri) | `sth_Guid = shmy_har_uid` |

## ASORTI_TANIM_KODLARI

Asorti kodları

**Birincil anahtar:** `AsortiTan_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AsortiTan_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `AsortiTan_Kodu` | nvarchar |  | Kod |
| `AsortiTan_Aciklama` | nvarchar |  | Açıklama |

## KONSINYE_HAREKETLERI_OZET

Konsinye hareketlerinin özetleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `kho_firmano` | int |  | Firma numarası |
| `kho_subeno` | int |  | Şube numarası |
| `kho_StokKodu` | nvarchar |  | Stok kodu |
| `kho_SrmMerkezi` | nvarchar |  | Sorumluluk merkezi kodu |
| `kho_ProjeKodu` | nvarchar |  | Proje kodu |
| `kho_Depo` | int |  | Depo numarası |
| `kho_MaliYil` | int |  | Mali yıl |
| `kho_Donem` | tinyint |  | Dönem |
| `kho_HareketCins` | tinyint |  | Hareketin cinsi |
| `kho_GirisNormal` | float |  | Normal giriş miktarı |
| `kho_GirisIade` | float |  | İade giriş miktarı |
| `kho_CikisNormal` | float |  | Normal çıkış miktarı |
| `kho_CikisIade` | float |  | İade çıkış miktarı |
| `kho_FaturalananGirisNormal` | float |  | Faturalanan normal giriş miktarı |
| `kho_FaturalananGirisIade` | float |  | Faturalanan iade giriş miktarı |
| `kho_FaturalananCikisNormal` | float |  | Faturalanan normal çıkış miktarı |
| `kho_FaturalananCikisIade` | float |  | Faturalanan iade çıkış miktarı |
| `kho_IslemGorenGirisNormal` | float |  | İşlem gören normal giriş miktarı |
| `kho_IslemGorenGirisIade` | float |  | İşlem gören iade giriş miktarı |
| `kho_IslemGorenCikisNormal` | float |  | İşlem gören normal çıkış miktarı |
| `kho_IslemGorenCikisIade` | float |  | İşlem gören iade çıkış miktarı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `kho_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = kho_firmano` |
| `kho_StokKodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | `sto_kod = kho_StokKodu` |
| `kho_SrmMerkezi` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | `som_kod = kho_SrmMerkezi` |
| `kho_ProjeKodu` | [`PROJELER`](08-muhasebe.md#projeler) | `pro_kodu = kho_ProjeKodu` |
| `kho_Depo` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | `dep_no = kho_Depo` |

## CIRO_PRIMLERI

Ciro primleri

**Birincil anahtar:** `cpr_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `cpr_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `cpr_firmano` | int |  | Firma numarası |
| `cpr_subeno` | int |  | Şube numarası |
| `cpr_baglicarikod` | nvarchar |  | Bağlı cari kodu |
| `cpr_numarasi` | int |  | Numara |
| `cpr_carisozlesmekodu` | nvarchar |  | Cari sözleşme kodu |
| `cpr_satirno` | int |  | Satır numarası |
| `cpr_tarihi` | datetime |  | Tarih |
| `cpr_aciklama` | nvarchar |  | Açıklama |
| `cpr_uygulamasekli` | tinyint |  | Uygulama şekli |
| `cpr_iadelergozardi` | tinyint |  | İadeler göz ardı edilsin mi |
| `cpr_hesapsekli` | tinyint |  | Hesaplama şekli |
| `cpr_stokindex` | tinyint |  | Birinci ölçütün türü |
| `cpr_stokbaglantikodu` | nvarchar |  | Birinci ölçütün kodu |
| `cpr_stokindex2` | tinyint |  | 2. ölçütün türü |
| `cpr_stokindex3` | tinyint |  | 3. ölçütün türü |
| `cpr_stokindex4` | tinyint |  | 4. ölçütün türü |
| `cpr_stokindex5` | tinyint |  | 5. ölçütün türü |
| `cpr_stokbaglantikodu2` | nvarchar |  | 2. ölçütün kodu |
| `cpr_stokbaglantikodu3` | nvarchar |  | 3. ölçütün kodu |
| `cpr_stokbaglantikodu4` | nvarchar |  | 4. ölçütün kodu |
| `cpr_stokbaglantikodu5` | nvarchar |  | 5. ölçütün kodu |
| `cpr_srmmrkkodu` | nvarchar |  | Sorumluluk merkezi kodu |
| `cpr_stoksrmmrkkodu` | nvarchar |  | Stok sorumluluk merkezi kodu |
| `cpr_hizmetkodu` | nvarchar |  | Hizmet kodu |
| `cpr_baslangictarihi` | datetime |  | Başlangıç tarihi |
| `cpr_bitistarihi` | datetime |  | Bitiş tarihi |
| `cpr_primeesasdeger1` | float |  | 1. basamakta prime esas değer |
| `cpr_primeesasdeger2` | float |  | 2. basamakta prime esas değer |
| `cpr_primeesasdeger3` | float |  | 3. basamakta prime esas değer |
| `cpr_primeesasdeger4` | float |  | 4. basamakta prime esas değer |
| `cpr_primeesasdeger5` | float |  | 5. basamakta prime esas değer |
| `cpr_primorani1` | float |  | 1. basamağın prim oranı |
| `cpr_primorani2` | float |  | 2. basamağın prim oranı |
| `cpr_primorani3` | float |  | 3. basamağın prim oranı |
| `cpr_primorani4` | float |  | 4. basamağın prim oranı |
| `cpr_primorani5` | float |  | 5. basamağın prim oranı |
| `cpr_faturaseri` | nvarchar |  | Fatura serisi |
| `cpr_faturasira` | int |  | Fatura sıra numarası |
| `cpr_odemeplani` | int |  | Ödeme planı numarası |
| `cpr_altcaridegerlendir` | bit |  | Alt cari hesaplar değerlendirilsin mi |
| `cpr_fiyatfarkidegerlendirme` | bit |  | Fiyat farkları değerlendirilsin mi |
| `cpr_ciroprimfaturatipi` | tinyint |  | Ciro prim fatura tipi |
| `cpr_primevergidahil` | bit |  | Prim tabanına vergi dahilse 1 |
| `cpr_depono` | int |  | Depo numarası |
| `cpr_irseliyedegerlendir` | bit |  | İrsaliyeler değerlendirilsin mi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `cpr_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = cpr_firmano` |
| `cpr_baglicarikod` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | `cari_kod = cpr_baglicarikod` |
| `cpr_carisozlesmekodu` | [`CARI_HESAP_SOZLESMELERI`](01-cari-hesaplar.md#cari_hesap_sozlesmeleri) | `csoz_sozlesmekodu = cpr_carisozlesmekodu` |
| `cpr_srmmrkkodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | `som_kod = cpr_srmmrkkodu` |
| `cpr_hizmetkodu` | [`HIZMET_HESAPLARI`](10-hizmet-masraf-demirbas.md#hizmet_hesaplari) | `hiz_kod = cpr_hizmetkodu` |
| `cpr_odemeplani` | [`ODEME_PLANLARI`](02-cari-hareketler.md#odeme_planlari) | `odp_no = cpr_odemeplani` |
| `cpr_depono` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | `dep_no = cpr_depono` |

## PROFORMA_FIYAT_DEGISIKLIKLERI

Proformalardaki fiyat değişiklikleri

**Birincil anahtar:** `prfd_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `prfd_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `prfd_evrak_satir_no` | int |  | Satır numarası |
| `prfd_evrak_seri_no` | nvarchar |  | Evrak serisi |
| `prfd_evrak_sira_no` | int |  | Evrak sıra numarası |
| `prfd_evrak_tarih` | datetime |  | Evrak tarihi |
| `prfd_belge_no` | nvarchar |  | Belge numarası |
| `prfd_belge_tarih` | datetime |  | Belge tarihi |
| `prfd_stok_kod` | nvarchar |  | Stok kodu |
| `prfd_tarih` | datetime |  | Tarih |
| `prfd_saat` | tinyint |  | Saat |
| `prfd_fiyat_deg_neden` | tinyint |  | Fiyat değişikliği nedeni |
| `prfd_fiyat_no` | int |  | Fiyat listesinin sıra numarası |
| `prfd_eskifiy_tutar` | float |  | Önceki fiyat |
| `prfd_eskifiy_doviz` | tinyint |  | Önceki fiyatın döviz cinsi |
| `prfd_eskifiy_iskonto` | nvarchar |  | Eski fiyat iskontosu |
| `prfd_eskifiy_opno` | int |  | Önceki fiyatın ödeme planı |
| `prfd_yenifiy_tutar` | float |  | Yeni fiyat |
| `prfd_yenifiy_doviz` | tinyint |  | Yeni fiyatın döviz cinsi |
| `prfd_yenifiy_iskonto` | nvarchar |  | Yeni fiyat iskontosu |
| `prfd_eski_karorani` | float |  | Önceki kâr oranı |
| `prfd_yeni_karorani` | float |  | Yeni kâr oranı |
| `prfd_depo_no` | int |  | Depo numarası |
| `prfd_kapat_fl` | bit |  | Kapatıldıysa 1 |
| `prfd_oncekifiy_tutar` | float |  | Bir önceki fiyat |
| `prfd_oncekifiy_doviz` | tinyint |  | Bir önceki fiyatın dövizi |
| `prfd_kapatmanedenkod` | nvarchar |  | Kapatma nedeninin kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `prfd_stok_kod` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | `sto_kod = prfd_stok_kod` |
| `prfd_depo_no` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | `dep_no = prfd_depo_no` |
| `prfd_kapatmanedenkod` | [`KAPAMA_NEDENLERI_TANIMLARI`](15-diger-tablolar.md#kapama_nedenleri_tanimlari) | `Kpm_kod = prfd_kapatmanedenkod` |

## TRANSFER_SIPARISLERI

Transfer siparişleri

**Birincil anahtar:** `transsip_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `transsip_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `transsip_firmano` | int |  | Firma numarası |
| `transsip_subeno` | int |  | Şube numarası |
| `transsip_tarih` | datetime |  | Tarih |
| `transsip_teslim_tarih` | datetime |  | Teslim tarihi |
| `transsip_evrakno_seri` | nvarchar |  | Evrak serisi |
| `transsip_evrakno_sira` | int |  | Evrak sıra numarası |
| `transsip_satirno` | int |  | Satır numarası |
| `transsip_belgeno` | nvarchar |  | Belge numarası |
| `transsip_belge_tarih` | datetime |  | Belge tarihi |
| `transsip_talepcarikodu` | nvarchar |  | Talep eden carinin kodu |
| `transsip_talepcariadresno` | int |  | Talep eden carinin adres numarası |
| `transsip_temincarikodu` | nvarchar |  | Temin eden carinin kodu |
| `transsip_temincariadresno` | int |  | Temin eden carinin adres numarası |
| `transsip_plasiyer_kodu` | nvarchar |  | Satış temsilcisinin kodu |
| `transsip_stok_kod` | nvarchar |  | Stok kodu |
| `transsip_b_fiyat` | float |  | Birim fiyat |
| `transsip_miktar` | float |  | Miktar |
| `transsip_birim_pntr` | tinyint |  | Birim sırası |
| `transsip_teslim_miktar` | float |  | Teslim edilen miktar |
| `transsip_tutar` | float |  | Tutar |
| `transsip_iskonto_1` | float |  | 1. iskonto tutarı |
| `transsip_iskonto_2` | float |  | 2. iskonto tutarı |
| `transsip_iskonto_3` | float |  | 3. iskonto tutarı |
| `transsip_iskonto_4` | float |  | 4. iskonto tutarı |
| `transsip_iskonto_5` | float |  | 5. iskonto tutarı |
| `transsip_iskonto_6` | float |  | 6. iskonto tutarı |
| `transsip_masraf_1` | float |  | 1. masraf tutarı |
| `transsip_masraf_2` | float |  | 2. masraf tutarı |
| `transsip_masraf_3` | float |  | 3. masraf tutarı |
| `transsip_masraf_4` | float |  | 4. masraf tutarı |
| `transsip_vergi_pntr` | tinyint |  | Verginin sıra numarası |
| `transsip_vergi` | float |  | KDV tutarı |
| `transsip_opno` | int |  | Ödeme planı numarası |
| `transsip_aciklama` | nvarchar |  | Açıklama |
| `transsip_OnaylayanKulNo` | smallint |  | Onaylayan kullanıcının numarası |
| `transsip_vergisiz_fl` | bit |  | Vergi hesaplanmayan satırda 1 |
| `transsip_kapat_fl` | bit |  | Kapatıldıysa 1 |
| `transsip_cari_sormerk` | nvarchar |  | Cari tarafının sorumluluk merkezi |
| `transsip_stok_sormerk` | nvarchar |  | Stok tarafının sorumluluk merkezi |
| `transsip_doviz_cinsi` | tinyint |  | Döviz cinsi |
| `transsip_doviz_kuru` | float |  | Döviz kuru |
| `transsip_alt_doviz_kuru` | float |  | Alternatif döviz kuru |
| `transsip_teslimturu` | nvarchar |  | Teslim türü kodu |
| `transsip_cagrilabilir_fl` | bit |  | Başka evraktan çağrılabiliyorsa 1 |
| `transsip_aciklama2` | nvarchar |  | İkinci açıklama |
| `transsip_kar_orani` | float |  | Kâr oranı |
| `transsip_durumu` | tinyint |  | Durum |
| `transsip_parti_kodu` | nvarchar |  | Parti kodu |
| `transsip_lot_no` | int |  | Lot numarası |
| `transsip_projekodu` | nvarchar |  | Proje kodu |
| `transsip_fiyat_liste_no` | int |  | Fiyatın alındığı listenin sıra numarası |
| `transsip_otvtutari` | float |  | ÖTV tutarı |
| `transsip_paket_kodu` | nvarchar |  | Paket kodu |
| `transsip_kapatmanedenkod` | nvarchar |  | Kapatma nedeninin kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `transsip_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = transsip_firmano` |
| `transsip_talepcarikodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | `cari_kod = transsip_talepcarikodu` |
| `transsip_temincarikodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | `cari_kod = transsip_temincarikodu` |
| `transsip_plasiyer_kodu` | [`CARI_PERSONEL_TANIMLARI`](01-cari-hesaplar.md#cari_personel_tanimlari) | `cari_per_kod = transsip_plasiyer_kodu` |
| `transsip_stok_kod` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | `sto_kod = transsip_stok_kod` |
| `transsip_opno` | [`ODEME_PLANLARI`](02-cari-hareketler.md#odeme_planlari) | `odp_no = transsip_opno` |
| `transsip_OnaylayanKulNo` | [`KULLANICILAR`](14-genel-tanimlar.md#kullanicilar) | `User_no = transsip_OnaylayanKulNo` |
| `transsip_cari_sormerk` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | `som_kod = transsip_cari_sormerk` |
| `transsip_stok_sormerk` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | `som_kod = transsip_stok_sormerk` |
| `transsip_teslimturu` | [`TESLIM_TURLERI`](06-siparis-ve-teklif.md#teslim_turleri) | `tslt_kod = transsip_teslimturu` |
| `transsip_parti_kodu` | [`PARTILOT`](03-stok-kartlari.md#partilot) | `pl_partikodu = transsip_parti_kodu` |
| `transsip_projekodu` | [`PROJELER`](08-muhasebe.md#projeler) | `pro_kodu = transsip_projekodu` |
| `transsip_fiyat_liste_no` | [`STOK_SATIS_FIYAT_LISTE_TANIMLARI`](05-fiyat-ve-kosullar.md#stok_satis_fiyat_liste_tanimlari) | `sfl_sirano = transsip_fiyat_liste_no` |
| `transsip_kapatmanedenkod` | [`KAPAMA_NEDENLERI_TANIMLARI`](15-diger-tablolar.md#kapama_nedenleri_tanimlari) | `Kpm_kod = transsip_kapatmanedenkod` |

## TRANSFER_IRSALIYELERI

Transfer irsaliyeleri

**Birincil anahtar:** `transirs_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `transirs_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `transirs_firmano` | int |  | Firma numarası |
| `transirs_subeno` | int |  | Şube numarası |
| `transirs_tarih` | datetime |  | Tarih |
| `transirs_evrakno_seri` | nvarchar |  | Evrak serisi |
| `transirs_evrakno_sira` | int |  | Evrak sıra numarası |
| `transirs_satirno` | int |  | Satır numarası |
| `transirs_belge_no` | nvarchar |  | Belge numarası |
| `transirs_belge_tarih` | datetime |  | Belge tarihi |
| `transirs_talepcarikodu` | nvarchar |  | Talep eden carinin kodu |
| `transirs_talepcarigrupno` | tinyint |  | Talep eden carinin döviz grubu |
| `transirs_talepcariadresno` | int |  | Talep eden carinin adres numarası |
| `transirs_temincarikodu` | nvarchar |  | Temin eden carinin kodu |
| `transirs_temincarigrupno` | tinyint |  | Temin eden carinin döviz grubu |
| `transirs_temincariadresno` | int |  | Temin eden carinin adres numarası |
| `transirs_plasiyer_kodu` | nvarchar |  | Satış temsilcisinin kodu |
| `transirs_stok_kod` | nvarchar |  | Stok kodu |
| `transirs_paket_kodu` | nvarchar |  | Paket kodu |
| `transirs_har_doviz_cinsi` | tinyint |  | Hareketin döviz cinsi |
| `transirs_har_doviz_kuru` | float |  | Hareket dövizinin kuru |
| `transirs_alt_doviz_kuru` | float |  | Alternatif döviz kuru |
| `transirs_stok_doviz_cinsi` | tinyint |  | Stokun döviz cinsi |
| `transirs_stok_doviz_kuru` | float |  | Stok dövizinin kuru |
| `transirs_miktar` | float |  | Miktar |
| `transirs_miktar2` | float |  | İkinci miktar |
| `transirs_birim_pntr` | tinyint |  | Birim sırası |
| `transirs_birimfiyati` | float |  | Birim fiyat |
| `transirs_tutar` | float |  | Tutar |
| `transirs_iskonto1` | float |  | 1. iskonto tutarı |
| `transirs_iskonto2` | float |  | 2. iskonto tutarı |
| `transirs_iskonto3` | float |  | 3. iskonto tutarı |
| `transirs_iskonto4` | float |  | 4. iskonto tutarı |
| `transirs_iskonto5` | float |  | 5. iskonto tutarı |
| `transirs_iskonto6` | float |  | 6. iskonto tutarı |
| `transirs_masraf1` | float |  | 1. masraf tutarı |
| `transirs_masraf2` | float |  | 2. masraf tutarı |
| `transirs_masraf3` | float |  | 3. masraf tutarı |
| `transirs_masraf4` | float |  | 4. masraf tutarı |
| `transirs_vergi_pntr` | tinyint |  | Verginin sıra numarası |
| `transirs_vergi` | float |  | KDV tutarı |
| `transirs_netagirlik` | float |  | Net ağırlık |
| `transirs_odeme_op` | int |  | Ödeme planı numarası |
| `transirs_aciklama` | nvarchar |  | Açıklama |
| `transirs_sip_uid` | uniqueidentifier |  | Bağlı sipariş satırının anahtarı |
| `transirs_malkbl_sevk_tarihi` | datetime |  | Mal kabul veya sevk tarihi |
| `transirs_cari_srm_merkezi` | nvarchar |  | Cari sorumluluk merkezi |
| `transirs_stok_srm_merkezi` | nvarchar |  | Stok sorumluluk merkezi |
| `transirs_vergisiz_fl` | bit |  | Vergi hesaplanmayan satırda 1 |
| `transirs_maliyet_ana` | float |  | Ana döviz cinsinden maliyet |
| `transirs_maliyet_alternatif` | float |  | Maliyet, alternatif döviz |
| `transirs_maliyet_orjinal` | float |  | Maliyet, orijinal döviz |
| `transirs_parti_kodu` | nvarchar |  | Parti kodu |
| `transirs_lot_no` | int |  | Lot numarası |
| `transirs_proje_kodu` | nvarchar |  | Proje kodu |
| `transirs_otvtutari` | float |  | ÖTV tutarı |
| `transirs_brutagirlik` | float |  | Brüt ağırlık |
| `transirs_fiyat_liste_no` | int |  | Fiyatın alındığı listenin sıra numarası |
| `transirs_talepkomfat_uid` | uniqueidentifier |  | Talep edenin komisyon faturasının anahtarı |
| `transirs_teminkomfat_uid` | uniqueidentifier |  | Temin edenin komisyon faturasının anahtarı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `transirs_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = transirs_firmano` |
| `transirs_talepcarikodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | `cari_kod = transirs_talepcarikodu` |
| `transirs_temincarikodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | `cari_kod = transirs_temincarikodu` |
| `transirs_plasiyer_kodu` | [`CARI_PERSONEL_TANIMLARI`](01-cari-hesaplar.md#cari_personel_tanimlari) | `cari_per_kod = transirs_plasiyer_kodu` |
| `transirs_stok_kod` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | `sto_kod = transirs_stok_kod` |
| `transirs_odeme_op` | [`ODEME_PLANLARI`](02-cari-hareketler.md#odeme_planlari) | `odp_no = transirs_odeme_op` |
| `transirs_sip_uid` | [`SIPARISLER`](06-siparis-ve-teklif.md#siparisler) | `sip_Guid = transirs_sip_uid` |
| `transirs_cari_srm_merkezi` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | `som_kod = transirs_cari_srm_merkezi` |
| `transirs_stok_srm_merkezi` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | `som_kod = transirs_stok_srm_merkezi` |
| `transirs_parti_kodu` | [`PARTILOT`](03-stok-kartlari.md#partilot) | `pl_partikodu = transirs_parti_kodu` |
| `transirs_proje_kodu` | [`PROJELER`](08-muhasebe.md#projeler) | `pro_kodu = transirs_proje_kodu` |
| `transirs_fiyat_liste_no` | [`STOK_SATIS_FIYAT_LISTE_TANIMLARI`](05-fiyat-ve-kosullar.md#stok_satis_fiyat_liste_tanimlari) | `sfl_sirano = transirs_fiyat_liste_no` |

## CEKI_LISTESI

Çeki listesi

**Birincil anahtar:** `Ckl_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Ckl_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `Ckl_EvrakTip` | tinyint |  | Evrak tipi |
| `Ckl_EvrakSeri` | nvarchar |  | Evrak serisi |
| `Ckl_EvrakSira` | int |  | Evrak sıra numarası |
| `Ckl_StokKodu` | nvarchar |  | Stok kodu |
| `Ckl_BedenPntr` | tinyint |  | Beden sırası |
| `Ckl_Miktari` | float |  | Miktar |
| `Ckl_AnaAmbalajNo` | smallint |  | Ana ambalaj numarası |
| `Ckl_AltAmbalajNo` | smallint |  | Alt ambalaj numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Ckl_StokKodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | `sto_kod = Ckl_StokKodu` |

## CARI_DEGERLENDIRME_FORMU

Cari değerlendirme formları

**Birincil anahtar:** `cdf_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `cdf_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `cdf_form_kodu` | nvarchar |  | Form kodu |
| `cdf_cari_kodu` | nvarchar |  | Cari kodu |
| `cdf_satirno` | int |  | Satır numarası |
| `cdf_tarih` | datetime |  | Tarih |
| `cdf_kriter_kodu` | nvarchar |  | Kriter kodu |
| `cdf_puan` | float |  | Puan |
| `cdf_sozelpuan` | tinyint |  | Sözel puan |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `cdf_cari_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | `cari_kod = cdf_cari_kodu` |
| `cdf_kriter_kodu` | [`CARI_PERFORMANS_KRITERLERI`](#cari_performans_kriterleri) | `cpk_kodu = cdf_kriter_kodu` |

## CARI_PERFORMANS_KRITERLERI

Cari performans ölçütleri

**Birincil anahtar:** `cpk_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `cpk_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `cpk_kodu` | nvarchar |  | Kod |
| `cpk_adi` | nvarchar |  | Ad |
| `cpk_aciklama1` | nvarchar |  | 1. açıklama |
| `cpk_aciklama2` | nvarchar |  | 2. açıklama |
| `cpk_aktif` | tinyint |  | Aktif |
| `cpk_maxpuan` | float |  | Azami puan |
| `cpk_toplamdakipayi` | float |  | Toplam puandaki payı |
| `cpk_sozelpuanlar` | nvarchar |  | Sözel puan seçenekleri |
| `cpk_otoveritipi` | tinyint |  | Otomatik alınan veri tipi |

## CARI_EVRAKFORMLARI

Cariye özel evrak tasarımları

**Birincil anahtar:** `cf_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `cf_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `cf_formtipi` | tinyint |  | Form tipi |
| `cf_carikodu` | nvarchar |  | Cari kodu |
| `cf_yenitipformadi` | nvarchar |  | Yeni tip formun adı |
| `cf_eskitipformadi` | nvarchar |  | Eski tip formun adı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `cf_carikodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | `cari_kod = cf_carikodu` |

## SHOP_PROMOSYON_TANIMLARI

Mağaza promosyonları

**Birincil anahtar:** `sp_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `sp_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `sp_kodu` | nvarchar |  | Kod |
| `sp_ismi` | nvarchar |  | Ad |
| `sp_promosyon_evraktipi` | tinyint |  | Promosyonun geçerli olduğu evrak tipi |
| `sp_pos_tipleri` | tinyint |  | POS tipleri |
| `sp_aktif` | bit |  | Aktif |
| `sp_matrah_grubu` | smallint |  | Matrah grubu |
| `sp_baslangic_zamani` | datetime |  | Başlangıç zamanı |
| `sp_bitis_zamani` | datetime |  | Bitiş zamanı |
| `sp_gun_ici_baslangic_saati` | datetime |  | Gün içinde başlangıç saati |
| `sp_gun_ici_bitis_saati` | datetime |  | Gün içinde bitiş saati |
| `sp_uygulama_gunleri` | tinyint |  | Uygulama günleri |
| `sp_depo_kisit_tipi` | tinyint |  | Depo kısıt tipi |
| `sp_depo_listesi` | nvarchar |  | Depo listesi |
| `sp_uygulama_zorunlu` | bit |  | Uygulanması zorunluysa 1 |
| `sp_maksimum_iterasyon` | int |  | En fazla tekrar sayısı |
| `sp_Kazanma_Kriteri` | nvarchar |  | Kazanma kriteri |
| `sp_Uygulama_Sekli` | nvarchar |  | Uygulama şekli |

## SHOP_PROMOSYON_UYGULAMA_TANIMLARI

Mağaza promosyonlarının uygulanma kuralları

**Birincil anahtar:** `pru_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `pru_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `pru_Promosyon` | nvarchar |  | Promosyon kodu |
| `pru_Kod` | nvarchar |  | Kod |
| `pru_Aciklama` | nvarchar |  | Açıklama |
| `pru_UygulamaKodu` | int |  | Uygulama kodu |
| `pru_Urunler` | nvarchar |  | Uygulanacak ürünler |
| `pru_Miktar` | nvarchar |  | Miktar |
| `pru_Deger` | nvarchar |  | Değer |
| `pru_MiktarDbl` | float |  | Miktar değeri |
| `pru_DegerDbl` | float |  | Uygulanacak değer |
| `pru_Ozellikler` | tinyint |  | Özellikler |
| `pru_iskonto_dagitim_sekli` | tinyint |  | İskonto dağıtım şekli |
| `pru_yuvarlama_tipi` | tinyint |  | Yuvarlama tipi |
| `pru_yuvarlama_miktar` | float |  | Yuvarlama miktarı |
| `pru_eksikse_mesaj` | nvarchar |  | Koşul eksikse gösterilecek mesaj |
| `pru_kasa_mesaji` | nvarchar |  | Kasada gösterilecek mesaj |
| `pru_ekbilgi` | nvarchar |  | Ek bilgi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `pru_Promosyon` | [`SHOP_PROMOSYON_TANIMLARI`](#shop_promosyon_tanimlari) | `sp_kodu = pru_Promosyon` |

## PUAN_HEDIYE_CEKI_HAREKETLERI

Puan ve hediye çeki hareketleri

**Birincil anahtar:** `phc_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `phc_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `phc_firmano` | int |  | Firma numarası |
| `phc_subeno` | int |  | Şube numarası |
| `phc_EvrTip` | tinyint |  | Evrak tipi |
| `phc_evrakno_seri` | nvarchar |  | Evrak serisi |
| `phc_evrakno_sira` | int |  | Evrak sıra numarası |
| `phc_satir_no` | int |  | Satır numarası |
| `phc_puanhcek_tipi` | tinyint |  | Puan veya hediye çeki tipi |
| `phc_puanhcek_kodu` | nvarchar |  | Puan veya hediye çeki kodu |
| `phc_hcek_seri_no` | nvarchar |  | Hediye çeki seri numarası |
| `phc_cari_kodu` | nvarchar |  | Cari kodu |
| `phc_tarih` | datetime |  | Tarih |
| `phc_DepoNo` | int |  | Depo numarası |
| `phc_hareket_tipi` | tinyint |  | Hareket tipi |
| `phc_ilk_kullanim_tarih` | datetime |  | İlk kullanım tarihi |
| `phc_son_kullanim_tarih` | datetime |  | Son kullanım tarihi |
| `phc_miktari` | float |  | Miktar |
| `phc_tutari` | float |  | Tutar |
| `phc_Kaynak_evraktip` | tinyint |  | Kaynak evrak tipi |
| `phc_Kaynak_evrakno_seri` | nvarchar |  | Kaynak evrak serisi |
| `phc_Kaynak_evrakno_sira` | int |  | Kaynak evrak sıra numarası |
| `phc_Kaynak_promosyon` | nvarchar |  | Kaynak promosyonun kodu |
| `phc_belge_no` | nvarchar |  | Belge numarası |
| `phc_belge_tarih` | datetime |  | Belge tarihi |
| `phc_Plasiyer` | nvarchar |  | Satış temsilcisi |
| `phc_Aciklama` | nvarchar |  | Açıklama |
| `phc_ProvizyonID` | nvarchar |  | Provizyon kimlik numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `phc_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = phc_firmano` |
| `phc_cari_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | `cari_kod = phc_cari_kodu` |
| `phc_DepoNo` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | `dep_no = phc_DepoNo` |
| `phc_Plasiyer` | [`CARI_PERSONEL_TANIMLARI`](01-cari-hesaplar.md#cari_personel_tanimlari) | `cari_per_kod = phc_Plasiyer` |

## POS_ODEME_TANIMLARI

Satış noktası ödeme türleri

**Birincil anahtar:** `POT_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `POT_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `POT_No` | tinyint |  | Numara |
| `POT_Adi` | nvarchar |  | Ad |
| `POT_CariCinsi` | tinyint |  | Cari cinsi |
| `POT_CariKodu` | nvarchar |  | Cari kodu |
| `POT_DovizCinsi` | tinyint |  | Döviz cinsi |
| `POT_Tipi` | tinyint |  | Tip |
| `POT_KrediKartVadesi` | tinyint |  | Kredi kartı vadesi |
| `POT_TaksitSayisi` | tinyint |  | Taksit sayısı |
| `POT_FiyatKodu` | int |  | Fiyat kodu |
| `POT_CariGrupKodu` | nvarchar |  | Cari grup kodu |
| `POT_TCMB_Kodu` | nvarchar |  | Bankanın Merkez Bankası kodu |
| `POT_TCMB_Puan` | bit |  | Merkez Bankası puanı kullanılıyorsa 1 |
| `POT_GuvenlikKontrolu` | tinyint |  | Güvenlik kontrolü yapılacak mı |
| `POT_TaksitTanim1_Adi` | nvarchar |  | 1. taksit seçeneğinin adı (1-24 arası numaralı alanlar) |
| `POT_TaksitTanim1_Odeme` | int |  | 1. taksit seçeneğinin ödeme planı (1-24 arası numaralı alanlar) |
| `POT_TaksitTanim1_FiyatKodu` | int |  | 1. taksit seçeneğinin fiyat kodu (1-24 arası numaralı alanlar) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `POT_CariKodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | `cari_kod = POT_CariKodu` |

## POS_SOZLESME_TANIMLARI

POS sözleşmeleri

**Birincil anahtar:** `psz_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `psz_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `psz_uye_isyeri_no` | nvarchar |  | Üye iş yeri numarası |
| `psz_uye_isyeri_adi` | nvarchar |  | Üye iş yeri adı |
| `psz_banka_kodu` | nvarchar |  | Banka kodu |
| `psz_sor_merk_kodu` | nvarchar |  | Sorumluluk merkezi kodu |
| `psz_proje_kodu` | nvarchar |  | Proje kodu |
| `psz_kart_sahip_tipi1` | tinyint |  | 1. koşulun kart sahibi tipi (1-50 arası numaralı alanlar) |
| `psz_taksit_sayisi1` | smallint |  | 1. koşulun taksit sayısı (1-50 arası numaralı alanlar) |
| `psz_valor_gunu1` | smallint |  | 1. koşulun valör günü (1-50 arası numaralı alanlar) |
| `psz_komisyon_orani1` | float |  | 1. koşulun komisyon oranı (1-50 arası numaralı alanlar) |
| `psz_odul_katkisi_orani1` | float |  | 1. koşulun ödül katkısı oranı (1-50 arası numaralı alanlar) |
| `psz_erken_odeme_faiz_orani1` | float |  | 1. koşulun erken ödeme faiz oranı (1-50 arası numaralı alanlar) |
| `psz_diger_komisyon_orani1` | float |  | 1. koşulun diğer komisyon oranı (1-50 arası numaralı alanlar) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `psz_banka_kodu` | [`BANKALAR`](07-kasa-ve-banka.md#bankalar) | `ban_kod = psz_banka_kodu` |
| `psz_sor_merk_kodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | `som_kod = psz_sor_merk_kodu` |
| `psz_proje_kodu` | [`PROJELER`](08-muhasebe.md#projeler) | `pro_kodu = psz_proje_kodu` |

## OKC_HAREKETLERI

Ödeme kaydedici cihaz (yazar kasa) hareketleri

**Birincil anahtar:** `okc_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `okc_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `okc_fis_no` | int |  | Fiş numarası |
| `okc_fis_tipi` | tinyint |  | Fiş tipi |
| `okc_fis_tarihi` | datetime |  | Fiş tarihi |
| `okc_Zrapor_no` | int |  | Z raporu numarası |
| `okc_fis_irsaliye_tarihi` | datetime |  | Fiş irsaliye tarihi |
| `okc_seri_no` | nvarchar |  | Seri numarası |
| `okc_uuid` | nvarchar |  | Evrensel belge numarası (UUID) |

## TERAZILER

Teraziler

**Birincil anahtar:** `terazi_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `terazi_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `terazi_sirano` | int |  | Sıra numarası |
| `terazi_ismi` | nvarchar |  | Ad |
| `terazi_calisma_mode` | tinyint |  | Çalışma modu |
| `terazi_comstopbit` | tinyint |  | Seri port dur biti |
| `terazi_comparity` | tinyint |  | Seri port eşlik ayarı |
| `terazi_combaudrate` | tinyint |  | Seri port hızı |
| `terazi_comdatabits` | tinyint |  | Seri port veri biti |
| `terazi_comportno` | tinyint |  | Seri port numarası |
| `terazi_okunacak_karakter` | tinyint |  | Okunacak karakter sayısı |
| `terazi_baslangic_karakteri` | tinyint |  | Başlangıç karakteri |
| `terazi_bilgi_uzunlugu` | tinyint |  | Bilgi uzunluğu |

## GUMRUK_TANIMLARI

Gümrükler

**Birincil anahtar:** `gumruk_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `gumruk_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `gumruk_gumrukkodu` | nvarchar |  | Gümrük idaresinin kodu |
| `gumruk_gumrukadi` | nvarchar |  | Gümrük idaresinin adı |
| `gumruk_edikodu` | nvarchar |  | Gümrük veri değişimindeki (EDI) kodu |

## EDI_TCGB_BELGE_TANIMLARI

Gümrük beyannamesi (TCGB) belge tanımları

**Birincil anahtar:** `edibel_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `edibel_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `edibel_belgekodu` | smallint |  | Belge kodu |
| `edibel_belgeadi` | nvarchar |  | Belge adı |

## EDI_TCGB_KALEMLERI

Gümrük beyannamesi kalemleri

**Birincil anahtar:** `est_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `est_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `est_Har_uid` | uniqueidentifier |  | Bağlı hareketin anahtarı |
| `est_kalemkodu` | nvarchar |  | Beyanname kaleminin kodu |
| `est_olcukod` | nvarchar |  | Ölçü kodu |
| `est_kapcinsi` | nvarchar |  | Kap cinsi |
| `est_kapnumarasi` | nvarchar |  | Kap numarası |
| `est_kapadedi` | float |  | Kap adedi |
| `est_kapmarkasi` | nvarchar |  | Kap markası |
| `est_odemeadresi` | int |  | Ödeme adresi |
| `est_imalatci` | nvarchar |  | İmalatçı |
| `est_muafiyetkod1` | nvarchar |  | 1. muafiyet kodu |
| `est_muafiyetkod2` | nvarchar |  | 2. muafiyet kodu |
| `est_muafiyetkod3` | nvarchar |  | 3. muafiyet kodu |
| `est_muafiyetref1` | nvarchar |  | 1. muafiyetin referansı |
| `est_muafiyetref2` | nvarchar |  | 2. muafiyetin referansı |
| `est_muafiyetref3` | nvarchar |  | 3. muafiyetin referansı |
| `est_muafiyetaciklama1` | nvarchar |  | 1. muafiyet açıklaması |
| `est_muafiyetaciklama2` | nvarchar |  | 2. muafiyet açıklaması |
| `est_muafiyetaciklama3` | nvarchar |  | 3. muafiyet açıklaması |
| `est_ekbelkod1` | smallint |  | 1. ek belgenin kodu |
| `est_ekbelkod2` | smallint |  | 2. ek belgenin kodu |
| `est_ekbelkod3` | smallint |  | 3. ek belgenin kodu |
| `est_ekbelkod4` | smallint |  | 4. ek belgenin kodu |
| `est_ekbelkod5` | smallint |  | 5. ek belgenin kodu |
| `est_ekbelreferansno1` | nvarchar |  | 1. ek belgenin referans numarası |
| `est_ekbelreferansno2` | nvarchar |  | 2. ek belgenin referans numarası |
| `est_ekbelreferansno3` | nvarchar |  | 3. ek belgenin referans numarası |
| `est_ekbelreferansno4` | nvarchar |  | 4. ek belgenin referans numarası |
| `est_ekbelreferansno5` | nvarchar |  | 5. ek belgenin referans numarası |
| `est_ekbelaciklama1` | nvarchar |  | 1. ek belgenin açıklaması |
| `est_ekbelaciklama2` | nvarchar |  | 2. ek belgenin açıklaması |
| `est_ekbelaciklama3` | nvarchar |  | 3. ek belgenin açıklaması |
| `est_ekbelaciklama4` | nvarchar |  | 4. ek belgenin açıklaması |
| `est_ekbelaciklama5` | nvarchar |  | 5. ek belgenin açıklaması |
| `est_kotakodu` | nvarchar |  | Kota kodu |
| `est_ekkod` | nvarchar |  | Ek kod |
| `est_istatislikkiymet` | float |  | İstatistiki kıymet |
| `est_ebirlikambalajkod` | smallint |  | e-Birlik ambalaj kodu |
| `est_ebirlik_iplikkodu` | nvarchar |  | e-Birlik iplik kodu |
| `est_bedelsiz` | bit |  | Bedelsizse 1 |
| `est_beyannameno` | nvarchar |  | Beyanname numarası |
| `est_beyannametarihi` | datetime |  | Beyanname tarihi |
| `est_beyannameSirano` | nvarchar |  | Beyanname sıra numarası |

## EDI_TCGB_OLCU_BIRIMLERI

Gümrük beyannamesi ölçü birimleri

**Birincil anahtar:** `ediolc_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ediolc_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `ediolc_kodu` | nvarchar |  | Kod |
| `ediolc_birimadi` | nvarchar |  | Birim adı |

## EDI_MUAFIYET_TANIMLARI

Gümrük muafiyet tanımları

**Birincil anahtar:** `edimuaf_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `edimuaf_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `edimuaf_kodu` | nvarchar |  | Kod |
| `edimuaf_muafiyet` | nvarchar |  | Muafiyet |

## EBIRLIK_AMBALAJ_TANIMLARI

İhracatçı birliği (e-Birlik) ambalaj türleri

**Birincil anahtar:** `ebramb_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ebramb_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `ebramb_kodu` | smallint |  | Kod |
| `ebramb_aciklama` | nvarchar |  | Açıklama |

## ONAYLI_EVRAKLAR

Onaylanmış evraklar

**Birincil anahtar:** `oe_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `oe_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `oe_tablo_no` | smallint |  | Evrakın tablo numarası |
| `oe_firma_no` | int |  | Firma numarası |
| `oe_evrak_tip` | tinyint |  | Evrak tipi |
| `oe_cins_tip` | tinyint |  | Evrakın cinsi |
| `oe_evrak_seri` | nvarchar |  | Evrak serisi |
| `oe_evrak_sira` | int |  | Evrak sıra numarası |
| `oe_evrak_kodu` | nvarchar |  | Evrak kodu |
| `oe_onaylayan_1` | int |  | 1. onaylayan kullanıcı |
| `oe_onaylayan_2` | int |  | 2. onaylayan kullanıcı |
| `oe_onaylayan_3` | int |  | 3. onaylayan kullanıcı |
| `oe_onaylayan_4` | int |  | 4. onaylayan kullanıcı |
| `oe_onaylayan_5` | int |  | 5. onaylayan kullanıcı |
| `oe_onaylama_tarihi_1` | datetime |  | 1. onayın tarihi |
| `oe_onaylama_tarihi_2` | datetime |  | 2. onayın tarihi |
| `oe_onaylama_tarihi_3` | datetime |  | 3. onayın tarihi |
| `oe_onaylama_tarihi_4` | datetime |  | 4. onayın tarihi |
| `oe_onaylama_tarihi_5` | datetime |  | 5. onayın tarihi |
| `oe_onay_aciklamasi1_1` | nvarchar |  | 1. onayın açıklaması |
| `oe_onay_aciklamasi1_2` | nvarchar |  | 2. onayın açıklaması |
| `oe_onay_aciklamasi1_3` | nvarchar |  | 3. onayın açıklaması |
| `oe_onay_aciklamasi1_4` | nvarchar |  | 4. onayın açıklaması |
| `oe_onay_aciklamasi1_5` | nvarchar |  | 5. onayın açıklaması |
| `oe_kullanici_limiti_1` | float |  | 1. onaylayanın limiti |
| `oe_kullanici_limiti_2` | float |  | 2. onaylayanın limiti |
| `oe_kullanici_limiti_3` | float |  | 3. onaylayanın limiti |
| `oe_kullanici_limiti_4` | float |  | 4. onaylayanın limiti |
| `oe_kullanici_limiti_5` | float |  | 5. onaylayanın limiti |
| `oe_evrak_yekun_1` | float |  | 1. onaydaki evrak tutarı |
| `oe_evrak_yekun_2` | float |  | 2. onaydaki evrak tutarı |
| `oe_evrak_yekun_3` | float |  | 3. onaydaki evrak tutarı |
| `oe_evrak_yekun_4` | float |  | 4. onaydaki evrak tutarı |
| `oe_evrak_yekun_5` | float |  | 5. onaydaki evrak tutarı |
| `oe_onay_tamamlandi_fl` | bit |  | Onay tamamlandıysa 1 |
| `oe_kaynak_uid` | uniqueidentifier |  | Kaynak evrakın anahtarı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `oe_firma_no` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = oe_firma_no` |

## EVRAK_BELGE_RESIMLERI

Evraklara eklenen belge resimleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ei_Key` | int |  | Sıra anahtarı |
| `ei_dosyano` | smallint |  | Dosya numarası |
| `ei_hareket_tip` | tinyint |  | Hareket tipi |
| `ei_evr_tip` | tinyint |  | Evrakın türü |
| `ei_evr_seri` | nvarchar |  | Evrak serisi |
| `ei_evr_sira` | int |  | Evrak sıra numarası |
| `ei_classid` | tinyint |  | Resim sınıfı |
| `ei_image` | image |  | Resim verisi |
| `ei_aciklama` | nvarchar |  | Açıklama |

## GRUP_KULLANICILARI

Kullanıcı gruplarının üyeleri

**Birincil anahtar:** `gk_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `gk_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `gk_groupno` | int |  | Kullanıcı grubu numarası |
| `gk_userno` | int |  | Kullanıcı numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `gk_groupno` | [`KULLANICI_GRUPLARI`](15-diger-tablolar.md#kullanici_gruplari) | `kg_no = gk_groupno` |
| `gk_userno` | [`KULLANICILAR`](14-genel-tanimlar.md#kullanicilar) | `User_no = gk_userno` |

## KULLANICI_AKSIYONLARI

Kullanıcı işlemleri

**Birincil anahtar:** `UsrAct_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `UsrAct_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `UsrAct_no` | int |  | Numara |
| `UsrAct_login_date` | datetime |  | Giriş zamanı |
| `UsrAct_DBase` | nvarchar |  | Veritabanı |
| `UsrAct_year` | smallint |  | Mali yıl |
| `UsrAct_IP` | nvarchar |  | IP adresi |
| `UsrAct_PC` | nvarchar |  | Bilgisayar adı |
| `UsrAct_Domain` | nvarchar |  | Etki alanı |
| `UsrAct_logout_date` | datetime |  | Çıkış zamanı |
| `UsrAct_Keys` | smallint |  | Tuş vuruşu sayısı |
| `UsrAct_RecInsert` | smallint |  | Eklenen kayıt sayısı |
| `UsrAct_RecDelete` | smallint |  | Silinen kayıt sayısı |
| `UsrAct_RecUpdate` | smallint |  | Değiştirilen kayıt sayısı |
| `UsrAct_VchrNew` | smallint |  | Yeni evrak sayısı |
| `UsrAct_VchrDelete` | smallint |  | Silinen evrak sayısı |
| `UsrAct_VchrUpdate` | smallint |  | Değiştirilen evrak sayısı |
| `UsrAct_IdleTime` | int |  | Boşta geçen süre |
| `UsrAct_NoOfMenus` | smallint |  | Açılan menü sayısı |
| `UsrAct_NoOfReports` | smallint |  | Alınan rapor sayısı |
| `UsrAct_NoOfMacros` | smallint |  | Çalıştırılan makro sayısı |
| `UsrAct_Program` | nvarchar |  | Program |

## HATIRLATMALAR

Hatırlatmalar

**Birincil anahtar:** `remind_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `remind_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `remind_name` | nvarchar |  | Hatırlatmanın adı |
| `remind_type` | tinyint |  | Tür |
| `remind_time` | int |  | Saat |
| `remind_date` | int |  | Tarih |
| `remind_every` | smallint |  | Tekrar aralığı |
| `remind_note` | nvarchar |  | Not |
| `remind_user` | smallint |  | Kullanıcı numarası |
| `remind_done` | datetime |  | Yapıldığı tarih |
| `remind_makro` | nvarchar |  | Çalıştırılacak makro |
| `remind_note1` | nvarchar |  | 1. ek not |
| `remind_note2` | nvarchar |  | 2. ek not |

## KISA_MESAJ_SABLONLARI

Kısa mesaj (SMS) şablonları

**Birincil anahtar:** `sbl_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `sbl_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `sbl_kodu` | nvarchar |  | Kod |
| `sbl_adi` | nvarchar |  | Ad |
| `sbl_metni` | nvarchar |  | Mesaj metni |
| `sbl_functipi1` | tinyint |  | 1. alanın işlev tipi |
| `sbl_functipi2` | tinyint |  | 2. alanın işlev tipi |
| `sbl_functipi3` | tinyint |  | 3. alanın işlev tipi |
| `sbl_functipi4` | tinyint |  | 4. alanın işlev tipi |
| `sbl_functipi5` | tinyint |  | 5. alanın işlev tipi |
| `sbl_functipi6` | tinyint |  | 6. alanın işlev tipi |
| `sbl_functipi7` | tinyint |  | 7. alanın işlev tipi |
| `sbl_functipi8` | tinyint |  | 8. alanın işlev tipi |
| `sbl_functipi9` | tinyint |  | 9. alanın işlev tipi |
| `sbl_functipi10` | tinyint |  | 10. alanın işlev tipi |

## PROGRAM_LOGLARI

Program log kayıtları

**Birincil anahtar:** `log_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `log_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `log_type` | tinyint |  | Tür |
| `log_firmano` | int |  | Firma numarası |
| `log_subeno` | int |  | Şube numarası |
| `log_tarihi` | datetime |  | Tarih |
| `log_user` | int |  | Kullanıcı numarası |
| `log_prgno` | smallint |  | Program numarası |
| `log_menuno` | int |  | Menü numarası |
| `log_aciklama` | nvarchar |  | Açıklama |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `log_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = log_firmano` |

## MULTIKOD_TANIMLARI

Çoklu kod tanımları

**Birincil anahtar:** `mcod_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `mcod_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `mcod_carikod` | nvarchar |  | Cari kodu |
| `mcod_stokkod` | nvarchar |  | Stok kodu |
| `mcod_caristok_kod` | nvarchar |  | Carinin kullandığı stok kodu |
| `mcod_caristok_ismi` | nvarchar |  | Carinin kullandığı stok adı |
| `mcod_tipi` | tinyint |  | Tip |
| `mcod_herseferindeeslestir_fl` | bit |  | Her seferinde eşleştirilecekse 1 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `mcod_carikod` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | `cari_kod = mcod_carikod` |
| `mcod_stokkod` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | `sto_kod = mcod_stokkod` |

## UNITCODE_TANIMLARI

Uluslararası birim kodları

**Birincil anahtar:** `UC_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `UC_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `UC_kod` | nvarchar |  | Kod |
| `UC_ismi` | nvarchar |  | Ad |
| `UC_aciklama` | nvarchar |  | Açıklama |
| `UC_tipi` | tinyint |  | Tip |

## VERI_AMBARI_PARAMETRELERI

Veri ambarı parametreleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `VeriAmbariSunucusu` | nvarchar |  | Veri ambarı sunucusu |
| `AktarimBaslamaSaati` | int |  | Aktarım başlama saati |
| `GuncellemeSekli` | tinyint |  | Güncelleme şekli |
| `GuncellemeDegeri` | int |  | Güncelleme aralığı |

## CARI_GRUPLARI_SATIS_FATURALARI_KUPU

Cari gruplarına göre satış faturaları analiz küpü

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `cgsfa_server` | nvarchar |  | Sunucu adı |
| `cgsfa_veritabani_kodu` | nvarchar |  | Veritabanı kodu |
| `cgsfa_veritabani_adi` | nvarchar |  | Veritabanı adı |
| `cgsfa_firma_no` | int |  | Firma numarası |
| `cgsfa_firma_adi` | nvarchar |  | Firma adı |
| `cgsfa_sube_no` | int |  | Şube numarası |
| `cgsfa_sube_adi` | nvarchar |  | Şube adı |
| `cgsfa_tarihi` | datetime |  | Tarih |
| `cgsfa_yil` | nvarchar |  | Yıl |
| `cgsfa_ay` | nvarchar |  | Ay |
| `cgsfa_hafta` | nvarchar |  | Hafta |
| `cgsfa_gun` | nvarchar |  | Gün |
| `cgsfa_hareket_cins` | nvarchar |  | Hareket cinsi |
| `cgsfa_cari_kodu` | nvarchar |  | Cari kodu |
| `cgsfa_cari_ismi` | nvarchar |  | Cari adı |
| `cgsfa_cari_grup_ismi` | nvarchar |  | Cari grup adı |
| `cgsfa_cari_bolge_ismi` | nvarchar |  | Cari bölge adı |
| `cgsfa_cari_sektor_ismi` | nvarchar |  | Cari sektör adı |
| `cgsfa_cari_srmmrk_kodu` | nvarchar |  | Cari sorumluluk merkezi kodu |
| `cgsfa_cari_srmmrk_ismi` | nvarchar |  | Cari sorumluluk merkezi adı |
| `cgsfa_proje_kodu` | nvarchar |  | Proje kodu |
| `cgsfa_proje_ismi` | nvarchar |  | Proje adı |
| `cgsfa_sorumlu_kodu` | nvarchar |  | Sorumlu kodu |
| `cgsfa_sorumlu_ismi` | nvarchar |  | Sorumlu adı |
| `cgsfa_normal_iade_carpan` | float |  | Normal veya iade işareti çarpanı |
| `cgsfa_ana_doviz_tutar` | float |  | Ana döviz tutarı |
| `cgsfa_alt_doviz_tutar` | float |  | Alternatif döviz tutarı |
| `cgsfa_ana_doviz_iskonto` | float |  | Ana döviz iskontosu |
| `cgsfa_alt_doviz_iskonto` | float |  | Alternatif döviz iskontosu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `cgsfa_firma_no` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = cgsfa_firma_no` |
| `cgsfa_cari_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | `cari_kod = cgsfa_cari_kodu` |
| `cgsfa_proje_kodu` | [`PROJELER`](08-muhasebe.md#projeler) | `pro_kodu = cgsfa_proje_kodu` |

## MASRAF_HESAPLARI_ANALIZ_KUPU

Masraf hesapları analiz küpü

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `mha_server` | nvarchar |  | Sunucu adı |
| `mha_veritabani_kodu` | nvarchar |  | Veritabanı kodu |
| `mha_veritabani_adi` | nvarchar |  | Veritabanı adı |
| `mha_firma_no` | int |  | Firma numarası |
| `mha_firma_adi` | nvarchar |  | Firma adı |
| `mha_sube_no` | int |  | Şube numarası |
| `mha_sube_adi` | nvarchar |  | Şube adı |
| `mha_tarihi` | datetime |  | Tarih |
| `mha_yil` | nvarchar |  | Yıl |
| `mha_ay` | nvarchar |  | Ay |
| `mha_hafta` | nvarchar |  | Hafta |
| `mha_gun` | nvarchar |  | Gün |
| `mha_evrakno_seri` | nvarchar |  | Evrak serisi |
| `mha_evrakno_sira` | int |  | Evrak sıra numarası |
| `mha_evrak_isim` | nvarchar |  | Evrak adı |
| `mha_hareket_cins` | nvarchar |  | Hareket cinsi |
| `mha_masraf_kodu` | nvarchar |  | Masraf kodu |
| `mha_masraf_ismi` | nvarchar |  | Masraf adı |
| `mha_masraf_tip_kodu` | nvarchar |  | Masraf tip kodu |
| `mha_masraf_tip_ismi` | nvarchar |  | Masraf tip adı |
| `mha_masraf_sinif_kodu` | nvarchar |  | Masraf sınıf kodu |
| `mha_masraf_sinif_ismi` | nvarchar |  | Masraf sınıf adı |
| `mha_masraf_grup_kodu` | nvarchar |  | Masraf grup kodu |
| `mha_masraf_grup_ismi` | nvarchar |  | Masraf grup adı |
| `mha_srmmrk_kodu` | nvarchar |  | Sorumluluk merkezi kodu |
| `mha_srmmrk_ismi` | nvarchar |  | Sorumluluk merkezi adı |
| `mha_proje_kodu` | nvarchar |  | Proje kodu |
| `mha_proje_ismi` | nvarchar |  | Proje adı |
| `mha_sorumlu_kodu` | nvarchar |  | Sorumlu kodu |
| `mha_sorumlu_ismi` | nvarchar |  | Sorumlu adı |
| `mha_karsi_hesap_kodu` | nvarchar |  | Karşı hesap kodu |
| `mha_karsi_hesap_ismi` | nvarchar |  | Karşı hesap adı |
| `mha_borc_alacak_carpan` | float |  | Borç veya alacak işareti çarpanı |
| `mha_ana_doviz_tutar` | float |  | Ana döviz tutarı |
| `mha_alt_doviz_tutar` | float |  | Alternatif döviz tutarı |
| `mha_orj_doviz_tutar` | float |  | Orijinal döviz tutarı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `mha_firma_no` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = mha_firma_no` |
| `mha_masraf_kodu` | [`MASRAF_HESAPLARI`](10-hizmet-masraf-demirbas.md#masraf_hesaplari) | `his_kod = mha_masraf_kodu` |
| `mha_srmmrk_kodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | `som_kod = mha_srmmrk_kodu` |
| `mha_proje_kodu` | [`PROJELER`](08-muhasebe.md#projeler) | `pro_kodu = mha_proje_kodu` |

## STOK_ENVANTER_SATIS_DEVIR_HIZI_KUPU

Stok envanteri, satış ve devir hızı analiz küpü

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `sesdha_server` | nvarchar |  | Sunucu adı |
| `sesdha_veritabani_kodu` | nvarchar |  | Veritabanı kodu |
| `sesdha_veritabani_adi` | nvarchar |  | Veritabanı adı |
| `sesdha_firma_no` | int |  | Firma numarası |
| `sesdha_firma_adi` | nvarchar |  | Firma adı |
| `sesdha_sube_no` | int |  | Şube numarası |
| `sesdha_sube_adi` | nvarchar |  | Şube adı |
| `sesdha_tarihi` | datetime |  | Tarih |
| `sesdha_yil` | nvarchar |  | Yıl |
| `sesdha_ay` | nvarchar |  | Ay |
| `sesdha_hafta` | nvarchar |  | Hafta |
| `sesdha_gun` | nvarchar |  | Gün |
| `sesdha_stok_kodu` | nvarchar |  | Stok kodu |
| `sesdha_stok_ismi` | nvarchar |  | Stok adı |
| `sesdha_depo_no` | int |  | Depo numarası |
| `sesdha_depo_ismi` | nvarchar |  | Depo adı |
| `sesdha_proje_kodu` | nvarchar |  | Proje kodu |
| `sesdha_proje_ismi` | nvarchar |  | Proje adı |
| `sesdha_ana_grup` | nvarchar |  | Ana grup |
| `sesdha_alt_grup` | nvarchar |  | Alt grup |
| `sesdha_saglayici` | nvarchar |  | Tedarikçi |
| `sesdha_reyon` | nvarchar |  | Reyon |
| `sesdha_uretici` | nvarchar |  | Üretici |
| `sesdha_sektor` | nvarchar |  | Sektör |
| `sesdha_urun_sorumlusu` | nvarchar |  | Ürün sorumlusu |
| `sesdha_muhasebe_grubu` | nvarchar |  | Muhasebe grubu |
| `sesdha_ambalaj` | nvarchar |  | Ambalaj |
| `sesdha_kalite_kontrol` | nvarchar |  | Kalite kontrol kodu |
| `sesdha_marka` | nvarchar |  | Marka |
| `sesdha_renk` | nvarchar |  | Renk |
| `sesdha_beden` | nvarchar |  | Beden |
| `sesdha_model` | nvarchar |  | Model |
| `sesdha_kategori` | nvarchar |  | Kategori |
| `sesdha_sezon` | nvarchar |  | Sezon |
| `sesdha_miktar` | float |  | Miktar |
| `sesdha_miktar2` | float |  | 2. miktar |
| `sesdha_miktar3` | float |  | 3. miktar |
| `sesdha_miktar4` | float |  | 4. miktar |
| `sesdha_giris_cikis_carpan` | float |  | Giriş veya çıkış işareti çarpanı |
| `sesdha_satis_deger_carpan` | float |  | Satış değer çarpanı |
| `sesdha_cikan_miktar_carpan` | float |  | Çıkan miktar çarpanı |
| `sesdha_ana_doviz_tutar` | float |  | Ana döviz tutarı |
| `sesdha_alt_doviz_tutar` | float |  | Alternatif döviz tutarı |
| `sesdha_ana_maliyet_tutar` | float |  | Maliyet tutarı, ana döviz |
| `sesdha_alt_maliyet_tutar` | float |  | Maliyet tutarı, alternatif döviz |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `sesdha_firma_no` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = sesdha_firma_no` |
| `sesdha_stok_kodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | `sto_kod = sesdha_stok_kodu` |
| `sesdha_depo_no` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | `dep_no = sesdha_depo_no` |
| `sesdha_proje_kodu` | [`PROJELER`](08-muhasebe.md#projeler) | `pro_kodu = sesdha_proje_kodu` |

## STOK_HIZMET_CARI_GRUP_SATIS_ANALIZ_KUPU

Stok, hizmet ve cari grubuna göre satış analiz küpü

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `shcsa_server` | nvarchar |  | Sunucu adı |
| `shcsa_veritabani_kodu` | nvarchar |  | Veritabanı kodu |
| `shcsa_veritabani_adi` | nvarchar |  | Veritabanı adı |
| `shcsa_firma_no` | int |  | Firma numarası |
| `shcsa_firma_adi` | nvarchar |  | Firma adı |
| `shcsa_sube_no` | int |  | Şube numarası |
| `shcsa_sube_adi` | nvarchar |  | Şube adı |
| `shcsa_tarihi` | datetime |  | Tarih |
| `shcsa_yil` | nvarchar |  | Yıl |
| `shcsa_ay` | nvarchar |  | Ay |
| `shcsa_hafta` | nvarchar |  | Hafta |
| `shcsa_gun` | nvarchar |  | Gün |
| `shcsa_hareket_tip` | tinyint |  | Hareket tipi |
| `shcsa_hareket_kodu` | nvarchar |  | Hareket kodu |
| `shcsa_hareket_ismi` | nvarchar |  | Hareket adı |
| `shcsa_hareket_cins` | nvarchar |  | Hareket cinsi |
| `shcsa_ticaret_tip` | nvarchar |  | Ticaret tipi |
| `shcsa_depo_no` | int |  | Depo numarası |
| `shcsa_depo_ismi` | nvarchar |  | Depo adı |
| `shcsa_cari_srmmrk_kodu` | nvarchar |  | Cari sorumluluk merkezi kodu |
| `shcsa_cari_srmmrk_ismi` | nvarchar |  | Cari sorumluluk merkezi adı |
| `shcsa_hareket_srmmrk_kodu` | nvarchar |  | Hareket sorumluluk merkezi kodu |
| `shcsa_hareket_srmmrk_ismi` | nvarchar |  | Hareket sorumluluk merkezi adı |
| `shcsa_proje_kodu` | nvarchar |  | Proje kodu |
| `shcsa_proje_ismi` | nvarchar |  | Proje adı |
| `shcsa_cari_kodu` | nvarchar |  | Cari kodu |
| `shcsa_cari_ismi` | nvarchar |  | Cari adı |
| `shcsa_ciro_cari_kodu` | nvarchar |  | Cironun yazılacağı carinin kodu |
| `shcsa_ciro_cari_ismi` | nvarchar |  | Cironun yazılacağı carinin adı |
| `shcsa_faturalandi_fl` | bit |  | Faturalandıysa 1 |
| `shcsa_miktar` | float |  | Miktar |
| `shcsa_miktar2` | float |  | 2. miktar |
| `shcsa_miktar3` | float |  | 3. miktar |
| `shcsa_miktar4` | float |  | 4. miktar |
| `shcsa_normal_iade_carpan` | float |  | Normal veya iade işareti çarpanı |
| `shcsa_normal_carpan` | float |  | Normal hareketlerde çarpan |
| `shcsa_iade_carpan` | float |  | İade çarpanı |
| `shcsa_deger_farki_carpan` | float |  | Değer farkı çarpanı |
| `shcsa_ana_doviz_tutar` | float |  | Ana döviz tutarı |
| `shcsa_alt_doviz_tutar` | float |  | Alternatif döviz tutarı |
| `shcsa_ana_doviz_vergili_tutar` | float |  | Ana döviz vergili tutarı |
| `shcsa_alt_doviz_vergili_tutar` | float |  | Alternatif döviz vergili tutarı |
| `shcsa_ana_doviz_iskonto` | float |  | Ana döviz iskontosu |
| `shcsa_alt_doviz_iskonto` | float |  | Alternatif döviz iskontosu |
| `shcsa_ana_doviz_masraf` | float |  | Ana döviz masrafı |
| `shcsa_alt_doviz_masraf` | float |  | Alternatif döviz masrafı |
| `shcsa_ana_grup` | nvarchar |  | Ana grup |
| `shcsa_alt_grup` | nvarchar |  | Alt grup |
| `shcsa_saglayici` | nvarchar |  | Tedarikçi |
| `shcsa_reyon` | nvarchar |  | Reyon |
| `shcsa_uretici` | nvarchar |  | Üretici |
| `shcsa_sektor` | nvarchar |  | Sektör |
| `shcsa_urun_sorumlusu` | nvarchar |  | Ürün sorumlusu |
| `shcsa_muhasebe_grubu` | nvarchar |  | Muhasebe grubu |
| `shcsa_ambalaj` | nvarchar |  | Ambalaj |
| `shcsa_kalite_kontrol` | nvarchar |  | Kalite kontrol kodu |
| `shcsa_marka` | nvarchar |  | Marka |
| `shcsa_renk` | nvarchar |  | Renk |
| `shcsa_beden` | nvarchar |  | Beden |
| `shcsa_model` | nvarchar |  | Model |
| `shcsa_kategori` | nvarchar |  | Kategori |
| `shcsa_sezon` | nvarchar |  | Sezon |
| `shcsa_tip_ismi` | nvarchar |  | Tip adı |
| `shcsa_sinif_ismi` | nvarchar |  | Sınıf adı |
| `shcsa_grup_ismi` | nvarchar |  | Grup adı |
| `shcsa_cari_grup_ismi` | nvarchar |  | Cari grup adı |
| `shcsa_cari_bolge_ismi` | nvarchar |  | Cari bölge adı |
| `shcsa_cari_sektor_ismi` | nvarchar |  | Cari sektör adı |
| `shcsa_sorumlu_ismi` | nvarchar |  | Sorumlu adı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `shcsa_firma_no` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = shcsa_firma_no` |
| `shcsa_depo_no` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | `dep_no = shcsa_depo_no` |
| `shcsa_proje_kodu` | [`PROJELER`](08-muhasebe.md#projeler) | `pro_kodu = shcsa_proje_kodu` |
| `shcsa_cari_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | `cari_kod = shcsa_cari_kodu` |
| `shcsa_ciro_cari_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | `cari_kod = shcsa_ciro_cari_kodu` |

## STOK_IHTIYAC_ANALIZ_KUPU

Stok ihtiyaç analiz küpü: girecek ve çıkacak miktarlar

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `sia_server` | nvarchar |  | Sunucu adı |
| `sia_veritabani_kodu` | nvarchar |  | Veritabanı kodu |
| `sia_veritabani_adi` | nvarchar |  | Veritabanı adı |
| `sia_firma_no` | int |  | Firma numarası |
| `sia_firma_adi` | nvarchar |  | Firma adı |
| `sia_sube_no` | int |  | Şube numarası |
| `sia_sube_adi` | nvarchar |  | Şube adı |
| `sia_tarihi` | datetime |  | Tarih |
| `sia_yil` | nvarchar |  | Yıl |
| `sia_ay` | nvarchar |  | Ay |
| `sia_hafta` | nvarchar |  | Hafta |
| `sia_gun` | nvarchar |  | Gün |
| `sia_hareket_tip` | tinyint |  | Hareket tipi |
| `sia_hareket_kodu` | nvarchar |  | Hareket kodu |
| `sia_hareket_ismi` | nvarchar |  | Hareket adı |
| `sia_ihtiyac_cins` | nvarchar |  | İhtiyaç cinsi |
| `sia_hareket_cins` | nvarchar |  | Hareket cinsi |
| `sia_aciklama` | nvarchar |  | Açıklama |
| `sia_depo_no` | int |  | Depo numarası |
| `sia_depo_ismi` | nvarchar |  | Depo adı |
| `sia_evrakno_seri` | nvarchar |  | Evrak serisi |
| `sia_evrakno_sira` | int |  | Evrak sıra numarası |
| `sia_belge_no` | nvarchar |  | Belge numarası |
| `sia_girecek_miktar` | float |  | Girecek miktar |
| `sia_cikacak_miktar` | float |  | Çıkacak miktar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `sia_firma_no` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = sia_firma_no` |
| `sia_depo_no` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | `dep_no = sia_depo_no` |

## STOK_MASRAF_CARI_GRUP_ALIS_ANALIZ_KUPU

Stok, masraf ve cari grubuna göre alış analiz küpü

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `smcaa_server` | nvarchar |  | Sunucu adı |
| `smcaa_veritabani_kodu` | nvarchar |  | Veritabanı kodu |
| `smcaa_veritabani_adi` | nvarchar |  | Veritabanı adı |
| `smcaa_firma_no` | int |  | Firma numarası |
| `smcaa_firma_adi` | nvarchar |  | Firma adı |
| `smcaa_sube_no` | int |  | Şube numarası |
| `smcaa_sube_adi` | nvarchar |  | Şube adı |
| `smcaa_tarihi` | datetime |  | Tarih |
| `smcaa_yil` | nvarchar |  | Yıl |
| `smcaa_ay` | nvarchar |  | Ay |
| `smcaa_hafta` | nvarchar |  | Hafta |
| `smcaa_gun` | nvarchar |  | Gün |
| `smcaa_hareket_tip` | tinyint |  | Hareket tipi |
| `smcaa_hareket_kodu` | nvarchar |  | Hareket kodu |
| `smcaa_hareket_ismi` | nvarchar |  | Hareket adı |
| `smcaa_hareket_cins` | nvarchar |  | Hareket cinsi |
| `smcaa_ticaret_tip` | nvarchar |  | Ticaret tipi |
| `smcaa_depo_no` | int |  | Depo numarası |
| `smcaa_depo_ismi` | nvarchar |  | Depo adı |
| `smcaa_cari_srmmrk_kodu` | nvarchar |  | Cari sorumluluk merkezi kodu |
| `smcaa_cari_srmmrk_ismi` | nvarchar |  | Cari sorumluluk merkezi adı |
| `smcaa_hareket_srmmrk_kodu` | nvarchar |  | Hareket sorumluluk merkezi kodu |
| `smcaa_hareket_srmmrk_ismi` | nvarchar |  | Hareket sorumluluk merkezi adı |
| `smcaa_proje_kodu` | nvarchar |  | Proje kodu |
| `smcaa_proje_ismi` | nvarchar |  | Proje adı |
| `smcaa_cari_kodu` | nvarchar |  | Cari kodu |
| `smcaa_cari_ismi` | nvarchar |  | Cari adı |
| `smcaa_ciro_cari_kodu` | nvarchar |  | Cironun yazılacağı carinin kodu |
| `smcaa_ciro_cari_ismi` | nvarchar |  | Cironun yazılacağı carinin adı |
| `smcaa_faturalandi_fl` | bit |  | Faturalandıysa 1 |
| `smcaa_miktar` | float |  | Miktar |
| `smcaa_miktar2` | float |  | 2. miktar |
| `smcaa_miktar3` | float |  | 3. miktar |
| `smcaa_miktar4` | float |  | 4. miktar |
| `smcaa_normal_iade_carpan` | float |  | Normal veya iade işareti çarpanı |
| `smcaa_normal_carpan` | float |  | Normal hareketlerde çarpan |
| `smcaa_iade_carpan` | float |  | İade çarpanı |
| `smcaa_deger_farki_carpan` | float |  | Değer farkı çarpanı |
| `smcaa_ana_doviz_tutar` | float |  | Ana döviz tutarı |
| `smcaa_alt_doviz_tutar` | float |  | Alternatif döviz tutarı |
| `smcaa_ana_doviz_vergili_tutar` | float |  | Ana döviz vergili tutarı |
| `smcaa_alt_doviz_vergili_tutar` | float |  | Alternatif döviz vergili tutarı |
| `smcaa_ana_doviz_iskonto` | float |  | Ana döviz iskontosu |
| `smcaa_alt_doviz_iskonto` | float |  | Alternatif döviz iskontosu |
| `smcaa_ana_doviz_masraf` | float |  | Ana döviz masrafı |
| `smcaa_alt_doviz_masraf` | float |  | Alternatif döviz masrafı |
| `smcaa_ana_grup` | nvarchar |  | Ana grup |
| `smcaa_alt_grup` | nvarchar |  | Alt grup |
| `smcaa_saglayici` | nvarchar |  | Tedarikçi |
| `smcaa_reyon` | nvarchar |  | Reyon |
| `smcaa_uretici` | nvarchar |  | Üretici |
| `smcaa_sektor` | nvarchar |  | Sektör |
| `smcaa_urun_sorumlusu` | nvarchar |  | Ürün sorumlusu |
| `smcaa_muhasebe_grubu` | nvarchar |  | Muhasebe grubu |
| `smcaa_ambalaj` | nvarchar |  | Ambalaj |
| `smcaa_kalite_kontrol` | nvarchar |  | Kalite kontrol kodu |
| `smcaa_marka` | nvarchar |  | Marka |
| `smcaa_renk` | nvarchar |  | Renk |
| `smcaa_beden` | nvarchar |  | Beden |
| `smcaa_model` | nvarchar |  | Model |
| `smcaa_kategori` | nvarchar |  | Kategori |
| `smcaa_sezon` | nvarchar |  | Sezon |
| `smcaa_tip_ismi` | nvarchar |  | Tip adı |
| `smcaa_sinif_ismi` | nvarchar |  | Sınıf adı |
| `smcaa_grup_ismi` | nvarchar |  | Grup adı |
| `smcaa_cari_grup_ismi` | nvarchar |  | Cari grup adı |
| `smcaa_cari_bolge_ismi` | nvarchar |  | Cari bölge adı |
| `smcaa_cari_sektor_ismi` | nvarchar |  | Cari sektör adı |
| `smcaa_sorumlu_ismi` | nvarchar |  | Sorumlu adı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `smcaa_firma_no` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = smcaa_firma_no` |
| `smcaa_depo_no` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | `dep_no = smcaa_depo_no` |
| `smcaa_proje_kodu` | [`PROJELER`](08-muhasebe.md#projeler) | `pro_kodu = smcaa_proje_kodu` |
| `smcaa_cari_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | `cari_kod = smcaa_cari_kodu` |
| `smcaa_ciro_cari_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | `cari_kod = smcaa_ciro_cari_kodu` |

## STOK_MUSTERI_GRUP_SATIS_KARLILIK_KUPU

Stok ve müşteri grubuna göre satış kârlılığı analiz küpü

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `smgska_server` | nvarchar |  | Sunucu adı |
| `smgska_veritabani_kodu` | nvarchar |  | Veritabanı kodu |
| `smgska_veritabani_adi` | nvarchar |  | Veritabanı adı |
| `smgska_firma_no` | int |  | Firma numarası |
| `smgska_firma_adi` | nvarchar |  | Firma adı |
| `smgska_sube_no` | int |  | Şube numarası |
| `smgska_sube_adi` | nvarchar |  | Şube adı |
| `smgska_tarihi` | datetime |  | Tarih |
| `smgska_yil` | nvarchar |  | Yıl |
| `smgska_ay` | nvarchar |  | Ay |
| `smgska_hafta` | nvarchar |  | Hafta |
| `smgska_gun` | nvarchar |  | Gün |
| `smgska_hareket_kodu` | nvarchar |  | Hareket kodu |
| `smgska_hareket_ismi` | nvarchar |  | Hareket adı |
| `smgska_evrak_isim` | nvarchar |  | Evrak adı |
| `smgska_hareket_cins` | nvarchar |  | Hareket cinsi |
| `smgska_ticaret_tip` | nvarchar |  | Ticaret tipi |
| `smgska_depo_no` | int |  | Depo numarası |
| `smgska_depo_ismi` | nvarchar |  | Depo adı |
| `smgska_cari_srmmrk_kodu` | nvarchar |  | Cari sorumluluk merkezi kodu |
| `smgska_cari_srmmrk_ismi` | nvarchar |  | Cari sorumluluk merkezi adı |
| `smgska_hareket_srmmrk_kodu` | nvarchar |  | Hareket sorumluluk merkezi kodu |
| `smgska_hareket_srmmrk_ismi` | nvarchar |  | Hareket sorumluluk merkezi adı |
| `smgska_proje_kodu` | nvarchar |  | Proje kodu |
| `smgska_proje_ismi` | nvarchar |  | Proje adı |
| `smgska_cari_kodu` | nvarchar |  | Cari kodu |
| `smgska_cari_ismi` | nvarchar |  | Cari adı |
| `smgska_faturalandi_fl` | bit |  | Faturalandıysa 1 |
| `smgska_miktar` | float |  | Miktar |
| `smgska_miktar2` | float |  | 2. miktar |
| `smgska_miktar3` | float |  | 3. miktar |
| `smgska_miktar4` | float |  | 4. miktar |
| `smgska_bagimsiz_miktar` | float |  | İade işaretinden bağımsız miktar |
| `smgska_satis_carpan` | float |  | Satış çarpanı |
| `smgska_deger_farki_carpan` | float |  | Değer farkı çarpanı |
| `smgska_ana_doviz_tutar` | float |  | Ana döviz tutarı |
| `smgska_alt_doviz_tutar` | float |  | Alternatif döviz tutarı |
| `smgska_ana_doviz_vergili_tutar` | float |  | Ana döviz vergili tutarı |
| `smgska_alt_doviz_vergili_tutar` | float |  | Alternatif döviz vergili tutarı |
| `smgska_ana_doviz_iskonto` | float |  | Ana döviz iskontosu |
| `smgska_alt_doviz_iskonto` | float |  | Alternatif döviz iskontosu |
| `smgska_ana_doviz_masraf` | float |  | Ana döviz masrafı |
| `smgska_alt_doviz_masraf` | float |  | Alternatif döviz masrafı |
| `smgska_ana_doviz_maliyet` | float |  | Ana döviz maliyeti |
| `smgska_alt_doviz_maliyet` | float |  | Alternatif döviz maliyeti |
| `smgska_ana_grup` | nvarchar |  | Ana grup |
| `smgska_alt_grup` | nvarchar |  | Alt grup |
| `smgska_saglayici` | nvarchar |  | Tedarikçi |
| `smgska_reyon` | nvarchar |  | Reyon |
| `smgska_uretici` | nvarchar |  | Üretici |
| `smgska_sektor` | nvarchar |  | Sektör |
| `smgska_urun_sorumlusu` | nvarchar |  | Ürün sorumlusu |
| `smgska_muhasebe_grubu` | nvarchar |  | Muhasebe grubu |
| `smgska_ambalaj` | nvarchar |  | Ambalaj |
| `smgska_kalite_kontrol` | nvarchar |  | Kalite kontrol kodu |
| `smgska_marka` | nvarchar |  | Marka |
| `smgska_renk` | nvarchar |  | Renk |
| `smgska_beden` | nvarchar |  | Beden |
| `smgska_model` | nvarchar |  | Model |
| `smgska_kategori` | nvarchar |  | Kategori |
| `smgska_sezon` | nvarchar |  | Sezon |
| `smgska_cari_grup_ismi` | nvarchar |  | Cari grup adı |
| `smgska_cari_bolge_ismi` | nvarchar |  | Cari bölge adı |
| `smgska_cari_sektor_ismi` | nvarchar |  | Cari sektör adı |
| `smgska_sorumlu_ismi` | nvarchar |  | Sorumlu adı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `smgska_firma_no` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = smgska_firma_no` |
| `smgska_depo_no` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | `dep_no = smgska_depo_no` |
| `smgska_proje_kodu` | [`PROJELER`](08-muhasebe.md#projeler) | `pro_kodu = smgska_proje_kodu` |
| `smgska_cari_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | `cari_kod = smgska_cari_kodu` |

## ETIKET

Etiketi basılacak stokların listesi

**Birincil anahtar:** `te_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `te_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `te_StokKodu` | nvarchar |  | Stok kodu |
| `te_RenkPntr` | tinyint |  | Renk sırası |
| `te_BedenPntr` | tinyint |  | Beden sırası |
| `te_EtiketMiktari` | int |  | Etiket miktarı |
| `te_nedeni` | tinyint |  | Nedeni |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `te_StokKodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | `sto_kod = te_StokKodu` |

## ETIKETBAS

Etiket basım evrakları

**Birincil anahtar:** `Etkb_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Etkb_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `Etkb_evrakno_seri` | nvarchar |  | Evrak serisi |
| `Etkb_evrakno_sira` | int |  | Evrak sıra numarası |
| `Etkb_evrak_tarihi` | datetime |  | Evrak tarihi |
| `Etkb_aciklama` | nvarchar |  | Açıklama |
| `Etkb_satirno` | int |  | Satır numarası |
| `Etkb_belge_no` | nvarchar |  | Belge numarası |
| `Etkb_belge_tarih` | datetime |  | Belge tarihi |
| `Etkb_EtiketTip` | tinyint |  | Etiket tipi |
| `Etkb_BasimTipi` | tinyint |  | Basım tipi |
| `Etkb_BasimAdet` | smallint |  | Basım adedi |
| `Etkb_DepoNo` | int |  | Depo numarası |
| `Etkb_StokKodu` | nvarchar |  | Stok kodu |
| `Etkb_RenkNo` | int |  | Renk sırası |
| `Etkb_BedenNo` | int |  | Beden numarası |
| `Etkb_Barkodu` | nvarchar |  | Barkod |
| `Etkb_BasilacakMiktar` | smallint |  | Basılacak etiket sayısı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Etkb_DepoNo` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | `dep_no = Etkb_DepoNo` |
| `Etkb_StokKodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | `sto_kod = Etkb_StokKodu` |

## ILISKILER

Cari hesaplarla yapılan görüşme ve ilişki kayıtları

**Birincil anahtar:** `il_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `il_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `il_baszaman` | datetime |  | Başlangıç zamanı |
| `il_bitzaman` | datetime |  | Bitiş zamanı |
| `il_sorumlu_personel` | nvarchar |  | Sorumlu personel |
| `il_iliski_tipi` | tinyint |  | İlişki tipi |
| `il_carikodu` | nvarchar |  | Cari kodu |
| `il_adres_no` | int |  | Adres numarası |
| `il_yetkili_uid` | uniqueidentifier |  | Cari yetkilisinin anahtarı |
| `il_yetkiliadi` | nvarchar |  | Yetkili adı |
| `il_yer` | nvarchar |  | Yer |
| `il_konu` | nvarchar |  | Konu |
| `il_refno` | nvarchar |  | Referans numarası |
| `il_projekodu` | nvarchar |  | Proje kodu |
| `il_oncelik` | tinyint |  | Öncelik |
| `il_cari_tipi` | tinyint |  | Cari tipi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `il_carikodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | `cari_kod = il_carikodu` |
| `il_yetkili_uid` | [`CARI_HESAP_YETKILILERI`](01-cari-hesaplar.md#cari_hesap_yetkilileri) | `mye_Guid = il_yetkili_uid` |
| `il_projekodu` | [`PROJELER`](08-muhasebe.md#projeler) | `pro_kodu = il_projekodu` |

## PCARIHAR

Kasadan (POS) aktarılan satış fişleri

**Birincil anahtar:** `po_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `po_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `po_firmano` | int |  | Firma numarası |
| `po_subeno` | int |  | Şube numarası |
| `po_KasaKodu` | nvarchar |  | Kasa kodu |
| `po_BelgeNo` | int |  | Belge numarası |
| `po_KasiyerKodu` | nvarchar |  | Kasiyer kodu |
| `po_BelgeTarihi` | datetime |  | Belge tarihi |
| `po_BelgeToplam` | float |  | Belge toplamı |
| `po_VerMtrh0` | float |  | 0. vergi oranının matrahı |
| `po_VerMtrh1` | float |  | 1. vergi oranının matrahı |
| `po_VerMtrh2` | float |  | 2. vergi oranının matrahı |
| `po_VerMtrh3` | float |  | 3. vergi oranının matrahı |
| `po_VerMtrh4` | float |  | 4. vergi oranının matrahı |
| `po_VerMtrh5` | float |  | 5. vergi oranının matrahı |
| `po_VerMtrh6` | float |  | 6. vergi oranının matrahı |
| `po_VerMtrh7` | float |  | 7. vergi oranının matrahı |
| `po_VerMtrh8` | float |  | 8. vergi oranının matrahı |
| `po_VerMtrh9` | float |  | 9. vergi oranının matrahı |
| `po_VerMtrh10` | float |  | 10. vergi oranının matrahı |
| `po_Vergi1` | float |  | 1. vergi |
| `po_Vergi2` | float |  | 2. vergi |
| `po_Vergi3` | float |  | 3. vergi |
| `po_Vergi4` | float |  | 4. vergi |
| `po_Vergi5` | float |  | 5. vergi |
| `po_Vergi6` | float |  | 6. vergi |
| `po_Vergi7` | float |  | 7. vergi |
| `po_Vergi8` | float |  | 8. vergi |
| `po_Vergi9` | float |  | 9. vergi |
| `po_Vergi10` | float |  | 10. vergi |
| `po_Fisfatura` | tinyint |  | Fiş mi fatura mı olduğu |
| `po_Pozisyon` | tinyint |  | Pozisyon |
| `po_CariKodu` | nvarchar |  | Cari kodu |
| `po_Yuvarlama` | float |  | Yuvarlama tutarı |
| `po_Odm_AnaDtut1` | float |  | 1. ödemenin ana döviz tutarı (1-50 arası numaralı alanlar) |
| `po_Odm_OrjDtut1` | float |  | 1. ödemenin orijinal döviz tutarı (1-50 arası numaralı alanlar) |
| `po_OdemeNo1` | tinyint |  | 1. ödeme numarası |
| `po_OdemeNo2` | tinyint |  | 2. ödeme numarası |
| `po_OdemeNo3` | tinyint |  | 3. ödeme numarası |
| `po_OdemeNo4` | tinyint |  | 4. ödeme numarası |
| `po_OdemeNo5` | tinyint |  | 5. ödeme numarası |
| `po_OdemeNo6` | tinyint |  | 6. ödeme numarası |
| `po_ProvizyonKodu1` | nvarchar |  | 1. provizyon kodu |
| `po_ProvizyonKodu2` | nvarchar |  | 2. provizyon kodu |
| `po_ProvizyonKodu3` | nvarchar |  | 3. provizyon kodu |
| `po_ProvizyonKodu4` | nvarchar |  | 4. provizyon kodu |
| `po_ProvizyonKodu5` | nvarchar |  | 5. provizyon kodu |
| `po_ProvizyonKodu6` | nvarchar |  | 6. provizyon kodu |
| `po_ProvizyonTutari1` | float |  | 1. provizyon tutarı |
| `po_ProvizyonTutari2` | float |  | 2. provizyon tutarı |
| `po_ProvizyonTutari3` | float |  | 3. provizyon tutarı |
| `po_ProvizyonTutari4` | float |  | 4. provizyon tutarı |
| `po_ProvizyonTutari5` | float |  | 5. provizyon tutarı |
| `po_ProvizyonTutari6` | float |  | 6. provizyon tutarı |
| `po_Tahsilat_evrakno_seri` | nvarchar |  | Tahsilat evrak serisi |
| `po_Tahsilat_evrakno_sira` | int |  | Tahsilat evrak sıra numarası |
| `po_Tahsilat_Tutari` | float |  | Tahsilat tutarı |
| `po_ParaUstuOdemeTipi` | tinyint |  | Para üstünün ödeme tipi |
| `po_ParaUstuAnaDtut` | float |  | Para üstü, ana döviz |
| `po_ParaUstuOrjDtut` | float |  | Para üstü, orijinal döviz |
| `po_EvrakID` | nvarchar |  | Evrak kimlik numarası |
| `po_AdresNo` | int |  | Sevk adresinin sıra numarası |
| `po_EArsivSeri` | nvarchar |  | e-Arşiv serisi |
| `po_EArsivSira` | int |  | e-Arşiv sırası |
| `po_ZNo` | int |  | Z raporu numarası |
| `po_FNo` | int |  | Fiş numarası |
| `po_EJNo` | int |  | Elektronik kayıt ünitesi (EKÜ) numarası |
| `po_OKCEvrakID` | nvarchar |  | Yazarkasa evrak kimliği |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `po_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = po_firmano` |
| `po_CariKodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | `cari_kod = po_CariKodu` |

## POS_ONLINE_TRANSFER_LOGLARI

Kasalara yapılan çevrimiçi aktarımların kaydı

**Birincil anahtar:** `potl_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `potl_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `potl_tarih` | datetime |  | Tarih |
| `potl_depo_no` | smallint |  | Depo numarası |
| `potl_normal_iade` | tinyint |  | 0 normal, 1 iade |
| `potl_son_recno` | int |  | Aktarılan son kaydın numarası |
| `potl_son_efat_recno` | int |  | Aktarılan son e-Fatura kaydının numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `potl_depo_no` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | `dep_no = potl_depo_no` |

## POZISYON_BAYRAKLARI

Stokun satış, sipariş ve mal kabul durumunu belirleyen bayraklar

**Birincil anahtar:** `pb_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `pb_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `pb_kod` | nvarchar |  | Kod |
| `pb_ismi` | nvarchar |  | Ad |
| `pb_detay_takip` | tinyint |  | Detay takibi yapılacak mı |
| `pb_satis_dursun` | tinyint |  | Satış durdurulacak mı |
| `pb_siparis_dursun` | tinyint |  | Sipariş durdurulacak mı |
| `pb_malkabul_dursun` | tinyint |  | Mal kabul durdurulacak mı |
| `pb_malkabul_gun1` | bit |  | Haftanın 1. günü mal kabul yapılıyorsa 1 |
| `pb_malkabul_gun2` | bit |  | Haftanın 2. günü mal kabul yapılıyorsa 1 |
| `pb_malkabul_gun3` | bit |  | Haftanın 3. günü mal kabul yapılıyorsa 1 |
| `pb_malkabul_gun4` | bit |  | Haftanın 4. günü mal kabul yapılıyorsa 1 |
| `pb_malkabul_gun5` | bit |  | Haftanın 5. günü mal kabul yapılıyorsa 1 |
| `pb_malkabul_gun6` | bit |  | Haftanın 6. günü mal kabul yapılıyorsa 1 |
| `pb_malkabul_gun7` | bit |  | Haftanın 7. günü mal kabul yapılıyorsa 1 |
| `pb_siparis_gun1` | bit |  | Haftanın 1. günü sipariş veriliyorsa 1 |
| `pb_siparis_gun2` | bit |  | Haftanın 2. günü sipariş veriliyorsa 1 |
| `pb_siparis_gun3` | bit |  | Haftanın 3. günü sipariş veriliyorsa 1 |
| `pb_siparis_gun4` | bit |  | Haftanın 4. günü sipariş veriliyorsa 1 |
| `pb_siparis_gun5` | bit |  | Haftanın 5. günü sipariş veriliyorsa 1 |
| `pb_siparis_gun6` | bit |  | Haftanın 6. günü sipariş veriliyorsa 1 |
| `pb_siparis_gun7` | bit |  | Haftanın 7. günü sipariş veriliyorsa 1 |
| `pb_yer_kod` | nvarchar |  | Yer kodu |
| `pb_pasif_fl` | bit |  | Pasifse 1 |
| `pb_etiket_bas` | tinyint |  | Etiket basılacak mı |
| `pb_raf_etiketli` | tinyint |  | Raf etiketi var mı |
| `pb_RafOmru` | smallint |  | Raf ömrü |

## SHOP_PROMOSYON_SORGULARI

Mağaza promosyonlarında kullanılan sorgular

**Birincil anahtar:** `prq_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `prq_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `prq_kodu` | nvarchar |  | Kod |
| `prq_ismi` | nvarchar |  | Ad |
| `prq_tipi` | tinyint |  | Tip |
| `prq_pos_tipleri` | tinyint |  | POS tipleri |
| `prq_ozellikler` | tinyint |  | Özellikler |

# Kira, AVM ve Akaryakıt İstasyonu Modülü

[← Ana sayfa](../README.md) · 28 tablo

Alan adları ve tipleri herkese açık bir tablo listesinden alındı, açıklamalar bu rehber için yazıldı. Çok sayıda numaralı alanı olan tablolarda her dizinin yalnızca ilk alanı gösterilir.
| Tablo | Açıklama | Alan |
|---|---|---|
| [`KIRA_TANIMLARI`](#kira_tanimlari) | Kira tanımları | 27 |
| [`SITE_TANIMLARI`](#site_tanimlari) | Site tanımları | 7 |
| [`BLOK_TANIMLARI`](#blok_tanimlari) | Blok tanımları | 4 |
| [`KAT_TANIMLARI`](#kat_tanimlari) | Kat tanımları | 5 |
| [`BAGIMSIZ_BOLUM_TANIMLARI`](#bagimsiz_bolum_tanimlari) | Bağımsız bölüm (daire, dükkân) tanımları | 16 |
| [`GIDER_KATILIM_SOZLESMELERI`](#gider_katilim_sozlesmeleri) | Ortak gidere katılım sözleşmeleri | 25 |
| [`KIRALAMA_TALEP_HAREKETLERI`](#kiralama_talep_hareketleri) | Kiralama talepleri | 25 |
| [`KIRALAMA_TEKLIF_HAREKETLERI`](#kiralama_teklif_hareketleri) | Kiralama teklifleri | 32 |
| [`KIRALAMA_TEKLIF_REVIZYONLARI`](#kiralama_teklif_revizyonlari) | Kiralama tekliflerinin revizyonları | 20 |
| [`KIRALAMA_SEVK_HAREKETLERI`](#kiralama_sevk_hareketleri) | Kiralanan malların sevkleri | 22 |
| [`KIRALAMA_MMO_TANIMLARI`](#kiralama_mmo_tanimlari) | Kiralamada kullanılan MMO tanımları | 15 |
| [`AVMKIRA_TANIMLARI`](#avmkira_tanimlari) | AVM kira tanımları | 56 |
| [`AVMKIRA_ARTISLARI`](#avmkira_artislari) | AVM kira artışları | 5 |
| [`AVMKIRA_ODEMELERI`](#avmkira_odemeleri) | AVM kira ödemeleri | 11 |
| [`AVMCIRO_TANIMLARI`](#avmciro_tanimlari) | AVM ciro tanımları | 64 |
| [`AVM_CIRO_HAREKETLERI`](#avm_ciro_hareketleri) | AVM mağazalarının ciro kayıtları | 15 |
| [`AVM_CARI_HASILAT_HAREKETLERI`](#avm_cari_hasilat_hareketleri) | AVM kiracılarının hasılat kayıtları | 34 |
| [`AVMKAPI_TANIMLARI`](#avmkapi_tanimlari) | AVM kapıları | 7 |
| [`AVMKAPI_HAREKETLERI`](#avmkapi_hareketleri) | AVM kapı geçiş kayıtları | 6 |
| [`AVM_SAYACLARI`](#avm_sayaclari) | AVM sayaçları | 11 |
| [`AVM_SAYAC_HAREKETLERI`](#avm_sayac_hareketleri) | AVM sayaç okumaları | 18 |
| [`ISTASYON_ADALARI`](#istasyon_adalari) | İstasyondaki pompa adaları | 4 |
| [`ISTASYON_SAYACLARI`](#istasyon_sayaclari) | İstasyon sayaçları | 12 |
| [`ISTASYON_SAYAC_HAREKETLERI`](#istasyon_sayac_hareketleri) | İstasyon sayaç okumaları | 10 |
| [`ISTASYON_SAYAC_HAREKET_DETAYLARI`](#istasyon_sayac_hareket_detaylari) | Sayaç okumalarının ayrıntıları | 33 |
| [`ISTASYON_VARDIYA_CALISANLARI`](#istasyon_vardiya_calisanlari) | Vardiyada çalışanlar | 18 |
| [`ISTASYON_VARDIYA_SATISLARI`](#istasyon_vardiya_satislari) | Vardiya satışları | 9 |
| [`ISTASYON_VARDIYA_TAHSILATLARI`](#istasyon_vardiya_tahsilatlari) | Vardiya tahsilatları | 13 |

## KIRA_TANIMLARI

Kira tanımları

**Birincil anahtar:** `kr_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `kr_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `kr_firma_no` | int |  | Firma numarası |
| `kr_sube_no` | int |  | Şube numarası |
| `kr_kira_no` | int |  | Kira numarası |
| `kr_muhtasar_grup_kodu` | nvarchar |  | Muhtasar grup kodu |
| `kr_unvan` | nvarchar |  | Unvan |
| `kr_hesap_kodu` | nvarchar |  | Hesap kodu |
| `kr_tutar` | float |  | Tutar |
| `kr_isltip` | tinyint |  | İşlem tipi |
| `kr_ozel_mah_kodu` | nvarchar |  | Özel mahsup kodu |
| `kr_vergi_kimlik_no` | nvarchar |  | Vergi kimlik numarası |
| `kr_cadde` | nvarchar |  | Cadde |
| `kr_mahalle` | nvarchar |  | Mahalle |
| `kr_sokak` | nvarchar |  | Sokak |
| `kr_Semt` | nvarchar |  | Semt |
| `kr_Apt_No` | nvarchar |  | Apartman numarası |
| `kr_Daire_No` | nvarchar |  | Daire numarası |
| `kr_posta_kodu` | nvarchar |  | Posta kodu |
| `kr_ilce` | nvarchar |  | İlçe |
| `kr_il` | nvarchar |  | İl |
| `kr_ulke` | nvarchar |  | Ülke |
| `kr_adres_no` | nvarchar |  | Adres numarası |
| `kr_vergi_dairesi_kodu` | nvarchar |  | Vergi dairesi kodu |
| `kr_vergi_orani` | float |  | Vergi oranı |
| `kr_tckimlik_no` | nvarchar |  | T.C. kimlik numarası; kişisel veridir |
| `kr_baslangictarihi` | datetime |  | Başlangıç tarihi |
| `kr_bitistarihi` | datetime |  | Bitiş tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `kr_firma_no` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = kr_firma_no` |
| `kr_muhtasar_grup_kodu` | [`MUHTASAR_GRUPLARI`](19-muhasebe-vergi-ve-ufrs-ek.md#muhtasar_gruplari) | `mg_kodu = kr_muhtasar_grup_kodu` |
| `kr_hesap_kodu` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | `muh_hesap_kod = kr_hesap_kodu` |
| `kr_ozel_mah_kodu` | [`OZEL_MAHSUP_TANIMLARI`](19-muhasebe-vergi-ve-ufrs-ek.md#ozel_mahsup_tanimlari) | `mh_OzMahkodu = kr_ozel_mah_kodu` |

## SITE_TANIMLARI

Site tanımları

**Birincil anahtar:** `site_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `site_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `site_kod` | nvarchar |  | Kod |
| `site_ismi` | nvarchar |  | Ad |
| `site_otoparkacikalan` | float |  | Otopark açık alanı |
| `site_otoparkkapalialan` | float |  | Otopark kapalı alanı |
| `site_toplamacikalan` | float |  | Toplam açık alanı |
| `site_toplamkapalialan` | float |  | Toplam kapalı alanı |

## BLOK_TANIMLARI

Blok tanımları

**Birincil anahtar:** `blok_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `blok_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `blok_sitekod` | nvarchar |  | Site kodu |
| `blok_kod` | nvarchar |  | Kod |
| `blok_ismi` | nvarchar |  | Ad |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `blok_sitekod` | [`SITE_TANIMLARI`](#site_tanimlari) | `site_kod = blok_sitekod` |

## KAT_TANIMLARI

Kat tanımları

**Birincil anahtar:** `kat_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `kat_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `kat_sitekod` | nvarchar |  | Site kodu |
| `kat_blokkod` | nvarchar |  | Blok kodu |
| `kat_kod` | nvarchar |  | Kod |
| `kat_ismi` | nvarchar |  | Ad |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `kat_sitekod` | [`SITE_TANIMLARI`](#site_tanimlari) | `site_kod = kat_sitekod` |
| `kat_blokkod` | [`BLOK_TANIMLARI`](#blok_tanimlari) | `blok_kod = kat_blokkod` |

## BAGIMSIZ_BOLUM_TANIMLARI

Bağımsız bölüm (daire, dükkân) tanımları

**Birincil anahtar:** `blm_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `blm_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `blm_sitekod` | nvarchar |  | Site kodu |
| `blm_blokkod` | nvarchar |  | Blok kodu |
| `blm_katkod` | nvarchar |  | Kat kodu |
| `blm_kod` | nvarchar |  | Kod |
| `blm_ismi` | nvarchar |  | Ad |
| `blm_acikkapali` | tinyint |  | Açık mı kapalı mı olduğu |
| `blm_turu` | tinyint |  | Tür |
| `blm_iccephe` | float |  | İç cephe |
| `blm_discephe` | float |  | Dış cephe |
| `blm_vitrinsinifi` | float |  | Vitrin sınıfı |
| `blm_brutalan` | float |  | Brüt alan |
| `blm_netalan` | float |  | Net alan |
| `blm_Cinsi` | tinyint |  | Cins |
| `blm_KiraHizmetKodu` | nvarchar |  | Kira hizmet kodu |
| `blm_OrtakGiderHizmetKodu` | nvarchar |  | Ortak gider hizmet kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `blm_sitekod` | [`SITE_TANIMLARI`](#site_tanimlari) | `site_kod = blm_sitekod` |
| `blm_blokkod` | [`BLOK_TANIMLARI`](#blok_tanimlari) | `blok_kod = blm_blokkod` |
| `blm_katkod` | [`KAT_TANIMLARI`](#kat_tanimlari) | `kat_kod = blm_katkod` |
| `blm_KiraHizmetKodu` | [`HIZMET_HESAPLARI`](10-hizmet-masraf-demirbas.md#hizmet_hesaplari) | `hiz_kod = blm_KiraHizmetKodu` |
| `blm_OrtakGiderHizmetKodu` | [`HIZMET_HESAPLARI`](10-hizmet-masraf-demirbas.md#hizmet_hesaplari) | `hiz_kod = blm_OrtakGiderHizmetKodu` |

## GIDER_KATILIM_SOZLESMELERI

Ortak gidere katılım sözleşmeleri

**Birincil anahtar:** `gks_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `gks_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `gks_firmano` | int |  | Firma numarası |
| `gks_subeno` | int |  | Şube numarası |
| `gks_evraktarihi` | datetime |  | Evrak tarihi |
| `gks_evrakseri` | nvarchar |  | Evrak serisi |
| `gks_evraksira` | int |  | Evrak sıra numarası |
| `gks_evraksatir` | int |  | Satır numarası |
| `gks_carikodu` | nvarchar |  | Cari kodu |
| `gks_grupno` | tinyint |  | Grup numarası |
| `gks_carisrmmrk` | nvarchar |  | Cari sorumluluk merkezi |
| `gks_proje` | nvarchar |  | Proje |
| `gks_hizmetkodu` | nvarchar |  | Hizmet kodu |
| `gks_srmmrkkodu` | nvarchar |  | Sorumluluk merkezi kodu |
| `gks_gecerliliktarihi` | datetime |  | Geçerlilik tarihi |
| `gks_aciklama` | nvarchar |  | Açıklama |
| `gks_tipi` | tinyint |  | Tip |
| `gks_miktar` | float |  | Miktar |
| `gks_karorani` | float |  | Kâr oranı |
| `gks_sabittutar` | float |  | Sabit tutar |
| `gks_dagitimanahtari` | nvarchar |  | Dağıtım anahtarı |
| `gks_mintutar` | float |  | En az tutar |
| `gks_maxtutar` | float |  | En çok tutar |
| `gks_opno` | int |  | Ödeme planı numarası |
| `gks_kesfatseri` | nvarchar |  | Kesilen fatura serisi |
| `gks_kesfatsira` | int |  | Kesilen fatura sırası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `gks_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = gks_firmano` |
| `gks_carikodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | `cari_kod = gks_carikodu` |
| `gks_carisrmmrk` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | `som_kod = gks_carisrmmrk` |
| `gks_proje` | [`PROJELER`](08-muhasebe.md#projeler) | `pro_kodu = gks_proje` |
| `gks_hizmetkodu` | [`HIZMET_HESAPLARI`](10-hizmet-masraf-demirbas.md#hizmet_hesaplari) | `hiz_kod = gks_hizmetkodu` |
| `gks_srmmrkkodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | `som_kod = gks_srmmrkkodu` |
| `gks_opno` | [`ODEME_PLANLARI`](02-cari-hareketler.md#odeme_planlari) | `odp_no = gks_opno` |

## KIRALAMA_TALEP_HAREKETLERI

Kiralama talepleri

**Birincil anahtar:** `ktlp_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ktlp_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `ktlp_firmano` | int |  | Firma numarası |
| `ktlp_subeno` | int |  | Şube numarası |
| `ktlp_tarihi` | datetime |  | Tarih |
| `ktlp_evrakno_seri` | nvarchar |  | Evrak serisi |
| `ktlp_evrakno_sira` | int |  | Evrak sıra numarası |
| `ktlp_satirno` | int |  | Satır numarası |
| `ktlp_belgeno` | nvarchar |  | Belge numarası |
| `ktlp_belge_tarihi` | datetime |  | Belge tarihi |
| `ktlp_cari_kodu` | nvarchar |  | Cari kodu |
| `ktlp_talep_gelis_sekli` | tinyint |  | Talep geliş şekli |
| `ktlp_aciklama` | nvarchar |  | Açıklama |
| `ktlp_adres_no` | int |  | Adres numarası |
| `ktlp_temsilci_kodu` | nvarchar |  | Temsilci kodu |
| `ktlp_yetkili_uid` | uniqueidentifier |  | Cari yetkilisinin anahtarı |
| `ktlp_hareket_tipi` | tinyint |  | Hareket tipi |
| `ktlp_hareket_kodu` | nvarchar |  | Hareket kodu |
| `ktlp_satir_aciklama` | nvarchar |  | Satır açıklaması |
| `ktlp_kiralama_suresi` | int |  | Kiralama süresi |
| `ktlp_miktari` | int |  | Miktar |
| `ktlp_talep_durumu` | tinyint |  | Talep durumu |
| `ktlp_kapama_nedeni_kodu` | nvarchar |  | Kapama nedeni kodu |
| `ktlp_sip_uid` | uniqueidentifier |  | Bağlı sipariş satırının anahtarı |
| `ktlp_onaylayan_kul_no` | smallint |  | Onaylayan kullanıcı numarası |
| `ktlp_cagrilabilir_fl` | bit |  | Başka evraktan çağrılabiliyorsa 1 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ktlp_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = ktlp_firmano` |
| `ktlp_cari_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | `cari_kod = ktlp_cari_kodu` |
| `ktlp_temsilci_kodu` | [`CARI_PERSONEL_TANIMLARI`](01-cari-hesaplar.md#cari_personel_tanimlari) | `cari_per_kod = ktlp_temsilci_kodu` |
| `ktlp_yetkili_uid` | [`CARI_HESAP_YETKILILERI`](01-cari-hesaplar.md#cari_hesap_yetkilileri) | `mye_Guid = ktlp_yetkili_uid` |
| `ktlp_kapama_nedeni_kodu` | [`KAPAMA_NEDENLERI_TANIMLARI`](15-diger-tablolar.md#kapama_nedenleri_tanimlari) | `Kpm_kod = ktlp_kapama_nedeni_kodu` |
| `ktlp_sip_uid` | [`SIPARISLER`](06-siparis-ve-teklif.md#siparisler) | `sip_Guid = ktlp_sip_uid` |
| `ktlp_onaylayan_kul_no` | [`KULLANICILAR`](14-genel-tanimlar.md#kullanicilar) | `User_no = ktlp_onaylayan_kul_no` |

## KIRALAMA_TEKLIF_HAREKETLERI

Kiralama teklifleri

**Birincil anahtar:** `ktkf_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ktkf_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `ktkf_firmano` | int |  | Firma numarası |
| `ktkf_subeno` | int |  | Şube numarası |
| `ktkf_tarihi` | datetime |  | Tarih |
| `ktkf_evrakno_seri` | nvarchar |  | Evrak serisi |
| `ktkf_evrakno_sira` | int |  | Evrak sıra numarası |
| `ktkf_satirno` | int |  | Satır numarası |
| `ktkf_revizyonno` | int |  | Revizyon numarası |
| `ktkf_belgeno` | nvarchar |  | Belge numarası |
| `ktkf_belge_tarihi` | datetime |  | Belge tarihi |
| `ktkf_cari_kodu` | nvarchar |  | Cari kodu |
| `ktkf_doviz_cinsi` | tinyint |  | Döviz cinsi |
| `ktkf_aciklama` | nvarchar |  | Açıklama |
| `ktkf_adres_no` | int |  | Adres numarası |
| `ktkf_depono` | int |  | Depo numarası |
| `ktkf_temsilci_kodu` | nvarchar |  | Temsilci kodu |
| `ktkf_yetkili_uid` | uniqueidentifier |  | Cari yetkilisinin anahtarı |
| `ktkf_opno` | int |  | Ödeme planı numarası |
| `ktkf_hareket_tipi` | tinyint |  | Hareket tipi |
| `ktkf_hareket_kodu` | nvarchar |  | Hareket kodu |
| `ktkf_seri_no` | nvarchar |  | Seri numarası |
| `ktkf_kiralama_suresi` | int |  | Kiralama süresi |
| `ktkf_miktari` | float |  | Miktar |
| `ktkf_gunluk_liste_fiyati` | float |  | Günlük liste fiyatı |
| `ktkf_haftalik_liste_fiyati` | float |  | Haftalık liste fiyatı |
| `ktkf_aylik_liste_fiyati` | float |  | Aylık liste fiyatı |
| `ktkf_isktutari` | float |  | İskonto tutarı |
| `ktkf_tutar` | float |  | Tutar |
| `ktkf_satir_aciklama` | nvarchar |  | Satır açıklaması |
| `ktkf_ktlp_uid` | uniqueidentifier |  | Kiralama talebinin anahtarı |
| `ktkf_teklif_durumu` | bit |  | Teklif durumu |
| `ktkf_kapama_nedeni_kodu` | nvarchar |  | Kapama nedeni kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ktkf_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = ktkf_firmano` |
| `ktkf_cari_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | `cari_kod = ktkf_cari_kodu` |
| `ktkf_depono` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | `dep_no = ktkf_depono` |
| `ktkf_temsilci_kodu` | [`CARI_PERSONEL_TANIMLARI`](01-cari-hesaplar.md#cari_personel_tanimlari) | `cari_per_kod = ktkf_temsilci_kodu` |
| `ktkf_yetkili_uid` | [`CARI_HESAP_YETKILILERI`](01-cari-hesaplar.md#cari_hesap_yetkilileri) | `mye_Guid = ktkf_yetkili_uid` |
| `ktkf_opno` | [`ODEME_PLANLARI`](02-cari-hareketler.md#odeme_planlari) | `odp_no = ktkf_opno` |
| `ktkf_ktlp_uid` | [`KIRALAMA_TALEP_HAREKETLERI`](#kiralama_talep_hareketleri) | `ktlp_Guid = ktkf_ktlp_uid` |
| `ktkf_kapama_nedeni_kodu` | [`KAPAMA_NEDENLERI_TANIMLARI`](15-diger-tablolar.md#kapama_nedenleri_tanimlari) | `Kpm_kod = ktkf_kapama_nedeni_kodu` |

## KIRALAMA_TEKLIF_REVIZYONLARI

Kiralama tekliflerinin revizyonları

**Birincil anahtar:** `ktrv_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ktrv_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `ktrv_firmano` | int |  | Firma numarası |
| `ktrv_subeno` | int |  | Şube numarası |
| `ktrv_tarihi` | datetime |  | Tarih |
| `ktrv_evrakno_seri` | nvarchar |  | Evrak serisi |
| `ktrv_evrakno_sira` | int |  | Evrak sıra numarası |
| `ktrv_revizyonno` | int |  | Revizyon numarası |
| `ktrv_satirno` | int |  | Satır numarası |
| `ktrv_hareket_tipi` | tinyint |  | Hareket tipi |
| `ktrv_hareket_kodu` | nvarchar |  | Hareket kodu |
| `ktrv_seri_no` | nvarchar |  | Seri numarası |
| `ktrv_kiralama_suresi` | int |  | Kiralama süresi |
| `ktrv_miktari` | int |  | Miktar |
| `ktrv_gunluk_liste_fiyati` | float |  | Günlük liste fiyatı |
| `ktrv_haftalik_liste_fiyati` | float |  | Haftalık liste fiyatı |
| `ktrv_aylik_liste_fiyati` | float |  | Aylık liste fiyatı |
| `ktrv_isktutari` | float |  | İskonto tutarı |
| `ktrv_tutar` | float |  | Tutar |
| `ktrv_satir_aciklama` | nvarchar |  | Satır açıklaması |
| `ktrv_ktlp_uid` | uniqueidentifier |  | Kiralama talebinin anahtarı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ktrv_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = ktrv_firmano` |
| `ktrv_ktlp_uid` | [`KIRALAMA_TALEP_HAREKETLERI`](#kiralama_talep_hareketleri) | `ktlp_Guid = ktrv_ktlp_uid` |

## KIRALAMA_SEVK_HAREKETLERI

Kiralanan malların sevkleri

**Birincil anahtar:** `ksvk_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ksvk_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `ksvk_firmano` | int |  | Firma numarası |
| `ksvk_subeno` | int |  | Şube numarası |
| `ksvk_tarihi` | datetime |  | Tarih |
| `ksvk_evrakno_seri` | nvarchar |  | Evrak serisi |
| `ksvk_evrakno_sira` | int |  | Evrak sıra numarası |
| `ksvk_satirno` | int |  | Satır numarası |
| `ksvk_belgeno` | nvarchar |  | Belge numarası |
| `ksvk_belge_tarihi` | datetime |  | Belge tarihi |
| `ksvk_cari_kodu` | nvarchar |  | Cari kodu |
| `ksvk_adres_no` | int |  | Adres numarası |
| `ksvk_kirakodu` | nvarchar |  | Kira kodu |
| `ksvk_giris_cikis` | tinyint |  | Giriş mi çıkış mı olduğu |
| `ksvk_depono` | int |  | Depo numarası |
| `ksvk_nakliye_cari_kodu` | nvarchar |  | Nakliye cari kodu |
| `ksvk_hareket_kodu` | nvarchar |  | Hareket kodu |
| `ksvk_seri_no` | nvarchar |  | Seri numarası |
| `ksvk_sevktarihi` | datetime |  | Sevk tarihi |
| `ksvk_satir_aciklama` | nvarchar |  | Satır açıklaması |
| `ksvk_khar_uid` | uniqueidentifier |  | Kiralama hareketinin anahtarı |
| `ksvk_kmsayac` | int |  | Kilometre sayacı |
| `ksvk_sis_uid` | uniqueidentifier |  | Servis iş emrinin anahtarı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ksvk_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = ksvk_firmano` |
| `ksvk_cari_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | `cari_kod = ksvk_cari_kodu` |
| `ksvk_depono` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | `dep_no = ksvk_depono` |
| `ksvk_nakliye_cari_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | `cari_kod = ksvk_nakliye_cari_kodu` |
| `ksvk_khar_uid` | [`KIRALAMA_HAREKETLERI`](15-diger-tablolar.md#kiralama_hareketleri) | `khar_Guid = ksvk_khar_uid` |
| `ksvk_sis_uid` | [`SERVIS_ISEMIRLERI`](15-diger-tablolar.md#servis_isemirleri) | `sis_Guid = ksvk_sis_uid` |

## KIRALAMA_MMO_TANIMLARI

Kiralamada kullanılan MMO tanımları

**Birincil anahtar:** `kmmo_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `kmmo_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `kmmo_rapor_tipi` | tinyint |  | Rapor tipi |
| `kmmo_rapor_kodu` | nvarchar |  | Rapor kodu |
| `kmmo_kontrol_tarihi` | datetime |  | Kontrol tarihi |
| `kmmo_rap_tarihi` | datetime |  | Rapor tarihi |
| `kmmo_rap_no` | nvarchar |  | Rapor numarası |
| `kmmo_gecerlilik_tarihi` | datetime |  | Geçerlilik tarihi |
| `kmmo_stok_kodu` | nvarchar |  | Stok kodu |
| `kmmo_cihaz_seri` | nvarchar |  | Cihaz seri numarası |
| `kmmo_carikodu` | nvarchar |  | Cari kodu |
| `kmmo_fatura_seri` | nvarchar |  | Fatura serisi |
| `kmmo_fatura_sira` | int |  | Fatura sıra numarası |
| `kmmo_fatura_tarihi` | datetime |  | Fatura tarihi |
| `kmmo_tutar` | float |  | Tutar |
| `kmmo_aciklama` | nvarchar |  | Açıklama |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `kmmo_stok_kodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | `sto_kod = kmmo_stok_kodu` |
| `kmmo_carikodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | `cari_kod = kmmo_carikodu` |

## AVMKIRA_TANIMLARI

AVM kira tanımları

**Birincil anahtar:** `Avmk_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Avmk_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `Avmk_kira_kodu` | nvarchar |  | Kira kodu |
| `Avmk_kira_ismi` | nvarchar |  | Kira adı |
| `Avmk_baslangictarihi` | datetime |  | Başlangıç tarihi |
| `Avmk_bitistarihi` | datetime |  | Bitiş tarihi |
| `Avmk_sozlesmetarihi` | datetime |  | Sözleşme tarihi |
| `Avmk_yertestarihi` | datetime |  | Yer teslim tarihi |
| `Avmk_kirayontemi` | tinyint |  | Kira yöntemi |
| `Avmk_srmrkkodu` | nvarchar |  | Sorumluluk merkezi kodu |
| `Avmk_Kiratan1kirablmkodu` | nvarchar |  | 1. kiralanan bölümün kodu |
| `Avmk_Kiratan2kirablmkodu` | nvarchar |  | 2. kiralanan bölümün kodu |
| `Avmk_Kiratan3kirablmkodu` | nvarchar |  | 3. kiralanan bölümün kodu |
| `Avmk_Kiratan4kirablmkodu` | nvarchar |  | 4. kiralanan bölümün kodu |
| `Avmk_Kiratan5kirablmkodu` | nvarchar |  | 5. kiralanan bölümün kodu |
| `Avmk_Kiratan1kirablmbrutalan` | float |  | 1. kiralanan bölümün brüt alanı |
| `Avmk_Kiratan2kirablmbrutalan` | float |  | 2. kiralanan bölümün brüt alanı |
| `Avmk_Kiratan3kirablmbrutalan` | float |  | 3. kiralanan bölümün brüt alanı |
| `Avmk_Kiratan4kirablmbrutalan` | float |  | 4. kiralanan bölümün brüt alanı |
| `Avmk_Kiratan5kirablmbrutalan` | float |  | 5. kiralanan bölümün brüt alanı |
| `Avmk_Kiratan1kirablmnetalan` | float |  | 1. kiralanan bölümün net alanı |
| `Avmk_Kiratan2kirablmnetalan` | float |  | 2. kiralanan bölümün net alanı |
| `Avmk_Kiratan3kirablmnetalan` | float |  | 3. kiralanan bölümün net alanı |
| `Avmk_Kiratan4kirablmnetalan` | float |  | 4. kiralanan bölümün net alanı |
| `Avmk_Kiratan5kirablmnetalan` | float |  | 5. kiralanan bölümün net alanı |
| `Avmk_Kiratan1kirablmkiratutari` | float |  | 1. kiralanan bölümün kira tutarı |
| `Avmk_Kiratan2kirablmkiratutari` | float |  | 2. kiralanan bölümün kira tutarı |
| `Avmk_Kiratan3kirablmkiratutari` | float |  | 3. kiralanan bölümün kira tutarı |
| `Avmk_Kiratan4kirablmkiratutari` | float |  | 4. kiralanan bölümün kira tutarı |
| `Avmk_Kiratan5kirablmkiratutari` | float |  | 5. kiralanan bölümün kira tutarı |
| `Avmk_Kiratan1kirablmkiradvzcinsi` | tinyint |  | 1. kiralanan bölümün kira dövizi |
| `Avmk_Kiratan2kirablmkiradvzcinsi` | tinyint |  | 2. kiralanan bölümün kira dövizi |
| `Avmk_Kiratan3kirablmkiradvzcinsi` | tinyint |  | 3. kiralanan bölümün kira dövizi |
| `Avmk_Kiratan4kirablmkiradvzcinsi` | tinyint |  | 4. kiralanan bölümün kira dövizi |
| `Avmk_Kiratan5kirablmkiradvzcinsi` | tinyint |  | 5. kiralanan bölümün kira dövizi |
| `Avmk_Kiratan1kirablmkiraperyodu` | tinyint |  | 1. kiralanan bölümün kira periyodu |
| `Avmk_Kiratan2kirablmkiraperyodu` | tinyint |  | 2. kiralanan bölümün kira periyodu |
| `Avmk_Kiratan3kirablmkiraperyodu` | tinyint |  | 3. kiralanan bölümün kira periyodu |
| `Avmk_Kiratan4kirablmkiraperyodu` | tinyint |  | 4. kiralanan bölümün kira periyodu |
| `Avmk_Kiratan5kirablmkiraperyodu` | tinyint |  | 5. kiralanan bölümün kira periyodu |
| `Avmk_brutalan` | float |  | Brüt alan |
| `Avmk_netalan` | float |  | Net alan |
| `Avmk_pesinkira` | float |  | Peşin kira |
| `Avmk_dvzcinsi` | tinyint |  | Döviz cinsi |
| `Avmk_asgkiraodemevadesi` | smallint |  | Asgari kiranın ödeme vadesi |
| `Avmk_ortgidodemevadesi` | smallint |  | Ortak gider ödeme vadesi |
| `Avmk_sektorkodu` | nvarchar |  | Sektör kodu |
| `Avmk_OnaylayanKulNo` | smallint |  | Onaylayan kullanıcının numarası |
| `Avmk_SozlesmeOlustu_fl` | bit |  | Sözleşme oluşturulduysa 1 |
| `Avmk_asgkiraodemecinsi` | tinyint |  | Asgari kiranın ödeme cinsi |
| `Avmk_asgkiraodemegunu` | tinyint |  | Asgari kiranın ödeme günü |
| `Avmk_markakodu` | nvarchar |  | Marka kodu |
| `Avmk_MagazaAcilisTarihi` | datetime |  | Mağaza açılış tarihi |
| `Avmk_FaturaTebligSuresi` | smallint |  | Faturanın tebliğ süresi |
| `Avmk_SayacFaturaVadesi` | smallint |  | Sayaç fatura vadesi |
| `Avmk_ProjeKodu` | nvarchar |  | Proje kodu |
| `Avmk_Malsahibi_fl` | bit |  | Mal sahibi ise 1 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Avmk_srmrkkodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | `som_kod = Avmk_srmrkkodu` |
| `Avmk_OnaylayanKulNo` | [`KULLANICILAR`](14-genel-tanimlar.md#kullanicilar) | `User_no = Avmk_OnaylayanKulNo` |
| `Avmk_ProjeKodu` | [`PROJELER`](08-muhasebe.md#projeler) | `pro_kodu = Avmk_ProjeKodu` |

## AVMKIRA_ARTISLARI

AVM kira artışları

**Birincil anahtar:** `AvmKA_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AvmKA_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `AvmKA_kodu` | nvarchar |  | Kod |
| `AvmKA_ismi` | nvarchar |  | Ad |
| `AvmKA_aciklama` | nvarchar |  | Açıklama |
| `AvmKA_orani` | float |  | Oran |

## AVMKIRA_ODEMELERI

AVM kira ödemeleri

**Birincil anahtar:** `Avmko_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Avmko_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `Avmko_firma_no` | int |  | Firma numarası |
| `Avmko_sube_no` | int |  | Şube numarası |
| `Avmko_tarihi` | datetime |  | Tarih |
| `Avmko_evrakno_seri` | nvarchar |  | Evrak serisi |
| `Avmko_evrakno_sira` | int |  | Evrak sıra numarası |
| `Avmko_satirno` | int |  | Satır numarası |
| `Avmko_belge_no` | nvarchar |  | Belge numarası |
| `Avmko_belge_tarih` | datetime |  | Belge tarihi |
| `Avmko_kirakodu` | nvarchar |  | Kira kodu |
| `Avmko_tutar` | float |  | Tutar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Avmko_firma_no` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = Avmko_firma_no` |
| `Avmko_kirakodu` | [`AVMKIRA_TANIMLARI`](#avmkira_tanimlari) | `Avmk_kira_kodu = Avmko_kirakodu` |

## AVMCIRO_TANIMLARI

AVM ciro tanımları

**Birincil anahtar:** `Avmc_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Avmc_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `Avmc_cirokira_kodu` | nvarchar |  | Ciro kirası kodu |
| `Avmc_cirobildirimperiyodu` | tinyint |  | Ciro bildirim periyodu |
| `Avmc_cirodegperyodu` | tinyint |  | Ciro değerlendirme periyodu |
| `Avmc_cirodegdvzkriteri` | tinyint |  | Ciro değerlendirmesinde döviz ölçütü |
| `Avmc_cirodvzdegerleme` | tinyint |  | Cironun döviz değerleme yöntemi |
| `Avmc_cirobildirimgecikmesuresi` | smallint |  | Ciro bildiriminde izin verilen gecikme süresi |
| `Avmc_cirobildirimsuresi` | smallint |  | Ciro bildirim süresi |
| `Avmc_cirokiraodemevadesi` | smallint |  | Ciro kirasının ödeme vadesi |
| `Avmc_cirokiraodemevadfyuz` | float |  | Ciro kirası ödemesinde vade farkı yüzdesi |
| `Avmc_cirokirahizmetkodu` | nvarchar |  | Ciro kirasının hizmet kodu |
| `Avmc_cirokiraodemecinsi` | tinyint |  | Ciro kirası ödeme cinsi |
| `Avmc_cirokiraodemegunu` | tinyint |  | Ciro kirası ödeme günü |
| `Avmc_cirokirasiperyodu` | tinyint |  | Ciro kirası periyodu |
| `Avmc_cirokirasiperyodaraligi` | smallint |  | Ciro kirası periyot aralığı |
| `Avmc_CiroKirasiHesYontemi` | tinyint |  | Ciro kirası hesaplama yöntemi |
| `Avmc_cirokirasiorani` | float |  | Ciro kirası oranı |
| `Avmc_cirokirasiorani2` | float |  | 2. ciro kirası oranı |
| `Avmc_cirokirasiorani3` | float |  | 3. ciro kirası oranı |
| `Avmc_cirokirasi1Bastar` | datetime |  | 1. ciro kirası döneminin başlangıcı |
| `Avmc_cirokirasi2Bastar` | datetime |  | 2. ciro kirası döneminin başlangıcı |
| `Avmc_cirokirasi3Bastar` | datetime |  | 3. ciro kirası döneminin başlangıcı |
| `Avmc_cirokirasi4Bastar` | datetime |  | 4. ciro kirası döneminin başlangıcı |
| `Avmc_cirokirasi5Bastar` | datetime |  | 5. ciro kirası döneminin başlangıcı |
| `Avmc_cirokirasi6Bastar` | datetime |  | 6. ciro kirası döneminin başlangıcı |
| `Avmc_cirokirasi7Bastar` | datetime |  | 7. ciro kirası döneminin başlangıcı |
| `Avmc_cirokirasi8Bastar` | datetime |  | 8. ciro kirası döneminin başlangıcı |
| `Avmc_cirokirasi9Bastar` | datetime |  | 9. ciro kirası döneminin başlangıcı |
| `Avmc_cirokirasi10Bastar` | datetime |  | 10. ciro kirası döneminin başlangıcı |
| `Avmc_cirokirasi11Bastar` | datetime |  | 11. ciro kirası döneminin başlangıcı |
| `Avmc_cirokirasi12Bastar` | datetime |  | 12. ciro kirası döneminin başlangıcı |
| `Avmc_cirokirasi13Bastar` | datetime |  | 13. ciro kirası döneminin başlangıcı |
| `Avmc_cirokirasi14Bastar` | datetime |  | 14. ciro kirası döneminin başlangıcı |
| `Avmc_cirokirasi15Bastar` | datetime |  | 15. ciro kirası döneminin başlangıcı |
| `Avmc_cirokirasi1Bittar` | datetime |  | 1. ciro kirası döneminin bitişi |
| `Avmc_cirokirasi2Bittar` | datetime |  | 2. ciro kirası döneminin bitişi |
| `Avmc_cirokirasi3Bittar` | datetime |  | 3. ciro kirası döneminin bitişi |
| `Avmc_cirokirasi4Bittar` | datetime |  | 4. ciro kirası döneminin bitişi |
| `Avmc_cirokirasi5Bittar` | datetime |  | 5. ciro kirası döneminin bitişi |
| `Avmc_cirokirasi6Bittar` | datetime |  | 6. ciro kirası döneminin bitişi |
| `Avmc_cirokirasi7Bittar` | datetime |  | 7. ciro kirası döneminin bitişi |
| `Avmc_cirokirasi8Bittar` | datetime |  | 8. ciro kirası döneminin bitişi |
| `Avmc_cirokirasi9Bittar` | datetime |  | 9. ciro kirası döneminin bitişi |
| `Avmc_cirokirasi10Bittar` | datetime |  | 10. ciro kirası döneminin bitişi |
| `Avmc_cirokirasi11Bittar` | datetime |  | 11. ciro kirası döneminin bitişi |
| `Avmc_cirokirasi12Bittar` | datetime |  | 12. ciro kirası döneminin bitişi |
| `Avmc_cirokirasi13Bittar` | datetime |  | 13. ciro kirası döneminin bitişi |
| `Avmc_cirokirasi14Bittar` | datetime |  | 14. ciro kirası döneminin bitişi |
| `Avmc_cirokirasi15Bittar` | datetime |  | 15. ciro kirası döneminin bitişi |
| `Avmc_cirokirasi1Orani` | float |  | 1. ciro kirası döneminin oranı |
| `Avmc_cirokirasi2Orani` | float |  | 2. ciro kirası döneminin oranı |
| `Avmc_cirokirasi3Orani` | float |  | 3. ciro kirası döneminin oranı |
| `Avmc_cirokirasi4Orani` | float |  | 4. ciro kirası döneminin oranı |
| `Avmc_cirokirasi5Orani` | float |  | 5. ciro kirası döneminin oranı |
| `Avmc_cirokirasi6Orani` | float |  | 6. ciro kirası döneminin oranı |
| `Avmc_cirokirasi7Orani` | float |  | 7. ciro kirası döneminin oranı |
| `Avmc_cirokirasi8Orani` | float |  | 8. ciro kirası döneminin oranı |
| `Avmc_cirokirasi9Orani` | float |  | 9. ciro kirası döneminin oranı |
| `Avmc_cirokirasi10Orani` | float |  | 10. ciro kirası döneminin oranı |
| `Avmc_cirokirasi11Orani` | float |  | 11. ciro kirası döneminin oranı |
| `Avmc_cirokirasi12Orani` | float |  | 12. ciro kirası döneminin oranı |
| `Avmc_cirokirasi13Orani` | float |  | 13. ciro kirası döneminin oranı |
| `Avmc_cirokirasi14Orani` | float |  | 14. ciro kirası döneminin oranı |
| `Avmc_cirokirasi15Orani` | float |  | 15. ciro kirası döneminin oranı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Avmc_cirokirahizmetkodu` | [`HIZMET_HESAPLARI`](10-hizmet-masraf-demirbas.md#hizmet_hesaplari) | `hiz_kod = Avmc_cirokirahizmetkodu` |

## AVM_CIRO_HAREKETLERI

AVM mağazalarının ciro kayıtları

**Birincil anahtar:** `ach_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ach_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `ach_firmano` | int |  | Firma numarası |
| `ach_subeno` | int |  | Şube numarası |
| `ach_cari_kodu` | nvarchar |  | Cari kodu |
| `ach_kira_kodu` | nvarchar |  | Kira kodu |
| `ach_tarih` | datetime |  | Tarih |
| `ach_fis_sayisi` | int |  | Fiş sayısı |
| `ach_tutar` | float |  | Tutar |
| `ach_CH_uid` | uniqueidentifier |  | Cari hareketin anahtarı |
| `ach_CH2_uid` | uniqueidentifier |  | 2. cari hareketin anahtarı |
| `ach_CH3_uid` | uniqueidentifier |  | 3. cari hareketin anahtarı |
| `ach_fis_sayisi2` | int |  | 2. fiş sayısı |
| `ach_fis_sayisi3` | int |  | 3. fiş sayısı |
| `ach_tutar2` | float |  | 2. tutar |
| `ach_tutar3` | float |  | 3. tutar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ach_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = ach_firmano` |
| `ach_cari_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | `cari_kod = ach_cari_kodu` |
| `ach_kira_kodu` | [`AVMKIRA_TANIMLARI`](#avmkira_tanimlari) | `Avmk_kira_kodu = ach_kira_kodu` |
| `ach_CH_uid` | [`CARI_HESAP_HAREKETLERI`](02-cari-hareketler.md#cari_hesap_hareketleri) | `cha_Guid = ach_CH_uid` |

## AVM_CARI_HASILAT_HAREKETLERI

AVM kiracılarının hasılat kayıtları

**Birincil anahtar:** `CH_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CH_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `CH_firmano` | int |  | Firma numarası |
| `CH_subeno` | int |  | Şube numarası |
| `CH_evraktarihi` | datetime |  | Evrak tarihi |
| `CH_evrakseri` | nvarchar |  | Evrak serisi |
| `CH_evraksira` | int |  | Evrak sıra numarası |
| `CH_evraksatir` | int |  | Satır numarası |
| `CH_carikodu` | nvarchar |  | Cari kodu |
| `CH_carisrmmrk` | nvarchar |  | Cari sorumluluk merkezi |
| `CH_tarihi` | datetime |  | Tarih |
| `CH_hizmetkodu` | nvarchar |  | Hizmet kodu |
| `CH_aciklama` | nvarchar |  | Açıklama |
| `CH_fiyati` | float |  | Fiyat |
| `CH_grupno` | tinyint |  | Grup numarası |
| `CH_opno` | int |  | Ödeme planı numarası |
| `CH_srmmrkkodu` | nvarchar |  | Sorumluluk merkezi kodu |
| `CH_doviz_cins` | tinyint |  | Döviz cinsi |
| `CH_doviz_kur` | float |  | Döviz kuru |
| `CH_alt_doviz_kur` | float |  | Alternatif döviz kuru |
| `CH_OnaylayanKulNo` | smallint |  | Onaylayan kullanıcının numarası |
| `CH_cagrilabilir_fl` | bit |  | Başka evraktan çağrılabiliyorsa 1 |
| `CH_CiroKiraOrani` | float |  | Ciro kira oranı |
| `CH_CiroKirasi` | float |  | Ciro kirası |
| `CH_SozlesmeOlustu_fl` | bit |  | Sözleşme oluşturulduysa 1 |
| `CH_KiraKodu` | nvarchar |  | Kira kodu |
| `CH_FisSayisi` | int |  | Fiş sayısı |
| `CH_AsgariKira` | float |  | Asgari kira |
| `CH_KesGerekCiroKirasi` | float |  | Kesilmesi gereken ciro kirası |
| `CH_KesGerekCiroKuru` | float |  | Kesilecek ciro kirasının kuru |
| `CH_vergi_pntr` | tinyint |  | Verginin sıra numarası |
| `CH_vergi` | float |  | KDV tutarı |
| `CH_OrtakGider` | float |  | Ortak gider |
| `CH_ProjeKodu` | nvarchar |  | Proje kodu |
| `CH_Dvzfiyati` | float |  | Dövizli fiyat |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CH_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = CH_firmano` |
| `CH_carikodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | `cari_kod = CH_carikodu` |
| `CH_carisrmmrk` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | `som_kod = CH_carisrmmrk` |
| `CH_hizmetkodu` | [`HIZMET_HESAPLARI`](10-hizmet-masraf-demirbas.md#hizmet_hesaplari) | `hiz_kod = CH_hizmetkodu` |
| `CH_opno` | [`ODEME_PLANLARI`](02-cari-hareketler.md#odeme_planlari) | `odp_no = CH_opno` |
| `CH_srmmrkkodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | `som_kod = CH_srmmrkkodu` |
| `CH_OnaylayanKulNo` | [`KULLANICILAR`](14-genel-tanimlar.md#kullanicilar) | `User_no = CH_OnaylayanKulNo` |
| `CH_ProjeKodu` | [`PROJELER`](08-muhasebe.md#projeler) | `pro_kodu = CH_ProjeKodu` |

## AVMKAPI_TANIMLARI

AVM kapıları

**Birincil anahtar:** `kapi_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `kapi_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `kapi_sitekod` | nvarchar |  | Site kodu |
| `kapi_blokkod` | nvarchar |  | Blok kodu |
| `kapi_katkod` | nvarchar |  | Kat kodu |
| `kapi_kod` | nvarchar |  | Kod |
| `kapi_ismi` | nvarchar |  | Ad |
| `kapi_turu` | tinyint |  | Tür |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `kapi_sitekod` | [`SITE_TANIMLARI`](#site_tanimlari) | `site_kod = kapi_sitekod` |
| `kapi_blokkod` | [`BLOK_TANIMLARI`](#blok_tanimlari) | `blok_kod = kapi_blokkod` |
| `kapi_katkod` | [`KAT_TANIMLARI`](#kat_tanimlari) | `kat_kod = kapi_katkod` |

## AVMKAPI_HAREKETLERI

AVM kapı geçiş kayıtları

**Birincil anahtar:** `kapih_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `kapih_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `kapih_firmano` | int |  | Firma numarası |
| `kapih_subeno` | int |  | Şube numarası |
| `kapih_kapikodu` | nvarchar |  | Kapı kodu |
| `kapih_tarih` | datetime |  | Tarih |
| `kapih_ziyaretci_sayisi` | int |  | Ziyaretçi sayısı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `kapih_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = kapih_firmano` |
| `kapih_kapikodu` | [`AVMKAPI_TANIMLARI`](#avmkapi_tanimlari) | `kapi_kod = kapih_kapikodu` |

## AVM_SAYACLARI

AVM sayaçları

**Birincil anahtar:** `Avmsyc_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Avmsyc_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `Avmsyc_turu` | tinyint |  | Tür |
| `Avmsyc_cinsi` | tinyint |  | Cins |
| `Avmsyc_tipi` | tinyint |  | Tip |
| `Avmsyc_kod` | nvarchar |  | Kod |
| `Avmsyc_ismi` | nvarchar |  | Ad |
| `Avmsyc_sayacno` | nvarchar |  | Sayaç numarası |
| `Avmsyc_sozlesmeno` | nvarchar |  | Sözleşme numarası |
| `Avmsyc_blmkodu` | nvarchar |  | Bölüm kodu |
| `Avmsyc_masrafhizmetkodu` | nvarchar |  | Masraf hizmet kodu |
| `Avmsyc_merkezisayackodu` | nvarchar |  | Merkezi sayaç kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Avmsyc_blmkodu` | [`BAGIMSIZ_BOLUM_TANIMLARI`](#bagimsiz_bolum_tanimlari) | `blm_kod = Avmsyc_blmkodu` |

## AVM_SAYAC_HAREKETLERI

AVM sayaç okumaları

**Birincil anahtar:** `Avmsh_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Avmsh_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `Avmsh_turu` | tinyint |  | Tür |
| `Avmsh_firma_no` | int |  | Firma numarası |
| `Avmsh_sube_no` | int |  | Şube numarası |
| `Avmsh_tarihi` | datetime |  | Tarih |
| `Avmsh_evrakno_seri` | nvarchar |  | Evrak serisi |
| `Avmsh_evrakno_sira` | int |  | Evrak sıra numarası |
| `Avmsh_satirno` | int |  | Satır numarası |
| `Avmsh_belge_no` | nvarchar |  | Belge numarası |
| `Avmsh_belge_tarih` | datetime |  | Belge tarihi |
| `Avmsh_sayackodu` | nvarchar |  | Sayaç kodu |
| `Avmsh_sonokuma` | float |  | Son okuma |
| `Avmsh_fat_uid` | uniqueidentifier |  | Fatura hareketinin anahtarı |
| `Avmsh_aciklama` | nvarchar |  | Açıklama |
| `Avmsh_kaltut_fat_uid` | uniqueidentifier |  | Kalan tutar faturasının anahtarı |
| `Avmsh_merkez_sayac_uid` | uniqueidentifier |  | Merkez sayaç hareketinin anahtarı |
| `Avmsh_yansitma_dekont_uid` | uniqueidentifier |  | Yansıtma dekontunun anahtarı |
| `Avmsh_kayipyuzdesi` | float |  | Kayıp yüzdesi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Avmsh_firma_no` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = Avmsh_firma_no` |
| `Avmsh_sayackodu` | [`AVM_SAYACLARI`](#avm_sayaclari) | `Avmsyc_kod = Avmsh_sayackodu` |
| `Avmsh_fat_uid` | [`CARI_HESAP_HAREKETLERI`](02-cari-hareketler.md#cari_hesap_hareketleri) | `cha_Guid = Avmsh_fat_uid` |

## ISTASYON_ADALARI

İstasyondaki pompa adaları

**Birincil anahtar:** `ada_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ada_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `ada_kod` | nvarchar |  | Kod |
| `ada_ismi` | nvarchar |  | Ad |
| `ada_aciklama` | nvarchar |  | Açıklama |

## ISTASYON_SAYACLARI

İstasyon sayaçları

**Birincil anahtar:** `s_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `s_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `s_kod` | nvarchar |  | Kod |
| `s_ismi` | nvarchar |  | Ad |
| `s_firma_no` | int |  | Firma numarası |
| `s_sube_no` | int |  | Şube numarası |
| `s_hareket_tipi` | tinyint |  | Hareket tipi |
| `s_stokkodu` | nvarchar |  | Stok kodu |
| `s_adakodu` | nvarchar |  | Pompa adası kodu |
| `s_aciklama` | nvarchar |  | Açıklama |
| `s_depono` | int |  | Depo numarası |
| `s_acilis` | float |  | Açılış |
| `s_sube_sayackodu` | nvarchar |  | Şube sayaç kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `s_firma_no` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = s_firma_no` |
| `s_stokkodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | `sto_kod = s_stokkodu` |
| `s_adakodu` | [`ISTASYON_ADALARI`](#istasyon_adalari) | `ada_kod = s_adakodu` |
| `s_depono` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | `dep_no = s_depono` |

## ISTASYON_SAYAC_HAREKETLERI

İstasyon sayaç okumaları

**Birincil anahtar:** `sh_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `sh_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `sh_firma_no` | int |  | Firma numarası |
| `sh_sube_no` | int |  | Şube numarası |
| `sh_kodu` | nvarchar |  | Kod |
| `sh_acilis` | float |  | Açılış |
| `sh_kapanis` | float |  | Kapanış |
| `sh_aktarma` | float |  | Aktarma |
| `sh_birimfiyati` | float |  | Birim fiyat |
| `sh_vardiyatarihi` | datetime |  | Vardiya tarihi |
| `sh_vardiyano` | tinyint |  | Vardiya numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `sh_firma_no` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = sh_firma_no` |

## ISTASYON_SAYAC_HAREKET_DETAYLARI

Sayaç okumalarının ayrıntıları

**Birincil anahtar:** `shdt_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `shdt_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `shdt_firma_no` | int |  | Firma numarası |
| `shdt_sube_no` | int |  | Şube numarası |
| `shdt_sayackodu` | nvarchar |  | Sayaç kodu |
| `shdt_depo_no` | int |  | Depo numarası |
| `shdt_stokkodu` | nvarchar |  | Stok kodu |
| `shdt_vardiyatarihi` | datetime |  | Vardiya tarihi |
| `shdt_vardiyano` | tinyint |  | Vardiya numarası |
| `shdt_filokodu` | nvarchar |  | Filo kodu |
| `shdt_carikodu` | nvarchar |  | Cari kodu |
| `shdt_tagnumarasi` | nvarchar |  | Etiket numarası |
| `shdt_plaka_veya_personel` | nvarchar |  | Plaka veya personel |
| `shdt_motorsaati` | float |  | Motor saati |
| `shdt_kilometre` | float |  | Kilometre |
| `shdt_satistipi` | tinyint |  | Satış tipi |
| `shdt_satistarihi` | datetime |  | Satış tarihi |
| `shdt_satissirano` | int |  | Satış sıra numarası |
| `shdt_yakittipi` | tinyint |  | Yakıt tipi |
| `shdt_birimfiyat` | float |  | Birim fiyatı |
| `shdt_miktar` | float |  | Miktar |
| `shdt_tutar` | float |  | Tutar |
| `shdt_pompano` | tinyint |  | Pompa numarası |
| `shdt_tabancano` | tinyint |  | Tabanca numarası |
| `shdt_odemeturu` | tinyint |  | Ödeme türü |
| `shdt_aracplaka` | nvarchar |  | Araç plakası |
| `shdt_fisno` | int |  | Fiş numarası |
| `shdt_odeme` | float |  | Ödeme tutarı |
| `shdt_indirim` | float |  | İndirim |
| `shdt_hediyepuan` | float |  | Hediye puanı |
| `shdt_hediyetutar` | float |  | Hediye tutarı |
| `shdt_hediyekartno` | nvarchar |  | Hediye kart numarası |
| `shdt_netbirimfiyat` | float |  | Net birim fiyatı |
| `shdt_sth_uid` | uniqueidentifier |  | Stok hareketinin anahtarı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `shdt_firma_no` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = shdt_firma_no` |
| `shdt_sayackodu` | [`ISTASYON_SAYACLARI`](#istasyon_sayaclari) | `s_kod = shdt_sayackodu` |
| `shdt_depo_no` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | `dep_no = shdt_depo_no` |
| `shdt_stokkodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | `sto_kod = shdt_stokkodu` |
| `shdt_carikodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | `cari_kod = shdt_carikodu` |
| `shdt_sth_uid` | [`STOK_HAREKETLERI`](04-stok-hareketleri-ve-depo.md#stok_hareketleri) | `sth_Guid = shdt_sth_uid` |

## ISTASYON_VARDIYA_CALISANLARI

Vardiyada çalışanlar

**Birincil anahtar:** `vc_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `vc_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `vc_firmano` | int |  | Firma numarası |
| `vc_subeno` | int |  | Şube numarası |
| `vc_vardiyahesaptip` | tinyint |  | Vardiya hesabının tipi |
| `vc_Tarihi` | datetime |  | Tarih |
| `vc_Numarasi` | tinyint |  | Numara |
| `vc_pers_kodu` | nvarchar |  | Personel kodu |
| `vc_Acik_Kapali` | tinyint |  | Açık mı kapalı mı olduğu |
| `vc_ortak_pers_1` | nvarchar |  | 1. ortak çalışan personel |
| `vc_ortak_pers_2` | nvarchar |  | 2. ortak çalışan personel |
| `vc_ortak_pers_3` | nvarchar |  | 3. ortak çalışan personel |
| `vc_ortak_pers_4` | nvarchar |  | 4. ortak çalışan personel |
| `vc_ortak_pers_5` | nvarchar |  | 5. ortak çalışan personel |
| `vc_ortak_pers_6` | nvarchar |  | 6. ortak çalışan personel |
| `vc_ortak_pers_7` | nvarchar |  | 7. ortak çalışan personel |
| `vc_ortak_pers_8` | nvarchar |  | 8. ortak çalışan personel |
| `vc_ortak_pers_9` | nvarchar |  | 9. ortak çalışan personel |
| `vc_ortak_pers_10` | nvarchar |  | 10. ortak çalışan personel |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `vc_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = vc_firmano` |
| `vc_pers_kodu` | [`PERSONELLER`](13-personel.md#personeller) | `per_kod = vc_pers_kodu` |

## ISTASYON_VARDIYA_SATISLARI

Vardiya satışları

**Birincil anahtar:** `vp_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `vp_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `vp_firmano` | int |  | Firma numarası |
| `vp_subeno` | int |  | Şube numarası |
| `vp_tarihi` | datetime |  | Tarih |
| `vp_Numarasi` | tinyint |  | Numara |
| `vp_pers_kodu` | nvarchar |  | Personel kodu |
| `vp_stok_kodu` | nvarchar |  | Stok kodu |
| `vp_satis_miktari` | float |  | Satış miktarı |
| `vp_satis_tutari` | float |  | Satış tutarı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `vp_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = vp_firmano` |
| `vp_pers_kodu` | [`PERSONELLER`](13-personel.md#personeller) | `per_kod = vp_pers_kodu` |
| `vp_stok_kodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | `sto_kod = vp_stok_kodu` |

## ISTASYON_VARDIYA_TAHSILATLARI

Vardiya tahsilatları

**Birincil anahtar:** `vn_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `vn_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `vn_firmano` | int |  | Firma numarası |
| `vn_subeno` | int |  | Şube numarası |
| `vn_vardiyahesaptip` | tinyint |  | Vardiya hesabının tipi |
| `vn_Tarihi` | datetime |  | Tarih |
| `vn_Numarasi` | tinyint |  | Numara |
| `vn_pers_kodu` | nvarchar |  | Personel kodu |
| `vn_sira_no` | int |  | Sıra numarası |
| `vn_kasa_banka_kodu` | nvarchar |  | Kasa veya banka kodu |
| `vn_Tahsilat_sekli` | tinyint |  | Tahsilat şekli |
| `vn_Tutar` | float |  | Tutar |
| `vn_Musteri_Komisyon` | float |  | Müşteri komisyonu |
| `vn_VadeTarihi` | datetime |  | Vade tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `vn_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = vn_firmano` |
| `vn_pers_kodu` | [`PERSONELLER`](13-personel.md#personeller) | `per_kod = vn_pers_kodu` |

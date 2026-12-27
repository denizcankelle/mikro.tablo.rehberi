# Rentals, Shopping Malls and Fuel Stations

[← Home](../README.md) · [Türkçe](../../moduller/17-kira-avm-ve-istasyon.md) · 28 tables

| Table | Description |
|---|---|
| [`KIRA_TANIMLARI`](#kira_tanimlari) | Rent definitions |
| [`SITE_TANIMLARI`](#site_tanimlari) | Housing complex definitions |
| [`BLOK_TANIMLARI`](#blok_tanimlari) | Building block definitions |
| [`KAT_TANIMLARI`](#kat_tanimlari) | Floor definitions |
| [`BAGIMSIZ_BOLUM_TANIMLARI`](#bagimsiz_bolum_tanimlari) | Independent unit (flat, shop) definitions |
| [`GIDER_KATILIM_SOZLESMELERI`](#gider_katilim_sozlesmeleri) | Shared expense contracts |
| [`KIRALAMA_TALEP_HAREKETLERI`](#kiralama_talep_hareketleri) | Rental requests |
| [`KIRALAMA_TEKLIF_HAREKETLERI`](#kiralama_teklif_hareketleri) | Rental offers |
| [`KIRALAMA_TEKLIF_REVIZYONLARI`](#kiralama_teklif_revizyonlari) | Revisions of rental offers |
| [`KIRALAMA_SEVK_HAREKETLERI`](#kiralama_sevk_hareketleri) | Shipments of rented goods |
| [`KIRALAMA_MMO_TANIMLARI`](#kiralama_mmo_tanimlari) | MMO definitions used in rentals |
| [`AVMKIRA_TANIMLARI`](#avmkira_tanimlari) | Mall rent definitions |
| [`AVMKIRA_ARTISLARI`](#avmkira_artislari) | Mall rent increases |
| [`AVMKIRA_ODEMELERI`](#avmkira_odemeleri) | Mall rent payments |
| [`AVMCIRO_TANIMLARI`](#avmciro_tanimlari) | Mall turnover definitions |
| [`AVM_CIRO_HAREKETLERI`](#avm_ciro_hareketleri) | Turnover records of mall shops |
| [`AVM_CARI_HASILAT_HAREKETLERI`](#avm_cari_hasilat_hareketleri) | Revenue records of mall tenants |
| [`AVMKAPI_TANIMLARI`](#avmkapi_tanimlari) | Mall entrances |
| [`AVMKAPI_HAREKETLERI`](#avmkapi_hareketleri) | Mall entrance traffic records |
| [`AVM_SAYACLARI`](#avm_sayaclari) | Mall meters |
| [`AVM_SAYAC_HAREKETLERI`](#avm_sayac_hareketleri) | Mall meter readings |
| [`ISTASYON_ADALARI`](#istasyon_adalari) | Pump islands at the station |
| [`ISTASYON_SAYACLARI`](#istasyon_sayaclari) | Station meters |
| [`ISTASYON_SAYAC_HAREKETLERI`](#istasyon_sayac_hareketleri) | Station meter readings |
| [`ISTASYON_SAYAC_HAREKET_DETAYLARI`](#istasyon_sayac_hareket_detaylari) | Details of meter readings |
| [`ISTASYON_VARDIYA_CALISANLARI`](#istasyon_vardiya_calisanlari) | Employees on a shift |
| [`ISTASYON_VARDIYA_SATISLARI`](#istasyon_vardiya_satislari) | Shift sales |
| [`ISTASYON_VARDIYA_TAHSILATLARI`](#istasyon_vardiya_tahsilatlari) | Shift collections |

## KIRA_TANIMLARI

Rent definitions

**Primary key:** `kr_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `kr_Guid` | uniqueidentifier |  | Key of the record |
| `kr_firma_no` | int |  | Company number |
| `kr_sube_no` | int |  | Branch number |
| `kr_kira_no` | int |  | Rent number |
| `kr_muhtasar_grup_kodu` | nvarchar |  | Withholding return group code |
| `kr_unvan` | nvarchar |  | Title |
| `kr_hesap_kodu` | nvarchar |  | Account code |
| `kr_tutar` | float |  | Amount |
| `kr_isltip` | tinyint |  | Transaction type |
| `kr_ozel_mah_kodu` | nvarchar |  | Special offset voucher code |
| `kr_vergi_kimlik_no` | nvarchar |  | Tax ID number |
| `kr_cadde` | nvarchar |  | Street (cadde) |
| `kr_mahalle` | nvarchar |  | Neighborhood |
| `kr_sokak` | nvarchar |  | Side street (sokak) |
| `kr_Semt` | nvarchar |  | Quarter |
| `kr_Apt_No` | nvarchar |  | Building number |
| `kr_Daire_No` | nvarchar |  | Door number |
| `kr_posta_kodu` | nvarchar |  | Postal code |
| `kr_ilce` | nvarchar |  | District |
| `kr_il` | nvarchar |  | Province |
| `kr_ulke` | nvarchar |  | Country |
| `kr_adres_no` | nvarchar |  | Address number |
| `kr_vergi_dairesi_kodu` | nvarchar |  | Tax office code |
| `kr_vergi_orani` | float |  | Tax rate |
| `kr_tckimlik_no` | nvarchar |  | Turkish national ID number; personal data |
| `kr_baslangictarihi` | datetime |  | Start date |
| `kr_bitistarihi` | datetime |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `kr_firma_no` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = kr_firma_no |
| `kr_muhtasar_grup_kodu` | [`MUHTASAR_GRUPLARI`](19-muhasebe-vergi-ve-ufrs-ek.md#muhtasar_gruplari) | mg_kodu = kr_muhtasar_grup_kodu |
| `kr_hesap_kodu` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | muh_hesap_kod = kr_hesap_kodu |
| `kr_ozel_mah_kodu` | [`OZEL_MAHSUP_TANIMLARI`](19-muhasebe-vergi-ve-ufrs-ek.md#ozel_mahsup_tanimlari) | mh_OzMahkodu = kr_ozel_mah_kodu |

## SITE_TANIMLARI

Housing complex definitions

**Primary key:** `site_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `site_Guid` | uniqueidentifier |  | Key of the record |
| `site_kod` | nvarchar |  | Code |
| `site_ismi` | nvarchar |  | Name |
| `site_otoparkacikalan` | float |  | Car park open area |
| `site_otoparkkapalialan` | float |  | Car park closed area |
| `site_toplamacikalan` | float |  | Total open area |
| `site_toplamkapalialan` | float |  | Total closed area |

## BLOK_TANIMLARI

Building block definitions

**Primary key:** `blok_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `blok_Guid` | uniqueidentifier |  | Key of the record |
| `blok_sitekod` | nvarchar |  | Complex code |
| `blok_kod` | nvarchar |  | Code |
| `blok_ismi` | nvarchar |  | Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `blok_sitekod` | [`SITE_TANIMLARI`](#site_tanimlari) | site_kod = blok_sitekod |

## KAT_TANIMLARI

Floor definitions

**Primary key:** `kat_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `kat_Guid` | uniqueidentifier |  | Key of the record |
| `kat_sitekod` | nvarchar |  | Complex code |
| `kat_blokkod` | nvarchar |  | Block code |
| `kat_kod` | nvarchar |  | Code |
| `kat_ismi` | nvarchar |  | Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `kat_sitekod` | [`SITE_TANIMLARI`](#site_tanimlari) | site_kod = kat_sitekod |
| `kat_blokkod` | [`BLOK_TANIMLARI`](#blok_tanimlari) | blok_kod = kat_blokkod |

## BAGIMSIZ_BOLUM_TANIMLARI

Independent unit (flat, shop) definitions

**Primary key:** `blm_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `blm_Guid` | uniqueidentifier |  | Key of the record |
| `blm_sitekod` | nvarchar |  | Complex code |
| `blm_blokkod` | nvarchar |  | Block code |
| `blm_katkod` | nvarchar |  | Floor code |
| `blm_kod` | nvarchar |  | Code |
| `blm_ismi` | nvarchar |  | Name |
| `blm_acikkapali` | tinyint |  | Whether it is open or closed |
| `blm_turu` | tinyint |  | Type |
| `blm_iccephe` | float |  | Inner facade |
| `blm_discephe` | float |  | Outer facade |
| `blm_vitrinsinifi` | float |  | Shop window class |
| `blm_brutalan` | float |  | Gross area |
| `blm_netalan` | float |  | Net area |
| `blm_Cinsi` | tinyint |  | Type |
| `blm_KiraHizmetKodu` | nvarchar |  | Rent service code |
| `blm_OrtakGiderHizmetKodu` | nvarchar |  | Common expense service code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `blm_sitekod` | [`SITE_TANIMLARI`](#site_tanimlari) | site_kod = blm_sitekod |
| `blm_blokkod` | [`BLOK_TANIMLARI`](#blok_tanimlari) | blok_kod = blm_blokkod |
| `blm_katkod` | [`KAT_TANIMLARI`](#kat_tanimlari) | kat_kod = blm_katkod |
| `blm_KiraHizmetKodu` | [`HIZMET_HESAPLARI`](10-hizmet-masraf-demirbas.md#hizmet_hesaplari) | hiz_kod = blm_KiraHizmetKodu |
| `blm_OrtakGiderHizmetKodu` | [`HIZMET_HESAPLARI`](10-hizmet-masraf-demirbas.md#hizmet_hesaplari) | hiz_kod = blm_OrtakGiderHizmetKodu |

## GIDER_KATILIM_SOZLESMELERI

Shared expense contracts

**Primary key:** `gks_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `gks_Guid` | uniqueidentifier |  | Key of the record |
| `gks_firmano` | int |  | Company number |
| `gks_subeno` | int |  | Branch number |
| `gks_evraktarihi` | datetime |  | Document date |
| `gks_evrakseri` | nvarchar |  | Document series |
| `gks_evraksira` | int |  | Document sequence number |
| `gks_evraksatir` | int |  | Line number |
| `gks_carikodu` | nvarchar |  | Account code |
| `gks_grupno` | tinyint |  | Group number |
| `gks_carisrmmrk` | nvarchar |  | Account responsibility center |
| `gks_proje` | nvarchar |  | Project |
| `gks_hizmetkodu` | nvarchar |  | Service code |
| `gks_srmmrkkodu` | nvarchar |  | Responsibility center code |
| `gks_gecerliliktarihi` | datetime |  | Expiry date of validity |
| `gks_aciklama` | nvarchar |  | Description |
| `gks_tipi` | tinyint |  | Type |
| `gks_miktar` | float |  | Quantity |
| `gks_karorani` | float |  | Profit margin |
| `gks_sabittutar` | float |  | Fixed amount |
| `gks_dagitimanahtari` | nvarchar |  | Allocation key |
| `gks_mintutar` | float |  | Minimum amount |
| `gks_maxtutar` | float |  | Maximum amount |
| `gks_opno` | int |  | Payment plan number |
| `gks_kesfatseri` | nvarchar |  | Issued invoice series |
| `gks_kesfatsira` | int |  | Issued invoice sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `gks_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = gks_firmano |
| `gks_carikodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = gks_carikodu |
| `gks_carisrmmrk` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = gks_carisrmmrk |
| `gks_proje` | [`PROJELER`](08-muhasebe.md#projeler) | pro_kodu = gks_proje |
| `gks_hizmetkodu` | [`HIZMET_HESAPLARI`](10-hizmet-masraf-demirbas.md#hizmet_hesaplari) | hiz_kod = gks_hizmetkodu |
| `gks_srmmrkkodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = gks_srmmrkkodu |
| `gks_opno` | [`ODEME_PLANLARI`](02-cari-hareketler.md#odeme_planlari) | odp_no = gks_opno |

## KIRALAMA_TALEP_HAREKETLERI

Rental requests

**Primary key:** `ktlp_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ktlp_Guid` | uniqueidentifier |  | Key of the record |
| `ktlp_firmano` | int |  | Company number |
| `ktlp_subeno` | int |  | Branch number |
| `ktlp_tarihi` | datetime |  | Date |
| `ktlp_evrakno_seri` | nvarchar |  | Document series |
| `ktlp_evrakno_sira` | int |  | Document sequence number |
| `ktlp_satirno` | int |  | Line number |
| `ktlp_belgeno` | nvarchar |  | Document number |
| `ktlp_belge_tarihi` | datetime |  | Document date |
| `ktlp_cari_kodu` | nvarchar |  | Account code |
| `ktlp_talep_gelis_sekli` | tinyint |  | Request arrival method |
| `ktlp_aciklama` | nvarchar |  | Description |
| `ktlp_adres_no` | int |  | Address number |
| `ktlp_temsilci_kodu` | nvarchar |  | Representative code |
| `ktlp_yetkili_uid` | uniqueidentifier |  | Key of the account contact |
| `ktlp_hareket_tipi` | tinyint |  | Movement type |
| `ktlp_hareket_kodu` | nvarchar |  | Movement code |
| `ktlp_satir_aciklama` | nvarchar |  | Line description |
| `ktlp_kiralama_suresi` | int |  | Rental duration |
| `ktlp_miktari` | int |  | Quantity |
| `ktlp_talep_durumu` | tinyint |  | Request status |
| `ktlp_kapama_nedeni_kodu` | nvarchar |  | Closing reason code |
| `ktlp_sip_uid` | uniqueidentifier |  | Key of the linked order line |
| `ktlp_onaylayan_kul_no` | smallint |  | Approving user number |
| `ktlp_cagrilabilir_fl` | bit |  | 1 if it can be called from another document |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ktlp_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = ktlp_firmano |
| `ktlp_cari_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = ktlp_cari_kodu |
| `ktlp_temsilci_kodu` | [`CARI_PERSONEL_TANIMLARI`](01-cari-hesaplar.md#cari_personel_tanimlari) | cari_per_kod = ktlp_temsilci_kodu |
| `ktlp_yetkili_uid` | [`CARI_HESAP_YETKILILERI`](01-cari-hesaplar.md#cari_hesap_yetkilileri) | mye_Guid = ktlp_yetkili_uid |
| `ktlp_kapama_nedeni_kodu` | [`KAPAMA_NEDENLERI_TANIMLARI`](15-diger-tablolar.md#kapama_nedenleri_tanimlari) | Kpm_kod = ktlp_kapama_nedeni_kodu |
| `ktlp_sip_uid` | [`SIPARISLER`](06-siparis-ve-teklif.md#siparisler) | sip_Guid = ktlp_sip_uid |
| `ktlp_onaylayan_kul_no` | [`KULLANICILAR`](14-genel-tanimlar.md#kullanicilar) | User_no = ktlp_onaylayan_kul_no |

## KIRALAMA_TEKLIF_HAREKETLERI

Rental offers

**Primary key:** `ktkf_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ktkf_Guid` | uniqueidentifier |  | Key of the record |
| `ktkf_firmano` | int |  | Company number |
| `ktkf_subeno` | int |  | Branch number |
| `ktkf_tarihi` | datetime |  | Date |
| `ktkf_evrakno_seri` | nvarchar |  | Document series |
| `ktkf_evrakno_sira` | int |  | Document sequence number |
| `ktkf_satirno` | int |  | Line number |
| `ktkf_revizyonno` | int |  | Revision number |
| `ktkf_belgeno` | nvarchar |  | Document number |
| `ktkf_belge_tarihi` | datetime |  | Document date |
| `ktkf_cari_kodu` | nvarchar |  | Account code |
| `ktkf_doviz_cinsi` | tinyint |  | Currency |
| `ktkf_aciklama` | nvarchar |  | Description |
| `ktkf_adres_no` | int |  | Address number |
| `ktkf_depono` | int |  | Warehouse number |
| `ktkf_temsilci_kodu` | nvarchar |  | Representative code |
| `ktkf_yetkili_uid` | uniqueidentifier |  | Key of the account contact |
| `ktkf_opno` | int |  | Payment plan number |
| `ktkf_hareket_tipi` | tinyint |  | Movement type |
| `ktkf_hareket_kodu` | nvarchar |  | Movement code |
| `ktkf_seri_no` | nvarchar |  | Serial number |
| `ktkf_kiralama_suresi` | int |  | Rental duration |
| `ktkf_miktari` | float |  | Quantity |
| `ktkf_gunluk_liste_fiyati` | float |  | Daily list price |
| `ktkf_haftalik_liste_fiyati` | float |  | Weekly list price |
| `ktkf_aylik_liste_fiyati` | float |  | Monthly list price |
| `ktkf_isktutari` | float |  | Discount amount |
| `ktkf_tutar` | float |  | Amount |
| `ktkf_satir_aciklama` | nvarchar |  | Line description |
| `ktkf_ktlp_uid` | uniqueidentifier |  | Key of the rental request |
| `ktkf_teklif_durumu` | bit |  | Quotation status |
| `ktkf_kapama_nedeni_kodu` | nvarchar |  | Closing reason code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ktkf_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = ktkf_firmano |
| `ktkf_cari_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = ktkf_cari_kodu |
| `ktkf_depono` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | dep_no = ktkf_depono |
| `ktkf_temsilci_kodu` | [`CARI_PERSONEL_TANIMLARI`](01-cari-hesaplar.md#cari_personel_tanimlari) | cari_per_kod = ktkf_temsilci_kodu |
| `ktkf_yetkili_uid` | [`CARI_HESAP_YETKILILERI`](01-cari-hesaplar.md#cari_hesap_yetkilileri) | mye_Guid = ktkf_yetkili_uid |
| `ktkf_opno` | [`ODEME_PLANLARI`](02-cari-hareketler.md#odeme_planlari) | odp_no = ktkf_opno |
| `ktkf_ktlp_uid` | [`KIRALAMA_TALEP_HAREKETLERI`](#kiralama_talep_hareketleri) | ktlp_Guid = ktkf_ktlp_uid |
| `ktkf_kapama_nedeni_kodu` | [`KAPAMA_NEDENLERI_TANIMLARI`](15-diger-tablolar.md#kapama_nedenleri_tanimlari) | Kpm_kod = ktkf_kapama_nedeni_kodu |

## KIRALAMA_TEKLIF_REVIZYONLARI

Revisions of rental offers

**Primary key:** `ktrv_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ktrv_Guid` | uniqueidentifier |  | Key of the record |
| `ktrv_firmano` | int |  | Company number |
| `ktrv_subeno` | int |  | Branch number |
| `ktrv_tarihi` | datetime |  | Date |
| `ktrv_evrakno_seri` | nvarchar |  | Document series |
| `ktrv_evrakno_sira` | int |  | Document sequence number |
| `ktrv_revizyonno` | int |  | Revision number |
| `ktrv_satirno` | int |  | Line number |
| `ktrv_hareket_tipi` | tinyint |  | Movement type |
| `ktrv_hareket_kodu` | nvarchar |  | Movement code |
| `ktrv_seri_no` | nvarchar |  | Serial number |
| `ktrv_kiralama_suresi` | int |  | Rental duration |
| `ktrv_miktari` | int |  | Quantity |
| `ktrv_gunluk_liste_fiyati` | float |  | Daily list price |
| `ktrv_haftalik_liste_fiyati` | float |  | Weekly list price |
| `ktrv_aylik_liste_fiyati` | float |  | Monthly list price |
| `ktrv_isktutari` | float |  | Discount amount |
| `ktrv_tutar` | float |  | Amount |
| `ktrv_satir_aciklama` | nvarchar |  | Line description |
| `ktrv_ktlp_uid` | uniqueidentifier |  | Key of the rental request |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ktrv_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = ktrv_firmano |
| `ktrv_ktlp_uid` | [`KIRALAMA_TALEP_HAREKETLERI`](#kiralama_talep_hareketleri) | ktlp_Guid = ktrv_ktlp_uid |

## KIRALAMA_SEVK_HAREKETLERI

Shipments of rented goods

**Primary key:** `ksvk_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ksvk_Guid` | uniqueidentifier |  | Key of the record |
| `ksvk_firmano` | int |  | Company number |
| `ksvk_subeno` | int |  | Branch number |
| `ksvk_tarihi` | datetime |  | Date |
| `ksvk_evrakno_seri` | nvarchar |  | Document series |
| `ksvk_evrakno_sira` | int |  | Document sequence number |
| `ksvk_satirno` | int |  | Line number |
| `ksvk_belgeno` | nvarchar |  | Document number |
| `ksvk_belge_tarihi` | datetime |  | Document date |
| `ksvk_cari_kodu` | nvarchar |  | Account code |
| `ksvk_adres_no` | int |  | Address number |
| `ksvk_kirakodu` | nvarchar |  | Rent code |
| `ksvk_giris_cikis` | tinyint |  | Whether it is a receipt or an issue |
| `ksvk_depono` | int |  | Warehouse number |
| `ksvk_nakliye_cari_kodu` | nvarchar |  | Transport account code |
| `ksvk_hareket_kodu` | nvarchar |  | Movement code |
| `ksvk_seri_no` | nvarchar |  | Serial number |
| `ksvk_sevktarihi` | datetime |  | Dispatch date |
| `ksvk_satir_aciklama` | nvarchar |  | Line description |
| `ksvk_khar_uid` | uniqueidentifier |  | Key of the rental movement |
| `ksvk_kmsayac` | int |  | Kilometre counter |
| `ksvk_sis_uid` | uniqueidentifier |  | Key of the service work order |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ksvk_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = ksvk_firmano |
| `ksvk_cari_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = ksvk_cari_kodu |
| `ksvk_depono` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | dep_no = ksvk_depono |
| `ksvk_nakliye_cari_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = ksvk_nakliye_cari_kodu |
| `ksvk_khar_uid` | [`KIRALAMA_HAREKETLERI`](15-diger-tablolar.md#kiralama_hareketleri) | khar_Guid = ksvk_khar_uid |
| `ksvk_sis_uid` | [`SERVIS_ISEMIRLERI`](15-diger-tablolar.md#servis_isemirleri) | sis_Guid = ksvk_sis_uid |

## KIRALAMA_MMO_TANIMLARI

MMO definitions used in rentals

**Primary key:** `kmmo_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `kmmo_Guid` | uniqueidentifier |  | Key of the record |
| `kmmo_rapor_tipi` | tinyint |  | Report type |
| `kmmo_rapor_kodu` | nvarchar |  | Report code |
| `kmmo_kontrol_tarihi` | datetime |  | Check date |
| `kmmo_rap_tarihi` | datetime |  | Report date |
| `kmmo_rap_no` | nvarchar |  | Report number |
| `kmmo_gecerlilik_tarihi` | datetime |  | Expiry date of validity |
| `kmmo_stok_kodu` | nvarchar |  | Stock code |
| `kmmo_cihaz_seri` | nvarchar |  | Device serial number |
| `kmmo_carikodu` | nvarchar |  | Account code |
| `kmmo_fatura_seri` | nvarchar |  | Invoice series |
| `kmmo_fatura_sira` | int |  | Invoice sequence number |
| `kmmo_fatura_tarihi` | datetime |  | Invoice date |
| `kmmo_tutar` | float |  | Amount |
| `kmmo_aciklama` | nvarchar |  | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `kmmo_stok_kodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = kmmo_stok_kodu |
| `kmmo_carikodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = kmmo_carikodu |

## AVMKIRA_TANIMLARI

Mall rent definitions

**Primary key:** `Avmk_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Avmk_Guid` | uniqueidentifier |  | Key of the record |
| `Avmk_kira_kodu` | nvarchar |  | Rent code |
| `Avmk_kira_ismi` | nvarchar |  | Rent name |
| `Avmk_baslangictarihi` | datetime |  | Start date |
| `Avmk_bitistarihi` | datetime |  | End date |
| `Avmk_sozlesmetarihi` | datetime |  | Agreement date |
| `Avmk_yertestarihi` | datetime |  | Handover date of the place |
| `Avmk_kirayontemi` | tinyint |  | Rent method |
| `Avmk_srmrkkodu` | nvarchar |  | Responsibility center code |
| `Avmk_Kiratan1kirablmkodu` | nvarchar |  | Code of rented unit 1 |
| `Avmk_Kiratan2kirablmkodu` | nvarchar |  | Code of rented unit 2 |
| `Avmk_Kiratan3kirablmkodu` | nvarchar |  | Code of rented unit 3 |
| `Avmk_Kiratan4kirablmkodu` | nvarchar |  | Code of rented unit 4 |
| `Avmk_Kiratan5kirablmkodu` | nvarchar |  | Code of rented unit 5 |
| `Avmk_Kiratan1kirablmbrutalan` | float |  | Gross area of rented unit 1 |
| `Avmk_Kiratan2kirablmbrutalan` | float |  | Gross area of rented unit 2 |
| `Avmk_Kiratan3kirablmbrutalan` | float |  | Gross area of rented unit 3 |
| `Avmk_Kiratan4kirablmbrutalan` | float |  | Gross area of rented unit 4 |
| `Avmk_Kiratan5kirablmbrutalan` | float |  | Gross area of rented unit 5 |
| `Avmk_Kiratan1kirablmnetalan` | float |  | Net area of rented unit 1 |
| `Avmk_Kiratan2kirablmnetalan` | float |  | Net area of rented unit 2 |
| `Avmk_Kiratan3kirablmnetalan` | float |  | Net area of rented unit 3 |
| `Avmk_Kiratan4kirablmnetalan` | float |  | Net area of rented unit 4 |
| `Avmk_Kiratan5kirablmnetalan` | float |  | Net area of rented unit 5 |
| `Avmk_Kiratan1kirablmkiratutari` | float |  | Rent amount of rented unit 1 |
| `Avmk_Kiratan2kirablmkiratutari` | float |  | Rent amount of rented unit 2 |
| `Avmk_Kiratan3kirablmkiratutari` | float |  | Rent amount of rented unit 3 |
| `Avmk_Kiratan4kirablmkiratutari` | float |  | Rent amount of rented unit 4 |
| `Avmk_Kiratan5kirablmkiratutari` | float |  | Rent amount of rented unit 5 |
| `Avmk_Kiratan1kirablmkiradvzcinsi` | tinyint |  | Rent currency of rented unit 1 |
| `Avmk_Kiratan2kirablmkiradvzcinsi` | tinyint |  | Rent currency of rented unit 2 |
| `Avmk_Kiratan3kirablmkiradvzcinsi` | tinyint |  | Rent currency of rented unit 3 |
| `Avmk_Kiratan4kirablmkiradvzcinsi` | tinyint |  | Rent currency of rented unit 4 |
| `Avmk_Kiratan5kirablmkiradvzcinsi` | tinyint |  | Rent currency of rented unit 5 |
| `Avmk_Kiratan1kirablmkiraperyodu` | tinyint |  | Rent period of rented unit 1 |
| `Avmk_Kiratan2kirablmkiraperyodu` | tinyint |  | Rent period of rented unit 2 |
| `Avmk_Kiratan3kirablmkiraperyodu` | tinyint |  | Rent period of rented unit 3 |
| `Avmk_Kiratan4kirablmkiraperyodu` | tinyint |  | Rent period of rented unit 4 |
| `Avmk_Kiratan5kirablmkiraperyodu` | tinyint |  | Rent period of rented unit 5 |
| `Avmk_brutalan` | float |  | Gross area |
| `Avmk_netalan` | float |  | Net area |
| `Avmk_pesinkira` | float |  | Prepaid rent |
| `Avmk_dvzcinsi` | tinyint |  | Currency |
| `Avmk_asgkiraodemevadesi` | smallint |  | Payment term of the minimum rent |
| `Avmk_ortgidodemevadesi` | smallint |  | Payment term of the common expenses |
| `Avmk_sektorkodu` | nvarchar |  | Sector code |
| `Avmk_OnaylayanKulNo` | smallint |  | Number of the approving user |
| `Avmk_SozlesmeOlustu_fl` | bit |  | 1 once the contract has been created |
| `Avmk_asgkiraodemecinsi` | tinyint |  | Payment type of the minimum rent |
| `Avmk_asgkiraodemegunu` | tinyint |  | Payment day of the minimum rent |
| `Avmk_markakodu` | nvarchar |  | Brand code |
| `Avmk_MagazaAcilisTarihi` | datetime |  | Store opening date |
| `Avmk_FaturaTebligSuresi` | smallint |  | Notification time of the invoice |
| `Avmk_SayacFaturaVadesi` | smallint |  | Meter invoice due date |
| `Avmk_ProjeKodu` | nvarchar |  | Project code |
| `Avmk_Malsahibi_fl` | bit |  | 1 if it is the owner |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Avmk_srmrkkodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = Avmk_srmrkkodu |
| `Avmk_OnaylayanKulNo` | [`KULLANICILAR`](14-genel-tanimlar.md#kullanicilar) | User_no = Avmk_OnaylayanKulNo |
| `Avmk_ProjeKodu` | [`PROJELER`](08-muhasebe.md#projeler) | pro_kodu = Avmk_ProjeKodu |

## AVMKIRA_ARTISLARI

Mall rent increases

**Primary key:** `AvmKA_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AvmKA_Guid` | uniqueidentifier |  | Key of the record |
| `AvmKA_kodu` | nvarchar |  | Code |
| `AvmKA_ismi` | nvarchar |  | Name |
| `AvmKA_aciklama` | nvarchar |  | Description |
| `AvmKA_orani` | float |  | Rate |

## AVMKIRA_ODEMELERI

Mall rent payments

**Primary key:** `Avmko_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Avmko_Guid` | uniqueidentifier |  | Key of the record |
| `Avmko_firma_no` | int |  | Company number |
| `Avmko_sube_no` | int |  | Branch number |
| `Avmko_tarihi` | datetime |  | Date |
| `Avmko_evrakno_seri` | nvarchar |  | Document series |
| `Avmko_evrakno_sira` | int |  | Document sequence number |
| `Avmko_satirno` | int |  | Line number |
| `Avmko_belge_no` | nvarchar |  | Document number |
| `Avmko_belge_tarih` | datetime |  | Document date |
| `Avmko_kirakodu` | nvarchar |  | Rent code |
| `Avmko_tutar` | float |  | Amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Avmko_firma_no` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = Avmko_firma_no |
| `Avmko_kirakodu` | [`AVMKIRA_TANIMLARI`](#avmkira_tanimlari) | Avmk_kira_kodu = Avmko_kirakodu |

## AVMCIRO_TANIMLARI

Mall turnover definitions

**Primary key:** `Avmc_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Avmc_Guid` | uniqueidentifier |  | Key of the record |
| `Avmc_cirokira_kodu` | nvarchar |  | Turnover rent code |
| `Avmc_cirobildirimperiyodu` | tinyint |  | Turnover reporting period |
| `Avmc_cirodegperyodu` | tinyint |  | Turnover evaluation period |
| `Avmc_cirodegdvzkriteri` | tinyint |  | Currency criterion of the turnover evaluation |
| `Avmc_cirodvzdegerleme` | tinyint |  | Currency valuation method of the turnover |
| `Avmc_cirobildirimgecikmesuresi` | smallint |  | Allowed delay in turnover reporting |
| `Avmc_cirobildirimsuresi` | smallint |  | Turnover reporting time |
| `Avmc_cirokiraodemevadesi` | smallint |  | Payment term of the turnover rent |
| `Avmc_cirokiraodemevadfyuz` | float |  | Late payment percentage of the turnover rent |
| `Avmc_cirokirahizmetkodu` | nvarchar |  | Service code of the turnover rent |
| `Avmc_cirokiraodemecinsi` | tinyint |  | Turnover rent payment type |
| `Avmc_cirokiraodemegunu` | tinyint |  | Turnover rent payment day |
| `Avmc_cirokirasiperyodu` | tinyint |  | Turnover rent period |
| `Avmc_cirokirasiperyodaraligi` | smallint |  | Period interval of the turnover rent |
| `Avmc_CiroKirasiHesYontemi` | tinyint |  | Calculation method of the turnover rent |
| `Avmc_cirokirasiorani` | float |  | Turnover rent rate |
| `Avmc_cirokirasiorani2` | float |  | Turnover rent rate 2 |
| `Avmc_cirokirasiorani3` | float |  | Turnover rent rate 3 |
| `Avmc_cirokirasi1Bastar` | datetime |  | Start of turnover rent period 1 |
| `Avmc_cirokirasi2Bastar` | datetime |  | Start of turnover rent period 2 |
| `Avmc_cirokirasi3Bastar` | datetime |  | Start of turnover rent period 3 |
| `Avmc_cirokirasi4Bastar` | datetime |  | Start of turnover rent period 4 |
| `Avmc_cirokirasi5Bastar` | datetime |  | Start of turnover rent period 5 |
| `Avmc_cirokirasi6Bastar` | datetime |  | Start of turnover rent period 6 |
| `Avmc_cirokirasi7Bastar` | datetime |  | Start of turnover rent period 7 |
| `Avmc_cirokirasi8Bastar` | datetime |  | Start of turnover rent period 8 |
| `Avmc_cirokirasi9Bastar` | datetime |  | Start of turnover rent period 9 |
| `Avmc_cirokirasi10Bastar` | datetime |  | Start of turnover rent period 10 |
| `Avmc_cirokirasi11Bastar` | datetime |  | Start of turnover rent period 11 |
| `Avmc_cirokirasi12Bastar` | datetime |  | Start of turnover rent period 12 |
| `Avmc_cirokirasi13Bastar` | datetime |  | Start of turnover rent period 13 |
| `Avmc_cirokirasi14Bastar` | datetime |  | Start of turnover rent period 14 |
| `Avmc_cirokirasi15Bastar` | datetime |  | Start of turnover rent period 15 |
| `Avmc_cirokirasi1Bittar` | datetime |  | End of turnover rent period 1 |
| `Avmc_cirokirasi2Bittar` | datetime |  | End of turnover rent period 2 |
| `Avmc_cirokirasi3Bittar` | datetime |  | End of turnover rent period 3 |
| `Avmc_cirokirasi4Bittar` | datetime |  | End of turnover rent period 4 |
| `Avmc_cirokirasi5Bittar` | datetime |  | End of turnover rent period 5 |
| `Avmc_cirokirasi6Bittar` | datetime |  | End of turnover rent period 6 |
| `Avmc_cirokirasi7Bittar` | datetime |  | End of turnover rent period 7 |
| `Avmc_cirokirasi8Bittar` | datetime |  | End of turnover rent period 8 |
| `Avmc_cirokirasi9Bittar` | datetime |  | End of turnover rent period 9 |
| `Avmc_cirokirasi10Bittar` | datetime |  | End of turnover rent period 10 |
| `Avmc_cirokirasi11Bittar` | datetime |  | End of turnover rent period 11 |
| `Avmc_cirokirasi12Bittar` | datetime |  | End of turnover rent period 12 |
| `Avmc_cirokirasi13Bittar` | datetime |  | End of turnover rent period 13 |
| `Avmc_cirokirasi14Bittar` | datetime |  | End of turnover rent period 14 |
| `Avmc_cirokirasi15Bittar` | datetime |  | End of turnover rent period 15 |
| `Avmc_cirokirasi1Orani` | float |  | Rate of turnover rent period 1 |
| `Avmc_cirokirasi2Orani` | float |  | Rate of turnover rent period 2 |
| `Avmc_cirokirasi3Orani` | float |  | Rate of turnover rent period 3 |
| `Avmc_cirokirasi4Orani` | float |  | Rate of turnover rent period 4 |
| `Avmc_cirokirasi5Orani` | float |  | Rate of turnover rent period 5 |
| `Avmc_cirokirasi6Orani` | float |  | Rate of turnover rent period 6 |
| `Avmc_cirokirasi7Orani` | float |  | Rate of turnover rent period 7 |
| `Avmc_cirokirasi8Orani` | float |  | Rate of turnover rent period 8 |
| `Avmc_cirokirasi9Orani` | float |  | Rate of turnover rent period 9 |
| `Avmc_cirokirasi10Orani` | float |  | Rate of turnover rent period 10 |
| `Avmc_cirokirasi11Orani` | float |  | Rate of turnover rent period 11 |
| `Avmc_cirokirasi12Orani` | float |  | Rate of turnover rent period 12 |
| `Avmc_cirokirasi13Orani` | float |  | Rate of turnover rent period 13 |
| `Avmc_cirokirasi14Orani` | float |  | Rate of turnover rent period 14 |
| `Avmc_cirokirasi15Orani` | float |  | Rate of turnover rent period 15 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Avmc_cirokirahizmetkodu` | [`HIZMET_HESAPLARI`](10-hizmet-masraf-demirbas.md#hizmet_hesaplari) | hiz_kod = Avmc_cirokirahizmetkodu |

## AVM_CIRO_HAREKETLERI

Turnover records of mall shops

**Primary key:** `ach_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ach_Guid` | uniqueidentifier |  | Key of the record |
| `ach_firmano` | int |  | Company number |
| `ach_subeno` | int |  | Branch number |
| `ach_cari_kodu` | nvarchar |  | Account code |
| `ach_kira_kodu` | nvarchar |  | Rent code |
| `ach_tarih` | datetime |  | Date |
| `ach_fis_sayisi` | int |  | Slip count |
| `ach_tutar` | float |  | Amount |
| `ach_CH_uid` | uniqueidentifier |  | Key of the account movement |
| `ach_CH2_uid` | uniqueidentifier |  | Key of account movement 2 |
| `ach_CH3_uid` | uniqueidentifier |  | Key of account movement 3 |
| `ach_fis_sayisi2` | int |  | Slip count 2 |
| `ach_fis_sayisi3` | int |  | Slip count 3 |
| `ach_tutar2` | float |  | Amount 2 |
| `ach_tutar3` | float |  | Amount 3 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ach_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = ach_firmano |
| `ach_cari_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = ach_cari_kodu |
| `ach_kira_kodu` | [`AVMKIRA_TANIMLARI`](#avmkira_tanimlari) | Avmk_kira_kodu = ach_kira_kodu |
| `ach_CH_uid` | [`CARI_HESAP_HAREKETLERI`](02-cari-hareketler.md#cari_hesap_hareketleri) | cha_Guid = ach_CH_uid |

## AVM_CARI_HASILAT_HAREKETLERI

Revenue records of mall tenants

**Primary key:** `CH_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CH_Guid` | uniqueidentifier |  | Key of the record |
| `CH_firmano` | int |  | Company number |
| `CH_subeno` | int |  | Branch number |
| `CH_evraktarihi` | datetime |  | Document date |
| `CH_evrakseri` | nvarchar |  | Document series |
| `CH_evraksira` | int |  | Document sequence number |
| `CH_evraksatir` | int |  | Line number |
| `CH_carikodu` | nvarchar |  | Account code |
| `CH_carisrmmrk` | nvarchar |  | Account responsibility center |
| `CH_tarihi` | datetime |  | Date |
| `CH_hizmetkodu` | nvarchar |  | Service code |
| `CH_aciklama` | nvarchar |  | Description |
| `CH_fiyati` | float |  | Price |
| `CH_grupno` | tinyint |  | Group number |
| `CH_opno` | int |  | Payment plan number |
| `CH_srmmrkkodu` | nvarchar |  | Responsibility center code |
| `CH_doviz_cins` | tinyint |  | Currency |
| `CH_doviz_kur` | float |  | Exchange rate |
| `CH_alt_doviz_kur` | float |  | Alternative currency exchange rate |
| `CH_OnaylayanKulNo` | smallint |  | Number of the approving user |
| `CH_cagrilabilir_fl` | bit |  | 1 if it can be called from another document |
| `CH_CiroKiraOrani` | float |  | Turnover rent rate |
| `CH_CiroKirasi` | float |  | Turnover rent |
| `CH_SozlesmeOlustu_fl` | bit |  | 1 once the contract has been created |
| `CH_KiraKodu` | nvarchar |  | Rent code |
| `CH_FisSayisi` | int |  | Slip count |
| `CH_AsgariKira` | float |  | Minimum rent |
| `CH_KesGerekCiroKirasi` | float |  | Turnover rent to be invoiced |
| `CH_KesGerekCiroKuru` | float |  | Exchange rate of the turnover rent to be invoiced |
| `CH_vergi_pntr` | tinyint |  | Tax index |
| `CH_vergi` | float |  | VAT amount |
| `CH_OrtakGider` | float |  | Common expense |
| `CH_ProjeKodu` | nvarchar |  | Project code |
| `CH_Dvzfiyati` | float |  | Price in foreign currency |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CH_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = CH_firmano |
| `CH_carikodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = CH_carikodu |
| `CH_carisrmmrk` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = CH_carisrmmrk |
| `CH_hizmetkodu` | [`HIZMET_HESAPLARI`](10-hizmet-masraf-demirbas.md#hizmet_hesaplari) | hiz_kod = CH_hizmetkodu |
| `CH_opno` | [`ODEME_PLANLARI`](02-cari-hareketler.md#odeme_planlari) | odp_no = CH_opno |
| `CH_srmmrkkodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = CH_srmmrkkodu |
| `CH_OnaylayanKulNo` | [`KULLANICILAR`](14-genel-tanimlar.md#kullanicilar) | User_no = CH_OnaylayanKulNo |
| `CH_ProjeKodu` | [`PROJELER`](08-muhasebe.md#projeler) | pro_kodu = CH_ProjeKodu |

## AVMKAPI_TANIMLARI

Mall entrances

**Primary key:** `kapi_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `kapi_Guid` | uniqueidentifier |  | Key of the record |
| `kapi_sitekod` | nvarchar |  | Complex code |
| `kapi_blokkod` | nvarchar |  | Block code |
| `kapi_katkod` | nvarchar |  | Floor code |
| `kapi_kod` | nvarchar |  | Code |
| `kapi_ismi` | nvarchar |  | Name |
| `kapi_turu` | tinyint |  | Type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `kapi_sitekod` | [`SITE_TANIMLARI`](#site_tanimlari) | site_kod = kapi_sitekod |
| `kapi_blokkod` | [`BLOK_TANIMLARI`](#blok_tanimlari) | blok_kod = kapi_blokkod |
| `kapi_katkod` | [`KAT_TANIMLARI`](#kat_tanimlari) | kat_kod = kapi_katkod |

## AVMKAPI_HAREKETLERI

Mall entrance traffic records

**Primary key:** `kapih_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `kapih_Guid` | uniqueidentifier |  | Key of the record |
| `kapih_firmano` | int |  | Company number |
| `kapih_subeno` | int |  | Branch number |
| `kapih_kapikodu` | nvarchar |  | Door code |
| `kapih_tarih` | datetime |  | Date |
| `kapih_ziyaretci_sayisi` | int |  | Visitor count |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `kapih_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = kapih_firmano |
| `kapih_kapikodu` | [`AVMKAPI_TANIMLARI`](#avmkapi_tanimlari) | kapi_kod = kapih_kapikodu |

## AVM_SAYACLARI

Mall meters

**Primary key:** `Avmsyc_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Avmsyc_Guid` | uniqueidentifier |  | Key of the record |
| `Avmsyc_turu` | tinyint |  | Type |
| `Avmsyc_cinsi` | tinyint |  | Type |
| `Avmsyc_tipi` | tinyint |  | Type |
| `Avmsyc_kod` | nvarchar |  | Code |
| `Avmsyc_ismi` | nvarchar |  | Name |
| `Avmsyc_sayacno` | nvarchar |  | Meter number |
| `Avmsyc_sozlesmeno` | nvarchar |  | Agreement number |
| `Avmsyc_blmkodu` | nvarchar |  | Department code |
| `Avmsyc_masrafhizmetkodu` | nvarchar |  | Expense service code |
| `Avmsyc_merkezisayackodu` | nvarchar |  | Central meter code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Avmsyc_blmkodu` | [`BAGIMSIZ_BOLUM_TANIMLARI`](#bagimsiz_bolum_tanimlari) | blm_kod = Avmsyc_blmkodu |

## AVM_SAYAC_HAREKETLERI

Mall meter readings

**Primary key:** `Avmsh_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Avmsh_Guid` | uniqueidentifier |  | Key of the record |
| `Avmsh_turu` | tinyint |  | Type |
| `Avmsh_firma_no` | int |  | Company number |
| `Avmsh_sube_no` | int |  | Branch number |
| `Avmsh_tarihi` | datetime |  | Date |
| `Avmsh_evrakno_seri` | nvarchar |  | Document series |
| `Avmsh_evrakno_sira` | int |  | Document sequence number |
| `Avmsh_satirno` | int |  | Line number |
| `Avmsh_belge_no` | nvarchar |  | Document number |
| `Avmsh_belge_tarih` | datetime |  | Document date |
| `Avmsh_sayackodu` | nvarchar |  | Meter code |
| `Avmsh_sonokuma` | float |  | Last reading |
| `Avmsh_fat_uid` | uniqueidentifier |  | Key of the invoice movement |
| `Avmsh_aciklama` | nvarchar |  | Description |
| `Avmsh_kaltut_fat_uid` | uniqueidentifier |  | Key of the invoice for the remaining amount |
| `Avmsh_merkez_sayac_uid` | uniqueidentifier |  | Key of the central meter movement |
| `Avmsh_yansitma_dekont_uid` | uniqueidentifier |  | Key of the allocation voucher |
| `Avmsh_kayipyuzdesi` | float |  | Loss percentage |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Avmsh_firma_no` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = Avmsh_firma_no |
| `Avmsh_sayackodu` | [`AVM_SAYACLARI`](#avm_sayaclari) | Avmsyc_kod = Avmsh_sayackodu |
| `Avmsh_fat_uid` | [`CARI_HESAP_HAREKETLERI`](02-cari-hareketler.md#cari_hesap_hareketleri) | cha_Guid = Avmsh_fat_uid |

## ISTASYON_ADALARI

Pump islands at the station

**Primary key:** `ada_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ada_Guid` | uniqueidentifier |  | Key of the record |
| `ada_kod` | nvarchar |  | Code |
| `ada_ismi` | nvarchar |  | Name |
| `ada_aciklama` | nvarchar |  | Description |

## ISTASYON_SAYACLARI

Station meters

**Primary key:** `s_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `s_Guid` | uniqueidentifier |  | Key of the record |
| `s_kod` | nvarchar |  | Code |
| `s_ismi` | nvarchar |  | Name |
| `s_firma_no` | int |  | Company number |
| `s_sube_no` | int |  | Branch number |
| `s_hareket_tipi` | tinyint |  | Movement type |
| `s_stokkodu` | nvarchar |  | Stock code |
| `s_adakodu` | nvarchar |  | Pump island code |
| `s_aciklama` | nvarchar |  | Description |
| `s_depono` | int |  | Warehouse number |
| `s_acilis` | float |  | Opening |
| `s_sube_sayackodu` | nvarchar |  | Branch meter code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `s_firma_no` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = s_firma_no |
| `s_stokkodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = s_stokkodu |
| `s_adakodu` | [`ISTASYON_ADALARI`](#istasyon_adalari) | ada_kod = s_adakodu |
| `s_depono` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | dep_no = s_depono |

## ISTASYON_SAYAC_HAREKETLERI

Station meter readings

**Primary key:** `sh_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sh_Guid` | uniqueidentifier |  | Key of the record |
| `sh_firma_no` | int |  | Company number |
| `sh_sube_no` | int |  | Branch number |
| `sh_kodu` | nvarchar |  | Code |
| `sh_acilis` | float |  | Opening |
| `sh_kapanis` | float |  | Closing |
| `sh_aktarma` | float |  | Transfer |
| `sh_birimfiyati` | float |  | Unit price |
| `sh_vardiyatarihi` | datetime |  | Shift date |
| `sh_vardiyano` | tinyint |  | Shift number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `sh_firma_no` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = sh_firma_no |

## ISTASYON_SAYAC_HAREKET_DETAYLARI

Details of meter readings

**Primary key:** `shdt_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `shdt_Guid` | uniqueidentifier |  | Key of the record |
| `shdt_firma_no` | int |  | Company number |
| `shdt_sube_no` | int |  | Branch number |
| `shdt_sayackodu` | nvarchar |  | Meter code |
| `shdt_depo_no` | int |  | Warehouse number |
| `shdt_stokkodu` | nvarchar |  | Stock code |
| `shdt_vardiyatarihi` | datetime |  | Shift date |
| `shdt_vardiyano` | tinyint |  | Shift number |
| `shdt_filokodu` | nvarchar |  | Fleet code |
| `shdt_carikodu` | nvarchar |  | Account code |
| `shdt_tagnumarasi` | nvarchar |  | Tag number |
| `shdt_plaka_veya_personel` | nvarchar |  | Licence plate or employee |
| `shdt_motorsaati` | float |  | Engine hours |
| `shdt_kilometre` | float |  | Kilometres |
| `shdt_satistipi` | tinyint |  | Sales type |
| `shdt_satistarihi` | datetime |  | Sale date |
| `shdt_satissirano` | int |  | Sales sequence number |
| `shdt_yakittipi` | tinyint |  | Fuel type |
| `shdt_birimfiyat` | float |  | Unit price |
| `shdt_miktar` | float |  | Quantity |
| `shdt_tutar` | float |  | Amount |
| `shdt_pompano` | tinyint |  | Pump number |
| `shdt_tabancano` | tinyint |  | Nozzle number |
| `shdt_odemeturu` | tinyint |  | Payment type |
| `shdt_aracplaka` | nvarchar |  | Vehicle license plate |
| `shdt_fisno` | int |  | Slip number |
| `shdt_odeme` | float |  | Payment amount |
| `shdt_indirim` | float |  | Discount |
| `shdt_hediyepuan` | float |  | Gift points |
| `shdt_hediyetutar` | float |  | Gift amount |
| `shdt_hediyekartno` | nvarchar |  | Gift card number |
| `shdt_netbirimfiyat` | float |  | Net unit price |
| `shdt_sth_uid` | uniqueidentifier |  | Key of the stock movement |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `shdt_firma_no` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = shdt_firma_no |
| `shdt_sayackodu` | [`ISTASYON_SAYACLARI`](#istasyon_sayaclari) | s_kod = shdt_sayackodu |
| `shdt_depo_no` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | dep_no = shdt_depo_no |
| `shdt_stokkodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = shdt_stokkodu |
| `shdt_carikodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = shdt_carikodu |
| `shdt_sth_uid` | [`STOK_HAREKETLERI`](04-stok-hareketleri-ve-depo.md#stok_hareketleri) | sth_Guid = shdt_sth_uid |

## ISTASYON_VARDIYA_CALISANLARI

Employees on a shift

**Primary key:** `vc_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `vc_Guid` | uniqueidentifier |  | Key of the record |
| `vc_firmano` | int |  | Company number |
| `vc_subeno` | int |  | Branch number |
| `vc_vardiyahesaptip` | tinyint |  | Type of the shift account |
| `vc_Tarihi` | datetime |  | Date |
| `vc_Numarasi` | tinyint |  | Number |
| `vc_pers_kodu` | nvarchar |  | Employee code |
| `vc_Acik_Kapali` | tinyint |  | Whether it is open or closed |
| `vc_ortak_pers_1` | nvarchar |  | Employee working together 1 |
| `vc_ortak_pers_2` | nvarchar |  | Employee working together 2 |
| `vc_ortak_pers_3` | nvarchar |  | Employee working together 3 |
| `vc_ortak_pers_4` | nvarchar |  | Employee working together 4 |
| `vc_ortak_pers_5` | nvarchar |  | Employee working together 5 |
| `vc_ortak_pers_6` | nvarchar |  | Employee working together 6 |
| `vc_ortak_pers_7` | nvarchar |  | Employee working together 7 |
| `vc_ortak_pers_8` | nvarchar |  | Employee working together 8 |
| `vc_ortak_pers_9` | nvarchar |  | Employee working together 9 |
| `vc_ortak_pers_10` | nvarchar |  | Employee working together 10 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `vc_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = vc_firmano |
| `vc_pers_kodu` | [`PERSONELLER`](13-personel.md#personeller) | per_kod = vc_pers_kodu |

## ISTASYON_VARDIYA_SATISLARI

Shift sales

**Primary key:** `vp_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `vp_Guid` | uniqueidentifier |  | Key of the record |
| `vp_firmano` | int |  | Company number |
| `vp_subeno` | int |  | Branch number |
| `vp_tarihi` | datetime |  | Date |
| `vp_Numarasi` | tinyint |  | Number |
| `vp_pers_kodu` | nvarchar |  | Employee code |
| `vp_stok_kodu` | nvarchar |  | Stock code |
| `vp_satis_miktari` | float |  | Sales quantity |
| `vp_satis_tutari` | float |  | Sales amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `vp_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = vp_firmano |
| `vp_pers_kodu` | [`PERSONELLER`](13-personel.md#personeller) | per_kod = vp_pers_kodu |
| `vp_stok_kodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = vp_stok_kodu |

## ISTASYON_VARDIYA_TAHSILATLARI

Shift collections

**Primary key:** `vn_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `vn_Guid` | uniqueidentifier |  | Key of the record |
| `vn_firmano` | int |  | Company number |
| `vn_subeno` | int |  | Branch number |
| `vn_vardiyahesaptip` | tinyint |  | Type of the shift account |
| `vn_Tarihi` | datetime |  | Date |
| `vn_Numarasi` | tinyint |  | Number |
| `vn_pers_kodu` | nvarchar |  | Employee code |
| `vn_sira_no` | int |  | Sequence number |
| `vn_kasa_banka_kodu` | nvarchar |  | Cash or bank code |
| `vn_Tahsilat_sekli` | tinyint |  | Collection method |
| `vn_Tutar` | float |  | Amount |
| `vn_Musteri_Komisyon` | float |  | Customer commission |
| `vn_VadeTarihi` | datetime |  | Due date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `vn_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = vn_firmano |
| `vn_pers_kodu` | [`PERSONELLER`](13-personel.md#personeller) | per_kod = vn_pers_kodu |

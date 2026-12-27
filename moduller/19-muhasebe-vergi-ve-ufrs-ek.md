# Muhasebe, Vergi ve UFRS Ek Tabloları Modülü

[← Ana sayfa](../README.md) · 37 tablo

Alan adları ve tipleri herkese açık bir tablo listesinden alındı, açıklamalar bu rehber için yazıldı. Çok sayıda numaralı alanı olan tablolarda her dizinin yalnızca ilk alanı gösterilir.
| Tablo | Açıklama | Alan |
|---|---|---|
| [`MUHASEBE_HESAP_BUTCESI`](#muhasebe_hesap_butcesi) | Muhasebe hesaplarının bütçeleri | 18 |
| [`BUTCE_MASTER`](#butce_master) | Bütçe başlıkları | 68 |
| [`BUTCE_DETAY`](#butce_detay) | Bütçe satırları | 21 |
| [`HESAP_MERKEZ_ANAHTAR_TANIMLARI`](#hesap_merkez_anahtar_tanimlari) | Hesapların merkezlere dağıtım anahtarları | 5 |
| [`CARI_DAGITIM_ANAHTARLARI`](#cari_dagitim_anahtarlari) | Cari dağıtım anahtarları | 9 |
| [`GELIR_GIDER_TANIMLARI`](#gelir_gider_tanimlari) | Gelir ve gider tanımları | 5 |
| [`HIZMET_MASRAF_SINIFLARI`](#hizmet_masraf_siniflari) | Hizmet ve masraf sınıfları | 3 |
| [`OZEL_MAHSUP_TANIMLARI`](#ozel_mahsup_tanimlari) | Özel mahsup fişi tanımları | 6 |
| [`OZEL_MAHSUP_DETAY_TANIMLARI`](#ozel_mahsup_detay_tanimlari) | Özel mahsup fişi tanımlarının satırları | 10 |
| [`OZEL_MATRAH_TANIMLARI`](#ozel_matrah_tanimlari) | KDV özel matrah tanımları | 3 |
| [`ISTISNA_TANIMLARI`](#istisna_tanimlari) | Vergi istisnaları | 4 |
| [`VERGI_FON_TANIMLARI`](#vergi_fon_tanimlari) | Vergi ve fon tanımları | 9 |
| [`VERGI_MUHASEBE_KODLARI`](#vergi_muhasebe_kodlari) | Vergilerin muhasebe hesap kodları | 12 |
| [`MUHTASAR_GRUPLARI`](#muhtasar_gruplari) | Muhtasar beyanname grupları | 19 |
| [`YASAL_PARAMETRELER`](#yasal_parametreler) | Yasal parametreler | 51 |
| [`FAYDALI_OMUR_KODLARI`](#faydali_omur_kodlari) | Demirbaş faydalı ömür kodları | 16 |
| [`ATIK_MUHASEBE_GRUPLARI`](#atik_muhasebe_gruplari) | Atık muhasebe grupları | 23 |
| [`ICRA_DAIRELERI`](#icra_daireleri) | İcra daireleri | 34 |
| [`FIRMA_MALIYIL_ISLETME_TANIMLARI`](#firma_maliyil_isletme_tanimlari) | Mali yılın işletme defteri tanımları | 76 |
| [`ISLETME_HAREKET_DETAYI`](#isletme_hareket_detayi) | İşletme defteri hareketlerinin ayrıntıları | 7 |
| [`IHRACAAT_KREDILERI`](#ihracaat_kredileri) | İhracat kredileri | 13 |
| [`HIZMET_ALIS_SOZLESMELERI`](#hizmet_alis_sozlesmeleri) | Hizmet alış sözleşmeleri | 29 |
| [`YATIRIM_TESVIK_DETAYLARI`](#yatirim_tesvik_detaylari) | Yatırım teşvik belgesi ayrıntıları | 15 |
| [`TASARRUF_TESVIK_OZETLERI`](#tasarruf_tesvik_ozetleri) | Tasarruf teşvik özetleri | 25 |
| [`MIZAN`](#mizan) | Mizan kayıtları | 31 |
| [`KONSMIZAN`](#konsmizan) | Konsolide mizan kayıtları | 18 |
| [`ENFMIZAN`](#enfmizan) | Enflasyon düzeltmesi mizanı | 24 |
| [`UFRS_FISLERI`](#ufrs_fisleri) | UFRS fişleri | 37 |
| [`UFRS_SOZLESMELERI`](#ufrs_sozlesmeleri) | UFRS kapsamındaki sözleşmeler | 15 |
| [`UFRS_CARI_HAREKET_DEGERLERI`](#ufrs_cari_hareket_degerleri) | Cari hareketlerin UFRS değerleri | 16 |
| [`UFRS_STOK_HAREKET_DEGERLERI`](#ufrs_stok_hareket_degerleri) | Stok hareketlerinin UFRS değerleri | 32 |
| [`UFRS_STOK_DEGER_DUSUKLUGU`](#ufrs_stok_deger_dusuklugu) | UFRS stok değer düşüklüğü kayıtları | 14 |
| [`DAGITIM_KONTROL`](#dagitim_kontrol) | Gider dağıtımının sonuç satırları | 13 |
| [`ENF600DETAY`](#enf600detay) | Enflasyon düzeltmesi: gelir hesaplarının ayrıntısı | 6 |
| [`ENFCARDETAY`](#enfcardetay) | Enflasyon düzeltmesi: cari dönem hareketlerinin ayrıntısı | 14 |
| [`ENFDVRDETAY`](#enfdvrdetay) | Enflasyon düzeltmesi: devreden tutarların ayrıntısı | 14 |
| [`FIRMA_SERBEST_HAREKET`](#firma_serbest_hareket) | Serbest meslek makbuzu hareketleri | 22 |

## MUHASEBE_HESAP_BUTCESI

Muhasebe hesaplarının bütçeleri

**Birincil anahtar:** `hesbut_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `hesbut_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `hesbut_HesapKodu` | nvarchar |  | Hesap kodu |
| `hesbut_FirmaNo` | int |  | Firma numarası |
| `hesbut_MaliYil` | int |  | Mali yıl |
| `hesbut_Donemler1` | float |  | 1. dönemin bütçe tutarı |
| `hesbut_Donemler2` | float |  | 2. dönemin bütçe tutarı |
| `hesbut_Donemler3` | float |  | 3. dönemin bütçe tutarı |
| `hesbut_Donemler4` | float |  | 4. dönemin bütçe tutarı |
| `hesbut_Donemler5` | float |  | 5. dönemin bütçe tutarı |
| `hesbut_Donemler6` | float |  | 6. dönemin bütçe tutarı |
| `hesbut_Donemler7` | float |  | 7. dönemin bütçe tutarı |
| `hesbut_Donemler8` | float |  | 8. dönemin bütçe tutarı |
| `hesbut_Donemler9` | float |  | 9. dönemin bütçe tutarı |
| `hesbut_Donemler10` | float |  | 10. dönemin bütçe tutarı |
| `hesbut_Donemler11` | float |  | 11. dönemin bütçe tutarı |
| `hesbut_Donemler12` | float |  | 12. dönemin bütçe tutarı |
| `hesbut_SrmKodu` | nvarchar |  | Sorumluluk merkezi kodu |
| `hesbut_projekodu` | nvarchar |  | Proje kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `hesbut_HesapKodu` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | `muh_hesap_kod = hesbut_HesapKodu` |
| `hesbut_FirmaNo` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = hesbut_FirmaNo` |
| `hesbut_SrmKodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | `som_kod = hesbut_SrmKodu` |
| `hesbut_projekodu` | [`PROJELER`](08-muhasebe.md#projeler) | `pro_kodu = hesbut_projekodu` |

## BUTCE_MASTER

Bütçe başlıkları

**Birincil anahtar:** `bm_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `bm_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `bm_butcekodu` | nvarchar |  | Bütçe kodu |
| `bm_butceadi` | nvarchar |  | Bütçe adı |
| `bm_firmano` | int |  | Firma numarası |
| `bm_butcetipi` | tinyint |  | Bütçe tipi |
| `bm_stok_detayi` | tinyint |  | Stok detayı |
| `bm_hizmet_detayi` | tinyint |  | Hizmet detayı |
| `bm_masraf_detayi` | tinyint |  | Masraf detayı |
| `bm_cari_detayi` | tinyint |  | Cari detayı |
| `bm_sorumlu_detayi` | tinyint |  | Sorumlu detayı |
| `bm_depo_detayi` | tinyint |  | Depo detayı |
| `bm_sormrk_detayi` | tinyint |  | Sorumluluk merkezi detayı |
| `bm_proje_detayi` | tinyint |  | Proje detayı |
| `bm_donem_tipi` | tinyint |  | Dönem tipi |
| `bm_deger_detayi1` | tinyint |  | 1. değerin türü |
| `bm_deger_detayi2` | tinyint |  | 2. değerin türü |
| `bm_deger_detayi3` | tinyint |  | 3. değerin türü |
| `bm_deger_detayi4` | tinyint |  | 4. değerin türü |
| `bm_deger_detayi5` | tinyint |  | 5. değerin türü |
| `bm_MaxTanimliDonem` | tinyint |  | Tanımlı en fazla dönem sayısı |
| `bm_Donem1_adi` | nvarchar |  | 1. dönemin adı |
| `bm_Donem2_adi` | nvarchar |  | 2. dönemin adı |
| `bm_Donem3_adi` | nvarchar |  | 3. dönemin adı |
| `bm_Donem4_adi` | nvarchar |  | 4. dönemin adı |
| `bm_Donem5_adi` | nvarchar |  | 5. dönemin adı |
| `bm_Donem6_adi` | nvarchar |  | 6. dönemin adı |
| `bm_Donem7_adi` | nvarchar |  | 7. dönemin adı |
| `bm_Donem8_adi` | nvarchar |  | 8. dönemin adı |
| `bm_Donem9_adi` | nvarchar |  | 9. dönemin adı |
| `bm_Donem10_adi` | nvarchar |  | 10. dönemin adı |
| `bm_Donem11_adi` | nvarchar |  | 11. dönemin adı |
| `bm_Donem12_adi` | nvarchar |  | 12. dönemin adı |
| `bm_Donem13_adi` | nvarchar |  | 13. dönemin adı |
| `bm_Donem14_adi` | nvarchar |  | 14. dönemin adı |
| `bm_Donem15_adi` | nvarchar |  | 15. dönemin adı |
| `bm_Donem16_adi` | nvarchar |  | 16. dönemin adı |
| `bm_Donem1_bas` | datetime |  | 1. dönemin başlangıcı |
| `bm_Donem2_bas` | datetime |  | 2. dönemin başlangıcı |
| `bm_Donem3_bas` | datetime |  | 3. dönemin başlangıcı |
| `bm_Donem4_bas` | datetime |  | 4. dönemin başlangıcı |
| `bm_Donem5_bas` | datetime |  | 5. dönemin başlangıcı |
| `bm_Donem6_bas` | datetime |  | 6. dönemin başlangıcı |
| `bm_Donem7_bas` | datetime |  | 7. dönemin başlangıcı |
| `bm_Donem8_bas` | datetime |  | 8. dönemin başlangıcı |
| `bm_Donem9_bas` | datetime |  | 9. dönemin başlangıcı |
| `bm_Donem10_bas` | datetime |  | 10. dönemin başlangıcı |
| `bm_Donem11_bas` | datetime |  | 11. dönemin başlangıcı |
| `bm_Donem12_bas` | datetime |  | 12. dönemin başlangıcı |
| `bm_Donem13_bas` | datetime |  | 13. dönemin başlangıcı |
| `bm_Donem14_bas` | datetime |  | 14. dönemin başlangıcı |
| `bm_Donem15_bas` | datetime |  | 15. dönemin başlangıcı |
| `bm_Donem16_bas` | datetime |  | 16. dönemin başlangıcı |
| `bm_Donem1_bit` | datetime |  | 1. dönemin bitişi |
| `bm_Donem2_bit` | datetime |  | 2. dönemin bitişi |
| `bm_Donem3_bit` | datetime |  | 3. dönemin bitişi |
| `bm_Donem4_bit` | datetime |  | 4. dönemin bitişi |
| `bm_Donem5_bit` | datetime |  | 5. dönemin bitişi |
| `bm_Donem6_bit` | datetime |  | 6. dönemin bitişi |
| `bm_Donem7_bit` | datetime |  | 7. dönemin bitişi |
| `bm_Donem8_bit` | datetime |  | 8. dönemin bitişi |
| `bm_Donem9_bit` | datetime |  | 9. dönemin bitişi |
| `bm_Donem10_bit` | datetime |  | 10. dönemin bitişi |
| `bm_Donem11_bit` | datetime |  | 11. dönemin bitişi |
| `bm_Donem12_bit` | datetime |  | 12. dönemin bitişi |
| `bm_Donem13_bit` | datetime |  | 13. dönemin bitişi |
| `bm_Donem14_bit` | datetime |  | 14. dönemin bitişi |
| `bm_Donem15_bit` | datetime |  | 15. dönemin bitişi |
| `bm_Donem16_bit` | datetime |  | 16. dönemin bitişi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `bm_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = bm_firmano` |

## BUTCE_DETAY

Bütçe satırları

**Birincil anahtar:** `bd_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `bd_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `bd_butcekodu` | nvarchar |  | Bütçe kodu |
| `bd_stok_hizmet` | tinyint |  | Stok mu hizmet mi olduğu |
| `bd_sh_detay_kodu` | nvarchar |  | Stok veya hizmet detay kodu |
| `bd_masraf_detay_kodu` | nvarchar |  | Masraf detay kodu |
| `bd_cari_detay_kodu` | nvarchar |  | Cari detay kodu |
| `bd_sorumlu_detay_kodu` | nvarchar |  | Sorumlu detay kodu |
| `bd_depo_detay_kodu` | nvarchar |  | Depo detay kodu |
| `bd_sormrk_detay_kodu` | nvarchar |  | Sorumluluk merkezi detay kodu |
| `bd_proje_detay_kodu` | nvarchar |  | Proje detay kodu |
| `bd_donem` | nvarchar |  | Dönem |
| `bd_deger_hedef1` | float |  | 1. hedef değer |
| `bd_deger_hedef2` | float |  | 2. hedef değer |
| `bd_deger_hedef3` | float |  | 3. hedef değer |
| `bd_deger_hedef4` | float |  | 4. hedef değer |
| `bd_deger_hedef5` | float |  | 5. hedef değer |
| `bd_deger_durum1` | float |  | 1. gerçekleşen değer |
| `bd_deger_durum2` | float |  | 2. gerçekleşen değer |
| `bd_deger_durum3` | float |  | 3. gerçekleşen değer |
| `bd_deger_durum4` | float |  | 4. gerçekleşen değer |
| `bd_deger_durum5` | float |  | 5. gerçekleşen değer |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `bd_butcekodu` | [`BUTCE_MASTER`](#butce_master) | `bm_butcekodu = bd_butcekodu` |

## HESAP_MERKEZ_ANAHTAR_TANIMLARI

Hesapların merkezlere dağıtım anahtarları

**Birincil anahtar:** `hma_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `hma_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `hma_hesap_kodu` | nvarchar |  | Hesap kodu |
| `hma_sor_merk_kodu` | nvarchar |  | Sorumluluk merkezi kodu |
| `hma_dag_anah_kodu` | nvarchar |  | Dağıtım anahtarı kodu |
| `hma_maliyet_dagitim_sekli` | tinyint |  | Maliyet dağıtım şekli |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `hma_hesap_kodu` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | `muh_hesap_kod = hma_hesap_kodu` |
| `hma_sor_merk_kodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | `som_kod = hma_sor_merk_kodu` |
| `hma_dag_anah_kodu` | [`DAGITIM_ANAHTARI_TANIMLARI`](15-diger-tablolar.md#dagitim_anahtari_tanimlari) | `dan_kod = hma_dag_anah_kodu` |

## CARI_DAGITIM_ANAHTARLARI

Cari dağıtım anahtarları

**Birincil anahtar:** `cdaganah_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `cdaganah_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `cdaganah_kod` | nvarchar |  | Kod |
| `cdaganah_gecerliliktarihi` | datetime |  | Geçerlilik tarihi |
| `cdaganah_satirno` | int |  | Satır numarası |
| `cdaganah_ismi` | nvarchar |  | Ad |
| `cdaganah_hesapkodu` | nvarchar |  | Hesap kodu |
| `cdaganah_proje` | nvarchar |  | Proje |
| `cdaganah_srmmrk` | nvarchar |  | Sorumluluk merkezi kodu |
| `cdaganah_puan` | float |  | Puan |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `cdaganah_hesapkodu` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | `muh_hesap_kod = cdaganah_hesapkodu` |
| `cdaganah_proje` | [`PROJELER`](08-muhasebe.md#projeler) | `pro_kodu = cdaganah_proje` |
| `cdaganah_srmmrk` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | `som_kod = cdaganah_srmmrk` |

## GELIR_GIDER_TANIMLARI

Gelir ve gider tanımları

**Birincil anahtar:** `ggt_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ggt_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `ggt_hesap_kod` | nvarchar |  | Hesap kodu |
| `ggt_srm_kod` | nvarchar |  | Sorumluluk merkezi kodu |
| `ggt_borc` | float |  | Borç tutarı |
| `ggt_alacak` | float |  | Alacak tutarı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ggt_hesap_kod` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | `muh_hesap_kod = ggt_hesap_kod` |
| `ggt_srm_kod` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | `som_kod = ggt_srm_kod` |

## HIZMET_MASRAF_SINIFLARI

Hizmet ve masraf sınıfları

**Birincil anahtar:** `hmsnf_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `hmsnf_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `hmsnf_kod` | nvarchar |  | Kod |
| `hmsnf_ismi` | nvarchar |  | Ad |

## OZEL_MAHSUP_TANIMLARI

Özel mahsup fişi tanımları

**Birincil anahtar:** `mh_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `mh_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `mh_OzMahkodu` | nvarchar |  | Özel mahsup kodu |
| `mh_OzMahAciklama` | nvarchar |  | Özel mahsup açıklaması |
| `mh_TakTarih` | datetime |  | Takvimin başlangıç tarihi |
| `mh_Takvim_1` | tinyint |  | Yılın 1. günü için seçim (1-366 arası numaralı alanlar) |
| `mh_ozmhuyar` | bit |  | Özel mahsup zamanı uyarılacaksa 1 |

## OZEL_MAHSUP_DETAY_TANIMLARI

Özel mahsup fişi tanımlarının satırları

**Birincil anahtar:** `mp_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `mp_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `mp_OzMahKodu` | nvarchar |  | Özel mahsup kodu |
| `mp_HesKodu` | nvarchar |  | Hesap kodu |
| `mp_SatirNo` | int |  | Satır numarası |
| `mp_Aciklama` | nvarchar |  | Açıklama |
| `mp_MahIslTip` | tinyint |  | Mahsup işlem tipi |
| `mp_Borc` | float |  | Borç tutarı |
| `mp_Alacak` | float |  | Alacak tutarı |
| `mp_SrmMrkzKodu` | nvarchar |  | Sorumluluk merkezi kodu |
| `mp_ProjeKodu` | nvarchar |  | Proje kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `mp_OzMahKodu` | [`OZEL_MAHSUP_TANIMLARI`](#ozel_mahsup_tanimlari) | `mh_OzMahkodu = mp_OzMahKodu` |
| `mp_HesKodu` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | `muh_hesap_kod = mp_HesKodu` |
| `mp_SrmMrkzKodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | `som_kod = mp_SrmMrkzKodu` |
| `mp_ProjeKodu` | [`PROJELER`](08-muhasebe.md#projeler) | `pro_kodu = mp_ProjeKodu` |

## OZEL_MATRAH_TANIMLARI

KDV özel matrah tanımları

**Birincil anahtar:** `ozm_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ozm_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `ozm_kod` | nvarchar |  | Kod |
| `ozm_aciklama` | nvarchar |  | Açıklama |

## ISTISNA_TANIMLARI

Vergi istisnaları

**Birincil anahtar:** `ist_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ist_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `ist_kod` | nvarchar |  | Kod |
| `ist_aciklama` | nvarchar |  | Açıklama |
| `ist_tipi` | tinyint |  | Tip |

## VERGI_FON_TANIMLARI

Vergi ve fon tanımları

**Birincil anahtar:** `vf_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `vf_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `vf_firma_no` | int |  | Firma numarası |
| `vf_sira_no` | smallint |  | Sıra numarası |
| `vf_kodu` | nvarchar |  | Kod |
| `vf_uzun_adi` | nvarchar |  | Uzun ad |
| `vf_kisa_adi` | nvarchar |  | Kısa ad |
| `vf_giris_masraf_kodu` | nvarchar |  | Giriş masraf kodu |
| `vf_giris_muh_kodu` | nvarchar |  | Giriş muhasebe kodu |
| `vf_cikis_muh_kodu` | nvarchar |  | Çıkış muhasebe kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `vf_firma_no` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = vf_firma_no` |
| `vf_giris_masraf_kodu` | [`MASRAF_HESAPLARI`](10-hizmet-masraf-demirbas.md#masraf_hesaplari) | `his_kod = vf_giris_masraf_kodu` |
| `vf_giris_muh_kodu` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | `muh_hesap_kod = vf_giris_muh_kodu` |
| `vf_cikis_muh_kodu` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | `muh_hesap_kod = vf_cikis_muh_kodu` |

## VERGI_MUHASEBE_KODLARI

Vergilerin muhasebe hesap kodları

**Birincil anahtar:** `vmk_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `vmk_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `vmk_firmano` | int |  | Firma numarası |
| `vmk_maliyil` | int |  | Mali yıl |
| `vmk_kayitID` | int |  | Yasaklı kaydın anahtarı |
| `vmk_hesaplanankdvmuhkodu` | nvarchar |  | Hesaplanan KDV muhasebe kodu |
| `vmk_indirilenkdvmuhkodu` | nvarchar |  | İndirilecek KDV muhasebe kodu |
| `vmk_satisiadekdvmuhkodu` | nvarchar |  | Satış iade KDV muhasebe kodu |
| `vmk_alisiadekdvmuhkodu` | nvarchar |  | Alış iade KDV muhasebe kodu |
| `vmk_indirilenkdvtevmuhkodu` | nvarchar |  | Tevkifatlı indirilecek KDV muhasebe kodu |
| `vmk_odenecekkdvmuhkodu` | nvarchar |  | Ödenecek KDV muhasebe kodu |
| `vmk_ilaveedilecekkdvmuhkodu` | nvarchar |  | İlave edilecek KDV muhasebe kodu |
| `vmk_ihrackarskdvmuhkodu` | nvarchar |  | İhraç kayıtlı satış KDV muhasebe kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `vmk_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = vmk_firmano` |
| `vmk_hesaplanankdvmuhkodu` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | `muh_hesap_kod = vmk_hesaplanankdvmuhkodu` |
| `vmk_indirilenkdvmuhkodu` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | `muh_hesap_kod = vmk_indirilenkdvmuhkodu` |
| `vmk_odenecekkdvmuhkodu` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | `muh_hesap_kod = vmk_odenecekkdvmuhkodu` |

## MUHTASAR_GRUPLARI

Muhtasar beyanname grupları

**Birincil anahtar:** `mg_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `mg_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `mg_kodu` | nvarchar |  | Kod |
| `mg_aciklama` | nvarchar |  | Açıklama |
| `mg_isletme_fl` | bit |  | İşletme defterinde kullanılıyorsa 1 |
| `mg_uygulamasekli` | tinyint |  | Uygulama şekli |
| `mg_vergidairesi` | nvarchar |  | Vergi dairesi |
| `mg_Muh_gv_tesvik` | tinyint |  | Gelir vergisi teşviki |
| `mg_MuhTurKodu1` | int |  | 1. vergi türünün kodu (1-40 arası numaralı alanlar) |
| `mg_MuhKodlari1` | nvarchar |  | 1. vergi türünün muhasebe kodu (1-40 arası numaralı alanlar) |
| `mg_MuhOranlari1` | float |  | 1. vergi türünün oranı (1-40 arası numaralı alanlar) |
| `mg_EvrakOku` | bit |  | Evraklar okunacaksa 1 |
| `mg_TahsilatMuhKodlari1` | nvarchar |  | 1. tahsilat muhasebe kodu |
| `mg_TahsilatMuhKodlari2` | nvarchar |  | 2. tahsilat muhasebe kodu |
| `mg_TahsilatMuhKodlari3` | nvarchar |  | 3. tahsilat muhasebe kodu |
| `mg_TahsilatMuhKodlari4` | nvarchar |  | 4. tahsilat muhasebe kodu |
| `mg_TahsilatMuhKodlari5` | nvarchar |  | 5. tahsilat muhasebe kodu |
| `mg_faaliyettipi` | tinyint |  | Faaliyet tipi |
| `mg_yurticihasilat` | float |  | Yurt içi hasılat |
| `mg_yurtdisihasilat` | float |  | Yurt dışı hasılat |

## YASAL_PARAMETRELER

Yasal parametreler

**Birincil anahtar:** `ysl_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ysl_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `ysl_gunluk_cal_saati` | float |  | Günlük çalışma saati |
| `ysl_ver_muaf_cocuk_adedi` | smallint |  | Vergiden muaf çocuk sayısı |
| `ysl_cocuk_yard_muafiyeti` | float |  | Çocuk yardımı muafiyeti |
| `ysl_kazanc_aciklamasi1` | nvarchar |  | 1. kazancın adı |
| `ysl_kazanc_aciklamasi2` | nvarchar |  | 2. kazancın adı |
| `ysl_kazanc_aciklamasi3` | nvarchar |  | 3. kazancın adı |
| `ysl_kazanc_aciklamasi4` | nvarchar |  | 4. kazancın adı |
| `ysl_kazanc_aciklamasi5` | nvarchar |  | 5. kazancın adı |
| `ysl_kazanc_aciklamasi6` | nvarchar |  | 6. kazancın adı |
| `ysl_ek_kazanc_aciklamasi1` | nvarchar |  | 1. ek kazancın adı |
| `ysl_ek_kazanc_aciklamasi2` | nvarchar |  | 2. ek kazancın adı |
| `ysl_ek_kazanc_aciklamasi3` | nvarchar |  | 3. ek kazancın adı |
| `ysl_ek_kazanc_aciklamasi4` | nvarchar |  | 4. ek kazancın adı |
| `ysl_ek_kazanc_aciklamasi5` | nvarchar |  | 5. ek kazancın adı |
| `ysl_ek_kazanc_aciklamasi6` | nvarchar |  | 6. ek kazancın adı |
| `ysl_ek_kazanc_aciklamasi7` | nvarchar |  | 7. ek kazancın adı |
| `ysl_ek_kazanc_aciklamasi8` | nvarchar |  | 8. ek kazancın adı |
| `ysl_ek_kazanc_aciklamasi9` | nvarchar |  | 9. ek kazancın adı |
| `ysl_ek_kazanc_aciklamasi10` | nvarchar |  | 10. ek kazancın adı |
| `ysl_ek_kazanc_aciklamasi11` | nvarchar |  | 11. ek kazancın adı |
| `ysl_sosyal_yardim_aciklamasi1` | nvarchar |  | 1. sosyal yardımın adı (1-32 arası numaralı alanlar) |
| `ysl_kesinti_aciklamasi1` | nvarchar |  | 1. kesintinin adı (1-24 arası numaralı alanlar) |
| `ysl_issizlik_sigortasi_per_payi` | float |  | İşsizlik sigortası personel payı |
| `ysl_issizlik_sigortasi_isv_payi` | float |  | İşsizlik sigortası işveren payı |
| `ysl_normal_asgari_ucret` | float |  | Normal asgari ücret |
| `ysl_yillik_asgari_ucret` | float |  | Yıllık asgari ücret |
| `ysl_kidem_tazminat_tavani` | float |  | Kıdem tazminat tavanı |
| `ysl_normal_matrah_tabani` | float |  | SGK matrah tabanı |
| `ysl_normal_matrah_tavani` | float |  | SGK matrah tavanı |
| `ysl_damga_vergisi_orani` | float |  | Damga vergisi oranı |
| `ysl_gelirver_gustsinir1` | float |  | 1. gelir vergisi diliminin üst sınırı |
| `ysl_gelirver_gustsinir2` | float |  | 2. gelir vergisi diliminin üst sınırı |
| `ysl_gelirver_gustsinir3` | float |  | 3. gelir vergisi diliminin üst sınırı |
| `ysl_gelirver_gustsinir4` | float |  | 4. gelir vergisi diliminin üst sınırı |
| `ysl_gelirver_gustsinir5` | float |  | 5. gelir vergisi diliminin üst sınırı |
| `ysl_gelirver_gustsinir6` | float |  | 6. gelir vergisi diliminin üst sınırı |
| `ysl_gelirver_gustsinir7` | float |  | 7. gelir vergisi diliminin üst sınırı |
| `ysl_gelirver_gustsinir8` | float |  | 8. gelir vergisi diliminin üst sınırı |
| `ysl_gelirver_gelirver1` | float |  | 1. gelir vergisi diliminin oranı |
| `ysl_gelirver_gelirver2` | float |  | 2. gelir vergisi diliminin oranı |
| `ysl_gelirver_gelirver3` | float |  | 3. gelir vergisi diliminin oranı |
| `ysl_gelirver_gelirver4` | float |  | 4. gelir vergisi diliminin oranı |
| `ysl_gelirver_gelirver5` | float |  | 5. gelir vergisi diliminin oranı |
| `ysl_gelirver_gelirver6` | float |  | 6. gelir vergisi diliminin oranı |
| `ysl_gelirver_gelirver7` | float |  | 7. gelir vergisi diliminin oranı |
| `ysl_gelirver_gelirver8` | float |  | 8. gelir vergisi diliminin oranı |
| `ysl_otobes_baslangic_tarihi` | datetime |  | Otomatik BES başlangıç tarihi |
| `ysl_otobes_orani` | float |  | Otomatik BES oranı |
| `ysl_max_icraorani` | float |  | Azami icra kesintisi oranı |
| `ysl_gunluk_yemek_gv_muafiyeti` | float |  | Günlük yemek bedeli gelir vergisi muafiyeti |

## FAYDALI_OMUR_KODLARI

Demirbaş faydalı ömür kodları

**Birincil anahtar:** `FayOmur_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FayOmur_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `FayOmur_kodu` | nvarchar |  | Kod |
| `FayOmur_aciklama` | nvarchar |  | Açıklama |
| `FayOmur_aciklama2` | nvarchar |  | 2. açıklama |
| `FayOmur_aciklama3` | nvarchar |  | 3. açıklama |
| `FayOmur_aciklama4` | nvarchar |  | 4. açıklama |
| `FayOmur_aciklama5` | nvarchar |  | 5. açıklama |
| `FayOmur_aciklama6` | nvarchar |  | 6. açıklama |
| `FayOmur_aciklama7` | nvarchar |  | 7. açıklama |
| `FayOmur_aciklama8` | nvarchar |  | 8. açıklama |
| `FayOmur_aciklama9` | nvarchar |  | 9. açıklama |
| `FayOmur_aciklama10` | nvarchar |  | 10. açıklama |
| `FayOmur_sure` | smallint |  | Süre |
| `FayOmur_oran` | float |  | Oran |
| `FayOmur_oran2` | float |  | 2. oran |
| `FayOmur_oran3` | float |  | 3. oran |

## ATIK_MUHASEBE_GRUPLARI

Atık muhasebe grupları

**Birincil anahtar:** `atkmuh_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `atkmuh_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `atkmuh_kod` | nvarchar |  | Kod |
| `atkmuh_ismi` | nvarchar |  | Ad |
| `atkmuh_muh_kod` | nvarchar |  | Muhasebe hesap kodu |
| `atkmuh_birik_amort_muh` | nvarchar |  | Birikmiş amortisman hesabı |
| `atkmuh_ydf_muh_kod` | nvarchar |  | Yeniden değerleme fonu muhasebe kodu |
| `atkmuh_amorgider_muhkod` | nvarchar |  | Amortisman gideri hesabı |
| `atkmuh_maliyet_artis_mu` | nvarchar |  | Maliyet artış fonu muhasebe kodu |
| `atkmuh_satis_kar_muhkod` | nvarchar |  | Demirbaş satış kârı hesabı |
| `atkmuh_satis_zarar_muhk` | nvarchar |  | Demirbaş satış zararı hesabı |
| `atkmuh_yeni_fon_muhkodu` | nvarchar |  | Yenileme fonu muhasebe kodu |
| `atkmuh_SermEkgmStsKaz_m` | nvarchar |  | Sermayeye eklenecek satış kazancı muhasebe kodu |
| `atkmuh_amorgidkar_muhkod` | nvarchar |  | Gidere yazılmayan amortismanın muhasebe kodu * |
| `atkmuh_yatirimtes_muhkod` | nvarchar |  | Yatırım teşvik muhasebe kodu |
| `atkmuh_amort_masraf_kodu` | nvarchar |  | Amortismanın masraf kodu |
| `atkmuh_ufrsfark_muh_kodu` | nvarchar |  | UFRS farkı muhasebe kodu |
| `atkmuh_birik_amort_ufrsfark_kodu` | nvarchar |  | Birikmiş amortisman UFRS farkı kodu |
| `atkmuh_yds_ufrsfark_kodu` | nvarchar |  | Yeniden değerleme UFRS farkı muhasebe kodu |
| `atkmuh_amorgider_ufrsfark_kodu` | nvarchar |  | Amortisman gideri UFRS farkı kodu |
| `atkmuh_maliyet_artis_ufrsfark_kodu` | nvarchar |  | Maliyet artış UFRS farkı kodu |
| `atkmuh_satis_kar_ufrsfark_kodu` | nvarchar |  | Satış kâr UFRS farkı kodu |
| `atkmuh_satis_zarar_ufrsfark_kodu` | nvarchar |  | Satış zarar UFRS farkı kodu |
| `atkmuh_yeni_fon_ufrsfark_kodu` | nvarchar |  | Yeni fon UFRS farkı kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `atkmuh_muh_kod` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | `muh_hesap_kod = atkmuh_muh_kod` |
| `atkmuh_birik_amort_muh` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | `muh_hesap_kod = atkmuh_birik_amort_muh` |
| `atkmuh_ydf_muh_kod` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | `muh_hesap_kod = atkmuh_ydf_muh_kod` |
| `atkmuh_amorgider_muhkod` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | `muh_hesap_kod = atkmuh_amorgider_muhkod` |
| `atkmuh_satis_kar_muhkod` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | `muh_hesap_kod = atkmuh_satis_kar_muhkod` |
| `atkmuh_satis_zarar_muhk` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | `muh_hesap_kod = atkmuh_satis_zarar_muhk` |
| `atkmuh_yeni_fon_muhkodu` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | `muh_hesap_kod = atkmuh_yeni_fon_muhkodu` |

## ICRA_DAIRELERI

İcra daireleri

**Birincil anahtar:** `id_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `id_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `id_kodu` | nvarchar |  | Kod |
| `id_adi` | nvarchar |  | Ad |
| `id_eskiadi` | nvarchar |  | Eski ad |
| `id_vergino` | nvarchar |  | Vergi numarası |
| `id_IBAN1` | nvarchar |  | 1. IBAN |
| `id_IBAN2` | nvarchar |  | 2. IBAN |
| `id_IBAN3` | nvarchar |  | 3. IBAN |
| `id_banka_tcmb_kod1` | nvarchar |  | 1. banka kodu |
| `id_banka_tcmb_kod2` | nvarchar |  | 2. banka kodu |
| `id_banka_tcmb_kod3` | nvarchar |  | 3. banka kodu |
| `id_banka_tcmb_subekod1` | nvarchar |  | 1. banka şube kodu |
| `id_banka_tcmb_subekod2` | nvarchar |  | 2. banka şube kodu |
| `id_banka_tcmb_subekod3` | nvarchar |  | 3. banka şube kodu |
| `id_banka_hesapno1` | nvarchar |  | 1. banka hesap numarası |
| `id_banka_hesapno2` | nvarchar |  | 2. banka hesap numarası |
| `id_banka_hesapno3` | nvarchar |  | 3. banka hesap numarası |
| `id_cadde` | nvarchar |  | Cadde |
| `id_mahalle` | nvarchar |  | Mahalle |
| `id_sokak` | nvarchar |  | Sokak |
| `id_Semt` | nvarchar |  | Semt |
| `id_Apt_No` | nvarchar |  | Apartman numarası |
| `id_Daire_No` | nvarchar |  | Daire numarası |
| `id_posta_kodu` | nvarchar |  | Posta kodu |
| `id_ilce` | nvarchar |  | İlçe |
| `id_il` | nvarchar |  | İl |
| `id_ulke` | nvarchar |  | Ülke |
| `id_adres_kodu` | nvarchar |  | Adres kodu |
| `id_tel_ulke_kodu` | nvarchar |  | Telefon ülke kodu |
| `id_tel_bolge_kodu` | nvarchar |  | Telefon alan kodu |
| `id_tel_no1` | nvarchar |  | 1. telefon numarası |
| `id_tel_no2` | nvarchar |  | 2. telefon numarası |
| `id_tel_faxno` | nvarchar |  | Faks numarası |
| `id_tel_modem` | nvarchar |  | Modem telefonu |

## FIRMA_MALIYIL_ISLETME_TANIMLARI

Mali yılın işletme defteri tanımları

**Birincil anahtar:** `fmit_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `fmit_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `fmit_firmasirano` | int |  | Firma sıra numarası |
| `fmit_maliyil` | int |  | Mali yıl |
| `fmit_isletme_devir_vergi` | float |  | Devreden vergi tutarı |
| `fmit_isletme_devir_atik_vergi` | float |  | Atıl kıymetten devreden vergi tutarı |
| `fmit_isletme_atik_kdv_dokulmesin` | bit |  | Atıl kıymet KDV'si dökülmeyecekse 1 |
| `fmit_isletme_asgarikarhaddi` | float |  | Asgari kâr haddi |
| `fmit_amortisman_demirbas` | nvarchar |  | Demirbaş amortismanı hesabı |
| `fmit_amortisman_makine` | nvarchar |  | Makine amortismanı hesabı |
| `fmit_brut_ucret_imalat` | nvarchar |  | Brüt ücret hesabı, imalat |
| `fmit_isveren_sgk_imalat` | nvarchar |  | İşveren SGK payı hesabı, imalat |
| `fmit_isveren_iss_imalat` | nvarchar |  | İşveren işsizlik sigortası hesabı, imalat |
| `fmit_brut_ucret_pazarlama` | nvarchar |  | Brüt ücret hesabı, pazarlama |
| `fmit_isveren_sgk_pazarlama` | nvarchar |  | İşveren SGK payı hesabı, pazarlama |
| `fmit_isveren_iss_pazarlama` | nvarchar |  | İşveren işsizlik sigortası hesabı, pazarlama |
| `fmit_brut_ucret_genel` | nvarchar |  | Brüt ücret hesabı, genel yönetim |
| `fmit_isveren_sgk_genel` | nvarchar |  | İşveren SGK payı hesabı, genel yönetim |
| `fmit_isveren_iss_genel` | nvarchar |  | İşveren işsizlik sigortası hesabı, genel yönetim |
| `fmit_demirbas_satis_kar` | nvarchar |  | Demirbaş satış kârı hesabı |
| `fmit_demirbas_satis_zarar` | nvarchar |  | Demirbaş satış zararı hesabı |
| `fmit_demirbas_satis_vergi` | nvarchar |  | Demirbaş satış vergisi hesabı |
| `fmit_stok_alis_0` | nvarchar |  | 0. vergi oranında stok alış hesabı |
| `fmit_stok_alis_1` | nvarchar |  | 1. vergi oranında stok alış hesabı |
| `fmit_stok_alis_2` | nvarchar |  | 2. vergi oranında stok alış hesabı |
| `fmit_stok_alis_3` | nvarchar |  | 3. vergi oranında stok alış hesabı |
| `fmit_stok_alis_4` | nvarchar |  | 4. vergi oranında stok alış hesabı |
| `fmit_stok_alis_5` | nvarchar |  | 5. vergi oranında stok alış hesabı |
| `fmit_stok_alis_6` | nvarchar |  | 6. vergi oranında stok alış hesabı |
| `fmit_stok_alis_7` | nvarchar |  | 7. vergi oranında stok alış hesabı |
| `fmit_stok_alis_8` | nvarchar |  | 8. vergi oranında stok alış hesabı |
| `fmit_stok_alis_9` | nvarchar |  | 9. vergi oranında stok alış hesabı |
| `fmit_stok_alis_10` | nvarchar |  | 10. vergi oranında stok alış hesabı |
| `fmit_stok_satis_0` | nvarchar |  | 0. vergi oranında stok satış hesabı |
| `fmit_stok_satis_1` | nvarchar |  | 1. vergi oranında stok satış hesabı |
| `fmit_stok_satis_2` | nvarchar |  | 2. vergi oranında stok satış hesabı |
| `fmit_stok_satis_3` | nvarchar |  | 3. vergi oranında stok satış hesabı |
| `fmit_stok_satis_4` | nvarchar |  | 4. vergi oranında stok satış hesabı |
| `fmit_stok_satis_5` | nvarchar |  | 5. vergi oranında stok satış hesabı |
| `fmit_stok_satis_6` | nvarchar |  | 6. vergi oranında stok satış hesabı |
| `fmit_stok_satis_7` | nvarchar |  | 7. vergi oranında stok satış hesabı |
| `fmit_stok_satis_8` | nvarchar |  | 8. vergi oranında stok satış hesabı |
| `fmit_stok_satis_9` | nvarchar |  | 9. vergi oranında stok satış hesabı |
| `fmit_stok_satis_10` | nvarchar |  | 10. vergi oranında stok satış hesabı |
| `fmit_masraf_alis_0` | nvarchar |  | 0. vergi oranında masraf hesabı |
| `fmit_masraf_alis_1` | nvarchar |  | 1. vergi oranında masraf hesabı |
| `fmit_masraf_alis_2` | nvarchar |  | 2. vergi oranında masraf hesabı |
| `fmit_masraf_alis_3` | nvarchar |  | 3. vergi oranında masraf hesabı |
| `fmit_masraf_alis_4` | nvarchar |  | 4. vergi oranında masraf hesabı |
| `fmit_masraf_alis_5` | nvarchar |  | 5. vergi oranında masraf hesabı |
| `fmit_masraf_alis_6` | nvarchar |  | 6. vergi oranında masraf hesabı |
| `fmit_masraf_alis_7` | nvarchar |  | 7. vergi oranında masraf hesabı |
| `fmit_masraf_alis_8` | nvarchar |  | 8. vergi oranında masraf hesabı |
| `fmit_masraf_alis_9` | nvarchar |  | 9. vergi oranında masraf hesabı |
| `fmit_masraf_alis_10` | nvarchar |  | 10. vergi oranında masraf hesabı |
| `fmit_hizmet_satis_0` | nvarchar |  | 0. vergi oranında hizmet satış hesabı |
| `fmit_hizmet_satis_1` | nvarchar |  | 1. vergi oranında hizmet satış hesabı |
| `fmit_hizmet_satis_2` | nvarchar |  | 2. vergi oranında hizmet satış hesabı |
| `fmit_hizmet_satis_3` | nvarchar |  | 3. vergi oranında hizmet satış hesabı |
| `fmit_hizmet_satis_4` | nvarchar |  | 4. vergi oranında hizmet satış hesabı |
| `fmit_hizmet_satis_5` | nvarchar |  | 5. vergi oranında hizmet satış hesabı |
| `fmit_hizmet_satis_6` | nvarchar |  | 6. vergi oranında hizmet satış hesabı |
| `fmit_hizmet_satis_7` | nvarchar |  | 7. vergi oranında hizmet satış hesabı |
| `fmit_hizmet_satis_8` | nvarchar |  | 8. vergi oranında hizmet satış hesabı |
| `fmit_hizmet_satis_9` | nvarchar |  | 9. vergi oranında hizmet satış hesabı |
| `fmit_hizmet_satis_10` | nvarchar |  | 10. vergi oranında hizmet satış hesabı |
| `fmit_gider_makbuzu_0` | nvarchar |  | 0. vergi oranında gider makbuzu hesabı |
| `fmit_gider_makbuzu_1` | nvarchar |  | 1. vergi oranında gider makbuzu hesabı |
| `fmit_gider_makbuzu_2` | nvarchar |  | 2. vergi oranında gider makbuzu hesabı |
| `fmit_gider_makbuzu_3` | nvarchar |  | 3. vergi oranında gider makbuzu hesabı |
| `fmit_gider_makbuzu_4` | nvarchar |  | 4. vergi oranında gider makbuzu hesabı |
| `fmit_gider_makbuzu_5` | nvarchar |  | 5. vergi oranında gider makbuzu hesabı |
| `fmit_gider_makbuzu_6` | nvarchar |  | 6. vergi oranında gider makbuzu hesabı |
| `fmit_gider_makbuzu_7` | nvarchar |  | 7. vergi oranında gider makbuzu hesabı |
| `fmit_gider_makbuzu_8` | nvarchar |  | 8. vergi oranında gider makbuzu hesabı |
| `fmit_gider_makbuzu_9` | nvarchar |  | 9. vergi oranında gider makbuzu hesabı |
| `fmit_gider_makbuzu_10` | nvarchar |  | 10. vergi oranında gider makbuzu hesabı |

## ISLETME_HAREKET_DETAYI

İşletme defteri hareketlerinin ayrıntıları

**Birincil anahtar:** `dtfis_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `dtfis_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `dtfis_har_uid` | uniqueidentifier |  | Bağlı hareketin anahtarı |
| `dtfis_satirno` | int |  | Satır numarası |
| `dtfis_stok_ismi` | nvarchar |  | Stok adı |
| `dtfis_aciklama` | nvarchar |  | Açıklama |
| `dtfis_miktar` | float |  | Miktar |
| `dtfis_tutar` | float |  | Tutar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `dtfis_har_uid` | [`ISLETME_HAREKETLERI`](15-diger-tablolar.md#isletme_hareketleri) | `dfis_Guid = dtfis_har_uid` |

## IHRACAAT_KREDILERI

İhracat kredileri

**Birincil anahtar:** `ihk_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ihk_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `ihk_kodu` | nvarchar |  | Kod |
| `ihk_adi` | nvarchar |  | Ad |
| `ihk_bankakodu` | nvarchar |  | Banka kodu |
| `ihk_tutar` | float |  | Tutar |
| `ihk_dovizcinsi` | tinyint |  | Döviz cinsi |
| `ihk_doviztutar` | float |  | Döviz tutarı |
| `ihk_usdtutar` | float |  | USD tutarı |
| `ihk_faizorani` | float |  | Faiz oranı |
| `ihk_faiztutari` | float |  | Faiz tutarı |
| `ihk_alindigitarih` | datetime |  | Kredinin alındığı tarih |
| `ihk_odemetarih` | datetime |  | Ödeme tarihi |
| `ihk_kapananusdtutar` | float |  | Kapanan USD tutarı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ihk_bankakodu` | [`BANKALAR`](07-kasa-ve-banka.md#bankalar) | `ban_kod = ihk_bankakodu` |

## HIZMET_ALIS_SOZLESMELERI

Hizmet alış sözleşmeleri

**Birincil anahtar:** `HAS_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `HAS_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `HAS_firmano` | int |  | Firma numarası |
| `HAS_subeno` | int |  | Şube numarası |
| `HAS_evraktarihi` | datetime |  | Evrak tarihi |
| `HAS_evrakseri` | nvarchar |  | Evrak serisi |
| `HAS_evraksira` | int |  | Evrak sıra numarası |
| `HAS_evraksatir` | int |  | Satır numarası |
| `HAS_carikodu` | nvarchar |  | Cari kodu |
| `HAS_carisrmmrk` | nvarchar |  | Cari sorumluluk merkezi |
| `HAS_tarihi` | datetime |  | Tarih |
| `HAS_masrafkodu` | nvarchar |  | Masraf kodu |
| `HAS_aciklama` | nvarchar |  | Açıklama |
| `HAS_fiyati` | float |  | Fiyat |
| `HAS_opno` | int |  | Ödeme planı numarası |
| `HAS_kesfatseri` | nvarchar |  | Kesilen fatura serisi |
| `HAS_kesfatsira` | int |  | Kesilen fatura sırası |
| `HAS_srmmrkkodu` | nvarchar |  | Sorumluluk merkezi kodu |
| `HAS_projekodu` | nvarchar |  | Proje kodu |
| `HAS_vergipntr` | tinyint |  | Verginin sıra numarası |
| `HAS_OnaylayanKulNo` | smallint |  | Onaylayan kullanıcının numarası |
| `HAS_cagrilabilir_fl` | bit |  | Başka evraktan çağrılabiliyorsa 1 |
| `HAS_carisozlesmekodu` | nvarchar |  | Cari sözleşme kodu |
| `HAS_grupno` | tinyint |  | Grup numarası |
| `HAS_doviz_cins` | tinyint |  | Döviz cinsi |
| `HAS_doviz_kur` | float |  | Döviz kuru |
| `HAS_alt_doviz_kur` | float |  | Alternatif döviz kuru |
| `HAS_saticikodu` | nvarchar |  | Satıcının kodu |
| `HAS_belgeno` | nvarchar |  | Belge numarası |
| `HAS_belge_tarih` | datetime |  | Belge tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `HAS_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = HAS_firmano` |
| `HAS_carikodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | `cari_kod = HAS_carikodu` |
| `HAS_carisrmmrk` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | `som_kod = HAS_carisrmmrk` |
| `HAS_masrafkodu` | [`MASRAF_HESAPLARI`](10-hizmet-masraf-demirbas.md#masraf_hesaplari) | `his_kod = HAS_masrafkodu` |
| `HAS_opno` | [`ODEME_PLANLARI`](02-cari-hareketler.md#odeme_planlari) | `odp_no = HAS_opno` |
| `HAS_srmmrkkodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | `som_kod = HAS_srmmrkkodu` |
| `HAS_projekodu` | [`PROJELER`](08-muhasebe.md#projeler) | `pro_kodu = HAS_projekodu` |
| `HAS_OnaylayanKulNo` | [`KULLANICILAR`](14-genel-tanimlar.md#kullanicilar) | `User_no = HAS_OnaylayanKulNo` |
| `HAS_carisozlesmekodu` | [`CARI_HESAP_SOZLESMELERI`](01-cari-hesaplar.md#cari_hesap_sozlesmeleri) | `csoz_sozlesmekodu = HAS_carisozlesmekodu` |
| `HAS_saticikodu` | [`CARI_PERSONEL_TANIMLARI`](01-cari-hesaplar.md#cari_personel_tanimlari) | `cari_per_kod = HAS_saticikodu` |

## YATIRIM_TESVIK_DETAYLARI

Yatırım teşvik belgesi ayrıntıları

**Birincil anahtar:** `YTD_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `YTD_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `YTD_YTKodu` | nvarchar |  | Yatırım teşvik belgesi kodu |
| `YTD_SatirNo` | int |  | Satır numarası |
| `YTD_Cinsi` | tinyint |  | Cins |
| `YTD_CinsKodu` | nvarchar |  | Cins kodu |
| `YTD_TeminCinsi` | tinyint |  | Temin cinsi |
| `YTD_Miktar` | float |  | Miktar |
| `YTD_Tutari` | float |  | Tutar |
| `YTD_KDVTutari` | float |  | KDV tutarı |
| `YTD_KDVIstKap_fl` | bit |  | KDV istisnası kapsamındaysa 1 |
| `YTD_MenseDoviz` | tinyint |  | Menşe dövizi |
| `YTD_MenseKuru` | float |  | Menşe kuru |
| `YTD_FobKuru` | float |  | FOB dövizinin kuru |
| `YTD_muhkodartikeli` | nvarchar |  | Muhasebe kodu artikeli |
| `YTD_faturalasmismiktar` | float |  | Faturalaşmış miktar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `YTD_YTKodu` | [`YATIRIM_TESVIKLERI`](15-diger-tablolar.md#yatirim_tesvikleri) | `YTTS_kodu = YTD_YTKodu` |

## TASARRUF_TESVIK_OZETLERI

Tasarruf teşvik özetleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `pto_ozet_yili` | smallint |  | Özet yılı |
| `pto_pttaylik1_tarih` | datetime |  | 1. ayın ödeme tarihi |
| `pto_pttaylik2_tarih` | datetime |  | 2. ayın ödeme tarihi |
| `pto_pttaylik3_tarih` | datetime |  | 3. ayın ödeme tarihi |
| `pto_pttaylik4_tarih` | datetime |  | 4. ayın ödeme tarihi |
| `pto_pttaylik5_tarih` | datetime |  | 5. ayın ödeme tarihi |
| `pto_pttaylik6_tarih` | datetime |  | 6. ayın ödeme tarihi |
| `pto_pttaylik7_tarih` | datetime |  | 7. ayın ödeme tarihi |
| `pto_pttaylik8_tarih` | datetime |  | 8. ayın ödeme tarihi |
| `pto_pttaylik9_tarih` | datetime |  | 9. ayın ödeme tarihi |
| `pto_pttaylik10_tarih` | datetime |  | 10. ayın ödeme tarihi |
| `pto_pttaylik11_tarih` | datetime |  | 11. ayın ödeme tarihi |
| `pto_pttaylik12_tarih` | datetime |  | 12. ayın ödeme tarihi |
| `pto_pttaylik1_BSube` | nvarchar |  | 1. ayın banka şubesi |
| `pto_pttaylik2_BSube` | nvarchar |  | 2. ayın banka şubesi |
| `pto_pttaylik3_BSube` | nvarchar |  | 3. ayın banka şubesi |
| `pto_pttaylik4_BSube` | nvarchar |  | 4. ayın banka şubesi |
| `pto_pttaylik5_BSube` | nvarchar |  | 5. ayın banka şubesi |
| `pto_pttaylik6_BSube` | nvarchar |  | 6. ayın banka şubesi |
| `pto_pttaylik7_BSube` | nvarchar |  | 7. ayın banka şubesi |
| `pto_pttaylik8_BSube` | nvarchar |  | 8. ayın banka şubesi |
| `pto_pttaylik9_BSube` | nvarchar |  | 9. ayın banka şubesi |
| `pto_pttaylik10_BSube` | nvarchar |  | 10. ayın banka şubesi |
| `pto_pttaylik11_BSube` | nvarchar |  | 11. ayın banka şubesi |
| `pto_pttaylik12_BSube` | nvarchar |  | 12. ayın banka şubesi |

## MIZAN

Mizan kayıtları

**Birincil anahtar:** `Mizan_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Mizan_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `Mizan_hesap_kodu` | nvarchar |  | Hesap kodu |
| `Mizan_sor_merk_kodu` | nvarchar |  | Sorumluluk merkezi kodu |
| `Mizan_Borc0` | float |  | 0. döviz grubunda borç toplamı |
| `Mizan_Borc1` | float |  | 1. döviz grubunda borç toplamı |
| `Mizan_Borc2` | float |  | 2. döviz grubunda borç toplamı |
| `Mizan_Borc3` | float |  | 3. döviz grubunda borç toplamı |
| `Mizan_Borc4` | float |  | 4. döviz grubunda borç toplamı |
| `Mizan_Borc5` | float |  | 5. döviz grubunda borç toplamı |
| `Mizan_Borc6` | float |  | 6. döviz grubunda borç toplamı |
| `Mizan_Alacak0` | float |  | 0. döviz grubunda alacak toplamı |
| `Mizan_Alacak1` | float |  | 1. döviz grubunda alacak toplamı |
| `Mizan_Alacak2` | float |  | 2. döviz grubunda alacak toplamı |
| `Mizan_Alacak3` | float |  | 3. döviz grubunda alacak toplamı |
| `Mizan_Alacak4` | float |  | 4. döviz grubunda alacak toplamı |
| `Mizan_Alacak5` | float |  | 5. döviz grubunda alacak toplamı |
| `Mizan_Alacak6` | float |  | 6. döviz grubunda alacak toplamı |
| `Mizan_Borcbakiye0` | float |  | 0. döviz grubunda borç bakiyesi |
| `Mizan_Borcbakiye1` | float |  | 1. döviz grubunda borç bakiyesi |
| `Mizan_Borcbakiye2` | float |  | 2. döviz grubunda borç bakiyesi |
| `Mizan_Borcbakiye3` | float |  | 3. döviz grubunda borç bakiyesi |
| `Mizan_Borcbakiye4` | float |  | 4. döviz grubunda borç bakiyesi |
| `Mizan_Borcbakiye5` | float |  | 5. döviz grubunda borç bakiyesi |
| `Mizan_Borcbakiye6` | float |  | 6. döviz grubunda borç bakiyesi |
| `Mizan_AlacakBakiye0` | float |  | 0. döviz grubunda alacak bakiyesi |
| `Mizan_AlacakBakiye1` | float |  | 1. döviz grubunda alacak bakiyesi |
| `Mizan_AlacakBakiye2` | float |  | 2. döviz grubunda alacak bakiyesi |
| `Mizan_AlacakBakiye3` | float |  | 3. döviz grubunda alacak bakiyesi |
| `Mizan_AlacakBakiye4` | float |  | 4. döviz grubunda alacak bakiyesi |
| `Mizan_AlacakBakiye5` | float |  | 5. döviz grubunda alacak bakiyesi |
| `Mizan_AlacakBakiye6` | float |  | 6. döviz grubunda alacak bakiyesi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Mizan_hesap_kodu` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | `muh_hesap_kod = Mizan_hesap_kodu` |
| `Mizan_sor_merk_kodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | `som_kod = Mizan_sor_merk_kodu` |

## KONSMIZAN

Konsolide mizan kayıtları

**Birincil anahtar:** `kmizan_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `kmizan_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `kmizan_kodu` | nvarchar |  | Kod |
| `kmizan_hesapadi` | nvarchar |  | Hesap adı |
| `kmizan_ham_ilk_borc` | float |  | Dönem başı borç, düzeltme öncesi |
| `kmizan_ham_ilk_alacak` | float |  | Dönem başı alacak, düzeltme öncesi |
| `kmizan_ilk_borc_hareket` | float |  | Dönem başı borç hareketi |
| `kmizan_ilk_alacak_hareket` | float |  | Dönem başı alacak hareketi |
| `kmizan_duzeltilmis_ilk_borc` | float |  | Dönem başı borç, düzeltilmiş |
| `kmizan_duzeltilmis_ilk_alacak` | float |  | Dönem başı alacak, düzeltilmiş |
| `kmizan_ham_son_borc` | float |  | Dönem sonu borç, düzeltme öncesi |
| `kmizan_ham_son_alacak` | float |  | Dönem sonu alacak, düzeltme öncesi |
| `kmizan_son_borc_hareket` | float |  | Dönem sonu borç hareketi |
| `kmizan_son_alacak_hareket` | float |  | Dönem sonu alacak hareketi |
| `kmizan_duzeltilmis_son_borc` | float |  | Dönem sonu borç, düzeltilmiş |
| `kmizan_duzeltilmis_son_alacak` | float |  | Dönem sonu alacak, düzeltilmiş |
| `kmizan_konsolide_borc` | float |  | Konsolide borç tutarı |
| `kmizan_konsolide_alacak` | float |  | Konsolide alacak tutarı |
| `kmizan_hesap_detayina_girildi` | tinyint |  | Hesap detayına girildiyse 1 |

## ENFMIZAN

Enflasyon düzeltmesi mizanı

**Birincil anahtar:** `emizan_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `emizan_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `emizan_hesapkodu` | nvarchar |  | Hesap kodu |
| `emizan_hesapadi` | nvarchar |  | Hesap adı |
| `emizan_ilk_endeks` | float |  | Dönem başı endeksi |
| `emizan_ham_ilk_borc` | float |  | Dönem başı borç, düzeltme öncesi |
| `emizan_ham_ilk_alacak` | float |  | Dönem başı alacak, düzeltme öncesi |
| `emizan_ilk_borc_hareket` | float |  | Dönem başı borç hareketi |
| `emizan_ilk_alacak_hareket` | float |  | Dönem başı alacak hareketi |
| `emizan_duzeltmeye_esas_ilk_borc` | float |  | Dönem başı borcun düzeltmeye esas tutarı |
| `emizan_duzeltmeye_esas_ilk_alacak` | float |  | Dönem başı alacağın düzeltmeye esas tutarı |
| `emizan_duzeltilmis_ilk_borc` | float |  | Dönem başı borç, düzeltilmiş |
| `emizan_duzeltilmis_ilk_alacak` | float |  | Dönem başı alacak, düzeltilmiş |
| `emizan_son_endeks` | float |  | Dönem sonu endeksi |
| `emizan_ham_son_borc` | float |  | Dönem sonu borç, düzeltme öncesi |
| `emizan_ham_son_alacak` | float |  | Dönem sonu alacak, düzeltme öncesi |
| `emizan_son_borc_hareket` | float |  | Dönem sonu borç hareketi |
| `emizan_son_alacak_hareket` | float |  | Dönem sonu alacak hareketi |
| `emizan_duzeltmeye_esas_son_borc` | float |  | Dönem sonu borcun düzeltmeye esas tutarı |
| `emizan_duzeltmeye_esas_son_alacak` | float |  | Dönem sonu alacağın düzeltmeye esas tutarı |
| `emizan_duzeltilmis_son_borc` | float |  | Dönem sonu borç, düzeltilmiş |
| `emizan_duzeltilmis_son_alacak` | float |  | Dönem sonu alacak, düzeltilmiş |
| `emizan_hesap_davranis` | tinyint |  | Hesabın davranış biçimi |
| `emizan_hesap_calisma_sekli` | tinyint |  | Hesap çalışma şekli |
| `emizan_hesap_detayina_girildi` | tinyint |  | Hesap detayına girildiyse 1 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `emizan_hesapkodu` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | `muh_hesap_kod = emizan_hesapkodu` |

## UFRS_FISLERI

UFRS fişleri

**Birincil anahtar:** `fis_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `fis_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `fis_firmano` | int |  | Firma numarası |
| `fis_subeno` | int |  | Şube numarası |
| `fis_maliyil` | int |  | Mali yıl |
| `fis_tarih` | datetime |  | Tarih |
| `fis_sira_no` | int |  | Sıra numarası |
| `fis_tur` | tinyint |  | Tür |
| `fis_hesap_kod` | nvarchar |  | Hesap kodu |
| `fis_satir_no` | int |  | Satır numarası |
| `fis_aciklama1` | nvarchar |  | Açıklama |
| `fis_meblag0` | float |  | 0. döviz grubundaki tutar |
| `fis_meblag1` | float |  | 1. döviz grubundaki tutar |
| `fis_meblag2` | float |  | 2. döviz grubundaki tutar |
| `fis_meblag3` | float |  | 3. döviz grubundaki tutar |
| `fis_meblag4` | float |  | 4. döviz grubundaki tutar |
| `fis_meblag5` | float |  | 5. döviz grubundaki tutar |
| `fis_meblag6` | float |  | 6. döviz grubundaki tutar |
| `fis_sorumluluk_kodu` | nvarchar |  | Sorumluluk merkezi kodu |
| `fis_ticari_tip` | tinyint |  | Ticari tip |
| `fis_ticari_uid` | uniqueidentifier |  | Ticari hareketin anahtarı |
| `fis_ticari_evraktip` | tinyint |  | Fişi oluşturan evrakın türü |
| `fis_tic_evrak_seri` | nvarchar |  | Fişi oluşturan evrakın serisi |
| `fis_tic_evrak_sira` | int |  | Ticari evrak sıra numarası |
| `fis_tic_belgeno` | nvarchar |  | Ticari belge numarası |
| `fis_tic_belgetarihi` | datetime |  | Ticari belge tarihi |
| `fis_yevmiye_no` | int |  | Yevmiye numarası |
| `fis_grupkodu` | nvarchar |  | Hesap grubu kodu |
| `fis_aktif_pasif` | tinyint |  | Aktif veya pasif |
| `fis_proje_kodu` | nvarchar |  | Proje kodu |
| `fis_ufrs_kayittipi` | tinyint |  | UFRS kayıt tipi |
| `fis_vuk_meblag0` | float |  | 0. döviz grubundaki VUK tutarı |
| `fis_vuk_meblag1` | float |  | 1. döviz grubundaki VUK tutarı |
| `fis_vuk_meblag2` | float |  | 2. döviz grubundaki VUK tutarı |
| `fis_vuk_meblag3` | float |  | 3. döviz grubundaki VUK tutarı |
| `fis_vuk_meblag4` | float |  | 4. döviz grubundaki VUK tutarı |
| `fis_vuk_meblag5` | float |  | 5. döviz grubundaki VUK tutarı |
| `fis_vuk_meblag6` | float |  | 6. döviz grubundaki VUK tutarı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `fis_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = fis_firmano` |
| `fis_hesap_kod` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | `muh_hesap_kod = fis_hesap_kod` |
| `fis_sorumluluk_kodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | `som_kod = fis_sorumluluk_kodu` |
| `fis_proje_kodu` | [`PROJELER`](08-muhasebe.md#projeler) | `pro_kodu = fis_proje_kodu` |

## UFRS_SOZLESMELERI

UFRS kapsamındaki sözleşmeler

**Birincil anahtar:** `usoz_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `usoz_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `usoz_siptip` | tinyint |  | Sipariş tipi |
| `usoz_sipcins` | tinyint |  | Sipariş cinsi |
| `usoz_sipevrakseri` | nvarchar |  | Sipariş evrak serisi |
| `usoz_sipevraksira` | int |  | Sipariş evrak sıra numarası |
| `usoz_aciklama` | nvarchar |  | Açıklama |
| `usoz_siptarih` | datetime |  | Sipariş tarihi |
| `usoz_sipcarikodu` | nvarchar |  | Sipariş cari kodu |
| `usoz_sipcarigrupno` | tinyint |  | Sipariş cari grup numarası |
| `usoz_faizorani` | float |  | Faiz oranı |
| `usoz_odemeplani` | int |  | Ödeme planı numarası |
| `usoz_toplamtutar` | float |  | Toplam tutar |
| `usoz_dovizcinsi` | tinyint |  | Döviz cinsi |
| `usoz_sozlesmetipi` | tinyint |  | Sözleşme tipi |
| `usoz_mulkiyettarihi` | datetime |  | Mülkiyet tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `usoz_sipcarikodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | `cari_kod = usoz_sipcarikodu` |
| `usoz_odemeplani` | [`ODEME_PLANLARI`](02-cari-hareketler.md#odeme_planlari) | `odp_no = usoz_odemeplani` |

## UFRS_CARI_HAREKET_DEGERLERI

Cari hareketlerin UFRS değerleri

**Birincil anahtar:** `uchd_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `uchd_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `uchd_baglihar_uid` | uniqueidentifier |  | Bağlı hareketin anahtarı |
| `uchd_aratoplam` | float |  | Ara toplam |
| `uchd_meblag` | float |  | Meblağ |
| `uchd_iskonto1` | float |  | 1. iskonto tutarı |
| `uchd_iskonto2` | float |  | 2. iskonto tutarı |
| `uchd_iskonto3` | float |  | 3. iskonto tutarı |
| `uchd_iskonto4` | float |  | 4. iskonto tutarı |
| `uchd_iskonto5` | float |  | 5. iskonto tutarı |
| `uchd_iskonto6` | float |  | 6. iskonto tutarı |
| `uchd_masraf1` | float |  | 1. masraf tutarı |
| `uchd_masraf2` | float |  | 2. masraf tutarı |
| `uchd_masraf3` | float |  | 3. masraf tutarı |
| `uchd_masraf4` | float |  | 4. masraf tutarı |
| `uchd_degerfarki` | float |  | Değer farkı |
| `uchd_entegre_olmasin_fl` | bit |  | Muhasebeye aktarılmayacaksa 1 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `uchd_baglihar_uid` | [`CARI_HESAP_HAREKETLERI`](02-cari-hareketler.md#cari_hesap_hareketleri) | `cha_Guid = uchd_baglihar_uid` |

## UFRS_STOK_HAREKET_DEGERLERI

Stok hareketlerinin UFRS değerleri

**Birincil anahtar:** `ushd_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ushd_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `ushd_baglihar_uid` | uniqueidentifier |  | Bağlı hareketin anahtarı |
| `ushd_tutar` | float |  | Tutar |
| `ushd_iskonto1` | float |  | 1. iskonto tutarı |
| `ushd_iskonto2` | float |  | 2. iskonto tutarı |
| `ushd_iskonto3` | float |  | 3. iskonto tutarı |
| `ushd_iskonto4` | float |  | 4. iskonto tutarı |
| `ushd_iskonto5` | float |  | 5. iskonto tutarı |
| `ushd_iskonto6` | float |  | 6. iskonto tutarı |
| `ushd_masraf1` | float |  | 1. masraf tutarı |
| `ushd_masraf2` | float |  | 2. masraf tutarı |
| `ushd_masraf3` | float |  | 3. masraf tutarı |
| `ushd_masraf4` | float |  | 4. masraf tutarı |
| `ushd_maliyet_ana` | float |  | Ana döviz cinsinden maliyet |
| `ushd_maliyet_alternatif` | float |  | Maliyet, alternatif döviz |
| `ushd_maliyet_orjinal` | float |  | Maliyet, orijinal döviz |
| `ushd_urunilkmaddedegeri` | float |  | Üründeki ilk madde değeri |
| `ushd_mamulyarimamuldegeri` | float |  | Üründeki mamul ve yarı mamul değeri |
| `ushd_direkt_iscilik_1` | float |  | 1. doğrudan işçilik gideri |
| `ushd_direkt_iscilik_2` | float |  | 2. doğrudan işçilik gideri |
| `ushd_direkt_iscilik_3` | float |  | 3. doğrudan işçilik gideri |
| `ushd_direkt_iscilik_4` | float |  | 4. doğrudan işçilik gideri |
| `ushd_direkt_iscilik_5` | float |  | 5. doğrudan işçilik gideri |
| `ushd_genel_uretim_1` | float |  | 1. genel üretim gideri |
| `ushd_genel_uretim_2` | float |  | 2. genel üretim gideri |
| `ushd_genel_uretim_3` | float |  | 3. genel üretim gideri |
| `ushd_genel_uretim_4` | float |  | 4. genel üretim gideri |
| `ushd_genel_uretim_5` | float |  | 5. genel üretim gideri |
| `ushd_degerfarki` | float |  | Değer farkı |
| `ushd_evraktip` | tinyint |  | Evrak tipi |
| `ushd_evrakno_seri` | nvarchar |  | Evrak serisi |
| `ushd_evrakno_sira` | int |  | Evrak sıra numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ushd_baglihar_uid` | [`STOK_HAREKETLERI`](04-stok-hareketleri-ve-depo.md#stok_hareketleri) | `sth_Guid = ushd_baglihar_uid` |

## UFRS_STOK_DEGER_DUSUKLUGU

UFRS stok değer düşüklüğü kayıtları

**Birincil anahtar:** `usdd_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `usdd_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `usdd_tarih` | datetime |  | Tarih |
| `usdd_satirno` | int |  | Satır numarası |
| `usdd_stokkodu` | nvarchar |  | Stok kodu |
| `usdd_depono` | int |  | Depo numarası |
| `usdd_envantermiktar` | float |  | Envanter miktarı |
| `usdd_envanterdeger` | float |  | Envanter değeri |
| `usdd_piyasadegeri` | float |  | Piyasa değeri |
| `usdd_degerfarki` | float |  | Değer farkı |
| `usdd_stokdcinsi` | tinyint |  | Stokun döviz cinsi |
| `usdd_stokdkur` | float |  | Stokun döviz kuru |
| `usdd_hardcinsi` | tinyint |  | Hareketin döviz cinsi |
| `usdd_hardkur` | float |  | Hareketin döviz kuru |
| `usdd_altdkur` | float |  | Alternatif döviz kuru |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `usdd_stokkodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | `sto_kod = usdd_stokkodu` |
| `usdd_depono` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | `dep_no = usdd_depono` |

## DAGITIM_KONTROL

Gider dağıtımının sonuç satırları

**Birincil anahtar:** `dkn_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `dkn_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `dkn_borclu_hesap_kodu` | nvarchar |  | Borçlu hesap kodu |
| `dkn_borclu_srm_merkezi` | nvarchar |  | Borçlu sorumluluk merkezi |
| `dkn_borclu_proje` | nvarchar |  | Borçlu projesi |
| `dkn_alacakli_hesap_kodu` | nvarchar |  | Alacaklı hesap kodu |
| `dkn_alacakli_srm_merkezi` | nvarchar |  | Alacaklı sorumluluk merkezi |
| `dkn_alacakli_proje` | nvarchar |  | Alacaklı projesi |
| `dkn_dagitim_anahtar_kodu` | nvarchar |  | Dağıtım anahtar kodu |
| `dkn_toplam_anahtar` | float |  | Toplam anahtar |
| `dkn_anahtar` | float |  | Anahtar |
| `dkn_dagitilan_tutar_ana` | float |  | Dağıtılan tutar, ana döviz |
| `dkn_dagitilan_tutar_alt` | float |  | Dağıtılan tutar, alternatif döviz |
| `dkn_dagitilan_tutar_orj` | float |  | Dağıtılan tutar, orijinal döviz |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `dkn_borclu_hesap_kodu` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | `muh_hesap_kod = dkn_borclu_hesap_kodu` |
| `dkn_borclu_srm_merkezi` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | `som_kod = dkn_borclu_srm_merkezi` |
| `dkn_borclu_proje` | [`PROJELER`](08-muhasebe.md#projeler) | `pro_kodu = dkn_borclu_proje` |
| `dkn_alacakli_hesap_kodu` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | `muh_hesap_kod = dkn_alacakli_hesap_kodu` |
| `dkn_alacakli_srm_merkezi` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | `som_kod = dkn_alacakli_srm_merkezi` |
| `dkn_alacakli_proje` | [`PROJELER`](08-muhasebe.md#projeler) | `pro_kodu = dkn_alacakli_proje` |
| `dkn_dagitim_anahtar_kodu` | [`DAGITIM_ANAHTARI_TANIMLARI`](15-diger-tablolar.md#dagitim_anahtari_tanimlari) | `dan_kod = dkn_dagitim_anahtar_kodu` |

## ENF600DETAY

Enflasyon düzeltmesi: gelir hesaplarının ayrıntısı

**Birincil anahtar:** `e600_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `e600_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `e600_hesapkodu` | nvarchar |  | Hesap kodu |
| `e600_endeks` | float |  | Endeks |
| `e600_tutar` | float |  | Tutar |
| `e600_duzeltilmis_tutar` | float |  | Düzeltilmiş tutar |
| `e600_parasal_pozisyona_etkisi` | tinyint |  | Parasal pozisyona etkisi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `e600_hesapkodu` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | `muh_hesap_kod = e600_hesapkodu` |

## ENFCARDETAY

Enflasyon düzeltmesi: cari dönem hareketlerinin ayrıntısı

**Birincil anahtar:** `ecari_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ecari_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `ecari_hesapkodu` | nvarchar |  | Hesap kodu |
| `ecari_endeks` | float |  | Endeks |
| `ecari_devreden` | float |  | Devreden tutar |
| `ecari_duzeltilmis_devreden` | float |  | Devreden tutar, düzeltilmiş |
| `ecari_cikan` | float |  | Çıkan tutar |
| `ecari_duzeltilmis_cikan` | float |  | Çıkan tutar, düzeltilmiş |
| `ecari_kalan` | float |  | Kalan tutar |
| `ecari_duzeltilmis_kalan` | float |  | Kalan tutar, düzeltilmiş |
| `ecari_satis_endeksi` | float |  | Satış endeksi |
| `ecari_satis_tutari` | float |  | Satış tutarı |
| `ecari_duzeltilmis_satis_tutari` | float |  | Düzeltilmiş satış tutarı |
| `ecari_parasal_pozisyona_etkisi` | tinyint |  | Parasal pozisyona etkisi |
| `ecari_cikan_tutar_duzelt_tabii` | tinyint |  | Çıkan tutar düzeltmeye tabi mi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ecari_hesapkodu` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | `muh_hesap_kod = ecari_hesapkodu` |

## ENFDVRDETAY

Enflasyon düzeltmesi: devreden tutarların ayrıntısı

**Birincil anahtar:** `edev_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `edev_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `edev_hesapkodu` | nvarchar |  | Hesap kodu |
| `edev_endeks` | float |  | Endeks |
| `edev_devreden` | float |  | Devreden tutar |
| `edev_duzeltilmis_devreden` | float |  | Devreden tutar, düzeltilmiş |
| `edev_cikan` | float |  | Çıkan tutar |
| `edev_duzeltilmis_cikan` | float |  | Çıkan tutar, düzeltilmiş |
| `edev_kalan` | float |  | Kalan tutar |
| `edev_duzeltilmis_kalan` | float |  | Kalan tutar, düzeltilmiş |
| `edev_satis_endeksi` | float |  | Satış endeksi |
| `edev_satis_tutari` | float |  | Satış tutarı |
| `edev_duzeltilmis_satis_tutari` | float |  | Düzeltilmiş satış tutarı |
| `edev_parasal_pozisyona_etkisi` | tinyint |  | Parasal pozisyona etkisi |
| `edev_cikan_tutar_duzelt_tabii` | tinyint |  | Çıkan tutar düzeltmeye tabi mi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `edev_hesapkodu` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | `muh_hesap_kod = edev_hesapkodu` |

## FIRMA_SERBEST_HAREKET

Serbest meslek makbuzu hareketleri

**Birincil anahtar:** `sm_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `sm_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `sm_tarih` | datetime |  | Tarih |
| `sm_firmano` | int |  | Firma numarası |
| `sm_EvrNo_seri` | nvarchar |  | Evrak serisi |
| `sm_EvrNo_sira` | int |  | Evrak sıra numarası |
| `sm_pveren` | nvarchar |  | Parayı veren |
| `sm_adr1` | nvarchar |  | 1. adres |
| `sm_adr2` | nvarchar |  | 2. adres |
| `sm_adr3` | nvarchar |  | 3. adres |
| `sm_HesapNo` | nvarchar |  | Hesap numarası |
| `sm_Brut` | float |  | Brüt tutar |
| `sm_KDV` | float |  | KDV tutarı |
| `sm_Stopaj` | float |  | Stopaj tutarı |
| `sm_SSDF` | float |  | Savunma sanayii destekleme fonu |
| `sm_Net` | float |  | Net tutar |
| `sm_VD` | nvarchar |  | Vergi dairesi |
| `sm_fistarih` | datetime |  | Fiş tarihi |
| `sm_fissirano` | int |  | Fiş sırası |
| `sm_Acik` | bit |  | Açık |
| `sm_muhkodu` | nvarchar |  | Muhasebe hesabı |
| `sm_tckimlikno` | nvarchar |  | T.C. kimlik numarası; kişisel veridir |
| `sm_Tevkifat` | float |  | Tevkifat |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `sm_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = sm_firmano` |

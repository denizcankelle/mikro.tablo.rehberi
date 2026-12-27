# Üretim, Bakım ve Servis Ek Tabloları Modülü

[← Ana sayfa](../README.md) · 29 tablo

Alan adları ve tipleri herkese açık bir tablo listesinden alındı, açıklamalar bu rehber için yazıldı. Çok sayıda numaralı alanı olan tablolarda her dizinin yalnızca ilk alanı gösterilir.
| Tablo | Açıklama | Alan |
|---|---|---|
| [`TEMEL_ROTALAR`](#temel_rotalar) | Temel üretim rotaları | 19 |
| [`TEMEL_URUN_RECETELERI`](#temel_urun_receteleri) | Temel ürün reçeteleri | 16 |
| [`OPERASYON_RECETELERI`](#operasyon_receteleri) | Operasyon reçeteleri | 24 |
| [`OPERASYON_MALIYET_DETAYLARI`](#operasyon_maliyet_detaylari) | Operasyon maliyet ayrıntıları | 10 |
| [`RECETE_KRITERLERI`](#recete_kriterleri) | Reçete ölçütleri | 8 |
| [`DIIB_RECETELERI`](#diib_receteleri) | Dahilde işleme izin belgesi reçeteleri | 7 |
| [`URETIM_OPERASYON_DETAYLARI`](#uretim_operasyon_detaylari) | Üretim operasyonlarının ayrıntıları | 15 |
| [`URETIM_OPERASYON_CALISANLARI`](#uretim_operasyon_calisanlari) | Üretim operasyonunda çalışanlar | 4 |
| [`URETIM_PLAN_MATRISI`](#uretim_plan_matrisi) | Üretim planı matrisi | 5 |
| [`URETIM_MALIYET_DEVIR`](#uretim_maliyet_devir) | Devreden üretim maliyetleri | 7 |
| [`URETIM_KOMBINE_HAMMADDE_HAREKETLERI`](#uretim_kombine_hammadde_hareketleri) | Kombine üretimde kullanılan hammaddeler | 20 |
| [`URETIM_KOMBINE_URUN_HAREKETLERI`](#uretim_kombine_urun_hareketleri) | Kombine üretimden çıkan ürünler | 18 |
| [`TAKVIM_VARDIYA_DETAYLARI`](#takvim_vardiya_detaylari) | Takvimdeki vardiyalar | 4 |
| [`EKIP_TANIMLARI`](#ekip_tanimlari) | Ekipler | 24 |
| [`IPTAL_NEDENLERI`](#iptal_nedenleri) | İptal nedenleri | 3 |
| [`COZGU_ATKI_TANIMLARI`](#cozgu_atki_tanimlari) | Dokumada çözgü ve atkı tanımları | 10 |
| [`DOKUMA_DESEN_TANIMLARI`](#dokuma_desen_tanimlari) | Dokuma desenleri | 23 |
| [`MAKINA_GRUPLARI`](#makina_gruplari) | Makine grupları | 3 |
| [`MAKINA_SORUNLARI`](#makina_sorunlari) | Makine sorunları | 3 |
| [`MAKINA_BAKIM_ISEMIRLERI`](#makina_bakim_isemirleri) | Makine bakım iş emirleri | 14 |
| [`BAKIM_PDI_TANIMLARI`](#bakim_pdi_tanimlari) | Teslim öncesi kontrol (PDI) bakım tanımları | 11 |
| [`ARIZA_GRUPLARI`](#ariza_gruplari) | Arıza grupları | 3 |
| [`ARIZA_SINIFLARI`](#ariza_siniflari) | Arıza sınıfları | 3 |
| [`CIHAZ_DURUMLARI`](#cihaz_durumlari) | Servisteki cihaz durumları | 3 |
| [`SIKAYET_TANIMLARI`](#sikayet_tanimlari) | Şikâyet tanımları | 4 |
| [`SERVIS_MALZEME_PLANLARI`](#servis_malzeme_planlari) | Servis malzeme planları | 12 |
| [`SERVIS_ROTA_PLANLARI`](#servis_rota_planlari) | Servis rota planları | 15 |
| [`STOK_KALKON`](#stok_kalkon) | Stok ve operasyon kalite kontrol ölçüleri | 43 |
| [`URUNLER`](#urunler) | Üretilen ürünlerin üretim bilgileri | 33 |

## TEMEL_ROTALAR

Temel üretim rotaları

**Birincil anahtar:** `Rt_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Rt_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `Rt_RotaUrunKodu` | nvarchar |  | Ürün kodu |
| `Rt_UstAciklama` | nvarchar |  | Genel açıklama |
| `Rt_SatirNo` | int |  | Satır numarası |
| `Rt_ID` | smallint |  | Kayıt numarası |
| `Rt_BagliRotaID` | smallint |  | Önceki rota adımının numarası |
| `Rt_OpKod` | nvarchar |  | Operasyon kodu |
| `Rt_ismerkezi_tipi` | tinyint |  | İş merkezi tipi |
| `Rt_ismerkeziveyaGrupKod` | nvarchar |  | İş merkezi veya iş merkezi grubu kodu |
| `Rt_SabitHazirlikSuresi` | int |  | Sabit hazırlık süresi |
| `Rt_DegiskenOperasyonSuresi` | int |  | Birim başına değişken süre |
| `Rt_UretimMiktari` | float |  | Üretim miktarı |
| `Rt_SabitOperasyonSuresi` | int |  | Sabit operasyon süresi |
| `Rt_CikisPartiMiktari` | float |  | Çıkış parti miktarı |
| `Rt_HazirlikElemanIhtiyaci` | float |  | Hazırlıkta gereken eleman sayısı |
| `Rt_OperasyonElemanIhtiyaci` | float |  | Operasyonda gereken eleman sayısı |
| `Rt_Aciklama` | nvarchar |  | Açıklama |
| `Rt_CalisanSayisi` | smallint |  | Çalışan sayısı |
| `Rt_KalipKodu` | nvarchar |  | Kalıp kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Rt_RotaUrunKodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | `sto_kod = Rt_RotaUrunKodu` |
| `Rt_OpKod` | [`URETIM_OPERASYONLARI`](09-uretim.md#uretim_operasyonlari) | `Op_Kodu = Rt_OpKod` |
| `Rt_KalipKodu` | [`KALIP_APARAT_TANIMLARI`](15-diger-tablolar.md#kalip_aparat_tanimlari) | `klp_kodu = Rt_KalipKodu` |

## TEMEL_URUN_RECETELERI

Temel ürün reçeteleri

**Birincil anahtar:** `mre_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `mre_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `mre_ana_kodu` | nvarchar |  | Ana ürün kodu |
| `mre_tarih` | datetime |  | Tarih |
| `mre_aciklama` | nvarchar |  | Açıklama |
| `mre_ana_birim` | tinyint |  | Ana birim |
| `mre_ana_miktar` | float |  | Ana miktar |
| `mre_tuketim_turu` | tinyint |  | Tüketim türü |
| `mre_tuketim_kodu` | nvarchar |  | Tüketim kodu |
| `mre_tuketim_miktari` | float |  | Tüketim miktarı |
| `mre_tuketim_birim` | tinyint |  | Tüketim biriminin sırası |
| `mre_uretimtuketim` | tinyint |  | Üretim mi tüketim mi olduğu |
| `mre_satirno` | int |  | Satır numarası |
| `mre_strdetay_acik` | nvarchar |  | Satır açıklaması |
| `mre_depono` | int |  | Depo numarası |
| `mre_fire_yuzdesi` | float |  | Fire yüzdesi |
| `mre_PlanlamaTipi` | tinyint |  | Planlama tipi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `mre_ana_kodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | `sto_kod = mre_ana_kodu` |
| `mre_tuketim_kodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | `sto_kod = mre_tuketim_kodu` |
| `mre_depono` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | `dep_no = mre_depono` |

## OPERASYON_RECETELERI

Operasyon reçeteleri

**Birincil anahtar:** `opr_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `opr_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `opr_operasyon_kodu` | nvarchar |  | Operasyon kodu |
| `opr_duzenleme_tarihi` | datetime |  | Düzenleme tarihi |
| `opr_aciklama` | nvarchar |  | Açıklama |
| `opr_tuketim_kodu` | nvarchar |  | Tüketim kodu |
| `opr_tuketim_miktari` | float |  | Tüketim miktarı |
| `opr_tuketim_birim` | tinyint |  | Tüketim biriminin sırası |
| `opr_hesap_tipi` | tinyint |  | Hesap tipi |
| `opr_ana_miktar_sure` | float |  | Ana miktar veya süre |
| `opr_uretim_tuketim` | tinyint |  | Üretim mi tüketim mi olduğu |
| `opr_satirno` | int |  | Satır numarası |
| `opr_satir_aciklamasi` | nvarchar |  | Satır açıklaması |
| `opr_depono` | int |  | Depo numarası |
| `opr_alt_tukkod1` | nvarchar |  | 1. alternatif tüketim stoku |
| `opr_alt_tukkod2` | nvarchar |  | 2. alternatif tüketim stoku |
| `opr_alt_tukkod3` | nvarchar |  | 3. alternatif tüketim stoku |
| `opr_alt_tukkod4` | nvarchar |  | 4. alternatif tüketim stoku |
| `opr_alt_tukkod5` | nvarchar |  | 5. alternatif tüketim stoku |
| `opr_alt_1_katsayi` | float |  | 1. alternatif stokun katsayısı |
| `opr_alt_2_katsayi` | float |  | 2. alternatif stokun katsayısı |
| `opr_alt_3_katsayi` | float |  | 3. alternatif stokun katsayısı |
| `opr_alt_4_katsayi` | float |  | 4. alternatif stokun katsayısı |
| `opr_alt_5_katsayi` | float |  | 5. alternatif stokun katsayısı |
| `opr_sarf_turu` | tinyint |  | Sarf türü |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `opr_operasyon_kodu` | [`URETIM_OPERASYONLARI`](09-uretim.md#uretim_operasyonlari) | `Op_Kodu = opr_operasyon_kodu` |
| `opr_tuketim_kodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | `sto_kod = opr_tuketim_kodu` |
| `opr_depono` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | `dep_no = opr_depono` |

## OPERASYON_MALIYET_DETAYLARI

Operasyon maliyet ayrıntıları

**Birincil anahtar:** `mkn_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `mkn_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `mkn_hesap_kodu` | nvarchar |  | Hesap kodu |
| `mkn_srm_merkezi` | nvarchar |  | Sorumluluk merkezi |
| `mkn_dagitim_sekli` | tinyint |  | Dağıtım şekli |
| `mkn_dagitilan_anahtar` | float |  | Dağıtılan anahtar |
| `mkn_dagitilan_maliyet_ana` | float |  | Dağıtılan maliyet, ana döviz |
| `mkn_dagitilan_maliyet_alt` | float |  | Dağıtılan maliyet, alternatif döviz |
| `mkn_dagitilan_maliyet_orj` | float |  | Dağıtılan maliyet, orijinal döviz |
| `mkn_optamam_uid` | uniqueidentifier |  | Operasyon hareketinin anahtarı |
| `mkn_masraf_nereye` | tinyint |  | Masrafın yazılacağı yer |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `mkn_hesap_kodu` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | `muh_hesap_kod = mkn_hesap_kodu` |
| `mkn_srm_merkezi` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | `som_kod = mkn_srm_merkezi` |
| `mkn_optamam_uid` | [`URETIM_OPERASYON_HAREKETLERI`](09-uretim.md#uretim_operasyon_hareketleri) | `OpT_Guid = mkn_optamam_uid` |

## RECETE_KRITERLERI

Reçete ölçütleri

**Birincil anahtar:** `rk_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rk_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `rk_recete_uid` | uniqueidentifier |  | Reçete satırının anahtarı |
| `rk_satir_no` | int |  | Satır numarası |
| `rk_tablo` | tinyint |  | Tablo numarası |
| `rk_alan_adi` | nvarchar |  | Alan adı |
| `rk_islem` | tinyint |  | Karşılaştırma işlemi |
| `rk_stringdata` | nvarchar |  | Karşılaştırılacak değer |
| `rk_baglanti_tipi` | tinyint |  | Bağlantı tipi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `rk_recete_uid` | [`URUN_RECETELERI`](09-uretim.md#urun_receteleri) | `rec_Guid = rk_recete_uid` |

## DIIB_RECETELERI

Dahilde işleme izin belgesi reçeteleri

**Birincil anahtar:** `DiibRe_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DiibRe_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `DiibRe_diibnosu` | nvarchar |  | Dahilde işleme izin belgesi numarası |
| `DiibRe_Satirno` | nvarchar |  | Satır numarası |
| `DiibRe_Sira` | smallint |  | Sıra |
| `DiibRe_Anamiktar` | float |  | Ana miktar |
| `DiibRe_ithstok1kulmiktar` | float |  | 1. ithal stoktan kullanılan miktar (1-20 arası numaralı alanlar) |
| `DiibRe_ithstok1fireyuzdesi` | float |  | 1. ithal stokun fire yüzdesi (1-20 arası numaralı alanlar) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DiibRe_diibnosu` | [`DIIB_TANIMLARI`](15-diger-tablolar.md#diib_tanimlari) | `di_nosu = DiibRe_diibnosu` |

## URETIM_OPERASYON_DETAYLARI

Üretim operasyonlarının ayrıntıları

**Birincil anahtar:** `Opd_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Opd_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `Opd_OpKodu` | nvarchar |  | Operasyon kodu |
| `Opd_SatirNo` | int |  | Satır numarası |
| `Opd_Oncelik` | tinyint |  | Öncelik |
| `Opd_Asgari_Miktar` | float |  | En az miktar |
| `Opd_Azami_Miktar` | float |  | En çok miktar |
| `Opd_ismerkezi_tipi` | tinyint |  | İş merkezi tipi |
| `Opd_IsmerkeziorGrupKod` | nvarchar |  | İş merkezi veya iş merkezi grubu kodu |
| `Opd_SabitHazirlikSuresi` | int |  | Sabit hazırlık süresi |
| `Opd_OperasyonSuresi` | int |  | Operasyon süresi |
| `Opd_UretimMiktari` | float |  | Üretim miktarı |
| `Opd_SabitOperasyonSuresi` | int |  | Sabit operasyon süresi |
| `Opd_KalipKodu` | nvarchar |  | Kalıp kodu |
| `Opd_HazirlikElemanIhtiyaci` | float |  | Hazırlıkta gereken eleman sayısı |
| `Opd_OperasyonElemanIhtiyaci` | float |  | Operasyonda gereken eleman sayısı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Opd_OpKodu` | [`URETIM_OPERASYONLARI`](09-uretim.md#uretim_operasyonlari) | `Op_Kodu = Opd_OpKodu` |
| `Opd_KalipKodu` | [`KALIP_APARAT_TANIMLARI`](15-diger-tablolar.md#kalip_aparat_tanimlari) | `klp_kodu = Opd_KalipKodu` |

## URETIM_OPERASYON_CALISANLARI

Üretim operasyonunda çalışanlar

**Birincil anahtar:** `opc_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `opc_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `opc_OpTamam_uid` | uniqueidentifier |  | Operasyon hareketinin anahtarı |
| `opc_PersonelKodu` | nvarchar |  | Personel kodu |
| `opc_CalistigiSure` | int |  | Çalıştığı süre |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `opc_OpTamam_uid` | [`URETIM_OPERASYON_HAREKETLERI`](09-uretim.md#uretim_operasyon_hareketleri) | `OpT_Guid = opc_OpTamam_uid` |
| `opc_PersonelKodu` | [`PERSONELLER`](13-personel.md#personeller) | `per_kod = opc_PersonelKodu` |

## URETIM_PLAN_MATRISI

Üretim planı matrisi

**Birincil anahtar:** `upmd_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `upmd_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `upmd_matriskodu` | nvarchar |  | Matris kodu |
| `upmd_stokkodu` | nvarchar |  | Stok kodu |
| `upmd_donemno` | tinyint |  | Dönem numarası |
| `upmd_miktar` | float |  | Miktar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `upmd_stokkodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | `sto_kod = upmd_stokkodu` |

## URETIM_MALIYET_DEVIR

Devreden üretim maliyetleri

**Birincil anahtar:** `umd_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `umd_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `umd_isemrikodu` | nvarchar |  | İş emri kodu |
| `umd_sevkedilen_malzeme` | float |  | Üretime sevk edilen malzeme |
| `umd_urune_yansiyan_malzeme` | float |  | Ürüne yansıyan malzeme |
| `umd_urune_yansiyan_direkt_iscilik` | float |  | Ürüne yansıyan doğrudan işçilik |
| `umd_gerceklesen_genel_uretim` | float |  | Gerçekleşen genel üretim gideri |
| `umd_urune_yansiyan_genel_uretim` | float |  | Ürüne yansıyan genel üretim gideri |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `umd_isemrikodu` | [`ISEMIRLERI`](09-uretim.md#isemirleri) | `is_Kod = umd_isemrikodu` |

## URETIM_KOMBINE_HAMMADDE_HAREKETLERI

Kombine üretimde kullanılan hammaddeler

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `kmh_ust_seri` | nvarchar |  | Kombine iş emrinin serisi |
| `kmh_ust_grup` | nvarchar |  | Kombine iş emrinin grubu |
| `kmh_ust_kombine_sira` | int |  | Kombine iş emrinin sırası |
| `kmh_ust_isemri` | nvarchar |  | Kombine iş emrinin kodu |
| `kmh_satirno` | int |  | Satır numarası |
| `kmh_hamkodu` | nvarchar |  | Ham madde kodu |
| `kmh_miktar` | float |  | Miktar |
| `kmh_evraksirano` | int |  | Evrak sırası |
| `kmh_kalanmiktar` | float |  | Kalan miktar |
| `kmh_operatorNo` | nvarchar |  | Operatör numarası |
| `kmh_referansno` | nvarchar |  | Referans numarası |
| `kmh_BaslamaZamani` | datetime |  | Başlama zamanı |
| `kmh_BitisZamani` | datetime |  | Bitiş zamanı |
| `kmh_sevktarihi` | datetime |  | Sevk tarihi |
| `kmh_depono` | int |  | Depo numarası |
| `kmh_miktar2` | float |  | İkinci miktar |
| `kmh_harekettip` | tinyint |  | Hareket tipi |
| `kmh_fasoncu_kodu` | nvarchar |  | Fasoncu kodu |
| `kmh_Parti` | nvarchar |  | Parti |
| `kmh_lot_no` | int |  | Lot numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `kmh_ust_isemri` | [`ISEMIRLERI`](09-uretim.md#isemirleri) | `is_Kod = kmh_ust_isemri` |
| `kmh_hamkodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | `sto_kod = kmh_hamkodu` |
| `kmh_depono` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | `dep_no = kmh_depono` |
| `kmh_fasoncu_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | `cari_kod = kmh_fasoncu_kodu` |

## URETIM_KOMBINE_URUN_HAREKETLERI

Kombine üretimden çıkan ürünler

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `kmu_ust_seri` | nvarchar |  | Kombine iş emrinin serisi |
| `kmu_ust_grup` | nvarchar |  | Kombine iş emrinin grubu |
| `kmu_ust_KombineSira` | int |  | Kombine iş emrinin sırası |
| `kmu_ust_isemri` | nvarchar |  | Kombine iş emrinin kodu |
| `kmu_satir_no` | int |  | Satır numarası |
| `kmu_urun_kodu` | nvarchar |  | Ürün kodu |
| `kmu_miktar` | float |  | Miktar |
| `kmu_evraksirano` | int |  | Evrak sırası |
| `kmu_urunGirdiTarihi` | datetime |  | Ürün giriş tarihi |
| `kmu_parti` | nvarchar |  | Parti |
| `kmu_Lotno` | int |  | Lot numarası |
| `kmu_SiparisSeri` | nvarchar |  | Sipariş serisi |
| `kmu_SiparisSira` | int |  | Sipariş sıra numarası |
| `kmu_depono` | tinyint |  | Depo numarası |
| `kmu_rec_HamMKod_1` | nvarchar |  | Reçetedeki 1. ham maddenin kodu (1-50 arası numaralı alanlar) |
| `kmu_miktar2` | float |  | İkinci miktar |
| `kmu_hartip` | tinyint |  | Hareket tipi |
| `kmu_fasoncukodu` | nvarchar |  | Fasoncu kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `kmu_ust_isemri` | [`ISEMIRLERI`](09-uretim.md#isemirleri) | `is_Kod = kmu_ust_isemri` |
| `kmu_urun_kodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | `sto_kod = kmu_urun_kodu` |
| `kmu_depono` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | `dep_no = kmu_depono` |
| `kmu_fasoncukodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | `cari_kod = kmu_fasoncukodu` |

## TAKVIM_VARDIYA_DETAYLARI

Takvimdeki vardiyalar

**Birincil anahtar:** `takvimhr_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `takvimhr_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `takvimhr_takkodu` | nvarchar |  | Takvim kodu |
| `takvimhr_tarih` | datetime |  | Tarih |
| `takvimhr_vardkodu` | nvarchar |  | Vardiya kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `takvimhr_takkodu` | [`TAKVIMLER`](15-diger-tablolar.md#takvimler) | `takvim_kodu = takvimhr_takkodu` |
| `takvimhr_vardkodu` | [`VARDIYALAR`](15-diger-tablolar.md#vardiyalar) | `vardiya_kodu = takvimhr_vardkodu` |

## EKIP_TANIMLARI

Ekipler

**Birincil anahtar:** `ekp_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ekp_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `ekp_kodu` | nvarchar |  | Kod |
| `ekp_adi` | nvarchar |  | Ad |
| `ekp_cari_kodu` | nvarchar |  | Cari kodu |
| `ekp_personel_kodu1` | nvarchar |  | 1. personel kodu |
| `ekp_personel_kodu2` | nvarchar |  | 2. personel kodu |
| `ekp_personel_kodu3` | nvarchar |  | 3. personel kodu |
| `ekp_personel_kodu4` | nvarchar |  | 4. personel kodu |
| `ekp_personel_kodu5` | nvarchar |  | 5. personel kodu |
| `ekp_personel_kodu6` | nvarchar |  | 6. personel kodu |
| `ekp_personel_kodu7` | nvarchar |  | 7. personel kodu |
| `ekp_personel_kodu8` | nvarchar |  | 8. personel kodu |
| `ekp_personel_kodu9` | nvarchar |  | 9. personel kodu |
| `ekp_personel_kodu10` | nvarchar |  | 10. personel kodu |
| `ekp_personel_agirlik_puan1` | float |  | 1. personel ağırlık puanı |
| `ekp_personel_agirlik_puan2` | float |  | 2. personel ağırlık puanı |
| `ekp_personel_agirlik_puan3` | float |  | 3. personel ağırlık puanı |
| `ekp_personel_agirlik_puan4` | float |  | 4. personel ağırlık puanı |
| `ekp_personel_agirlik_puan5` | float |  | 5. personel ağırlık puanı |
| `ekp_personel_agirlik_puan6` | float |  | 6. personel ağırlık puanı |
| `ekp_personel_agirlik_puan7` | float |  | 7. personel ağırlık puanı |
| `ekp_personel_agirlik_puan8` | float |  | 8. personel ağırlık puanı |
| `ekp_personel_agirlik_puan9` | float |  | 9. personel ağırlık puanı |
| `ekp_personel_agirlik_puan10` | float |  | 10. personel ağırlık puanı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ekp_cari_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | `cari_kod = ekp_cari_kodu` |

## IPTAL_NEDENLERI

İptal nedenleri

**Birincil anahtar:** `ipt_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ipt_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `ipt_kodu` | nvarchar |  | Kod |
| `ipt_adi` | nvarchar |  | Ad |

## COZGU_ATKI_TANIMLARI

Dokumada çözgü ve atkı tanımları

**Birincil anahtar:** `ca_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ca_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `ca_cozgu_atki` | tinyint |  | Çözgü mü atkı mı olduğu |
| `ca_stok_kodu` | nvarchar |  | Stok kodu |
| `ca_rapor_iplik` | tinyint |  | Rapordaki iplik |
| `ca_id` | int |  | Kayıt numarası |
| `ca_parent_id` | int |  | Üst satırın numarası |
| `ca_adi` | nvarchar |  | Ad |
| `ca_tekrar_tel_sayisi` | int |  | Tekrardaki tel sayısı |
| `ca_rapor_tipi` | tinyint |  | Rapor tipi |
| `ca_rapor_boyu` | float |  | Desen raporu boyu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ca_stok_kodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | `sto_kod = ca_stok_kodu` |

## DOKUMA_DESEN_TANIMLARI

Dokuma desenleri

**Birincil anahtar:** `dd_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `dd_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `dd_stok_kodu` | nvarchar |  | Stok kodu |
| `dd_aciklama` | nvarchar |  | Açıklama |
| `dd_tanim_tarihi` | datetime |  | Tanım tarihi |
| `dd_tanimlayan_kisi` | nvarchar |  | Tanımlayan kişi |
| `dd_enden_cekme_yuzdesi` | float |  | Enden çekme yüzdesi |
| `dd_boydan_cekme_yuzdesi` | float |  | Boydan çekme yüzdesi |
| `dd_musteri_1` | nvarchar |  | 1. müşteri |
| `dd_musteri_2` | nvarchar |  | 2. müşteri |
| `dd_musteri_3` | nvarchar |  | 3. müşteri |
| `dd_zemin_cozgu_stok_kodu` | nvarchar |  | Zemin çözgüsünün stok kodu |
| `dd_zemin_cozgu_sikligi` | float |  | Zemin çözgüsünün sıklığı |
| `dd_hav_cozgu_stok_kodu` | nvarchar |  | Hav çözgüsünün stok kodu |
| `dd_hav_cozgu_sikligi` | float |  | Hav çözgüsünün sıklığı |
| `dd_uretim_gramaji` | float |  | Üretim gramajı |
| `dd_mamul_gramaji` | float |  | Mamul gramajı |
| `dd_mamul_eni_cm` | float |  | Mamul eni (cm) |
| `dd_uretim_eni_cm` | float |  | Üretim eni (cm) |
| `dd_dokuma_en_sayisi` | smallint |  | Dokuma en sayısı |
| `dd_uretim_boyu` | float |  | Üretim boyu |
| `dd_mamul_boyu` | float |  | Mamul boyu |
| `dd_faydali_tarak_eni` | float |  | Faydalı tarak eni |
| `dd_ilmek_atki_sayisi` | smallint |  | İlmek başına atkı sayısı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `dd_stok_kodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | `sto_kod = dd_stok_kodu` |
| `dd_zemin_cozgu_stok_kodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | `sto_kod = dd_zemin_cozgu_stok_kodu` |
| `dd_hav_cozgu_stok_kodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | `sto_kod = dd_hav_cozgu_stok_kodu` |

## MAKINA_GRUPLARI

Makine grupları

**Birincil anahtar:** `makg_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `makg_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `makg_kodu` | nvarchar |  | Kod |
| `makg_aciklama` | nvarchar |  | Açıklama |

## MAKINA_SORUNLARI

Makine sorunları

**Birincil anahtar:** `mks_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `mks_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `mks_kod` | nvarchar |  | Kod |
| `mks_ismi` | nvarchar |  | Ad |

## MAKINA_BAKIM_ISEMIRLERI

Makine bakım iş emirleri

**Birincil anahtar:** `makisem_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `makisem_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `makisem_kod` | nvarchar |  | Kod |
| `makisem_isim` | nvarchar |  | Ad |
| `makisem_aciklama` | nvarchar |  | Açıklama |
| `makisem_makina_kod` | nvarchar |  | Makine kodu |
| `makisem_sorun_kod` | nvarchar |  | Sorun kodu |
| `makisem_acan_per` | nvarchar |  | İş emrini açan personel |
| `makisem_bas_zaman` | datetime |  | Başlangıç zamanı |
| `makisem_kapatan_per` | nvarchar |  | İş emrini kapatan personel |
| `makisem_bit_zaman` | datetime |  | Bitiş zamanı |
| `makisem_durumu` | tinyint |  | Durum |
| `makisem_aciklama1` | nvarchar |  | 1. açıklama |
| `makisem_aciklama2` | nvarchar |  | 2. açıklama |
| `makisem_aciklama3` | nvarchar |  | 3. açıklama |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `makisem_makina_kod` | [`MAKINALAR`](15-diger-tablolar.md#makinalar) | `mak_kod = makisem_makina_kod` |
| `makisem_sorun_kod` | [`MAKINA_SORUNLARI`](#makina_sorunlari) | `mks_kod = makisem_sorun_kod` |

## BAKIM_PDI_TANIMLARI

Teslim öncesi kontrol (PDI) bakım tanımları

**Birincil anahtar:** `bpdi_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `bpdi_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `bpdi_kodu` | nvarchar |  | Kod |
| `bpdi_kontrol_tarihi` | datetime |  | Kontrol tarihi |
| `bpdi_stok_kodu` | nvarchar |  | Stok kodu |
| `bpdi_cihaz_seri` | nvarchar |  | Cihaz seri numarası |
| `bpdi_sayac` | int |  | Sayaç |
| `bpdi_gidecegi_cari` | nvarchar |  | Gideceği cari |
| `bpdi_perskodu` | nvarchar |  | Personel kodu |
| `bpdi_kontrol_sonucu` | tinyint |  | Kontrol sonucu |
| `bpdi_aciklama1` | nvarchar |  | 1. açıklama |
| `bpdi_aciklama2` | nvarchar |  | 2. açıklama |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `bpdi_stok_kodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | `sto_kod = bpdi_stok_kodu` |
| `bpdi_gidecegi_cari` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | `cari_kod = bpdi_gidecegi_cari` |
| `bpdi_perskodu` | [`PERSONELLER`](13-personel.md#personeller) | `per_kod = bpdi_perskodu` |

## ARIZA_GRUPLARI

Arıza grupları

**Birincil anahtar:** `agr_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `agr_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `agr_kodu` | nvarchar |  | Kod |
| `agr_adi` | nvarchar |  | Ad |

## ARIZA_SINIFLARI

Arıza sınıfları

**Birincil anahtar:** `asn_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `asn_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `asn_kodu` | nvarchar |  | Kod |
| `asn_adi` | nvarchar |  | Ad |

## CIHAZ_DURUMLARI

Servisteki cihaz durumları

**Birincil anahtar:** `cdr_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `cdr_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `cdr_kod` | nvarchar |  | Kod |
| `cdr_isim` | nvarchar |  | Ad |

## SIKAYET_TANIMLARI

Şikâyet tanımları

**Birincil anahtar:** `skyt_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `skyt_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `skyt_kod` | nvarchar |  | Kod |
| `skyt_isim` | nvarchar |  | Ad |
| `skyt_personel_kod` | nvarchar |  | Personel kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `skyt_personel_kod` | [`PERSONELLER`](13-personel.md#personeller) | `per_kod = skyt_personel_kod` |

## SERVIS_MALZEME_PLANLARI

Servis malzeme planları

**Birincil anahtar:** `smpl_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `smpl_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `smpl_isemri_kodu` | nvarchar |  | İş emri kodu |
| `smpl_satirno` | int |  | Satır numarası |
| `smpl_har_tarih` | datetime |  | Hareket tarihi |
| `smpl_malzeme_kodu` | nvarchar |  | Malzeme kodu |
| `smpl_miktar` | float |  | Miktar |
| `smpl_tutar` | float |  | Tutar |
| `smpl_iskonto` | float |  | İskonto |
| `smpl_aciklama` | nvarchar |  | Açıklama |
| `smpl_depono` | int |  | Depo numarası |
| `smpl_garanti_dahili_fl` | bit |  | Garanti kapsamındaysa 1 |
| `smpl_onaylandi_fl` | bit |  | Onaylandıysa 1 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `smpl_isemri_kodu` | [`SERVIS_ISEMIRLERI`](15-diger-tablolar.md#servis_isemirleri) | `sis_kodu = smpl_isemri_kodu` |
| `smpl_malzeme_kodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | `sto_kod = smpl_malzeme_kodu` |
| `smpl_depono` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | `dep_no = smpl_depono` |

## SERVIS_ROTA_PLANLARI

Servis rota planları

**Birincil anahtar:** `srpl_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `srpl_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `srpl_isemri_kodu` | nvarchar |  | İş emri kodu |
| `srpl_satirno` | int |  | Satır numarası |
| `srpl_operasyon_kodu` | nvarchar |  | Operasyon kodu |
| `srpl_atanan_ekip` | nvarchar |  | Atanan ekip |
| `srpl_planlanan_sure` | int |  | Planlanan süre |
| `srpl_tamamlanan_sure` | int |  | Tamamlanan süre |
| `srpl_planlanan_miktar` | float |  | Planlanan miktar |
| `srpl_tutar` | float |  | Tutar |
| `srpl_planlanan_baslama_tarihi` | datetime |  | Planlanan başlama tarihi |
| `srpl_aciklama` | nvarchar |  | Açıklama |
| `srpl_garanti_dahili_fl` | bit |  | Garanti kapsamındaysa 1 |
| `srpl_onaylandi_fl` | bit |  | Onaylandıysa 1 |
| `srpl_kapandi_fl` | bit |  | Kapandıysa 1 |
| `srpl_iskonto` | float |  | İskonto |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `srpl_isemri_kodu` | [`SERVIS_ISEMIRLERI`](15-diger-tablolar.md#servis_isemirleri) | `sis_kodu = srpl_isemri_kodu` |
| `srpl_operasyon_kodu` | [`URETIM_OPERASYONLARI`](09-uretim.md#uretim_operasyonlari) | `Op_Kodu = srpl_operasyon_kodu` |
| `srpl_atanan_ekip` | [`EKIP_TANIMLARI`](#ekip_tanimlari) | `ekp_kodu = srpl_atanan_ekip` |

## STOK_KALKON

Stok ve operasyon kalite kontrol ölçüleri

**Birincil anahtar:** `skk_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `skk_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `skk_tipi` | tinyint |  | Tip |
| `skk_kodu` | nvarchar |  | Kod |
| `skk_olcadi1` | nvarchar |  | 1. ölçünün adı |
| `skk_olcadi2` | nvarchar |  | 2. ölçünün adı |
| `skk_olcadi3` | nvarchar |  | 3. ölçünün adı |
| `skk_olcadi4` | nvarchar |  | 4. ölçünün adı |
| `skk_olcadi5` | nvarchar |  | 5. ölçünün adı |
| `skk_olcadi6` | nvarchar |  | 6. ölçünün adı |
| `skk_olcadi7` | nvarchar |  | 7. ölçünün adı |
| `skk_olcadi8` | nvarchar |  | 8. ölçünün adı |
| `skk_olcadi9` | nvarchar |  | 9. ölçünün adı |
| `skk_olcadi10` | nvarchar |  | 10. ölçünün adı |
| `skk_olcmin1` | float |  | 1. ölçünün alt sınırı |
| `skk_olcmin2` | float |  | 2. ölçünün alt sınırı |
| `skk_olcmin3` | float |  | 3. ölçünün alt sınırı |
| `skk_olcmin4` | float |  | 4. ölçünün alt sınırı |
| `skk_olcmin5` | float |  | 5. ölçünün alt sınırı |
| `skk_olcmin6` | float |  | 6. ölçünün alt sınırı |
| `skk_olcmin7` | float |  | 7. ölçünün alt sınırı |
| `skk_olcmin8` | float |  | 8. ölçünün alt sınırı |
| `skk_olcmin9` | float |  | 9. ölçünün alt sınırı |
| `skk_olcmin10` | float |  | 10. ölçünün alt sınırı |
| `skk_olcmax1` | float |  | 1. ölçünün üst sınırı |
| `skk_olcmax2` | float |  | 2. ölçünün üst sınırı |
| `skk_olcmax3` | float |  | 3. ölçünün üst sınırı |
| `skk_olcmax4` | float |  | 4. ölçünün üst sınırı |
| `skk_olcmax5` | float |  | 5. ölçünün üst sınırı |
| `skk_olcmax6` | float |  | 6. ölçünün üst sınırı |
| `skk_olcmax7` | float |  | 7. ölçünün üst sınırı |
| `skk_olcmax8` | float |  | 8. ölçünün üst sınırı |
| `skk_olcmax9` | float |  | 9. ölçünün üst sınırı |
| `skk_olcmax10` | float |  | 10. ölçünün üst sınırı |
| `skk_olcideal1` | float |  | 1. ölçünün ideal değeri |
| `skk_olcideal2` | float |  | 2. ölçünün ideal değeri |
| `skk_olcideal3` | float |  | 3. ölçünün ideal değeri |
| `skk_olcideal4` | float |  | 4. ölçünün ideal değeri |
| `skk_olcideal5` | float |  | 5. ölçünün ideal değeri |
| `skk_olcideal6` | float |  | 6. ölçünün ideal değeri |
| `skk_olcideal7` | float |  | 7. ölçünün ideal değeri |
| `skk_olcideal8` | float |  | 8. ölçünün ideal değeri |
| `skk_olcideal9` | float |  | 9. ölçünün ideal değeri |
| `skk_olcideal10` | float |  | 10. ölçünün ideal değeri |

## URUNLER

Üretilen ürünlerin üretim bilgileri

**Birincil anahtar:** `uru_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `uru_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `uru_stok_kod` | nvarchar |  | Stok kodu |
| `uru_gider1` | float |  | 1. gider tutarı |
| `uru_gider2` | float |  | 2. gider tutarı |
| `uru_gider3` | float |  | 3. gider tutarı |
| `uru_gider4` | float |  | 4. gider tutarı |
| `uru_gider5` | float |  | 5. gider tutarı |
| `uru_gider6` | float |  | 6. gider tutarı |
| `uru_gider7` | float |  | 7. gider tutarı |
| `uru_gider8` | float |  | 8. gider tutarı |
| `uru_gider9` | float |  | 9. gider tutarı |
| `uru_gider10` | float |  | 10. gider tutarı |
| `uru_tip` | tinyint |  | Tip |
| `uru_max_fire_yuz` | float |  | Azami fire yüzdesi |
| `uru_min_fire_yuz` | float |  | Asgari fire yüzdesi |
| `uru_fasonmaliyet` | float |  | Fason maliyet |
| `uru_partimiktari` | float |  | Parti miktarı |
| `uru_uretimortakcarpani` | float |  | Üretim ortak çarpanı |
| `uru_uretimsekli` | tinyint |  | Üretim şekli |
| `uru_ongorulendepo` | int |  | Öngörülen depo numarası |
| `uru_ozel_tipi` | tinyint |  | Özel tipi |
| `uru_masterrecete` | nvarchar |  | Ana reçete |
| `uru_SorumlulukMerkezi` | nvarchar |  | Sorumluluk merkezi kodu |
| `uru_varsayilanismerkezi` | nvarchar |  | Varsayılan iş merkezi |
| `uru_Muhgrup_kodu` | nvarchar |  | Stok muhasebe grubu kodu |
| `uru_masterkalip_kodu` | nvarchar |  | Ana kalıp kodu |
| `uru_recete_ismi1` | nvarchar |  | 1. reçete adı |
| `uru_recete_ismi2` | nvarchar |  | 2. reçete adı |
| `uru_recete_ismi3` | nvarchar |  | 3. reçete adı |
| `uru_recete_ismi4` | nvarchar |  | 4. reçete adı |
| `uru_recete_ismi5` | nvarchar |  | 5. reçete adı |
| `uru_varsayilan_recete_tanim_kodu` | nvarchar |  | Varsayılan reçete tanım kodu |
| `uru_varsayilan_recete_cins` | tinyint |  | Varsayılan reçete cinsi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `uru_stok_kod` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | `sto_kod = uru_stok_kod` |
| `uru_ongorulendepo` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | `dep_no = uru_ongorulendepo` |
| `uru_SorumlulukMerkezi` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | `som_kod = uru_SorumlulukMerkezi` |
| `uru_varsayilanismerkezi` | [`IS_MERKEZLERI`](09-uretim.md#is_merkezleri) | `IsM_Kodu = uru_varsayilanismerkezi` |

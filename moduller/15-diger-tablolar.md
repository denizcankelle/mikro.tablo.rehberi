# Diğer Tablolar Modülü

[← Ana sayfa](../README.md) · 81 tablo

Alan adları ve tipleri herkese açık bir tablo listesinden alındı, açıklamalar bu rehber için yazıldı. Çok sayıda numaralı alanı olan tablolarda her dizinin yalnızca ilk alanı gösterilir.
| Tablo | Açıklama | Alan |
|---|---|---|
| [`ODEME_LISTESI`](#odeme_listesi) | Hazırlanan ödeme listeleri | 42 |
| [`ODEME_TANIMLARI`](#odeme_tanimlari) | Ödeme türü tanımları | 3 |
| [`ODEME_EMRI_ACILISLARI`](#odeme_emri_acilislari) | Devir sırasında girilen açılış çek ve senetleri | 70 |
| [`CARI_HAREKETLER_SATIS_MALIYETLERI`](#cari_hareketler_satis_maliyetleri) | Cari hareketlerine düşen satış maliyetleri | 14 |
| [`STOK_BIRIMLERI`](#stok_birimleri) | Birim adı tanımları | 4 |
| [`BARKOD_ETIKET_TANIMLARI`](#barkod_etiket_tanimlari) | Barkod etiketi tasarımları | 15 |
| [`RAF_ADRESLERI`](#raf_adresleri) | Depo içindeki raf adresleri | 14 |
| [`KONSINYE_HAREKETLERI`](#konsinye_hareketleri) | Konsinye verilen ve alınan malların hareketleri | 62 |
| [`STOK_REZERVASYONLARI`](#stok_rezervasyonlari) | Sipariş için ayrılan stoklar | 19 |
| [`TAMAMLAYICI_STOKLAR`](#tamamlayici_stoklar) | Bir ürünle birlikte önerilen ürünler | 5 |
| [`PROMOSYON_TANIMLARI`](#promosyon_tanimlari) | Promosyon tanımları | 27 |
| [`SIPARIS_ESLEME`](#siparis_esleme) | Siparişlerin birbirine ve başka kayıtlara eşlenmesi | 9 |
| [`SIPARISLER_OZET`](#siparisler_ozet) | Siparişlerin döneme göre özet toplamları | 16 |
| [`TEKLIF_TANIMLARI`](#teklif_tanimlari) | Teklif başlığına ait tanımlar | 10 |
| [`KAPAMA_NEDENLERI_TANIMLARI`](#kapama_nedenleri_tanimlari) | Sipariş ve teklif kapatma nedenleri | 4 |
| [`FIRMA_KREDI_KARTI_TANIMLARI`](#firma_kredi_karti_tanimlari) | Firmanın kendi kredi kartları | 19 |
| [`BUTCELENEN_NAKIT_AKIS`](#butcelenen_nakit_akis) | Nakit akış bütçesi | 10 |
| [`NAKIT_AKIS_TABLOSU`](#nakit_akis_tablosu) | Nakit akış tablosu tanımı | 16 |
| [`YEREL_BANKA_KODLARI`](#yerel_banka_kodlari) | Banka ve şube kodları | 6 |
| [`HESAP_OZETI_ISLEM_KODLARI`](#hesap_ozeti_islem_kodlari) | Banka hesap özeti aktarımında kullanılan işlem kodları | 15 |
| [`MUHASEBE_FISLERI_OZET`](#muhasebe_fisleri_ozet) | Muhasebe fişlerinin döneme göre özet toplamları | 22 |
| [`MALI_TABLOLAR`](#mali_tablolar) | Bilanço ve gelir tablosu gibi mali tabloların tanımları | 11 |
| [`ENFLASYON_ENDEKSLERI`](#enflasyon_endeksleri) | Enflasyon düzeltmesinde kullanılan endeksler | 5 |
| [`E_DEFTER_HAREKETLERI`](#e_defter_hareketleri) | e-defter gönderim kayıtları | 37 |
| [`ISLETME_HAREKETLERI`](#isletme_hareketleri) | İşletme defteri kayıtları | 42 |
| [`ISLETME_HESAP_PLANI`](#isletme_hesap_plani) | İşletme defteri hesap planı | 9 |
| [`VERGI_DAIRELERI`](#vergi_daireleri) | Vergi dairesi listesi | 21 |
| [`VERGI_TAHAKKUKLARI`](#vergi_tahakkuklari) | Vergi tahakkuk kayıtları | 18 |
| [`ISEMRI_STOK_TUKETIMLERI`](#isemri_stok_tuketimleri) | İş emrinde tüketilen stoklar | 14 |
| [`ISEMRI_MUHASEBE_GRUPLARI`](#isemri_muhasebe_gruplari) | İş emri muhasebe grupları | 13 |
| [`ISMERKEZI_GRUPLARI`](#ismerkezi_gruplari) | İş merkezi grupları | 3 |
| [`URUN_ROTA_DETAYLARI`](#urun_rota_detaylari) | Ürün rotasının ayrıntı satırları | 24 |
| [`URUN_RECETE_REVIZYONLARI`](#urun_recete_revizyonlari) | Ürün reçetesinin revizyonları | 26 |
| [`URETIM_TALEPLERI`](#uretim_talepleri) | Üretim talepleri | 23 |
| [`URETIM_HATALARI`](#uretim_hatalari) | Üretim hatası tanımları | 3 |
| [`URETIM_OPERASYON_HATALARI`](#uretim_operasyon_hatalari) | Operasyonlarda oluşan hatalar | 6 |
| [`VARDIYALAR`](#vardiyalar) | Vardiya tanımları | 31 |
| [`KALIP_APARAT_TANIMLARI`](#kalip_aparat_tanimlari) | Kalıp ve aparat kartları | 28 |
| [`MAKINALAR`](#makinalar) | Makine kartları | 17 |
| [`MAKINA_HAREKETLERI`](#makina_hareketleri) | Makine bakım ve arıza hareketleri | 11 |
| [`HIZMET_MASRAF_TIPLERI`](#hizmet_masraf_tipleri) | Hizmet ve masraf tipi tanımları | 3 |
| [`HIZMET_MASRAF_GRUPLARI`](#hizmet_masraf_gruplari) | Hizmet ve masraf grupları | 3 |
| [`HIZMET_SATIS_SOZLESMELERI`](#hizmet_satis_sozlesmeleri) | Hizmet satış sözleşmeleri | 32 |
| [`DAGITIM_ANAHTARI_TANIMLARI`](#dagitim_anahtari_tanimlari) | Gider dağıtım anahtarları | 11 |
| [`ZIMMET_YERLERI`](#zimmet_yerleri) | Demirbaş zimmet yerleri | 3 |
| [`E_FATURA_ISLEMLERI`](#e_fatura_islemleri) | e-fatura gönderim ve alım işlemlerinin kayıtları | 13 |
| [`E_FATURA_TANIMLARI`](#e_fatura_tanimlari) | e-fatura kullanımına ilişkin firma tanımları | 27 |
| [`GTIP_TANIMLARI`](#gtip_tanimlari) | Gümrük tarife istatistik pozisyonu tanımları | 8 |
| [`YATIRIM_TESVIKLERI`](#yatirim_tesvikleri) | Yatırım teşvik belgeleri | 9 |
| [`DIIB_TANIMLARI`](#diib_tanimlari) | Dahilde işleme izin belgeleri | 5 |
| [`SERVIS_HAREKETLERI`](#servis_hareketleri) | Teknik servis hareketleri | 34 |
| [`SERVIS_ISEMIRLERI`](#servis_isemirleri) | Teknik servis iş emirleri | 43 |
| [`ZIYARET_HAREKETLERI`](#ziyaret_hareketleri) | Müşteri ziyaret kayıtları | 16 |
| [`KIRALAMA_SOZLESMELERI`](#kiralama_sozlesmeleri) | Kiralama sözleşmeleri | 6 |
| [`KARGO_GONDERILERI`](#kargo_gonderileri) | Kargo gönderi kayıtları | 20 |
| [`KARGO_TANIMLARI`](#kargo_tanimlari) | Kargo firması tanımları | 8 |
| [`PERSONEL_GOREV_TANIMLARI`](#personel_gorev_tanimlari) | Personel görev tanımları | 3 |
| [`PERSONEL_UNVAN_TANIMLARI`](#personel_unvan_tanimlari) | Personel ünvan tanımları | 3 |
| [`PERSONEL_DEVAM_KONTROL`](#personel_devam_kontrol) | Personelin giriş ve çıkış kayıtları | 11 |
| [`PERSONEL_ICRA_TANIMLARI`](#personel_icra_tanimlari) | Personelin icra dosyaları | 25 |
| [`PERSONEL_AVANS_TALEPLERI`](#personel_avans_talepleri) | Personel avans talepleri | 11 |
| [`PERSONEL_AILE_TANIMLARI`](#personel_aile_tanimlari) | Personelin aile bireyleri | 32 |
| [`GENEL_PARAMETRELER`](#genel_parametreler) | Genel program ayarları | 4 |
| [`KULLANICI_GRUPLARI`](#kullanici_gruplari) | Kullanıcı grupları | 4 |
| [`KULLANICI_ONAY_TANIMLARI`](#kullanici_onay_tanimlari) | Kullanıcıların onay yetkileri | 8 |
| [`PERIYODIK_EVRAKLAR`](#periyodik_evraklar) | Belirli aralıklarla yinelenen evraklar | 46 |
| [`ILLER`](#iller) | İl listesi | 6 |
| [`ULKELER`](#ulkeler) | Ülke listesi | 8 |
| [`ALINAN_TEKLIFLER`](#alinan_teklifler) | Satıcılardan alınan teklifler | 52 |
| [`BAKIM_HAREKETLERI`](#bakim_hareketleri) | Servis ve bakım işlemleri | - |
| [`BAKIM_KABUL_HAREKETLERI`](#bakim_kabul_hareketleri) | Servise kabul edilen cihazlar | 44 |
| [`BAKIM_SOZLESME_HAREKETLERI`](#bakim_sozlesme_hareketleri) | Bakım sözleşmeleri | 23 |
| [`BAKIM_SARFIYATLARI`](#bakim_sarfiyatlari) | Bakımda kullanılan malzeme ve işçilikler | 16 |
| [`E_IRSALIYE_DETAYLARI`](#e_irsaliye_detaylari) | Sevk irsaliyelerinin e-irsaliye, araç ve şoför bilgileri | - |
| [`CIHAZ_GRUPLARI`](#cihaz_gruplari) | Seri numaralı cihaz grupları | 3 |
| [`STOK_BAG_TANIMLARI`](#stok_bag_tanimlari) | Bağ ile izlenen stokların bağ tanımları | 10 |
| [`PROMOPUAN_TANIMLARI`](#promopuan_tanimlari) | Promosyon puanı tanımları | 15 |
| [`KIRALAMA_HAREKETLERI`](#kiralama_hareketleri) | Kiralama işlemlerinin hareketleri | 39 |
| [`TAKVIMLER`](#takvimler) | Çalışma takvimleri | 3 |
| [`YUKLEME_KABUL`](#yukleme_kabul) | Araç yükleme ve kabul evrakları | 7 |
| [`YUKLEME_KABUL_DETAY`](#yukleme_kabul_detay) | Yükleme ve kabul evraklarının satırları | 13 |

## ODEME_LISTESI

Hazırlanan ödeme listeleri

**Birincil anahtar:** `ol_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ol_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `ol_Carikodu` | nvarchar |  | Cari kodu |
| `ol_Tutari` | float |  | Tutar |
| `ol_OrtVadeTarih` | datetime |  | Ortalama vade tarihi |
| `ol_CekList1` | nvarchar |  | Listedeki 1. çek |
| `ol_CekList2` | nvarchar |  | Listedeki 2. çek |
| `ol_CekList3` | nvarchar |  | Listedeki 3. çek |
| `ol_CekList4` | nvarchar |  | Listedeki 4. çek |
| `ol_CekList5` | nvarchar |  | Listedeki 5. çek |
| `ol_CekList6` | nvarchar |  | Listedeki 6. çek |
| `ol_CekList7` | nvarchar |  | Listedeki 7. çek |
| `ol_CekList8` | nvarchar |  | Listedeki 8. çek |
| `ol_CekList9` | nvarchar |  | Listedeki 9. çek |
| `ol_CekList10` | nvarchar |  | Listedeki 10. çek |
| `ol_OdenenTutar` | float |  | Ödenen tutar |
| `ol_OdenenVade` | datetime |  | Ödenen vade |
| `ol_OdemeCinsi` | tinyint |  | Ödeme cinsi |
| `ol_KasBankKd1` | nvarchar |  | 1. kasa veya banka kodu |
| `ol_KasBankKd2` | nvarchar |  | 2. kasa veya banka kodu |
| `ol_KasBankKd3` | nvarchar |  | 3. kasa veya banka kodu |
| `ol_KasBankKd4` | nvarchar |  | 4. kasa veya banka kodu |
| `ol_KasBankKd5` | nvarchar |  | 5. kasa veya banka kodu |
| `ol_KasBankKd6` | nvarchar |  | 6. kasa veya banka kodu |
| `ol_KasBankKd7` | nvarchar |  | 7. kasa veya banka kodu |
| `ol_KasBankKd8` | nvarchar |  | 8. kasa veya banka kodu |
| `ol_KasBankKd9` | nvarchar |  | 9. kasa veya banka kodu |
| `ol_KasBankKd10` | nvarchar |  | 10. kasa veya banka kodu |
| `ol_KesideYeri` | nvarchar |  | Keşide yeri |
| `ol_opsiyongun` | int |  | Opsiyon günü |
| `ol_carigrup` | tinyint |  | Cari grubu |
| `ol_caridovizcins` | tinyint |  | Cari döviz cinsi |
| `ol_srmmrkkodu` | nvarchar |  | Sorumluluk merkezi kodu |
| `ol_karsisrmmrkkodu` | nvarchar |  | Karşı sorumluluk merkezi kodu |
| `ol_aciklama` | nvarchar |  | Açıklama |
| `ol_onaylayankulno` | smallint |  | Onaylayan kullanıcının numarası |
| `ol_onayli_fl` | bit |  | Onaylıysa 1 |
| `ol_alacakfatevrtip` | tinyint |  | Alacak faturası evrak tipi |
| `ol_alacakfatevrno_seri` | nvarchar |  | Alacak faturası serisi |
| `ol_alacakfatevrno_sira` | int |  | Alacak faturası sıra numarası |
| `ol_alacakfat_uid` | uniqueidentifier |  | Alacak faturasının anahtarı |
| `ol_alacakfatvadetarihi` | datetime |  | Alacak faturası vade tarihi |
| `ol_odemeevragi_uid` | uniqueidentifier |  | Ödeme evrakının anahtarı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ol_Carikodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | `cari_kod = ol_Carikodu` |
| `ol_srmmrkkodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | `som_kod = ol_srmmrkkodu` |
| `ol_onaylayankulno` | [`KULLANICILAR`](14-genel-tanimlar.md#kullanicilar) | `User_no = ol_onaylayankulno` |

## ODEME_TANIMLARI

Ödeme türü tanımları

**Birincil anahtar:** `odm_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `odm_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `odm_kodu` | nvarchar |  | Kod |
| `odm_tanimi` | nvarchar |  | Tanım |

## ODEME_EMRI_ACILISLARI

Devir sırasında girilen açılış çek ve senetleri

**Birincil anahtar:** `sca_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `sca_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `sca_firmano` | int |  | Firma numarası |
| `sca_subeno` | int |  | Şube numarası |
| `sca_evrak_tip` | tinyint |  | Evrak tipi |
| `sca_evrakno_seri` | nvarchar |  | Evrak serisi |
| `sca_evrakno_sira` | int |  | Evrak sıra numarası |
| `sca_satir_no` | int |  | Satır numarası |
| `sca_tarihi` | datetime |  | Tarih |
| `sca_tip` | tinyint |  | Tip |
| `sca_cinsi` | tinyint |  | Cins |
| `sca_normal_Iade` | tinyint |  | 0 normal, 1 iade |
| `sca_tpoz` | tinyint |  | Ödeme pozisyonu |
| `sca_ticaret_turu` | tinyint |  | Ticaret türü |
| `sca_belge_no` | nvarchar |  | Belge numarası |
| `sca_belge_tarih` | datetime |  | Belge tarihi |
| `sca_aciklama` | nvarchar |  | Açıklama |
| `sca_satici_kodu` | nvarchar |  | Satıcı kodu |
| `sca_EXIMkodu` | nvarchar |  | İhracat veya ithalat dosya kodu |
| `sca_projekodu` | nvarchar |  | Proje kodu |
| `sca_cari_cins` | tinyint |  | Cari cinsi |
| `sca_kod` | nvarchar |  | Kod |
| `sca_ciro_cari_kodu` | nvarchar |  | Cironun yazılacağı carinin kodu |
| `sca_d_cins` | tinyint |  | Döviz cinsi |
| `sca_d_kur` | float |  | Döviz kuru |
| `sca_altd_kur` | float |  | Alternatif döviz kuru |
| `sca_grupno` | tinyint |  | Grup numarası |
| `sca_srmrkkodu` | nvarchar |  | Sorumluluk merkezi kodu |
| `sca_kasa_hizmet` | tinyint |  | Karşı hesabın türü (kasa, hizmet, banka) |
| `sca_kasa_hizkod` | nvarchar |  | Karşı hesabın kodu |
| `sca_karsidcinsi` | tinyint |  | Karşı hesabın döviz cinsi |
| `sca_karsid_kur` | float |  | Karşı hesabın döviz kuru |
| `sca_karsidgrupno` | tinyint |  | Karşı döviz grup numarası |
| `sca_karsisrmrkkodu` | nvarchar |  | Karşı sorumluluk merkezi kodu |
| `sca_miktari` | float |  | Miktar |
| `sca_meblag` | float |  | Meblağ |
| `sca_aratoplam` | float |  | Ara toplam |
| `sca_vade` | int |  | Vade |
| `sca_ft_iskonto1` | float |  | 1. iskonto tutarı |
| `sca_ft_iskonto2` | float |  | 2. iskonto tutarı |
| `sca_ft_iskonto3` | float |  | 3. iskonto tutarı |
| `sca_ft_iskonto4` | float |  | 4. iskonto tutarı |
| `sca_ft_iskonto5` | float |  | 5. iskonto tutarı |
| `sca_ft_iskonto6` | float |  | 6. iskonto tutarı |
| `sca_ft_masraf1` | float |  | 1. masraf tutarı |
| `sca_ft_masraf2` | float |  | 2. masraf tutarı |
| `sca_ft_masraf3` | float |  | 3. masraf tutarı |
| `sca_ft_masraf4` | float |  | 4. masraf tutarı |
| `sca_stopaj` | float |  | Stopaj tutarı |
| `sca_vergipntr` | tinyint |  | Verginin sıra numarası |
| `sca_vergi1` | float |  | 1. vergi |
| `sca_vergi2` | float |  | 2. vergi |
| `sca_vergi3` | float |  | 3. vergi |
| `sca_vergi4` | float |  | 4. vergi |
| `sca_vergi5` | float |  | 5. vergi |
| `sca_vergi6` | float |  | 6. vergi |
| `sca_vergi7` | float |  | 7. vergi |
| `sca_vergi8` | float |  | 8. vergi |
| `sca_vergi9` | float |  | 9. vergi |
| `sca_vergi10` | float |  | 10. vergi |
| `sca_otvtutari` | float |  | ÖTV tutarı |
| `sca_oivtutari` | float |  | Özel iletişim vergisi tutarı |
| `sca_fis_tarih` | datetime |  | Fiş tarihi |
| `sca_fis_sirano` | int |  | Fiş sıra numarası |
| `sca_trefno` | nvarchar |  | Ödeme emri referans numarası |
| `sca_sntck_poz` | tinyint |  | Çek veya senedin pozisyonu |
| `sca_reftarihi` | datetime |  | Referans tarihi |
| `sca_sip_uid` | uniqueidentifier |  | Bağlı sipariş satırının anahtarı |
| `sca_ebelge_cinsi` | tinyint |  | e-belgenin cinsi |
| `sca_uuid` | nvarchar |  | Evrensel belge numarası (UUID) |
| `sca_adres_no` | int |  | Adres numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `sca_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = sca_firmano` |
| `sca_satici_kodu` | [`CARI_PERSONEL_TANIMLARI`](01-cari-hesaplar.md#cari_personel_tanimlari) | `cari_per_kod = sca_satici_kodu` |
| `sca_projekodu` | [`PROJELER`](08-muhasebe.md#projeler) | `pro_kodu = sca_projekodu` |
| `sca_ciro_cari_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | `cari_kod = sca_ciro_cari_kodu` |
| `sca_srmrkkodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | `som_kod = sca_srmrkkodu` |
| `sca_sip_uid` | [`SIPARISLER`](06-siparis-ve-teklif.md#siparisler) | `sip_Guid = sca_sip_uid` |

## CARI_HAREKETLER_SATIS_MALIYETLERI

Cari hareketlerine düşen satış maliyetleri

**Birincil anahtar:** `stmly_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `stmly_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `stmly_ch_uid` | uniqueidentifier |  | Cari hareketin anahtarı |
| `stmly_uretim_ana` | float |  | Üretim maliyeti, ana döviz |
| `stmly_uretim_alt` | float |  | Üretim maliyeti, alternatif döviz |
| `stmly_arastirmagelistirme_750_ana` | float |  | Araştırma geliştirme gideri (750), ana döviz |
| `stmly_arastirmagelistirme_750_alt` | float |  | Araştırma geliştirme gideri (750), alternatif döviz |
| `stmly_pazarlamasatis_760_ana` | float |  | Pazarlama satış gideri (760), ana döviz |
| `stmly_pazarlamasatis_760_alt` | float |  | Pazarlama satış gideri (760), alternatif döviz |
| `stmly_genelyonetim_770_ana` | float |  | Genel yönetim gideri (770), ana döviz |
| `stmly_genelyonetim_770_alt` | float |  | Genel yönetim gideri (770), alternatif döviz |
| `stmly_finansman_780_ana` | float |  | Finansman gideri (780), ana döviz |
| `stmly_finansman_780_alt` | float |  | Finansman gideri (780), alternatif döviz |
| `stmly_diger_ana` | float |  | Diğer giderler, ana döviz |
| `stmly_diger_alt` | float |  | Diğer giderler, alternatif döviz |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `stmly_ch_uid` | [`CARI_HESAP_HAREKETLERI`](02-cari-hareketler.md#cari_hesap_hareketleri) | `cha_Guid = stmly_ch_uid` |

## STOK_BIRIMLERI

Birim adı tanımları

**Birincil anahtar:** `unit_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `unit_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `unit_ismi` | nvarchar |  | Ad |
| `unit_tipi` | tinyint |  | Tip |
| `unit_UC_kod` | nvarchar |  | Uluslararası birim kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `unit_UC_kod` | [`UNITCODE_TANIMLARI`](20-satis-stok-ve-sistem-ek.md#unitcode_tanimlari) | `UC_kod = unit_UC_kod` |

## BARKOD_ETIKET_TANIMLARI

Barkod etiketi tasarımları

**Birincil anahtar:** `BEP_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BEP_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `BEP_No` | int |  | Numara |
| `BEP_Aciklama` | nvarchar |  | Açıklama |
| `BEP_EtiketYolAdi` | tinyint |  | Etiket dosyasının yolu |
| `BEP_BasimAdedi` | smallint |  | Basım adedi |
| `BEP_DisProgram` | nvarchar |  | Kullanılan dış program |
| `BEP_DisProgramParam` | nvarchar |  | Dış programa verilen parametre |
| `BEP_EAN13_DosyaAdi` | nvarchar |  | EAN13 barkod etiketinin dosya adı |
| `BEP_EAN8_DosyaAdi` | nvarchar |  | EAN8 barkod etiketinin dosya adı |
| `BEP_Ascii_DosyaAdi` | nvarchar |  | ASCII etiketin dosya adı |
| `BEP_UPCA_DosyaAdi` | nvarchar |  | UPC-A barkod etiketinin dosya adı |
| `BEP_UPCE_DosyaAdi` | nvarchar |  | UPC-E barkod etiketinin dosya adı |
| `BEP_Code39_DosyaAdi` | nvarchar |  | Code 39 barkod etiketinin dosya adı |
| `BEP_BasimBeklemeSuresi` | tinyint |  | Basımlar arası bekleme süresi |
| `BEP_DosyaAdi` | nvarchar |  | Dosya adı |

## RAF_ADRESLERI

Depo içindeki raf adresleri

**Birincil anahtar:** `ra_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ra_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `ra_kod` | nvarchar |  | Kod |
| `ra_cins` | tinyint |  | Cins |
| `ra_depo` | int |  | Depo numarası |
| `ra_koridor` | nvarchar |  | Koridor |
| `ra_yon` | tinyint |  | Yön |
| `ra_blok` | nvarchar |  | Blok |
| `ra_kat` | nvarchar |  | Kat |
| `ra_en` | smallint |  | En |
| `ra_boy` | smallint |  | Boy |
| `ra_yukseklik` | smallint |  | Yükseklik |
| `ra_hacim` | int |  | Hacim |
| `ra_kapasite` | int |  | Kapasite |
| `ra_bolumsayisi` | tinyint |  | Bölüm sayısı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ra_depo` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | `dep_no = ra_depo` |

## KONSINYE_HAREKETLERI

Konsinye verilen ve alınan malların hareketleri

**Birincil anahtar:** `kon_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `kon_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `kon_firmano` | int |  | Firma numarası |
| `kon_subeno` | int |  | Şube numarası |
| `kon_tarih` | datetime |  | Tarih |
| `kon_tip` | tinyint |  | Tip |
| `kon_normal_iade` | tinyint |  | 0 normal, 1 iade |
| `kon_evrakno_seri` | nvarchar |  | Evrak serisi |
| `kon_evrakno_sira` | int |  | Evrak sıra numarası |
| `kon_satirno` | int |  | Satır numarası |
| `kon_belge_no` | nvarchar |  | Belge numarası |
| `kon_belge_tarih` | datetime |  | Belge tarihi |
| `kon_stok_kod` | nvarchar |  | Stok kodu |
| `kon_cari_kod` | nvarchar |  | Cari kodu |
| `kon_satici_kod` | nvarchar |  | Satıcı kodu |
| `kon_miktar` | float |  | Miktar |
| `kon_faturalanan` | float |  | Faturalanan miktar |
| `kon_aciklama` | nvarchar |  | Açıklama |
| `kon_giris_depo_no` | int |  | Malın girdiği depo |
| `kon_cikis_depo_no` | int |  | Malın çıktığı depo |
| `kon_malkabul_tarih` | datetime |  | Mal kabul tarihi |
| `kon_sip_uid` | uniqueidentifier |  | Bağlı sipariş satırının anahtarı |
| `kon_islemgoren` | float |  | İşlem gören miktar |
| `kon_karkon_uid` | uniqueidentifier |  | Karşı konsinye hareketinin anahtarı |
| `kon_netagirlik` | float |  | Net ağırlık |
| `kon_brutagirlik` | float |  | Brüt ağırlık |
| `kon_rehinmiktari` | float |  | Rehin miktarı |
| `kon_rehinfiyati` | float |  | Rehin fiyatı |
| `kon_miktar2` | float |  | İkinci miktar |
| `kon_islemgoren2` | float |  | İşlem gören ikinci miktar |
| `kon_sevk_adresno` | smallint |  | Sevk adresinin sıra numarası |
| `kon_cari_srm_merkez` | nvarchar |  | Cari tarafının sorumluluk merkezi |
| `kon_stok_srm_merkez` | nvarchar |  | Stok tarafının sorumluluk merkezi |
| `kon_cins` | tinyint |  | Cins |
| `kon_evraktip` | tinyint |  | Evrak tipi |
| `kon_gider_kodu` | nvarchar |  | Gider kodu |
| `kon_irs_uid` | uniqueidentifier |  | İrsaliye satırının anahtarı |
| `kon_yetkili_uid` | uniqueidentifier |  | Cari yetkilisinin anahtarı |
| `kon_nakliyedeposu` | int |  | Nakliye deposu |
| `kon_nakliyedurumu` | tinyint |  | Nakliye durumu |
| `kons_parti_kodu` | nvarchar |  | Parti kodu |
| `kons_lot_no` | int |  | Lot numarası |
| `kons_projekodu` | nvarchar |  | Proje kodu |
| `kons_har_doviz_cinsi` | tinyint |  | Hareketin döviz cinsi |
| `kons_har_doviz_kuru` | float |  | Hareketin döviz kuru |
| `kons_alt_doviz_kuru` | float |  | Alternatif döviz kuru |
| `kons_odeme_op` | int |  | Ödeme planı numarası |
| `kons_birim_pntr` | tinyint |  | Kullanılan birimin sırası |
| `kons_tutar` | float |  | Tutar |
| `kons_iskonto1` | float |  | 1. iskonto tutarı |
| `kons_iskonto2` | float |  | 2. iskonto tutarı |
| `kons_iskonto3` | float |  | 3. iskonto tutarı |
| `kons_iskonto4` | float |  | 4. iskonto tutarı |
| `kons_iskonto5` | float |  | 5. iskonto tutarı |
| `kons_iskonto6` | float |  | 6. iskonto tutarı |
| `kons_masraf1` | float |  | 1. masraf tutarı |
| `kons_masraf2` | float |  | 2. masraf tutarı |
| `kons_masraf3` | float |  | 3. masraf tutarı |
| `kons_masraf4` | float |  | 4. masraf tutarı |
| `kons_vergi_pntr` | tinyint |  | Vergi oranının sırası |
| `kons_vergi` | float |  | Vergi tutarı |
| `kons_otvtutari` | float |  | ÖTV tutarı |
| `kons_fiyat_liste_no` | int |  | Fiyat listesi numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `kon_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = kon_firmano` |
| `kon_stok_kod` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | `sto_kod = kon_stok_kod` |
| `kon_cari_kod` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | `cari_kod = kon_cari_kod` |
| `kon_satici_kod` | [`CARI_PERSONEL_TANIMLARI`](01-cari-hesaplar.md#cari_personel_tanimlari) | `cari_per_kod = kon_satici_kod` |
| `kon_giris_depo_no` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | `dep_no = kon_giris_depo_no` |
| `kon_cikis_depo_no` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | `dep_no = kon_cikis_depo_no` |
| `kon_sip_uid` | [`SIPARISLER`](06-siparis-ve-teklif.md#siparisler) | `sip_Guid = kon_sip_uid` |
| `kon_cari_srm_merkez` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | `som_kod = kon_cari_srm_merkez` |
| `kon_stok_srm_merkez` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | `som_kod = kon_stok_srm_merkez` |
| `kon_yetkili_uid` | [`CARI_HESAP_YETKILILERI`](01-cari-hesaplar.md#cari_hesap_yetkilileri) | `mye_Guid = kon_yetkili_uid` |
| `kon_nakliyedeposu` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | `dep_no = kon_nakliyedeposu` |
| `kons_parti_kodu` | [`PARTILOT`](03-stok-kartlari.md#partilot) | `pl_partikodu = kons_parti_kodu` |
| `kons_odeme_op` | [`ODEME_PLANLARI`](02-cari-hareketler.md#odeme_planlari) | `odp_no = kons_odeme_op` |

## STOK_REZERVASYONLARI

Sipariş için ayrılan stoklar

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `stokrez_firmano` | int |  | Firma numarası |
| `stokrez_subeno` | int |  | Şube numarası |
| `stokrez_tarih` | datetime |  | Tarih |
| `stokrez_evrakno_seri` | nvarchar |  | Evrak serisi |
| `stokrez_evrakno_sira` | int |  | Evrak sıra numarası |
| `stokrez_satirno` | int |  | Satır numarası |
| `stokrez_stok_kod` | nvarchar |  | Stok kodu |
| `stokrez_depono` | int |  | Depo numarası |
| `stokrez_miktar` | float |  | Miktar |
| `stokrez_aciklama` | nvarchar |  | Açıklama |
| `stokrez_durumu` | tinyint |  | Durum |
| `stokrez_gecerliliktarihi` | datetime |  | Geçerlilik tarihi |
| `stokrez_cari_kod` | nvarchar |  | Cari kodu |
| `stokrez_parti_kodu` | nvarchar |  | Parti kodu |
| `stokrez_lot_no` | int |  | Lot numarası |
| `stokrez_kaynaktablo` | tinyint |  | Kaynak tablonun numarası |
| `stokrez_urungirisi_fl` | bit |  | Ürün girişi yapıldıysa 1 |
| `stokrez_teslimedilen` | float |  | Teslim edilen miktar |
| `stokrez_alinan_on_odeme` | float |  | Alınan ön ödeme |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `stokrez_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = stokrez_firmano` |
| `stokrez_stok_kod` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | `sto_kod = stokrez_stok_kod` |
| `stokrez_depono` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | `dep_no = stokrez_depono` |
| `stokrez_cari_kod` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | `cari_kod = stokrez_cari_kod` |
| `stokrez_parti_kodu` | [`PARTILOT`](03-stok-kartlari.md#partilot) | `pl_partikodu = stokrez_parti_kodu` |

## TAMAMLAYICI_STOKLAR

Bir ürünle birlikte önerilen ürünler

**Birincil anahtar:** `ts_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ts_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `ts_kodu` | nvarchar |  | Kod |
| `ts_stokkodu` | nvarchar |  | Stok kodu |
| `ts_miktar` | float |  | Miktar |
| `ts_satirno` | int |  | Satır numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ts_stokkodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | `sto_kod = ts_stokkodu` |

## PROMOSYON_TANIMLARI

Promosyon tanımları

**Birincil anahtar:** `Promo_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Promo_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `Promo_kodu` | nvarchar |  | Kod |
| `Promo_ismi` | nvarchar |  | Ad |
| `Promo_SiraNo` | int |  | Sıra numarası |
| `Promo_stok_kriter_tipi` | tinyint |  | Stok kriter tipi |
| `Promo_stok_kriter_yapisi` | nvarchar |  | Stok kriter yapısı |
| `Promo_musteri_kod_yapisi` | nvarchar |  | Müşteri kodu yapısı |
| `Promo_stok_promosyon_tipi` | tinyint |  | Stok promosyonunun tipi |
| `Promo_belge_promosyon_tipi` | tinyint |  | Belge promosyonunun tipi |
| `Promo_zaman_promosyon_tipi` | tinyint |  | Zaman promosyonunun tipi |
| `Promo_capraz_promosyon_tipi` | tinyint |  | Çapraz promosyonun tipi |
| `Promo_D1` | float |  | 1. promosyon değeri |
| `Promo_D2` | float |  | 2. promosyon değeri |
| `Promo_D3` | float |  | 3. promosyon değeri |
| `Promo_D4` | float |  | 4. promosyon değeri |
| `Promo_hediye_kodu` | nvarchar |  | Hediye kodu |
| `Promo_baslangic_gunu` | datetime |  | Başlangıç günü |
| `Promo_bitis_gunu` | datetime |  | Bitiş günü |
| `Promo_uygulama_gunleri1` | bit |  | Haftanın 1. günü uygulanıyorsa 1 |
| `Promo_uygulama_gunleri2` | bit |  | Haftanın 2. günü uygulanıyorsa 1 |
| `Promo_uygulama_gunleri3` | bit |  | Haftanın 3. günü uygulanıyorsa 1 |
| `Promo_uygulama_gunleri4` | bit |  | Haftanın 4. günü uygulanıyorsa 1 |
| `Promo_uygulama_gunleri5` | bit |  | Haftanın 5. günü uygulanıyorsa 1 |
| `Promo_uygulama_gunleri6` | bit |  | Haftanın 6. günü uygulanıyorsa 1 |
| `Promo_uygulama_gunleri7` | bit |  | Haftanın 7. günü uygulanıyorsa 1 |
| `Promo_gun_ici_baslangic_saati` | datetime |  | Gün içinde başlangıç saati |
| `Promo_kasaya_gidecek_mesaj` | nvarchar |  | Kasada gösterilecek mesaj |

## SIPARIS_ESLEME

Siparişlerin birbirine ve başka kayıtlara eşlenmesi

**Birincil anahtar:** `se_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `se_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `se_Talep_TabloId` | tinyint |  | Talep eden evrakın tablo numarası |
| `se_Talep_uid` | uniqueidentifier |  | Talep eden satırın anahtarı |
| `se_Temin_TabloId` | tinyint |  | Karşılayan evrakın tablo numarası |
| `se_Temin_uid` | uniqueidentifier |  | Karşılayan satırın anahtarı |
| `se_eslesen_miktar` | float |  | Eşleşen miktar |
| `se_aciklama` | nvarchar |  | Açıklama |
| `se_teslim_miktar` | float |  | Teslim edilen miktar |
| `se_kayit_tipi` | tinyint |  | Kayıt tipi |

## SIPARISLER_OZET

Siparişlerin döneme göre özet toplamları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `so_firmano` | int |  | Firma numarası |
| `so_subeno` | int |  | Şube numarası |
| `so_Tipi` | tinyint |  | Tip |
| `so_Kodu` | nvarchar |  | Kod |
| `so_SrmMerkezi` | nvarchar |  | Sorumluluk merkezi kodu |
| `so_ProjeKodu` | nvarchar |  | Proje kodu |
| `so_Depo` | int |  | Depo numarası |
| `so_MaliYil` | int |  | Mali yıl |
| `so_Donem` | tinyint |  | Dönem |
| `so_HareketCins` | tinyint |  | Hareketin cinsi |
| `so_TalepMiktar` | float |  | Talep edilen miktar |
| `so_TalepKarsilanan` | float |  | Karşılanan talep miktarı |
| `so_TalepKapanan` | float |  | Kapatılan talep miktarı |
| `so_TeminMiktar` | float |  | Temin edilecek miktar |
| `so_TeminKarsilanan` | float |  | Karşılanan temin miktarı |
| `so_TeminKapanan` | float |  | Kapatılan temin miktarı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `so_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = so_firmano` |
| `so_SrmMerkezi` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | `som_kod = so_SrmMerkezi` |
| `so_ProjeKodu` | [`PROJELER`](08-muhasebe.md#projeler) | `pro_kodu = so_ProjeKodu` |
| `so_Depo` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | `dep_no = so_Depo` |

## TEKLIF_TANIMLARI

Teklif başlığına ait tanımlar

**Birincil anahtar:** `teklif_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `teklif_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `teklif_kodu` | nvarchar |  | Kod |
| `teklif_ismi` | nvarchar |  | Ad |
| `teklif_aciklama` | nvarchar |  | Açıklama |
| `teklif_proje` | nvarchar |  | Proje |
| `teklif_srmmrk` | nvarchar |  | Sorumluluk merkezi kodu |
| `teklif_sorumlu` | nvarchar |  | Sorumlu |
| `teklif_baslangictarihi` | datetime |  | Başlangıç tarihi |
| `teklif_gecerliliksuresi` | datetime |  | Geçerlilik bitiş tarihi |
| `teklif_istenenteslimtarihi` | datetime |  | İstenen teslim tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `teklif_proje` | [`PROJELER`](08-muhasebe.md#projeler) | `pro_kodu = teklif_proje` |
| `teklif_srmmrk` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | `som_kod = teklif_srmmrk` |

## KAPAMA_NEDENLERI_TANIMLARI

Sipariş ve teklif kapatma nedenleri

**Birincil anahtar:** `Kpm_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Kpm_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `Kpm_kod` | nvarchar |  | Kod |
| `Kpm_ismi` | nvarchar |  | Ad |
| `Kpm_aciklama` | nvarchar |  | Açıklama |

## FIRMA_KREDI_KARTI_TANIMLARI

Firmanın kendi kredi kartları

**Birincil anahtar:** `fkk_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `fkk_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `fkk_firma_no` | int |  | Firma numarası |
| `fkk_kod` | nvarchar |  | Kod |
| `fkk_isim` | nvarchar |  | Ad |
| `fkk_kartno` | nvarchar |  | Kart numarası |
| `fkk_tip` | tinyint |  | Tip |
| `fkk_cins` | tinyint |  | Cins |
| `fkk_bagli_asil_kart_kodu` | nvarchar |  | Bağlı asıl kart kodu |
| `fkk_bagli_banka_kodu` | nvarchar |  | Bağlı banka kodu |
| `fkk_bagli_cari_pers_kodu` | nvarchar |  | Bağlı cari personel kodu |
| `fkk_sonkullanim_tarihi` | datetime |  | Son kullanım tarihi |
| `fkk_hesap_kesim_gunu` | smallint |  | Hesap kesim günü |
| `fkk_doviz_cinsi` | tinyint |  | Döviz cinsi |
| `fkk_harcama_limiti` | float |  | Harcama limiti |
| `fkk_nakit_limiti` | float |  | Nakit limiti |
| `fkk_donem_ici_muh_kod` | nvarchar |  | Dönem içi harcamaların muhasebe kodu |
| `fkk_gerceklesmis_donem_muh_kod` | nvarchar |  | Gerçekleşmiş dönem muhasebe kodu |
| `fkk_bagli_kredi_kart_kod` | nvarchar |  | Bağlı kredi kart kodu |
| `fkk_durumu` | tinyint |  | Durum |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `fkk_firma_no` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = fkk_firma_no` |
| `fkk_bagli_banka_kodu` | [`BANKALAR`](07-kasa-ve-banka.md#bankalar) | `ban_kod = fkk_bagli_banka_kodu` |
| `fkk_bagli_cari_pers_kodu` | [`CARI_PERSONEL_TANIMLARI`](01-cari-hesaplar.md#cari_personel_tanimlari) | `cari_per_kod = fkk_bagli_cari_pers_kodu` |

## BUTCELENEN_NAKIT_AKIS

Nakit akış bütçesi

**Birincil anahtar:** `bna_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `bna_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `bna_firmano` | int |  | Firma numarası |
| `bna_giris_cikis` | tinyint |  | Giriş mi çıkış mı olduğu |
| `bna_vade` | datetime |  | Vade |
| `bna_aciklama` | nvarchar |  | Açıklama |
| `bna_tutar` | float |  | Tutar |
| `bna_dovizcinsi` | tinyint |  | Döviz cinsi |
| `bna_tamamlandi` | bit |  | Tamamlandıysa 1 |
| `bna_proje` | nvarchar |  | Proje |
| `bna_srmmrk` | nvarchar |  | Sorumluluk merkezi kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `bna_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = bna_firmano` |
| `bna_proje` | [`PROJELER`](08-muhasebe.md#projeler) | `pro_kodu = bna_proje` |
| `bna_srmmrk` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | `som_kod = bna_srmmrk` |

## NAKIT_AKIS_TABLOSU

Nakit akış tablosu tanımı

**Birincil anahtar:** `Nakak_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Nakak_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `Nakak_naveritabani` | nvarchar |  | Veritabanı |
| `Nakak_nafirmano` | int |  | Firma numarası |
| `Nakak_navade` | int |  | Vade |
| `Nakak_natip` | tinyint |  | Satırın tipi |
| `Nakak_naref` | nvarchar |  | Referans |
| `Nakak_naaciklama` | nvarchar |  | Açıklama |
| `Nakak_natutar` | float |  | Tutar, ana döviz |
| `Nakak_naAltDovTutar` | float |  | Tutar, alternatif döviz |
| `Nakak_naOrjDovTutar` | float |  | Tutar, orijinal döviz |
| `Nakak_nacaricins` | tinyint |  | Cari cinsi |
| `Nakak_nakod` | nvarchar |  | Hesap kodu |
| `Nakak_naisim` | nvarchar |  | Hesap adı |
| `Nakak_naOrjDovCinsi` | tinyint |  | Orijinal döviz cinsi |
| `Nakak_proje` | nvarchar |  | Proje |
| `Nakak_srmmrk` | nvarchar |  | Sorumluluk merkezi kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Nakak_proje` | [`PROJELER`](08-muhasebe.md#projeler) | `pro_kodu = Nakak_proje` |
| `Nakak_srmmrk` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | `som_kod = Nakak_srmmrk` |

## YEREL_BANKA_KODLARI

Banka ve şube kodları

**Birincil anahtar:** `bankkod_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `bankkod_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `bankkod_kod` | nvarchar |  | Kod |
| `bankkod_subekodu` | nvarchar |  | Şube kodu |
| `bankkod_ilkodu` | nvarchar |  | İl kodu |
| `bankkod_bankadi` | nvarchar |  | Banka adı |
| `bankkod_subeadi` | nvarchar |  | Şube adı |

## HESAP_OZETI_ISLEM_KODLARI

Banka hesap özeti aktarımında kullanılan işlem kodları

**Birincil anahtar:** `ehoz_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ehoz_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `ehoz_bankahesapcinsi` | tinyint |  | Banka hesap cinsi |
| `ehoz_bankahesapkodu` | nvarchar |  | Banka hesap kodu |
| `ehoz_satirno` | int |  | Satır numarası |
| `ehoz_islemkodu` | nvarchar |  | İşlem kodu |
| `ehoz_islemaciklamasi` | nvarchar |  | İşlem açıklaması |
| `ehoz_karsihesapcinsi` | tinyint |  | Karşı hesap cinsi |
| `ehoz_karsihesapkodu` | nvarchar |  | Karşı hesap kodu |
| `ehoz_karsihesapgrupno` | tinyint |  | Karşı hesap grup numarası |
| `ehoz_evraktipi` | tinyint |  | Evrak tipi |
| `ehoz_evrakseri` | nvarchar |  | Evrak serisi |
| `ehoz_faturacirocarikodu` | nvarchar |  | Faturanın cirosunun yazılacağı cari |
| `ehoz_srmmrk` | nvarchar |  | Sorumluluk merkezi kodu |
| `ehoz_proje` | nvarchar |  | Proje |
| `ehoz_satici_kodu` | nvarchar |  | Satıcı kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ehoz_faturacirocarikodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | `cari_kod = ehoz_faturacirocarikodu` |
| `ehoz_srmmrk` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | `som_kod = ehoz_srmmrk` |
| `ehoz_proje` | [`PROJELER`](08-muhasebe.md#projeler) | `pro_kodu = ehoz_proje` |
| `ehoz_satici_kodu` | [`CARI_PERSONEL_TANIMLARI`](01-cari-hesaplar.md#cari_personel_tanimlari) | `cari_per_kod = ehoz_satici_kodu` |

## MUHASEBE_FISLERI_OZET

Muhasebe fişlerinin döneme göre özet toplamları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `mfo_firmano` | int |  | Firma numarası |
| `mfo_subeno` | int |  | Şube numarası |
| `mfo_HesapKodu` | nvarchar |  | Hesap kodu |
| `mfo_FisTuru` | tinyint |  | Fiş türü |
| `mfo_ProjeKodu` | nvarchar |  | Proje kodu |
| `mfo_SrmMerkezi` | nvarchar |  | Sorumluluk merkezi kodu |
| `mfo_MaliYil` | int |  | Mali yıl |
| `mfo_Donem` | tinyint |  | Dönem |
| `mfo_Grp0_B_Meblag` | float |  | 0. grubun borç tutarı |
| `mfo_Grp1_B_Meblag` | float |  | 1. grubun borç tutarı |
| `mfo_Grp2_B_Meblag` | float |  | 2. grubun borç tutarı |
| `mfo_Grp3_B_Meblag` | float |  | 3. grubun borç tutarı |
| `mfo_Grp4_B_Meblag` | float |  | 4. grubun borç tutarı |
| `mfo_Grp5_B_Meblag` | float |  | 5. grubun borç tutarı |
| `mfo_Grp6_B_Meblag` | float |  | 6. grubun borç tutarı |
| `mfo_Grp0_A_Meblag` | float |  | 0. grubun alacak tutarı |
| `mfo_Grp1_A_Meblag` | float |  | 1. grubun alacak tutarı |
| `mfo_Grp2_A_Meblag` | float |  | 2. grubun alacak tutarı |
| `mfo_Grp3_A_Meblag` | float |  | 3. grubun alacak tutarı |
| `mfo_Grp4_A_Meblag` | float |  | 4. grubun alacak tutarı |
| `mfo_Grp5_A_Meblag` | float |  | 5. grubun alacak tutarı |
| `mfo_Grp6_A_Meblag` | float |  | 6. grubun alacak tutarı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `mfo_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = mfo_firmano` |
| `mfo_HesapKodu` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | `muh_hesap_kod = mfo_HesapKodu` |
| `mfo_ProjeKodu` | [`PROJELER`](08-muhasebe.md#projeler) | `pro_kodu = mfo_ProjeKodu` |
| `mfo_SrmMerkezi` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | `som_kod = mfo_SrmMerkezi` |

## MALI_TABLOLAR

Bilanço ve gelir tablosu gibi mali tabloların tanımları

**Birincil anahtar:** `mt_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `mt_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `mt_Tablo` | tinyint |  | Tablo numarası |
| `mt_Sirano` | int |  | Sıra numarası |
| `mt_DilAciklamasiT` | nvarchar |  | Türkçe açıklama |
| `mt_DilAciklamasiE` | nvarchar |  | İngilizce açıklama |
| `mt_DilAciklamasiG` | nvarchar |  | Almanca açıklama |
| `mt_Tipi` | int |  | Tip |
| `mt_HesapVeyaFormul` | nvarchar |  | Hesap kodu veya formül |
| `mt_Giris` | float |  | Dönem tutarı |
| `mt_EskiDonem` | float |  | Önceki dönem tutarı |
| `mt_Seviye` | int |  | Seviye |

## ENFLASYON_ENDEKSLERI

Enflasyon düzeltmesinde kullanılan endeksler

**Birincil anahtar:** `end_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `end_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `end_no` | tinyint |  | Numara |
| `end_yil` | smallint |  | Yıl |
| `end_ay` | smallint |  | Ay |
| `end_deger` | float |  | Değer |

## E_DEFTER_HAREKETLERI

e-defter gönderim kayıtları

**Birincil anahtar:** `edefter_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `edefter_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `edefter_firmano` | int |  | Firma numarası |
| `edefter_maliyil` | int |  | Mali yıl |
| `edefter_malidonem` | int |  | Mali dönem |
| `edefter_donemsirano` | int |  | Dönem sıra numarası |
| `edefter_maliyilsirano` | int |  | Mali yıl sıra numarası |
| `edefter_dosyalamaperiyodu` | tinyint |  | Dosyalama periyodu |
| `edefter_aktifgrup` | tinyint |  | Aktif grup |
| `edefter_aciklama` | nvarchar |  | Açıklama |
| `edefter_zamandamgasifl` | bit |  | Zaman damgası varsa 1 |
| `edefter_ilktarih` | datetime |  | İlk tarih |
| `edefter_sontarih` | datetime |  | Son tarih |
| `edefter_ilkyevmiye` | int |  | İlk yevmiye numarası |
| `edefter_sonyevmiye` | int |  | Son yevmiye numarası |
| `edefter_dosyaboyutu` | float |  | Dosya boyutu |
| `edefter_olusturuldu` | bit |  | Dosya oluşturulduysa 1 |
| `edefter_onayliberatalindi` | bit |  | Onaylı berat alındıysa 1 |
| `edefter_olusturulsun` | tinyint |  | Oluşturulacaksa 1 |
| `edefter_ilkmuteselsilno` | int |  | İlk müteselsil sıra numarası |
| `edefter_sonmuteselsilno` | int |  | Son müteselsil sıra numarası |
| `edefter_sube_adi` | nvarchar |  | Şube adı |
| `edefter_sube_no` | int |  | Şube numarası |
| `edefter_doviz_tipi` | tinyint |  | Döviz tipi |
| `edefter_gib_yev_durum_kod` | nvarchar |  | Yevmiyenin GİB durum kodu |
| `edefter_gib_yev_durum_aciklama` | nvarchar |  | Yevmiyenin GİB durum açıklaması |
| `edefter_gib_keb_durum_kod` | nvarchar |  | Kebirin GİB durum kodu |
| `edefter_gib_keb_durum_aciklama` | nvarchar |  | Kebirin GİB durum açıklaması |
| `edefter_borc_toplam` | float |  | Borç toplamı |
| `edefter_alacak_toplam` | float |  | Alacak toplamı |
| `edefter_yevmiye_hash` | nvarchar |  | Yevmiye özet değeri |
| `edefter_yevmiye_zip_hash` | nvarchar |  | Sıkıştırılmış yevmiyenin özet değeri |
| `edefter_yevmiye_berat_hash` | nvarchar |  | Yevmiye berat özet değeri |
| `edefter_kebir_hash` | nvarchar |  | Kebir özet değeri |
| `edefter_kebir_zip_hash` | nvarchar |  | Sıkıştırılmış kebirin özet değeri |
| `edefter_kebir_berat_hash` | nvarchar |  | Kebir berat özet değeri |
| `edefter_yevmiye_berat_uid` | uniqueidentifier |  | Yevmiye beratının anahtarı |
| `edefter_kebir_berat_uid` | uniqueidentifier |  | Kebir beratının anahtarı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `edefter_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = edefter_firmano` |

## ISLETME_HAREKETLERI

İşletme defteri kayıtları

**Birincil anahtar:** `dfis_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `dfis_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `dfis_firmano` | int |  | Firma numarası |
| `dfis_subeno` | int |  | Şube numarası |
| `dfis_maliyil` | int |  | Mali yıl |
| `dfis_tarih` | datetime |  | Tarih |
| `dfis_hesap_kod` | nvarchar |  | Hesap kodu |
| `dfis_aciklama1` | nvarchar |  | Açıklama |
| `dfis_meblag0` | float |  | 0. döviz grubundaki tutar |
| `dfis_meblag1` | float |  | 1. döviz grubundaki tutar |
| `dfis_meblag2` | float |  | 2. döviz grubundaki tutar |
| `dfis_meblag3` | float |  | 3. döviz grubundaki tutar |
| `dfis_meblag4` | float |  | 4. döviz grubundaki tutar |
| `dfis_meblag5` | float |  | 5. döviz grubundaki tutar |
| `dfis_meblag6` | float |  | 6. döviz grubundaki tutar |
| `dfis_fevraktarih` | datetime |  | Evrak tarihi |
| `dfis_ticari_tip` | tinyint |  | Ticari tip |
| `dfis_ticari_evraktip` | tinyint |  | Fişi oluşturan evrakın türü |
| `dfis_evrakno_seri` | nvarchar |  | Evrak serisi |
| `dfis_evrakno_sira` | int |  | Evrak sıra numarası |
| `dfis_evraktip` | tinyint |  | Evrak tipi |
| `dfis_vergiDairesiKodu` | nvarchar |  | Vergi dairesi kodu |
| `dfis_tcknVkn` | nvarchar |  | T.C. kimlik veya vergi numarası |
| `dfis_ad` | nvarchar |  | Ad |
| `dfis_soyad` | nvarchar |  | Soyad |
| `dfis_miktar` | float |  | Miktar |
| `dfis_birimKodu` | nvarchar |  | Birim kodu |
| `dfis_kismiTevkifatKodu` | nvarchar |  | Kısmi tevkifat kodu |
| `dfis_kismiTevkifatOrani` | float |  | Kısmi tevkifat oranı |
| `dfis_stopajKodu` | nvarchar |  | Stopaj kodu |
| `dfis_stopajOrani` | float |  | Stopaj oranı |
| `dfis_stopajTutari` | float |  | Stopaj tutarı |
| `dfis_giderBelgeTuruKodu` | nvarchar |  | Gider belge türü kodu |
| `dfis_alisTuruKodu` | nvarchar |  | Alış türü kodu |
| `dfis_giderKayitTuruKodu` | nvarchar |  | Gider kayıt türü kodu |
| `dfis_odemeTuruKodu` | nvarchar |  | Ödeme türü kodu |
| `dfis_gelirBelgeTuruKodu` | nvarchar |  | Gelir belge türü kodu |
| `dfis_satisTuruKodu` | nvarchar |  | Satış türü kodu |
| `dfis_gelirKayitTuruKodu` | nvarchar |  | Gelir kayıt türü kodu |
| `dfis_tamIstisnaKodu` | nvarchar |  | Tam istisna kodu |
| `dfis_belgeTutari` | float |  | Belge tutarı |
| `dfis_krediKartiTutari` | float |  | Kredi kartıyla ödenen tutar |
| `dfis_nihaiTuketici` | bit |  | Nihai tüketiciye satışsa 1 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `dfis_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = dfis_firmano` |
| `dfis_hesap_kod` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | `muh_hesap_kod = dfis_hesap_kod` |

## ISLETME_HESAP_PLANI

İşletme defteri hesap planı

**Birincil anahtar:** `dinm_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `dinm_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `dinm_hesap_kod` | nvarchar |  | Hesap kodu |
| `dinm_hesap_isim1` | nvarchar |  | 1. hesap adı |
| `dinm_hesap_isim2` | nvarchar |  | 2. hesap adı |
| `dinm_doviz_cinsi` | tinyint |  | Döviz cinsi |
| `dinm_kurfarki_fl` | bit |  | Kur farkı hesaplanacaksa 1 |
| `dinm_sorum_merk` | tinyint |  | Sorumluluk merkezi |
| `dinm_kilittarihi` | datetime |  | Kilit tarihi |
| `dinm_hes_dav_bicimi` | tinyint |  | Hesabın davranış biçimi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `dinm_hesap_kod` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | `muh_hesap_kod = dinm_hesap_kod` |

## VERGI_DAIRELERI

Vergi dairesi listesi

**Birincil anahtar:** `Vgd_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Vgd_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `Vgd_orj_kod` | nvarchar |  | Resmî kod |
| `Vgd_adi` | nvarchar |  | Ad |
| `Vgd_cadde` | nvarchar |  | Cadde |
| `Vgd_mahalle` | nvarchar |  | Mahalle |
| `Vgd_sokak` | nvarchar |  | Sokak |
| `Vgd_Semt` | nvarchar |  | Semt |
| `Vgd_Apt_No` | nvarchar |  | Apartman numarası |
| `Vgd_Daire_No` | nvarchar |  | Daire numarası |
| `Vgd_posta_Kodu` | nvarchar |  | Posta kodu |
| `Vgd_Ilce` | nvarchar |  | İlçe |
| `Vgd_Il` | nvarchar |  | İl |
| `Vgd_Ulke` | nvarchar |  | Ülke |
| `Vgd_Adres_kodu` | nvarchar |  | Adres kodu |
| `Vgd_TelUlkeKodu` | nvarchar |  | Telefon ülke kodu |
| `Vgd_TelBolgeKodu` | nvarchar |  | Telefon bölge kodu |
| `Vgd_TelNo1` | nvarchar |  | 1. telefon numarası |
| `Vgd_TelNo2` | nvarchar |  | 2. telefon numarası |
| `Vgd_FaxNo` | nvarchar |  | Faks numarası |
| `Vgd_ModemNo` | nvarchar |  | Modem numarası |
| `Vgd_Kodu` | nvarchar |  | Kod |

## VERGI_TAHAKKUKLARI

Vergi tahakkuk kayıtları

**Birincil anahtar:** `fh_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `fh_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `fh_firmano` | int |  | Firma numarası |
| `fh_tarih` | datetime |  | Tarih |
| `fh_islem` | smallint |  | Karşılaştırma işlemi |
| `fh_donem` | smallint |  | Dönem |
| `fh_tutar` | float |  | Tutar |
| `fh_tip` | tinyint |  | Tip |
| `fh_evrno_seri` | nvarchar |  | Evrak serisi |
| `fh_evrno_sira` | int |  | Evrak sıra numarası |
| `fh_sekli` | tinyint |  | Şekil |
| `fh_aciklama` | nvarchar |  | Açıklama |
| `fh_yeri` | nvarchar |  | Yer |
| `fh_matrah` | float |  | Matrah |
| `fh_mahsup` | float |  | Mahsup |
| `fh_SatirNo` | int |  | Satır numarası |
| `fh_Vade` | datetime |  | Vade |
| `fh_OdemeNo` | nvarchar |  | Ödeme numarası |
| `fh_TahakkukNo` | nvarchar |  | Tahakkuk numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `fh_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = fh_firmano` |

## ISEMRI_STOK_TUKETIMLERI

İş emrinde tüketilen stoklar

**Birincil anahtar:** `tkt_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `tkt_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `tkt_isemri` | nvarchar |  | İş emri kodu |
| `tkt_satirno` | int |  | Satır numarası |
| `tkt_stokkodu` | nvarchar |  | Stok kodu |
| `tkt_fasoncukodu` | nvarchar |  | Fasoncu kodu |
| `tkt_IsmerkeziKodu` | nvarchar |  | İş merkezi kodu |
| `tkt_miktari` | float |  | Miktar |
| `tkt_DegerAna` | float |  | Değer, ana döviz |
| `tkt_DegerAlt` | float |  | Değer, alternatif döviz |
| `tkt_DegerOrj` | float |  | Değer, orijinal döviz |
| `tkt_UretimStokKodu` | nvarchar |  | Üretim stok kodu |
| `tkt_UretimMiktari` | float |  | Üretim miktarı |
| `tkt_birimpntr` | tinyint |  | Birim sırası |
| `tkt_Uretimbirimpntr` | tinyint |  | Üretim biriminin sırası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `tkt_isemri` | [`ISEMIRLERI`](09-uretim.md#isemirleri) | `is_Kod = tkt_isemri` |
| `tkt_stokkodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | `sto_kod = tkt_stokkodu` |
| `tkt_fasoncukodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | `cari_kod = tkt_fasoncukodu` |
| `tkt_IsmerkeziKodu` | [`IS_MERKEZLERI`](09-uretim.md#is_merkezleri) | `IsM_Kodu = tkt_IsmerkeziKodu` |
| `tkt_UretimStokKodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | `sto_kod = tkt_UretimStokKodu` |

## ISEMRI_MUHASEBE_GRUPLARI

İş emri muhasebe grupları

**Birincil anahtar:** `ismuh_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ismuh_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `ismuh_kod` | nvarchar |  | Kod |
| `ismuh_ismi` | nvarchar |  | Ad |
| `ismuh_muh_kod` | nvarchar |  | Muhasebe hesap kodu |
| `ismuh_StokBirikMuhKod` | nvarchar |  | Stok birikmiş muhasebe kodu |
| `ismuh_HizmetBirikMuhKod` | nvarchar |  | Hizmet birikmiş muhasebe kodu |
| `ismuh_StokYansitMuhKod` | nvarchar |  | Stok yansıtma muhasebe kodu |
| `ismuh_HizmetYansitMuhKo` | nvarchar |  | Hizmet yansıtma muhasebe kodu |
| `ismuh_yarimamulbirikimmuhko` | nvarchar |  | Yarı mamul birikim muhasebe kodu |
| `ismuh_yarimamulyansitmamuhko` | nvarchar |  | Yarı mamul yansıtma muhasebe kodu |
| `ismuh_MakineMalYanMuhKo` | nvarchar |  | Makine maliyeti yansıtma muhasebe kodu |
| `ismuh_ElemanMalYanMuhKo` | nvarchar |  | İşçilik maliyeti yansıtma muhasebe kodu |
| `ismuh_YariMamulMuhKod` | nvarchar |  | Yarı mamul muhasebe kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ismuh_muh_kod` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | `muh_hesap_kod = ismuh_muh_kod` |

## ISMERKEZI_GRUPLARI

İş merkezi grupları

**Birincil anahtar:** `imgr_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `imgr_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `imgr_kod` | nvarchar |  | Kod |
| `imgr_isim` | nvarchar |  | Ad |

## URUN_ROTA_DETAYLARI

Ürün rotasının ayrıntı satırları

**Birincil anahtar:** `urd_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `urd_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `urd_BagliRota_uid` | uniqueidentifier |  | Bağlı rotanın anahtarı |
| `urd_DetaySatirNo` | int |  | Detay satır numarası |
| `urd_KriterDegeri1` | tinyint |  | 1. kriter değeri |
| `urd_KriterDegeri2` | tinyint |  | 2. kriter değeri |
| `urd_KriterDegeri3` | tinyint |  | 3. kriter değeri |
| `urd_MaxDeger1` | float |  | 1. azami değer |
| `urd_MaxDeger2` | float |  | 2. azami değer |
| `urd_MaxDeger3` | float |  | 3. azami değer |
| `urd_MinDeger1` | float |  | 1. asgari değer |
| `urd_MinDeger2` | float |  | 2. asgari değer |
| `urd_MinDeger3` | float |  | 3. asgari değer |
| `urd_ismerkezi_tipi` | tinyint |  | İş merkezi tipi |
| `urd_IsmerkeziveyaGrupKod` | nvarchar |  | İş merkezi veya iş merkezi grubu kodu |
| `urd_SabitHazirlikSuresi` | int |  | Sabit hazırlık süresi |
| `urd_DegiskenOperasyonSuresi` | int |  | Birim başına değişken süre |
| `urd_UretimMiktari` | float |  | Üretim miktarı |
| `urd_SabitOperasyonSuresi` | int |  | Sabit operasyon süresi |
| `urd_CikisPartiMiktari` | float |  | Çıkış parti miktarı |
| `urd_HazirlikElemanIhtiyaci` | float |  | Hazırlıkta gereken eleman sayısı |
| `urd_OperasyonElemanIhtiyaci` | float |  | Operasyonda gereken eleman sayısı |
| `urd_Aciklama` | nvarchar |  | Açıklama |
| `urd_CalisanSayisi` | smallint |  | Çalışan sayısı |
| `urd_KalipKodu` | nvarchar |  | Kalıp kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `urd_BagliRota_uid` | [`URUN_ROTALARI`](09-uretim.md#urun_rotalari) | `URt_Guid = urd_BagliRota_uid` |
| `urd_KalipKodu` | [`KALIP_APARAT_TANIMLARI`](#kalip_aparat_tanimlari) | `klp_kodu = urd_KalipKodu` |

## URUN_RECETE_REVIZYONLARI

Ürün reçetesinin revizyonları

**Birincil anahtar:** `urr_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `urr_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `urr_anatipi` | tinyint |  | Ana tipi |
| `urr_anakod` | nvarchar |  | Ana ürün kodu |
| `urr_tanimkod` | nvarchar |  | Tanım kodu |
| `urr_cinsi` | tinyint |  | Cins |
| `urr_recete_degisti` | bit |  | Reçete değiştiyse 1 |
| `urr_rota_degisti` | bit |  | Rota değiştiyse 1 |
| `urr_recete_revizyon_no` | int |  | Reçete revizyon numarası |
| `urr_rota_revizyon_no` | int |  | Rota revizyon numarası |
| `urr_revizyon_tarihi` | datetime |  | Revizyon tarihi |
| `urr_revizyon_aciklama` | nvarchar |  | Revizyon açıklaması |
| `urr_rec_anakod` | nvarchar |  | Reçetenin ana ürün kodu |
| `urr_rec_tanimkod` | nvarchar |  | Reçete tanım kodu |
| `urr_rec_anabirim` | tinyint |  | Reçetenin ana birimi |
| `urr_rec_tuketim_kod` | nvarchar |  | Reçetede tüketilen stokun kodu |
| `urr_rec_tuketim_miktar` | float |  | Reçetede tüketilen miktar |
| `urr_rec_tuketim_birim` | tinyint |  | Reçetede tüketim birimi |
| `urr_rec_satirno` | int |  | Reçete satır numarası |
| `urr_rec_depono` | int |  | Reçetedeki depo numarası |
| `urr_rec_fireyuzde` | float |  | Reçetedeki fire yüzdesi |
| `urr_URt_RotaUrunKodu` | nvarchar |  | Rotanın ürün kodu |
| `urr_URt_SatirNo` | int |  | Rota satır numarası |
| `urr_URt_OpKod` | nvarchar |  | Rotadaki operasyon kodu |
| `urr_URt_ismerkeziveyaGrupKod` | nvarchar |  | Rotadaki iş merkezi veya grup kodu |
| `urr_URt_UretimMiktari` | float |  | Rotadaki üretim miktarı |
| `urr_URt_KalipKodu` | nvarchar |  | Rotadaki kalıp kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `urr_rec_anakod` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | `sto_kod = urr_rec_anakod` |
| `urr_rec_tuketim_kod` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | `sto_kod = urr_rec_tuketim_kod` |
| `urr_URt_OpKod` | [`URETIM_OPERASYONLARI`](09-uretim.md#uretim_operasyonlari) | `Op_Kodu = urr_URt_OpKod` |

## URETIM_TALEPLERI

Üretim talepleri

**Birincil anahtar:** `utl_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `utl_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `utl_firmano` | int |  | Firma numarası |
| `utl_subeno` | int |  | Şube numarası |
| `utl_tarihi` | datetime |  | Tarih |
| `utl_teslim_tarihi` | datetime |  | İstenen teslim tarihi |
| `utl_evrak_seri` | nvarchar |  | Evrak serisi |
| `utl_evrak_sira` | int |  | Evrak sıra numarası |
| `utl_satir_no` | int |  | Satır numarası |
| `utl_belge_no` | nvarchar |  | Belge numarası |
| `utl_belge_tarihi` | datetime |  | Belge tarihi |
| `utl_Sor_Merk` | nvarchar |  | Sorumluluk merkezi kodu |
| `utl_Stok_kodu` | nvarchar |  | Stok kodu |
| `utl_Satici_Kodu` | nvarchar |  | Satıcı kodu |
| `utl_miktari` | float |  | Miktar |
| `utl_planlanan_miktar` | float |  | Planlanan miktar |
| `utl_aciklama` | nvarchar |  | Açıklama |
| `utl_depo_no` | int |  | Depo numarası |
| `utl_kapat_fl` | bit |  | Kapatıldıysa 1 |
| `utl_projekodu` | nvarchar |  | Proje kodu |
| `utl_parti_kodu` | nvarchar |  | Parti kodu |
| `utl_lot_no` | int |  | Lot numarası |
| `utl_sip_uid` | uniqueidentifier |  | Bağlı sipariş satırının anahtarı |
| `utl_kapatmanedenkod` | nvarchar |  | Kapatma nedeninin kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `utl_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = utl_firmano` |
| `utl_Sor_Merk` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | `som_kod = utl_Sor_Merk` |
| `utl_Stok_kodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | `sto_kod = utl_Stok_kodu` |
| `utl_Satici_Kodu` | [`CARI_PERSONEL_TANIMLARI`](01-cari-hesaplar.md#cari_personel_tanimlari) | `cari_per_kod = utl_Satici_Kodu` |
| `utl_depo_no` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | `dep_no = utl_depo_no` |
| `utl_projekodu` | [`PROJELER`](08-muhasebe.md#projeler) | `pro_kodu = utl_projekodu` |
| `utl_parti_kodu` | [`PARTILOT`](03-stok-kartlari.md#partilot) | `pl_partikodu = utl_parti_kodu` |
| `utl_sip_uid` | [`SIPARISLER`](06-siparis-ve-teklif.md#siparisler) | `sip_Guid = utl_sip_uid` |
| `utl_kapatmanedenkod` | [`KAPAMA_NEDENLERI_TANIMLARI`](#kapama_nedenleri_tanimlari) | `Kpm_kod = utl_kapatmanedenkod` |

## URETIM_HATALARI

Üretim hatası tanımları

**Birincil anahtar:** `uh_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `uh_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `uh_kod` | nvarchar |  | Kod |
| `uh_aciklama` | nvarchar |  | Açıklama |

## URETIM_OPERASYON_HATALARI

Operasyonlarda oluşan hatalar

**Birincil anahtar:** `oph_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `oph_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `oph_OpTamam_uid` | uniqueidentifier |  | Operasyon hareketinin anahtarı |
| `oph_HataKodlari` | nvarchar |  | Hata kodları |
| `oph_Personel` | nvarchar |  | Personel |
| `oph_Tarih` | datetime |  | Tarih |
| `oph_HataliMiktar` | float |  | Hatalı miktar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `oph_OpTamam_uid` | [`URETIM_OPERASYON_HAREKETLERI`](09-uretim.md#uretim_operasyon_hareketleri) | `OpT_Guid = oph_OpTamam_uid` |

## VARDIYALAR

Vardiya tanımları

**Birincil anahtar:** `vardiya_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `vardiya_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `vardiya_kodu` | nvarchar |  | Kod |
| `vardiya_ismi` | nvarchar |  | Ad |
| `vardiya_adedi` | tinyint |  | Adet |
| `vardiya_renk` | int |  | Renk |
| `vardiya_ekkazancno` | tinyint |  | Ek kazanç numarası |
| `vardiya_tolerans` | int |  | Tolerans |
| `vardiya_vbassaat1` | datetime |  | 1. vardiyanın başlangıç saati |
| `vardiya_vbassaat2` | datetime |  | 2. vardiyanın başlangıç saati |
| `vardiya_vbassaat3` | datetime |  | 3. vardiyanın başlangıç saati |
| `vardiya_vbassaat4` | datetime |  | 4. vardiyanın başlangıç saati |
| `vardiya_vbitsaat1` | datetime |  | 1. vardiyanın bitiş saati |
| `vardiya_vbitsaat2` | datetime |  | 2. vardiyanın bitiş saati |
| `vardiya_vbitsaat3` | datetime |  | 3. vardiyanın bitiş saati |
| `vardiya_vbitsaat4` | datetime |  | 4. vardiyanın bitiş saati |
| `vardiya_vmobassaat1_1` | datetime |  | 1. vardiyada 1. molanın başlangıcı |
| `vardiya_vmobassaat1_2` | datetime |  | 2. vardiyada 1. molanın başlangıcı |
| `vardiya_vmobassaat1_3` | datetime |  | 3. vardiyada 1. molanın başlangıcı |
| `vardiya_vmobassaat1_4` | datetime |  | 4. vardiyada 1. molanın başlangıcı |
| `vardiya_vmobitsaat1_1` | datetime |  | 1. vardiyada 1. molanın bitişi |
| `vardiya_vmobitsaat1_2` | datetime |  | 2. vardiyada 1. molanın bitişi |
| `vardiya_vmobitsaat1_3` | datetime |  | 3. vardiyada 1. molanın bitişi |
| `vardiya_vmobitsaat1_4` | datetime |  | 4. vardiyada 1. molanın bitişi |
| `vardiya_vmobassaat2_1` | datetime |  | 1. vardiyada 2. molanın başlangıcı |
| `vardiya_vmobassaat2_2` | datetime |  | 2. vardiyada 2. molanın başlangıcı |
| `vardiya_vmobassaat2_3` | datetime |  | 3. vardiyada 2. molanın başlangıcı |
| `vardiya_vmobassaat2_4` | datetime |  | 4. vardiyada 2. molanın başlangıcı |
| `vardiya_vmobitsaat2_1` | datetime |  | 1. vardiyada 2. molanın bitişi |
| `vardiya_vmobitsaat2_2` | datetime |  | 2. vardiyada 2. molanın bitişi |
| `vardiya_vmobitsaat2_3` | datetime |  | 3. vardiyada 2. molanın bitişi |
| `vardiya_vmobitsaat2_4` | datetime |  | 4. vardiyada 2. molanın bitişi |

## KALIP_APARAT_TANIMLARI

Kalıp ve aparat kartları

**Birincil anahtar:** `klp_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `klp_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `klp_kodu` | nvarchar |  | Kod |
| `klp_adi` | nvarchar |  | Ad |
| `klp_urunkodu` | nvarchar |  | Ürün kodu |
| `klp_uretim_miktari` | float |  | Üretim miktarı |
| `klp_aktif_fl` | bit |  | Aktifse 1 |
| `klp_calisma_takvimkodu` | nvarchar |  | Çalışma takvim kodu |
| `klp_kurulum_vardiya_nosu1` | bit |  | 1. vardiyada kurulum yapılabiliyorsa 1 |
| `klp_kurulum_vardiya_nosu2` | bit |  | 2. vardiyada kurulum yapılabiliyorsa 1 |
| `klp_kurulum_vardiya_nosu3` | bit |  | 3. vardiyada kurulum yapılabiliyorsa 1 |
| `klp_kurulum_vardiya_nosu4` | bit |  | 4. vardiyada kurulum yapılabiliyorsa 1 |
| `klp_kurulum_suresi` | int |  | Kurulum süresi |
| `klp_kurulum_yetkilisi` | nvarchar |  | Kurulum yetkilisi |
| `klp_bakim_yetkilisi` | nvarchar |  | Bakım yetkilisi |
| `klp_srmmrk_kodu` | nvarchar |  | Sorumluluk merkezi kodu |
| `klp_master_kalip_kodu` | nvarchar |  | Ana kalıp kodu |
| `klp_sabit_kiymet_kodu` | nvarchar |  | Sabit kıymet kodu |
| `klp_bakim_periyodu` | smallint |  | Bakım periyodu |
| `klp_son_bakim_tarihi` | datetime |  | Son bakım tarihi |
| `klp_renk` | int |  | Renk |
| `klp_yolluk_fire_katsayisi` | float |  | Yolluk fire katsayısı |
| `klp_goz_sayisi` | smallint |  | Göz sayısı |
| `klp_imalatci_kodu` | nvarchar |  | İmalatçı kodu |
| `klp_imal_tarihi` | datetime |  | İmal tarihi |
| `klp_en` | int |  | En |
| `klp_boy` | int |  | Boy |
| `klp_yukseklik` | int |  | Yükseklik |
| `klp_agirlik` | float |  | Ağırlık |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `klp_urunkodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | `sto_kod = klp_urunkodu` |
| `klp_calisma_takvimkodu` | [`TAKVIMLER`](#takvimler) | `takvim_kodu = klp_calisma_takvimkodu` |
| `klp_srmmrk_kodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | `som_kod = klp_srmmrk_kodu` |

## MAKINALAR

Makine kartları

**Birincil anahtar:** `mak_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `mak_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `mak_kod` | nvarchar |  | Kod |
| `mak_ozel_isim` | nvarchar |  | Özel ad |
| `mak_grup_kod` | nvarchar |  | Grup kodu |
| `mak_altar` | datetime |  | Alış tarihi |
| `mak_fiat` | float |  | Alış fiyatı |
| `mak_bakim` | float |  | Bakım |
| `mak_sonbakim_tarih` | datetime |  | Son bakım tarihi |
| `mak_bakim_sure` | smallint |  | Bakım süresi |
| `mak_ariza` | bit |  | Arıza |
| `mak_mesgul_sure` | float |  | Meşgul süresi |
| `mak_topcal_sure` | float |  | Toplam çalışma süresi |
| `mak_servis_kod` | nvarchar |  | Servis kodu |
| `mak_atik_kod` | nvarchar |  | Atıl kıymet kodu |
| `mak_masraf` | float |  | Masraf |
| `mak_bek_sure` | float |  | Bekleme süresi |
| `mak_aciklama` | nvarchar |  | Açıklama |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `mak_grup_kod` | [`MAKINA_GRUPLARI`](18-uretim-bakim-ve-servis-ek.md#makina_gruplari) | `makg_kodu = mak_grup_kod` |

## MAKINA_HAREKETLERI

Makine bakım ve arıza hareketleri

**Birincil anahtar:** `mkh_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `mkh_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `mkh_Evrno_seri` | nvarchar |  | Evrak serisi |
| `mkh_Evrno_Sira` | int |  | Evrak sıra numarası |
| `mkh_Satir_no` | int |  | Satır numarası |
| `mkh_mak_kodu` | nvarchar |  | Makine kodu |
| `mkh_Mak_srn_kodu` | nvarchar |  | Makine sorun kodu |
| `mkh_Durma_zaman` | datetime |  | Durma zamanı |
| `mkh_Kalkma_zaman` | datetime |  | Yeniden çalışma zamanı |
| `mkh_Aciklama` | nvarchar |  | Açıklama |
| `mkh_Yetkiliop` | nvarchar |  | Yetkili operatör |
| `mkh_Bakimelm` | nvarchar |  | Bakımı yapan eleman |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `mkh_mak_kodu` | [`MAKINALAR`](#makinalar) | `mak_kod = mkh_mak_kodu` |
| `mkh_Mak_srn_kodu` | [`MAKINA_SORUNLARI`](18-uretim-bakim-ve-servis-ek.md#makina_sorunlari) | `mks_kod = mkh_Mak_srn_kodu` |

## HIZMET_MASRAF_TIPLERI

Hizmet ve masraf tipi tanımları

**Birincil anahtar:** `hmtip_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `hmtip_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `hmtip_kod` | nvarchar |  | Kod |
| `hmtip_ismi` | nvarchar |  | Ad |

## HIZMET_MASRAF_GRUPLARI

Hizmet ve masraf grupları

**Birincil anahtar:** `hmgrp_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `hmgrp_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `hmgrp_kod` | nvarchar |  | Kod |
| `hmgrp_ismi` | nvarchar |  | Ad |

## HIZMET_SATIS_SOZLESMELERI

Hizmet satış sözleşmeleri

**Birincil anahtar:** `HSS_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `HSS_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `HSS_firmano` | int |  | Firma numarası |
| `HSS_subeno` | int |  | Şube numarası |
| `HSS_evraktarihi` | datetime |  | Evrak tarihi |
| `HSS_evrakseri` | nvarchar |  | Evrak serisi |
| `HSS_evraksira` | int |  | Evrak sıra numarası |
| `HSS_evraksatir` | int |  | Satır numarası |
| `HSS_carikodu` | nvarchar |  | Cari kodu |
| `HSS_carisrmmrk` | nvarchar |  | Cari sorumluluk merkezi |
| `HSS_tarihi` | datetime |  | Tarih |
| `HSS_hizmetkodu` | nvarchar |  | Hizmet kodu |
| `HSS_aciklama` | nvarchar |  | Açıklama |
| `HSS_fiyati` | float |  | Fiyat |
| `HSS_opno` | int |  | Ödeme planı numarası |
| `HSS_kesfatseri` | nvarchar |  | Kesilen fatura serisi |
| `HSS_kesfatsira` | int |  | Kesilen fatura sırası |
| `HSS_srmmrkkodu` | nvarchar |  | Sorumluluk merkezi kodu |
| `HSS_projekodu` | nvarchar |  | Proje kodu |
| `HSS_miktari` | float |  | Miktar |
| `HSS_OnaylayanKulNo` | smallint |  | Onaylayan kullanıcının numarası |
| `HSS_cagrilabilir_fl` | bit |  | Başka evraktan çağrılabiliyorsa 1 |
| `HSS_carisozlesmekodu` | nvarchar |  | Cari sözleşme kodu |
| `HSS_grupno` | tinyint |  | Grup numarası |
| `HSS_doviz_cins` | tinyint |  | Döviz cinsi |
| `HSS_doviz_kur` | float |  | Döviz kuru |
| `HSS_alt_doviz_kur` | float |  | Alternatif döviz kuru |
| `HSS_chasgir_uid` | uniqueidentifier |  | Hasılat hareketinin anahtarı |
| `HSS_BagliKiraKodu` | nvarchar |  | Bağlı kira kodu |
| `HSS_BagliKiraTipi` | tinyint |  | Bağlı kira tipi |
| `HSS_saticikodu` | nvarchar |  | Satıcının kodu |
| `HSS_belgeno` | nvarchar |  | Belge numarası |
| `HSS_belge_tarih` | datetime |  | Belge tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `HSS_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = HSS_firmano` |
| `HSS_carikodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | `cari_kod = HSS_carikodu` |
| `HSS_carisrmmrk` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | `som_kod = HSS_carisrmmrk` |
| `HSS_hizmetkodu` | [`HIZMET_HESAPLARI`](10-hizmet-masraf-demirbas.md#hizmet_hesaplari) | `hiz_kod = HSS_hizmetkodu` |
| `HSS_opno` | [`ODEME_PLANLARI`](02-cari-hareketler.md#odeme_planlari) | `odp_no = HSS_opno` |
| `HSS_srmmrkkodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | `som_kod = HSS_srmmrkkodu` |
| `HSS_projekodu` | [`PROJELER`](08-muhasebe.md#projeler) | `pro_kodu = HSS_projekodu` |
| `HSS_OnaylayanKulNo` | [`KULLANICILAR`](14-genel-tanimlar.md#kullanicilar) | `User_no = HSS_OnaylayanKulNo` |
| `HSS_carisozlesmekodu` | [`CARI_HESAP_SOZLESMELERI`](01-cari-hesaplar.md#cari_hesap_sozlesmeleri) | `csoz_sozlesmekodu = HSS_carisozlesmekodu` |
| `HSS_saticikodu` | [`CARI_PERSONEL_TANIMLARI`](01-cari-hesaplar.md#cari_personel_tanimlari) | `cari_per_kod = HSS_saticikodu` |

## DAGITIM_ANAHTARI_TANIMLARI

Gider dağıtım anahtarları

**Birincil anahtar:** `dan_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `dan_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `dan_kod` | nvarchar |  | Kod |
| `dan_gecerliliktarihi` | datetime |  | Geçerlilik tarihi |
| `dan_satirno` | int |  | Satır numarası |
| `dan_ismi` | nvarchar |  | Ad |
| `dan_tipi` | tinyint |  | Tip |
| `dan_hesap_kodu` | nvarchar |  | Hesap kodu |
| `dan_srmmrk_kodu` | nvarchar |  | Sorumluluk merkezi kodu |
| `dan_proje_kodu` | nvarchar |  | Proje kodu |
| `dan_puan` | float |  | Puan |
| `dan_puantipi` | tinyint |  | Puan tipi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `dan_hesap_kodu` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | `muh_hesap_kod = dan_hesap_kodu` |
| `dan_srmmrk_kodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | `som_kod = dan_srmmrk_kodu` |
| `dan_proje_kodu` | [`PROJELER`](08-muhasebe.md#projeler) | `pro_kodu = dan_proje_kodu` |

## ZIMMET_YERLERI

Demirbaş zimmet yerleri

**Birincil anahtar:** `zim_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `zim_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `zim_kod` | nvarchar |  | Kod |
| `zim_ismi` | nvarchar |  | Ad |

## E_FATURA_ISLEMLERI

e-fatura gönderim ve alım işlemlerinin kayıtları

**Birincil anahtar:** `efi_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `efi_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `efi_tip` | tinyint |  | Tip |
| `efi_evrakno_seri` | nvarchar |  | Evrak serisi |
| `efi_evrakno_sira` | int |  | Evrak sıra numarası |
| `efi_evrak_tipi` | tinyint |  | Evrak tipi |
| `efi_gib_seri_sira` | nvarchar |  | GİB evrak numarası |
| `efi_uuid` | nvarchar |  | Evrensel belge numarası (UUID) |
| `efi_onaylandi_fl` | bit |  | Onaylandıysa 1 |
| `efi_OnaylayanKulNo` | smallint |  | Onaylayan kullanıcının numarası |
| `efi_onaylama_tarihi` | datetime |  | Onaylama tarihi |
| `efi_islem_tipi` | tinyint |  | İşlem tipi |
| `efi_yazdirma_sayisi` | int |  | Yazdırma sayısı |
| `efi_fpgonderildi_fl` | bit |  | Entegratöre gönderildiyse 1 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `efi_OnaylayanKulNo` | [`KULLANICILAR`](14-genel-tanimlar.md#kullanicilar) | `User_no = efi_OnaylayanKulNo` |

## E_FATURA_TANIMLARI

e-fatura kullanımına ilişkin firma tanımları

**Birincil anahtar:** `efp_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `efp_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `efp_firmano` | int |  | Firma numarası |
| `efp_subeno` | int |  | Şube numarası |
| `efp_kullanici` | nvarchar |  | Kullanıcı |
| `efp_sifre` | nvarchar |  | Şifre; raporlara alınmamalıdır |
| `efp_entegrator_id` | tinyint |  | Entegratör kimlik numarası |
| `efp_fp_alias` | nvarchar |  | Entegratör hesabının etiketi |
| `efp_fp_sifre` | nvarchar |  | Entegratör hesabının şifresi; raporlara alınmamalıdır |
| `efp_portal_birim_kodu` | nvarchar |  | Portal birim kodu |
| `efp_baslangic_degeri` | int |  | Başlangıç değeri |
| `efp_aciklama_aktarilsin_fl` | bit |  | Açıklama aktarılacaksa 1 |
| `efp_kabul_irs_karsila_fl` | bit |  | Kabulde irsaliye karşılanacaksa 1 |
| `efp_kabul_sip_karsila_fl` | bit |  | Kabulde sipariş karşılanacaksa 1 |
| `efp_carievrak_kilitle_fl` | bit |  | Cari evrakı kilitlenecekse 1 |
| `efp_irsaliye_belgeno_gonder_fl` | bit |  | İrsaliye belge numarası gönderilecekse 1 |
| `efp_siparis_belgeno_gonder_fl` | bit |  | Sipariş belge numarası gönderilecekse 1 |
| `efp_satis_fat_stokbirlestir_fl` | bit |  | Satış faturasında aynı stoklar birleştirilecekse 1 |
| `efp_ana_dovizle_gonder_fl` | bit |  | Fatura ana dövizle gönderilecekse 1 |
| `efp_satis_fat_hizmetbirlestir_fl` | bit |  | Satış faturasında aynı hizmetler birleştirilecekse 1 |
| `efp_sevk_adresi_kullan_fl` | bit |  | Sevk adresi kullanılacaksa 1 |
| `efp_yetkili_eposta_kullan_fl` | bit |  | Yetkilinin e-postası kullanılacaksa 1 |
| `efp_VarsayilanIstisna_aciklama` | nvarchar |  | Varsayılan istisna açıklaması |
| `efp_KDVFarkitutari` | float |  | KDV farkı tutarı |
| `efp_EkMasraflarinKodu` | nvarchar |  | Ek masrafların hesap kodu |
| `efp_varsayilan_araci_kodu` | nvarchar |  | Varsayılan aracı kodu |
| `efp_SGK_cari_kodu` | nvarchar |  | SGK cari kodu |
| `efp_subeye_gore_filtrele` | bit |  | Şubeye göre süzülecekse 1 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `efp_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = efp_firmano` |
| `efp_SGK_cari_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | `cari_kod = efp_SGK_cari_kodu` |

## GTIP_TANIMLARI

Gümrük tarife istatistik pozisyonu tanımları

**Birincil anahtar:** `gtip_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `gtip_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `gtip_kodu` | nvarchar |  | Kod |
| `gtip_aciklama` | nvarchar |  | Açıklama |
| `gtip_birimi` | nvarchar |  | Birim |
| `gtip_birimi2` | nvarchar |  | İkinci birim |
| `gtip_detaytanim` | nvarchar |  | Detay tanımı |
| `gtip_detaytanim2` | nvarchar |  | İkinci detay tanımı |
| `gtip_vergi_haddi` | float |  | Vergi oranı |

## YATIRIM_TESVIKLERI

Yatırım teşvik belgeleri

**Birincil anahtar:** `YTTS_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `YTTS_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `YTTS_kodu` | nvarchar |  | Kod |
| `YTTS_ismi` | nvarchar |  | Ad |
| `YTTS_muhkodartikeli` | nvarchar |  | Muhasebe kodu artikeli |
| `YTTS_yurtici_muhartikeli` | nvarchar |  | Yurt içi alım muhasebe artikeli |
| `YTTS_yurtdisi_muhartikeli` | nvarchar |  | Yurt dışı alım muhasebe artikeli |
| `YTTS_tarihi` | datetime |  | Tarih |
| `YTTS_sayisi` | nvarchar |  | Sayı |
| `YTTS_fobdoviz` | tinyint |  | FOB döviz cinsi |

## DIIB_TANIMLARI

Dahilde işleme izin belgeleri

**Birincil anahtar:** `di_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `di_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `di_nosu` | nvarchar |  | Belge numarası |
| `di_tarih` | datetime |  | Tarih |
| `di_tipi` | tinyint |  | Tip |
| `di_bitis_tarihi` | datetime |  | Bitiş tarihi |

## SERVIS_HAREKETLERI

Teknik servis hareketleri

**Birincil anahtar:** `srvh_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `srvh_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `srvh_firmano` | int |  | Firma numarası |
| `srvh_subeno` | int |  | Şube numarası |
| `srvh_evrakno_seri` | nvarchar |  | Evrak serisi |
| `srvh_evrakno_sira` | int |  | Evrak sıra numarası |
| `srvh_belgeno` | nvarchar |  | Belge numarası |
| `srvh_belge_tarih` | datetime |  | Belge tarihi |
| `srvh_isemri_uid` | uniqueidentifier |  | İş emrinin anahtarı |
| `srvh_referans_no` | nvarchar |  | Referans numarası |
| `srvh_tarih` | datetime |  | Tarih |
| `srvh_yetkili_uid` | uniqueidentifier |  | Cari yetkilisinin anahtarı |
| `srvh_calisma_saati` | int |  | Çalışma saati |
| `srvh_yapilan_islemler1` | nvarchar |  | 1. yapılan işlem |
| `srvh_yapilan_islemler2` | nvarchar |  | 2. yapılan işlem |
| `srvh_yapilan_islemler3` | nvarchar |  | 3. yapılan işlem |
| `srvh_baslama_saati` | datetime |  | Başlama saati |
| `srvh_bitis_saati` | datetime |  | Bitiş saati |
| `srvh_arac_plaka` | nvarchar |  | Araç plakası |
| `srvh_toplam_yol` | float |  | Gidilen toplam yol |
| `srvh_satirno` | int |  | Satır numarası |
| `srvh_hareket_tipi` | tinyint |  | Hareket tipi |
| `srvh_stok_hizmet_kodu` | nvarchar |  | Stok veya hizmet kodu |
| `srvh_aciklama` | nvarchar |  | Açıklama |
| `srvh_miktari` | float |  | Miktar |
| `srvh_fatura_garanti_tipi` | tinyint |  | Fatura garanti tipi |
| `srvh_durumu` | tinyint |  | Durum |
| `srvh_depo_no` | int |  | Depo numarası |
| `srvh_sormerk` | nvarchar |  | Sorumluluk merkezi |
| `srvh_projekodu` | nvarchar |  | Proje kodu |
| `srvh_doviz_cinsi` | tinyint |  | Döviz cinsi |
| `srvh_sip_uid` | uniqueidentifier |  | Bağlı sipariş satırının anahtarı |
| `srvh_ariza_tespiti_yapan_ekip` | nvarchar |  | Arızayı tespit eden ekip |
| `srvh_ise_atanan_ekip` | nvarchar |  | İşe atanan ekip |
| `srvh_isi_yapan_ekip` | nvarchar |  | İşi yapan ekip |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `srvh_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = srvh_firmano` |
| `srvh_isemri_uid` | [`SERVIS_ISEMIRLERI`](#servis_isemirleri) | `sis_Guid = srvh_isemri_uid` |
| `srvh_yetkili_uid` | [`CARI_HESAP_YETKILILERI`](01-cari-hesaplar.md#cari_hesap_yetkilileri) | `mye_Guid = srvh_yetkili_uid` |
| `srvh_depo_no` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | `dep_no = srvh_depo_no` |
| `srvh_sormerk` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | `som_kod = srvh_sormerk` |
| `srvh_projekodu` | [`PROJELER`](08-muhasebe.md#projeler) | `pro_kodu = srvh_projekodu` |
| `srvh_sip_uid` | [`SIPARISLER`](06-siparis-ve-teklif.md#siparisler) | `sip_Guid = srvh_sip_uid` |

## SERVIS_ISEMIRLERI

Teknik servis iş emirleri

**Birincil anahtar:** `sis_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `sis_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `sis_kodu` | nvarchar |  | Kod |
| `sis_adi` | nvarchar |  | Ad |
| `sis_tarih` | datetime |  | Tarih |
| `sis_tuketici_kodu` | nvarchar |  | Tüketici kodu |
| `sis_cihaz_serino` | nvarchar |  | Cihaz seri numarası |
| `sis_stok_kodu` | nvarchar |  | Stok kodu |
| `sis_servis_tarihi` | datetime |  | Servis tarihi |
| `sis_servis_bitis_tarihi` | datetime |  | Servis bitiş tarihi |
| `sis_yetkili` | nvarchar |  | Yetkili |
| `sis_servis_yeri` | tinyint |  | Servis yeri |
| `sis_servis_turu` | tinyint |  | Servis türü |
| `sis_istek_gelis_sekli` | tinyint |  | İstek geliş şekli |
| `sis_isemri_kapanis_tarihi` | datetime |  | İş emri kapanış tarihi |
| `sis_ariza_tespiti_yapan_ekip` | nvarchar |  | Arızayı tespit eden ekip |
| `sis_ise_atanan_ekip` | nvarchar |  | İşe atanan ekip |
| `sis_isi_yapan_ekip` | nvarchar |  | İşi yapan ekip |
| `sis_isemri_durumu` | tinyint |  | İş emri durumu |
| `sis_bakim_kabul_evrak_seri` | nvarchar |  | Bakım kabul evrak serisi |
| `sis_bakim_kabul_evrak_sira` | int |  | Bakım kabul evrak sıra numarası |
| `sis_incelemede_tarihi` | datetime |  | İncelemeye alınma tarihi |
| `sis_onay_bekliyor_tarihi` | datetime |  | Onaya gönderilme tarihi |
| `sis_onaylandi_tarihi` | datetime |  | Onaylanma tarihi |
| `sis_servise_alindi_tarihi` | datetime |  | Servise alınma tarihi |
| `sis_tamamlandi_tarihi` | datetime |  | Tamamlanma tarihi |
| `sis_kapatildi_tarihi` | datetime |  | Kapatılma tarihi |
| `sis_iptal_edildi_tarihi` | datetime |  | İptal tarihi |
| `sis_isemri_iptal_nedeni` | nvarchar |  | İş emrinin iptal nedeni |
| `sis_aciklama1` | nvarchar |  | 1. açıklama |
| `sis_aciklama2` | nvarchar |  | 2. açıklama |
| `sis_aciklama3` | nvarchar |  | 3. açıklama |
| `sis_ariza_kodu1` | nvarchar |  | 1. arıza kodu |
| `sis_ariza_kodu2` | nvarchar |  | 2. arıza kodu |
| `sis_ariza_kodu3` | nvarchar |  | 3. arıza kodu |
| `sis_ariza_kodu4` | nvarchar |  | 4. arıza kodu |
| `sis_ariza_kodu5` | nvarchar |  | 5. arıza kodu |
| `sis_ariza_kodu6` | nvarchar |  | 6. arıza kodu |
| `sis_ariza_kodu7` | nvarchar |  | 7. arıza kodu |
| `sis_ariza_kodu8` | nvarchar |  | 8. arıza kodu |
| `sis_ariza_kodu9` | nvarchar |  | 9. arıza kodu |
| `sis_ariza_kodu10` | nvarchar |  | 10. arıza kodu |
| `sis_ktlp_uid` | uniqueidentifier |  | Kiralama talebinin anahtarı |
| `sis_adres_no` | int |  | Adres numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `sis_tuketici_kodu` | [`SON_KULLANICILAR`](12-dis-ticaret-ve-servis.md#son_kullanicilar) | `tuk_kodu = sis_tuketici_kodu` |
| `sis_stok_kodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | `sto_kod = sis_stok_kodu` |
| `sis_ktlp_uid` | [`KIRALAMA_TALEP_HAREKETLERI`](17-kira-avm-ve-istasyon.md#kiralama_talep_hareketleri) | `ktlp_Guid = sis_ktlp_uid` |

## ZIYARET_HAREKETLERI

Müşteri ziyaret kayıtları

**Birincil anahtar:** `zyrt_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `zyrt_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `zyrt_firmano` | int |  | Firma numarası |
| `zyrt_subeno` | int |  | Şube numarası |
| `zyrt_bas_zamani` | datetime |  | Başlangıç zamanı |
| `zyrt_bit_zamani` | datetime |  | Bitiş zamanı |
| `zyrt_CariKodu` | nvarchar |  | Cari kodu |
| `zyrt_PersonelKodu` | nvarchar |  | Personel kodu |
| `zyrt_tamamlandi_fl` | bit |  | Tamamlandıysa 1 |
| `zyrt_AdresNo` | smallint |  | Sevk adresinin sıra numarası |
| `zyrt_Yetkili_ismi` | nvarchar |  | Yetkili adı |
| `zyrt_Aciklama` | nvarchar |  | Açıklama |
| `zyrt_kodu` | nvarchar |  | Kod |
| `zyrt_Sor_MrkKodu` | nvarchar |  | Sorumluluk merkezi kodu |
| `zyrt_ProjeKodu` | nvarchar |  | Proje kodu |
| `zyrt_bkm_evrak_seri` | nvarchar |  | Bakım evrak serisi |
| `zyrt_bkm_evrak_sira` | int |  | Bakım evrak sıra numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `zyrt_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = zyrt_firmano` |
| `zyrt_CariKodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | `cari_kod = zyrt_CariKodu` |
| `zyrt_PersonelKodu` | [`PERSONELLER`](13-personel.md#personeller) | `per_kod = zyrt_PersonelKodu` |
| `zyrt_Sor_MrkKodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | `som_kod = zyrt_Sor_MrkKodu` |
| `zyrt_ProjeKodu` | [`PROJELER`](08-muhasebe.md#projeler) | `pro_kodu = zyrt_ProjeKodu` |

## KIRALAMA_SOZLESMELERI

Kiralama sözleşmeleri

**Birincil anahtar:** `ksoz_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ksoz_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `ksoz_kodu` | nvarchar |  | Kod |
| `ksoz_tarihi` | datetime |  | Tarih |
| `ksoz_carikodu` | nvarchar |  | Cari kodu |
| `ksoz_bastar` | datetime |  | Başlangıç tarihi |
| `ksoz_bittar` | datetime |  | Bitiş tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ksoz_carikodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | `cari_kod = ksoz_carikodu` |

## KARGO_GONDERILERI

Kargo gönderi kayıtları

**Birincil anahtar:** `kargo_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `kargo_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `kargo_sirkettipi` | tinyint |  | Şirket tipi |
| `kargo_gonderitarihi` | datetime |  | Gönderi tarihi |
| `kargo_alicikodu` | nvarchar |  | Alıcı kodu |
| `kargo_aliciadresno` | int |  | Alıcı adres numarası |
| `kargo_varisdepono` | int |  | Varış deposunun numarası |
| `kargo_evraktabloid` | int |  | Evrakın tablo numarası |
| `kargo_evraktipi` | tinyint |  | Evrak tipi |
| `kargo_evrakcinsi` | tinyint |  | Evrak cinsi |
| `kargo_evraknoseri` | nvarchar |  | Evrak serisi |
| `kargo_evraknosira` | int |  | Evrak sıra numarası |
| `kargo_evrakbelgeno` | nvarchar |  | Evrak belge numarası |
| `kargo_evrakuid` | uniqueidentifier |  | Evrakın anahtarı |
| `kargo_kargoadedi` | float |  | Kargo adedi |
| `kargo_evrakbedeli` | float |  | Evrak tutarı |
| `kargo_evrtahsilattipi` | tinyint |  | Evrak tahsilat tipi |
| `kargo_ozelalan` | nvarchar |  | Özel alan |
| `kargo_gonderiakibeti` | tinyint |  | Gönderinin akıbeti |
| `kargo_gonderitipi` | tinyint |  | Gönderi tipi |
| `kargo_mastergonderino` | uniqueidentifier |  | Ana gönderi numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `kargo_varisdepono` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | `dep_no = kargo_varisdepono` |

## KARGO_TANIMLARI

Kargo firması tanımları

**Birincil anahtar:** `krg_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `krg_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `krg_kodu` | nvarchar |  | Kod |
| `krg_adi` | nvarchar |  | Ad |
| `krg_tipi` | tinyint |  | Tip |
| `krg_yetkili` | nvarchar |  | Yetkili |
| `krg_tel` | nvarchar |  | Telefon |
| `krg_fax` | nvarchar |  | Faks |
| `krg_email` | nvarchar |  | E-posta |

## PERSONEL_GOREV_TANIMLARI

Personel görev tanımları

**Birincil anahtar:** `pgk_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `pgk_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `pgk_gorev_kodu` | nvarchar |  | Görev kodu |
| `pgk_gorev_adi` | nvarchar |  | Görev adı |

## PERSONEL_UNVAN_TANIMLARI

Personel ünvan tanımları

**Birincil anahtar:** `un_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `un_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `un_kod` | nvarchar |  | Kod |
| `un_aciklama` | nvarchar |  | Açıklama |

## PERSONEL_DEVAM_KONTROL

Personelin giriş ve çıkış kayıtları

**Birincil anahtar:** `pdk_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `pdk_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `pdk_kod` | nvarchar |  | Kod |
| `pdk_zaman` | datetime |  | Zaman |
| `pdk_tip` | tinyint |  | Tip |
| `pdk_takvimkodu` | nvarchar |  | Takvim kodu |
| `pdk_vardiyakodu` | nvarchar |  | Vardiya kodu |
| `pdk_vardiyano` | tinyint |  | Vardiya numarası |
| `pdk_projekodu` | nvarchar |  | Proje kodu |
| `pdk_sormerkodu` | nvarchar |  | Sorumluluk merkezi kodu |
| `pdk_nedenkodu` | nvarchar |  | Neden kodu |
| `pdk_ismerkezikodu` | nvarchar |  | İş merkezi kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `pdk_takvimkodu` | [`TAKVIMLER`](#takvimler) | `takvim_kodu = pdk_takvimkodu` |
| `pdk_vardiyakodu` | [`VARDIYALAR`](#vardiyalar) | `vardiya_kodu = pdk_vardiyakodu` |
| `pdk_projekodu` | [`PROJELER`](08-muhasebe.md#projeler) | `pro_kodu = pdk_projekodu` |
| `pdk_sormerkodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | `som_kod = pdk_sormerkodu` |
| `pdk_nedenkodu` | [`PERSONEL_DEVAM_KONTROL_NEDENLERI`](16-insan-kaynaklari-ve-egitim.md#personel_devam_kontrol_nedenleri) | `pdn_neden_kodu = pdk_nedenkodu` |
| `pdk_ismerkezikodu` | [`IS_MERKEZLERI`](09-uretim.md#is_merkezleri) | `IsM_Kodu = pdk_ismerkezikodu` |

## PERSONEL_ICRA_TANIMLARI

Personelin icra dosyaları

**Birincil anahtar:** `pit_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `pit_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `pit_perkodu` | nvarchar |  | Personel kodu |
| `pit_sirano` | int |  | Sıra numarası |
| `pit_durumu` | tinyint |  | Durum |
| `pit_tipi` | tinyint |  | Tip |
| `pit_aciklama` | nvarchar |  | Açıklama |
| `pit_tebligtarihi` | datetime |  | Tebliğ tarihi |
| `pit_icradairesi` | nvarchar |  | İcra dairesi kodu |
| `pit_carikodu` | nvarchar |  | Cari kodu |
| `pit_dosyano` | nvarchar |  | Dosya numarası |
| `pit_onceliksirasi` | int |  | Öncelik sırası |
| `pit_kesintisekli` | tinyint |  | Kesinti şekli |
| `pit_kesintiay` | smallint |  | Kesinti ayı |
| `pit_kesintiyil` | int |  | Kesinti yılı |
| `pit_toplamborctutari` | float |  | Toplam borç tutarı |
| `pit_pesinodenentutar` | float |  | Peşin ödenen tutar |
| `pit_ucrettenkesintiorani` | float |  | Ücretten kesinti oranı |
| `pit_ekkazanctankesintiorani` | float |  | Ek kazançtan kesinti oranı |
| `pit_tazminatkesintiorani` | float |  | Tazminat kesinti oranı |
| `pit_aylikkesintitutari` | float |  | Aylık kesinti tutarı |
| `pit_IBAN` | nvarchar |  | IBAN |
| `pit_banka_tcmb_kod` | nvarchar |  | Banka kodu |
| `pit_banka_tcmb_subekod` | nvarchar |  | Banka şube kodu |
| `pit_banka_hesapno` | nvarchar |  | Banka hesap numarası |
| `pit_taahhutlu_fl` | bit |  | Taahhütlüyse 1 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `pit_perkodu` | [`PERSONELLER`](13-personel.md#personeller) | `per_kod = pit_perkodu` |
| `pit_icradairesi` | [`ICRA_DAIRELERI`](19-muhasebe-vergi-ve-ufrs-ek.md#icra_daireleri) | `id_kodu = pit_icradairesi` |
| `pit_carikodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | `cari_kod = pit_carikodu` |

## PERSONEL_AVANS_TALEPLERI

Personel avans talepleri

**Birincil anahtar:** `pat_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `pat_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `pat_personelkod` | nvarchar |  | Personel kodu |
| `pat_maliyil` | int |  | Mali yıl |
| `pat_satir_no` | int |  | Satır numarası |
| `pat_avansayi` | tinyint |  | Avans ayı |
| `pat_avanstutari` | float |  | Avans tutarı |
| `pat_aciklamasi` | nvarchar |  | Açıklama |
| `pat_durum` | tinyint |  | Durum |
| `pat_carihar_evraktip` | tinyint |  | Cari hareket evrak tipi |
| `pat_carihar_evrakseri` | nvarchar |  | Cari hesap hareket evrak serisi |
| `pat_carihar_evraksira` | int |  | Cari hesap hareket evrak sıra numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `pat_personelkod` | [`PERSONELLER`](13-personel.md#personeller) | `per_kod = pat_personelkod` |

## PERSONEL_AILE_TANIMLARI

Personelin aile bireyleri

**Birincil anahtar:** `PA_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PA_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `PA_PerKodu` | nvarchar |  | Personel kodu |
| `PA_Yakinlik` | tinyint |  | Yakınlık |
| `PA_CocukSiraNo` | smallint |  | Çocuk sıra numarası |
| `PA_Ad` | nvarchar |  | Ad |
| `PA_Soyad` | nvarchar |  | Soyad |
| `PA_IlkSoyad` | nvarchar |  | Önceki soyadı |
| `PA_TcKimlik` | nvarchar |  | T.C. kimlik numarası; kişisel veridir |
| `PA_Cinsiyet` | tinyint |  | Cinsiyet |
| `PA_DogumTar` | datetime |  | Doğum tarihi |
| `PA_DogumYer` | nvarchar |  | Doğum yeri |
| `PA_Ucretli` | tinyint |  | Ücretli çalışıyorsa 1 |
| `PA_Tahsili` | tinyint |  | Öğrenim durumu |
| `PA_Sakatlik` | tinyint |  | Engellilik durumu |
| `PA_Cadde` | nvarchar |  | Cadde |
| `PA_Mahalle` | nvarchar |  | Mahalle |
| `PA_Sokak` | nvarchar |  | Sokak |
| `PA_Semt` | nvarchar |  | Semt |
| `PA_Apt_No` | nvarchar |  | Apartman numarası |
| `PA_Daire_No` | nvarchar |  | Daire numarası |
| `PA_Posta_Kodu` | nvarchar |  | Posta kodu |
| `PA_Ilce` | nvarchar |  | İlçe |
| `PA_Il` | nvarchar |  | İl |
| `PA_Ulke` | nvarchar |  | Ülke |
| `PA_Adres_kodu` | nvarchar |  | Adres kodu |
| `PA_TelUlkeKodu` | nvarchar |  | Telefon ülke kodu |
| `PA_TelBolgeKodu` | nvarchar |  | Telefon bölge kodu |
| `PA_TelNo1` | nvarchar |  | Birinci telefon numarası |
| `PA_EvlilikTarihi` | datetime |  | Evlilik tarihi |
| `PA_agine_tabii` | tinyint |  | Asgari geçim indirimine tabi mi |
| `PA_OgrenimeDevamEdiyor` | bit |  | Öğrenime devam ediyorsa 1 |
| `PA_banka_hesapno` | nvarchar |  | Banka hesap numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `PA_PerKodu` | [`PERSONELLER`](13-personel.md#personeller) | `per_kod = PA_PerKodu` |

## GENEL_PARAMETRELER

Genel program ayarları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Param_id` | smallint |  | Kayıt numarası |
| `Param_item` | smallint |  | Parametre sıra numarası |
| `Param_size` | int |  | Veri boyutu |
| `Param_buf` | image |  | Parametrelerin ikili verisi |

## KULLANICI_GRUPLARI

Kullanıcı grupları

**Birincil anahtar:** `kg_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `kg_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `kg_no` | int |  | Numara |
| `kg_adi` | nvarchar |  | Ad |
| `kg_aciklama` | nvarchar |  | Açıklama |

## KULLANICI_ONAY_TANIMLARI

Kullanıcıların onay yetkileri

**Birincil anahtar:** `ko_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ko_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `ko_kullanici_no` | int |  | Kullanıcı numarası |
| `ko_firma_no` | int |  | Firma numarası |
| `ko_evrak_tip` | tinyint |  | Evrak tipi |
| `ko_evrak_onaylayabilir` | bit |  | Evrak onaylayabilirse 1 |
| `ko_evrak_limiti` | float |  | Evrak limiti |
| `ko_evrak_yetki_tipi` | tinyint |  | Evrak yetki tipi |
| `ko_evrak_min_onay_sayisi` | tinyint |  | Gereken en az onay sayısı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ko_kullanici_no` | [`KULLANICILAR`](14-genel-tanimlar.md#kullanicilar) | `User_no = ko_kullanici_no` |
| `ko_firma_no` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = ko_firma_no` |

## PERIYODIK_EVRAKLAR

Belirli aralıklarla yinelenen evraklar

**Birincil anahtar:** `PE_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PE_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `PE_firmano` | int |  | Firma numarası |
| `PE_subeno` | int |  | Şube numarası |
| `PE_tip` | tinyint |  | Tip |
| `PE_evraktarihi` | datetime |  | Evrak tarihi |
| `PE_evrakseri` | nvarchar |  | Evrak serisi |
| `PE_evraksira` | int |  | Evrak sıra numarası |
| `PE_evraksatir` | int |  | Satır numarası |
| `PE_belgeno` | nvarchar |  | Belge numarası |
| `PE_belge_tarih` | datetime |  | Belge tarihi |
| `PE_carikodu` | nvarchar |  | Cari kodu |
| `PE_carisrmmrk` | nvarchar |  | Cari sorumluluk merkezi |
| `PE_adresno` | int |  | Sevk adresinin sıra numarası |
| `PE_sonrakifaturatarihi` | datetime |  | Sonraki fatura tarihi |
| `PE_periyot` | smallint |  | Periyot |
| `PE_periyottipi` | tinyint |  | Periyot tipi |
| `PE_adet` | int |  | Adet |
| `PE_genelaciklama` | nvarchar |  | Genel açıklama |
| `PE_harekettipi` | tinyint |  | Hareket tipi |
| `PE_hareketkodu` | nvarchar |  | Hareket kodu |
| `PE_satiraciklama` | nvarchar |  | Satır açıklaması |
| `PE_miktari` | float |  | Miktar |
| `PE_fiyati` | float |  | Fiyat |
| `PE_iskonto_1` | float |  | 1. iskonto tutarı |
| `PE_iskonto_2` | float |  | 2. iskonto tutarı |
| `PE_iskonto_3` | float |  | 3. iskonto tutarı |
| `PE_iskonto_4` | float |  | 4. iskonto tutarı |
| `PE_iskonto_5` | float |  | 5. iskonto tutarı |
| `PE_iskonto_6` | float |  | 6. iskonto tutarı |
| `PE_masraf_1` | float |  | 1. masraf tutarı |
| `PE_masraf_2` | float |  | 2. masraf tutarı |
| `PE_masraf_3` | float |  | 3. masraf tutarı |
| `PE_masraf_4` | float |  | 4. masraf tutarı |
| `PE_vergipntr` | tinyint |  | Verginin sıra numarası |
| `PE_opno` | int |  | Ödeme planı numarası |
| `PE_grupno` | tinyint |  | Grup numarası |
| `PE_doviz_cins` | tinyint |  | Döviz cinsi |
| `PE_doviz_kur` | float |  | Döviz kuru |
| `PE_karsidcinsi` | tinyint |  | Karşı hesabın döviz cinsi |
| `PE_karsid_kur` | float |  | Karşı hesabın döviz kuru |
| `PE_faturalamakuru` | tinyint |  | Faturalamada kullanılacak kur türü |
| `PE_srmmrkkodu` | nvarchar |  | Sorumluluk merkezi kodu |
| `PE_projekodu` | nvarchar |  | Proje kodu |
| `PE_plasiyerkodu` | nvarchar |  | Satış temsilcisi kodu |
| `PE_pasif` | bit |  | Pasifse 1 |
| `PE_Istisna` | nvarchar |  | İstisna |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `PE_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = PE_firmano` |
| `PE_carikodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | `cari_kod = PE_carikodu` |
| `PE_carisrmmrk` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | `som_kod = PE_carisrmmrk` |
| `PE_opno` | [`ODEME_PLANLARI`](02-cari-hareketler.md#odeme_planlari) | `odp_no = PE_opno` |
| `PE_srmmrkkodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | `som_kod = PE_srmmrkkodu` |
| `PE_projekodu` | [`PROJELER`](08-muhasebe.md#projeler) | `pro_kodu = PE_projekodu` |
| `PE_plasiyerkodu` | [`CARI_PERSONEL_TANIMLARI`](01-cari-hesaplar.md#cari_personel_tanimlari) | `cari_per_kod = PE_plasiyerkodu` |

## ILLER

İl listesi

**Birincil anahtar:** `iller_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `iller_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `iller_ilkodu` | nvarchar |  | İl kodu |
| `iller_iladi` | nvarchar |  | İl adı |
| `iller_bolgekodu` | nvarchar |  | Bölge kodu |
| `iller_e_beyankod` | nvarchar |  | e-Beyanname kodu |
| `iller_ulke` | nvarchar |  | Ülke |

## ULKELER

Ülke listesi

**Birincil anahtar:** `ulke_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ulke_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `ulke_ulkekodu` | nvarchar |  | Ülke kodu |
| `ulke_ulkeadi` | nvarchar |  | Ülke adı |
| `ulke_ulkeingadi` | nvarchar |  | Ülkenin İngilizce adı |
| `ulke_ulkenumkodu` | nvarchar |  | Ülkenin sayısal kodu |
| `ulke_ulkesureleri` | smallint |  | Ülkeye teslim süresi * |
| `ulke_ebeyanulkenumkodu` | nvarchar |  | e-Beyanname ülke kodu |
| `ulke_efaturaulkekisakodu` | nvarchar |  | e-Fatura ülke kısa kodu |

## ALINAN_TEKLIFLER

Satıcılardan alınan teklifler

**Birincil anahtar:** `altkl_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `altkl_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `altkl_firmano` | int |  | Firma numarası |
| `altkl_subeno` | int |  | Şube numarası |
| `altkl_teklif_kodu` | nvarchar |  | Teklif kodu |
| `altkl_sira_no` | int |  | Sıra numarası |
| `altkl_satirno` | int |  | Satır numarası |
| `altkl_tarihi` | datetime |  | Tarih |
| `altkl_belge_no` | nvarchar |  | Belge numarası |
| `altkl_belge_tarih` | datetime |  | Belge tarihi |
| `altkl_cari_kodu` | nvarchar |  | Cari kodu |
| `altkl_cari_adres_no` | int |  | Cari adres numarası |
| `altkl_cari_yetkili_uid` | uniqueidentifier |  | Cari yetkilisinin anahtarı |
| `altkl_teslimat_tarihi` | datetime |  | Teslimat tarihi |
| `altkl_odeme_plani` | int |  | Ödeme planı numarası |
| `altkl_teslim_turu` | nvarchar |  | Teslim türü |
| `altkl_proje_kodu` | nvarchar |  | Proje kodu |
| `altkl_srmmrk_kodu` | nvarchar |  | Sorumluluk merkezi kodu |
| `altkl_sorumlu_kodu` | nvarchar |  | Sorumlu kodu |
| `altkl_hareket_tipi` | tinyint |  | Hareket tipi |
| `altkl_hareket_kodu` | nvarchar |  | Hareket kodu |
| `altkl_miktar` | float |  | Miktar |
| `altkl_birim_fiyati` | float |  | Birim fiyatı |
| `altkl_tutar` | float |  | Tutar |
| `altkl_doviz_cins` | tinyint |  | Döviz cinsi |
| `altkl_doviz_kur` | float |  | Döviz kuru |
| `altkl_alt_doviz_kur` | float |  | Alternatif döviz kuru |
| `altkl_Iskonto1` | float |  | 1. iskonto tutarı |
| `altkl_Iskonto2` | float |  | 2. iskonto tutarı |
| `altkl_Iskonto3` | float |  | 3. iskonto tutarı |
| `altkl_Iskonto4` | float |  | 4. iskonto tutarı |
| `altkl_Iskonto5` | float |  | 5. iskonto tutarı |
| `altkl_Iskonto6` | float |  | 6. iskonto tutarı |
| `altkl_masraf1` | float |  | 1. masraf tutarı |
| `altkl_masraf2` | float |  | 2. masraf tutarı |
| `altkl_masraf3` | float |  | 3. masraf tutarı |
| `altkl_masraf4` | float |  | 4. masraf tutarı |
| `altkl_vergi_pntr` | tinyint |  | Verginin sıra numarası |
| `altkl_vergi` | float |  | KDV tutarı |
| `altkl_masraf_vergi_pnt` | tinyint |  | Masraf vergisinin sırası |
| `altkl_masraf_vergi` | float |  | Masrafın KDV tutarı |
| `altkl_vergisiz_fl` | bit |  | Vergi hesaplanmayan satırda 1 |
| `altkl_fiyat_liste_no` | int |  | Fiyatın alındığı listenin sıra numarası |
| `altkl_paket_kod` | nvarchar |  | Paket kodu |
| `altkl_teslimdepo` | int |  | Teslim deposu |
| `altkl_aciklama` | nvarchar |  | Açıklama |
| `altkl_onaylayan_kullanici` | smallint |  | Onaylayan kullanıcı |
| `altkl_durumu` | tinyint |  | Durum |
| `altkl_satal_talep_uid` | uniqueidentifier |  | Satın alma talebinin anahtarı |
| `altkl_siparis_uid` | uniqueidentifier |  | Bağlı sipariş satırının anahtarı |
| `altkl_prosiparis_uId` | uniqueidentifier |  | Bağlı proforma sipariş satırının anahtarı |
| `altkl_birim_pntr` | tinyint |  | Birim sırası |
| `altkl_cari_tipi` | tinyint |  | Cari tipi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `altkl_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = altkl_firmano` |
| `altkl_cari_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | `cari_kod = altkl_cari_kodu` |
| `altkl_cari_yetkili_uid` | [`CARI_HESAP_YETKILILERI`](01-cari-hesaplar.md#cari_hesap_yetkilileri) | `mye_Guid = altkl_cari_yetkili_uid` |
| `altkl_odeme_plani` | [`ODEME_PLANLARI`](02-cari-hareketler.md#odeme_planlari) | `odp_no = altkl_odeme_plani` |
| `altkl_teslim_turu` | [`TESLIM_TURLERI`](06-siparis-ve-teklif.md#teslim_turleri) | `tslt_kod = altkl_teslim_turu` |
| `altkl_proje_kodu` | [`PROJELER`](08-muhasebe.md#projeler) | `pro_kodu = altkl_proje_kodu` |
| `altkl_srmmrk_kodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | `som_kod = altkl_srmmrk_kodu` |
| `altkl_fiyat_liste_no` | [`STOK_SATIS_FIYAT_LISTE_TANIMLARI`](05-fiyat-ve-kosullar.md#stok_satis_fiyat_liste_tanimlari) | `sfl_sirano = altkl_fiyat_liste_no` |
| `altkl_teslimdepo` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | `dep_no = altkl_teslimdepo` |
| `altkl_onaylayan_kullanici` | [`KULLANICILAR`](14-genel-tanimlar.md#kullanicilar) | `User_no = altkl_onaylayan_kullanici` |
| `altkl_satal_talep_uid` | [`SATINALMA_TALEPLERI`](06-siparis-ve-teklif.md#satinalma_talepleri) | `stl_Guid = altkl_satal_talep_uid` |
| `altkl_siparis_uid` | [`SIPARISLER`](06-siparis-ve-teklif.md#siparisler) | `sip_Guid = altkl_siparis_uid` |

## BAKIM_HAREKETLERI

Servis ve bakım işlemleri

## BAKIM_KABUL_HAREKETLERI

Servise kabul edilen cihazlar

**Birincil anahtar:** `bkmkb_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `bkmkb_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `bkmkb_firmano` | int |  | Firma numarası |
| `bkmkb_subeno` | int |  | Şube numarası |
| `bkmkb_tarihi` | datetime |  | Tarih |
| `bkmkb_evrakno_seri` | nvarchar |  | Evrak serisi |
| `bkmkb_evrakno_sira` | int |  | Evrak sıra numarası |
| `bkmkb_satirno` | int |  | Satır numarası |
| `bkmkb_belgeno` | nvarchar |  | Belge numarası |
| `bkmkb_belge_tarihi` | datetime |  | Belge tarihi |
| `bkmkb_cihaz_serino` | nvarchar |  | Cihaz seri numarası |
| `bkmkb_fis_stok_kodu` | nvarchar |  | Fiş stok kodu |
| `bkmkb_tuketici_kodu` | nvarchar |  | Tüketici kodu |
| `bkmkb_talep_gelis_sekli` | tinyint |  | Talep geliş şekli |
| `bkmkb_gelis_kargo_kodu` | nvarchar |  | Geliş kargo kodu |
| `bkmkb_gelis_kargo_belgeno` | nvarchar |  | Geliş kargo belge numarası |
| `bkmkb_gelis_irsaliyeno` | nvarchar |  | Geliş irsaliye numarası |
| `bkmkb_servis_turu` | tinyint |  | Servis türü |
| `bkmkb_servis_yeri` | tinyint |  | Servis yeri |
| `bkmkb_aksesuarlar` | nvarchar |  | Aksesuarlar |
| `bkmkb_bildirilen_arizalar` | nvarchar |  | Bildirilen arızalar |
| `bkmkb_teslim_alinma_tarihi` | datetime |  | Teslim alınma tarihi |
| `bkmkb_teslim_edilme_tarihi` | datetime |  | Teslim edilme tarihi |
| `bkmkb_teslim_edilme_sekli` | tinyint |  | Teslim edilme şekli |
| `bkmkb_ariza_kodu1` | nvarchar |  | 1. arıza kodu |
| `bkmkb_ariza_kodu2` | nvarchar |  | 2. arıza kodu |
| `bkmkb_ariza_kodu3` | nvarchar |  | 3. arıza kodu |
| `bkmkb_ariza_kodu4` | nvarchar |  | 4. arıza kodu |
| `bkmkb_ariza_kodu5` | nvarchar |  | 5. arıza kodu |
| `bkmkb_ariza_kodu6` | nvarchar |  | 6. arıza kodu |
| `bkmkb_ariza_kodu7` | nvarchar |  | 7. arıza kodu |
| `bkmkb_ariza_kodu8` | nvarchar |  | 8. arıza kodu |
| `bkmkb_ariza_kodu9` | nvarchar |  | 9. arıza kodu |
| `bkmkb_ariza_kodu10` | nvarchar |  | 10. arıza kodu |
| `bkmkb_bilgilendirme_sekli` | tinyint |  | Bilgilendirme şekli |
| `bkmkb_inceleyecek_ekip_kodu` | nvarchar |  | İnceleyecek ekip kodu |
| `bkmkb_depono` | int |  | Depo numarası |
| `bkmkb_aciklama` | nvarchar |  | Açıklama |
| `bkmkb_hareket_tipi` | tinyint |  | Hareket tipi |
| `bkmkb_stok_hizmet_kodu` | nvarchar |  | Stok veya hizmet kodu |
| `bkmkb_operasyon_suresi` | int |  | Operasyon süresi |
| `bkmkb_miktari` | float |  | Miktar |
| `bkmkb_satir_aciklama` | nvarchar |  | Satır açıklaması |
| `bkmkb_planlandi_fl` | bit |  | Planlandıysa 1 |
| `bkmkb_adres_no` | int |  | Adres numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `bkmkb_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = bkmkb_firmano` |
| `bkmkb_fis_stok_kodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | `sto_kod = bkmkb_fis_stok_kodu` |
| `bkmkb_tuketici_kodu` | [`SON_KULLANICILAR`](12-dis-ticaret-ve-servis.md#son_kullanicilar) | `tuk_kodu = bkmkb_tuketici_kodu` |
| `bkmkb_gelis_kargo_kodu` | [`KARGO_TANIMLARI`](#kargo_tanimlari) | `krg_kodu = bkmkb_gelis_kargo_kodu` |
| `bkmkb_inceleyecek_ekip_kodu` | [`EKIP_TANIMLARI`](18-uretim-bakim-ve-servis-ek.md#ekip_tanimlari) | `ekp_kodu = bkmkb_inceleyecek_ekip_kodu` |
| `bkmkb_depono` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | `dep_no = bkmkb_depono` |

## BAKIM_SOZLESME_HAREKETLERI

Bakım sözleşmeleri

**Birincil anahtar:** `bsoz_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `bsoz_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `bsoz_firmano` | int |  | Firma numarası |
| `bsoz_subeno` | int |  | Şube numarası |
| `bsoz_tarihi` | datetime |  | Tarih |
| `bsoz_evrakno_seri` | nvarchar |  | Evrak serisi |
| `bsoz_evrakno_sira` | int |  | Evrak sıra numarası |
| `bsoz_satirno` | int |  | Satır numarası |
| `bsoz_belgeno` | nvarchar |  | Belge numarası |
| `bsoz_belge_tarihi` | datetime |  | Belge tarihi |
| `bsoz_cari_kodu` | nvarchar |  | Cari kodu |
| `bsoz_doviz_cinsi` | tinyint |  | Döviz cinsi |
| `bsoz_baslangic_tarihi` | datetime |  | Başlangıç tarihi |
| `bsoz_bitis_tarihi` | datetime |  | Bitiş tarihi |
| `bsoz_iscilik_bedeli` | float |  | İşçilik bedeli |
| `bsoz_km_yol_bedeli` | float |  | Kilometre başına yol bedeli |
| `bsoz_kontrol_bedeli` | float |  | Kontrol bedeli |
| `bsoz_aciklama` | nvarchar |  | Açıklama |
| `bsoz_stok_kodu` | nvarchar |  | Stok kodu |
| `bsoz_seri_no` | nvarchar |  | Seri numarası |
| `bsoz_bakim_recete_kodu` | nvarchar |  | Bakım reçete kodu |
| `bsoz_bakim_bedeli` | float |  | Bakım bedeli |
| `bsoz_bakim_peryodu` | tinyint |  | Bakım periyodu |
| `bsoz_bakim_tipi` | tinyint |  | Bakım tipi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `bsoz_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = bsoz_firmano` |
| `bsoz_cari_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | `cari_kod = bsoz_cari_kodu` |
| `bsoz_stok_kodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | `sto_kod = bsoz_stok_kodu` |

## BAKIM_SARFIYATLARI

Bakımda kullanılan malzeme ve işçilikler

**Birincil anahtar:** `bsrf_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `bsrf_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `bsrf_firmano` | int |  | Firma numarası |
| `bsrf_subeno` | int |  | Şube numarası |
| `bsrf_evraktarihi` | datetime |  | Evrak tarihi |
| `bsrf_evrakseri` | nvarchar |  | Evrak serisi |
| `bsrf_evraksira` | int |  | Evrak sıra numarası |
| `bsrf_evraksatir` | int |  | Satır numarası |
| `bsrf_belgeno` | nvarchar |  | Belge numarası |
| `bsrf_belge_tarih` | datetime |  | Belge tarihi |
| `bsrf_isemri` | nvarchar |  | İş emri kodu |
| `bsrf_StokKodu` | nvarchar |  | Stok kodu |
| `bsrf_Miktar` | float |  | Miktar |
| `bsrf_birim_pntr` | tinyint |  | Birim sırası |
| `bsrf_aciklama` | nvarchar |  | Açıklama |
| `bsrf_proje` | nvarchar |  | Proje |
| `bsrf_srmmrkkodu` | nvarchar |  | Sorumluluk merkezi kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `bsrf_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = bsrf_firmano` |
| `bsrf_isemri` | [`ISEMIRLERI`](09-uretim.md#isemirleri) | `is_Kod = bsrf_isemri` |
| `bsrf_StokKodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | `sto_kod = bsrf_StokKodu` |
| `bsrf_proje` | [`PROJELER`](08-muhasebe.md#projeler) | `pro_kodu = bsrf_proje` |
| `bsrf_srmmrkkodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | `som_kod = bsrf_srmmrkkodu` |

## E_IRSALIYE_DETAYLARI

Sevk irsaliyelerinin e-irsaliye, araç ve şoför bilgileri

## CIHAZ_GRUPLARI

Seri numaralı cihaz grupları

**Birincil anahtar:** `cg_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `cg_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `cg_kod` | nvarchar |  | Kod |
| `cg_aciklama` | nvarchar |  | Açıklama |

## STOK_BAG_TANIMLARI

Bağ ile izlenen stokların bağ tanımları

**Birincil anahtar:** `bag_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `bag_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `bag_kodu` | nvarchar |  | Kod |
| `bag_stokkodu` | nvarchar |  | Stok kodu |
| `bag_partikodu` | nvarchar |  | Parti kodu |
| `bag_lotno` | int |  | Lot numarası |
| `bag_aciklama1` | nvarchar |  | 1. açıklama |
| `bag_aciklama2` | nvarchar |  | 2. açıklama |
| `bag_miktar` | float |  | Miktar |
| `bag_miktar2` | float |  | İkinci miktar |
| `bag_Har_uid` | uniqueidentifier |  | Bağlı hareketin anahtarı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `bag_stokkodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | `sto_kod = bag_stokkodu` |
| `bag_partikodu` | [`PARTILOT`](03-stok-kartlari.md#partilot) | `pl_partikodu = bag_partikodu` |

## PROMOPUAN_TANIMLARI

Promosyon puanı tanımları

**Birincil anahtar:** `Puan_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Puan_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `Puan_tipi` | tinyint |  | Tip |
| `Puan_kodu` | nvarchar |  | Kod |
| `Puan_ismi` | nvarchar |  | Ad |
| `Puan_BagliPosOdemeTipi` | tinyint |  | Bağlı POS ödeme tipi |
| `Puan_bazpuan_kodu` | nvarchar |  | Esas puan kodu |
| `Puan_kampanya_kodu` | nvarchar |  | Kampanya kodu |
| `Puan_satis_hizmet_kodu` | nvarchar |  | Satış hizmet kodu |
| `Puan_ilk_kullanim_tarihi` | datetime |  | İlk kullanım tarihi |
| `Puan_kullanim_baslangici` | int |  | Kullanım başlangıcı |
| `Puan_son_kullanma_tarihi` | datetime |  | Son kullanma tarihi |
| `Puan_gecerlilik_suresi` | int |  | Geçerlilik süresi |
| `Puan_deger` | float |  | Değer |
| `Puan_evrakta_max_kullanim` | float |  | Bir evrakta kullanılabilecek azami puan |
| `Puan_harcama_min_evrak_tutari` | float |  | Harcama için en az evrak tutarı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Puan_satis_hizmet_kodu` | [`HIZMET_HESAPLARI`](10-hizmet-masraf-demirbas.md#hizmet_hesaplari) | `hiz_kod = Puan_satis_hizmet_kodu` |

## KIRALAMA_HAREKETLERI

Kiralama işlemlerinin hareketleri

**Birincil anahtar:** `khar_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `khar_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `khar_firmano` | int |  | Firma numarası |
| `khar_subeno` | int |  | Şube numarası |
| `khar_kodu` | nvarchar |  | Kod |
| `khar_tarihi` | datetime |  | Tarih |
| `khar_cari_kodu` | nvarchar |  | Cari kodu |
| `khar_doviz_cinsi` | tinyint |  | Döviz cinsi |
| `khar_fat_doviz_cinsi` | tinyint |  | Fatura döviz cinsi |
| `khar_aciklama` | nvarchar |  | Açıklama |
| `khar_aciklama2` | nvarchar |  | İkinci açıklama |
| `khar_fat_adres_no` | int |  | Fatura adres numarası |
| `khar_sevk_adres_no` | int |  | Sevk adresinin sıra numarası |
| `khar_depono` | int |  | Depo numarası |
| `khar_temsilci_kodu` | nvarchar |  | Temsilci kodu |
| `khar_yetkili_uid` | uniqueidentifier |  | Cari yetkilisinin anahtarı |
| `khar_srm_merkezi_kodu` | nvarchar |  | Sorumluluk merkezi kodu |
| `khar_proje_kodu` | nvarchar |  | Proje kodu |
| `khar_opno` | int |  | Ödeme planı numarası |
| `khar_baslangic_tarihi` | datetime |  | Başlangıç tarihi |
| `khar_fatura_peryodu` | tinyint |  | Fatura periyodu |
| `khar_fatura_gunu` | smallint |  | Fatura günü |
| `khar_kiralama_cinsi` | tinyint |  | Kiralama cinsi |
| `khar_son_faturano_seri` | nvarchar |  | Son fatura serisi |
| `khar_son_faturano_sira` | int |  | Son fatura sıra numarası |
| `khar_satirno` | int |  | Satır numarası |
| `khar_hareket_tipi` | tinyint |  | Hareket tipi |
| `khar_hareket_kodu` | nvarchar |  | Hareket kodu |
| `khar_seri_no` | nvarchar |  | Seri numarası |
| `khar_kiralama_suresi` | int |  | Kiralama süresi |
| `khar_isk_tutari` | float |  | İskonto tutarı |
| `khar_tutar` | float |  | Tutar |
| `khar_satir_aciklama` | nvarchar |  | Satır açıklaması |
| `khar_durumu` | tinyint |  | Durum |
| `khar_revize_sure` | int |  | Revize süresi |
| `khar_revize_tutar` | float |  | Revize tutar |
| `khar_bitis_tarihi` | datetime |  | Bitiş tarihi |
| `khar_tahmini_donus_tarihi` | datetime |  | Tahmini dönüş tarihi |
| `khar_faturalanan_son_tarih` | datetime |  | Faturalanan son tarih |
| `khar_ktkf_uid` | uniqueidentifier |  | Kiralama teklifinin anahtarı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `khar_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | `fir_sirano = khar_firmano` |
| `khar_cari_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | `cari_kod = khar_cari_kodu` |
| `khar_depono` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | `dep_no = khar_depono` |
| `khar_temsilci_kodu` | [`CARI_PERSONEL_TANIMLARI`](01-cari-hesaplar.md#cari_personel_tanimlari) | `cari_per_kod = khar_temsilci_kodu` |
| `khar_yetkili_uid` | [`CARI_HESAP_YETKILILERI`](01-cari-hesaplar.md#cari_hesap_yetkilileri) | `mye_Guid = khar_yetkili_uid` |
| `khar_srm_merkezi_kodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | `som_kod = khar_srm_merkezi_kodu` |
| `khar_proje_kodu` | [`PROJELER`](08-muhasebe.md#projeler) | `pro_kodu = khar_proje_kodu` |
| `khar_opno` | [`ODEME_PLANLARI`](02-cari-hareketler.md#odeme_planlari) | `odp_no = khar_opno` |
| `khar_ktkf_uid` | [`KIRALAMA_TEKLIF_HAREKETLERI`](17-kira-avm-ve-istasyon.md#kiralama_teklif_hareketleri) | `ktkf_Guid = khar_ktkf_uid` |

## TAKVIMLER

Çalışma takvimleri

**Birincil anahtar:** `takvim_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `takvim_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `takvim_kodu` | nvarchar |  | Kod |
| `takvim_ismi` | nvarchar |  | Ad |

## YUKLEME_KABUL

Araç yükleme ve kabul evrakları

**Birincil anahtar:** `yk_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `yk_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `yk_tipi` | tinyint |  | Tip |
| `yk_kodu` | nvarchar |  | Kod |
| `yk_plaka` | nvarchar |  | Plaka |
| `yk_aciklama` | nvarchar |  | Açıklama |
| `yk_tarihi` | datetime |  | Tarih |
| `yk_sevktarihi` | datetime |  | Sevk tarihi |

## YUKLEME_KABUL_DETAY

Yükleme ve kabul evraklarının satırları

**Birincil anahtar:** `ykd_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ykd_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `ykd_tipi` | tinyint |  | Tip |
| `ykd_yukleme_kabul_kodu` | nvarchar |  | Yükleme kabul kodu |
| `ykd_siparis_uid` | uniqueidentifier |  | Bağlı sipariş satırının anahtarı |
| `ykd_miktar` | float |  | Miktar |
| `ykd_parti_kodu` | nvarchar |  | Parti kodu |
| `ykd_lot_no` | int |  | Lot numarası |
| `ykd_aciklama` | nvarchar |  | Açıklama |
| `ykd_onaylayan_kullanici` | int |  | Onaylayan kullanıcı |
| `ykd_durumu` | tinyint |  | Durum |
| `ykd_depono` | int |  | Depo numarası |
| `ykd_teslim_miktar` | float |  | Teslim edilen miktar |
| `ykd_sirano` | int |  | Sıra numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ykd_yukleme_kabul_kodu` | [`YUKLEME_KABUL`](#yukleme_kabul) | `yk_kodu = ykd_yukleme_kabul_kodu` |
| `ykd_siparis_uid` | [`SIPARISLER`](06-siparis-ve-teklif.md#siparisler) | `sip_Guid = ykd_siparis_uid` |
| `ykd_parti_kodu` | [`PARTILOT`](03-stok-kartlari.md#partilot) | `pl_partikodu = ykd_parti_kodu` |
| `ykd_onaylayan_kullanici` | [`KULLANICILAR`](14-genel-tanimlar.md#kullanicilar) | `User_no = ykd_onaylayan_kullanici` |
| `ykd_depono` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | `dep_no = ykd_depono` |

# Alan Listesi Olmayan Diğer Tablolar Modülü

[← Ana sayfa](../README.md) · 98 tablo

Bu tabloların adı açık kaynaklarla denetlendi, alan listeleri ise yeterince doğrulanamadığı için yazılmadı. Alanları [şema sorgusuyla](../dogrulama/README.md) kendi veritabanınızdan alabilirsiniz.

| Tablo | Açıklama | Alan |
|---|---|---|
| [`ODEME_LISTESI`](#odeme_listesi) | Hazırlanan ödeme listeleri | - |
| [`ODEME_TANIMLARI`](#odeme_tanimlari) | Ödeme türü tanımları | - |
| [`ODEME_EMRI_ACILISLARI`](#odeme_emri_acilislari) | Devir sırasında girilen açılış çek ve senetleri | - |
| [`CARI_HESAP_SOZLESMELERI`](#cari_hesap_sozlesmeleri) | Carilerle yapılan sözleşmeler | - |
| [`CARI_HESAP_TASIT_PLAKALARI`](#cari_hesap_tasit_plakalari) | Carilere ait araç plakaları | - |
| [`CARI_MUSTAHSIL_TANIMLARI`](#cari_mustahsil_tanimlari) | Müstahsil (üretici) carilerin ek bilgileri | - |
| [`CARI_HAREKETLER_SATIS_MALIYETLERI`](#cari_hareketler_satis_maliyetleri) | Cari hareketlerine düşen satış maliyetleri | - |
| [`STOK_BIRIMLERI`](#stok_birimleri) | Birim adı tanımları | - |
| [`STOK_ALTERNATIFLERI`](#stok_alternatifleri) | Bir stokun yerine kullanılabilecek stoklar | - |
| [`STOK_PRIM_TANIMLARI`](#stok_prim_tanimlari) | Satış primi tanımları | - |
| [`BARKOD_ETIKET_TANIMLARI`](#barkod_etiket_tanimlari) | Barkod etiketi tasarımları | - |
| [`ASORTI_TANIMLARI`](#asorti_tanimlari) | Asorti (renk ve beden dağılımı) tanımları | - |
| [`RAF_ADRESLERI`](#raf_adresleri) | Depo içindeki raf adresleri | - |
| [`KONSINYE_HAREKETLERI`](#konsinye_hareketleri) | Konsinye verilen ve alınan malların hareketleri | - |
| [`STOK_REZERVASYONLARI`](#stok_rezervasyonlari) | Sipariş için ayrılan stoklar | - |
| [`TAMAMLAYICI_STOKLAR`](#tamamlayici_stoklar) | Bir ürünle birlikte önerilen ürünler | - |
| [`RAKIP_STOKLAR`](#rakip_stoklar) | İzlenen rakip ürünler | - |
| [`PROMOSYON_TANIMLARI`](#promosyon_tanimlari) | Promosyon tanımları | - |
| [`SIPARIS_ESLEME`](#siparis_esleme) | Siparişlerin birbirine ve başka kayıtlara eşlenmesi | - |
| [`SIPARISLER_OZET`](#siparisler_ozet) | Siparişlerin döneme göre özet toplamları | - |
| [`TEKLIF_TANIMLARI`](#teklif_tanimlari) | Teklif başlığına ait tanımlar | - |
| [`KAPAMA_NEDENLERI_TANIMLARI`](#kapama_nedenleri_tanimlari) | Sipariş ve teklif kapatma nedenleri | - |
| [`TESLIM_TURLERI`](#teslim_turleri) | Teslim şekli tanımları | - |
| [`KREDI_KARTLARI`](#kredi_kartlari) | Kredi kartı kayıtları | - |
| [`FIRMA_KREDI_KARTI_TANIMLARI`](#firma_kredi_karti_tanimlari) | Firmanın kendi kredi kartları | - |
| [`BUTCELENEN_NAKIT_AKIS`](#butcelenen_nakit_akis) | Nakit akış bütçesi | - |
| [`NAKIT_AKIS_TABLOSU`](#nakit_akis_tablosu) | Nakit akış tablosu tanımı | - |
| [`FINANSAL_SOZLESMELER`](#finansal_sozlesmeler) | Finansal kiralama ve benzeri sözleşmeler | - |
| [`YEREL_BANKA_KODLARI`](#yerel_banka_kodlari) | Banka ve şube kodları | - |
| [`HESAP_OZETI_ISLEM_KODLARI`](#hesap_ozeti_islem_kodlari) | Banka hesap özeti aktarımında kullanılan işlem kodları | - |
| [`MUHASEBE_FISLERI_OZET`](#muhasebe_fisleri_ozet) | Muhasebe fişlerinin döneme göre özet toplamları | - |
| [`MUHASEBE_HESAP_GRUPLARI`](#muhasebe_hesap_gruplari) | Muhasebe hesap grupları | - |
| [`MUHASEBE_FIS_GRUBU_TANIMLARI`](#muhasebe_fis_grubu_tanimlari) | Muhasebe fişi grupları | - |
| [`MALI_TABLOLAR`](#mali_tablolar) | Bilanço ve gelir tablosu gibi mali tabloların tanımları | - |
| [`ENFLASYON_ENDEKSLERI`](#enflasyon_endeksleri) | Enflasyon düzeltmesinde kullanılan endeksler | - |
| [`E_DEFTER_HAREKETLERI`](#e_defter_hareketleri) | e-defter gönderim kayıtları | - |
| [`ISLETME_HAREKETLERI`](#isletme_hareketleri) | İşletme defteri kayıtları | - |
| [`ISLETME_HESAP_PLANI`](#isletme_hesap_plani) | İşletme defteri hesap planı | - |
| [`VERGI_DAIRELERI`](#vergi_daireleri) | Vergi dairesi listesi | - |
| [`VERGI_TAHAKKUKLARI`](#vergi_tahakkuklari) | Vergi tahakkuk kayıtları | - |
| [`ISEMRI_STOK_TUKETIMLERI`](#isemri_stok_tuketimleri) | İş emrinde tüketilen stoklar | - |
| [`ISEMRI_MUHASEBE_GRUPLARI`](#isemri_muhasebe_gruplari) | İş emri muhasebe grupları | - |
| [`ISMERKEZI_GRUPLARI`](#ismerkezi_gruplari) | İş merkezi grupları | - |
| [`URUN_ROTA_DETAYLARI`](#urun_rota_detaylari) | Ürün rotasının ayrıntı satırları | - |
| [`URUN_RECETE_REVIZYONLARI`](#urun_recete_revizyonlari) | Ürün reçetesinin revizyonları | - |
| [`URETIM_TALEPLERI`](#uretim_talepleri) | Üretim talepleri | - |
| [`URETIM_HATALARI`](#uretim_hatalari) | Üretim hatası tanımları | - |
| [`URETIM_OPERASYON_HATALARI`](#uretim_operasyon_hatalari) | Operasyonlarda oluşan hatalar | - |
| [`VARDIYALAR`](#vardiyalar) | Vardiya tanımları | - |
| [`KALIP_APARAT_TANIMLARI`](#kalip_aparat_tanimlari) | Kalıp ve aparat kartları | - |
| [`MAKINALAR`](#makinalar) | Makine kartları | - |
| [`MAKINA_HAREKETLERI`](#makina_hareketleri) | Makine bakım ve arıza hareketleri | - |
| [`HIZMET_MASRAF_TIPLERI`](#hizmet_masraf_tipleri) | Hizmet ve masraf tipi tanımları | - |
| [`HIZMET_MASRAF_GRUPLARI`](#hizmet_masraf_gruplari) | Hizmet ve masraf grupları | - |
| [`HIZMET_SATIS_SOZLESMELERI`](#hizmet_satis_sozlesmeleri) | Hizmet satış sözleşmeleri | - |
| [`DONEMLERE_YAYILAN_HIZMETLER`](#donemlere_yayilan_hizmetler) | Gelecek dönemlere yayılan gelir ve giderler | - |
| [`DAGITIM_ANAHTARI_TANIMLARI`](#dagitim_anahtari_tanimlari) | Gider dağıtım anahtarları | - |
| [`DEMIRBAS_GRUPLARI`](#demirbas_gruplari) | Demirbaş grupları | - |
| [`DEMIRBAS_MALIYIL_TANIMLARI`](#demirbas_maliyil_tanimlari) | Demirbaşın mali yıla göre değer ve amortisman bilgileri | - |
| [`ZIMMET_YERLERI`](#zimmet_yerleri) | Demirbaş zimmet yerleri | - |
| [`E_FATURA_ISLEMLERI`](#e_fatura_islemleri) | e-fatura gönderim ve alım işlemlerinin kayıtları | - |
| [`E_FATURA_TANIMLARI`](#e_fatura_tanimlari) | e-fatura kullanımına ilişkin firma tanımları | - |
| [`GTIP_TANIMLARI`](#gtip_tanimlari) | Gümrük tarife istatistik pozisyonu tanımları | - |
| [`ITHALAT_MUHASEBE_GRUPLARI`](#ithalat_muhasebe_gruplari) | İthalat muhasebe grupları | - |
| [`YATIRIM_TESVIKLERI`](#yatirim_tesvikleri) | Yatırım teşvik belgeleri | - |
| [`DIIB_TANIMLARI`](#diib_tanimlari) | Dahilde işleme izin belgeleri | - |
| [`SON_KULLANICILAR`](#son_kullanicilar) | Ürünün son kullanıcıları | - |
| [`SERVIS_HAREKETLERI`](#servis_hareketleri) | Teknik servis hareketleri | - |
| [`SERVIS_ISEMIRLERI`](#servis_isemirleri) | Teknik servis iş emirleri | - |
| [`ZIYARET_HAREKETLERI`](#ziyaret_hareketleri) | Müşteri ziyaret kayıtları | - |
| [`KIRALAMA_SOZLESMELERI`](#kiralama_sozlesmeleri) | Kiralama sözleşmeleri | - |
| [`KARGO_GONDERILERI`](#kargo_gonderileri) | Kargo gönderi kayıtları | - |
| [`KARGO_TANIMLARI`](#kargo_tanimlari) | Kargo firması tanımları | - |
| [`PERSONEL_GOREV_TANIMLARI`](#personel_gorev_tanimlari) | Personel görev tanımları | - |
| [`PERSONEL_UNVAN_TANIMLARI`](#personel_unvan_tanimlari) | Personel ünvan tanımları | - |
| [`PERSONEL_DEVAM_KONTROL`](#personel_devam_kontrol) | Personelin giriş ve çıkış kayıtları | - |
| [`PERSONEL_ICRA_TANIMLARI`](#personel_icra_tanimlari) | Personelin icra dosyaları | - |
| [`PERSONEL_AVANS_TALEPLERI`](#personel_avans_talepleri) | Personel avans talepleri | - |
| [`PERSONEL_AILE_TANIMLARI`](#personel_aile_tanimlari) | Personelin aile bireyleri | - |
| [`GENEL_PARAMETRELER`](#genel_parametreler) | Genel program ayarları | - |
| [`KULLANICI_GRUPLARI`](#kullanici_gruplari) | Kullanıcı grupları | - |
| [`KULLANICI_ONAY_TANIMLARI`](#kullanici_onay_tanimlari) | Kullanıcıların onay yetkileri | - |
| [`PERIYODIK_EVRAKLAR`](#periyodik_evraklar) | Belirli aralıklarla yinelenen evraklar | - |
| [`ILLER`](#iller) | İl listesi | - |
| [`ULKELER`](#ulkeler) | Ülke listesi | - |
| [`ALINAN_TEKLIFLER`](#alinan_teklifler) | Satıcılardan alınan teklifler | - |
| [`BAKIM_HAREKETLERI`](#bakim_hareketleri) | Servis ve bakım işlemleri | - |
| [`BAKIM_KABUL_HAREKETLERI`](#bakim_kabul_hareketleri) | Servise kabul edilen cihazlar | - |
| [`BAKIM_SOZLESME_HAREKETLERI`](#bakim_sozlesme_hareketleri) | Bakım sözleşmeleri | - |
| [`BAKIM_SARFIYATLARI`](#bakim_sarfiyatlari) | Bakımda kullanılan malzeme ve işçilikler | - |
| [`E_IRSALIYE_DETAYLARI`](#e_irsaliye_detaylari) | Sevk irsaliyelerinin e-irsaliye, araç ve şoför bilgileri | - |
| [`CIHAZ_GRUPLARI`](#cihaz_gruplari) | Seri numaralı cihaz grupları | - |
| [`STOK_BAG_TANIMLARI`](#stok_bag_tanimlari) | Bağ ile izlenen stokların bağ tanımları | - |
| [`PROMOPUAN_TANIMLARI`](#promopuan_tanimlari) | Promosyon puanı tanımları | - |
| [`KIRALAMA_HAREKETLERI`](#kiralama_hareketleri) | Kiralama işlemlerinin hareketleri | - |
| [`TAKVIMLER`](#takvimler) | Çalışma takvimleri | - |
| [`YUKLEME_KABUL`](#yukleme_kabul) | Araç yükleme ve kabul evrakları | - |
| [`YUKLEME_KABUL_DETAY`](#yukleme_kabul_detay) | Yükleme ve kabul evraklarının satırları | - |

## ODEME_LISTESI

Hazırlanan ödeme listeleri

## ODEME_TANIMLARI

Ödeme türü tanımları

## ODEME_EMRI_ACILISLARI

Devir sırasında girilen açılış çek ve senetleri

## CARI_HESAP_SOZLESMELERI

Carilerle yapılan sözleşmeler

## CARI_HESAP_TASIT_PLAKALARI

Carilere ait araç plakaları

## CARI_MUSTAHSIL_TANIMLARI

Müstahsil (üretici) carilerin ek bilgileri

## CARI_HAREKETLER_SATIS_MALIYETLERI

Cari hareketlerine düşen satış maliyetleri

## STOK_BIRIMLERI

Birim adı tanımları

## STOK_ALTERNATIFLERI

Bir stokun yerine kullanılabilecek stoklar

## STOK_PRIM_TANIMLARI

Satış primi tanımları

## BARKOD_ETIKET_TANIMLARI

Barkod etiketi tasarımları

## ASORTI_TANIMLARI

Asorti (renk ve beden dağılımı) tanımları

## RAF_ADRESLERI

Depo içindeki raf adresleri

## KONSINYE_HAREKETLERI

Konsinye verilen ve alınan malların hareketleri

## STOK_REZERVASYONLARI

Sipariş için ayrılan stoklar

## TAMAMLAYICI_STOKLAR

Bir ürünle birlikte önerilen ürünler

## RAKIP_STOKLAR

İzlenen rakip ürünler

## PROMOSYON_TANIMLARI

Promosyon tanımları

## SIPARIS_ESLEME

Siparişlerin birbirine ve başka kayıtlara eşlenmesi

## SIPARISLER_OZET

Siparişlerin döneme göre özet toplamları

## TEKLIF_TANIMLARI

Teklif başlığına ait tanımlar

## KAPAMA_NEDENLERI_TANIMLARI

Sipariş ve teklif kapatma nedenleri

## TESLIM_TURLERI

Teslim şekli tanımları

## KREDI_KARTLARI

Kredi kartı kayıtları

## FIRMA_KREDI_KARTI_TANIMLARI

Firmanın kendi kredi kartları

## BUTCELENEN_NAKIT_AKIS

Nakit akış bütçesi

## NAKIT_AKIS_TABLOSU

Nakit akış tablosu tanımı

## FINANSAL_SOZLESMELER

Finansal kiralama ve benzeri sözleşmeler

## YEREL_BANKA_KODLARI

Banka ve şube kodları

## HESAP_OZETI_ISLEM_KODLARI

Banka hesap özeti aktarımında kullanılan işlem kodları

## MUHASEBE_FISLERI_OZET

Muhasebe fişlerinin döneme göre özet toplamları

## MUHASEBE_HESAP_GRUPLARI

Muhasebe hesap grupları

## MUHASEBE_FIS_GRUBU_TANIMLARI

Muhasebe fişi grupları

## MALI_TABLOLAR

Bilanço ve gelir tablosu gibi mali tabloların tanımları

## ENFLASYON_ENDEKSLERI

Enflasyon düzeltmesinde kullanılan endeksler

## E_DEFTER_HAREKETLERI

e-defter gönderim kayıtları

## ISLETME_HAREKETLERI

İşletme defteri kayıtları

## ISLETME_HESAP_PLANI

İşletme defteri hesap planı

## VERGI_DAIRELERI

Vergi dairesi listesi

## VERGI_TAHAKKUKLARI

Vergi tahakkuk kayıtları

## ISEMRI_STOK_TUKETIMLERI

İş emrinde tüketilen stoklar

## ISEMRI_MUHASEBE_GRUPLARI

İş emri muhasebe grupları

## ISMERKEZI_GRUPLARI

İş merkezi grupları

## URUN_ROTA_DETAYLARI

Ürün rotasının ayrıntı satırları

## URUN_RECETE_REVIZYONLARI

Ürün reçetesinin revizyonları

## URETIM_TALEPLERI

Üretim talepleri

## URETIM_HATALARI

Üretim hatası tanımları

## URETIM_OPERASYON_HATALARI

Operasyonlarda oluşan hatalar

## VARDIYALAR

Vardiya tanımları

## KALIP_APARAT_TANIMLARI

Kalıp ve aparat kartları

## MAKINALAR

Makine kartları

## MAKINA_HAREKETLERI

Makine bakım ve arıza hareketleri

## HIZMET_MASRAF_TIPLERI

Hizmet ve masraf tipi tanımları

## HIZMET_MASRAF_GRUPLARI

Hizmet ve masraf grupları

## HIZMET_SATIS_SOZLESMELERI

Hizmet satış sözleşmeleri

## DONEMLERE_YAYILAN_HIZMETLER

Gelecek dönemlere yayılan gelir ve giderler

## DAGITIM_ANAHTARI_TANIMLARI

Gider dağıtım anahtarları

## DEMIRBAS_GRUPLARI

Demirbaş grupları

## DEMIRBAS_MALIYIL_TANIMLARI

Demirbaşın mali yıla göre değer ve amortisman bilgileri

## ZIMMET_YERLERI

Demirbaş zimmet yerleri

## E_FATURA_ISLEMLERI

e-fatura gönderim ve alım işlemlerinin kayıtları

## E_FATURA_TANIMLARI

e-fatura kullanımına ilişkin firma tanımları

## GTIP_TANIMLARI

Gümrük tarife istatistik pozisyonu tanımları

## ITHALAT_MUHASEBE_GRUPLARI

İthalat muhasebe grupları

## YATIRIM_TESVIKLERI

Yatırım teşvik belgeleri

## DIIB_TANIMLARI

Dahilde işleme izin belgeleri

## SON_KULLANICILAR

Ürünün son kullanıcıları

## SERVIS_HAREKETLERI

Teknik servis hareketleri

## SERVIS_ISEMIRLERI

Teknik servis iş emirleri

## ZIYARET_HAREKETLERI

Müşteri ziyaret kayıtları

## KIRALAMA_SOZLESMELERI

Kiralama sözleşmeleri

## KARGO_GONDERILERI

Kargo gönderi kayıtları

## KARGO_TANIMLARI

Kargo firması tanımları

## PERSONEL_GOREV_TANIMLARI

Personel görev tanımları

## PERSONEL_UNVAN_TANIMLARI

Personel ünvan tanımları

## PERSONEL_DEVAM_KONTROL

Personelin giriş ve çıkış kayıtları

## PERSONEL_ICRA_TANIMLARI

Personelin icra dosyaları

## PERSONEL_AVANS_TALEPLERI

Personel avans talepleri

## PERSONEL_AILE_TANIMLARI

Personelin aile bireyleri

## GENEL_PARAMETRELER

Genel program ayarları

## KULLANICI_GRUPLARI

Kullanıcı grupları

## KULLANICI_ONAY_TANIMLARI

Kullanıcıların onay yetkileri

## PERIYODIK_EVRAKLAR

Belirli aralıklarla yinelenen evraklar

## ILLER

İl listesi

## ULKELER

Ülke listesi

## ALINAN_TEKLIFLER

Satıcılardan alınan teklifler

## BAKIM_HAREKETLERI

Servis ve bakım işlemleri

## BAKIM_KABUL_HAREKETLERI

Servise kabul edilen cihazlar

## BAKIM_SOZLESME_HAREKETLERI

Bakım sözleşmeleri

## BAKIM_SARFIYATLARI

Bakımda kullanılan malzeme ve işçilikler

## E_IRSALIYE_DETAYLARI

Sevk irsaliyelerinin e-irsaliye, araç ve şoför bilgileri

## CIHAZ_GRUPLARI

Seri numaralı cihaz grupları

## STOK_BAG_TANIMLARI

Bağ ile izlenen stokların bağ tanımları

## PROMOPUAN_TANIMLARI

Promosyon puanı tanımları

## KIRALAMA_HAREKETLERI

Kiralama işlemlerinin hareketleri

## TAKVIMLER

Çalışma takvimleri

## YUKLEME_KABUL

Araç yükleme ve kabul evrakları

## YUKLEME_KABUL_DETAY

Yükleme ve kabul evraklarının satırları

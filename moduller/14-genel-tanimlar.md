# Firma, Kullanıcı ve Genel Tanımlar Modülü

[← Ana sayfa](../README.md) · 26 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`FIRMALAR`](#firmalar) | Firma tanımları | 15 |
| [`SUBELER`](#subeler) | Şube tanımları | 25 |
| [`KULLANICILAR`](#kullanicilar) | Program kullanıcıları | 12 |
| [`VERI_TABANLARI`](#veri_tabanlari) | Programa tanımlı firma veritabanları | 1 |
| [`DOVIZ_KURLARI`](#doviz_kurlari) | Günlük döviz kurları | 7 |
| [`KUR_ISIMLERI`](#kur_isimleri) | Döviz cinsi tanımları | 4 |
| [`STOKLAR_USER`](#stoklar_user) | Stok kartının kullanıcı tanımlı alanları | 1 |
| [`CARI_HESAPLAR_USER`](#cari_hesaplar_user) | Cari kartın kullanıcı tanımlı alanları | 1 |
| [`STOK_HAREKETLERI_USER`](#stok_hareketleri_user) | Stok hareketinin kullanıcı tanımlı alanları | 1 |
| [`VERI_TABANI_PARAMETRELERI`](#veri_tabani_parametreleri) | Firma veritabanına özel program ayarları; ikili (binary) olarak saklanır | 4 |
| [`EVRAK_GENEL_PARAMETRELERI`](#evrak_genel_parametreleri) | Evrak ekranlarının ayarları | 1 |
| [`FIRMA_TEMSILCILERI`](#firma_temsilcileri) | Firma temsilcileri | 26 |
| [`FIRMA_MALIYIL_BILGILERI`](#firma_maliyil_bilgileri) | Firmanın mali yıl bilgileri | 31 |
| [`FIRMA_MALIYIL_URETIM_PARAMETRELERI`](#firma_maliyil_uretim_parametreleri) | Mali yılın üretim parametreleri | 25 |
| [`FIRMA_MALIYIL_BEYANNAME_PARAMETRELERI`](#firma_maliyil_beyanname_parametreleri) | Mali yılın beyanname parametreleri | 18 |
| [`YASAKLI_KAYITLAR`](#yasakli_kayitlar) | Kullanıcının göremeyeceği kayıtlar | 4 |
| [`YASAKLI_VERITABANLARI`](#yasakli_veritabanlari) | Kullanıcının giremeyeceği veritabanları | 4 |
| [`mye_AttachedFiles`](#mye_attachedfiles) | Kayıtlara eklenen dosyaların adları | 4 |
| [`mye_DeletedRecords`](#mye_deletedrecords) | Silinen kayıtların yedeği | 6 |
| [`mye_ImageData`](#mye_imagedata) | Kayıtlara eklenen resimler | 4 |
| [`mye_TextData`](#mye_textdata) | Kayıtlara eklenen uzun metinler | 3 |
| [`mye_UpdatedFields`](#mye_updatedfields) | Alan bazında değişiklik geçmişi: eski ve yeni değer | 9 |
| [`mye_UserDataScheme`](#mye_userdatascheme) | Kullanıcının tablolara eklediği alanların tanımları | 14 |
| [`mye_TableFilters`](#mye_tablefilters) | Kullanıcıların kaydettiği liste filtreleri | 4 |
| [`mye_PlanImages`](#mye_planimages) | Kayıtlara eklenen plan ve kroki resimleri | 6 |
| [`mye_PlanPins`](#mye_planpins) | Plan resmi üzerindeki işaretler | 7 |

## FIRMALAR

Firma tanımları

**Birincil anahtar:** `fir_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `fir_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `fir_RECno` bulunur |
| `fir_sirano` | int |  | Firma numarası |
| `fir_unvan` | nvarchar |  | Firma ünvanı |
| `fir_unvan2` | nvarchar |  | Ünvanın ikinci satırı |
| `fir_FVergiDaire` | nvarchar |  | Vergi dairesi |
| `fir_FVergiNo` | nvarchar |  | Vergi numarası |
| `fir_web_sayfasi` | nvarchar |  | Web sitesi |
| `fir_TicSicilNo` | nvarchar |  | Ticaret sicil numarası |
| `fir_KEP_adresi` | nvarchar |  | Kayıtlı elektronik posta (KEP) adresi |
| `fir_nace_kodu` | nvarchar |  | NACE faaliyet kodu |
| `fir_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `fir_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `fir_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `fir_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `fir_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

## SUBELER

Şube tanımları

**Birincil anahtar:** `Sube_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Sube_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `Sube_RECno` bulunur |
| `Sube_no` | int |  | Şube numarası |
| `Sube_adi` | nvarchar |  | Şube adı |
| `Sube_kodu` | nvarchar |  | Şube kodu |
| `Sube_bag_firma` | int |  | Bağlı olduğu firmanın numarası |
| `sube_Cadde` | nvarchar |  | Cadde |
| `sube_Sokak` | nvarchar |  | Sokak |
| `sube_Ilce` | nvarchar |  | İlçe |
| `sube_Il` | nvarchar |  | İl |
| `sube_Mahalle` | nvarchar |  | Mahalle |
| `sube_Semt` | nvarchar |  | Semt |
| `sube_Apt_No` | nvarchar |  | Apartman numarası |
| `sube_Daire_No` | nvarchar |  | Daire numarası |
| `sube_Posta_Kodu` | nvarchar |  | Posta kodu |
| `sube_Ulke` | nvarchar |  | Ülke |
| `sube_TelNo1` | nvarchar |  | Birinci telefon numarası |
| `sube_TelNo2` | nvarchar |  | İkinci telefon numarası |
| `sube_TelFaxno` | nvarchar |  | Faks numarası |
| `sube_yetkili_email` | nvarchar |  | Yetkilinin e-posta adresi |
| `sube_muhgrupkodu` | nvarchar |  | Muhasebe grubu kodu |
| `Sube_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `Sube_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `Sube_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `Sube_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `Sube_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Sube_bag_firma` | [`FIRMALAR`](#firmalar) | fir_sirano = Sube_bag_firma |

## KULLANICILAR

Program kullanıcıları

**Birincil anahtar:** `User_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `User_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `User_RECno` bulunur |
| `User_no` | int |  | Kullanıcı numarası; tablolardaki create_user ve lastup_user alanları bunu gösterir |
| `User_name` | nvarchar |  | Kısa kullanıcı adı |
| `User_LongName` | nvarchar |  | Uzun adı |
| `User_EMail` | nvarchar |  | E-posta adresi |
| `User_Ceptel` | nvarchar |  | Cep telefonu |
| `User_pasif` | bit |  | Kullanımdan kaldırılıp kaldırılmadığı |
| `User_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `User_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `User_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `User_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `User_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

> Ana veritabanındadır (örneğin `MikroDB_V16`). Firma veritabanında aynı adla görünmüyorsa veritabanı adını da yazın: `MikroDB_V16.dbo.KULLANICILAR`.

## VERI_TABANLARI

Programa tanımlı firma veritabanları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DB_kod` | nvarchar |  | Veritabanı kodu; firma veritabanı adının son bölümüdür |

> Ana veritabanındadır.

## DOVIZ_KURLARI

Günlük döviz kurları

**Birincil anahtar:** `dov_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `dov_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `dov_RECno` bulunur |
| `dov_no` | tinyint |  | Döviz numarası; kartlardaki döviz cinsi alanları bunu gösterir |
| `dov_tarih` | datetime |  | Kur tarihi |
| `dov_fiyat1` | float |  | Döviz alış kuru |
| `dov_fiyat2` | float |  | Döviz satış kuru |
| `dov_fiyat3` | float |  | Efektif alış kuru |
| `dov_fiyat4` | float |  | Efektif satış kuru |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `dov_no` | [`KUR_ISIMLERI`](#kur_isimleri) | Kur_No = dov_no |

> Ana veritabanındadır. Bir tarihte kayıt yoksa daha önceki son kur kullanılır.

## KUR_ISIMLERI

Döviz cinsi tanımları

**Birincil anahtar:** `Kur_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Kur_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `Kur_RECno` bulunur |
| `Kur_No` | tinyint |  | Döviz numarası |
| `Kur_adi` | nvarchar |  | Döviz adı |
| `Kur_sembol` | nvarchar |  | Döviz sembolü |

> Ana veritabanındadır.

## STOKLAR_USER

Stok kartının kullanıcı tanımlı alanları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Record_uid` | uniqueidentifier |  | Ana kaydın anahtarı (v16 ve sonrası) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Record_uid` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_Guid = Record_uid |

> Diğer alanlar her kurulumda farklıdır; programda tanımlanan adlarla oluşur.

## CARI_HESAPLAR_USER

Cari kartın kullanıcı tanımlı alanları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Record_uid` | uniqueidentifier |  | Ana kaydın anahtarı (v16 ve sonrası) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Record_uid` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_Guid = Record_uid |

> Diğer alanlar her kurulumda farklıdır; programda tanımlanan adlarla oluşur.

## STOK_HAREKETLERI_USER

Stok hareketinin kullanıcı tanımlı alanları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Record_uid` | uniqueidentifier |  | Ana kaydın anahtarı (v16 ve sonrası) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Record_uid` | [`STOK_HAREKETLERI`](04-stok-hareketleri-ve-depo.md#stok_hareketleri) | sth_Guid = Record_uid |

> Diğer alanlar her kurulumda farklıdır; programda tanımlanan adlarla oluşur.

## VERI_TABANI_PARAMETRELERI

Firma veritabanına özel program ayarları; ikili (binary) olarak saklanır

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Param_id` | int |  | Ayar grubunun numarası |
| `Param_item` | int |  | Grubun parça sırası |
| `Param_size` | int |  | Parçanın boyutu |
| `Param_buf` | - |  | Ayarın ikili içeriği |

> İçerik ikili olduğu için SQL ile okunamaz; ayarlar programdan değiştirilir.

## EVRAK_GENEL_PARAMETRELERI

Evrak ekranlarının ayarları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `egp_program_no` | int |  | Ayarın ait olduğu program (menü) numarası |

## FIRMA_TEMSILCILERI

Firma temsilcileri

**Birincil anahtar:** `tms_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `tms_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası) |
| `tms_Bag_Firma_No` | int |  | Bağlı olduğu firma numarası |
| `tms_Kodu` | nvarchar |  | Temsilci kodu |
| `tms_Adi` | nvarchar |  | Temsilcinin adı |
| `tms_Soyadi` | nvarchar |  | Temsilcinin soyadı |
| `tms_Sifat` | tinyint |  | Temsilcinin sıfatı * |
| `tms_VDaire` | nvarchar |  | Vergi dairesi |
| `tms_VKimlikNo` | nvarchar |  | Vergi kimlik numarası |
| `tms_TcKimlikNo` | nvarchar |  | T.C. kimlik numarası |
| `tms_Hisse` | float |  | Ortaklık hissesi |
| `tms_TicOdaSicilNo` | nvarchar |  | Ticaret odası sicil numarası |
| `tms_Uyruk` | nvarchar |  | Uyruk |
| `tms_Email` | nvarchar |  | E-posta adresi |
| `tms_IsCadde` | nvarchar |  | İş adresinin caddesi |
| `tms_IsIlce` | nvarchar |  | İş adresinin ilçesi |
| `tms_IsIl` | nvarchar |  | İş adresinin ili |
| `tms_IsPosta_Kodu` | nvarchar |  | İş adresinin posta kodu |
| `tms_IsTelNo1 … tms_IsTelNo2` | nvarchar |  | İş telefonları |
| `tms_sozlesme_tarihi` | datetime |  | Sözleşme tarihi |
| `tms_sozlesme_no` | nvarchar |  | Sözleşme numarası |
| `tms_sozlesme_aciklama` | nvarchar |  | Sözleşmenin açıklaması |
| `tms_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `tms_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `tms_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `tms_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `tms_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `tms_Bag_Firma_No` | [`FIRMALAR`](#firmalar) | fir_sirano = tms_Bag_Firma_No |

> Ev adresi ve nüfus bilgisi alanları da vardır (`tms_Ikm…`, `tms_nuf_…`); kişisel veridir.

## FIRMA_MALIYIL_BILGILERI

Firmanın mali yıl bilgileri

**Birincil anahtar:** `fmy_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `fmy_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası) |
| `fmy_sirano` | int |  | Firma sıra numarası |
| `fmy_maliyil` | int |  | Mali yıl |
| `fmy_yevmiye_tarih` | datetime |  | Son yevmiye tarihi * |
| `fmy_evrak_ilk_tarih` | datetime |  | Evrak girilebilecek ilk tarih |
| `fmy_evrak_son_tarih` | datetime |  | Evrak girilebilecek son tarih |
| `fmy_faiz_orani1 … fmy_faiz_orani12` | float |  | Ay ay faiz oranları |
| `fmy_firma_muh_kodu` | nvarchar |  | Firmanın muhasebe hesabı * |
| `fmy_stopaj_orani` | float |  | Stopaj oranı |
| `fmy_kdv_orani` | float |  | KDV oranı |
| `fmy_satistevkifatmuhkodu` | nvarchar |  | Satış KDV tevkifatı hesabı |
| `fmy_alistevkifatmuhkodu` | nvarchar |  | Alış KDV tevkifatı hesabı |
| `fmy_karyuvarlamamuhkodu` | nvarchar |  | Yuvarlama kârı hesabı |
| `fmy_zararyuvarlamamuhkodu` | nvarchar |  | Yuvarlama zararı hesabı |
| `fmy_otvmuhkodu` | nvarchar |  | ÖTV hesabı |
| `fmy_oivmuhkodu` | nvarchar |  | ÖİV hesabı |
| `fmy_damgapulumuhkodu` | nvarchar |  | Damga pulu hesabı |
| `fmy_yansitma_hesaplari1 … fmy_yansitma_hesaplari14` | nvarchar |  | Yansıtma hesapları |
| `fmy_alis_irs_mal_bed_muhkodu` | nvarchar |  | Faturası gelmemiş alış irsaliyelerinin mal bedeli hesabı |
| `fmy_satis_irs_mal_bed_muhkodu` | nvarchar |  | Faturası kesilmemiş satış irsaliyelerinin mal bedeli hesabı |
| `fmy_alacaksenedireeskontmuhkodu` | nvarchar |  | Alacak senedi reeskont hesabı |
| `fmy_borcsenedireeskontmuhkodu` | nvarchar |  | Borç senedi reeskont hesabı |
| `fmy_arge_gider_hesapkodu` | nvarchar |  | AR-GE gider hesabı |
| `fmy_pazarlama_gider_hesapkodu` | nvarchar |  | Pazarlama gider hesabı |
| `fmy_yonetim_gider_hesapkodu` | nvarchar |  | Genel yönetim gider hesabı |
| `fmy_finansman_gider_hesapkodu` | nvarchar |  | Finansman gider hesabı |
| `fmy_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `fmy_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `fmy_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `fmy_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `fmy_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `fmy_sirano` | [`FIRMALAR`](#firmalar) | fir_sirano = fmy_sirano |

> Tabloda 152 alan vardır; başlıca alanlar yazıldı. E-beyanname kullanıcı adı ve şifresi de bu tablodadır; tabloyu olduğu gibi dışa aktarmayın.

## FIRMA_MALIYIL_URETIM_PARAMETRELERI

Mali yılın üretim parametreleri

**Birincil anahtar:** `fmu_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `fmu_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası) |
| `fmu_sirano` | int |  | Firma sıra numarası |
| `fmu_maliyil` | int |  | Mali yıl |
| `fmu_dig_isim_1` | nvarchar |  | 1. direkt işçilik kaleminin adı * |
| `fmu_dig_tutar_1_0 … fmu_dig_tutar_1_12` | float |  | 1. direkt işçilik kaleminin aylık tutarları; 0 devir * |
| `fmu_dig_birikim_muhkodu_1` | nvarchar |  | 1. direkt işçilik kaleminin birikim hesabı * |
| `fmu_gug_isim_1` | nvarchar |  | 1. genel üretim gideri kaleminin adı |
| `fmu_gug_tutar_1_0 … fmu_gug_tutar_1_12` | float |  | 1. genel üretim gideri kaleminin aylık tutarları; 0 devir * |
| `fmu_gug_birikim_muhkodu_1` | nvarchar |  | 1. genel üretim gideri kaleminin birikim hesabı |
| `fmu_dfgeneluretimyansitmamuhkodu1 … fmu_dfgeneluretimyansitmamuhkodu5` | nvarchar |  | Genel üretim gideri yansıtma hesapları |
| `fmu_dfdirektiscilikyansitmamuhkodu1 … fmu_dfdirektiscilikyansitmamuhkodu5` | nvarchar |  | Direkt işçilik yansıtma hesapları |
| `fmu_dfstokbirikimmuhkodu` | nvarchar |  | Stok birikim hesabı |
| `fmu_dfstokyansitmamuhkodu` | nvarchar |  | Stok yansıtma hesabı |
| `fmu_dfhizmetbirikimmuhkodu` | nvarchar |  | Hizmet birikim hesabı |
| `fmu_dfhizmetyansitmamuhkodu` | nvarchar |  | Hizmet yansıtma hesabı |
| `fmu_dfyarimamulmuhkodu` | nvarchar |  | Yarı mamul hesabı |
| `fmu_ilkmadde_gider_hesapkodu` | nvarchar |  | İlk madde ve malzeme gider hesabı |
| `fmu_iscilik_gider_hesapkodu` | nvarchar |  | İşçilik gider hesabı |
| `fmu_geneluretim_gider_hesapkodu` | nvarchar |  | Genel üretim gider hesabı |
| `fmu_hizmeturetim_gider_hesapkodu` | nvarchar |  | Hizmet üretim gider hesabı |
| `fmu_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `fmu_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `fmu_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `fmu_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `fmu_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `fmu_sirano` | [`FIRMALAR`](#firmalar) | fir_sirano = fmu_sirano |

> Tabloda 317 alan vardır. 2 ile 5 arasındaki kalemlerin alanları aynı yapıdadır: `fmu_gug_isim_2`, `fmu_gug_tutar_2_0` gibi.

## FIRMA_MALIYIL_BEYANNAME_PARAMETRELERI

Mali yılın beyanname parametreleri

**Birincil anahtar:** `fmyb_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `fmyb_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası) |
| `fmyb_sirano` | int |  | Firma sıra numarası |
| `fmyb_maliyil` | int |  | Mali yıl |
| `fmyb_kdv_hesap_sekli` | tinyint |  | KDV'nin hesaplama şekli * |
| `fmyb_kdv_normal_matrah_vergi1 … fmyb_kdv_normal_matrah_vergi4` | tinyint |  | Normal matrah satırlarının vergi oranı numaraları |
| `fmyb_kdv_tevk_matrah_vergi1 … fmyb_kdv_tevk_matrah_vergi4` | tinyint |  | Tevkifatlı matrah satırlarının vergi oranı numaraları |
| `fmyb_kdv_isl_tev_hesap_kodu1 … fmyb_kdv_isl_tev_hesap_kodu4` | nvarchar |  | Tevkifatlı işlemlerin hesapları |
| `fmyb_kdv_kismi_ist_matheskod1` | nvarchar |  | 1. kısmi istisna satırının matrah hesabı |
| `fmyb_kdv_kismi_ist_yukkdvkod1` | nvarchar |  | 1. kısmi istisna satırının yüklenilen KDV hesabı |
| `fmyb_kdv_tam_ist_matheskod1` | nvarchar |  | 1. tam istisna satırının matrah hesabı |
| `fmyb_kdv_tam_ist_yukkdvkod1` | nvarchar |  | 1. tam istisna satırının yüklenilen KDV hesabı |
| `fmyb_kdv_diger_ist_matheskod1` | nvarchar |  | 1. diğer istisna satırının matrah hesabı |
| `fmyb_kdv_diger_ist_yukkdvkod1` | nvarchar |  | 1. diğer istisna satırının yüklenilen KDV hesabı |
| `fmyb_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `fmyb_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `fmyb_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `fmyb_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `fmyb_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `fmyb_sirano` | [`FIRMALAR`](#firmalar) | fir_sirano = fmyb_sirano |

> Tabloda 239 alan vardır. İstisna satırları 1'den 10'a kadar aynı yapıda sürer.

## YASAKLI_KAYITLAR

Kullanıcının göremeyeceği kayıtlar

**Birincil anahtar:** `yk_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `yk_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `yk_kullanicino` | int |  | Kullanıcı numarası |
| `yk_tablono` | smallint |  | Tablo numarası |
| `yk_kayitid` | uniqueidentifier |  | Yasaklı kaydın anahtarı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `yk_kullanicino` | [`KULLANICILAR`](#kullanicilar) | `User_no = yk_kullanicino` |

## YASAKLI_VERITABANLARI

Kullanıcının giremeyeceği veritabanları

**Birincil anahtar:** `yv_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `yv_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `yv_kullanici_no` | int |  | Kullanıcı numarası |
| `yv_tablono` | smallint |  | Tablo numarası |
| `yv_kayitid` | uniqueidentifier |  | Yasaklı kaydın anahtarı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `yv_kullanici_no` | [`KULLANICILAR`](#kullanicilar) | `User_no = yv_kullanici_no` |

## mye_AttachedFiles

Kayıtlara eklenen dosyaların adları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TableID` | int |  | Kaydın ait olduğu tablonun numarası |
| `Record_uid` | uniqueidentifier |  | İlgili kaydın anahtarı |
| `AttachmentNo` | int |  | Ek dosyanın numarası |
| `FileName` | nvarchar |  | Dosya adı |

## mye_DeletedRecords

Silinen kayıtların yedeği

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `KeyField` | int |  | Satır numarası |
| `TableID` | int |  | Kaydın ait olduğu tablonun numarası |
| `Record_uid` | uniqueidentifier |  | İlgili kaydın anahtarı |
| `del_user` | int |  | Silen kullanıcının numarası |
| `del_date` | datetime |  | Silinme tarihi |
| `del_buffer` | image |  | Silinen kaydın ikili verisi |

## mye_ImageData

Kayıtlara eklenen resimler

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TableID` | int |  | Kaydın ait olduğu tablonun numarası |
| `Record_uid` | uniqueidentifier |  | İlgili kaydın anahtarı |
| `ImageID` | int |  | Resim numarası |
| `Data` | image |  | Saklanan veri |

## mye_TextData

Kayıtlara eklenen uzun metinler

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TableID` | int |  | Kaydın ait olduğu tablonun numarası |
| `Record_uid` | uniqueidentifier |  | İlgili kaydın anahtarı |
| `Data` | nvarchar |  | Saklanan veri |

## mye_UpdatedFields

Alan bazında değişiklik geçmişi: eski ve yeni değer

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `KeyField` | int |  | Satır numarası |
| `TableID` | int |  | Kaydın ait olduğu tablonun numarası |
| `Record_uid` | uniqueidentifier |  | İlgili kaydın anahtarı |
| `FieldType` | int |  | Alan tipi |
| `FieldName` | nvarchar |  | Alan adı |
| `upd_user` | int |  | Değiştiren kullanıcının numarası |
| `upd_date` | datetime |  | Değişiklik tarihi |
| `upd_olddata` | nvarchar |  | Eski değer |
| `upd_newdata` | nvarchar |  | Yeni değer |

## mye_UserDataScheme

Kullanıcının tablolara eklediği alanların tanımları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TableID` | int |  | Kaydın ait olduğu tablonun numarası |
| `FieldOrder` | int |  | Alanın sırası |
| `FieldName` | nvarchar |  | Alan adı |
| `DisplayName` | nvarchar |  | Ekranda görünen ad |
| `FieldType` | tinyint |  | Alan tipi |
| `FieldLength` | int |  | Alan uzunluğu |
| `DecimalLength` | int |  | Ondalık basamak sayısı |
| `LookUpKind` | tinyint |  | Seçim listesinin türü |
| `LookUpTable` | int |  | Seçim listesinin tablosu |
| `LookUpField` | nvarchar |  | Seçim listesinin alanı |
| `LookUpChoose` | nvarchar |  | Sabit seçenekler |
| `LookUpMultiSelect` | bit |  | Çoklu seçim yapılabiliyorsa 1 |
| `LookUpString` | nvarchar |  | Seçim listesinin sorgu metni |
| `GroupName` | nvarchar |  | Alan grubunun adı |

## mye_TableFilters

Kullanıcıların kaydettiği liste filtreleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `UserID` | int |  | Kullanıcı numarası |
| `TableID` | int |  | Kaydın ait olduğu tablonun numarası |
| `FilterStr` | nvarchar |  | Filtre metni |
| `FilterStream` | image |  | Filtrenin ikili verisi |

## mye_PlanImages

Kayıtlara eklenen plan ve kroki resimleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `pi_TableID` | int |  | Kaydın ait olduğu tablonun numarası |
| `pi_Record_uid` | uniqueidentifier |  | İlgili kaydın anahtarı |
| `pi_image` | image |  | Resim verisi |
| `pi_leftmargin` | int |  | Sol kenar boşluğu |
| `pi_topmargin` | int |  | Üst kenar boşluğu |
| `pi_zoom` | int |  | Yakınlaştırma oranı |

## mye_PlanPins

Plan resmi üzerindeki işaretler

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `pp_TableID` | int |  | Kaydın ait olduğu tablonun numarası |
| `pp_Record_uid` | uniqueidentifier |  | İlgili kaydın anahtarı |
| `pp_order` | int |  | Sıra |
| `pp_pointx` | int |  | Yatay konum |
| `pp_pointy` | int |  | Dikey konum |
| `pp_color` | int |  | Renk |
| `pp_con_Record_uid` | uniqueidentifier |  | İşaretin gösterdiği kaydın anahtarı |

# Firma, Kullanıcı ve Genel Tanımlar Modülü

[← Ana sayfa](../README.md) · 11 tablo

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
| `User_pasif` | - |  | Kullanımdan kaldırılıp kaldırılmadığı |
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

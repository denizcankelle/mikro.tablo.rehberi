# Muhasebe Modülü

[← Ana sayfa](../README.md) · 5 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`MUHASEBE_HESAP_PLANI`](#muhasebe_hesap_plani) | Hesap planı | 16 |
| [`MUHASEBE_FISLERI`](#muhasebe_fisleri) | Muhasebe fişlerinin satırları; ayrı bir başlık tablosu yoktur | 36 |
| [`MUHASEBE_FIS_DETAYLARI`](#muhasebe_fis_detaylari) | Muhasebe fişi satırlarının e-defter ve belge ayrıntıları | 11 |
| [`SORUMLULUK_MERKEZLERI`](#sorumluluk_merkezleri) | Sorumluluk (maliyet) merkezleri | 3 |
| [`PROJELER`](#projeler) | Proje kartları | 18 |

## MUHASEBE_HESAP_PLANI

Hesap planı

**Birincil anahtar:** `muh_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `muh_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `muh_RECno` bulunur |
| `muh_hesap_kod` | nvarchar |  | Hesap kodu; seviyeler nokta ile ayrılır (120.01.001 gibi) |
| `muh_hesap_isim1` | nvarchar |  | Hesap adı |
| `muh_hesap_isim2` | nvarchar |  | Hesabın ikinci adı |
| `muh_hesap_tip` | tinyint |  | Hesabın türü (ana hesap, muavin gibi) |
| `muh_doviz_cinsi` | tinyint |  | Döviz cinsi |
| `muh_kurfarki_fl` | bit |  | Kur farkı hesaplanıyorsa 1 |
| `muh_sorum_merk` | tinyint |  | Sorumluluk merkezi girişinin zorunlu olup olmadığı |
| `muh_kilittarihi` | datetime |  | Bu tarihe kadar kayıt girişi kapalıdır |
| `muh_grupkodu` | nvarchar |  | Hesap grubu kodu |
| `muh_proje_detayi` | tinyint |  | Proje ayrıntısı izlenip izlenmediği |
| `muh_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `muh_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `muh_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `muh_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `muh_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

## MUHASEBE_FISLERI

Muhasebe fişlerinin satırları; ayrı bir başlık tablosu yoktur

**Birincil anahtar:** `fis_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `fis_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `fis_RECno` bulunur |
| `fis_firmano` | int |  | Firma numarası |
| `fis_subeno` | int |  | Şube numarası |
| `fis_maliyil` | int |  | Mali yıl |
| `fis_tarih` | datetime |  | Fiş tarihi |
| `fis_sira_no` | int |  | Fişin gün içindeki sıra numarası |
| `fis_tur` | tinyint |  | Fişin türü: 0 mahsup, 1 tahsil, 2 tediye, 3 açılış, 4 kapanış |
| `fis_hesap_kod` | nvarchar |  | Hesap kodu |
| `fis_satir_no` | int |  | Satır numarası |
| `fis_aciklama1` | nvarchar |  | Açıklama |
| `fis_meblag0` | float |  | Ana döviz (TL) tutarı; artı değer borç, eksi değer alacaktır |
| `fis_meblag1` | float |  | Alternatif döviz tutarı |
| `fis_meblag2` | float |  | Hesabın kendi dövizi cinsinden tutar |
| `fis_meblag3` | float |  | Stok hesaplarında birinci birim cinsinden miktar |
| `fis_meblag4` | float |  | Stok hesaplarında ikinci birim cinsinden miktar |
| `fis_meblag5` | float |  | Stok hesaplarında üçüncü birim cinsinden miktar |
| `fis_meblag6` | float |  | Stok hesaplarında dördüncü birim cinsinden miktar |
| `fis_sorumluluk_kodu` | nvarchar |  | Sorumluluk merkezi kodu |
| `fis_proje_kodu` | nvarchar |  | Proje kodu |
| `fis_ticari_tip` | tinyint |  | Fişi oluşturan kaydın türü: 0 yok, 1 stok hareketi, 2 cari hareket, 3 sipariş, 4 bordro gibi |
| `fis_ticari_uid` | uniqueidentifier |  | Fişi oluşturan ticari kaydın anahtarı |
| `fis_kurfarkifl` | bit |  | Kur farkı satırıysa 1 |
| `fis_ticari_evraktip` | tinyint |  | Fişi oluşturan evrakın türü |
| `fis_tic_evrak_seri` | nvarchar |  | Fişi oluşturan evrakın serisi |
| `fis_tic_evrak_sira` | int |  | Fişi oluşturan evrakın sıra numarası |
| `fis_tic_belgeno` | nvarchar |  | Fişi oluşturan evrakın belge numarası |
| `fis_tic_belgetarihi` | datetime |  | Fişi oluşturan evrakın belge tarihi |
| `fis_yevmiye_no` | int |  | Yevmiye numarası |
| `fis_katagori` | tinyint |  | Fişin kategorisi |
| `fis_evrak_DBCno` | smallint |  | Fişi oluşturan evrakın veritabanı numarası |
| `fis_fmahsup_tipi` | tinyint |  | Mahsup fişinin alt türü |
| `fis_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `fis_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `fis_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `fis_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `fis_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `fis_hesap_kod` | [`MUHASEBE_HESAP_PLANI`](#muhasebe_hesap_plani) | muh_hesap_kod = fis_hesap_kod |
| `fis_sorumluluk_kodu` | [`SORUMLULUK_MERKEZLERI`](#sorumluluk_merkezleri) | som_kod = fis_sorumluluk_kodu |
| `fis_proje_kodu` | [`PROJELER`](#projeler) | pro_kodu = fis_proje_kodu |

> Borç ve alacak için ayrı alan yoktur. `fis_meblag0 > 0` borç, `fis_meblag0 < 0` alacaktır; dengeli bir fişte toplam sıfırdır.

> Bir fişi firma, mali yıl, `fis_tarih`, `fis_tur` ve `fis_sira_no` birlikte tanımlar.

## MUHASEBE_FIS_DETAYLARI

Muhasebe fişi satırlarının e-defter ve belge ayrıntıları

**Birincil anahtar:** `mfd_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `mfd_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `mfd_RECno` bulunur |
| `mfd_evraktip` | tinyint |  | Belge türü |
| `mfd_evrak_seri` | nvarchar |  | Belge serisi |
| `mfd_evrak_sira` | int |  | Belge sıra numarası |
| `mfd_cariunvan` | nvarchar |  | Karşı tarafın ünvanı |
| `mfd_belgeno` | nvarchar |  | Belge numarası |
| `mfd_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `mfd_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `mfd_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `mfd_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `mfd_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

## SORUMLULUK_MERKEZLERI

Sorumluluk (maliyet) merkezleri

**Birincil anahtar:** `som_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `som_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `som_RECno` bulunur |
| `som_kod` | nvarchar |  | Sorumluluk merkezi kodu |
| `som_isim` | nvarchar |  | Sorumluluk merkezi adı |

## PROJELER

Proje kartları

**Birincil anahtar:** `pro_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `pro_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `pro_RECno` bulunur |
| `pro_kodu` | nvarchar |  | Proje kodu |
| `pro_adi` | nvarchar |  | Proje adı |
| `pro_musterikodu` | nvarchar |  | Projenin müşterisi |
| `pro_sormerkodu` | nvarchar |  | Sorumluluk merkezi kodu |
| `pro_bolgekodu` | nvarchar |  | Bölge kodu |
| `pro_sektorkodu` | nvarchar |  | Sektör kodu |
| `pro_grupkodu` | nvarchar |  | Proje grubu kodu |
| `pro_muh_kod_artikeli` | nvarchar |  | Muhasebe artikel kodu |
| `pro_baslangic_tarihi` | datetime |  | Başlangıç tarihi |
| `pro_bitis_tarihi` | datetime |  | Bitiş tarihi |
| `pro_durumu` | tinyint |  | Projenin durumu |
| `pro_aciklama` | nvarchar |  | Açıklama |
| `pro_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `pro_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `pro_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `pro_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `pro_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `pro_musterikodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = pro_musterikodu |
| `pro_sormerkodu` | [`SORUMLULUK_MERKEZLERI`](#sorumluluk_merkezleri) | som_kod = pro_sormerkodu |

# Dış Ticaret, Servis ve Bakım Modülü

[← Ana sayfa](../README.md) · 7 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`ITHALAT_DOSYALARI`](#ithalat_dosyalari) | İthalat dosyaları | 11 |
| [`IHRACAT_DOSYALARI`](#ihracat_dosyalari) | İhracat dosyaları | 3 |
| [`BAKIM_HAREKETLERI`](#bakim_hareketleri) | Servis ve bakım işlemlerinin kayıtları | 10 |
| [`BAKIM_KABUL_HAREKETLERI`](#bakim_kabul_hareketleri) | Servise kabul edilen cihazlar | 7 |
| [`BAKIM_SOZLESME_HAREKETLERI`](#bakim_sozlesme_hareketleri) | Bakım sözleşmeleri | 4 |
| [`BAKIM_SARFIYATLARI`](#bakim_sarfiyatlari) | Bakımda kullanılan malzeme ve işçilikler | 3 |
| [`CIHAZ_HAREKETLERI`](#cihaz_hareketleri) | Seri numaralı ürünlerin stok hareketleriyle bağı | 2 |

## ITHALAT_DOSYALARI

İthalat dosyaları

**Birincil anahtar:** `ith_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ith_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `ith_RECno` bulunur |
| `ith_kodu` | nvarchar |  | Dosya kodu |
| `ith_ismi` | nvarchar |  | Dosya adı |
| `ith_GGB_tarihi` | datetime |  | Gümrük giriş beyannamesinin tarihi |
| `ith_Araci_CariKodu` | nvarchar |  | Aracının cari kodu |
| `ith_dovizcinsi` | tinyint |  | Döviz cinsi |
| `ith_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `ith_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `ith_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `ith_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `ith_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

## IHRACAT_DOSYALARI

İhracat dosyaları

**Birincil anahtar:** `ihr_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ihr_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `ihr_RECno` bulunur |
| `ihr_GCB_Tarihi` | datetime |  | Gümrük çıkış beyannamesinin tarihi |
| `ihr_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |

## BAKIM_HAREKETLERI

Servis ve bakım işlemlerinin kayıtları

**Birincil anahtar:** `bkm_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `bkm_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `bkm_RECno` bulunur |
| `bkm_tarihi` | datetime |  | İşlem tarihi |
| `bkm_evrakno_seri` | nvarchar |  | Evrak serisi |
| `bkm_evrakno_sira` | int |  | Evrak sıra numarası |
| `bkm_stok_hizmet_kodu` | nvarchar |  | Stok veya hizmet kodu |
| `bkm_tuketici_kodu` | nvarchar |  | Son kullanıcının kodu |
| `bkm_ekip_kodu` | nvarchar |  | Servis ekibinin kodu |
| `bkm_aciklama` | nvarchar |  | Açıklama |
| `bkm_belge_tarihi` | datetime |  | Belge tarihi |
| `bkm_teslim_alinma_tarihi` | datetime |  | Cihazın teslim alındığı tarih |

## BAKIM_KABUL_HAREKETLERI

Servise kabul edilen cihazlar

**Birincil anahtar:** `bkmkb_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `bkmkb_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `bkmkb_RECno` bulunur |
| `bkmkb_tarihi` | datetime |  | Kabul tarihi |
| `bkmkb_evrakno_seri` | nvarchar |  | Evrak serisi |
| `bkmkb_evrakno_sira` | int |  | Evrak sıra numarası |
| `bkmkb_depono` | int |  | Depo numarası |
| `bkmkb_tuketici_kodu` | nvarchar |  | Son kullanıcının kodu |
| `bkmkb_aciklama` | nvarchar |  | Açıklama |

## BAKIM_SOZLESME_HAREKETLERI

Bakım sözleşmeleri

**Birincil anahtar:** `bsoz_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `bsoz_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `bsoz_RECno` bulunur |
| `bsoz_stok_kodu` | nvarchar |  | Stok kodu |
| `bsoz_cari_kodu` | nvarchar |  | Cari kodu |
| `bsoz_tarihi` | datetime |  | Sözleşme tarihi |

## BAKIM_SARFIYATLARI

Bakımda kullanılan malzeme ve işçilikler

**Birincil anahtar:** `bsrf_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `bsrf_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `bsrf_RECno` bulunur |
| `bsrf_StokKodu` | nvarchar |  | Kullanılan stokun kodu |
| `bsrf_Miktar` | float |  | Miktar |

## CIHAZ_HAREKETLERI

Seri numaralı ürünlerin stok hareketleriyle bağı

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ChHar_SeriNo` | nvarchar |  | Seri numarası |
| `ChHar_master_uid` | uniqueidentifier |  | Ait olduğu stok hareketinin anahtarı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ChHar_master_uid` | [`STOK_HAREKETLERI`](04-stok-hareketleri-ve-depo.md#stok_hareketleri) | sth_Guid = ChHar_master_uid |

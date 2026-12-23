# Dış Ticaret, Servis ve Bakım Modülü

[← Ana sayfa](../README.md) · 3 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`ITHALAT_DOSYALARI`](#ithalat_dosyalari) | İthalat dosyaları | 19 |
| [`IHRACAT_DOSYALARI`](#ihracat_dosyalari) | İhracat dosyaları | 4 |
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
| `ith_GGB_no` | nvarchar |  | Gümrük giriş beyannamesinin numarası |
| `ith_ulkekodu` | nvarchar |  | Ülke kodu |
| `ith_gumrukkodu` | nvarchar |  | Gümrük idaresinin kodu |
| `ith_gumrukmusaviri` | nvarchar |  | Gümrük müşaviri |
| `ith_teslimsekli` | - |  | Teslim şekli |
| `ith_odemesekli` | tinyint |  | Ödeme şekli |
| `ith_nakliyeci` | nvarchar |  | Nakliyeci |
| `ith_Akreditif` | nvarchar |  | Akreditif bilgisi |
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
| `ihr_GCB_No` | nvarchar |  | Gümrük çıkış beyannamesinin numarası |
| `ihr_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |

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

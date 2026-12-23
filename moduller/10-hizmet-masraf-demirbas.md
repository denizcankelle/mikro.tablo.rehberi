# Hizmet, Masraf ve Demirbaş Modülü

[← Ana sayfa](../README.md) · 3 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`HIZMET_HESAPLARI`](#hizmet_hesaplari) | Alınan ve satılan hizmetlerin kartları | 19 |
| [`MASRAF_HESAPLARI`](#masraf_hesaplari) | Gider ve masraf kartları | 16 |
| [`DEMIRBASLAR`](#demirbaslar) | Demirbaş kartları | 2 |

## HIZMET_HESAPLARI

Alınan ve satılan hizmetlerin kartları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `hiz_kod` | nvarchar |  | Hizmet kodu |
| `hiz_isim` | nvarchar |  | Hizmet adı |
| `hiz_sat_muh_kod` | nvarchar |  | Satışların muhasebe hesap kodu |
| `hiz_mal_muh_kod` | nvarchar |  | Maliyetin muhasebe hesap kodu |
| `hiz_tip` | tinyint |  | Hizmetin türü |
| `hiz_doviz_cinsi` | tinyint |  | Döviz cinsi |
| `hiz_birim_ad` | nvarchar |  | Birim adı |
| `hiz_yabanci_isim` | nvarchar |  | Yabancı dildeki adı |
| `hiz_KDV` | - |  | KDV bilgisi |
| `hiz_fiyat` | float |  | Birim fiyat |
| `hiz_sat_iade_muh_kod` | nvarchar |  | Satış iadelerinin muhasebe hesap kodu |
| `hiz_grupkod` | nvarchar |  | Hizmet grubu kodu |
| `hiz_sinifkod` | nvarchar |  | Hizmet sınıfı kodu |
| `hiz_tipkod` | nvarchar |  | Hizmet tipi kodu |
| `hiz_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `hiz_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `hiz_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `hiz_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `hiz_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `hiz_sat_muh_kod` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | muh_hesap_kod = hiz_sat_muh_kod |

> Hizmet hareketleri `CARI_HESAP_HAREKETLERI` tablosunda `cha_cari_cins = 3` veya `cha_kasa_hizmet = 3` koşuluyla bulunur.

## MASRAF_HESAPLARI

Gider ve masraf kartları

**Birincil anahtar:** `his_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `his_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `his_RECno` bulunur |
| `his_kod` | nvarchar |  | Masraf kodu |
| `his_isim` | nvarchar |  | Masraf adı |
| `his_muhkod` | nvarchar |  | Muhasebe hesap kodu |
| `his_dovcinsi` | tinyint |  | Döviz cinsi |
| `his_yabanci_isim` | nvarchar |  | Yabancı dildeki adı |
| `his_KDV` | - |  | KDV bilgisi |
| `his_birim_ad` | nvarchar |  | Birim adı |
| `his_grupkod` | nvarchar |  | Masraf grubu kodu |
| `his_sinifkod` | nvarchar |  | Masraf sınıfı kodu |
| `his_tipkod` | nvarchar |  | Masraf tipi kodu |
| `his_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `his_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `his_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `his_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `his_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `his_muhkod` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | muh_hesap_kod = his_muhkod |

> Masraf hareketleri `CARI_HESAP_HAREKETLERI` tablosunda 5 (gider) cinsiyle bulunur.

## DEMIRBASLAR

Demirbaş kartları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `dem_kod` | nvarchar |  | Demirbaş kodu |
| `dem_isim` | nvarchar |  | Demirbaş adı |

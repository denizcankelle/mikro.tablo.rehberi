# Hizmet, Masraf ve Demirbaş Modülü

[← Ana sayfa](../README.md) · 6 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`HIZMET_HESAPLARI`](#hizmet_hesaplari) | Alınan ve satılan hizmetlerin kartları | 23 |
| [`MASRAF_HESAPLARI`](#masraf_hesaplari) | Gider ve masraf kartları | 18 |
| [`DEMIRBASLAR`](#demirbaslar) | Demirbaş kartları | 32 |
| [`DONEMLERE_YAYILAN_HIZMETLER`](#donemlere_yayilan_hizmetler) | Gelecek dönemlere yayılan gelir ve giderler | 30 |
| [`DEMIRBAS_GRUPLARI`](#demirbas_gruplari) | Demirbaş grupları | 8 |
| [`DEMIRBAS_MALIYIL_TANIMLARI`](#demirbas_maliyil_tanimlari) | Demirbaşın mali yıla göre değer ve amortisman bilgileri | 20 |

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
| `hiz_KDV` | tinyint |  | KDV bilgisi |
| `hiz_fiyat` | float |  | Birim fiyat |
| `hiz_sat_iade_muh_kod` | nvarchar |  | Satış iadelerinin muhasebe hesap kodu |
| `hiz_grupkod` | nvarchar |  | Hizmet grubu kodu |
| `hiz_sinifkod` | nvarchar |  | Hizmet sınıfı kodu |
| `hiz_tipkod` | nvarchar |  | Hizmet tipi kodu |
| `hiz_isk_grup` | nvarchar |  | İskonto grubu kodu |
| `hiz_muh_sat_isk_kod` | nvarchar |  | Satış iskontosu hesabı |
| `hiz_ilavemasmuhkod` | nvarchar |  | İlave masraf hesabı |
| `hiz_operasyon_suresi` | int |  | Hizmetin süresi * |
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
| `his_KDV` | tinyint |  | KDV bilgisi |
| `his_birim_ad` | nvarchar |  | Birim adı |
| `his_grupkod` | nvarchar |  | Masraf grubu kodu |
| `his_sinifkod` | nvarchar |  | Masraf sınıfı kodu |
| `his_tipkod` | nvarchar |  | Masraf tipi kodu |
| `his_kkeg_muhkod` | nvarchar |  | Kanunen kabul edilmeyen gider hesabı |
| `his_ilavemasmuhkod` | nvarchar |  | İlave masraf hesabı |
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
| `dem_aciklama` | nvarchar |  | Açıklama |
| `dem_firmano` | int |  | Firma numarası |
| `dem_subeno` | int |  | Şube numarası |
| `dem_grupkodu` | nvarchar |  | Demirbaş grubu kodu |
| `dem_miktar` | float |  | Miktar |
| `dem_birim` | nvarchar |  | Birim adı |
| `dem_doviz_cinsi` | tinyint |  | Alış tutarının döviz cinsi |
| `dem_tutar` | float |  | Alış tutarı, ana para birimiyle |
| `dem_tutar_alternatif` | float |  | Alış tutarı, alternatif para birimiyle |
| `dem_tutar_orjinal` | float |  | Alış tutarı, belgenin para birimiyle |
| `dem_fatura_tarihi` | datetime |  | Alış faturasının tarihi |
| `dem_fatura_seri` | nvarchar |  | Alış faturasının serisi |
| `dem_fatura_sira` | int |  | Alış faturasının sıra numarası |
| `dem_amortip` | tinyint |  | Amortisman yöntemi * |
| `dem_amortoran` | float |  | Amortisman oranı |
| `dem_faydaliOmur_kodu` | nvarchar |  | Faydalı ömür kodu |
| `dem_kistas_fl` | bit |  | Kıst amortisman uygulanıyorsa 1 |
| `dem_muh_kodu` | nvarchar |  | Demirbaşın muhasebe hesabı |
| `dem_birik_amort_muh` | nvarchar |  | Birikmiş amortisman hesabı |
| `dem_amorgider_muhkod` | nvarchar |  | Amortisman gideri hesabı |
| `dem_satis_kar_muhkod` | nvarchar |  | Demirbaş satış kârı hesabı |
| `dem_satis_zarar_muhk` | nvarchar |  | Demirbaş satış zararı hesabı |
| `dem_amort_masraf_kodu` | nvarchar |  | Amortismanın masraf kodu |
| `dem_zimmetyeri` | nvarchar |  | Demirbaşın bulunduğu yer |
| `dem_zimmetcaripers` | nvarchar |  | Demirbaşın zimmetli olduğu kişi |
| `dem_SrmmMrkKodu` | nvarchar |  | Sorumluluk merkezi kodu |
| `dem_ProjeKodu` | nvarchar |  | Proje kodu |
| `dem_aracplaka` | nvarchar |  | Demirbaş araçsa plakası |
| `dem_ufrstutar` | float |  | UFRS'ye göre tutar |
| `dem_ufrsamortoran` | float |  | UFRS'ye göre amortisman oranı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `dem_grupkodu` | [`DEMIRBAS_GRUPLARI`](#demirbas_gruplari) | grp_kod = dem_grupkodu |
| `dem_SrmmMrkKodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = dem_SrmmMrkKodu |
| `dem_ProjeKodu` | [`PROJELER`](08-muhasebe.md#projeler) | pro_kodu = dem_ProjeKodu |
| `dem_muh_kodu` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | muh_hesap_kod = dem_muh_kodu |

## DONEMLERE_YAYILAN_HIZMETLER

Gelecek dönemlere yayılan gelir ve giderler

**Birincil anahtar:** `dyh_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `dyh_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası) |
| `dyh_kodu` | nvarchar |  | Kayıt kodu |
| `dyh_ismi` | nvarchar |  | Kayıt adı |
| `dyh_aciklama` | nvarchar |  | Açıklama |
| `dyh_tipi` | tinyint |  | Kaydın tipi; gider veya gelir ayrımı * |
| `dyh_firmano` | int |  | Firma numarası |
| `dyh_subeno` | int |  | Şube numarası |
| `dyh_tipkod` | nvarchar |  | Tip kodu |
| `dyh_sinifkod` | nvarchar |  | Sınıf kodu |
| `dyh_grupkod` | nvarchar |  | Grup kodu |
| `dyh_carikodu` | nvarchar |  | İlgili cari |
| `dyh_belgeno` | nvarchar |  | Belge numarası |
| `dyh_baslangictarihi` | datetime |  | Yayılmanın başladığı tarih |
| `dyh_bitistarihi` | datetime |  | Yayılmanın bittiği tarih |
| `dyh_dovizcinsi` | tinyint |  | Tutarın döviz cinsi |
| `dyh_tutari` | float |  | Dönemlere yayılacak toplam tutar |
| `dyh_kdvpntr` | tinyint |  | Vergi (KDV) oranının sıra numarası |
| `dyh_stopajfonpntr` | tinyint |  | Stopaj oranının sıra numarası |
| `dyh_muhkod1 … dyh_muhkod2` | nvarchar |  | Muhasebe hesapları |
| `dyh_hizmetmasrafkodu` | nvarchar |  | Hizmet veya masraf kodu |
| `dyh_dagitimanahtarkodu` | nvarchar |  | Dağıtım anahtarı kodu |
| `dyh_projekodu` | nvarchar |  | Proje kodu |
| `dyh_srmmrkkodu` | nvarchar |  | Sorumluluk merkezi kodu |
| `dyh_hesaplamatipi` | tinyint |  | Tutarın dönemlere dağıtılma şekli * |
| `dyh_ufrs_tutari` | float |  | UFRS'ye göre tutar |
| `dyh_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `dyh_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `dyh_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `dyh_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `dyh_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `dyh_carikodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = dyh_carikodu |
| `dyh_projekodu` | [`PROJELER`](08-muhasebe.md#projeler) | pro_kodu = dyh_projekodu |
| `dyh_srmmrkkodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = dyh_srmmrkkodu |

## DEMIRBAS_GRUPLARI

Demirbaş grupları

**Birincil anahtar:** `grp_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `grp_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası) |
| `grp_kod` | nvarchar |  | Demirbaş grubu kodu |
| `grp_ismi` | nvarchar |  | Demirbaş grubunun adı |
| `grp_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `grp_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `grp_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `grp_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `grp_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

## DEMIRBAS_MALIYIL_TANIMLARI

Demirbaşın mali yıla göre değer ve amortisman bilgileri

**Birincil anahtar:** `amy_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `amy_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası) |
| `amy_kod` | nvarchar |  | Demirbaş kodu |
| `amy_maliyil` | int |  | Mali yıl |
| `amy_dvr_miktar` | float |  | Yıla devreden miktar |
| `amy_dvr_birikmis_amortisman` | float |  | Devreden birikmiş amortisman, ana para birimiyle |
| `amy_dvr_birikmis_amortisman_alt` | float |  | Devreden birikmiş amortisman, alternatif para birimiyle |
| `amy_dvr_birikmis_amortisman_orj` | float |  | Devreden birikmiş amortisman, demirbaşın kendi para birimiyle |
| `amy_dvr_bil_ak_dgr` | float |  | Devreden bilanço aktif değeri, ana para birimiyle |
| `amy_dvr_bil_ak_dgr_alt` | float |  | Devreden bilanço aktif değeri, alternatif para birimiyle |
| `amy_dvr_bil_ak_dgr_orj` | float |  | Devreden bilanço aktif değeri, demirbaşın kendi para birimiyle |
| `amy_dvr_ydf` | float |  | Devreden yeniden değerleme fonu, ana para birimiyle |
| `amy_dvr_hsplanmamis_amort` | float |  | Devreden hesaplanmamış amortisman, ana para birimiyle |
| `amy_yeniden_dgrlm_yok_fl1 … amy_yeniden_dgrlm_yok_fl12` | bit |  | Ay ay: o dönem yeniden değerleme yapılmayacaksa 1 |
| `amy_satilan_miktar1 … amy_satilan_miktar12` | float |  | Ay ay satılan miktar |
| `amy_amortisman_hesaplanmasin_fl1 … amy_amortisman_hesaplanmasin_fl12` | bit |  | Ay ay: o dönem amortisman hesaplanmayacaksa 1 |
| `amy_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `amy_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `amy_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `amy_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `amy_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `amy_kod` | [`DEMIRBASLAR`](#demirbaslar) | dem_kod = amy_kod |

> `_ufrs` ile biten alanlar aynı değerin UFRS'ye göre olanıdır.

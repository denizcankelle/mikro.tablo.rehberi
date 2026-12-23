# Fiyat ve Ticari Koşullar Modülü

[← Ana sayfa](../README.md) · 6 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`STOK_SATIS_FIYAT_LISTELERI`](#stok_satis_fiyat_listeleri) | Stokların satış fiyatları: liste, depo, ödeme planı ve birim bazında | 17 |
| [`STOK_SATIS_FIYAT_LISTE_TANIMLARI`](#stok_satis_fiyat_liste_tanimlari) | Satış fiyat listesi tanımları | 15 |
| [`STOK_FIYAT_DEGISIKLIKLERI`](#stok_fiyat_degisiklikleri) | Fiyat değişikliği evrakları | 16 |
| [`STOK_CARI_ISKONTO_TANIMLARI`](#stok_cari_iskonto_tanimlari) | Stok ve cari gruplarına göre iskonto tanımları | 13 |
| [`SATINALMA_SARTLARI`](#satinalma_sartlari) | Satıcılarla anlaşılan alış fiyatı ve iskontolar | 33 |
| [`SATIS_SARTLARI`](#satis_sartlari) | Müşterilerle anlaşılan satış fiyatı ve iskontolar | 15 |

## STOK_SATIS_FIYAT_LISTELERI

Stokların satış fiyatları: liste, depo, ödeme planı ve birim bazında

**Birincil anahtar:** `sfiyat_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `sfiyat_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `sfiyat_RECno` bulunur |
| `sfiyat_stokkod` | nvarchar |  | Stok kodu |
| `sfiyat_listesirano` | int |  | Fiyat listesinin sıra numarası |
| `sfiyat_deposirano` | int |  | Depo numarası; 0 bütün depolar için geçerlidir |
| `sfiyat_odemeplan` | int |  | Ödeme planı numarası; 0 peşin fiyattır |
| `sfiyat_birim_pntr` | tinyint |  | Fiyatın geçerli olduğu birimin sırası |
| `sfiyat_fiyati` | float |  | Fiyat |
| `sfiyat_doviz` | tinyint |  | Fiyatın döviz cinsi |
| `sfiyat_iskontokod` | nvarchar |  | Uygulanacak iskonto kodu |
| `sfiyat_deg_nedeni` | tinyint |  | Son fiyat değişikliğinin nedeni |
| `sfiyat_primyuzdesi` | float |  | Satıcı primi yüzdesi |
| `sfiyat_kampanyakod` | nvarchar |  | Kampanya kodu |
| `sfiyat_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `sfiyat_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `sfiyat_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `sfiyat_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `sfiyat_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `sfiyat_stokkod` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = sfiyat_stokkod |
| `sfiyat_listesirano` | [`STOK_SATIS_FIYAT_LISTE_TANIMLARI`](#stok_satis_fiyat_liste_tanimlari) | sfl_sirano = sfiyat_listesirano |
| `sfiyat_deposirano` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | dep_no = sfiyat_deposirano |
| `sfiyat_odemeplan` | [`ODEME_PLANLARI`](02-cari-hareketler.md#odeme_planlari) | odp_no = sfiyat_odemeplan |

> Fiyatın KDV dahil olup olmadığı burada değil, liste tanımındaki `sfl_kdvdahil` alanında yazar.

## STOK_SATIS_FIYAT_LISTE_TANIMLARI

Satış fiyat listesi tanımları

**Birincil anahtar:** `sfl_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `sfl_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `sfl_RECno` bulunur |
| `sfl_sirano` | int |  | Liste sıra numarası |
| `sfl_aciklama` | nvarchar |  | Liste adı |
| `sfl_fiyatuygulama` | tinyint |  | Fiyatın nasıl belirlendiği |
| `sfl_fiyatformul` | nvarchar |  | Fiyat formülü |
| `sfl_kdvdahil` | bit |  | Fiyatlar KDV dahilse 1 |
| `sfl_ilktarih` | datetime |  | Listenin geçerlilik başlangıcı |
| `sfl_sontarih` | datetime |  | Listenin geçerlilik bitişi |
| `sfl_odepluygulama` | tinyint |  | Ödeme planı uygulama biçimi |
| `sfl_odeplformul` | nvarchar |  | Ödeme planı formülü |
| `sfl_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `sfl_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `sfl_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `sfl_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `sfl_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

## STOK_FIYAT_DEGISIKLIKLERI

Fiyat değişikliği evrakları

**Birincil anahtar:** `fid_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `fid_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `fid_RECno` bulunur |
| `fid_evrak_seri_no` | nvarchar |  | Evrak serisi |
| `fid_evrak_sira_no` | int |  | Evrak sıra numarası |
| `fid_evrak_satir_no` | int |  | Satır numarası |
| `fid_tarih` | datetime |  | Değişiklik tarihi |
| `fid_stok_kod` | nvarchar |  | Stok kodu |
| `fid_fiyat_no` | int |  | Fiyat listesinin sıra numarası |
| `fid_eskifiy_tutar` | float |  | Önceki fiyat |
| `fid_yenifiy_tutar` | float |  | Yeni fiyat |
| `fid_depo_no` | int |  | Depo numarası |
| `fid_yapildi_fl` | tinyint |  | Değişikliğin uygulanıp uygulanmadığı |
| `fid_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `fid_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `fid_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `fid_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `fid_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `fid_stok_kod` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = fid_stok_kod |
| `fid_fiyat_no` | [`STOK_SATIS_FIYAT_LISTE_TANIMLARI`](#stok_satis_fiyat_liste_tanimlari) | sfl_sirano = fid_fiyat_no |

## STOK_CARI_ISKONTO_TANIMLARI

Stok ve cari gruplarına göre iskonto tanımları

**Birincil anahtar:** `isk_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `isk_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `isk_RECno` bulunur |
| `isk_stok_kod` | nvarchar |  | Stok kodu veya stok iskonto grubu |
| `isk_cari_kod` | nvarchar |  | Cari kodu veya cari iskonto grubu |
| `isk_isim` | nvarchar |  | Tanımın adı |
| `isk_uygulama_odeme_plani` | int |  | Geçerli olduğu ödeme planı |
| `isk_isk1_yuzde` | float |  | Birinci iskonto yüzdesi |
| `isk_isk2_yuzde` | float |  | İkinci iskonto yüzdesi |
| `isk_isk3_yuzde` | float |  | Üçüncü iskonto yüzdesi |
| `isk_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `isk_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `isk_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `isk_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `isk_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

## SATINALMA_SARTLARI

Satıcılarla anlaşılan alış fiyatı ve iskontolar

**Birincil anahtar:** `sas_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `sas_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `sas_RECno` bulunur |
| `sas_stok_kod` | nvarchar |  | Stok kodu |
| `sas_cari_kod` | nvarchar |  | Satıcının cari kodu |
| `sas_evrak_no_seri` | nvarchar |  | Evrak serisi |
| `sas_evrak_no_sira` | int |  | Evrak sıra numarası |
| `sas_evrak_tarih` | datetime |  | Evrak tarihi |
| `sas_belge_no` | nvarchar |  | Belge numarası |
| `sas_belge_tarih` | datetime |  | Belge tarihi |
| `sas_basla_tarih` | datetime |  | Şartın başlangıç tarihi |
| `sas_bitis_tarih` | datetime |  | Şartın bitiş tarihi |
| `sas_asgari_miktar` | float |  | En az alım miktarı |
| `sas_teslim_sure` | smallint |  | Teslim süresi (gün) |
| `sas_brut_fiyat` | float |  | İskontosuz birim fiyat |
| `sas_isk_miktar1` | float |  | 1. iskonto tutarı |
| `sas_isk_miktar2` | float |  | 2. iskonto tutarı |
| `sas_isk_miktar3` | float |  | 3. iskonto tutarı |
| `sas_isk_miktar4` | float |  | 4. iskonto tutarı |
| `sas_isk_miktar5` | float |  | 5. iskonto tutarı |
| `sas_isk_miktar6` | float |  | 6. iskonto tutarı |
| `sas_isk_yuzde1` | float |  | 1. iskonto yüzdesi |
| `sas_isk_yuzde2` | float |  | 2. iskonto yüzdesi |
| `sas_isk_yuzde3` | float |  | 3. iskonto yüzdesi |
| `sas_isk_yuzde4` | float |  | 4. iskonto yüzdesi |
| `sas_isk_yuzde5` | float |  | 5. iskonto yüzdesi |
| `sas_isk_yuzde6` | float |  | 6. iskonto yüzdesi |
| `sas_mas_miktar1` | float |  | 1. masraf tutarı |
| `sas_mas_miktar2` | float |  | 2. masraf tutarı |
| `sas_mas_miktar3` | float |  | 3. masraf tutarı |
| `sas_mas_miktar4` | float |  | 4. masraf tutarı |
| `sas_doviz_cinsi` | tinyint |  | Döviz cinsi |
| `sas_depo_no` | int |  | Geçerli olduğu depo |
| `sas_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `sas_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `sas_stok_kod` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = sas_stok_kod |
| `sas_cari_kod` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = sas_cari_kod |

## SATIS_SARTLARI

Müşterilerle anlaşılan satış fiyatı ve iskontolar

**Birincil anahtar:** `sat_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `sat_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `sat_RECno` bulunur |
| `sat_stok_kod` | nvarchar |  | Stok kodu |
| `sat_cari_kod` | nvarchar |  | Müşterinin cari kodu |
| `sat_evrakno_seri` | nvarchar |  | Evrak serisi |
| `sat_evrakno_sira` | int |  | Evrak sıra numarası |
| `sat_evrak_tarih` | datetime |  | Evrak tarihi |
| `sat_basla_tarih` | datetime |  | Şartın başlangıç tarihi |
| `sat_bitis_tarih` | datetime |  | Şartın bitiş tarihi |
| `sat_brut_fiyat` | float |  | İskontosuz birim fiyat |
| `sat_det_isk_yuzde1` | float |  | 1. satır iskontosu yüzdesi |
| `sat_det_isk_yuzde2` | float |  | 2. satır iskontosu yüzdesi |
| `sat_det_isk_yuzde3` | float |  | 3. satır iskontosu yüzdesi |
| `sat_doviz_cinsi` | - |  | Döviz cinsi |
| `sat_odeme_plan` | int |  | Ödeme planı numarası |
| `sat_depo_no` | int |  | Geçerli olduğu depo |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `sat_stok_kod` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = sat_stok_kod |
| `sat_cari_kod` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = sat_cari_kod |

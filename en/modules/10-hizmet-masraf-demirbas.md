# Services, Expenses and Fixed Assets

[← Home](../README.md) · [Türkçe](../../moduller/10-hizmet-masraf-demirbas.md) · 6 tables

| Table | Description |
|---|---|
| [`HIZMET_HESAPLARI`](#hizmet_hesaplari) | Cards of services bought and sold |
| [`MASRAF_HESAPLARI`](#masraf_hesaplari) | Expense cards |
| [`DEMIRBASLAR`](#demirbaslar) | Fixed asset cards |
| [`DONEMLERE_YAYILAN_HIZMETLER`](#donemlere_yayilan_hizmetler) | Income and expenses spread over future periods |
| [`DEMIRBAS_GRUPLARI`](#demirbas_gruplari) | Fixed asset groups |
| [`DEMIRBAS_MALIYIL_TANIMLARI`](#demirbas_maliyil_tanimlari) | Value and depreciation of fixed assets by fiscal year |

## HIZMET_HESAPLARI

Cards of services bought and sold

> Service transactions are found in `CARI_HESAP_HAREKETLERI` with `cha_cari_cins = 3` or `cha_kasa_hizmet = 3`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `hiz_kod` | nvarchar |  | Service code |
| `hiz_isim` | nvarchar |  | Service name |
| `hiz_sat_muh_kod` | nvarchar |  | G/L account code for sales |
| `hiz_mal_muh_kod` | nvarchar |  | G/L account code for costs |
| `hiz_tip` | tinyint |  | Type of service |
| `hiz_doviz_cinsi` | tinyint |  | Currency |
| `hiz_birim_ad` | nvarchar |  | Unit name |
| `hiz_yabanci_isim` | nvarchar |  | Name in a foreign language |
| `hiz_KDV` | tinyint |  | VAT information |
| `hiz_fiyat` | float |  | Unit price |
| `hiz_sat_iade_muh_kod` | nvarchar |  | G/L account code for sales returns |
| `hiz_grupkod` | nvarchar |  | Service group code |
| `hiz_sinifkod` | nvarchar |  | Service class code |
| `hiz_tipkod` | nvarchar |  | Service type code |
| `hiz_isk_grup` | nvarchar |  | Discount group code |
| `hiz_muh_sat_isk_kod` | nvarchar |  | Sales discount account |
| `hiz_ilavemasmuhkod` | nvarchar |  | Additional expense account |
| `hiz_operasyon_suresi` | int |  | Duration of the service * |
| `hiz_iptal` | bit |  | 1 if the record is canceled |
| `hiz_create_user` | smallint |  | Number of the user who created the record |
| `hiz_create_date` | datetime |  | Date and time the record was created |
| `hiz_lastup_user` | smallint |  | Number of the user who last changed the record |
| `hiz_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `hiz_sat_muh_kod` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | muh_hesap_kod = hiz_sat_muh_kod |

## MASRAF_HESAPLARI

Expense cards

> Expense transactions are found in `CARI_HESAP_HAREKETLERI` with kind 5 (expense).

**Primary key:** `his_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `his_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `his_RECno` instead |
| `his_kod` | nvarchar |  | Expense code |
| `his_isim` | nvarchar |  | Expense name |
| `his_muhkod` | nvarchar |  | G/L account code |
| `his_dovcinsi` | tinyint |  | Currency |
| `his_yabanci_isim` | nvarchar |  | Name in a foreign language |
| `his_KDV` | tinyint |  | VAT information |
| `his_birim_ad` | nvarchar |  | Unit name |
| `his_grupkod` | nvarchar |  | Expense group code |
| `his_sinifkod` | nvarchar |  | Expense class code |
| `his_tipkod` | nvarchar |  | Expense type code |
| `his_kkeg_muhkod` | nvarchar |  | Non-deductible expense account |
| `his_ilavemasmuhkod` | nvarchar |  | Additional expense account |
| `his_iptal` | bit |  | 1 if the record is canceled |
| `his_create_user` | smallint |  | Number of the user who created the record |
| `his_create_date` | datetime |  | Date and time the record was created |
| `his_lastup_user` | smallint |  | Number of the user who last changed the record |
| `his_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `his_muhkod` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | muh_hesap_kod = his_muhkod |

## DEMIRBASLAR

Fixed asset cards

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `dem_kod` | nvarchar |  | Fixed asset code |
| `dem_isim` | nvarchar |  | Fixed asset name |
| `dem_aciklama` | nvarchar |  | Description |
| `dem_firmano` | int |  | Company number |
| `dem_subeno` | int |  | Branch number |
| `dem_grupkodu` | nvarchar |  | Fixed asset group code |
| `dem_miktar` | float |  | Quantity |
| `dem_birim` | nvarchar |  | Unit name |
| `dem_doviz_cinsi` | tinyint |  | Currency of the purchase amount |
| `dem_tutar` | float |  | Purchase amount, in the main currency |
| `dem_tutar_alternatif` | float |  | Purchase amount, in the alternative currency |
| `dem_tutar_orjinal` | float |  | Purchase amount, in the document currency |
| `dem_fatura_tarihi` | datetime |  | Date of the purchase invoice |
| `dem_fatura_seri` | nvarchar |  | Series of the purchase invoice |
| `dem_fatura_sira` | int |  | Sequence number of the purchase invoice |
| `dem_amortip` | tinyint |  | Depreciation method * |
| `dem_amortoran` | float |  | Depreciation rate |
| `dem_faydaliOmur_kodu` | nvarchar |  | Useful life code |
| `dem_kistas_fl` | bit |  | 1 if pro rata depreciation is applied |
| `dem_muh_kodu` | nvarchar |  | G/L account of the asset |
| `dem_birik_amort_muh` | nvarchar |  | Accumulated depreciation account |
| `dem_amorgider_muhkod` | nvarchar |  | Depreciation expense account |
| `dem_satis_kar_muhkod` | nvarchar |  | Gain on asset sales account |
| `dem_satis_zarar_muhk` | nvarchar |  | Loss on asset sales account |
| `dem_amort_masraf_kodu` | nvarchar |  | Expense code of the depreciation |
| `dem_zimmetyeri` | nvarchar |  | Place where the asset is kept |
| `dem_zimmetcaripers` | nvarchar |  | Person the asset is assigned to |
| `dem_SrmmMrkKodu` | nvarchar |  | Responsibility center code |
| `dem_ProjeKodu` | nvarchar |  | Project code |
| `dem_aracplaka` | nvarchar |  | License plate if the asset is a vehicle |
| `dem_ufrstutar` | float |  | Amount under IFRS |
| `dem_ufrsamortoran` | float |  | Depreciation rate under IFRS |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `dem_grupkodu` | [`DEMIRBAS_GRUPLARI`](#demirbas_gruplari) | grp_kod = dem_grupkodu |
| `dem_SrmmMrkKodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = dem_SrmmMrkKodu |
| `dem_ProjeKodu` | [`PROJELER`](08-muhasebe.md#projeler) | pro_kodu = dem_ProjeKodu |
| `dem_muh_kodu` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | muh_hesap_kod = dem_muh_kodu |

## DONEMLERE_YAYILAN_HIZMETLER

Income and expenses spread over future periods

**Primary key:** `dyh_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `dyh_Guid` | uniqueidentifier |  | Record key (v16 and later) |
| `dyh_kodu` | nvarchar |  | Record code |
| `dyh_ismi` | nvarchar |  | Record name |
| `dyh_aciklama` | nvarchar |  | Description |
| `dyh_tipi` | tinyint |  | Record type; expense or income * |
| `dyh_firmano` | int |  | Company number |
| `dyh_subeno` | int |  | Branch number |
| `dyh_tipkod` | nvarchar |  | Type code |
| `dyh_sinifkod` | nvarchar |  | Class code |
| `dyh_grupkod` | nvarchar |  | Group code |
| `dyh_carikodu` | nvarchar |  | Related account |
| `dyh_belgeno` | nvarchar |  | Document number |
| `dyh_baslangictarihi` | datetime |  | Date the spread starts |
| `dyh_bitistarihi` | datetime |  | Date the spread ends |
| `dyh_dovizcinsi` | tinyint |  | Currency of the amount |
| `dyh_tutari` | float |  | Total amount to spread over the periods |
| `dyh_kdvpntr` | tinyint |  | Sequence number of the VAT rate |
| `dyh_stopajfonpntr` | tinyint |  | Sequence number of the withholding tax rate |
| `dyh_muhkod1 … dyh_muhkod2` | nvarchar |  | G/L accounts |
| `dyh_hizmetmasrafkodu` | nvarchar |  | Service or expense code |
| `dyh_dagitimanahtarkodu` | nvarchar |  | Distribution key code |
| `dyh_projekodu` | nvarchar |  | Project code |
| `dyh_srmmrkkodu` | nvarchar |  | Responsibility center code |
| `dyh_hesaplamatipi` | tinyint |  | How the amount is distributed over the periods * |
| `dyh_ufrs_tutari` | float |  | Amount under IFRS |
| `dyh_iptal` | bit |  | 1 if the record is canceled |
| `dyh_create_user` | smallint |  | Number of the user who created the record |
| `dyh_create_date` | datetime |  | Date and time the record was created |
| `dyh_lastup_user` | smallint |  | Number of the user who last changed the record |
| `dyh_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `dyh_carikodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = dyh_carikodu |
| `dyh_projekodu` | [`PROJELER`](08-muhasebe.md#projeler) | pro_kodu = dyh_projekodu |
| `dyh_srmmrkkodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = dyh_srmmrkkodu |

## DEMIRBAS_GRUPLARI

Fixed asset groups

**Primary key:** `grp_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `grp_Guid` | uniqueidentifier |  | Record key (v16 and later) |
| `grp_kod` | nvarchar |  | Fixed asset group code |
| `grp_ismi` | nvarchar |  | Fixed asset group name |
| `grp_iptal` | bit |  | 1 if the record is canceled |
| `grp_create_user` | smallint |  | Number of the user who created the record |
| `grp_create_date` | datetime |  | Date and time the record was created |
| `grp_lastup_user` | smallint |  | Number of the user who last changed the record |
| `grp_lastup_date` | datetime |  | Date and time of the last change |

## DEMIRBAS_MALIYIL_TANIMLARI

Value and depreciation of fixed assets by fiscal year

> Fields that end with `_ufrs` hold the same value under IFRS.

**Primary key:** `amy_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `amy_Guid` | uniqueidentifier |  | Record key (v16 and later) |
| `amy_kod` | nvarchar |  | Fixed asset code |
| `amy_maliyil` | int |  | Fiscal year |
| `amy_dvr_miktar` | float |  | Quantity brought forward to the year |
| `amy_dvr_birikmis_amortisman` | float |  | Accumulated depreciation brought forward, in the main currency |
| `amy_dvr_birikmis_amortisman_alt` | float |  | Accumulated depreciation brought forward, in the alternative currency |
| `amy_dvr_birikmis_amortisman_orj` | float |  | Accumulated depreciation brought forward, in the asset's own currency |
| `amy_dvr_bil_ak_dgr` | float |  | Balance sheet asset value brought forward, in the main currency |
| `amy_dvr_bil_ak_dgr_alt` | float |  | Balance sheet asset value brought forward, in the alternative currency |
| `amy_dvr_bil_ak_dgr_orj` | float |  | Balance sheet asset value brought forward, in the asset's own currency |
| `amy_dvr_ydf` | float |  | Revaluation fund brought forward, in the main currency |
| `amy_dvr_hsplanmamis_amort` | float |  | Depreciation not yet calculated, brought forward, in the main currency |
| `amy_yeniden_dgrlm_yok_fl1 … amy_yeniden_dgrlm_yok_fl12` | bit |  | Month by month: 1 if no revaluation is done in that period |
| `amy_satilan_miktar1 … amy_satilan_miktar12` | float |  | Quantity sold, month by month |
| `amy_amortisman_hesaplanmasin_fl1 … amy_amortisman_hesaplanmasin_fl12` | bit |  | Month by month: 1 if no depreciation is calculated in that period |
| `amy_iptal` | bit |  | 1 if the record is canceled |
| `amy_create_user` | smallint |  | Number of the user who created the record |
| `amy_create_date` | datetime |  | Date and time the record was created |
| `amy_lastup_user` | smallint |  | Number of the user who last changed the record |
| `amy_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `amy_kod` | [`DEMIRBASLAR`](#demirbaslar) | dem_kod = amy_kod |

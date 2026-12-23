# Services, Expenses and Fixed Assets

[← Home](../README.md) · [Türkçe](../../moduller/10-hizmet-masraf-demirbas.md) · 3 tables

| Table | Description |
|---|---|
| [`HIZMET_HESAPLARI`](#hizmet_hesaplari) | Cards of services bought and sold |
| [`MASRAF_HESAPLARI`](#masraf_hesaplari) | Expense cards |
| [`DEMIRBASLAR`](#demirbaslar) | Fixed asset cards |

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
| `hiz_KDV` | - |  | VAT information |
| `hiz_fiyat` | float |  | Unit price |
| `hiz_sat_iade_muh_kod` | nvarchar |  | G/L account code for sales returns |
| `hiz_grupkod` | nvarchar |  | Service group code |
| `hiz_sinifkod` | nvarchar |  | Service class code |
| `hiz_tipkod` | nvarchar |  | Service type code |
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
| `his_KDV` | - |  | VAT information |
| `his_birim_ad` | nvarchar |  | Unit name |
| `his_grupkod` | nvarchar |  | Expense group code |
| `his_sinifkod` | nvarchar |  | Expense class code |
| `his_tipkod` | nvarchar |  | Expense type code |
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

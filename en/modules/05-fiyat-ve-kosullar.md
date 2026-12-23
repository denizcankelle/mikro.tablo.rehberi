# Prices and Commercial Terms

[← Home](../README.md) · [Türkçe](../../moduller/05-fiyat-ve-kosullar.md) · 7 tables

| Table | Description |
|---|---|
| [`STOK_SATIS_FIYAT_LISTELERI`](#stok_satis_fiyat_listeleri) | Sales prices of items by list, warehouse, payment plan and unit |
| [`STOK_SATIS_FIYAT_LISTE_TANIMLARI`](#stok_satis_fiyat_liste_tanimlari) | Sales price list definitions |
| [`STOK_FIYAT_DEGISIKLIKLERI`](#stok_fiyat_degisiklikleri) | Price change documents |
| [`STOK_CARI_ISKONTO_TANIMLARI`](#stok_cari_iskonto_tanimlari) | Discount definitions by item and account groups |
| [`SATINALMA_SARTLARI`](#satinalma_sartlari) | Purchase prices and discounts agreed with vendors |
| [`SATIS_SARTLARI`](#satis_sartlari) | Sales prices and discounts agreed with customers |
| [`PROMOSYON_HAREKETLERI`](#promosyon_hareketleri) | Promotions applied on documents |

## STOK_SATIS_FIYAT_LISTELERI

Sales prices of items by list, warehouse, payment plan and unit

> Whether the price includes VAT is not stored here but in `sfl_kdvdahil` on the list definition.

**Primary key:** `sfiyat_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sfiyat_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `sfiyat_RECno` instead |
| `sfiyat_stokkod` | nvarchar |  | Stock code |
| `sfiyat_listesirano` | int |  | Number of the price list |
| `sfiyat_deposirano` | int |  | Warehouse number; 0 applies to all warehouses |
| `sfiyat_odemeplan` | int |  | Payment plan number; 0 is the cash price |
| `sfiyat_birim_pntr` | tinyint |  | Index of the unit the price applies to |
| `sfiyat_fiyati` | float |  | Price |
| `sfiyat_doviz` | tinyint |  | Currency of the price |
| `sfiyat_iskontokod` | nvarchar |  | Discount code to apply |
| `sfiyat_deg_nedeni` | tinyint |  | Reason for the last price change |
| `sfiyat_primyuzdesi` | float |  | Salesperson commission percentage |
| `sfiyat_kampanyakod` | nvarchar |  | Campaign code |
| `sfiyat_iptal` | bit |  | 1 if the record is canceled |
| `sfiyat_create_user` | smallint |  | Number of the user who created the record |
| `sfiyat_create_date` | datetime |  | Date and time the record was created |
| `sfiyat_lastup_user` | smallint |  | Number of the user who last changed the record |
| `sfiyat_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `sfiyat_stokkod` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = sfiyat_stokkod |
| `sfiyat_listesirano` | [`STOK_SATIS_FIYAT_LISTE_TANIMLARI`](#stok_satis_fiyat_liste_tanimlari) | sfl_sirano = sfiyat_listesirano |
| `sfiyat_deposirano` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | dep_no = sfiyat_deposirano |
| `sfiyat_odemeplan` | [`ODEME_PLANLARI`](02-cari-hareketler.md#odeme_planlari) | odp_no = sfiyat_odemeplan |

## STOK_SATIS_FIYAT_LISTE_TANIMLARI

Sales price list definitions

**Primary key:** `sfl_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sfl_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `sfl_RECno` instead |
| `sfl_sirano` | int |  | List number |
| `sfl_aciklama` | nvarchar |  | List name |
| `sfl_fiyatuygulama` | tinyint |  | How the price is determined |
| `sfl_fiyatformul` | nvarchar |  | Price formula |
| `sfl_kdvdahil` | bit |  | 1 if prices include VAT |
| `sfl_ilktarih` | datetime |  | Start date of the list |
| `sfl_sontarih` | datetime |  | End date of the list |
| `sfl_odepluygulama` | tinyint |  | How the payment plan is applied |
| `sfl_odeplformul` | nvarchar |  | Payment plan formula |
| `sfl_iptal` | bit |  | 1 if the record is canceled |
| `sfl_create_user` | smallint |  | Number of the user who created the record |
| `sfl_create_date` | datetime |  | Date and time the record was created |
| `sfl_lastup_user` | smallint |  | Number of the user who last changed the record |
| `sfl_lastup_date` | datetime |  | Date and time of the last change |

## STOK_FIYAT_DEGISIKLIKLERI

Price change documents

**Primary key:** `fid_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `fid_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `fid_RECno` instead |
| `fid_evrak_seri_no` | nvarchar |  | Document series |
| `fid_evrak_sira_no` | int |  | Document sequence number |
| `fid_evrak_satir_no` | int |  | Line number |
| `fid_tarih` | datetime |  | Date of the change |
| `fid_stok_kod` | nvarchar |  | Stock code |
| `fid_fiyat_no` | int |  | Number of the price list |
| `fid_eskifiy_tutar` | float |  | Previous price |
| `fid_yenifiy_tutar` | float |  | New price |
| `fid_depo_no` | int |  | Warehouse number |
| `fid_yapildi_fl` | tinyint |  | Whether the change has been applied |
| `fid_belge_no` | nvarchar |  | Document number |
| `fid_belge_tarih` | datetime |  | Document date |
| `fid_evrak_tarih` | datetime |  | Document date |
| `fid_eskifiy_doviz` | tinyint |  | Currency of the previous price |
| `fid_yenifiy_doviz` | tinyint |  | Currency of the new price |
| `fid_eskifiy_opno` | int |  | Payment plan of the previous price |
| `fid_eski_karorani` | float |  | Previous profit margin |
| `fid_yeni_karorani` | float |  | New profit margin |
| `fid_birim_pntr` | tinyint |  | Unit index |
| `fid_iptal` | bit |  | 1 if the record is canceled |
| `fid_create_user` | smallint |  | Number of the user who created the record |
| `fid_create_date` | datetime |  | Date and time the record was created |
| `fid_lastup_user` | smallint |  | Number of the user who last changed the record |
| `fid_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fid_stok_kod` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = fid_stok_kod |
| `fid_fiyat_no` | [`STOK_SATIS_FIYAT_LISTE_TANIMLARI`](#stok_satis_fiyat_liste_tanimlari) | sfl_sirano = fid_fiyat_no |

## STOK_CARI_ISKONTO_TANIMLARI

Discount definitions by item and account groups

**Primary key:** `isk_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `isk_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `isk_RECno` instead |
| `isk_stok_kod` | nvarchar |  | Stock code or stock discount group |
| `isk_cari_kod` | nvarchar |  | Account code or account discount group |
| `isk_isim` | nvarchar |  | Name of the definition |
| `isk_uygulama_odeme_plani` | int |  | Payment plan it applies to |
| `isk_isk1_yuzde` | float |  | First discount percentage |
| `isk_isk2_yuzde` | float |  | Second discount percentage |
| `isk_isk3_yuzde` | float |  | Third discount percentage |
| `isk_isk4_yuzde` | float |  | Discount percentage 4 |
| `isk_isk5_yuzde` | float |  | Discount percentage 5 |
| `isk_isk6_yuzde` | float |  | Discount percentage 6 |
| `isk_mas1_yuzde` | float |  | Expense percentage 1 |
| `isk_mas2_yuzde` | float |  | Expense percentage 2 |
| `isk_mas3_yuzde` | float |  | Expense percentage 3 |
| `isk_mas4_yuzde` | float |  | Expense percentage 4 |
| `isk_iptal` | bit |  | 1 if the record is canceled |
| `isk_create_user` | smallint |  | Number of the user who created the record |
| `isk_create_date` | datetime |  | Date and time the record was created |
| `isk_lastup_user` | smallint |  | Number of the user who last changed the record |
| `isk_lastup_date` | datetime |  | Date and time of the last change |

## SATINALMA_SARTLARI

Purchase prices and discounts agreed with vendors

**Primary key:** `sas_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sas_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `sas_RECno` instead |
| `sas_stok_kod` | nvarchar |  | Stock code |
| `sas_cari_kod` | nvarchar |  | Account code of the vendor |
| `sas_belge_tarih` | datetime |  | Document date |
| `sas_basla_tarih` | datetime |  | Start date of the terms |
| `sas_bitis_tarih` | datetime |  | End date of the terms |
| `sas_asgari_miktar` | float |  | Minimum purchase quantity |
| `sas_teslim_sure` | smallint |  | Delivery time (days) |
| `sas_brut_fiyat` | float |  | Unit price before discounts |
| `sas_isk_miktar1` | float |  | Amount of discount 1 |
| `sas_isk_miktar2` | float |  | Amount of discount 2 |
| `sas_isk_miktar3` | float |  | Amount of discount 3 |
| `sas_isk_miktar4` | float |  | Amount of discount 4 |
| `sas_isk_miktar5` | float |  | Amount of discount 5 |
| `sas_isk_miktar6` | float |  | Amount of discount 6 |
| `sas_isk_yuzde1` | float |  | Discount percentage 1 |
| `sas_isk_yuzde2` | float |  | Discount percentage 2 |
| `sas_isk_yuzde3` | float |  | Discount percentage 3 |
| `sas_isk_yuzde4` | float |  | Discount percentage 4 |
| `sas_isk_yuzde5` | float |  | Discount percentage 5 |
| `sas_isk_yuzde6` | float |  | Discount percentage 6 |
| `sas_mas_miktar1` | float |  | Amount of expense 1 |
| `sas_mas_miktar2` | float |  | Amount of expense 2 |
| `sas_mas_miktar3` | float |  | Amount of expense 3 |
| `sas_mas_miktar4` | float |  | Amount of expense 4 |
| `sas_depo_no` | int |  | Warehouse it applies to |
| `sas_net_alis_kdvli` | float |  | Unit price after discounts, including VAT |
| `sas_mas_yuzde1` | float |  | First expense percentage |
| `sas_iptal` | bit |  | 1 if the record is canceled |
| `sas_create_date` | datetime |  | Date and time the record was created |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `sas_stok_kod` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = sas_stok_kod |
| `sas_cari_kod` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = sas_cari_kod |

## SATIS_SARTLARI

Sales prices and discounts agreed with customers

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sat_stok_kod` | nvarchar |  | Stock code |
| `sat_cari_kod` | nvarchar |  | Account code of the customer |
| `sat_basla_tarih` | datetime |  | Start date of the terms |
| `sat_bitis_tarih` | datetime |  | End date of the terms |
| `sat_brut_fiyat` | float |  | Unit price before discounts |
| `sat_doviz_cinsi` | - |  | Currency |
| `sat_odeme_plan` | int |  | Payment plan number |
| `sat_depo_no` | int |  | Warehouse it applies to |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `sat_stok_kod` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = sat_stok_kod |
| `sat_cari_kod` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = sat_cari_kod |

## PROMOSYON_HAREKETLERI

Promotions applied on documents

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `prh_evrak_kaynak` | tinyint |  | Source of the document |
| `prh_evrak_cins` | tinyint |  | Kind of document |
| `prh_sth_evraktip` | tinyint |  | Type of the document the promotion was applied to |
| `prh_sth_evrakno_seri` | nvarchar |  | Series of the document the promotion was applied to |
| `prh_sth_evrakno_sira` | int |  | Sequence number of the document the promotion was applied to |

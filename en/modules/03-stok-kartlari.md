# Stock Cards

[← Home](../README.md) · [Türkçe](../../moduller/03-stok-kartlari.md) · 24 tables

| Table | Description |
|---|---|
| [`STOKLAR`](#stoklar) | Stock cards: item names, units, tax, group and accounting information |
| [`BARKOD_TANIMLARI`](#barkod_tanimlari) | Barcodes of stock items; an item can have several barcodes |
| [`STOK_ANA_GRUPLARI`](#stok_ana_gruplari) | Stock main group definitions |
| [`STOK_ALT_GRUPLARI`](#stok_alt_gruplari) | Stock subgroup definitions |
| [`STOK_KATEGORILERI`](#stok_kategorileri) | Stock category definitions |
| [`STOK_MARKALARI`](#stok_markalari) | Brand definitions |
| [`STOK_URETICILERI`](#stok_ureticileri) | Manufacturer definitions |
| [`STOK_REYONLARI`](#stok_reyonlari) | Department definitions |
| [`STOK_SEKTORLERI`](#stok_sektorleri) | Sector definitions; used on both account and stock cards |
| [`STOK_AMBALAJLARI`](#stok_ambalajlari) | Packaging definitions |
| [`STOK_MODEL_TANIMLARI`](#stok_model_tanimlari) | Model definitions |
| [`STOK_YILSEZON_TANIMLARI`](#stok_yilsezon_tanimlari) | Year and season definitions |
| [`STOK_ANAHAMMADDELERI`](#stok_anahammaddeleri) | Main raw material definitions |
| [`STOK_RENK_TANIMLARI`](#stok_renk_tanimlari) | Color chart definitions; one definition holds several colors |
| [`STOK_BEDEN_TANIMLARI`](#stok_beden_tanimlari) | Size set definitions; one definition holds several sizes |
| [`STOK_MUHASEBE_GRUPLARI`](#stok_muhasebe_gruplari) | Stock accounting groups; let you maintain G/L account codes in one place |
| [`STOK_PAKET_TANIMLARI`](#stok_paket_tanimlari) | Packages made up of items sold together |
| [`STOK_KALITE_KONTROL_TANIMLARI`](#stok_kalite_kontrol_tanimlari) | Quality control criteria definitions |
| [`STOK_SERINO_TANIMLARI`](#stok_serino_tanimlari) | Cards of items and devices tracked by serial number |
| [`PARTILOT`](#partilot) | Batch and lot cards |
| [`STOK_ALTERNATIFLERI`](#stok_alternatifleri) | Items that can substitute for another item |
| [`ASORTI_TANIMLARI`](#asorti_tanimlari) | Assortment (color and size distribution) definitions |
| [`RAKIP_STOKLAR`](#rakip_stoklar) | Monitored competitor products |
| [`RAKIP_STOK_DEPO_DETAYLARI`](#rakip_stok_depo_detaylari) | Details of competitor items by warehouse |

## STOKLAR

Stock cards: item names, units, tax, group and accounting information

> Quantity on hand is not stored on the card; it is found by summing `STOK_HAREKETLERI`.

> The VAT rate is not on the card; `sto_perakende_vergi` and `sto_toptan_vergi` hold the tax index. The program's `fn_VergiYuzde` function returns the rate.

**Primary key:** `sto_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sto_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `sto_RECno` instead |
| `sto_kod` | nvarchar |  | Stock code; movement, order, barcode and price tables link through this code |
| `sto_isim` | nvarchar |  | Stock name |
| `sto_kisa_ismi` | nvarchar |  | Short name |
| `sto_yabanci_isim` | nvarchar |  | Name in a foreign language |
| `sto_sat_cari_kod` | nvarchar |  | Account code of the main vendor of the item |
| `sto_cins` | tinyint |  | Kind of stock item (merchandise, raw material, finished product, etc.) * |
| `sto_doviz_cinsi` | tinyint |  | Currency of the card |
| `sto_detay_takip` | tinyint |  | Detail tracking: 0 none, 3 serial number; 1 and 2 are batch and lot tracking |
| `sto_birim1_ad` | nvarchar |  | Name of unit 1 |
| `sto_birim2_ad` | nvarchar |  | Name of unit 2 |
| `sto_birim3_ad` | nvarchar |  | Name of unit 3 |
| `sto_birim4_ad` | nvarchar |  | Name of unit 4 |
| `sto_birim1_katsayi` | float |  | Conversion factor of unit 1 to the base unit; its sign gives the direction of conversion |
| `sto_birim2_katsayi` | float |  | Conversion factor of unit 2 to the base unit; its sign gives the direction of conversion |
| `sto_birim3_katsayi` | float |  | Conversion factor of unit 3 to the base unit; its sign gives the direction of conversion |
| `sto_birim4_katsayi` | float |  | Conversion factor of unit 4 to the base unit; its sign gives the direction of conversion |
| `sto_birim1_agirlik` | float |  | Weight of unit 1 |
| `sto_birim2_agirlik` | float |  | Weight of unit 2 |
| `sto_birim3_agirlik` | float |  | Weight of unit 3 |
| `sto_birim4_agirlik` | float |  | Weight of unit 4 |
| `sto_birim1_en` | float |  | Width of the first unit |
| `sto_birim1_boy` | float |  | Length of the first unit |
| `sto_birim1_yukseklik` | float |  | Height of the first unit |
| `sto_birim1_dara` | float |  | Tare of the first unit |
| `sto_muh_kod` | nvarchar |  | Stock G/L account for purchases |
| `sto_muh_Iade_kod` | nvarchar |  | G/L account for purchase returns |
| `sto_muh_sat_muh_kod` | nvarchar |  | G/L account for domestic sales |
| `sto_muh_satIadmuhkod` | nvarchar |  | G/L account for sales returns |
| `sto_muh_sat_isk_kod` | nvarchar |  | G/L account for sales discounts |
| `sto_muh_aIiskmuhkod` | nvarchar |  | G/L account for purchase discounts |
| `sto_muh_satmalmuhkod` | nvarchar |  | G/L account for cost of goods sold |
| `sto_yurtdisi_satmuhk` | nvarchar |  | G/L account for export sales |
| `sto_ilavemasmuhkod` | nvarchar |  | G/L account for additional expenses |
| `sto_karorani` | float |  | Profit margin |
| `sto_min_stok` | float |  | Minimum stock quantity |
| `sto_siparis_stok` | float |  | Reorder level |
| `sto_max_stok` | float |  | Maximum stock quantity |
| `sto_ver_sip_birim` | tinyint |  | Index of the unit used on purchase orders |
| `sto_al_sip_birim` | tinyint |  | Index of the unit used on sales orders |
| `sto_siparis_sure` | smallint |  | Procurement lead time (days) |
| `sto_perakende_vergi` | tinyint |  | Index of the tax applied to retail sales; not the rate itself |
| `sto_toptan_vergi` | tinyint |  | Index of the tax applied to wholesale sales; not the rate itself |
| `sto_yer_kod` | nvarchar |  | Storage location (shelf) code in the warehouse |
| `sto_elk_etk_tipi` | tinyint |  | Electronic label type |
| `sto_raf_etiketli` | tinyint |  | Whether there is a shelf label |
| `sto_etiket_bas` | tinyint |  | Whether its label will be printed |
| `sto_satis_dursun` | tinyint |  | Whether sales are suspended |
| `sto_siparis_dursun` | tinyint |  | Whether ordering is suspended |
| `sto_malkabul_dursun` | tinyint |  | Whether goods receipt is suspended |
| `sto_iskon_yapilamaz` | bit |  | 1 if no discount is allowed |
| `sto_tasfiyede` | bit |  | 1 if the item is being cleared out |
| `sto_kategori_kodu` | nvarchar |  | Category code |
| `sto_urun_sorkod` | nvarchar |  | Code of the person responsible for the item |
| `sto_altgrup_kod` | nvarchar |  | Subgroup code |
| `sto_anagrup_kod` | nvarchar |  | Main group code |
| `sto_uretici_kodu` | nvarchar |  | Manufacturer code |
| `sto_sektor_kodu` | nvarchar |  | Sector code |
| `sto_reyon_kodu` | nvarchar |  | Department code |
| `sto_muhgrup_kodu` | nvarchar |  | Stock accounting group code |
| `sto_ambalaj_kodu` | nvarchar |  | Packaging code |
| `sto_marka_kodu` | nvarchar |  | Brand code |
| `sto_beden_kodu` | nvarchar |  | Code of the size definition |
| `sto_renk_kodu` | nvarchar |  | Code of the color definition |
| `sto_model_kodu` | nvarchar |  | Model code |
| `sto_sezon_kodu` | nvarchar |  | Year and season code |
| `sto_hammadde_kodu` | nvarchar |  | Main raw material code |
| `sto_prim_kodu` | nvarchar |  | Commission code |
| `sto_kalkon_kodu` | nvarchar |  | Quality control code |
| `sto_paket_kodu` | nvarchar |  | Package code |
| `sto_bedenli_takip` | bit |  | 1 if tracked by size |
| `sto_renkDetayli` | bit |  | 1 if tracked by color |
| `sto_miktarondalikli_fl` | bit |  | 1 if decimal quantities are allowed |
| `sto_pasif_fl` | bit |  | 1 if the card is no longer in use |
| `sto_eksiyedusebilir_fl` | bit |  | 1 if stock may go negative |
| `sto_GtipNo` | nvarchar |  | Customs tariff (GTIP) number |
| `sto_puan` | float |  | Points earned per sale |
| `sto_komisyon_hzmkodu` | nvarchar |  | Code of the service the commission is posted to |
| `sto_komisyon_orani` | float |  | Commission rate |
| `sto_otvuygulama` | tinyint |  | How special consumption tax (OTV) is applied |
| `sto_otvtutar` | float |  | Special consumption tax (OTV) amount or rate |
| `sto_otvliste` | tinyint |  | Special consumption tax (OTV) list |
| `sto_garanti_sure` | smallint |  | Warranty period |
| `sto_garanti_sure_tipi` | tinyint |  | Unit of the warranty period |
| `sto_standartmaliyet` | float |  | Standard cost |
| `sto_kasa_tarti_fl` | bit |  | 1 if weighed at the checkout |
| `sto_maxiskonto_orani` | float |  | Highest discount rate allowed |
| `sto_oto_barkod_kod_yapisi` | nvarchar |  | Code structure of automatically generated barcodes |
| `sto_Tevkifat_turu` | tinyint |  | Type of VAT withholding |
| `sto_SKT_fl` | bit |  | 1 if the expiry date is tracked |
| `sto_RafOmru` | smallint |  | Shelf life (days) |
| `sto_webe_gonderilecek_fl` | bit |  | 1 if the item will be sent to the online store |
| `sto_resim_url` | nvarchar |  | Address of the item picture |
| `sto_RECno` | int |  | Row number of the record (v15 only) |
| `sto_special1` | nvarchar |  | First custom field; integrations use it to leave a marker |
| `sto_special2` | nvarchar |  | Second custom field |
| `sto_special3` | nvarchar |  | Third custom field |
| `sto_birim2_en` | float |  | Width of unit 2 |
| `sto_birim3_en` | float |  | Width of unit 3 |
| `sto_birim4_en` | float |  | Width of unit 4 |
| `sto_birim2_boy` | float |  | Length of unit 2 |
| `sto_birim3_boy` | float |  | Length of unit 3 |
| `sto_birim4_boy` | float |  | Length of unit 4 |
| `sto_birim2_yukseklik` | float |  | Height of unit 2 |
| `sto_birim3_yukseklik` | float |  | Height of unit 3 |
| `sto_birim4_yukseklik` | float |  | Height of unit 4 |
| `sto_birim2_dara` | float |  | Tare of unit 2 |
| `sto_birim3_dara` | float |  | Tare of unit 3 |
| `sto_birim4_dara` | float |  | Tare of unit 4 |
| `sto_yatirimtesmuhkod` | nvarchar |  | G/L account for purchases with an investment incentive |
| `sto_depsatmuhkod` | nvarchar |  | G/L account for inter-warehouse sales |
| `sto_depsatmalmuhkod` | nvarchar |  | Cost account for inter-warehouse sales |
| `sto_bagortsatmuhkod` | nvarchar |  | G/L account for sales to affiliates |
| `sto_bagortsatIadmuhkod` | nvarchar |  | G/L account for sales returns from affiliates |
| `sto_bagortsatIskmuhkod` | nvarchar |  | G/L account for discounts on sales to affiliates |
| `sto_bagortsatmalmuhkod` | nvarchar |  | Cost account for sales to affiliates |
| `sto_satfiyfarkmuhkod` | nvarchar |  | G/L account for sales price differences |
| `sto_yurtdisisatmalmuhkod` | nvarchar |  | Cost account for export sales |
| `sto_sifirbedsatmalmuhkod` | nvarchar |  | Cost account for free-of-charge sales |
| `sto_ufrsfark_kod` | nvarchar |  | IFRS difference code of the stock account |
| `sto_iade_ufrsfark_kod` | nvarchar |  | IFRS difference code for purchase returns |
| `sto_yurticisat_ufrsfark_kod` | nvarchar |  | IFRS difference code for domestic sales |
| `sto_satiade_ufrsfark_kod` | nvarchar |  | IFRS difference code for sales returns |
| `sto_satisk_ufrsfark_kod` | nvarchar |  | IFRS difference code for sales discounts |
| `sto_alisk_ufrsfark_kod` | nvarchar |  | IFRS difference code for purchase discounts |
| `sto_satmal_ufrsfark_kod` | nvarchar |  | IFRS difference code for cost of goods sold |
| `sto_yurtdisisat_ufrsfark_kod` | nvarchar |  | IFRS difference code for export sales |
| `sto_ilavemas_ufrsfark_kod` | nvarchar |  | IFRS difference code for additional expenses |
| `sto_degerdusuklugu_ufrs_kod` | nvarchar |  | IFRS code for inventory impairment |
| `sto_uretimmaliyet_ufrsfark_kod` | nvarchar |  | IFRS difference code for production cost |
| `sto_uretimkapasite_ufrsfark_kod` | nvarchar |  | IFRS difference code for idle production capacity |
| `sto_siparis_gun1` | bit |  | 1 if orders can be placed on the first day of the week; the field repeats for each day up to 7 |
| `sto_malkabul_gun1` | bit |  | 1 if goods can be received on the first day of the week; the field repeats for each day up to 7 |
| `sto_alt_grup_no` | smallint |  | Subgroup number |
| `sto_pozisyonbayrak_kodu` | nvarchar |  | Position flag code |
| `sto_mkod_artik` | nvarchar |  | Accounting assignment code |
| `sto_prim_orani` | float |  | Sales commission rate |
| `sto_otvbirimi` | tinyint |  | Index of the unit on which special consumption tax (OTV) is calculated |
| `sto_otv_tevkifat_turu` | tinyint |  | Type of special consumption tax (OTV) withholding |
| `sto_oivuygulama` | tinyint |  | How special communication tax (OIV) is applied |
| `sto_oivtutar` | float |  | Special communication tax (OIV) amount or rate |
| `sto_oivturu` | tinyint |  | Type of special communication tax (OIV) |
| `sto_oivvergipntr` | tinyint |  | Index of the special communication tax (OIV) |
| `sto_iplik_Ne_no` | float |  | Yarn count (Ne) |
| `sto_kanban_kasa_miktari` | float |  | Quantity in the kanban container |
| `sto_zraporu_stoku_fl` | bit |  | 1 if it is the collective stock card used when posting Z reports |
| `sto_detay_takibinde_depo_kontrolu_fl` | bit |  | 1 if the warehouse is also checked in batch and serial tracking |
| `sto_tamamlayici_kodu` | nvarchar |  | Complementary item code |
| `sto_oto_barkod_acma_sekli` | tinyint |  | How a barcode is generated automatically when the card is created |
| `sto_KasaIskontoOrani` | float |  | Discount rate applied at the checkout |
| `sto_KasaIskontoTutari` | float |  | Discount amount applied at the checkout |
| `sto_KasadaTaksitlenebilir_fl` | bit |  | 1 if it can be sold in installments at the checkout |
| `sto_gelirpayi` | float |  | Revenue share rate |
| `sto_giderkodu` | nvarchar |  | Related expense code |
| `sto_terazi_SKT` | smallint |  | Shelf life sent to the scale (days) |
| `sto_halrusumyudesi` | float |  | Wholesale produce market fee percentage |
| `sto_min_stok_belirleme_gun` | smallint |  | Number of days used to calculate the minimum stock |
| `sto_sip_stok_belirleme_gun` | smallint |  | Number of days used to calculate the reorder level |
| `sto_max_stok_belirleme_gun` | smallint |  | Number of days used to calculate the maximum stock |
| `sto_sev_bel_opr_degerlendime_fl` | bit |  | 1 if it is considered in shipping document operations * |
| `sto_iptal` | bit |  | 1 if the record is canceled |
| `sto_create_user` | smallint |  | Number of the user who created the record |
| `sto_create_date` | datetime |  | Date and time the record was created |
| `sto_lastup_user` | smallint |  | Number of the user who last changed the record |
| `sto_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `sto_anagrup_kod` | [`STOK_ANA_GRUPLARI`](#stok_ana_gruplari) | san_kod = sto_anagrup_kod |
| `sto_altgrup_kod` | [`STOK_ALT_GRUPLARI`](#stok_alt_gruplari) | sta_kod = sto_altgrup_kod and sta_ana_grup_kod = sto_anagrup_kod |
| `sto_kategori_kodu` | [`STOK_KATEGORILERI`](#stok_kategorileri) | ktg_kod = sto_kategori_kodu |
| `sto_marka_kodu` | [`STOK_MARKALARI`](#stok_markalari) | mrk_kod = sto_marka_kodu |
| `sto_uretici_kodu` | [`STOK_URETICILERI`](#stok_ureticileri) | urt_kod = sto_uretici_kodu |
| `sto_reyon_kodu` | [`STOK_REYONLARI`](#stok_reyonlari) | ryn_kod = sto_reyon_kodu |
| `sto_sektor_kodu` | [`STOK_SEKTORLERI`](#stok_sektorleri) | sktr_kod = sto_sektor_kodu |
| `sto_ambalaj_kodu` | [`STOK_AMBALAJLARI`](#stok_ambalajlari) | amb_kod = sto_ambalaj_kodu |
| `sto_model_kodu` | [`STOK_MODEL_TANIMLARI`](#stok_model_tanimlari) | mdl_kodu = sto_model_kodu |
| `sto_sezon_kodu` | [`STOK_YILSEZON_TANIMLARI`](#stok_yilsezon_tanimlari) | ysn_kodu = sto_sezon_kodu |
| `sto_renk_kodu` | [`STOK_RENK_TANIMLARI`](#stok_renk_tanimlari) | rnk_kodu = sto_renk_kodu |
| `sto_beden_kodu` | [`STOK_BEDEN_TANIMLARI`](#stok_beden_tanimlari) | bdn_kodu = sto_beden_kodu |
| `sto_sat_cari_kod` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = sto_sat_cari_kod |
| `sto_muh_kod` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | muh_hesap_kod = sto_muh_kod |

## BARKOD_TANIMLARI

Barcodes of stock items; an item can have several barcodes

**Primary key:** `bar_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `bar_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `bar_RECno` instead |
| `bar_kodu` | nvarchar |  | Barcode |
| `bar_stokkodu` | nvarchar |  | Stock item the barcode belongs to |
| `bar_partikodu` | nvarchar |  | Batch code |
| `bar_lotno` | int |  | Lot number |
| `bar_serino_veya_bagkodu` | nvarchar |  | Serial number or bundle code |
| `bar_barkodtipi` | tinyint |  | Barcode type (EAN13, EAN8, etc.) |
| `bar_icerigi` | tinyint |  | What the barcode identifies |
| `bar_birimpntr` | tinyint |  | Index of the stock unit the barcode belongs to |
| `bar_master` | bit |  | 1 if it is the main barcode of the item |
| `bar_bedenpntr` | tinyint |  | Size index |
| `bar_renkpntr` | tinyint |  | Color index |
| `bar_baglantitipi` | tinyint |  | Type of record the barcode is linked to |
| `bar_asortitanimkodu` | nvarchar |  | Code of the assortment definition |
| `bar_RECno` | int |  | Row number of the record (v15 only) |
| `bar_harrecid_dbcno` | smallint |  | Database number of the movement the barcode is linked to (v15 only) |
| `bar_harrecid_recno` | int |  | Number of the movement the barcode is linked to (v15 only) |
| `bar_iptal` | bit |  | 1 if the record is canceled |
| `bar_create_user` | smallint |  | Number of the user who created the record |
| `bar_create_date` | datetime |  | Date and time the record was created |
| `bar_lastup_user` | smallint |  | Number of the user who last changed the record |
| `bar_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `bar_stokkodu` | [`STOKLAR`](#stoklar) | sto_kod = bar_stokkodu |

## STOK_ANA_GRUPLARI

Stock main group definitions

**Primary key:** `san_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `san_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `san_RECno` instead |
| `san_kod` | nvarchar |  | Main group code |
| `san_isim` | nvarchar |  | Main group name |
| `san_iptal` | bit |  | 1 if the record is canceled |
| `san_create_user` | smallint |  | Number of the user who created the record |
| `san_create_date` | datetime |  | Date and time the record was created |
| `san_lastup_user` | smallint |  | Number of the user who last changed the record |
| `san_lastup_date` | datetime |  | Date and time of the last change |

## STOK_ALT_GRUPLARI

Stock subgroup definitions

**Primary key:** `sta_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sta_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `sta_RECno` instead |
| `sta_kod` | nvarchar |  | Subgroup code |
| `sta_isim` | nvarchar |  | Subgroup name |
| `sta_ana_grup_kod` | nvarchar |  | Code of the main group it belongs to |
| `sta_iptal` | bit |  | 1 if the record is canceled |
| `sta_create_user` | smallint |  | Number of the user who created the record |
| `sta_create_date` | datetime |  | Date and time the record was created |
| `sta_lastup_user` | smallint |  | Number of the user who last changed the record |
| `sta_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `sta_ana_grup_kod` | [`STOK_ANA_GRUPLARI`](#stok_ana_gruplari) | san_kod = sta_ana_grup_kod |

## STOK_KATEGORILERI

Stock category definitions

**Primary key:** `ktg_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ktg_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `ktg_RECno` instead |
| `ktg_kod` | nvarchar |  | Category code |
| `ktg_isim` | nvarchar |  | Category name |
| `ktg_aciklama` | nvarchar |  | Category description |

## STOK_MARKALARI

Brand definitions

**Primary key:** `mrk_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `mrk_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `mrk_RECno` instead |
| `mrk_kod` | nvarchar |  | Brand code |
| `mrk_ismi` | nvarchar |  | Brand name |
| `mrk_iptal` | bit |  | 1 if the record is canceled |
| `mrk_create_user` | smallint |  | Number of the user who created the record |
| `mrk_create_date` | datetime |  | Date and time the record was created |
| `mrk_lastup_user` | smallint |  | Number of the user who last changed the record |
| `mrk_lastup_date` | datetime |  | Date and time of the last change |

## STOK_URETICILERI

Manufacturer definitions

**Primary key:** `urt_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `urt_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `urt_RECno` instead |
| `urt_kod` | nvarchar |  | Manufacturer code |
| `urt_ismi` | nvarchar |  | Manufacturer name |
| `urt_iptal` | bit |  | 1 if the record is canceled |
| `urt_create_user` | smallint |  | Number of the user who created the record |
| `urt_create_date` | datetime |  | Date and time the record was created |
| `urt_lastup_user` | smallint |  | Number of the user who last changed the record |
| `urt_lastup_date` | datetime |  | Date and time of the last change |

## STOK_REYONLARI

Department definitions

**Primary key:** `ryn_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ryn_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `ryn_RECno` instead |
| `ryn_kod` | nvarchar |  | Department code |
| `ryn_ismi` | nvarchar |  | Department name |
| `ryn_iptal` | bit |  | 1 if the record is canceled |
| `ryn_create_user` | smallint |  | Number of the user who created the record |
| `ryn_create_date` | datetime |  | Date and time the record was created |
| `ryn_lastup_user` | smallint |  | Number of the user who last changed the record |
| `ryn_lastup_date` | datetime |  | Date and time of the last change |

## STOK_SEKTORLERI

Sector definitions; used on both account and stock cards

**Primary key:** `sktr_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sktr_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `sktr_RECno` instead |
| `sktr_kod` | nvarchar |  | Sector code |
| `sktr_ismi` | nvarchar |  | Sector name |
| `sktr_iptal` | bit |  | 1 if the record is canceled |
| `sktr_create_user` | smallint |  | Number of the user who created the record |
| `sktr_create_date` | datetime |  | Date and time the record was created |
| `sktr_lastup_user` | smallint |  | Number of the user who last changed the record |
| `sktr_lastup_date` | datetime |  | Date and time of the last change |

## STOK_AMBALAJLARI

Packaging definitions

**Primary key:** `amb_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `amb_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `amb_RECno` instead |
| `amb_kod` | nvarchar |  | Packaging code |
| `amb_ismi` | nvarchar |  | Packaging name |
| `amb_iptal` | bit |  | 1 if the record is canceled |
| `amb_create_user` | smallint |  | Number of the user who created the record |
| `amb_create_date` | datetime |  | Date and time the record was created |
| `amb_lastup_user` | smallint |  | Number of the user who last changed the record |
| `amb_lastup_date` | datetime |  | Date and time of the last change |

## STOK_MODEL_TANIMLARI

Model definitions

**Primary key:** `mdl_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `mdl_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `mdl_RECno` instead |
| `mdl_kodu` | nvarchar |  | Model code |
| `mdl_ismi` | nvarchar |  | Model name |
| `mdl_iptal` | bit |  | 1 if the record is canceled |
| `mdl_create_user` | smallint |  | Number of the user who created the record |
| `mdl_create_date` | datetime |  | Date and time the record was created |
| `mdl_lastup_user` | smallint |  | Number of the user who last changed the record |
| `mdl_lastup_date` | datetime |  | Date and time of the last change |

## STOK_YILSEZON_TANIMLARI

Year and season definitions

**Primary key:** `ysn_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ysn_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `ysn_RECno` instead |
| `ysn_kodu` | nvarchar |  | Season code |
| `ysn_ismi` | nvarchar |  | Season name |
| `ysn_iptal` | bit |  | 1 if the record is canceled |
| `ysn_create_user` | smallint |  | Number of the user who created the record |
| `ysn_create_date` | datetime |  | Date and time the record was created |
| `ysn_lastup_user` | smallint |  | Number of the user who last changed the record |
| `ysn_lastup_date` | datetime |  | Date and time of the last change |

## STOK_ANAHAMMADDELERI

Main raw material definitions

**Primary key:** `ahm_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ahm_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `ahm_RECno` instead |
| `ahm_kodu` | nvarchar |  | Raw material code |
| `ahm_ismi` | nvarchar |  | Raw material name |
| `ahm_iptal` | bit |  | 1 if the record is canceled |
| `ahm_create_user` | smallint |  | Number of the user who created the record |
| `ahm_create_date` | datetime |  | Date and time the record was created |
| `ahm_lastup_user` | smallint |  | Number of the user who last changed the record |
| `ahm_lastup_date` | datetime |  | Date and time of the last change |

## STOK_RENK_TANIMLARI

Color chart definitions; one definition holds several colors

> The color fields are numbered up to `rnk_kirilim_60`. `sto_renk_kodu` on the stock card shows which row to use.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rnk_kodu` | nvarchar |  | Code of the color definition |
| `rnk_kirilim_1` | nvarchar |  | Name of the first color |
| `rnk_ismi` | nvarchar |  | Color chart name |
| `rnk_kirilim_2 … rnk_kirilim_60` | nvarchar |  | Names of colors 2 to 60 |

## STOK_BEDEN_TANIMLARI

Size set definitions; one definition holds several sizes

> The size fields are numbered up to `bdn_kirilim_40`. `sto_beden_kodu` on the stock card shows which row to use.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `bdn_kodu` | nvarchar |  | Code of the size definition |
| `bdn_kirilim_1` | nvarchar |  | Name of the first size |
| `bdn_ismi` | nvarchar |  | Size set name |
| `bdn_kirilim_2 … bdn_kirilim_40` | nvarchar |  | Names of sizes 2 to 40 |

## STOK_MUHASEBE_GRUPLARI

Stock accounting groups; let you maintain G/L account codes in one place

**Primary key:** `stmuh_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `stmuh_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `stmuh_RECno` instead |
| `stmuh_kod` | nvarchar |  | Accounting group code |
| `stmuh_ismi` | nvarchar |  | Accounting group name |
| `stmuh_muh_kod` | nvarchar |  | Stock (purchase) G/L account |
| `stmuh_iade_muh_kod` | nvarchar |  | G/L account for purchase returns |
| `stmuh_YurtIciSatMuhK` | nvarchar |  | G/L account for domestic sales |
| `stmuh_YurtDisiSatMuh` | nvarchar |  | G/L account for export sales |
| `stmuh_SatIadeMuhKod` | nvarchar |  | G/L account for sales returns |
| `stmuh_SatIskMuhKod` | nvarchar |  | G/L account for sales discounts |
| `stmuh_Al_IskMKod` | nvarchar |  | G/L account for purchase discounts |
| `stmuh_SatMalMuhKod` | nvarchar |  | G/L account for cost of goods sold |
| `stmuh_ilavemasmuhkod` | nvarchar |  | G/L account for additional expenses |
| `stmuh_depsatmuhkod` | nvarchar |  | G/L account for inter-warehouse sales |
| `stmuh_depsatmalmuhkod` | nvarchar |  | Cost account for inter-warehouse sales |
| `stmuh_iptal` | bit |  | 1 if the record is canceled |
| `stmuh_create_user` | smallint |  | Number of the user who created the record |
| `stmuh_create_date` | datetime |  | Date and time the record was created |
| `stmuh_lastup_user` | smallint |  | Number of the user who last changed the record |
| `stmuh_lastup_date` | datetime |  | Date and time of the last change |

## STOK_PAKET_TANIMLARI

Packages made up of items sold together

**Primary key:** `pak_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pak_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `pak_RECno` instead |
| `pak_kod` | nvarchar |  | Package code |
| `pak_ismi` | nvarchar |  | Package name |
| `pak_stokkod` | nvarchar |  | Code of the item in the package |
| `pak_miktar` | float |  | Quantity in the package |
| `pak_satirno` | int |  | Line number |
| `pak_fiyat` | float |  | Price within the package |
| `pak_aciklama` | nvarchar |  | Description |
| `pak_iptal` | bit |  | 1 if the record is canceled |
| `pak_create_user` | smallint |  | Number of the user who created the record |
| `pak_create_date` | datetime |  | Date and time the record was created |
| `pak_lastup_user` | smallint |  | Number of the user who last changed the record |
| `pak_lastup_date` | datetime |  | Date and time of the last change |

## STOK_KALITE_KONTROL_TANIMLARI

Quality control criteria definitions

**Primary key:** `KKon_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `KKon_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `kkon_RECno` instead |
| `KKon_kod` | nvarchar |  | Code of the control definition |
| `KKon_ismi` | nvarchar |  | Name of the control definition |
| `KKon_iptal` | bit |  | 1 if the record is canceled |
| `KKon_create_user` | smallint |  | Number of the user who created the record |
| `KKon_create_date` | datetime |  | Date and time the record was created |
| `KKon_lastup_user` | smallint |  | Number of the user who last changed the record |
| `KKon_lastup_date` | datetime |  | Date and time of the last change |

## STOK_SERINO_TANIMLARI

Cards of items and devices tracked by serial number

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `chz_stok_kodu` | nvarchar |  | Stock code |
| `chz_st_tarih` | datetime |  | Sale date |
| `chz_st_cari_kodu` | nvarchar |  | Account it was sold to |
| `chz_st_evr_seri` | nvarchar |  | Series of the sales document |
| `chz_serino` | nvarchar |  | Serial number |
| `chz_grup_kodu` | nvarchar |  | Device group code |
| `chz_Tuktckodu` | nvarchar |  | End user of the device |
| `chz_GrnBasTarihi` | datetime |  | Warranty start date |
| `chz_GrnBitTarihi` | datetime |  | Warranty end date |
| `chz_aciklama1 … chz_aciklama3` | nvarchar |  | Notes |
| `chz_al_tarih` | datetime |  | Purchase date |
| `chz_al_evr_seri` | nvarchar |  | Series of the purchase document |
| `chz_al_evr_sira` | int |  | Sequence number of the purchase document |
| `chz_al_cari_kodu` | nvarchar |  | Account the device was bought from |
| `chz_st_evr_sira` | int |  | Sequence number of the sales document |
| `chz_al_fiati_ana` | float |  | Purchase price, in the main currency |
| `chz_st_fiati_ana` | float |  | Sales price, in the main currency |
| `chz_model_yili` | nvarchar |  | Model year |
| `chz_demirbas_kodu` | nvarchar |  | Fixed asset code if the device is used as an asset |
| `chz_musteri_garanti_baslangic` | datetime |  | Start of the warranty given to the customer |
| `chz_musteri_garanti_bitis` | datetime |  | End of the warranty given to the customer |
| `chz_bakim_tarihi` | datetime |  | Maintenance date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `chz_stok_kodu` | [`STOKLAR`](#stoklar) | sto_kod = chz_stok_kodu |
| `chz_al_cari_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = chz_al_cari_kodu |
| `chz_Tuktckodu` | [`SON_KULLANICILAR`](12-dis-ticaret-ve-servis.md#son_kullanicilar) | tuk_kodu = chz_Tuktckodu |

## PARTILOT

Batch and lot cards

> Batch and lot together identify a record. It is linked to movements by `sth_parti_kodu` and `sth_lot_no`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pl_partikodu` | nvarchar |  | Batch code |
| `pl_lotno` | int |  | Lot number |
| `pl_stokkodu` | nvarchar |  | Stock code |
| `pl_aciklama` | nvarchar |  | Description |
| `pl_uretim_tar` | datetime |  | Production date |
| `pl_kod5` | nvarchar |  | Fifth custom code |
| `pl_son_kullanim_tar` | datetime |  | Expiry date |
| `pl_DaraliKilo` | float |  | Gross weight |
| `pl_SafiKilo` | float |  | Net weight |
| `pl_En` | float |  | Width |
| `pl_Boy` | float |  | Length |
| `pl_Yukseklik` | float |  | Height |
| `pl_OzgulAgirlik` | float |  | Specific weight |
| `pl_kod1 … pl_kod10` | nvarchar |  | Free-use codes |
| `pl_olckalkdeg_deg1 … pl_olckalkdeg_deg10` | float |  | Quality measurement values |
| `pl_olckalkdeg_aciklama1 … pl_olckalkdeg_aciklama10` | nvarchar |  | Descriptions of the quality measurements |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `pl_stokkodu` | [`STOKLAR`](#stoklar) | sto_kod = pl_stokkodu |

## STOK_ALTERNATIFLERI

Items that can substitute for another item

**Primary key:** `sa_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sa_Guid` | uniqueidentifier |  | Record key (v16 and later) |
| `sa_kod` | nvarchar |  | Stock code of the item |
| `sa_alternatifkod` | nvarchar |  | Stock code of the item that can replace it |
| `sa_iptal` | bit |  | 1 if the record is canceled |
| `sa_create_user` | smallint |  | Number of the user who created the record |
| `sa_create_date` | datetime |  | Date and time the record was created |
| `sa_lastup_user` | smallint |  | Number of the user who last changed the record |
| `sa_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `sa_kod` | [`STOKLAR`](#stoklar) | sto_kod = sa_kod |
| `sa_alternatifkod` | [`STOKLAR`](#stoklar) | sto_kod = sa_alternatifkod |

## ASORTI_TANIMLARI

Assortment (color and size distribution) definitions

**Primary key:** `Asorti_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Asorti_Guid` | uniqueidentifier |  | Record key (v16 and later) |
| `Asorti_StokKodu` | nvarchar |  | Item the assortment belongs to |
| `Asorti_TanimKodu` | nvarchar |  | Code of the assortment definition |
| `Asorti_BedenNo` | smallint |  | Number of the color and size combination * |
| `Asorti_Miktar` | float |  | Quantity in the assortment |
| `Asorti_iptal` | bit |  | 1 if the record is canceled |
| `Asorti_create_user` | smallint |  | Number of the user who created the record |
| `Asorti_create_date` | datetime |  | Date and time the record was created |
| `Asorti_lastup_user` | smallint |  | Number of the user who last changed the record |
| `Asorti_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Asorti_StokKodu` | [`STOKLAR`](#stoklar) | sto_kod = Asorti_StokKodu |

## RAKIP_STOKLAR

Monitored competitor products

> Units 2, 3 and 4 have the same fields, such as `raks_birim2_ad` and `raks_birim2_katsayi`.

**Primary key:** `raks_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `raks_Guid` | uniqueidentifier |  | Record key (v16 and later) |
| `raks_kod` | nvarchar |  | Code of the competitor item |
| `raks_isim` | nvarchar |  | Name of the competitor item |
| `raks_sat_cari_kod` | nvarchar |  | Account that sells the item |
| `raks_cins` | tinyint |  | Item type * |
| `raks_doviz_cinsi` | tinyint |  | Item currency |
| `raks_birim1_ad` | nvarchar |  | Name of unit 1 |
| `raks_birim1_katsayi` | float |  | Conversion factor of unit 1 |
| `raks_birim1_agirlik` | float |  | Weight of unit 1 |
| `raks_birim1_en` | float |  | Width of unit 1 |
| `raks_birim1_boy` | float |  | Length of unit 1 |
| `raks_birim1_yuksekli` | float |  | Height of unit 1 |
| `raks_birim1_dara` | float |  | Tare weight of unit 1 |
| `raks_karorani` | float |  | Profit margin |
| `raks_reyon_kodu` | nvarchar |  | Department code |
| `raks_ambalaj_kodu` | nvarchar |  | Packaging code |
| `raks_biz_stok_kodu` | nvarchar |  | Our own item that corresponds to it |
| `raks_satisfiat` | float |  | Competitor's sales price |
| `raks_fiat_doviz` | tinyint |  | Currency of the price |
| `raks_fiat_opno` | int |  | Payment plan number of the price |
| `raks_fiat_iskonto` | nvarchar |  | Discount code applied to the price |
| `raks_kdvdahil` | bit |  | 1 if the price includes VAT |
| `raks_iptal` | bit |  | 1 if the record is canceled |
| `raks_create_user` | smallint |  | Number of the user who created the record |
| `raks_create_date` | datetime |  | Date and time the record was created |
| `raks_lastup_user` | smallint |  | Number of the user who last changed the record |
| `raks_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `raks_biz_stok_kodu` | [`STOKLAR`](#stoklar) | sto_kod = raks_biz_stok_kodu |
| `raks_sat_cari_kod` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = raks_sat_cari_kod |

## RAKIP_STOK_DEPO_DETAYLARI

Details of competitor items by warehouse

**Primary key:** `rsdp_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rsdp_Guid` | uniqueidentifier |  | Record key (v16 and later) |
| `rsdp_depo_kod` | nvarchar |  | Code of the competitor item * |
| `rsdp_depo_no` | int |  | Warehouse number |
| `rsdp_kar_orani` | float |  | Profit margin |
| `rsdp_satisfiat` | float |  | Sales price in the warehouse |
| `rsdp_fiat_doviz` | tinyint |  | Currency of the price |
| `rsdp_fiat_opno` | int |  | Payment plan number of the price |
| `rsdp_fiat_isk_kod` | nvarchar |  | Discount code applied to the price |
| `rsdp_kdvdahil` | bit |  | 1 if the price includes VAT |
| `rsdp_iptal` | bit |  | 1 if the record is canceled |
| `rsdp_create_user` | smallint |  | Number of the user who created the record |
| `rsdp_create_date` | datetime |  | Date and time the record was created |
| `rsdp_lastup_user` | smallint |  | Number of the user who last changed the record |
| `rsdp_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `rsdp_depo_no` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | dep_no = rsdp_depo_no |

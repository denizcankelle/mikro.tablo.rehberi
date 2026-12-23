# Stock Movements and Warehouses

[← Home](../README.md) · [Türkçe](../../moduller/04-stok-hareketleri-ve-depo.md) · 10 tables

| Table | Description |
|---|---|
| [`STOK_HAREKETLERI`](#stok_hareketleri) | All stock receipt, issue and transfer lines: delivery notes, invoices, production, counts and warehouse slips |
| [`STOK_HAREKETLERI_EK`](#stok_hareketleri_ek) | Additional information for stock movements; linked to the main record by key |
| [`STOK_HAREKETLERI_OZET`](#stok_hareketleri_ozet) | Stock movement totals summarized by period |
| [`DEPOLAR`](#depolar) | Warehouse definitions |
| [`DEPO_GRUPLARI`](#depo_gruplari) | Warehouse group definitions |
| [`STOK_DEPO_DETAYLARI`](#stok_depo_detaylari) | Warehouse-specific settings of an item (minimum and maximum stock, shelf location) |
| [`DEPOLAR_ARASI_SIPARISLER`](#depolar_arasi_siparisler) | Goods requested by warehouses from one another |
| [`SAYIM_SONUCLARI`](#sayim_sonuclari) | Lines of warehouse stock count slips |
| [`STOK_HAREKETTEN_ELDEKI_MIKTAR_VIEW`](#stok_hareketten_eldeki_miktar_view) | Ready-made view that calculates quantity on hand from stock movements (not a table) |
| [`BEDEN_HAREKETLERI`](#beden_hareketleri) | Stock transactions by size and color |

## STOK_HAREKETLERI

All stock receipt, issue and transfer lines: delivery notes, invoices, production, counts and warehouse slips

> A warehouse transfer is a single line (`sth_tip = 2`). When calculating quantities per warehouse, add the same line to the receiving warehouse and subtract it from the issuing one.

> Both warehouse fields may be filled on receipt and issue lines; `sth_tip` determines which one applies.

> Net amount is `sth_tutar` minus the six discounts plus the expenses. Value difference lines (`sth_cins = 9`) are not included in quantity calculations.

**Primary key:** `sth_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sth_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `sth_RECno` instead |
| `sth_firmano` | int |  | Company number |
| `sth_subeno` | int |  | Branch number |
| `sth_tarih` | datetime |  | Transaction date |
| `sth_tip` | tinyint |  | 0 receipt, 1 issue, 2 warehouse transfer |
| `sth_cins` | tinyint |  | Movement kind: 0 wholesale, 1 retail, 2 foreign trade, 7 production, 10 stock count, etc. |
| `sth_normal_iade` | tinyint |  | 0 normal, 1 return |
| `sth_evraktip` | tinyint |  | Document type: 1 outgoing delivery note, 3 incoming invoice, 4 outgoing invoice, 13 incoming delivery note, etc. |
| `sth_evrakno_seri` | nvarchar |  | Document series |
| `sth_evrakno_sira` | int |  | Document sequence number |
| `sth_satirno` | int |  | Line number within the document; starts at 0 |
| `sth_belge_no` | nvarchar |  | Delivery note or invoice number |
| `sth_belge_tarih` | datetime |  | Document date |
| `sth_stok_kod` | nvarchar |  | Stock code |
| `sth_isk_mas1` | tinyint |  | Calculation method of discount or expense 1 |
| `sth_isk_mas2` | tinyint |  | Calculation method of discount or expense 2 |
| `sth_isk_mas3` | tinyint |  | Calculation method of discount or expense 3 |
| `sth_isk_mas4` | tinyint |  | Calculation method of discount or expense 4 |
| `sth_isk_mas5` | tinyint |  | Calculation method of discount or expense 5 |
| `sth_isk_mas6` | tinyint |  | Calculation method of discount or expense 6 |
| `sth_isk_mas7` | tinyint |  | Calculation method of discount or expense 7 |
| `sth_isk_mas8` | tinyint |  | Calculation method of discount or expense 8 |
| `sth_isk_mas9` | tinyint |  | Calculation method of discount or expense 9 |
| `sth_isk_mas10` | tinyint |  | Calculation method of discount or expense 10 |
| `sth_sat_iskmas1` | bit |  | Whether the first discount was entered on the line or at document level * |
| `sth_pos_satis` | tinyint |  | Type of movement coming from a point of sale |
| `sth_promosyon_fl` | bit |  | 1 if it is a promotion line |
| `sth_cari_cinsi` | tinyint |  | Which kind of account sth_cari_kodu belongs to; 0 customer/vendor |
| `sth_cari_kodu` | nvarchar |  | Account code |
| `sth_cari_grup_no` | tinyint |  | Currency group of the account |
| `sth_isemri_gider_kodu` | nvarchar |  | Work order or expense code |
| `sth_plasiyer_kodu` | nvarchar |  | Code of the sales representative |
| `sth_har_doviz_cinsi` | tinyint |  | Transaction currency |
| `sth_har_doviz_kuru` | float |  | Exchange rate of the movement currency |
| `sth_alt_doviz_kuru` | float |  | Alternative currency exchange rate |
| `sth_stok_doviz_cinsi` | tinyint |  | Currency of the stock item |
| `sth_stok_doviz_kuru` | float |  | Exchange rate of the stock item's currency |
| `sth_miktar` | float |  | Quantity in the first unit |
| `sth_miktar2` | float |  | Second quantity |
| `sth_birim_pntr` | tinyint |  | Index of the unit used on the document (1-4) |
| `sth_tutar` | float |  | Line amount before discounts, in the movement currency |
| `sth_iskonto1` | float |  | Amount of discount 1 |
| `sth_iskonto2` | float |  | Amount of discount 2 |
| `sth_iskonto3` | float |  | Amount of discount 3 |
| `sth_iskonto4` | float |  | Amount of discount 4 |
| `sth_iskonto5` | float |  | Amount of discount 5 |
| `sth_iskonto6` | float |  | Amount of discount 6 |
| `sth_masraf1` | float |  | Amount of expense 1 |
| `sth_masraf2` | float |  | Amount of expense 2 |
| `sth_masraf3` | float |  | Amount of expense 3 |
| `sth_masraf4` | float |  | Amount of expense 4 |
| `sth_vergi_pntr` | tinyint |  | Index of the tax applied |
| `sth_vergi` | float |  | VAT amount |
| `sth_masraf_vergi_pntr` | tinyint |  | Index of the tax applied to the expense |
| `sth_masraf_vergi` | float |  | VAT amount of the expense |
| `sth_netagirlik` | float |  | Net weight |
| `sth_brutagirlik` | float |  | Gross weight |
| `sth_odeme_op` | int |  | Payment plan number or due date information |
| `sth_aciklama` | nvarchar |  | Line description |
| `sth_sip_uid` | uniqueidentifier |  | Key of the order it fulfills (v16 and later) |
| `sth_fat_uid` | uniqueidentifier |  | Key of the invoice (account transaction) it belongs to (v16 and later) |
| `sth_kons_uid` | uniqueidentifier |  | Key of the related consignment movement (v16 and later) |
| `sth_sip_recid_recno` | int |  | Number of the order it fulfills (v15 only) |
| `sth_fat_recid_recno` | int |  | Number of the invoice it belongs to (v15 only) |
| `sth_giris_depo_no` | int |  | Warehouse the goods were received into |
| `sth_cikis_depo_no` | int |  | Warehouse the goods were issued from |
| `sth_malkbl_sevk_tarihi` | datetime |  | Goods receipt or shipping date |
| `sth_cari_srm_merkezi` | nvarchar |  | Responsibility center on the account side |
| `sth_stok_srm_merkezi` | nvarchar |  | Responsibility center on the stock side |
| `sth_fis_tarihi` | datetime |  | Date of the accounting slip it was posted to |
| `sth_fis_sirano` | int |  | Sequence number of the accounting slip it was posted to |
| `sth_vergisiz_fl` | bit |  | 1 if VAT is not applied |
| `sth_maliyet_ana` | float |  | Cost in the main currency |
| `sth_maliyet_alternatif` | float |  | Cost in the alternative currency |
| `sth_maliyet_orjinal` | float |  | Cost in the stock item's own currency |
| `sth_adres_no` | int |  | Sequence number of the shipping address |
| `sth_parti_kodu` | nvarchar |  | Batch code |
| `sth_lot_no` | int |  | Lot number |
| `sth_proje_kodu` | nvarchar |  | Project code |
| `sth_exim_kodu` | nvarchar |  | Import or export file code |
| `sth_otv_pntr` | tinyint |  | Special consumption tax (OTV) index |
| `sth_otv_vergi` | float |  | VAT calculated on special consumption tax (OTV) |
| `sth_otvtutari` | float |  | Special consumption tax (OTV) amount |
| `sth_oivtutari` | float |  | Special communication tax (OIV) amount |
| `sth_disticaret_turu` | tinyint |  | Domestic, export-registered or foreign trade |
| `sth_fiyat_liste_no` | int |  | Number of the list the price came from |
| `sth_Tevkifat_turu` | tinyint |  | Type of VAT withholding |
| `sth_nakliyedeposu` | int |  | Warehouse where goods in transit are tracked |
| `sth_nakliyedurumu` | tinyint |  | Transport status |
| `sth_taxfree_fl` | bit |  | 1 if it is a tax-free sale |
| `sth_ilave_edilecek_kdv` | float |  | Additional VAT amount |
| `sth_RECno` | int |  | Row number of the record (v15 only) |
| `sth_RECid_DBCno` | smallint |  | Number of the database where the record was created (v15 only) |
| `sth_RECid_RECno` | int |  | Row number in the database where the record was created (v15 only) |
| `sth_sip_recid_dbcno` | smallint |  | Database number of the order it fulfills (v15 only) |
| `sth_fat_recid_dbcno` | smallint |  | Database number of the invoice it belongs to (v15 only) |
| `sth_special1` | nvarchar |  | First custom field; integrations use it to leave a marker |
| `sth_special2` | nvarchar |  | Second custom field |
| `sth_special3` | nvarchar |  | Third custom field |
| `sth_sat_iskmas2` | bit |  | Whether discount or expense 2 was entered on the line or at document level * |
| `sth_sat_iskmas3` | bit |  | Whether discount or expense 3 was entered on the line or at document level * |
| `sth_sat_iskmas4` | bit |  | Whether discount or expense 4 was entered on the line or at document level * |
| `sth_sat_iskmas5` | bit |  | Whether discount or expense 5 was entered on the line or at document level * |
| `sth_sat_iskmas6` | bit |  | Whether discount or expense 6 was entered on the line or at document level * |
| `sth_sat_iskmas7` | bit |  | Whether discount or expense 7 was entered on the line or at document level * |
| `sth_sat_iskmas8` | bit |  | Whether discount or expense 8 was entered on the line or at document level * |
| `sth_sat_iskmas9` | bit |  | Whether discount or expense 9 was entered on the line or at document level * |
| `sth_sat_iskmas10` | bit |  | Whether discount or expense 10 was entered on the line or at document level * |
| `sth_otvvergisiz_fl` | bit |  | 1 if special consumption tax (OTV) is not applied |
| `sth_oiv_pntr` | tinyint |  | Index of the special communication tax (OIV) |
| `sth_oiv_vergi` | float |  | VAT on the special communication tax (OIV) |
| `sth_oivvergisiz_fl` | bit |  | 1 if special communication tax (OIV) is not applied |
| `sth_kons_recid_dbcno` | smallint |  | Database number of the related consignment movement (v15 only) |
| `sth_kons_recid_recno` | int |  | Number of the related consignment movement (v15 only) |
| `sth_yetkili_recid_dbcno` | smallint |  | Database number of the account's contact person (v15 only) |
| `sth_yetkili_recid_recno` | int |  | Number of the account's contact person (v15 only) |
| `sth_iptal` | bit |  | 1 if the record is canceled |
| `sth_create_user` | smallint |  | Number of the user who created the record |
| `sth_create_date` | datetime |  | Date and time the record was created |
| `sth_lastup_user` | smallint |  | Number of the user who last changed the record |
| `sth_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `sth_stok_kod` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = sth_stok_kod |
| `sth_cari_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = sth_cari_kodu and sth_cari_cinsi = 0 |
| `sth_fat_uid` | [`CARI_HESAP_HAREKETLERI`](02-cari-hareketler.md#cari_hesap_hareketleri) | cha_Guid = sth_fat_uid |
| `sth_sip_uid` | [`SIPARISLER`](06-siparis-ve-teklif.md#siparisler) | sip_Guid = sth_sip_uid |
| `sth_giris_depo_no` | [`DEPOLAR`](#depolar) | dep_no = sth_giris_depo_no |
| `sth_cikis_depo_no` | [`DEPOLAR`](#depolar) | dep_no = sth_cikis_depo_no |
| `sth_plasiyer_kodu` | [`CARI_PERSONEL_TANIMLARI`](01-cari-hesaplar.md#cari_personel_tanimlari) | cari_per_kod = sth_plasiyer_kodu |
| `sth_isemri_gider_kodu` | [`ISEMIRLERI`](09-uretim.md#isemirleri) | is_Kod = sth_isemri_gider_kodu |
| `sth_parti_kodu` | [`PARTILOT`](03-stok-kartlari.md#partilot) | pl_partikodu = sth_parti_kodu and pl_lotno = sth_lot_no |
| `sth_stok_srm_merkezi` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = sth_stok_srm_merkezi |
| `sth_proje_kodu` | [`PROJELER`](08-muhasebe.md#projeler) | pro_kodu = sth_proje_kodu |

## STOK_HAREKETLERI_EK

Additional information for stock movements; linked to the main record by key

**Primary key:** `sthek_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sthek_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `sthek_RECno` instead |
| `sthek_related_uid` | uniqueidentifier |  | Key of the stock movement it belongs to |
| `sth_iade_evrak_seri` | nvarchar |  | Series of the returned document |
| `sth_iade_evrak_sira` | int |  | Sequence number of the returned document |
| `sth_fiyfark_esas_evrak_seri` | nvarchar |  | Series of the document the price difference invoice refers to |
| `sth_fiyfark_esas_evrak_sira` | int |  | Sequence number of the document the price difference invoice refers to |
| `sth_fiyfark_esas_satir_no` | int |  | Document line the price difference invoice refers to |
| `sth_istisna` | nvarchar |  | VAT exemption code |
| `sth_otv_tevkifat_tutari` | float |  | Special consumption tax (OTV) withholding amount |
| `sth_mensey_ulke_kodu` | nvarchar |  | Code of the country of origin |
| `sth_vardiya_tarihi` | datetime |  | Shift date |
| `sth_vardiya_no` | tinyint |  | Shift number |
| `sth_hks_kunye_no` | nvarchar |  | Tag number in the wholesale market registration system |
| `sthek_iptal` | bit |  | 1 if the record is canceled |
| `sthek_create_user` | smallint |  | Number of the user who created the record |
| `sthek_create_date` | datetime |  | Date and time the record was created |
| `sthek_lastup_user` | smallint |  | Number of the user who last changed the record |
| `sthek_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `sthek_related_uid` | [`STOK_HAREKETLERI`](#stok_hareketleri) | sth_Guid = sthek_related_uid |

## STOK_HAREKETLERI_OZET

Stock movement totals summarized by period

> Faster than the movement table for period totals in large databases. It has no daily detail.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sho_StokKodu` | nvarchar |  | Stock code |
| `sho_MaliYil` | int |  | Fiscal year |
| `sho_Donem` | tinyint |  | Period (month) |
| `sho_Depo` | int |  | Warehouse number |
| `sho_HareketCins` | tinyint |  | Transaction kind |
| `sho_firmano` | int |  | Company number |
| `sho_subeno` | int |  | Branch number |
| `sho_ProjeKodu` | nvarchar |  | Project code |
| `sho_SrmMerkezi` | nvarchar |  | Responsibility center code |
| `sho_GirisNormal` | float |  | Normal receipt quantity |
| `sho_GirisIade` | float |  | Return receipt quantity |
| `sho_CikisNormal` | float |  | Normal issue quantity |
| `sho_CikisIade` | float |  | Return issue quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `sho_StokKodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = sho_StokKodu |
| `sho_Depo` | [`DEPOLAR`](#depolar) | dep_no = sho_Depo |

## DEPOLAR

Warehouse definitions

**Primary key:** `dep_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `dep_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `dep_RECno` instead |
| `dep_no` | int |  | Warehouse number; warehouse fields on movements refer to it |
| `dep_adi` | nvarchar |  | Warehouse name |
| `dep_grup_kodu` | nvarchar |  | Warehouse group code |
| `dep_firmano` | int |  | Company it belongs to |
| `dep_subeno` | int |  | Branch it belongs to |
| `dep_sor_mer_kodu` | nvarchar |  | Responsibility center code |
| `dep_proje_kodu` | nvarchar |  | Project code |
| `dep_tipi` | tinyint |  | Type of warehouse (sales, production, subcontracting, etc.) |
| `dep_hareket_tipi` | tinyint |  | Types of movements allowed in the warehouse |
| `dep_muh_kodu` | nvarchar |  | Accounting assignment code |
| `dep_cadde` | nvarchar |  | Street (cadde) |
| `dep_mahalle` | nvarchar |  | Neighborhood |
| `dep_sokak` | nvarchar |  | Side street (sokak) |
| `dep_Semt` | nvarchar |  | Quarter |
| `dep_posta_Kodu` | nvarchar |  | Postal code |
| `dep_Ilce` | nvarchar |  | District |
| `dep_Il` | nvarchar |  | Province |
| `dep_Ulke` | nvarchar |  | Country |
| `dep_tel_no1` | nvarchar |  | First telephone number |
| `dep_tel_no2` | nvarchar |  | Second telephone number |
| `dep_yetkili_email` | nvarchar |  | E-mail address of the person in charge |
| `dep_KilitTarihi` | datetime |  | No movements can be entered up to this date |
| `dep_envanter_harici_fl` | bit |  | 1 if the warehouse is excluded from inventory |
| `dep_alani` | float |  | Area (square meters) |
| `dep_satis_alani` | float |  | Sales area (square meters) |
| `dep_Adres_kodu` | nvarchar |  | Address code |
| `dep_Apt_No` | nvarchar |  | Building number |
| `dep_Daire_No` | nvarchar |  | Door number |
| `dep_tel_ulke_kodu` | nvarchar |  | Telephone country code |
| `dep_tel_bolge_kodu` | nvarchar |  | Telephone area code |
| `dep_tel_faxno` | nvarchar |  | Fax number |
| `dep_tel_modem` | nvarchar |  | Modem telephone number |
| `dep_bolge_kodu` | nvarchar |  | Region code |
| `dep_gps_enlem` | float |  | Latitude of the warehouse |
| `dep_gps_boylam` | float |  | Longitude of the warehouse |
| `dep_detay_takibi` | tinyint |  | Whether stock is tracked in detail by storage location * |
| `dep_kasa_sayisi` | int |  | Number of checkouts in the store |
| `dep_otopark_kapasite` | int |  | Parking capacity |
| `dep_barkod_yazici_yolu` | nvarchar |  | Path of the barcode printer |
| `dep_iptal` | bit |  | 1 if the record is canceled |
| `dep_create_user` | smallint |  | Number of the user who created the record |
| `dep_create_date` | datetime |  | Date and time the record was created |
| `dep_lastup_user` | smallint |  | Number of the user who last changed the record |
| `dep_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `dep_grup_kodu` | [`DEPO_GRUPLARI`](#depo_gruplari) | dgr_kod = dep_grup_kodu |
| `dep_subeno` | [`SUBELER`](14-genel-tanimlar.md#subeler) | Sube_no = dep_subeno |
| `dep_sor_mer_kodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = dep_sor_mer_kodu |

## DEPO_GRUPLARI

Warehouse group definitions

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `dgr_kod` | nvarchar |  | Warehouse group code |
| `dgr_ismi` | nvarchar |  | Warehouse group name |
| `dgr_iptal` | bit |  | 1 if the record is canceled |
| `dgr_create_user` | smallint |  | Number of the user who created the record |
| `dgr_create_date` | datetime |  | Date and time the record was created |
| `dgr_lastup_user` | smallint |  | Number of the user who last changed the record |
| `dgr_lastup_date` | datetime |  | Date and time of the last change |

## STOK_DEPO_DETAYLARI

Warehouse-specific settings of an item (minimum and maximum stock, shelf location)

**Primary key:** `sdp_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sdp_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `sdp_RECno` instead |
| `sdp_depo_kod` | nvarchar |  | Stock code |
| `sdp_depo_no` | int |  | Warehouse number |
| `sdp_min_stok` | float |  | Minimum stock |
| `sdp_sip_stok` | float |  | Reorder level |
| `sdp_max_stok` | float |  | Maximum stock |
| `sdp_sipdursun` | tinyint |  | Whether ordering is suspended |
| `sdp_satisdursun` | tinyint |  | Whether sales are suspended |
| `sdp_malkabuldursun` | tinyint |  | Whether goods receipt is suspended |
| `sdp_yerkodu` | nvarchar |  | Storage location code in the warehouse |
| `sdp_sat_cari_kod` | nvarchar |  | Vendor the goods are bought from for this warehouse |
| `sdp_sipsure` | smallint |  | Procurement lead time for this warehouse (days) |
| `sdp_siparisGun1` | bit |  | 1 if orders can be placed on the first day of the week; the field repeats for each day |
| `sdp_max_stok_belirleme_gun` | smallint |  | Number of days used to calculate the maximum stock |
| `sdp_kar_orani` | float |  | Profit rate in the warehouse |
| `sdp_ver_sipbirimpntr` | tinyint |  | Unit number to use in purchase orders |
| `sdp_al_sipbirimpntr` | tinyint |  | Unit number to use in sales orders |
| `sdp_siparisGun2 … sdp_siparisGun7` | bit |  | 1 if orders can be placed on the other days of the week |
| `sdp_MalKabulGun1 … sdp_MalKabulGun7` | bit |  | 1 if goods are received on the given day of the week |
| `sdp_IskontoYapilamaz` | bit |  | 1 if no discount is allowed in this warehouse |
| `sdp_Pasif_fl` | bit |  | 1 if the item is inactive in this warehouse |
| `sdp_eksiyedusebilir_fl` | bit |  | 1 if stock can go negative in this warehouse |
| `sdp_UrunSorumlusuKodu` | nvarchar |  | Product manager in this warehouse |
| `sdp_iptal` | bit |  | 1 if the record is canceled |
| `sdp_create_user` | smallint |  | Number of the user who created the record |
| `sdp_create_date` | datetime |  | Date and time the record was created |
| `sdp_lastup_user` | smallint |  | Number of the user who last changed the record |
| `sdp_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `sdp_depo_kod` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = sdp_depo_kod |
| `sdp_depo_no` | [`DEPOLAR`](#depolar) | dep_no = sdp_depo_no |

## DEPOLAR_ARASI_SIPARISLER

Goods requested by warehouses from one another

**Primary key:** `ssip_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ssip_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `ssip_RECno` instead |
| `ssip_tarih` | datetime |  | Order date |
| `ssip_teslim_tarih` | datetime |  | Requested delivery date |
| `ssip_evrakno_seri` | nvarchar |  | Document series |
| `ssip_evrakno_sira` | int |  | Document sequence number |
| `ssip_satirno` | int |  | Line number |
| `ssip_belgeno` | nvarchar |  | Document number |
| `ssip_belge_tarih` | datetime |  | Document date |
| `ssip_stok_kod` | nvarchar |  | Stock code |
| `ssip_miktar` | float |  | Requested quantity |
| `ssip_b_fiyat` | float |  | Unit price |
| `ssip_tutar` | float |  | Amount |
| `ssip_teslim_miktar` | float |  | Quantity delivered |
| `ssip_aciklama` | nvarchar |  | Description |
| `ssip_girdepo` | int |  | Warehouse that will receive the goods (requesting) |
| `ssip_cikdepo` | int |  | Warehouse that will issue the goods (sending) |
| `ssip_kapat_fl` | bit |  | 1 if closed |
| `ssip_birim_pntr` | tinyint |  | Unit index |
| `ssip_fiyat_liste_no` | int |  | Number of the price list |
| `ssip_firmano` | int |  | Company number |
| `ssip_subeno` | int |  | Branch number |
| `ssip_paket_kod` | nvarchar |  | Package code |
| `ssip_projekodu` | nvarchar |  | Project code |
| `ssip_sormerkezi` | nvarchar |  | Responsibility center code |
| `ssip_stal_uid` | uniqueidentifier |  | Key of the related purchase requisition |
| `ssip_kapatmanedenkod` | nvarchar |  | Code of the closing reason |
| `ssip_gecerlilik_tarihi` | datetime |  | Expiry date of validity |
| `ssip_rezervasyon_miktari` | float |  | Quantity reserved |
| `ssip_rezerveden_teslim_edilen` | float |  | Quantity delivered from the reservation |
| `ssip_iptal` | bit |  | 1 if the record is canceled |
| `ssip_create_user` | smallint |  | Number of the user who created the record |
| `ssip_create_date` | datetime |  | Date and time the record was created |
| `ssip_lastup_user` | smallint |  | Number of the user who last changed the record |
| `ssip_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ssip_stok_kod` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = ssip_stok_kod |
| `ssip_girdepo` | [`DEPOLAR`](#depolar) | dep_no = ssip_girdepo |
| `ssip_cikdepo` | [`DEPOLAR`](#depolar) | dep_no = ssip_cikdepo |

## SAYIM_SONUCLARI

Lines of warehouse stock count slips

**Primary key:** `sym_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sym_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `sym_RECno` instead |
| `sym_tarihi` | datetime |  | Count date |
| `sym_depono` | int |  | Warehouse counted |
| `sym_evrakno` | int |  | Number of the count document |
| `sym_satirno` | int |  | Line number |
| `sym_Stokkodu` | nvarchar |  | Stock code |
| `sym_reyonkodu` | nvarchar |  | Department code |
| `sym_koridorkodu` | nvarchar |  | Aisle code |
| `sym_rafkodu` | nvarchar |  | Shelf code |
| `sym_miktar1` | float |  | Count quantity 1 |
| `sym_miktar2` | float |  | Count quantity 2 |
| `sym_miktar3` | float |  | Count quantity 3 |
| `sym_miktar4` | float |  | Count quantity 4 |
| `sym_miktar5` | float |  | Count quantity 5 |
| `sym_birim_pntr` | tinyint |  | Unit index |
| `sym_barkod` | nvarchar |  | Barcode scanned |
| `sym_renkno` | int |  | Color index |
| `sym_bedenno` | int |  | Size index |
| `sym_parti_kodu` | nvarchar |  | Batch code |
| `sym_lot_no` | int |  | Lot number |
| `sym_serino` | nvarchar |  | Serial number |
| `sym_iptal` | bit |  | 1 if the record is canceled |
| `sym_create_user` | smallint |  | Number of the user who created the record |
| `sym_create_date` | datetime |  | Date and time the record was created |
| `sym_lastup_user` | smallint |  | Number of the user who last changed the record |
| `sym_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `sym_Stokkodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = sym_Stokkodu |
| `sym_depono` | [`DEPOLAR`](#depolar) | dep_no = sym_depono |

## STOK_HAREKETTEN_ELDEKI_MIKTAR_VIEW

Ready-made view that calculates quantity on hand from stock movements (not a table)

> This is a view installed by the program. If your installation does not have it, use the calculation in the [stock status report](../reports/03-stok-durumu.sql).

**Primary key:** `sth_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sth_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `sth_RECno` instead |
| `sth_stok_kod` | nvarchar |  | Stock code |
| `sth_eldeki_miktar` | float |  | Quantity on hand in all warehouses |
| `sth_iptal` | bit |  | 1 if the record is canceled |
| `sth_create_user` | smallint |  | Number of the user who created the record |
| `sth_create_date` | datetime |  | Date and time the record was created |
| `sth_lastup_user` | smallint |  | Number of the user who last changed the record |
| `sth_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `sth_stok_kod` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = sth_stok_kod |

## BEDEN_HAREKETLERI

Stock transactions by size and color

> For items with colors and sizes, this table splits the quantity of a transaction by color and size. One transaction line has several rows here; do not sum the transaction quantity after joining this table.

**Primary key:** `BdnHar_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BdnHar_Guid` | uniqueidentifier |  | Record key (v16 and later) |
| `BdnHar_Tipi` | tinyint |  | Which kind of transaction the row belongs to, such as an order or a stock movement * |
| `BdnHar_Har_uid` | uniqueidentifier |  | `Guid` of the transaction it belongs to |
| `BdnHar_BedenNo` | smallint |  | Number of the color and size combination |
| `BdnHar_HarGor` | float |  | Quantity in the transaction |
| `BdnHar_KnsIsGor` | float |  | Quantity processed from consignment * |
| `BdnHar_KnsFat` | float |  | Quantity invoiced from consignment * |
| `BdnHar_TesMik` | float |  | Quantity delivered |
| `BdnHar_rezervasyon_miktari` | float |  | Reserved quantity |
| `BdnHar_rezerveden_teslim_edilen` | float |  | Quantity delivered from the reservation |
| `BdnHar_iptal` | bit |  | 1 if the record is canceled |
| `BdnHar_create_user` | smallint |  | Number of the user who created the record |
| `BdnHar_create_date` | datetime |  | Date and time the record was created |
| `BdnHar_lastup_user` | smallint |  | Number of the user who last changed the record |
| `BdnHar_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BdnHar_Har_uid` | [`STOK_HAREKETLERI`](#stok_hareketleri) | sth_Guid = BdnHar_Har_uid |
| `BdnHar_Har_uid` | [`SIPARISLER`](06-siparis-ve-teklif.md#siparisler) | sip_Guid = BdnHar_Har_uid |

# Orders and Quotations

[← Home](../README.md) · [Türkçe](../../moduller/06-siparis-ve-teklif.md) · 7 tables

| Table | Description |
|---|---|
| [`SIPARISLER`](#siparisler) | Lines of sales and purchase orders; there is no separate header table |
| [`VERILEN_TEKLIFLER`](#verilen_teklifler) | Lines of quotations given to customers |
| [`PROFORMA_SIPARISLER`](#proforma_siparisler) | Proforma order lines |
| [`SATINALMA_TALEPLERI`](#satinalma_talepleri) | Purchase requisitions of departments |
| [`IADE_TALEPLERI`](#iade_talepleri) | Customers' return requests |
| [`EVRAK_ACIKLAMALARI`](#evrak_aciklamalari) | Description lines at the foot of documents and delivery details |
| [`TESLIM_TURLERI`](#teslim_turleri) | Delivery terms definitions |

## SIPARISLER

Lines of sales and purchase orders; there is no separate header table

> An order number is read from `sip_tip`, `sip_cins`, `sip_evrakno_seri` and `sip_evrakno_sira` together. The remaining quantity is `sip_miktar - sip_teslim_miktar`.

**Primary key:** `sip_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sip_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `sip_RECno` instead |
| `sip_firmano` | int |  | Company number |
| `sip_subeno` | int |  | Branch number |
| `sip_tarih` | datetime |  | Order date |
| `sip_teslim_tarih` | datetime |  | Delivery date |
| `sip_tip` | tinyint |  | 0 demand (order received from a customer), 1 supply (order placed with a vendor) |
| `sip_cins` | tinyint |  | Order kind: 0 normal; 1 consignment, 3 foreign trade, 4 subcontracting * |
| `sip_evrakno_seri` | nvarchar |  | Document series |
| `sip_evrakno_sira` | int |  | Document sequence number |
| `sip_satirno` | int |  | Line number within the document; starts at 0 |
| `sip_belgeno` | nvarchar |  | Document number |
| `sip_belge_tarih` | datetime |  | Document date |
| `sip_satici_kod` | nvarchar |  | Code of the sales representative or buyer |
| `sip_musteri_kod` | nvarchar |  | Account code; on a purchase order it is the vendor's code |
| `sip_stok_kod` | nvarchar |  | Stock code |
| `sip_b_fiyat` | float |  | Unit price |
| `sip_miktar` | float |  | Order quantity |
| `sip_birim_pntr` | tinyint |  | Index of the unit used on the document |
| `sip_teslim_miktar` | float |  | Quantity delivered |
| `sip_tutar` | float |  | Line amount before discounts |
| `sip_iskonto_1` | float |  | Amount of discount 1 |
| `sip_iskonto_2` | float |  | Amount of discount 2 |
| `sip_iskonto_3` | float |  | Amount of discount 3 |
| `sip_iskonto_4` | float |  | Amount of discount 4 |
| `sip_iskonto_5` | float |  | Amount of discount 5 |
| `sip_iskonto_6` | float |  | Amount of discount 6 |
| `sip_masraf_1` | float |  | Amount of expense 1 |
| `sip_masraf_2` | float |  | Amount of expense 2 |
| `sip_masraf_3` | float |  | Amount of expense 3 |
| `sip_masraf_4` | float |  | Amount of expense 4 |
| `sip_vergi_pntr` | tinyint |  | Tax index |
| `sip_vergi` | float |  | VAT amount |
| `sip_masvergi_pntr` | tinyint |  | Index of the tax applied to the expense |
| `sip_masvergi` | float |  | VAT amount of the expense |
| `sip_opno` | int |  | Payment plan number or due date information |
| `sip_aciklama` | nvarchar |  | Description |
| `sip_aciklama2` | nvarchar |  | Second description |
| `sip_depono` | int |  | Warehouse number |
| `sip_OnaylayanKulNo` | smallint |  | Number of the approving user; 0 means not approved |
| `sip_vergisiz_fl` | bit |  | 1 if VAT is not applied |
| `sip_kapat_fl` | bit |  | 1 if the order is closed; the remaining quantity is no longer expected |
| `sip_promosyon_fl` | bit |  | 1 if it is a promotion line |
| `sip_cari_sormerk` | nvarchar |  | Responsibility center on the account side |
| `sip_stok_sormerk` | nvarchar |  | Responsibility center on the stock side |
| `sip_cari_grupno` | tinyint |  | Currency group of the account |
| `sip_doviz_cinsi` | tinyint |  | Currency |
| `sip_doviz_kuru` | float |  | Exchange rate |
| `sip_alt_doviz_kuru` | float |  | Alternative currency exchange rate |
| `sip_adresno` | int |  | Sequence number of the shipping address |
| `sip_teslimturu` | nvarchar |  | Delivery type code |
| `sip_cagrilabilir_fl` | bit |  | 1 if it can be called into a delivery note or invoice |
| `sip_prosip_uid` | uniqueidentifier |  | Key of the related proforma order |
| `sip_isk1` | bit |  | Whether discount 1 was entered on the line or at document level * |
| `sip_isk2` | bit |  | Whether discount 2 was entered on the line or at document level * |
| `sip_isk3` | bit |  | Whether discount 3 was entered on the line or at document level * |
| `sip_isk4` | bit |  | Whether discount 4 was entered on the line or at document level * |
| `sip_isk5` | bit |  | Whether discount 5 was entered on the line or at document level * |
| `sip_isk6` | bit |  | Whether discount 6 was entered on the line or at document level * |
| `sip_mas1` | bit |  | Whether the first expense was entered on the line or at document level * |
| `sip_Exp_Imp_Kodu` | nvarchar |  | Import or export file code |
| `sip_kar_orani` | float |  | Profit margin |
| `sip_durumu` | tinyint |  | 0 ship from stock, 1 to be produced, 2 to be purchased, 3 reserved * |
| `sip_stal_uid` | uniqueidentifier |  | Key of the related purchase requisition |
| `sip_planlananmiktar` | float |  | Planned quantity |
| `sip_teklif_uid` | uniqueidentifier |  | Key of the quotation it was converted from |
| `sip_parti_kodu` | nvarchar |  | Batch code |
| `sip_lot_no` | int |  | Lot number |
| `sip_projekodu` | nvarchar |  | Project code |
| `sip_fiyat_liste_no` | int |  | Number of the list the price came from |
| `sip_otvtutari` | float |  | Special consumption tax (OTV) amount |
| `sip_paket_kod` | nvarchar |  | Package code |
| `sip_Rez_uid` | uniqueidentifier |  | Key of the related reservation |
| `sip_harekettipi` | tinyint |  | Line type: 0 stock, 1 service, 2 expense, 3 fixed asset * |
| `sip_yetkili_uid` | uniqueidentifier |  | Key of the account's contact person |
| `sip_kapatmanedenkod` | nvarchar |  | Code of the closing reason |
| `sip_gecerlilik_tarihi` | datetime |  | Expiry date of validity |
| `sip_onodeme_evrak_tip` | tinyint |  | Type of the prepayment document |
| `sip_onodeme_evrak_seri` | nvarchar |  | Series of the prepayment document |
| `sip_onodeme_evrak_sira` | int |  | Sequence number of the prepayment document |
| `sip_rezervasyon_miktari` | float |  | Quantity reserved |
| `sip_rezerveden_teslim_edilen` | float |  | Quantity delivered from the reservation |
| `sip_HareketGrupKodu1` | nvarchar |  | First transaction group code |
| `sip_HareketGrupKodu2` | nvarchar |  | Second transaction group code |
| `sip_HareketGrupKodu3` | nvarchar |  | Third transaction group code |
| `sip_special1` | nvarchar |  | First custom field; integrations use it to leave a marker |
| `sip_special2` | nvarchar |  | Second custom field |
| `sip_special3` | nvarchar |  | Third custom field |
| `sip_mas2` | bit |  | Whether expense 2 was entered on the line or at document level * |
| `sip_mas3` | bit |  | Whether expense 3 was entered on the line or at document level * |
| `sip_mas4` | bit |  | Whether expense 4 was entered on the line or at document level * |
| `sip_Otv_Pntr` | tinyint |  | Special consumption tax (OTV) index |
| `sip_Otv_Vergi` | float |  | VAT calculated on special consumption tax (OTV) |
| `sip_OtvVergisiz_Fl` | tinyint |  | 1 if special consumption tax (OTV) is not applied |
| `sip_otv_tevkifat_turu` | tinyint |  | Type of special consumption tax (OTV) withholding |
| `sip_otv_tevkifat_tutari` | float |  | Special consumption tax (OTV) withholding amount |
| `sip_Tevkifat_turu` | tinyint |  | Type of VAT withholding |
| `sip_tevkifat_sifirlandi_fl` | bit |  | 1 if the withholding was reset to zero |
| `sip_satis_fiyat_doviz_cinsi` | tinyint |  | Currency on the price list |
| `sip_satis_fiyat_doviz_kuru` | float |  | Exchange rate of the price list currency |
| `sip_Olcu1` | float |  | Measurement 1 (width, length, etc.); used in formula quantities |
| `sip_Olcu2` | float |  | Measurement 2 (width, length, etc.); used in formula quantities |
| `sip_Olcu3` | float |  | Measurement 3 (width, length, etc.); used in formula quantities |
| `sip_Olcu4` | float |  | Measurement 4 (width, length, etc.); used in formula quantities |
| `sip_Olcu5` | float |  | Measurement 5 (width, length, etc.); used in formula quantities |
| `sip_FormulMiktarNo` | tinyint |  | Number of the quantity formula |
| `sip_FormulMiktar` | float |  | Quantity calculated by the formula |
| `sip_eticaret_kanal_kodu` | nvarchar |  | E-commerce channel the order came from |
| `sip_iptal` | bit |  | 1 if the record is canceled |
| `sip_create_user` | smallint |  | Number of the user who created the record |
| `sip_create_date` | datetime |  | Date and time the record was created |
| `sip_lastup_user` | smallint |  | Number of the user who last changed the record |
| `sip_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `sip_stok_kod` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = sip_stok_kod and sip_harekettipi = 0 |
| `sip_stok_kod` | [`HIZMET_HESAPLARI`](10-hizmet-masraf-demirbas.md#hizmet_hesaplari) | hiz_kod = sip_stok_kod and sip_harekettipi = 1 |
| `sip_musteri_kod` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = sip_musteri_kod |
| `sip_satici_kod` | [`CARI_PERSONEL_TANIMLARI`](01-cari-hesaplar.md#cari_personel_tanimlari) | cari_per_kod = sip_satici_kod |
| `sip_depono` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | dep_no = sip_depono |
| `sip_opno` | [`ODEME_PLANLARI`](02-cari-hareketler.md#odeme_planlari) | odp_no = sip_opno |
| `sip_OnaylayanKulNo` | [`KULLANICILAR`](14-genel-tanimlar.md#kullanicilar) | User_no = sip_OnaylayanKulNo |
| `sip_teklif_uid` | [`VERILEN_TEKLIFLER`](#verilen_teklifler) | tkl_Guid = sip_teklif_uid |
| `sip_projekodu` | [`PROJELER`](08-muhasebe.md#projeler) | pro_kodu = sip_projekodu |

## VERILEN_TEKLIFLER

Lines of quotations given to customers

**Primary key:** `tkl_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `tkl_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `tkl_RECno` instead |
| `tkl_firmano` | int |  | Company number |
| `tkl_subeno` | int |  | Branch number |
| `tkl_stok_kod` | nvarchar |  | Stock code |
| `tkl_cari_kod` | nvarchar |  | Account the quotation was given to |
| `tkl_evrakno_seri` | nvarchar |  | Document series |
| `tkl_evrakno_sira` | int |  | Document sequence number |
| `tkl_evrak_tarihi` | datetime |  | Quotation date |
| `tkl_satirno` | int |  | Line number |
| `tkl_belge_no` | nvarchar |  | Document number |
| `tkl_belge_tarih` | datetime |  | Document date |
| `tkl_baslangic_tarihi` | datetime |  | Start of validity |
| `tkl_Gecerlilik_Sures` | datetime |  | End of validity |
| `tkl_Brut_fiyat` | float |  | Total gross price |
| `tkl_Birimfiyati` | float |  | Unit price |
| `tkl_miktar` | float |  | Quantity |
| `tkl_Alisfiyati` | float |  | Purchase price |
| `tkl_karorani` | float |  | Profit margin |
| `tkl_doviz_cins` | tinyint |  | Currency |
| `tkl_doviz_kur` | float |  | Exchange rate |
| `tkl_alt_doviz_kur` | float |  | Alternative currency exchange rate |
| `tkl_Odeme_Plani` | int |  | Payment plan number |
| `tkl_Aciklama` | nvarchar |  | Description |
| `tkl_teslim_miktar` | float |  | Quantity converted to an order or delivered |
| `tkl_vergi_pntr` | tinyint |  | Tax index |
| `tkl_vergi` | float |  | VAT amount |
| `tkl_birim_pntr` | tinyint |  | Unit index |
| `tkl_kapat_fl` | - |  | 1 if closed |
| `tkl_iskonto1` | float |  | Amount of discount 1 |
| `tkl_iskonto2` | float |  | Amount of discount 2 |
| `tkl_iskonto3` | float |  | Amount of discount 3 |
| `tkl_iskonto4` | float |  | Amount of discount 4 |
| `tkl_iskonto5` | float |  | Amount of discount 5 |
| `tkl_iskonto6` | float |  | Amount of discount 6 |
| `tkl_durumu` | tinyint |  | Quotation status |
| `tkl_adres_no` | int |  | Address sequence number |
| `tkl_Sorumlu_Kod` | nvarchar |  | Code of the person responsible for the quotation |
| `tkl_fiyat_liste_no` | int |  | Number of the price list |
| `tkl_ProjeKodu` | nvarchar |  | Project code |
| `tkl_cari_sormerk` | nvarchar |  | Responsibility center on the account side |
| `tkl_stok_sormerk` | nvarchar |  | Responsibility center on the stock side |
| `tkl_harekettipi` | tinyint |  | Line type (stock, service, etc.) |
| `tkl_masraf1` | float |  | Amount of expense 1 |
| `tkl_masraf2` | float |  | Amount of expense 2 |
| `tkl_masraf3` | float |  | Amount of expense 3 |
| `tkl_masraf4` | float |  | Amount of expense 4 |
| `tkl_asgari_miktar` | float |  | Minimum order quantity |
| `tkl_teslimat_suresi` | smallint |  | Delivery time (days) |
| `tkl_yetkili_uid` | uniqueidentifier |  | Key of the account's contact person |
| `tkl_paket_kod` | nvarchar |  | Package code |
| `tkl_isk_mas1` | tinyint |  | Calculation method of the first discount |
| `tkl_Tevkifat_turu` | tinyint |  | Type of VAT withholding |
| `tkl_kapatmanedenkod` | nvarchar |  | Code of the closing reason |
| `tkl_OnaylayanKulNo` | smallint |  | Number of the approving user |
| `tkl_HareketGrupKodu1` | nvarchar |  | First transaction group code |
| `tkl_iptal` | bit |  | 1 if the record is canceled |
| `tkl_create_user` | smallint |  | Number of the user who created the record |
| `tkl_create_date` | datetime |  | Date and time the record was created |
| `tkl_lastup_user` | smallint |  | Number of the user who last changed the record |
| `tkl_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `tkl_stok_kod` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = tkl_stok_kod |
| `tkl_cari_kod` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = tkl_cari_kod |
| `tkl_Sorumlu_Kod` | [`CARI_PERSONEL_TANIMLARI`](01-cari-hesaplar.md#cari_personel_tanimlari) | cari_per_kod = tkl_Sorumlu_Kod |

## PROFORMA_SIPARISLER

Proforma order lines

> The `pro_` prefix is shared with the `PROJELER` table; qualify the fields with a table alias when joining the two.

**Primary key:** `pro_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pro_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `pro_RECno` instead |
| `pro_tarihi` | datetime |  | Document date |
| `pro_teslim_tarih` | datetime |  | Delivery date |
| `pro_tipi` | tinyint |  | 0 received, 1 placed |
| `pro_cinsi` | tinyint |  | Order kind |
| `pro_evrakno_seri` | nvarchar |  | Document series |
| `pro_evrakno_sira` | int |  | Document sequence number |
| `pro_satirno` | int |  | Line number |
| `pro_belge_no` | nvarchar |  | Document number |
| `pro_saticikodu` | nvarchar |  | Code of the salesperson |
| `pro_mustkodu` | nvarchar |  | Account code |
| `pro_stokkodu` | nvarchar |  | Stock code |
| `pro_bfiyati` | float |  | Unit price |
| `pro_miktar` | float |  | Quantity |
| `pro_tesmiktari` | float |  | Quantity delivered |
| `pro_tutari` | float |  | Amount |
| `pro_vergi` | float |  | VAT amount |
| `pro_aciklama` | nvarchar |  | Description |
| `pro_depono` | int |  | Warehouse number |
| `pro_dovizcinsi` | tinyint |  | Currency |
| `pro_dovizkuru` | float |  | Exchange rate |
| `pro_firmano` | int |  | Company number |
| `pro_subeno` | int |  | Branch number |
| `pro_iskonto1` | float |  | Amount of discount 1 |
| `pro_iskonto2` | float |  | Amount of discount 2 |
| `pro_iskonto3` | float |  | Amount of discount 3 |
| `pro_iskonto4` | float |  | Amount of discount 4 |
| `pro_iskonto5` | float |  | Amount of discount 5 |
| `pro_iskonto6` | float |  | Amount of discount 6 |
| `pro_masraf1` | float |  | Amount of the first expense |
| `pro_vergipntr` | tinyint |  | Tax index |
| `pro_opno` | int |  | Payment plan number or due date information |
| `pro_altdovizkuru` | float |  | Alternative currency exchange rate |
| `pro_adresno` | int |  | Sequence number of the shipping address |
| `pro_teslimturu` | nvarchar |  | Delivery type code |
| `pro_kapat` | bit |  | 1 if closed |
| `pro_belge_tarihi` | datetime |  | Document date |
| `pro_gecerlilik_tarihi` | datetime |  | Expiry date of validity |
| `pro_projekodu` | nvarchar |  | Project code |
| `pro_aciklama2` | nvarchar |  | Second description |
| `pro_promosyon_fl` | bit |  | 1 if it is a promotion line |
| `pro_iptal` | bit |  | 1 if the record is canceled |
| `pro_create_user` | smallint |  | Number of the user who created the record |
| `pro_create_date` | datetime |  | Date and time the record was created |
| `pro_lastup_user` | smallint |  | Number of the user who last changed the record |
| `pro_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `pro_stokkodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = pro_stokkodu |
| `pro_mustkodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = pro_mustkodu |

## SATINALMA_TALEPLERI

Purchase requisitions of departments

**Primary key:** `stl_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `stl_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `stl_RECno` instead |
| `stl_tarihi` | datetime |  | Requisition date |
| `stl_teslim_tarihi` | datetime |  | Requested delivery date |
| `stl_evrak_seri` | nvarchar |  | Document series |
| `stl_evrak_sira` | int |  | Document sequence number |
| `stl_satir_no` | int |  | Line number |
| `stl_belge_no` | nvarchar |  | Document number |
| `stl_belge_tarihi` | datetime |  | Document date |
| `stl_Stok_kodu` | nvarchar |  | Stock code |
| `stl_Satici_Kodu` | nvarchar |  | Account code of the suggested vendor |
| `stl_miktari` | float |  | Requested quantity |
| `stl_teslim_miktari` | float |  | Quantity converted to an order |
| `stl_aciklama` | nvarchar |  | Description |
| `stl_aciklama2` | nvarchar |  | Second description |
| `stl_depo_no` | int |  | Warehouse number |
| `stl_kapat_fl` | bit |  | 1 if closed |
| `stl_projekodu` | nvarchar |  | Project code |
| `stl_birim_pntr` | - |  | Unit index |
| `stl_Sor_Merk` | nvarchar |  | Responsibility center code |
| `stl_talep_eden` | nvarchar |  | Code of the requester |
| `stl_harekettipi` | - |  | Line type (stock, service, etc.) |
| `stl_OnaylayanKulNo` | - |  | Number of the approving user |
| `stl_firmano` | int |  | Company number |
| `stl_subeno` | int |  | Branch number |
| `stl_kapatmanedenkod` | nvarchar |  | Code of the closing reason |
| `stl_parti_kodu` | nvarchar |  | Batch code |
| `stl_lot_no` | int |  | Lot number |
| `stl_cagrilabilir_fl` | - |  | 1 if it can be called into an order |
| `stl_HareketGrupKodu1` | nvarchar |  | First transaction group code |
| `stl_iptal` | bit |  | 1 if the record is canceled |
| `stl_create_user` | smallint |  | Number of the user who created the record |
| `stl_create_date` | datetime |  | Date and time the record was created |
| `stl_lastup_user` | smallint |  | Number of the user who last changed the record |
| `stl_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `stl_Stok_kodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = stl_Stok_kodu |
| `stl_Satici_Kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = stl_Satici_Kodu |

## IADE_TALEPLERI

Customers' return requests

**Primary key:** `itlp_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `itlp_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `itlp_RECno` instead |
| `itlp_tarihi` | datetime |  | Requisition date |
| `itlp_evrak_seri` | nvarchar |  | Document series |
| `itlp_evrak_sira` | int |  | Document sequence number |
| `itlp_satir_no` | int |  | Line number |
| `itlp_belge_no` | nvarchar |  | Document number |
| `itlp_stok_kodu` | nvarchar |  | Stock code |
| `itlp_musteri_kodu` | nvarchar |  | Account code |
| `itlp_miktari` | float |  | Quantity requested to be returned |
| `itlp_aciklama` | nvarchar |  | Description |
| `itlp_depo_no` | int |  | Warehouse number |
| `itlp_firmano` | int |  | Company number |
| `itlp_subeno` | int |  | Branch number |
| `itlp_teslim_miktari` | float |  | Return quantity received |
| `itlp_teslim_tarihi` | datetime |  | Delivery date |
| `itlp_belge_tarihi` | datetime |  | Document date |
| `itlp_birim_fiyat` | float |  | Unit price |
| `itlp_tutar` | float |  | Amount |
| `itlp_doviz_cinsi` | tinyint |  | Currency |
| `itlp_projekodu` | nvarchar |  | Project code |
| `itlp_kapat_fl` | bit |  | 1 if closed |
| `itlp_kapatmanedenkod` | nvarchar |  | Code of the closing reason |
| `itlp_onaylayan_kulno` | smallint |  | Number of the approving user |
| `itlp_iptal` | bit |  | 1 if the record is canceled |
| `itlp_create_user` | smallint |  | Number of the user who created the record |
| `itlp_create_date` | datetime |  | Date and time the record was created |
| `itlp_lastup_user` | smallint |  | Number of the user who last changed the record |
| `itlp_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `itlp_stok_kodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = itlp_stok_kodu |
| `itlp_musteri_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = itlp_musteri_kodu |

## EVRAK_ACIKLAMALARI

Description lines at the foot of documents and delivery details

> To find which document a description belongs to, match the table number, type, series and sequence together. For example `egk_dosyano = 16` is used for stock movements, 51 for account transactions and 21 for orders.

**Primary key:** `egk_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `egk_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `egk_RECno` instead |
| `egk_dosyano` | smallint |  | Number of the table the description belongs to |
| `egk_hareket_tip` | tinyint |  | Movement type of the document |
| `egk_evr_tip` | tinyint |  | Document type |
| `egk_evr_seri` | nvarchar |  | Document series |
| `egk_evr_sira` | int |  | Document sequence number |
| `egk_evr_ustkod` | nvarchar |  | Parent code of the document |
| `egk_evr_doksayisi` | smallint |  | How many times the document was printed |
| `egk_evracik1` | nvarchar |  | Description line 1 |
| `egk_evracik2` | nvarchar |  | Description line 2 |
| `egk_evracik3` | nvarchar |  | Description line 3 |
| `egk_evracik4` | nvarchar |  | Description line 4 |
| `egk_evracik5` | nvarchar |  | Description line 5 |
| `egk_evracik6` | nvarchar |  | Description line 6 |
| `egk_evracik7` | nvarchar |  | Description line 7 |
| `egk_evracik8` | nvarchar |  | Description line 8 |
| `egk_evracik9` | nvarchar |  | Description line 9 |
| `egk_evracik10` | nvarchar |  | Description line 10 |
| `egk_kargokodu` | nvarchar |  | Code of the shipping carrier |
| `egk_kargono` | nvarchar |  | Shipment tracking number |
| `egk_tesaltarihi` | datetime |  | Date of receipt |
| `egk_tesalkisi` | nvarchar |  | Person who received it |
| `egk_emailsayisi` | smallint |  | How many times the document was e-mailed |
| `egk_iptal` | bit |  | 1 if the record is canceled |
| `egk_create_user` | smallint |  | Number of the user who created the record |
| `egk_create_date` | datetime |  | Date and time the record was created |
| `egk_lastup_user` | smallint |  | Number of the user who last changed the record |
| `egk_lastup_date` | datetime |  | Date and time of the last change |

## TESLIM_TURLERI

Delivery terms definitions

**Primary key:** `tslt_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `tslt_Guid` | uniqueidentifier |  | Record key (v16 and later) |
| `tslt_kod` | nvarchar |  | Delivery type code |
| `tslt_ismi` | nvarchar |  | Delivery type name |
| `tslt_iptal` | bit |  | 1 if the record is canceled |
| `tslt_create_user` | smallint |  | Number of the user who created the record |
| `tslt_create_date` | datetime |  | Date and time the record was created |
| `tslt_lastup_user` | smallint |  | Number of the user who last changed the record |
| `tslt_lastup_date` | datetime |  | Date and time of the last change |

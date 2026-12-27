# Additional Sales, Inventory and System Tables

[← Home](../README.md) · [Türkçe](../../moduller/20-satis-stok-ve-sistem-ek.md) · 51 tables

| Table | Description |
|---|---|
| [`STOK_KOD_ALTERNATIFLERI`](#stok_kod_alternatifleri) | Alternative item codes |
| [`STOK_CARI_KAMPANYA_TANIMLARI`](#stok_cari_kampanya_tanimlari) | Item and account campaigns |
| [`STOK_HAREKET_MALIYET_DETAYLARI`](#stok_hareket_maliyet_detaylari) | Cost details of stock transactions |
| [`STOK_HAREKETLERINE_MALIYET_YANSITMA`](#stok_hareketlerine_maliyet_yansitma) | Costs reflected to stock transactions |
| [`ASORTI_TANIM_KODLARI`](#asorti_tanim_kodlari) | Assortment codes |
| [`KONSINYE_HAREKETLERI_OZET`](#konsinye_hareketleri_ozet) | Summaries of consignment transactions |
| [`CIRO_PRIMLERI`](#ciro_primleri) | Turnover bonuses |
| [`PROFORMA_FIYAT_DEGISIKLIKLERI`](#proforma_fiyat_degisiklikleri) | Price changes in proforma documents |
| [`TRANSFER_SIPARISLERI`](#transfer_siparisleri) | Transfer orders |
| [`TRANSFER_IRSALIYELERI`](#transfer_irsaliyeleri) | Transfer delivery notes |
| [`CEKI_LISTESI`](#ceki_listesi) | Packing list |
| [`CARI_DEGERLENDIRME_FORMU`](#cari_degerlendirme_formu) | Account evaluation forms |
| [`CARI_PERFORMANS_KRITERLERI`](#cari_performans_kriterleri) | Account performance criteria |
| [`CARI_EVRAKFORMLARI`](#cari_evrakformlari) | Document designs per account |
| [`SHOP_PROMOSYON_TANIMLARI`](#shop_promosyon_tanimlari) | Shop promotions |
| [`SHOP_PROMOSYON_UYGULAMA_TANIMLARI`](#shop_promosyon_uygulama_tanimlari) | Rules for applying shop promotions |
| [`PUAN_HEDIYE_CEKI_HAREKETLERI`](#puan_hediye_ceki_hareketleri) | Loyalty point and gift voucher transactions |
| [`POS_ODEME_TANIMLARI`](#pos_odeme_tanimlari) | Point of sale payment types |
| [`POS_SOZLESME_TANIMLARI`](#pos_sozlesme_tanimlari) | POS contracts |
| [`OKC_HAREKETLERI`](#okc_hareketleri) | Cash register (OKC) transactions |
| [`TERAZILER`](#teraziler) | Scales |
| [`GUMRUK_TANIMLARI`](#gumruk_tanimlari) | Customs offices |
| [`EDI_TCGB_BELGE_TANIMLARI`](#edi_tcgb_belge_tanimlari) | Customs declaration document definitions |
| [`EDI_TCGB_KALEMLERI`](#edi_tcgb_kalemleri) | Customs declaration items |
| [`EDI_TCGB_OLCU_BIRIMLERI`](#edi_tcgb_olcu_birimleri) | Customs declaration units of measure |
| [`EDI_MUAFIYET_TANIMLARI`](#edi_muafiyet_tanimlari) | Customs exemption definitions |
| [`EBIRLIK_AMBALAJ_TANIMLARI`](#ebirlik_ambalaj_tanimlari) | Exporters' association (e-Birlik) package types |
| [`ONAYLI_EVRAKLAR`](#onayli_evraklar) | Approved documents |
| [`EVRAK_BELGE_RESIMLERI`](#evrak_belge_resimleri) | Document images attached to records |
| [`GRUP_KULLANICILARI`](#grup_kullanicilari) | Members of user groups |
| [`KULLANICI_AKSIYONLARI`](#kullanici_aksiyonlari) | User actions |
| [`HATIRLATMALAR`](#hatirlatmalar) | Reminders |
| [`KISA_MESAJ_SABLONLARI`](#kisa_mesaj_sablonlari) | Text message (SMS) templates |
| [`PROGRAM_LOGLARI`](#program_loglari) | Program log records |
| [`MULTIKOD_TANIMLARI`](#multikod_tanimlari) | Multiple code definitions |
| [`UNITCODE_TANIMLARI`](#unitcode_tanimlari) | International unit codes |
| [`VERI_AMBARI_PARAMETRELERI`](#veri_ambari_parametreleri) | Data warehouse parameters |
| [`CARI_GRUPLARI_SATIS_FATURALARI_KUPU`](#cari_gruplari_satis_faturalari_kupu) | Analysis cube of sales invoices by account group |
| [`MASRAF_HESAPLARI_ANALIZ_KUPU`](#masraf_hesaplari_analiz_kupu) | Analysis cube of expense accounts |
| [`STOK_ENVANTER_SATIS_DEVIR_HIZI_KUPU`](#stok_envanter_satis_devir_hizi_kupu) | Analysis cube of inventory, sales and stock turnover |
| [`STOK_HIZMET_CARI_GRUP_SATIS_ANALIZ_KUPU`](#stok_hizmet_cari_grup_satis_analiz_kupu) | Sales analysis cube by item, service and account group |
| [`STOK_IHTIYAC_ANALIZ_KUPU`](#stok_ihtiyac_analiz_kupu) | Analysis cube of item requirements: incoming and outgoing quantities |
| [`STOK_MASRAF_CARI_GRUP_ALIS_ANALIZ_KUPU`](#stok_masraf_cari_grup_alis_analiz_kupu) | Purchase analysis cube by item, expense and account group |
| [`STOK_MUSTERI_GRUP_SATIS_KARLILIK_KUPU`](#stok_musteri_grup_satis_karlilik_kupu) | Sales profitability analysis cube by item and customer group |
| [`ETIKET`](#etiket) | List of items whose labels will be printed |
| [`ETIKETBAS`](#etiketbas) | Label printing documents |
| [`ILISKILER`](#iliskiler) | Records of meetings and relations with accounts |
| [`PCARIHAR`](#pcarihar) | Sales slips transferred from the cash register (POS) |
| [`POS_ONLINE_TRANSFER_LOGLARI`](#pos_online_transfer_loglari) | Log of the online transfers to the cash registers |
| [`POZISYON_BAYRAKLARI`](#pozisyon_bayraklari) | Flags that control sales, orders and goods receipt of an item |
| [`SHOP_PROMOSYON_SORGULARI`](#shop_promosyon_sorgulari) | Queries used in shop promotions |

## STOK_KOD_ALTERNATIFLERI

Alternative item codes

**Primary key:** `sak_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sak_Guid` | uniqueidentifier |  | Key of the record |
| `sak_altgrupno` | smallint |  | Number of the alternative code group |
| `sak_altalanno` | smallint |  | Number of the alternative code field |
| `sak_altkodu` | nvarchar |  | Alternative code |
| `sak_altaciklama` | nvarchar |  | Alternative description |

## STOK_CARI_KAMPANYA_TANIMLARI

Item and account campaigns

**Primary key:** `kampanya_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `kampanya_Guid` | uniqueidentifier |  | Key of the record |
| `kampanya_stok_kod` | nvarchar |  | Stock code |
| `kampanya_cari_kod` | nvarchar |  | Account code |
| `kampanya_aciklama` | nvarchar |  | Description |
| `kampanya_ilave_vade` | int |  | Additional payment days |
| `kampanya_ilave_iskonto` | float |  | Additional discount |
| `kampanya_iskonto_no` | tinyint |  | Discount number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `kampanya_stok_kod` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = kampanya_stok_kod |
| `kampanya_cari_kod` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = kampanya_cari_kod |

## STOK_HAREKET_MALIYET_DETAYLARI

Cost details of stock transactions

**Primary key:** `shd_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `shd_Guid` | uniqueidentifier |  | Key of the record |
| `shd_tipi` | tinyint |  | Type |
| `shd_hesap_kodu` | nvarchar |  | Account code |
| `shd_srm_merkezi` | nvarchar |  | Responsibility center |
| `shd_yuklenen_maliyet_ana` | float |  | Charged cost, main currency |
| `shd_yuklenen_maliyet_alt` | float |  | Charged cost, alternative currency |
| `shd_yuklenen_maliyet_orj` | float |  | Charged cost, original currency |
| `shd_stok_hareket_uid` | uniqueidentifier |  | Key of the stock movement |
| `shd_tuketim_stok_giris_recno` | int |  | Receipt record of the consumed item |
| `shd_tuketim_stok_miktari` | float |  | Quantity of the item consumed |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `shd_hesap_kodu` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | muh_hesap_kod = shd_hesap_kodu |
| `shd_srm_merkezi` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = shd_srm_merkezi |
| `shd_stok_hareket_uid` | [`STOK_HAREKETLERI`](04-stok-hareketleri-ve-depo.md#stok_hareketleri) | sth_Guid = shd_stok_hareket_uid |

## STOK_HAREKETLERINE_MALIYET_YANSITMA

Costs reflected to stock transactions

**Primary key:** `shmy_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `shmy_Guid` | uniqueidentifier |  | Key of the record |
| `shmy_tarihi` | datetime |  | Date |
| `shmy_evrakno_seri` | nvarchar |  | Document series |
| `shmy_evrakno_sira` | int |  | Document sequence number |
| `shmy_satirno` | int |  | Line number |
| `shmy_har_uid` | uniqueidentifier |  | Key of the linked movement |
| `shmy_ilave_maliyet_ana` | float |  | Additional cost, main currency |
| `shmy_ilave_maliyet_alt` | float |  | Additional cost, alternative currency |
| `shmy_ilave_maliyet_orj` | float |  | Additional cost, original currency |
| `shmy_aciklama` | nvarchar |  | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `shmy_har_uid` | [`STOK_HAREKETLERI`](04-stok-hareketleri-ve-depo.md#stok_hareketleri) | sth_Guid = shmy_har_uid |

## ASORTI_TANIM_KODLARI

Assortment codes

**Primary key:** `AsortiTan_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AsortiTan_Guid` | uniqueidentifier |  | Key of the record |
| `AsortiTan_Kodu` | nvarchar |  | Code |
| `AsortiTan_Aciklama` | nvarchar |  | Description |

## KONSINYE_HAREKETLERI_OZET

Summaries of consignment transactions

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `kho_firmano` | int |  | Company number |
| `kho_subeno` | int |  | Branch number |
| `kho_StokKodu` | nvarchar |  | Stock code |
| `kho_SrmMerkezi` | nvarchar |  | Responsibility center code |
| `kho_ProjeKodu` | nvarchar |  | Project code |
| `kho_Depo` | int |  | Warehouse number |
| `kho_MaliYil` | int |  | Fiscal year |
| `kho_Donem` | tinyint |  | Period |
| `kho_HareketCins` | tinyint |  | Transaction kind |
| `kho_GirisNormal` | float |  | Normal receipt quantity |
| `kho_GirisIade` | float |  | Return receipt quantity |
| `kho_CikisNormal` | float |  | Normal issue quantity |
| `kho_CikisIade` | float |  | Return issue quantity |
| `kho_FaturalananGirisNormal` | float |  | Invoiced normal receipt quantity |
| `kho_FaturalananGirisIade` | float |  | Invoiced return receipt quantity |
| `kho_FaturalananCikisNormal` | float |  | Invoiced normal issue quantity |
| `kho_FaturalananCikisIade` | float |  | Invoiced return issue quantity |
| `kho_IslemGorenGirisNormal` | float |  | Processed normal receipt quantity |
| `kho_IslemGorenGirisIade` | float |  | Processed return receipt quantity |
| `kho_IslemGorenCikisNormal` | float |  | Processed normal issue quantity |
| `kho_IslemGorenCikisIade` | float |  | Processed return issue quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `kho_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = kho_firmano |
| `kho_StokKodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = kho_StokKodu |
| `kho_SrmMerkezi` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = kho_SrmMerkezi |
| `kho_ProjeKodu` | [`PROJELER`](08-muhasebe.md#projeler) | pro_kodu = kho_ProjeKodu |
| `kho_Depo` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | dep_no = kho_Depo |

## CIRO_PRIMLERI

Turnover bonuses

**Primary key:** `cpr_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `cpr_Guid` | uniqueidentifier |  | Key of the record |
| `cpr_firmano` | int |  | Company number |
| `cpr_subeno` | int |  | Branch number |
| `cpr_baglicarikod` | nvarchar |  | Linked account code |
| `cpr_numarasi` | int |  | Number |
| `cpr_carisozlesmekodu` | nvarchar |  | Account contract code |
| `cpr_satirno` | int |  | Line number |
| `cpr_tarihi` | datetime |  | Date |
| `cpr_aciklama` | nvarchar |  | Description |
| `cpr_uygulamasekli` | tinyint |  | How it is applied |
| `cpr_iadelergozardi` | tinyint |  | Whether returns are ignored |
| `cpr_hesapsekli` | tinyint |  | Calculation method |
| `cpr_stokindex` | tinyint |  | Type of the first criterion |
| `cpr_stokbaglantikodu` | nvarchar |  | Code of the first criterion |
| `cpr_stokindex2` | tinyint |  | Type of criterion 2 |
| `cpr_stokindex3` | tinyint |  | Type of criterion 3 |
| `cpr_stokindex4` | tinyint |  | Type of criterion 4 |
| `cpr_stokindex5` | tinyint |  | Type of criterion 5 |
| `cpr_stokbaglantikodu2` | nvarchar |  | Code of criterion 2 |
| `cpr_stokbaglantikodu3` | nvarchar |  | Code of criterion 3 |
| `cpr_stokbaglantikodu4` | nvarchar |  | Code of criterion 4 |
| `cpr_stokbaglantikodu5` | nvarchar |  | Code of criterion 5 |
| `cpr_srmmrkkodu` | nvarchar |  | Responsibility center code |
| `cpr_stoksrmmrkkodu` | nvarchar |  | Item responsibility center code |
| `cpr_hizmetkodu` | nvarchar |  | Service code |
| `cpr_baslangictarihi` | datetime |  | Start date |
| `cpr_bitistarihi` | datetime |  | End date |
| `cpr_primeesasdeger1` | float |  | Commission base value of step 1 |
| `cpr_primeesasdeger2` | float |  | Commission base value of step 2 |
| `cpr_primeesasdeger3` | float |  | Commission base value of step 3 |
| `cpr_primeesasdeger4` | float |  | Commission base value of step 4 |
| `cpr_primeesasdeger5` | float |  | Commission base value of step 5 |
| `cpr_primorani1` | float |  | Commission rate of step 1 |
| `cpr_primorani2` | float |  | Commission rate of step 2 |
| `cpr_primorani3` | float |  | Commission rate of step 3 |
| `cpr_primorani4` | float |  | Commission rate of step 4 |
| `cpr_primorani5` | float |  | Commission rate of step 5 |
| `cpr_faturaseri` | nvarchar |  | Invoice series |
| `cpr_faturasira` | int |  | Invoice sequence number |
| `cpr_odemeplani` | int |  | Payment plan number |
| `cpr_altcaridegerlendir` | bit |  | Whether sub-accounts are included |
| `cpr_fiyatfarkidegerlendirme` | bit |  | Whether price differences are included |
| `cpr_ciroprimfaturatipi` | tinyint |  | Turnover commission invoice type |
| `cpr_primevergidahil` | bit |  | 1 if tax is included in the commission base |
| `cpr_depono` | int |  | Warehouse number |
| `cpr_irseliyedegerlendir` | bit |  | Whether delivery notes are included |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `cpr_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = cpr_firmano |
| `cpr_baglicarikod` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = cpr_baglicarikod |
| `cpr_carisozlesmekodu` | [`CARI_HESAP_SOZLESMELERI`](01-cari-hesaplar.md#cari_hesap_sozlesmeleri) | csoz_sozlesmekodu = cpr_carisozlesmekodu |
| `cpr_srmmrkkodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = cpr_srmmrkkodu |
| `cpr_hizmetkodu` | [`HIZMET_HESAPLARI`](10-hizmet-masraf-demirbas.md#hizmet_hesaplari) | hiz_kod = cpr_hizmetkodu |
| `cpr_odemeplani` | [`ODEME_PLANLARI`](02-cari-hareketler.md#odeme_planlari) | odp_no = cpr_odemeplani |
| `cpr_depono` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | dep_no = cpr_depono |

## PROFORMA_FIYAT_DEGISIKLIKLERI

Price changes in proforma documents

**Primary key:** `prfd_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `prfd_Guid` | uniqueidentifier |  | Key of the record |
| `prfd_evrak_satir_no` | int |  | Line number |
| `prfd_evrak_seri_no` | nvarchar |  | Document series |
| `prfd_evrak_sira_no` | int |  | Document sequence number |
| `prfd_evrak_tarih` | datetime |  | Document date |
| `prfd_belge_no` | nvarchar |  | Document number |
| `prfd_belge_tarih` | datetime |  | Document date |
| `prfd_stok_kod` | nvarchar |  | Stock code |
| `prfd_tarih` | datetime |  | Date |
| `prfd_saat` | tinyint |  | Time |
| `prfd_fiyat_deg_neden` | tinyint |  | Reason of the price change |
| `prfd_fiyat_no` | int |  | Number of the price list |
| `prfd_eskifiy_tutar` | float |  | Previous price |
| `prfd_eskifiy_doviz` | tinyint |  | Currency of the previous price |
| `prfd_eskifiy_iskonto` | nvarchar |  | Old price discount |
| `prfd_eskifiy_opno` | int |  | Payment plan of the previous price |
| `prfd_yenifiy_tutar` | float |  | New price |
| `prfd_yenifiy_doviz` | tinyint |  | Currency of the new price |
| `prfd_yenifiy_iskonto` | nvarchar |  | New price discount |
| `prfd_eski_karorani` | float |  | Previous profit margin |
| `prfd_yeni_karorani` | float |  | New profit margin |
| `prfd_depo_no` | int |  | Warehouse number |
| `prfd_kapat_fl` | bit |  | 1 if closed |
| `prfd_oncekifiy_tutar` | float |  | Previous price |
| `prfd_oncekifiy_doviz` | tinyint |  | Currency of the previous price |
| `prfd_kapatmanedenkod` | nvarchar |  | Code of the closing reason |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `prfd_stok_kod` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = prfd_stok_kod |
| `prfd_depo_no` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | dep_no = prfd_depo_no |
| `prfd_kapatmanedenkod` | [`KAPAMA_NEDENLERI_TANIMLARI`](15-diger-tablolar.md#kapama_nedenleri_tanimlari) | Kpm_kod = prfd_kapatmanedenkod |

## TRANSFER_SIPARISLERI

Transfer orders

**Primary key:** `transsip_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `transsip_Guid` | uniqueidentifier |  | Key of the record |
| `transsip_firmano` | int |  | Company number |
| `transsip_subeno` | int |  | Branch number |
| `transsip_tarih` | datetime |  | Date |
| `transsip_teslim_tarih` | datetime |  | Delivery date |
| `transsip_evrakno_seri` | nvarchar |  | Document series |
| `transsip_evrakno_sira` | int |  | Document sequence number |
| `transsip_satirno` | int |  | Line number |
| `transsip_belgeno` | nvarchar |  | Document number |
| `transsip_belge_tarih` | datetime |  | Document date |
| `transsip_talepcarikodu` | nvarchar |  | Code of the requesting account |
| `transsip_talepcariadresno` | int |  | Address number of the requesting account |
| `transsip_temincarikodu` | nvarchar |  | Code of the supplying account |
| `transsip_temincariadresno` | int |  | Address number of the supplying account |
| `transsip_plasiyer_kodu` | nvarchar |  | Code of the sales representative |
| `transsip_stok_kod` | nvarchar |  | Stock code |
| `transsip_b_fiyat` | float |  | Unit price |
| `transsip_miktar` | float |  | Quantity |
| `transsip_birim_pntr` | tinyint |  | Unit index |
| `transsip_teslim_miktar` | float |  | Quantity delivered |
| `transsip_tutar` | float |  | Amount |
| `transsip_iskonto_1` | float |  | Amount of discount 1 |
| `transsip_iskonto_2` | float |  | Amount of discount 2 |
| `transsip_iskonto_3` | float |  | Amount of discount 3 |
| `transsip_iskonto_4` | float |  | Amount of discount 4 |
| `transsip_iskonto_5` | float |  | Amount of discount 5 |
| `transsip_iskonto_6` | float |  | Amount of discount 6 |
| `transsip_masraf_1` | float |  | Amount of expense 1 |
| `transsip_masraf_2` | float |  | Amount of expense 2 |
| `transsip_masraf_3` | float |  | Amount of expense 3 |
| `transsip_masraf_4` | float |  | Amount of expense 4 |
| `transsip_vergi_pntr` | tinyint |  | Tax index |
| `transsip_vergi` | float |  | VAT amount |
| `transsip_opno` | int |  | Payment plan number |
| `transsip_aciklama` | nvarchar |  | Description |
| `transsip_OnaylayanKulNo` | smallint |  | Number of the approving user |
| `transsip_vergisiz_fl` | bit |  | 1 on a line without tax |
| `transsip_kapat_fl` | bit |  | 1 if closed |
| `transsip_cari_sormerk` | nvarchar |  | Responsibility center on the account side |
| `transsip_stok_sormerk` | nvarchar |  | Responsibility center on the stock side |
| `transsip_doviz_cinsi` | tinyint |  | Currency |
| `transsip_doviz_kuru` | float |  | Exchange rate |
| `transsip_alt_doviz_kuru` | float |  | Alternative currency exchange rate |
| `transsip_teslimturu` | nvarchar |  | Delivery type code |
| `transsip_cagrilabilir_fl` | bit |  | 1 if it can be called from another document |
| `transsip_aciklama2` | nvarchar |  | Second description |
| `transsip_kar_orani` | float |  | Profit margin |
| `transsip_durumu` | tinyint |  | Status |
| `transsip_parti_kodu` | nvarchar |  | Batch code |
| `transsip_lot_no` | int |  | Lot number |
| `transsip_projekodu` | nvarchar |  | Project code |
| `transsip_fiyat_liste_no` | int |  | Number of the list the price came from |
| `transsip_otvtutari` | float |  | Special consumption tax (OTV) amount |
| `transsip_paket_kodu` | nvarchar |  | Package code |
| `transsip_kapatmanedenkod` | nvarchar |  | Code of the closing reason |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `transsip_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = transsip_firmano |
| `transsip_talepcarikodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = transsip_talepcarikodu |
| `transsip_temincarikodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = transsip_temincarikodu |
| `transsip_plasiyer_kodu` | [`CARI_PERSONEL_TANIMLARI`](01-cari-hesaplar.md#cari_personel_tanimlari) | cari_per_kod = transsip_plasiyer_kodu |
| `transsip_stok_kod` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = transsip_stok_kod |
| `transsip_opno` | [`ODEME_PLANLARI`](02-cari-hareketler.md#odeme_planlari) | odp_no = transsip_opno |
| `transsip_OnaylayanKulNo` | [`KULLANICILAR`](14-genel-tanimlar.md#kullanicilar) | User_no = transsip_OnaylayanKulNo |
| `transsip_cari_sormerk` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = transsip_cari_sormerk |
| `transsip_stok_sormerk` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = transsip_stok_sormerk |
| `transsip_teslimturu` | [`TESLIM_TURLERI`](06-siparis-ve-teklif.md#teslim_turleri) | tslt_kod = transsip_teslimturu |
| `transsip_parti_kodu` | [`PARTILOT`](03-stok-kartlari.md#partilot) | pl_partikodu = transsip_parti_kodu |
| `transsip_projekodu` | [`PROJELER`](08-muhasebe.md#projeler) | pro_kodu = transsip_projekodu |
| `transsip_fiyat_liste_no` | [`STOK_SATIS_FIYAT_LISTE_TANIMLARI`](05-fiyat-ve-kosullar.md#stok_satis_fiyat_liste_tanimlari) | sfl_sirano = transsip_fiyat_liste_no |
| `transsip_kapatmanedenkod` | [`KAPAMA_NEDENLERI_TANIMLARI`](15-diger-tablolar.md#kapama_nedenleri_tanimlari) | Kpm_kod = transsip_kapatmanedenkod |

## TRANSFER_IRSALIYELERI

Transfer delivery notes

**Primary key:** `transirs_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `transirs_Guid` | uniqueidentifier |  | Key of the record |
| `transirs_firmano` | int |  | Company number |
| `transirs_subeno` | int |  | Branch number |
| `transirs_tarih` | datetime |  | Date |
| `transirs_evrakno_seri` | nvarchar |  | Document series |
| `transirs_evrakno_sira` | int |  | Document sequence number |
| `transirs_satirno` | int |  | Line number |
| `transirs_belge_no` | nvarchar |  | Document number |
| `transirs_belge_tarih` | datetime |  | Document date |
| `transirs_talepcarikodu` | nvarchar |  | Code of the requesting account |
| `transirs_talepcarigrupno` | tinyint |  | Currency group of the requesting account |
| `transirs_talepcariadresno` | int |  | Address number of the requesting account |
| `transirs_temincarikodu` | nvarchar |  | Code of the supplying account |
| `transirs_temincarigrupno` | tinyint |  | Currency group of the supplying account |
| `transirs_temincariadresno` | int |  | Address number of the supplying account |
| `transirs_plasiyer_kodu` | nvarchar |  | Code of the sales representative |
| `transirs_stok_kod` | nvarchar |  | Stock code |
| `transirs_paket_kodu` | nvarchar |  | Package code |
| `transirs_har_doviz_cinsi` | tinyint |  | Transaction currency |
| `transirs_har_doviz_kuru` | float |  | Exchange rate of the movement currency |
| `transirs_alt_doviz_kuru` | float |  | Alternative currency exchange rate |
| `transirs_stok_doviz_cinsi` | tinyint |  | Currency of the stock item |
| `transirs_stok_doviz_kuru` | float |  | Exchange rate of the stock item's currency |
| `transirs_miktar` | float |  | Quantity |
| `transirs_miktar2` | float |  | Second quantity |
| `transirs_birim_pntr` | tinyint |  | Unit index |
| `transirs_birimfiyati` | float |  | Unit price |
| `transirs_tutar` | float |  | Amount |
| `transirs_iskonto1` | float |  | Amount of discount 1 |
| `transirs_iskonto2` | float |  | Amount of discount 2 |
| `transirs_iskonto3` | float |  | Amount of discount 3 |
| `transirs_iskonto4` | float |  | Amount of discount 4 |
| `transirs_iskonto5` | float |  | Amount of discount 5 |
| `transirs_iskonto6` | float |  | Amount of discount 6 |
| `transirs_masraf1` | float |  | Amount of expense 1 |
| `transirs_masraf2` | float |  | Amount of expense 2 |
| `transirs_masraf3` | float |  | Amount of expense 3 |
| `transirs_masraf4` | float |  | Amount of expense 4 |
| `transirs_vergi_pntr` | tinyint |  | Tax index |
| `transirs_vergi` | float |  | VAT amount |
| `transirs_netagirlik` | float |  | Net weight |
| `transirs_odeme_op` | int |  | Payment plan number |
| `transirs_aciklama` | nvarchar |  | Description |
| `transirs_sip_uid` | uniqueidentifier |  | Key of the linked order line |
| `transirs_malkbl_sevk_tarihi` | datetime |  | Goods receipt or shipping date |
| `transirs_cari_srm_merkezi` | nvarchar |  | Account responsibility center |
| `transirs_stok_srm_merkezi` | nvarchar |  | Item responsibility center |
| `transirs_vergisiz_fl` | bit |  | 1 on a line without tax |
| `transirs_maliyet_ana` | float |  | Cost in the main currency |
| `transirs_maliyet_alternatif` | float |  | Cost, alternative currency |
| `transirs_maliyet_orjinal` | float |  | Cost, original currency |
| `transirs_parti_kodu` | nvarchar |  | Batch code |
| `transirs_lot_no` | int |  | Lot number |
| `transirs_proje_kodu` | nvarchar |  | Project code |
| `transirs_otvtutari` | float |  | Special consumption tax (OTV) amount |
| `transirs_brutagirlik` | float |  | Gross weight |
| `transirs_fiyat_liste_no` | int |  | Number of the list the price came from |
| `transirs_talepkomfat_uid` | uniqueidentifier |  | Key of the requesting party's commission invoice |
| `transirs_teminkomfat_uid` | uniqueidentifier |  | Key of the supplying party's commission invoice |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `transirs_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = transirs_firmano |
| `transirs_talepcarikodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = transirs_talepcarikodu |
| `transirs_temincarikodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = transirs_temincarikodu |
| `transirs_plasiyer_kodu` | [`CARI_PERSONEL_TANIMLARI`](01-cari-hesaplar.md#cari_personel_tanimlari) | cari_per_kod = transirs_plasiyer_kodu |
| `transirs_stok_kod` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = transirs_stok_kod |
| `transirs_odeme_op` | [`ODEME_PLANLARI`](02-cari-hareketler.md#odeme_planlari) | odp_no = transirs_odeme_op |
| `transirs_sip_uid` | [`SIPARISLER`](06-siparis-ve-teklif.md#siparisler) | sip_Guid = transirs_sip_uid |
| `transirs_cari_srm_merkezi` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = transirs_cari_srm_merkezi |
| `transirs_stok_srm_merkezi` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = transirs_stok_srm_merkezi |
| `transirs_parti_kodu` | [`PARTILOT`](03-stok-kartlari.md#partilot) | pl_partikodu = transirs_parti_kodu |
| `transirs_proje_kodu` | [`PROJELER`](08-muhasebe.md#projeler) | pro_kodu = transirs_proje_kodu |
| `transirs_fiyat_liste_no` | [`STOK_SATIS_FIYAT_LISTE_TANIMLARI`](05-fiyat-ve-kosullar.md#stok_satis_fiyat_liste_tanimlari) | sfl_sirano = transirs_fiyat_liste_no |

## CEKI_LISTESI

Packing list

**Primary key:** `Ckl_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Ckl_Guid` | uniqueidentifier |  | Key of the record |
| `Ckl_EvrakTip` | tinyint |  | Document type |
| `Ckl_EvrakSeri` | nvarchar |  | Document series |
| `Ckl_EvrakSira` | int |  | Document sequence number |
| `Ckl_StokKodu` | nvarchar |  | Stock code |
| `Ckl_BedenPntr` | tinyint |  | Size index |
| `Ckl_Miktari` | float |  | Quantity |
| `Ckl_AnaAmbalajNo` | smallint |  | Main packaging number |
| `Ckl_AltAmbalajNo` | smallint |  | Inner packaging number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Ckl_StokKodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = Ckl_StokKodu |

## CARI_DEGERLENDIRME_FORMU

Account evaluation forms

**Primary key:** `cdf_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `cdf_Guid` | uniqueidentifier |  | Key of the record |
| `cdf_form_kodu` | nvarchar |  | Form code |
| `cdf_cari_kodu` | nvarchar |  | Account code |
| `cdf_satirno` | int |  | Line number |
| `cdf_tarih` | datetime |  | Date |
| `cdf_kriter_kodu` | nvarchar |  | Criterion code |
| `cdf_puan` | float |  | Points |
| `cdf_sozelpuan` | tinyint |  | Verbal points |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `cdf_cari_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = cdf_cari_kodu |
| `cdf_kriter_kodu` | [`CARI_PERFORMANS_KRITERLERI`](#cari_performans_kriterleri) | cpk_kodu = cdf_kriter_kodu |

## CARI_PERFORMANS_KRITERLERI

Account performance criteria

**Primary key:** `cpk_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `cpk_Guid` | uniqueidentifier |  | Key of the record |
| `cpk_kodu` | nvarchar |  | Code |
| `cpk_adi` | nvarchar |  | Name |
| `cpk_aciklama1` | nvarchar |  | Description 1 |
| `cpk_aciklama2` | nvarchar |  | Description 2 |
| `cpk_aktif` | tinyint |  | Active |
| `cpk_maxpuan` | float |  | Maximum points |
| `cpk_toplamdakipayi` | float |  | Share in the total score |
| `cpk_sozelpuanlar` | nvarchar |  | Verbal rating options |
| `cpk_otoveritipi` | tinyint |  | Type of the data taken automatically |

## CARI_EVRAKFORMLARI

Document designs per account

**Primary key:** `cf_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `cf_Guid` | uniqueidentifier |  | Key of the record |
| `cf_formtipi` | tinyint |  | Form type |
| `cf_carikodu` | nvarchar |  | Account code |
| `cf_yenitipformadi` | nvarchar |  | Name of the new type form |
| `cf_eskitipformadi` | nvarchar |  | Name of the old type form |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `cf_carikodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = cf_carikodu |

## SHOP_PROMOSYON_TANIMLARI

Shop promotions

**Primary key:** `sp_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sp_Guid` | uniqueidentifier |  | Key of the record |
| `sp_kodu` | nvarchar |  | Code |
| `sp_ismi` | nvarchar |  | Name |
| `sp_promosyon_evraktipi` | tinyint |  | Document type the promotion applies to |
| `sp_pos_tipleri` | tinyint |  | POS types |
| `sp_aktif` | bit |  | Active |
| `sp_matrah_grubu` | smallint |  | Tax base group |
| `sp_baslangic_zamani` | datetime |  | Start time |
| `sp_bitis_zamani` | datetime |  | End time |
| `sp_gun_ici_baslangic_saati` | datetime |  | Start time within the day |
| `sp_gun_ici_bitis_saati` | datetime |  | End time within the day |
| `sp_uygulama_gunleri` | tinyint |  | Days it applies |
| `sp_depo_kisit_tipi` | tinyint |  | Warehouse restriction type |
| `sp_depo_listesi` | nvarchar |  | Warehouse list |
| `sp_uygulama_zorunlu` | bit |  | 1 if it must be applied |
| `sp_maksimum_iterasyon` | int |  | Maximum number of repeats |
| `sp_Kazanma_Kriteri` | nvarchar |  | Winning criterion |
| `sp_Uygulama_Sekli` | nvarchar |  | How it is applied |

## SHOP_PROMOSYON_UYGULAMA_TANIMLARI

Rules for applying shop promotions

**Primary key:** `pru_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pru_Guid` | uniqueidentifier |  | Key of the record |
| `pru_Promosyon` | nvarchar |  | Promotion code |
| `pru_Kod` | nvarchar |  | Code |
| `pru_Aciklama` | nvarchar |  | Description |
| `pru_UygulamaKodu` | int |  | Code of the applied benefit |
| `pru_Urunler` | nvarchar |  | Products it applies to |
| `pru_Miktar` | nvarchar |  | Quantity |
| `pru_Deger` | nvarchar |  | Value |
| `pru_MiktarDbl` | float |  | Quantity value |
| `pru_DegerDbl` | float |  | Value to apply |
| `pru_Ozellikler` | tinyint |  | Properties |
| `pru_iskonto_dagitim_sekli` | tinyint |  | Discount allocation method |
| `pru_yuvarlama_tipi` | tinyint |  | Rounding type |
| `pru_yuvarlama_miktar` | float |  | Rounding quantity |
| `pru_eksikse_mesaj` | nvarchar |  | Message shown when the condition is not met |
| `pru_kasa_mesaji` | nvarchar |  | Message shown at the cash register |
| `pru_ekbilgi` | nvarchar |  | Additional information |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `pru_Promosyon` | [`SHOP_PROMOSYON_TANIMLARI`](#shop_promosyon_tanimlari) | sp_kodu = pru_Promosyon |

## PUAN_HEDIYE_CEKI_HAREKETLERI

Loyalty point and gift voucher transactions

**Primary key:** `phc_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `phc_Guid` | uniqueidentifier |  | Key of the record |
| `phc_firmano` | int |  | Company number |
| `phc_subeno` | int |  | Branch number |
| `phc_EvrTip` | tinyint |  | Document type |
| `phc_evrakno_seri` | nvarchar |  | Document series |
| `phc_evrakno_sira` | int |  | Document sequence number |
| `phc_satir_no` | int |  | Line number |
| `phc_puanhcek_tipi` | tinyint |  | Points or gift voucher type |
| `phc_puanhcek_kodu` | nvarchar |  | Code of the points or gift voucher |
| `phc_hcek_seri_no` | nvarchar |  | Gift voucher serial number |
| `phc_cari_kodu` | nvarchar |  | Account code |
| `phc_tarih` | datetime |  | Date |
| `phc_DepoNo` | int |  | Warehouse number |
| `phc_hareket_tipi` | tinyint |  | Movement type |
| `phc_ilk_kullanim_tarih` | datetime |  | First usage date |
| `phc_son_kullanim_tarih` | datetime |  | Last usage date |
| `phc_miktari` | float |  | Quantity |
| `phc_tutari` | float |  | Amount |
| `phc_Kaynak_evraktip` | tinyint |  | Source document type |
| `phc_Kaynak_evrakno_seri` | nvarchar |  | Source document series |
| `phc_Kaynak_evrakno_sira` | int |  | Source document number |
| `phc_Kaynak_promosyon` | nvarchar |  | Code of the source promotion |
| `phc_belge_no` | nvarchar |  | Document number |
| `phc_belge_tarih` | datetime |  | Document date |
| `phc_Plasiyer` | nvarchar |  | Salesperson |
| `phc_Aciklama` | nvarchar |  | Description |
| `phc_ProvizyonID` | nvarchar |  | Authorization identifier |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `phc_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = phc_firmano |
| `phc_cari_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = phc_cari_kodu |
| `phc_DepoNo` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | dep_no = phc_DepoNo |
| `phc_Plasiyer` | [`CARI_PERSONEL_TANIMLARI`](01-cari-hesaplar.md#cari_personel_tanimlari) | cari_per_kod = phc_Plasiyer |

## POS_ODEME_TANIMLARI

Point of sale payment types

**Primary key:** `POT_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `POT_Guid` | uniqueidentifier |  | Key of the record |
| `POT_No` | tinyint |  | Number |
| `POT_Adi` | nvarchar |  | Name |
| `POT_CariCinsi` | tinyint |  | Account type |
| `POT_CariKodu` | nvarchar |  | Account code |
| `POT_DovizCinsi` | tinyint |  | Currency |
| `POT_Tipi` | tinyint |  | Type |
| `POT_KrediKartVadesi` | tinyint |  | Credit card payment days |
| `POT_TaksitSayisi` | tinyint |  | Number of installments |
| `POT_FiyatKodu` | int |  | Price code |
| `POT_CariGrupKodu` | nvarchar |  | Account group code |
| `POT_TCMB_Kodu` | nvarchar |  | Central bank code of the bank |
| `POT_TCMB_Puan` | bit |  | 1 if central bank points are used |
| `POT_GuvenlikKontrolu` | tinyint |  | Whether a security check is made |
| `POT_TaksitTanim1_Adi` | nvarchar |  | Name of instalment option 1 (fields numbered 1 to 24) |
| `POT_TaksitTanim1_Odeme` | int |  | Payment plan of instalment option 1 (fields numbered 1 to 24) |
| `POT_TaksitTanim1_FiyatKodu` | int |  | Price code of instalment option 1 (fields numbered 1 to 24) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `POT_CariKodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = POT_CariKodu |

## POS_SOZLESME_TANIMLARI

POS contracts

**Primary key:** `psz_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `psz_Guid` | uniqueidentifier |  | Key of the record |
| `psz_uye_isyeri_no` | nvarchar |  | Merchant number |
| `psz_uye_isyeri_adi` | nvarchar |  | Merchant name |
| `psz_banka_kodu` | nvarchar |  | Bank code |
| `psz_sor_merk_kodu` | nvarchar |  | Responsibility center code |
| `psz_proje_kodu` | nvarchar |  | Project code |
| `psz_kart_sahip_tipi1` | tinyint |  | Card holder type of term 1 (fields numbered 1 to 50) |
| `psz_taksit_sayisi1` | smallint |  | Number of instalments of term 1 (fields numbered 1 to 50) |
| `psz_valor_gunu1` | smallint |  | Value date days of term 1 (fields numbered 1 to 50) |
| `psz_komisyon_orani1` | float |  | Commission rate of term 1 (fields numbered 1 to 50) |
| `psz_odul_katkisi_orani1` | float |  | Reward contribution rate of term 1 (fields numbered 1 to 50) |
| `psz_erken_odeme_faiz_orani1` | float |  | Early payment interest rate of term 1 (fields numbered 1 to 50) |
| `psz_diger_komisyon_orani1` | float |  | Other commission rate of term 1 (fields numbered 1 to 50) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `psz_banka_kodu` | [`BANKALAR`](07-kasa-ve-banka.md#bankalar) | ban_kod = psz_banka_kodu |
| `psz_sor_merk_kodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = psz_sor_merk_kodu |
| `psz_proje_kodu` | [`PROJELER`](08-muhasebe.md#projeler) | pro_kodu = psz_proje_kodu |

## OKC_HAREKETLERI

Cash register (OKC) transactions

**Primary key:** `okc_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `okc_Guid` | uniqueidentifier |  | Key of the record |
| `okc_fis_no` | int |  | Slip number |
| `okc_fis_tipi` | tinyint |  | Slip type |
| `okc_fis_tarihi` | datetime |  | Slip date |
| `okc_Zrapor_no` | int |  | Z report number |
| `okc_fis_irsaliye_tarihi` | datetime |  | Slip delivery note date |
| `okc_seri_no` | nvarchar |  | Serial number |
| `okc_uuid` | nvarchar |  | Universal document number (UUID) |

## TERAZILER

Scales

**Primary key:** `terazi_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `terazi_Guid` | uniqueidentifier |  | Key of the record |
| `terazi_sirano` | int |  | Sequence number |
| `terazi_ismi` | nvarchar |  | Name |
| `terazi_calisma_mode` | tinyint |  | Working mode |
| `terazi_comstopbit` | tinyint |  | Serial port stop bit |
| `terazi_comparity` | tinyint |  | Serial port parity |
| `terazi_combaudrate` | tinyint |  | Serial port baud rate |
| `terazi_comdatabits` | tinyint |  | Serial port data bits |
| `terazi_comportno` | tinyint |  | Serial port number |
| `terazi_okunacak_karakter` | tinyint |  | Number of characters to read |
| `terazi_baslangic_karakteri` | tinyint |  | Start character |
| `terazi_bilgi_uzunlugu` | tinyint |  | Data length |

## GUMRUK_TANIMLARI

Customs offices

**Primary key:** `gumruk_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `gumruk_Guid` | uniqueidentifier |  | Key of the record |
| `gumruk_gumrukkodu` | nvarchar |  | Code of the customs office |
| `gumruk_gumrukadi` | nvarchar |  | Name of the customs office |
| `gumruk_edikodu` | nvarchar |  | Code in customs data exchange (EDI) |

## EDI_TCGB_BELGE_TANIMLARI

Customs declaration document definitions

**Primary key:** `edibel_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `edibel_Guid` | uniqueidentifier |  | Key of the record |
| `edibel_belgekodu` | smallint |  | Document code |
| `edibel_belgeadi` | nvarchar |  | Document name |

## EDI_TCGB_KALEMLERI

Customs declaration items

**Primary key:** `est_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `est_Guid` | uniqueidentifier |  | Key of the record |
| `est_Har_uid` | uniqueidentifier |  | Key of the linked movement |
| `est_kalemkodu` | nvarchar |  | Code of the declaration line |
| `est_olcukod` | nvarchar |  | Unit code |
| `est_kapcinsi` | nvarchar |  | Package type |
| `est_kapnumarasi` | nvarchar |  | Package number |
| `est_kapadedi` | float |  | Package count |
| `est_kapmarkasi` | nvarchar |  | Package brand |
| `est_odemeadresi` | int |  | Payment address |
| `est_imalatci` | nvarchar |  | Manufacturer |
| `est_muafiyetkod1` | nvarchar |  | Exemption code 1 |
| `est_muafiyetkod2` | nvarchar |  | Exemption code 2 |
| `est_muafiyetkod3` | nvarchar |  | Exemption code 3 |
| `est_muafiyetref1` | nvarchar |  | Reference of exemption 1 |
| `est_muafiyetref2` | nvarchar |  | Reference of exemption 2 |
| `est_muafiyetref3` | nvarchar |  | Reference of exemption 3 |
| `est_muafiyetaciklama1` | nvarchar |  | Exemption description 1 |
| `est_muafiyetaciklama2` | nvarchar |  | Exemption description 2 |
| `est_muafiyetaciklama3` | nvarchar |  | Exemption description 3 |
| `est_ekbelkod1` | smallint |  | Code of attached document 1 |
| `est_ekbelkod2` | smallint |  | Code of attached document 2 |
| `est_ekbelkod3` | smallint |  | Code of attached document 3 |
| `est_ekbelkod4` | smallint |  | Code of attached document 4 |
| `est_ekbelkod5` | smallint |  | Code of attached document 5 |
| `est_ekbelreferansno1` | nvarchar |  | Reference number of attached document 1 |
| `est_ekbelreferansno2` | nvarchar |  | Reference number of attached document 2 |
| `est_ekbelreferansno3` | nvarchar |  | Reference number of attached document 3 |
| `est_ekbelreferansno4` | nvarchar |  | Reference number of attached document 4 |
| `est_ekbelreferansno5` | nvarchar |  | Reference number of attached document 5 |
| `est_ekbelaciklama1` | nvarchar |  | Description of attached document 1 |
| `est_ekbelaciklama2` | nvarchar |  | Description of attached document 2 |
| `est_ekbelaciklama3` | nvarchar |  | Description of attached document 3 |
| `est_ekbelaciklama4` | nvarchar |  | Description of attached document 4 |
| `est_ekbelaciklama5` | nvarchar |  | Description of attached document 5 |
| `est_kotakodu` | nvarchar |  | Quota code |
| `est_ekkod` | nvarchar |  | Additional code |
| `est_istatislikkiymet` | float |  | Statistical value |
| `est_ebirlikambalajkod` | smallint |  | e-Birlik packaging code |
| `est_ebirlik_iplikkodu` | nvarchar |  | e-Birlik yarn code |
| `est_bedelsiz` | bit |  | 1 if free of charge |
| `est_beyannameno` | nvarchar |  | Declaration number |
| `est_beyannametarihi` | datetime |  | Declaration date |
| `est_beyannameSirano` | nvarchar |  | Declaration sequence number |

## EDI_TCGB_OLCU_BIRIMLERI

Customs declaration units of measure

**Primary key:** `ediolc_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ediolc_Guid` | uniqueidentifier |  | Key of the record |
| `ediolc_kodu` | nvarchar |  | Code |
| `ediolc_birimadi` | nvarchar |  | Unit name |

## EDI_MUAFIYET_TANIMLARI

Customs exemption definitions

**Primary key:** `edimuaf_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `edimuaf_Guid` | uniqueidentifier |  | Key of the record |
| `edimuaf_kodu` | nvarchar |  | Code |
| `edimuaf_muafiyet` | nvarchar |  | Exemption |

## EBIRLIK_AMBALAJ_TANIMLARI

Exporters' association (e-Birlik) package types

**Primary key:** `ebramb_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ebramb_Guid` | uniqueidentifier |  | Key of the record |
| `ebramb_kodu` | smallint |  | Code |
| `ebramb_aciklama` | nvarchar |  | Description |

## ONAYLI_EVRAKLAR

Approved documents

**Primary key:** `oe_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `oe_Guid` | uniqueidentifier |  | Key of the record |
| `oe_tablo_no` | smallint |  | Table number of the document |
| `oe_firma_no` | int |  | Company number |
| `oe_evrak_tip` | tinyint |  | Document type |
| `oe_cins_tip` | tinyint |  | Kind of document |
| `oe_evrak_seri` | nvarchar |  | Document series |
| `oe_evrak_sira` | int |  | Document sequence number |
| `oe_evrak_kodu` | nvarchar |  | Document code |
| `oe_onaylayan_1` | int |  | Approving user 1 |
| `oe_onaylayan_2` | int |  | Approving user 2 |
| `oe_onaylayan_3` | int |  | Approving user 3 |
| `oe_onaylayan_4` | int |  | Approving user 4 |
| `oe_onaylayan_5` | int |  | Approving user 5 |
| `oe_onaylama_tarihi_1` | datetime |  | Date of approval 1 |
| `oe_onaylama_tarihi_2` | datetime |  | Date of approval 2 |
| `oe_onaylama_tarihi_3` | datetime |  | Date of approval 3 |
| `oe_onaylama_tarihi_4` | datetime |  | Date of approval 4 |
| `oe_onaylama_tarihi_5` | datetime |  | Date of approval 5 |
| `oe_onay_aciklamasi1_1` | nvarchar |  | Description of approval 1 |
| `oe_onay_aciklamasi1_2` | nvarchar |  | Description of approval 2 |
| `oe_onay_aciklamasi1_3` | nvarchar |  | Description of approval 3 |
| `oe_onay_aciklamasi1_4` | nvarchar |  | Description of approval 4 |
| `oe_onay_aciklamasi1_5` | nvarchar |  | Description of approval 5 |
| `oe_kullanici_limiti_1` | float |  | Limit of approving user 1 |
| `oe_kullanici_limiti_2` | float |  | Limit of approving user 2 |
| `oe_kullanici_limiti_3` | float |  | Limit of approving user 3 |
| `oe_kullanici_limiti_4` | float |  | Limit of approving user 4 |
| `oe_kullanici_limiti_5` | float |  | Limit of approving user 5 |
| `oe_evrak_yekun_1` | float |  | Document total at approval 1 |
| `oe_evrak_yekun_2` | float |  | Document total at approval 2 |
| `oe_evrak_yekun_3` | float |  | Document total at approval 3 |
| `oe_evrak_yekun_4` | float |  | Document total at approval 4 |
| `oe_evrak_yekun_5` | float |  | Document total at approval 5 |
| `oe_onay_tamamlandi_fl` | bit |  | 1 once the approval is complete |
| `oe_kaynak_uid` | uniqueidentifier |  | Key of the source document |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `oe_firma_no` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = oe_firma_no |

## EVRAK_BELGE_RESIMLERI

Document images attached to records

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ei_Key` | int |  | Sequence key |
| `ei_dosyano` | smallint |  | File number |
| `ei_hareket_tip` | tinyint |  | Movement type |
| `ei_evr_tip` | tinyint |  | Document type |
| `ei_evr_seri` | nvarchar |  | Document series |
| `ei_evr_sira` | int |  | Document sequence number |
| `ei_classid` | tinyint |  | Image class |
| `ei_image` | image |  | Image data |
| `ei_aciklama` | nvarchar |  | Description |

## GRUP_KULLANICILARI

Members of user groups

**Primary key:** `gk_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `gk_Guid` | uniqueidentifier |  | Key of the record |
| `gk_groupno` | int |  | User group number |
| `gk_userno` | int |  | User number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `gk_groupno` | [`KULLANICI_GRUPLARI`](15-diger-tablolar.md#kullanici_gruplari) | kg_no = gk_groupno |
| `gk_userno` | [`KULLANICILAR`](14-genel-tanimlar.md#kullanicilar) | User_no = gk_userno |

## KULLANICI_AKSIYONLARI

User actions

**Primary key:** `UsrAct_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `UsrAct_Guid` | uniqueidentifier |  | Key of the record |
| `UsrAct_no` | int |  | Number |
| `UsrAct_login_date` | datetime |  | Login time |
| `UsrAct_DBase` | nvarchar |  | Database |
| `UsrAct_year` | smallint |  | Fiscal year |
| `UsrAct_IP` | nvarchar |  | IP address |
| `UsrAct_PC` | nvarchar |  | Computer name |
| `UsrAct_Domain` | nvarchar |  | Domain |
| `UsrAct_logout_date` | datetime |  | Logout time |
| `UsrAct_Keys` | smallint |  | Number of key presses |
| `UsrAct_RecInsert` | smallint |  | Number of records added |
| `UsrAct_RecDelete` | smallint |  | Number of records deleted |
| `UsrAct_RecUpdate` | smallint |  | Number of records changed |
| `UsrAct_VchrNew` | smallint |  | Number of new documents |
| `UsrAct_VchrDelete` | smallint |  | Number of deleted documents |
| `UsrAct_VchrUpdate` | smallint |  | Number of changed documents |
| `UsrAct_IdleTime` | int |  | Idle time |
| `UsrAct_NoOfMenus` | smallint |  | Number of menus opened |
| `UsrAct_NoOfReports` | smallint |  | Number of reports run |
| `UsrAct_NoOfMacros` | smallint |  | Number of macros run |
| `UsrAct_Program` | nvarchar |  | Program |

## HATIRLATMALAR

Reminders

**Primary key:** `remind_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `remind_Guid` | uniqueidentifier |  | Key of the record |
| `remind_name` | nvarchar |  | Name of the reminder |
| `remind_type` | tinyint |  | Type |
| `remind_time` | int |  | Time |
| `remind_date` | int |  | Date |
| `remind_every` | smallint |  | Repeat interval |
| `remind_note` | nvarchar |  | Note |
| `remind_user` | smallint |  | User number |
| `remind_done` | datetime |  | Date it was done |
| `remind_makro` | nvarchar |  | Macro to run |
| `remind_note1` | nvarchar |  | Additional note 1 |
| `remind_note2` | nvarchar |  | Additional note 2 |

## KISA_MESAJ_SABLONLARI

Text message (SMS) templates

**Primary key:** `sbl_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sbl_Guid` | uniqueidentifier |  | Key of the record |
| `sbl_kodu` | nvarchar |  | Code |
| `sbl_adi` | nvarchar |  | Name |
| `sbl_metni` | nvarchar |  | Message text |
| `sbl_functipi1` | tinyint |  | Function type of field 1 |
| `sbl_functipi2` | tinyint |  | Function type of field 2 |
| `sbl_functipi3` | tinyint |  | Function type of field 3 |
| `sbl_functipi4` | tinyint |  | Function type of field 4 |
| `sbl_functipi5` | tinyint |  | Function type of field 5 |
| `sbl_functipi6` | tinyint |  | Function type of field 6 |
| `sbl_functipi7` | tinyint |  | Function type of field 7 |
| `sbl_functipi8` | tinyint |  | Function type of field 8 |
| `sbl_functipi9` | tinyint |  | Function type of field 9 |
| `sbl_functipi10` | tinyint |  | Function type of field 10 |

## PROGRAM_LOGLARI

Program log records

**Primary key:** `log_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `log_Guid` | uniqueidentifier |  | Key of the record |
| `log_type` | tinyint |  | Type |
| `log_firmano` | int |  | Company number |
| `log_subeno` | int |  | Branch number |
| `log_tarihi` | datetime |  | Date |
| `log_user` | int |  | User number |
| `log_prgno` | smallint |  | Program number |
| `log_menuno` | int |  | Menu number |
| `log_aciklama` | nvarchar |  | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `log_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = log_firmano |

## MULTIKOD_TANIMLARI

Multiple code definitions

**Primary key:** `mcod_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `mcod_Guid` | uniqueidentifier |  | Key of the record |
| `mcod_carikod` | nvarchar |  | Account code |
| `mcod_stokkod` | nvarchar |  | Stock code |
| `mcod_caristok_kod` | nvarchar |  | Item code used by the account |
| `mcod_caristok_ismi` | nvarchar |  | Item name used by the account |
| `mcod_tipi` | tinyint |  | Type |
| `mcod_herseferindeeslestir_fl` | bit |  | 1 if matched every time |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `mcod_carikod` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = mcod_carikod |
| `mcod_stokkod` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = mcod_stokkod |

## UNITCODE_TANIMLARI

International unit codes

**Primary key:** `UC_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `UC_Guid` | uniqueidentifier |  | Key of the record |
| `UC_kod` | nvarchar |  | Code |
| `UC_ismi` | nvarchar |  | Name |
| `UC_aciklama` | nvarchar |  | Description |
| `UC_tipi` | tinyint |  | Type |

## VERI_AMBARI_PARAMETRELERI

Data warehouse parameters

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `VeriAmbariSunucusu` | nvarchar |  | Data warehouse server |
| `AktarimBaslamaSaati` | int |  | Transfer start time |
| `GuncellemeSekli` | tinyint |  | Update method |
| `GuncellemeDegeri` | int |  | Update interval |

## CARI_GRUPLARI_SATIS_FATURALARI_KUPU

Analysis cube of sales invoices by account group

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `cgsfa_server` | nvarchar |  | Server name |
| `cgsfa_veritabani_kodu` | nvarchar |  | Database code |
| `cgsfa_veritabani_adi` | nvarchar |  | Database name |
| `cgsfa_firma_no` | int |  | Company number |
| `cgsfa_firma_adi` | nvarchar |  | Company name |
| `cgsfa_sube_no` | int |  | Branch number |
| `cgsfa_sube_adi` | nvarchar |  | Branch name |
| `cgsfa_tarihi` | datetime |  | Date |
| `cgsfa_yil` | nvarchar |  | Year |
| `cgsfa_ay` | nvarchar |  | Month |
| `cgsfa_hafta` | nvarchar |  | Week |
| `cgsfa_gun` | nvarchar |  | Day |
| `cgsfa_hareket_cins` | nvarchar |  | Movement type |
| `cgsfa_cari_kodu` | nvarchar |  | Account code |
| `cgsfa_cari_ismi` | nvarchar |  | Account name |
| `cgsfa_cari_grup_ismi` | nvarchar |  | Account group name |
| `cgsfa_cari_bolge_ismi` | nvarchar |  | Account region name |
| `cgsfa_cari_sektor_ismi` | nvarchar |  | Account sector name |
| `cgsfa_cari_srmmrk_kodu` | nvarchar |  | Account responsibility center code |
| `cgsfa_cari_srmmrk_ismi` | nvarchar |  | Account responsibility center name |
| `cgsfa_proje_kodu` | nvarchar |  | Project code |
| `cgsfa_proje_ismi` | nvarchar |  | Project name |
| `cgsfa_sorumlu_kodu` | nvarchar |  | Responsible person code |
| `cgsfa_sorumlu_ismi` | nvarchar |  | Responsible person name |
| `cgsfa_normal_iade_carpan` | float |  | Normal or return sign multiplier |
| `cgsfa_ana_doviz_tutar` | float |  | Main currency amount |
| `cgsfa_alt_doviz_tutar` | float |  | Amount in the alternative currency |
| `cgsfa_ana_doviz_iskonto` | float |  | Main currency discount |
| `cgsfa_alt_doviz_iskonto` | float |  | Alternative currency discount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `cgsfa_firma_no` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = cgsfa_firma_no |
| `cgsfa_cari_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = cgsfa_cari_kodu |
| `cgsfa_proje_kodu` | [`PROJELER`](08-muhasebe.md#projeler) | pro_kodu = cgsfa_proje_kodu |

## MASRAF_HESAPLARI_ANALIZ_KUPU

Analysis cube of expense accounts

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `mha_server` | nvarchar |  | Server name |
| `mha_veritabani_kodu` | nvarchar |  | Database code |
| `mha_veritabani_adi` | nvarchar |  | Database name |
| `mha_firma_no` | int |  | Company number |
| `mha_firma_adi` | nvarchar |  | Company name |
| `mha_sube_no` | int |  | Branch number |
| `mha_sube_adi` | nvarchar |  | Branch name |
| `mha_tarihi` | datetime |  | Date |
| `mha_yil` | nvarchar |  | Year |
| `mha_ay` | nvarchar |  | Month |
| `mha_hafta` | nvarchar |  | Week |
| `mha_gun` | nvarchar |  | Day |
| `mha_evrakno_seri` | nvarchar |  | Document series |
| `mha_evrakno_sira` | int |  | Document sequence number |
| `mha_evrak_isim` | nvarchar |  | Document name |
| `mha_hareket_cins` | nvarchar |  | Movement type |
| `mha_masraf_kodu` | nvarchar |  | Expense code |
| `mha_masraf_ismi` | nvarchar |  | Expense name |
| `mha_masraf_tip_kodu` | nvarchar |  | Expense type code |
| `mha_masraf_tip_ismi` | nvarchar |  | Expense type name |
| `mha_masraf_sinif_kodu` | nvarchar |  | Expense class code |
| `mha_masraf_sinif_ismi` | nvarchar |  | Expense class name |
| `mha_masraf_grup_kodu` | nvarchar |  | Expense group code |
| `mha_masraf_grup_ismi` | nvarchar |  | Expense group name |
| `mha_srmmrk_kodu` | nvarchar |  | Responsibility center code |
| `mha_srmmrk_ismi` | nvarchar |  | Responsibility center name |
| `mha_proje_kodu` | nvarchar |  | Project code |
| `mha_proje_ismi` | nvarchar |  | Project name |
| `mha_sorumlu_kodu` | nvarchar |  | Responsible person code |
| `mha_sorumlu_ismi` | nvarchar |  | Responsible person name |
| `mha_karsi_hesap_kodu` | nvarchar |  | Contra ledger account code |
| `mha_karsi_hesap_ismi` | nvarchar |  | Contra ledger account name |
| `mha_borc_alacak_carpan` | float |  | Debit or credit sign multiplier |
| `mha_ana_doviz_tutar` | float |  | Main currency amount |
| `mha_alt_doviz_tutar` | float |  | Amount in the alternative currency |
| `mha_orj_doviz_tutar` | float |  | Original currency amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `mha_firma_no` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = mha_firma_no |
| `mha_masraf_kodu` | [`MASRAF_HESAPLARI`](10-hizmet-masraf-demirbas.md#masraf_hesaplari) | his_kod = mha_masraf_kodu |
| `mha_srmmrk_kodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = mha_srmmrk_kodu |
| `mha_proje_kodu` | [`PROJELER`](08-muhasebe.md#projeler) | pro_kodu = mha_proje_kodu |

## STOK_ENVANTER_SATIS_DEVIR_HIZI_KUPU

Analysis cube of inventory, sales and stock turnover

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sesdha_server` | nvarchar |  | Server name |
| `sesdha_veritabani_kodu` | nvarchar |  | Database code |
| `sesdha_veritabani_adi` | nvarchar |  | Database name |
| `sesdha_firma_no` | int |  | Company number |
| `sesdha_firma_adi` | nvarchar |  | Company name |
| `sesdha_sube_no` | int |  | Branch number |
| `sesdha_sube_adi` | nvarchar |  | Branch name |
| `sesdha_tarihi` | datetime |  | Date |
| `sesdha_yil` | nvarchar |  | Year |
| `sesdha_ay` | nvarchar |  | Month |
| `sesdha_hafta` | nvarchar |  | Week |
| `sesdha_gun` | nvarchar |  | Day |
| `sesdha_stok_kodu` | nvarchar |  | Stock code |
| `sesdha_stok_ismi` | nvarchar |  | Stock name |
| `sesdha_depo_no` | int |  | Warehouse number |
| `sesdha_depo_ismi` | nvarchar |  | Warehouse name |
| `sesdha_proje_kodu` | nvarchar |  | Project code |
| `sesdha_proje_ismi` | nvarchar |  | Project name |
| `sesdha_ana_grup` | nvarchar |  | Main group |
| `sesdha_alt_grup` | nvarchar |  | Subgroup |
| `sesdha_saglayici` | nvarchar |  | Supplier |
| `sesdha_reyon` | nvarchar |  | Department |
| `sesdha_uretici` | nvarchar |  | Manufacturer |
| `sesdha_sektor` | nvarchar |  | Sector |
| `sesdha_urun_sorumlusu` | nvarchar |  | Product manager |
| `sesdha_muhasebe_grubu` | nvarchar |  | Ledger group |
| `sesdha_ambalaj` | nvarchar |  | Packaging |
| `sesdha_kalite_kontrol` | nvarchar |  | Quality control code |
| `sesdha_marka` | nvarchar |  | Brand |
| `sesdha_renk` | nvarchar |  | Colour |
| `sesdha_beden` | nvarchar |  | Size |
| `sesdha_model` | nvarchar |  | Model |
| `sesdha_kategori` | nvarchar |  | Category |
| `sesdha_sezon` | nvarchar |  | Season |
| `sesdha_miktar` | float |  | Quantity |
| `sesdha_miktar2` | float |  | Quantity 2 |
| `sesdha_miktar3` | float |  | Quantity 3 |
| `sesdha_miktar4` | float |  | Quantity 4 |
| `sesdha_giris_cikis_carpan` | float |  | Receipt or issue sign multiplier |
| `sesdha_satis_deger_carpan` | float |  | Sales value multiplier |
| `sesdha_cikan_miktar_carpan` | float |  | Outgoing quantity multiplier |
| `sesdha_ana_doviz_tutar` | float |  | Main currency amount |
| `sesdha_alt_doviz_tutar` | float |  | Amount in the alternative currency |
| `sesdha_ana_maliyet_tutar` | float |  | Cost amount, main currency |
| `sesdha_alt_maliyet_tutar` | float |  | Cost amount, alternative currency |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `sesdha_firma_no` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = sesdha_firma_no |
| `sesdha_stok_kodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = sesdha_stok_kodu |
| `sesdha_depo_no` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | dep_no = sesdha_depo_no |
| `sesdha_proje_kodu` | [`PROJELER`](08-muhasebe.md#projeler) | pro_kodu = sesdha_proje_kodu |

## STOK_HIZMET_CARI_GRUP_SATIS_ANALIZ_KUPU

Sales analysis cube by item, service and account group

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `shcsa_server` | nvarchar |  | Server name |
| `shcsa_veritabani_kodu` | nvarchar |  | Database code |
| `shcsa_veritabani_adi` | nvarchar |  | Database name |
| `shcsa_firma_no` | int |  | Company number |
| `shcsa_firma_adi` | nvarchar |  | Company name |
| `shcsa_sube_no` | int |  | Branch number |
| `shcsa_sube_adi` | nvarchar |  | Branch name |
| `shcsa_tarihi` | datetime |  | Date |
| `shcsa_yil` | nvarchar |  | Year |
| `shcsa_ay` | nvarchar |  | Month |
| `shcsa_hafta` | nvarchar |  | Week |
| `shcsa_gun` | nvarchar |  | Day |
| `shcsa_hareket_tip` | tinyint |  | Movement type |
| `shcsa_hareket_kodu` | nvarchar |  | Movement code |
| `shcsa_hareket_ismi` | nvarchar |  | Movement name |
| `shcsa_hareket_cins` | nvarchar |  | Movement type |
| `shcsa_ticaret_tip` | nvarchar |  | Trade type |
| `shcsa_depo_no` | int |  | Warehouse number |
| `shcsa_depo_ismi` | nvarchar |  | Warehouse name |
| `shcsa_cari_srmmrk_kodu` | nvarchar |  | Account responsibility center code |
| `shcsa_cari_srmmrk_ismi` | nvarchar |  | Account responsibility center name |
| `shcsa_hareket_srmmrk_kodu` | nvarchar |  | Movement responsibility center code |
| `shcsa_hareket_srmmrk_ismi` | nvarchar |  | Movement responsibility center name |
| `shcsa_proje_kodu` | nvarchar |  | Project code |
| `shcsa_proje_ismi` | nvarchar |  | Project name |
| `shcsa_cari_kodu` | nvarchar |  | Account code |
| `shcsa_cari_ismi` | nvarchar |  | Account name |
| `shcsa_ciro_cari_kodu` | nvarchar |  | Code of the account credited with the turnover |
| `shcsa_ciro_cari_ismi` | nvarchar |  | Name of the account credited with the turnover |
| `shcsa_faturalandi_fl` | bit |  | 1 once invoiced |
| `shcsa_miktar` | float |  | Quantity |
| `shcsa_miktar2` | float |  | Quantity 2 |
| `shcsa_miktar3` | float |  | Quantity 3 |
| `shcsa_miktar4` | float |  | Quantity 4 |
| `shcsa_normal_iade_carpan` | float |  | Normal or return sign multiplier |
| `shcsa_normal_carpan` | float |  | Multiplier for normal movements |
| `shcsa_iade_carpan` | float |  | Return multiplier |
| `shcsa_deger_farki_carpan` | float |  | Value difference multiplier |
| `shcsa_ana_doviz_tutar` | float |  | Main currency amount |
| `shcsa_alt_doviz_tutar` | float |  | Amount in the alternative currency |
| `shcsa_ana_doviz_vergili_tutar` | float |  | Main currency tax included amount |
| `shcsa_alt_doviz_vergili_tutar` | float |  | Alternative currency tax included amount |
| `shcsa_ana_doviz_iskonto` | float |  | Main currency discount |
| `shcsa_alt_doviz_iskonto` | float |  | Alternative currency discount |
| `shcsa_ana_doviz_masraf` | float |  | Main currency expense |
| `shcsa_alt_doviz_masraf` | float |  | Alternative currency expense |
| `shcsa_ana_grup` | nvarchar |  | Main group |
| `shcsa_alt_grup` | nvarchar |  | Subgroup |
| `shcsa_saglayici` | nvarchar |  | Supplier |
| `shcsa_reyon` | nvarchar |  | Department |
| `shcsa_uretici` | nvarchar |  | Manufacturer |
| `shcsa_sektor` | nvarchar |  | Sector |
| `shcsa_urun_sorumlusu` | nvarchar |  | Product manager |
| `shcsa_muhasebe_grubu` | nvarchar |  | Ledger group |
| `shcsa_ambalaj` | nvarchar |  | Packaging |
| `shcsa_kalite_kontrol` | nvarchar |  | Quality control code |
| `shcsa_marka` | nvarchar |  | Brand |
| `shcsa_renk` | nvarchar |  | Colour |
| `shcsa_beden` | nvarchar |  | Size |
| `shcsa_model` | nvarchar |  | Model |
| `shcsa_kategori` | nvarchar |  | Category |
| `shcsa_sezon` | nvarchar |  | Season |
| `shcsa_tip_ismi` | nvarchar |  | Type name |
| `shcsa_sinif_ismi` | nvarchar |  | Class name |
| `shcsa_grup_ismi` | nvarchar |  | Group name |
| `shcsa_cari_grup_ismi` | nvarchar |  | Account group name |
| `shcsa_cari_bolge_ismi` | nvarchar |  | Account region name |
| `shcsa_cari_sektor_ismi` | nvarchar |  | Account sector name |
| `shcsa_sorumlu_ismi` | nvarchar |  | Responsible person name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `shcsa_firma_no` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = shcsa_firma_no |
| `shcsa_depo_no` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | dep_no = shcsa_depo_no |
| `shcsa_proje_kodu` | [`PROJELER`](08-muhasebe.md#projeler) | pro_kodu = shcsa_proje_kodu |
| `shcsa_cari_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = shcsa_cari_kodu |
| `shcsa_ciro_cari_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = shcsa_ciro_cari_kodu |

## STOK_IHTIYAC_ANALIZ_KUPU

Analysis cube of item requirements: incoming and outgoing quantities

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sia_server` | nvarchar |  | Server name |
| `sia_veritabani_kodu` | nvarchar |  | Database code |
| `sia_veritabani_adi` | nvarchar |  | Database name |
| `sia_firma_no` | int |  | Company number |
| `sia_firma_adi` | nvarchar |  | Company name |
| `sia_sube_no` | int |  | Branch number |
| `sia_sube_adi` | nvarchar |  | Branch name |
| `sia_tarihi` | datetime |  | Date |
| `sia_yil` | nvarchar |  | Year |
| `sia_ay` | nvarchar |  | Month |
| `sia_hafta` | nvarchar |  | Week |
| `sia_gun` | nvarchar |  | Day |
| `sia_hareket_tip` | tinyint |  | Movement type |
| `sia_hareket_kodu` | nvarchar |  | Movement code |
| `sia_hareket_ismi` | nvarchar |  | Movement name |
| `sia_ihtiyac_cins` | nvarchar |  | Requirement type |
| `sia_hareket_cins` | nvarchar |  | Movement type |
| `sia_aciklama` | nvarchar |  | Description |
| `sia_depo_no` | int |  | Warehouse number |
| `sia_depo_ismi` | nvarchar |  | Warehouse name |
| `sia_evrakno_seri` | nvarchar |  | Document series |
| `sia_evrakno_sira` | int |  | Document sequence number |
| `sia_belge_no` | nvarchar |  | Document number |
| `sia_girecek_miktar` | float |  | Incoming quantity |
| `sia_cikacak_miktar` | float |  | Outgoing quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `sia_firma_no` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = sia_firma_no |
| `sia_depo_no` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | dep_no = sia_depo_no |

## STOK_MASRAF_CARI_GRUP_ALIS_ANALIZ_KUPU

Purchase analysis cube by item, expense and account group

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `smcaa_server` | nvarchar |  | Server name |
| `smcaa_veritabani_kodu` | nvarchar |  | Database code |
| `smcaa_veritabani_adi` | nvarchar |  | Database name |
| `smcaa_firma_no` | int |  | Company number |
| `smcaa_firma_adi` | nvarchar |  | Company name |
| `smcaa_sube_no` | int |  | Branch number |
| `smcaa_sube_adi` | nvarchar |  | Branch name |
| `smcaa_tarihi` | datetime |  | Date |
| `smcaa_yil` | nvarchar |  | Year |
| `smcaa_ay` | nvarchar |  | Month |
| `smcaa_hafta` | nvarchar |  | Week |
| `smcaa_gun` | nvarchar |  | Day |
| `smcaa_hareket_tip` | tinyint |  | Movement type |
| `smcaa_hareket_kodu` | nvarchar |  | Movement code |
| `smcaa_hareket_ismi` | nvarchar |  | Movement name |
| `smcaa_hareket_cins` | nvarchar |  | Movement type |
| `smcaa_ticaret_tip` | nvarchar |  | Trade type |
| `smcaa_depo_no` | int |  | Warehouse number |
| `smcaa_depo_ismi` | nvarchar |  | Warehouse name |
| `smcaa_cari_srmmrk_kodu` | nvarchar |  | Account responsibility center code |
| `smcaa_cari_srmmrk_ismi` | nvarchar |  | Account responsibility center name |
| `smcaa_hareket_srmmrk_kodu` | nvarchar |  | Movement responsibility center code |
| `smcaa_hareket_srmmrk_ismi` | nvarchar |  | Movement responsibility center name |
| `smcaa_proje_kodu` | nvarchar |  | Project code |
| `smcaa_proje_ismi` | nvarchar |  | Project name |
| `smcaa_cari_kodu` | nvarchar |  | Account code |
| `smcaa_cari_ismi` | nvarchar |  | Account name |
| `smcaa_ciro_cari_kodu` | nvarchar |  | Code of the account credited with the turnover |
| `smcaa_ciro_cari_ismi` | nvarchar |  | Name of the account credited with the turnover |
| `smcaa_faturalandi_fl` | bit |  | 1 once invoiced |
| `smcaa_miktar` | float |  | Quantity |
| `smcaa_miktar2` | float |  | Quantity 2 |
| `smcaa_miktar3` | float |  | Quantity 3 |
| `smcaa_miktar4` | float |  | Quantity 4 |
| `smcaa_normal_iade_carpan` | float |  | Normal or return sign multiplier |
| `smcaa_normal_carpan` | float |  | Multiplier for normal movements |
| `smcaa_iade_carpan` | float |  | Return multiplier |
| `smcaa_deger_farki_carpan` | float |  | Value difference multiplier |
| `smcaa_ana_doviz_tutar` | float |  | Main currency amount |
| `smcaa_alt_doviz_tutar` | float |  | Amount in the alternative currency |
| `smcaa_ana_doviz_vergili_tutar` | float |  | Main currency tax included amount |
| `smcaa_alt_doviz_vergili_tutar` | float |  | Alternative currency tax included amount |
| `smcaa_ana_doviz_iskonto` | float |  | Main currency discount |
| `smcaa_alt_doviz_iskonto` | float |  | Alternative currency discount |
| `smcaa_ana_doviz_masraf` | float |  | Main currency expense |
| `smcaa_alt_doviz_masraf` | float |  | Alternative currency expense |
| `smcaa_ana_grup` | nvarchar |  | Main group |
| `smcaa_alt_grup` | nvarchar |  | Subgroup |
| `smcaa_saglayici` | nvarchar |  | Supplier |
| `smcaa_reyon` | nvarchar |  | Department |
| `smcaa_uretici` | nvarchar |  | Manufacturer |
| `smcaa_sektor` | nvarchar |  | Sector |
| `smcaa_urun_sorumlusu` | nvarchar |  | Product manager |
| `smcaa_muhasebe_grubu` | nvarchar |  | Ledger group |
| `smcaa_ambalaj` | nvarchar |  | Packaging |
| `smcaa_kalite_kontrol` | nvarchar |  | Quality control code |
| `smcaa_marka` | nvarchar |  | Brand |
| `smcaa_renk` | nvarchar |  | Colour |
| `smcaa_beden` | nvarchar |  | Size |
| `smcaa_model` | nvarchar |  | Model |
| `smcaa_kategori` | nvarchar |  | Category |
| `smcaa_sezon` | nvarchar |  | Season |
| `smcaa_tip_ismi` | nvarchar |  | Type name |
| `smcaa_sinif_ismi` | nvarchar |  | Class name |
| `smcaa_grup_ismi` | nvarchar |  | Group name |
| `smcaa_cari_grup_ismi` | nvarchar |  | Account group name |
| `smcaa_cari_bolge_ismi` | nvarchar |  | Account region name |
| `smcaa_cari_sektor_ismi` | nvarchar |  | Account sector name |
| `smcaa_sorumlu_ismi` | nvarchar |  | Responsible person name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `smcaa_firma_no` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = smcaa_firma_no |
| `smcaa_depo_no` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | dep_no = smcaa_depo_no |
| `smcaa_proje_kodu` | [`PROJELER`](08-muhasebe.md#projeler) | pro_kodu = smcaa_proje_kodu |
| `smcaa_cari_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = smcaa_cari_kodu |
| `smcaa_ciro_cari_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = smcaa_ciro_cari_kodu |

## STOK_MUSTERI_GRUP_SATIS_KARLILIK_KUPU

Sales profitability analysis cube by item and customer group

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `smgska_server` | nvarchar |  | Server name |
| `smgska_veritabani_kodu` | nvarchar |  | Database code |
| `smgska_veritabani_adi` | nvarchar |  | Database name |
| `smgska_firma_no` | int |  | Company number |
| `smgska_firma_adi` | nvarchar |  | Company name |
| `smgska_sube_no` | int |  | Branch number |
| `smgska_sube_adi` | nvarchar |  | Branch name |
| `smgska_tarihi` | datetime |  | Date |
| `smgska_yil` | nvarchar |  | Year |
| `smgska_ay` | nvarchar |  | Month |
| `smgska_hafta` | nvarchar |  | Week |
| `smgska_gun` | nvarchar |  | Day |
| `smgska_hareket_kodu` | nvarchar |  | Movement code |
| `smgska_hareket_ismi` | nvarchar |  | Movement name |
| `smgska_evrak_isim` | nvarchar |  | Document name |
| `smgska_hareket_cins` | nvarchar |  | Movement type |
| `smgska_ticaret_tip` | nvarchar |  | Trade type |
| `smgska_depo_no` | int |  | Warehouse number |
| `smgska_depo_ismi` | nvarchar |  | Warehouse name |
| `smgska_cari_srmmrk_kodu` | nvarchar |  | Account responsibility center code |
| `smgska_cari_srmmrk_ismi` | nvarchar |  | Account responsibility center name |
| `smgska_hareket_srmmrk_kodu` | nvarchar |  | Movement responsibility center code |
| `smgska_hareket_srmmrk_ismi` | nvarchar |  | Movement responsibility center name |
| `smgska_proje_kodu` | nvarchar |  | Project code |
| `smgska_proje_ismi` | nvarchar |  | Project name |
| `smgska_cari_kodu` | nvarchar |  | Account code |
| `smgska_cari_ismi` | nvarchar |  | Account name |
| `smgska_faturalandi_fl` | bit |  | 1 once invoiced |
| `smgska_miktar` | float |  | Quantity |
| `smgska_miktar2` | float |  | Quantity 2 |
| `smgska_miktar3` | float |  | Quantity 3 |
| `smgska_miktar4` | float |  | Quantity 4 |
| `smgska_bagimsiz_miktar` | float |  | Quantity regardless of the return sign |
| `smgska_satis_carpan` | float |  | Sales multiplier |
| `smgska_deger_farki_carpan` | float |  | Value difference multiplier |
| `smgska_ana_doviz_tutar` | float |  | Main currency amount |
| `smgska_alt_doviz_tutar` | float |  | Amount in the alternative currency |
| `smgska_ana_doviz_vergili_tutar` | float |  | Main currency tax included amount |
| `smgska_alt_doviz_vergili_tutar` | float |  | Alternative currency tax included amount |
| `smgska_ana_doviz_iskonto` | float |  | Main currency discount |
| `smgska_alt_doviz_iskonto` | float |  | Alternative currency discount |
| `smgska_ana_doviz_masraf` | float |  | Main currency expense |
| `smgska_alt_doviz_masraf` | float |  | Alternative currency expense |
| `smgska_ana_doviz_maliyet` | float |  | Main currency cost |
| `smgska_alt_doviz_maliyet` | float |  | Alternative currency cost |
| `smgska_ana_grup` | nvarchar |  | Main group |
| `smgska_alt_grup` | nvarchar |  | Subgroup |
| `smgska_saglayici` | nvarchar |  | Supplier |
| `smgska_reyon` | nvarchar |  | Department |
| `smgska_uretici` | nvarchar |  | Manufacturer |
| `smgska_sektor` | nvarchar |  | Sector |
| `smgska_urun_sorumlusu` | nvarchar |  | Product manager |
| `smgska_muhasebe_grubu` | nvarchar |  | Ledger group |
| `smgska_ambalaj` | nvarchar |  | Packaging |
| `smgska_kalite_kontrol` | nvarchar |  | Quality control code |
| `smgska_marka` | nvarchar |  | Brand |
| `smgska_renk` | nvarchar |  | Colour |
| `smgska_beden` | nvarchar |  | Size |
| `smgska_model` | nvarchar |  | Model |
| `smgska_kategori` | nvarchar |  | Category |
| `smgska_sezon` | nvarchar |  | Season |
| `smgska_cari_grup_ismi` | nvarchar |  | Account group name |
| `smgska_cari_bolge_ismi` | nvarchar |  | Account region name |
| `smgska_cari_sektor_ismi` | nvarchar |  | Account sector name |
| `smgska_sorumlu_ismi` | nvarchar |  | Responsible person name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `smgska_firma_no` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = smgska_firma_no |
| `smgska_depo_no` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | dep_no = smgska_depo_no |
| `smgska_proje_kodu` | [`PROJELER`](08-muhasebe.md#projeler) | pro_kodu = smgska_proje_kodu |
| `smgska_cari_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = smgska_cari_kodu |

## ETIKET

List of items whose labels will be printed

**Primary key:** `te_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `te_Guid` | uniqueidentifier |  | Key of the record |
| `te_StokKodu` | nvarchar |  | Stock code |
| `te_RenkPntr` | tinyint |  | Color index |
| `te_BedenPntr` | tinyint |  | Size index |
| `te_EtiketMiktari` | int |  | Label quantity |
| `te_nedeni` | tinyint |  | Reason |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `te_StokKodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = te_StokKodu |

## ETIKETBAS

Label printing documents

**Primary key:** `Etkb_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Etkb_Guid` | uniqueidentifier |  | Key of the record |
| `Etkb_evrakno_seri` | nvarchar |  | Document series |
| `Etkb_evrakno_sira` | int |  | Document sequence number |
| `Etkb_evrak_tarihi` | datetime |  | Document date |
| `Etkb_aciklama` | nvarchar |  | Description |
| `Etkb_satirno` | int |  | Line number |
| `Etkb_belge_no` | nvarchar |  | Document number |
| `Etkb_belge_tarih` | datetime |  | Document date |
| `Etkb_EtiketTip` | tinyint |  | Label type |
| `Etkb_BasimTipi` | tinyint |  | Printing type |
| `Etkb_BasimAdet` | smallint |  | Number of prints |
| `Etkb_DepoNo` | int |  | Warehouse number |
| `Etkb_StokKodu` | nvarchar |  | Stock code |
| `Etkb_RenkNo` | int |  | Color index |
| `Etkb_BedenNo` | int |  | Size number |
| `Etkb_Barkodu` | nvarchar |  | Barcode |
| `Etkb_BasilacakMiktar` | smallint |  | Number of labels to print |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Etkb_DepoNo` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | dep_no = Etkb_DepoNo |
| `Etkb_StokKodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = Etkb_StokKodu |

## ILISKILER

Records of meetings and relations with accounts

**Primary key:** `il_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `il_Guid` | uniqueidentifier |  | Key of the record |
| `il_baszaman` | datetime |  | Start time |
| `il_bitzaman` | datetime |  | End time |
| `il_sorumlu_personel` | nvarchar |  | Employee in charge |
| `il_iliski_tipi` | tinyint |  | Relation type |
| `il_carikodu` | nvarchar |  | Account code |
| `il_adres_no` | int |  | Address number |
| `il_yetkili_uid` | uniqueidentifier |  | Key of the account contact |
| `il_yetkiliadi` | nvarchar |  | Contact name |
| `il_yer` | nvarchar |  | Place |
| `il_konu` | nvarchar |  | Subject |
| `il_refno` | nvarchar |  | Reference number |
| `il_projekodu` | nvarchar |  | Project code |
| `il_oncelik` | tinyint |  | Priority |
| `il_cari_tipi` | tinyint |  | Account type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `il_carikodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = il_carikodu |
| `il_yetkili_uid` | [`CARI_HESAP_YETKILILERI`](01-cari-hesaplar.md#cari_hesap_yetkilileri) | mye_Guid = il_yetkili_uid |
| `il_projekodu` | [`PROJELER`](08-muhasebe.md#projeler) | pro_kodu = il_projekodu |

## PCARIHAR

Sales slips transferred from the cash register (POS)

**Primary key:** `po_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `po_Guid` | uniqueidentifier |  | Key of the record |
| `po_firmano` | int |  | Company number |
| `po_subeno` | int |  | Branch number |
| `po_KasaKodu` | nvarchar |  | Cash account code |
| `po_BelgeNo` | int |  | Document number |
| `po_KasiyerKodu` | nvarchar |  | Cashier code |
| `po_BelgeTarihi` | datetime |  | Document date |
| `po_BelgeToplam` | float |  | Document total |
| `po_VerMtrh0` | float |  | Tax base of tax rate 0 |
| `po_VerMtrh1` | float |  | Tax base of tax rate 1 |
| `po_VerMtrh2` | float |  | Tax base of tax rate 2 |
| `po_VerMtrh3` | float |  | Tax base of tax rate 3 |
| `po_VerMtrh4` | float |  | Tax base of tax rate 4 |
| `po_VerMtrh5` | float |  | Tax base of tax rate 5 |
| `po_VerMtrh6` | float |  | Tax base of tax rate 6 |
| `po_VerMtrh7` | float |  | Tax base of tax rate 7 |
| `po_VerMtrh8` | float |  | Tax base of tax rate 8 |
| `po_VerMtrh9` | float |  | Tax base of tax rate 9 |
| `po_VerMtrh10` | float |  | Tax base of tax rate 10 |
| `po_Vergi1` | float |  | Tax 1 |
| `po_Vergi2` | float |  | Tax 2 |
| `po_Vergi3` | float |  | Tax 3 |
| `po_Vergi4` | float |  | Tax 4 |
| `po_Vergi5` | float |  | Tax 5 |
| `po_Vergi6` | float |  | Tax 6 |
| `po_Vergi7` | float |  | Tax 7 |
| `po_Vergi8` | float |  | Tax 8 |
| `po_Vergi9` | float |  | Tax 9 |
| `po_Vergi10` | float |  | Tax 10 |
| `po_Fisfatura` | tinyint |  | Whether it is a slip or an invoice |
| `po_Pozisyon` | tinyint |  | Position |
| `po_CariKodu` | nvarchar |  | Account code |
| `po_Yuvarlama` | float |  | Rounding amount |
| `po_Odm_AnaDtut1` | float |  | Main currency amount of payment 1 (fields numbered 1 to 50) |
| `po_Odm_OrjDtut1` | float |  | Original currency amount of payment 1 (fields numbered 1 to 50) |
| `po_OdemeNo1` | tinyint |  | Payment number 1 |
| `po_OdemeNo2` | tinyint |  | Payment number 2 |
| `po_OdemeNo3` | tinyint |  | Payment number 3 |
| `po_OdemeNo4` | tinyint |  | Payment number 4 |
| `po_OdemeNo5` | tinyint |  | Payment number 5 |
| `po_OdemeNo6` | tinyint |  | Payment number 6 |
| `po_ProvizyonKodu1` | nvarchar |  | Authorization code 1 |
| `po_ProvizyonKodu2` | nvarchar |  | Authorization code 2 |
| `po_ProvizyonKodu3` | nvarchar |  | Authorization code 3 |
| `po_ProvizyonKodu4` | nvarchar |  | Authorization code 4 |
| `po_ProvizyonKodu5` | nvarchar |  | Authorization code 5 |
| `po_ProvizyonKodu6` | nvarchar |  | Authorization code 6 |
| `po_ProvizyonTutari1` | float |  | Authorization amount 1 |
| `po_ProvizyonTutari2` | float |  | Authorization amount 2 |
| `po_ProvizyonTutari3` | float |  | Authorization amount 3 |
| `po_ProvizyonTutari4` | float |  | Authorization amount 4 |
| `po_ProvizyonTutari5` | float |  | Authorization amount 5 |
| `po_ProvizyonTutari6` | float |  | Authorization amount 6 |
| `po_Tahsilat_evrakno_seri` | nvarchar |  | Collection document series |
| `po_Tahsilat_evrakno_sira` | int |  | Collection document number |
| `po_Tahsilat_Tutari` | float |  | Collection amount |
| `po_ParaUstuOdemeTipi` | tinyint |  | Payment type of the change |
| `po_ParaUstuAnaDtut` | float |  | Change given, main currency |
| `po_ParaUstuOrjDtut` | float |  | Change given, original currency |
| `po_EvrakID` | nvarchar |  | Document identifier |
| `po_AdresNo` | int |  | Sequence number of the shipping address |
| `po_EArsivSeri` | nvarchar |  | e-Archive series |
| `po_EArsivSira` | int |  | e-Archive sequence |
| `po_ZNo` | int |  | Z report number |
| `po_FNo` | int |  | Slip number |
| `po_EJNo` | int |  | Electronic journal number |
| `po_OKCEvrakID` | nvarchar |  | Cash register document identifier |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `po_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = po_firmano |
| `po_CariKodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = po_CariKodu |

## POS_ONLINE_TRANSFER_LOGLARI

Log of the online transfers to the cash registers

**Primary key:** `potl_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `potl_Guid` | uniqueidentifier |  | Key of the record |
| `potl_tarih` | datetime |  | Date |
| `potl_depo_no` | smallint |  | Warehouse number |
| `potl_normal_iade` | tinyint |  | 0 normal, 1 return |
| `potl_son_recno` | int |  | Number of the last record transferred |
| `potl_son_efat_recno` | int |  | Number of the last e-Invoice record transferred |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `potl_depo_no` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | dep_no = potl_depo_no |

## POZISYON_BAYRAKLARI

Flags that control sales, orders and goods receipt of an item

**Primary key:** `pb_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pb_Guid` | uniqueidentifier |  | Key of the record |
| `pb_kod` | nvarchar |  | Code |
| `pb_ismi` | nvarchar |  | Name |
| `pb_detay_takip` | tinyint |  | Whether details are tracked |
| `pb_satis_dursun` | tinyint |  | Whether sales are stopped |
| `pb_siparis_dursun` | tinyint |  | Whether orders are stopped |
| `pb_malkabul_dursun` | tinyint |  | Whether goods receipt is stopped |
| `pb_malkabul_gun1` | bit |  | 1 if goods are received on weekday 1 |
| `pb_malkabul_gun2` | bit |  | 1 if goods are received on weekday 2 |
| `pb_malkabul_gun3` | bit |  | 1 if goods are received on weekday 3 |
| `pb_malkabul_gun4` | bit |  | 1 if goods are received on weekday 4 |
| `pb_malkabul_gun5` | bit |  | 1 if goods are received on weekday 5 |
| `pb_malkabul_gun6` | bit |  | 1 if goods are received on weekday 6 |
| `pb_malkabul_gun7` | bit |  | 1 if goods are received on weekday 7 |
| `pb_siparis_gun1` | bit |  | 1 if orders are placed on weekday 1 |
| `pb_siparis_gun2` | bit |  | 1 if orders are placed on weekday 2 |
| `pb_siparis_gun3` | bit |  | 1 if orders are placed on weekday 3 |
| `pb_siparis_gun4` | bit |  | 1 if orders are placed on weekday 4 |
| `pb_siparis_gun5` | bit |  | 1 if orders are placed on weekday 5 |
| `pb_siparis_gun6` | bit |  | 1 if orders are placed on weekday 6 |
| `pb_siparis_gun7` | bit |  | 1 if orders are placed on weekday 7 |
| `pb_yer_kod` | nvarchar |  | Location code |
| `pb_pasif_fl` | bit |  | 1 if inactive |
| `pb_etiket_bas` | tinyint |  | Whether a label is printed |
| `pb_raf_etiketli` | tinyint |  | Whether there is a shelf label |
| `pb_RafOmru` | smallint |  | Shelf life |

## SHOP_PROMOSYON_SORGULARI

Queries used in shop promotions

**Primary key:** `prq_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `prq_Guid` | uniqueidentifier |  | Key of the record |
| `prq_kodu` | nvarchar |  | Code |
| `prq_ismi` | nvarchar |  | Name |
| `prq_tipi` | tinyint |  | Type |
| `prq_pos_tipleri` | tinyint |  | POS types |
| `prq_ozellikler` | tinyint |  | Properties |

# Foreign Trade, Service and Maintenance

[← Home](../README.md) · [Türkçe](../../moduller/12-dis-ticaret-ve-servis.md) · 7 tables

| Table | Description |
|---|---|
| [`ITHALAT_DOSYALARI`](#ithalat_dosyalari) | Import files |
| [`IHRACAT_DOSYALARI`](#ihracat_dosyalari) | Export files |
| [`CIHAZ_HAREKETLERI`](#cihaz_hareketleri) | Links serial-numbered items to stock movements |
| [`ITHALAT_MUHASEBE_GRUPLARI`](#ithalat_muhasebe_gruplari) | Import accounting groups |
| [`SON_KULLANICILAR`](#son_kullanicilar) | End users of the product |
| [`CIHAZ_SORUNLARI`](#cihaz_sorunlari) | Device problems in service |
| [`TCGB_EKKOD_TANIMLARI`](#tcgb_ekkod_tanimlari) | Additional codes of the customs declaration |

## ITHALAT_DOSYALARI

Import files

**Primary key:** `ith_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ith_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `ith_RECno` instead |
| `ith_kodu` | nvarchar |  | File code |
| `ith_ismi` | nvarchar |  | File name |
| `ith_GGB_tarihi` | datetime |  | Date of the import customs declaration |
| `ith_Araci_CariKodu` | nvarchar |  | Account code of the intermediary |
| `ith_dovizcinsi` | tinyint |  | Currency |
| `ith_GGB_no` | nvarchar |  | Number of the import customs declaration |
| `ith_ulkekodu` | nvarchar |  | Country code |
| `ith_gumrukkodu` | nvarchar |  | Code of the customs office |
| `ith_gumrukmusaviri` | nvarchar |  | Customs broker |
| `ith_teslimsekli` | tinyint |  | Delivery terms |
| `ith_odemesekli` | tinyint |  | Payment method |
| `ith_nakliyeci` | nvarchar |  | Carrier |
| `ith_Akreditif` | nvarchar |  | Letter of credit information |
| `ith_firmano` | int |  | Company number |
| `ith_subeno` | int |  | Branch number |
| `ith_satici` | nvarchar |  | Vendor of the goods |
| `ith_Araci_Banka` | nvarchar |  | Intermediary bank |
| `ith_tasimasekli` | tinyint |  | Transport mode * |
| `ith_vasitano` | nvarchar |  | Plate or number of the vehicle |
| `ith_MalBedeliMuhKodu` | nvarchar |  | Goods value account |
| `ith_MuhGrupKodu` | nvarchar |  | Import accounting group |
| `ith_MuhKodu_1 … ith_MuhKodu_20` | nvarchar |  | Accounts of the expense items |
| `ith_Mense_ulkekodu` | nvarchar |  | Code of the country of origin |
| `ith_iptal` | bit |  | 1 if the record is canceled |
| `ith_create_user` | smallint |  | Number of the user who created the record |
| `ith_create_date` | datetime |  | Date and time the record was created |
| `ith_lastup_user` | smallint |  | Number of the user who last changed the record |
| `ith_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ith_satici` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = ith_satici |
| `ith_MuhGrupKodu` | [`ITHALAT_MUHASEBE_GRUPLARI`](#ithalat_muhasebe_gruplari) | IthMuh_kod = ith_MuhGrupKodu |

## IHRACAT_DOSYALARI

Export files

**Primary key:** `ihr_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ihr_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `ihr_RECno` instead |
| `ihr_GCB_Tarihi` | datetime |  | Date of the export customs declaration |
| `ihr_GCB_No` | nvarchar |  | Number of the export customs declaration |
| `ihr_kodu` | nvarchar |  | Export file code |
| `ihr_ismi` | nvarchar |  | Export file name |
| `ihr_firmano` | int |  | Company number |
| `ihr_subeno` | int |  | Branch number |
| `ihr_Satici` | nvarchar |  | Account of the file * |
| `ihr_UlkeKodu` | nvarchar |  | Country code |
| `ihr_GumrukKodu` | nvarchar |  | Customs office code |
| `ihr_TeslimSekli` | tinyint |  | Delivery terms * |
| `ihr_OdemeSekli` | tinyint |  | Payment method * |
| `ihr_DovizCinsi` | tinyint |  | Currency of the file |
| `ihr_AraciBanka` | nvarchar |  | Intermediary bank |
| `ihr_Tasima` | tinyint |  | Transport mode * |
| `ihr_VasitaNo` | nvarchar |  | Plate or number of the vehicle |
| `ihr_Nakliyeci` | nvarchar |  | Carrier |
| `ihr_GumrukMusaviri` | nvarchar |  | Customs broker |
| `ihr_Intac_Tarihi` | datetime |  | Date the goods were actually exported |
| `ihr_Cikis_ulkekodu` | nvarchar |  | Code of the country of departure |
| `ihr_Mense_ulkekodu` | nvarchar |  | Code of the country of origin |
| `ihr_Araci_CariKodu` | nvarchar |  | Code of the intermediary account |
| `ihr_Akreditif` | nvarchar |  | Letter of credit number |
| `ihr_create_date` | datetime |  | Date and time the record was created |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ihr_Araci_CariKodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = ihr_Araci_CariKodu |

## CIHAZ_HAREKETLERI

Links serial-numbered items to stock movements

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ChHar_SeriNo` | nvarchar |  | Serial number |
| `ChHar_master_uid` | uniqueidentifier |  | Key of the stock movement it belongs to |
| `ChHar_StokKodu` | nvarchar |  | Stock code of the device |
| `ChHar_master_tablo` | tinyint |  | Table of the linked transaction * |
| `ChHar_rezerve_fl` | bit |  | 1 if the serial number is reserved |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ChHar_master_uid` | [`STOK_HAREKETLERI`](04-stok-hareketleri-ve-depo.md#stok_hareketleri) | sth_Guid = ChHar_master_uid |
| `ChHar_StokKodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = ChHar_StokKodu |

## ITHALAT_MUHASEBE_GRUPLARI

Import accounting groups

**Primary key:** `IthMuh_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `IthMuh_Guid` | uniqueidentifier |  | Record key (v16 and later) |
| `IthMuh_kod` | nvarchar |  | Import accounting group code |
| `IthMuh_ismi` | nvarchar |  | Import accounting group name |
| `IthMuh_navlun_muh_kod` | nvarchar |  | Freight account |
| `IthMuh_sigorta_muh_kod` | nvarchar |  | Insurance account |
| `IthMuh_gumruk_muh_kod` | nvarchar |  | Customs account |
| `IthMuh_banka_muh_kod` | nvarchar |  | Bank charges account |
| `IthMuh_diger1_muh_kod … IthMuh_diger6_muh_kod` | nvarchar |  | Accounts of other expenses |
| `IthMuh_MalBedeliMuhKodu` | nvarchar |  | Goods value account |
| `IthMuh_iptal` | bit |  | 1 if the record is canceled |
| `IthMuh_create_user` | smallint |  | Number of the user who created the record |
| `IthMuh_create_date` | datetime |  | Date and time the record was created |
| `IthMuh_lastup_user` | smallint |  | Number of the user who last changed the record |
| `IthMuh_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `IthMuh_navlun_muh_kod` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | muh_hesap_kod = IthMuh_navlun_muh_kod |

## SON_KULLANICILAR

End users of the product

> The second address and phone have the same fields, starting with `tuk_Adr2_` and `tuk_Tel2_`.

**Primary key:** `tuk_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `tuk_Guid` | uniqueidentifier |  | Record key (v16 and later) |
| `tuk_kodu` | nvarchar |  | End user code |
| `tuk_ismi` | nvarchar |  | End user name |
| `tuk_Adr1_Cadde` | nvarchar |  | Street of the first address |
| `tuk_Adr1_mahalle` | nvarchar |  | Neighborhood of the first address |
| `tuk_Adr1_Sokak` | nvarchar |  | Side street of the first address |
| `tuk_Adr1_Postakodu` | nvarchar |  | Postal code of the first address |
| `tuk_Adr1_Ilce` | nvarchar |  | District of the first address |
| `tuk_Adr1_Il` | nvarchar |  | Province of the first address |
| `tuk_Adr1_Ulke` | nvarchar |  | Country of the first address |
| `tuk_Tel1_Ulkekod` | nvarchar |  | Country code of the first phone |
| `tuk_Tel1_Bolgekod` | nvarchar |  | Area code of the first phone |
| `tuk_Tel1_TelNo1` | nvarchar |  | First telephone number |
| `tuk_yetkili1 … tuk_yetkili2` | nvarchar |  | Contact persons |
| `tuk_ceptel1 … tuk_ceptel2` | nvarchar |  | Mobile phones |
| `tuk_email1 … tuk_email2` | nvarchar |  | Email addresses |
| `tuk_GrpKodu` | nvarchar |  | Group code |
| `tuk_MuhKodu` | nvarchar |  | G/L account |
| `tuk_cari_kodu` | nvarchar |  | Account the end user is linked to |
| `tuk_sektor_kodu` | nvarchar |  | Sector code |
| `tuk_bolge_kodu` | nvarchar |  | Region code |
| `tuk_kilitli_flg` | bit |  | 1 if the record is locked |
| `tuk_iptal` | bit |  | 1 if the record is canceled |
| `tuk_create_user` | smallint |  | Number of the user who created the record |
| `tuk_create_date` | datetime |  | Date and time the record was created |
| `tuk_lastup_user` | smallint |  | Number of the user who last changed the record |
| `tuk_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `tuk_cari_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = tuk_cari_kodu |
| `tuk_bolge_kodu` | [`CARI_HESAP_BOLGELERI`](01-cari-hesaplar.md#cari_hesap_bolgeleri) | bol_kod = tuk_bolge_kodu |

## CIHAZ_SORUNLARI

Device problems in service

**Primary key:** `chs_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `chs_Guid` | uniqueidentifier |  | Record key (v16 and later) |
| `chs_kodu` | nvarchar |  | Problem code |
| `chs_cihaz` | nvarchar |  | Device the problem belongs to |
| `chs_sorun` | nvarchar |  | Problem description |
| `chs_stok_ana_grup_kodu` | nvarchar |  | Main stock group the problem applies to |
| `chs_grup_kodu` | nvarchar |  | Problem group code |
| `chs_sinif_kodu` | nvarchar |  | Problem class code |
| `chs_sorun_giderme_suresi` | int |  | Time needed to solve the problem * |
| `chs_iptal` | bit |  | 1 if the record is canceled |
| `chs_create_user` | smallint |  | Number of the user who created the record |
| `chs_create_date` | datetime |  | Date and time the record was created |
| `chs_lastup_user` | smallint |  | Number of the user who last changed the record |
| `chs_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `chs_stok_ana_grup_kodu` | [`STOK_ANA_GRUPLARI`](03-stok-kartlari.md#stok_ana_gruplari) | san_kod = chs_stok_ana_grup_kodu |

## TCGB_EKKOD_TANIMLARI

Additional codes of the customs declaration

**Primary key:** `ediek_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ediek_Guid` | uniqueidentifier |  | Key of the record |
| `ediek_ekkodu` | nvarchar |  | Additional code |
| `ediek_ekaciklama` | nvarchar |  | Additional description |

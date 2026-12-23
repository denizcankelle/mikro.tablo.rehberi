# Foreign Trade, Service and Maintenance

[← Home](../README.md) · [Türkçe](../../moduller/12-dis-ticaret-ve-servis.md) · 3 tables

| Table | Description |
|---|---|
| [`ITHALAT_DOSYALARI`](#ithalat_dosyalari) | Import files |
| [`IHRACAT_DOSYALARI`](#ihracat_dosyalari) | Export files |
| [`CIHAZ_HAREKETLERI`](#cihaz_hareketleri) | Links serial-numbered items to stock movements |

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
| `ith_teslimsekli` | - |  | Delivery terms |
| `ith_odemesekli` | tinyint |  | Payment method |
| `ith_nakliyeci` | nvarchar |  | Carrier |
| `ith_Akreditif` | nvarchar |  | Letter of credit information |
| `ith_iptal` | bit |  | 1 if the record is canceled |
| `ith_create_user` | smallint |  | Number of the user who created the record |
| `ith_create_date` | datetime |  | Date and time the record was created |
| `ith_lastup_user` | smallint |  | Number of the user who last changed the record |
| `ith_lastup_date` | datetime |  | Date and time of the last change |

## IHRACAT_DOSYALARI

Export files

**Primary key:** `ihr_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ihr_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `ihr_RECno` instead |
| `ihr_GCB_Tarihi` | datetime |  | Date of the export customs declaration |
| `ihr_GCB_No` | nvarchar |  | Number of the export customs declaration |
| `ihr_create_date` | datetime |  | Date and time the record was created |

## CIHAZ_HAREKETLERI

Links serial-numbered items to stock movements

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ChHar_SeriNo` | nvarchar |  | Serial number |
| `ChHar_master_uid` | uniqueidentifier |  | Key of the stock movement it belongs to |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ChHar_master_uid` | [`STOK_HAREKETLERI`](04-stok-hareketleri-ve-depo.md#stok_hareketleri) | sth_Guid = ChHar_master_uid |

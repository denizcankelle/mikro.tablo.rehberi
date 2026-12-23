# E-Documents

[← Home](../README.md) · [Türkçe](../../moduller/11-e-belge.md) · 2 tables

| Table | Description |
|---|---|
| [`E_FATURA_DETAYLARI`](#e_fatura_detaylari) | E-invoice and e-archive details of the invoice |
| [`EBELGE_EVRAK_HAREKETLERI`](#ebelge_evrak_hareketleri) | Additional information written on e-documents: basis of a return invoice, online sale, shipment and accommodation details |

## E_FATURA_DETAYLARI

E-invoice and e-archive details of the invoice

**Primary key:** `efd_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `efd_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `efd_RECno` instead |
| `efd_uuid` | - |  | Unique ID of the invoice (ETTN) |
| `efd_gib_seri` | nvarchar |  | Series part of the e-invoice number |
| `efd_gib_sira` | int |  | Sequence part of the e-invoice number |
| `efd_pozisyon` | tinyint |  | Code showing the direction or stage of the e-invoice * |

## EBELGE_EVRAK_HAREKETLERI

Additional information written on e-documents: basis of a return invoice, online sale, shipment and accommodation details

> Look here to find which invoice a return invoice is based on.

**Primary key:** `ebh_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ebh_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `ebh_RECno` instead |
| `ebh_related_uid` | uniqueidentifier |  | Key of the document it belongs to |
| `ebh_hareket_tipi` | tinyint |  | Type of the transaction it belongs to |
| `ebh_iade_fat_no1` | nvarchar |  | Number of the first invoice being returned |
| `ebh_iade_fat_tarihi1` | datetime |  | Date of the first invoice being returned |
| `ebh_Internet_satis_fl` | bit |  | 1 if it is an online sale |
| `ebh_satisin_webadresi` | nvarchar |  | Web address where the sale was made |
| `ebh_odeme_sekli` | - |  | Payment method |
| `ebh_odeme_aracisi` | nvarchar |  | Payment intermediary |
| `ebh_odeme_aciklama` | nvarchar |  | Payment description |
| `ebh_gonderi_tasiyan` | nvarchar |  | Company carrying the shipment |
| `ebh_gonderi_tarihi` | datetime |  | Shipment date |
| `ebh_gonderi_no` | nvarchar |  | Shipment number |
| `ebh_mukellefiyetdosyano` | nvarchar |  | Tax liability file number |
| `ebh_mukellefiyetdonembasi` | datetime |  | Start of the tax liability period |
| `ebh_mukellefiyetdonemsonu` | datetime |  | End of the tax liability period |
| `ebh_konaklamafaturasi_fl` | bit |  | 1 if the invoice includes accommodation tax |
| `ebh_enerjifaturatipi` | tinyint |  | Type of energy invoice (such as electric vehicle charging) |
| `ebh_sarjunite_serino` | nvarchar |  | Serial number of the charging unit |
| `ebh_sarj_baslama` | datetime |  | Time charging started |
| `ebh_sarj_bitis` | datetime |  | Time charging ended |
| `ebh_arac_plakano` | nvarchar |  | Vehicle license plate |
| `ebh_esurapor_id` | nvarchar |  | ID of the energy sales report |
| `ebh_esuRapor_tarihi` | datetime |  | Date of the energy sales report |
| `ebh_ImeI_no` | nvarchar |  | IMEI number for telephone sales |
| `ebh_ekli_dosya` | - |  | File attached to the document |
| `ebh_iptal` | bit |  | 1 if the record is canceled |
| `Ebh_create_user` | smallint |  | Number of the user who created the record |
| `ebh_create_date` | datetime |  | Date and time the record was created |
| `ebh_lastup_user` | smallint |  | Number of the user who last changed the record |
| `ebh_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ebh_related_uid` | [`CARI_HESAP_HAREKETLERI`](02-cari-hareketler.md#cari_hesap_hareketleri) | cha_Guid = ebh_related_uid |

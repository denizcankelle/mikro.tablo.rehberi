# Production

[← Home](../README.md) · [Türkçe](../../moduller/09-uretim.md) · 12 tables

| Table | Description |
|---|---|
| [`ISEMIRLERI`](#isemirleri) | Work order cards |
| [`URETIM_MALZEME_PLANLAMA`](#uretim_malzeme_planlama) | Products to be made and materials to be consumed by the work order |
| [`ISEMRI_MALZEME_DURUMLARI`](#isemri_malzeme_durumlari) | Planned, shipped and consumed quantities of work order materials |
| [`URETIM_ROTA_PLANLARI`](#uretim_rota_planlari) | Operation (routing) plan of the work order |
| [`URETIM_OPERASYON_HAREKETLERI`](#uretim_operasyon_hareketleri) | Actual work and production records of operations |
| [`URETIM_OPERASYONLARI`](#uretim_operasyonlari) | Production operation definitions |
| [`IS_MERKEZLERI`](#is_merkezleri) | Work center (machine or line) cards |
| [`URUN_RECETELERI`](#urun_receteleri) | Lines of product recipes (bills of materials) |
| [`URUN_ROTALARI`](#urun_rotalari) | Operation sequence (routing) definitions of products |
| [`URETIM_GECIKME_NEDENLERI`](#uretim_gecikme_nedenleri) | Definitions of downtime and delay reasons in production |
| [`URETIM_OPERASYON_GECIKMELERI`](#uretim_operasyon_gecikmeleri) | Downtime and delays on operation records |
| [`STOK_SARF_RECETELERI`](#stok_sarf_receteleri) | Consumption recipes of items |

## ISEMIRLERI

Work order cards

**Primary key:** `is_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `is_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `is_RECno` instead |
| `is_Kod` | nvarchar |  | Work order code |
| `is_Ismi` | nvarchar |  | Work order name |
| `is_BagliOlduguIsemri` | nvarchar |  | Code of the parent work order |
| `is_BaslangicTarihi` | datetime |  | Start date |
| `is_KapanisTarihi` | datetime |  | Closing date |
| `is_SiparisNo_Seri` | nvarchar |  | Series of the source order |
| `is_SiparisNo_Sira` | int |  | Sequence number of the source order |
| `is_EmriDurumu` | tinyint |  | 1 active; 0 planned and 2 closed * |
| `is_Emri_PlanBitisTarihi` | datetime |  | Planned end date |
| `is_Emri_PlanBaslamaTarihi` | datetime |  | Planned start date |
| `is_ProjeKodu` | nvarchar |  | Project code |
| `is_SorumlulukMerkezi` | nvarchar |  | Responsibility center code |
| `is_Onceligi` | tinyint |  | Priority |
| `is_emri_tipi` | - |  | Type of work order |
| `is_firmano` | int |  | Company number |
| `is_subeno` | int |  | Branch number |
| `is_Fason_Fl` | bit |  | 1 if the work order is subcontracted |
| `is_Emri_AktiflesmeTarihi` | datetime |  | Date the work order became active |
| `is_SipSatirno` | int |  | Number of the linked order line |
| `is_Aciklama` | nvarchar |  | Description |
| `is_Onayli_fl` | bit |  | 1 if the work order is approved |
| `is_OnaylayanKulNo` | smallint |  | Number of the approving user |
| `is_KaynakPlanlamaTerminTarihi` | datetime |  | Due date in resource planning |
| `is_create_date` | datetime |  | Date and time the record was created |
| `is_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `is_ProjeKodu` | [`PROJELER`](08-muhasebe.md#projeler) | pro_kodu = is_ProjeKodu |
| `is_BagliOlduguIsemri` | [`ISEMIRLERI`](#isemirleri) | is_Kod = is_BagliOlduguIsemri |

## URETIM_MALZEME_PLANLAMA

Products to be made and materials to be consumed by the work order

**Primary key:** `upl_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `upl_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `upl_RECno` instead |
| `upl_isemri` | nvarchar |  | Work order code |
| `upl_satirno` | int |  | Line number |
| `upl_kodu` | nvarchar |  | Stock code |
| `upl_miktar` | float |  | Planned quantity |
| `upl_uretim_tuket` | tinyint |  | Direction of the line: 0 consumption, 1 production |
| `upl_urstokkod` | nvarchar |  | Code of the product being made, on a consumption line |
| `upl_uret_miktar` | float |  | Quantity produced or consumed * |
| `upl_aciklama` | nvarchar |  | Description |
| `upl_har_tarih` | datetime |  | Transaction date |
| `upl_depno` | int |  | Warehouse number |
| `upl_parti_kod` | nvarchar |  | Batch code |
| `upl_lotno` | int |  | Lot number |
| `upl_safhano` | smallint |  | Routing step number |
| `upl_sarfmiktari` | float |  | Consumed quantity |
| `upl_rezervasyon_miktari` | float |  | Reserved quantity |
| `upl_rezerveden_teslim_edilen` | float |  | Quantity delivered from the reservation |
| `upl_fasoncukod` | nvarchar |  | Account code of the subcontractor |
| `upl_create_date` | datetime |  | Date and time the record was created |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `upl_isemri` | [`ISEMIRLERI`](#isemirleri) | is_Kod = upl_isemri |
| `upl_kodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = upl_kodu |
| `upl_depno` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | dep_no = upl_depno |
| `upl_fasoncukod` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = upl_fasoncukod |

## ISEMRI_MALZEME_DURUMLARI

Planned, shipped and consumed quantities of work order materials

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ish_isemri` | nvarchar |  | Work order code |
| `ish_uret_miktar` | float |  | Quantity produced |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ish_isemri` | [`ISEMIRLERI`](#isemirleri) | is_Kod = ish_isemri |

## URETIM_ROTA_PLANLARI

Operation (routing) plan of the work order

**Primary key:** `RtP_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RtP_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `rtp_RECno` instead |
| `RtP_IsEmriKodu` | nvarchar |  | Work order code |
| `RtP_SatirNo` | int |  | Line number |
| `RtP_UrunKodu` | nvarchar |  | Code of the product being made |
| `RtP_OperasyonSafhaNo` | smallint |  | Phase number of the operation |
| `RtP_OperasyonKodu` | nvarchar |  | Operation code |
| `RtP_PlanlananIsMerkezi` | nvarchar |  | Code of the planned work center |
| `Rtp_PlanlananBaslamaTarihi` | datetime |  | Planned start date |
| `Rtp_PlanlananBitisTarihi` | datetime |  | Planned end date |
| `RtP_PlanlananSure` | int |  | Planned duration |
| `RtP_PlanlananMiktar` | float |  | Planned quantity |
| `RtP_TamamlananMiktar` | float |  | Completed quantity |
| `RtP_TamamlananSure` | int |  | Actual duration |
| `RtP_create_date` | datetime |  | Date and time the record was created |
| `RtP_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `RtP_IsEmriKodu` | [`ISEMIRLERI`](#isemirleri) | is_Kod = RtP_IsEmriKodu |
| `RtP_UrunKodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = RtP_UrunKodu |
| `RtP_OperasyonKodu` | [`URETIM_OPERASYONLARI`](#uretim_operasyonlari) | Op_Kodu = RtP_OperasyonKodu |
| `RtP_PlanlananIsMerkezi` | [`IS_MERKEZLERI`](#is_merkezleri) | IsM_Kodu = RtP_PlanlananIsMerkezi |

## URETIM_OPERASYON_HAREKETLERI

Actual work and production records of operations

**Primary key:** `OpT_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OpT_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `OpT_RECno` instead |
| `OpT_EvrakSatirNo` | int |  | Line number |
| `OpT_baslamatarihi` | datetime |  | Start time |
| `OpT_bitis_tarihi` | datetime |  | End time |
| `OpT_IsEmriKodu` | nvarchar |  | Work order code |
| `OpT_UrunKodu` | nvarchar |  | Product code |
| `OpT_OperasyonSafhaNo` | smallint |  | Phase number of the operation |
| `OpT_OperasyonKodu` | nvarchar |  | Operation code |
| `OpT_ismerkezi` | nvarchar |  | Code of the work center |
| `OpT_TamamlananMiktar` | float |  | Quantity produced |
| `Opt_BozukMiktar` | float |  | Defective quantity |
| `OpT_TamamlananSure` | int |  | Time spent |
| `OpT_PersonelKodu` | nvarchar |  | Code of the employee who did the work |
| `OpT_create_date` | datetime |  | Date and time the record was created |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `OpT_IsEmriKodu` | [`ISEMIRLERI`](#isemirleri) | is_Kod = OpT_IsEmriKodu |
| `OpT_UrunKodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = OpT_UrunKodu |
| `OpT_OperasyonKodu` | [`URETIM_OPERASYONLARI`](#uretim_operasyonlari) | Op_Kodu = OpT_OperasyonKodu |
| `OpT_ismerkezi` | [`IS_MERKEZLERI`](#is_merkezleri) | IsM_Kodu = OpT_ismerkezi |

## URETIM_OPERASYONLARI

Production operation definitions

**Primary key:** `Op_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Op_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `Op_RECno` instead |
| `Op_Kodu` | nvarchar |  | Operation code |
| `Op_Aciklama` | nvarchar |  | Operation name |

## IS_MERKEZLERI

Work center (machine or line) cards

**Primary key:** `IsM_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `IsM_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `IsM_RECno` instead |
| `IsM_Kodu` | nvarchar |  | Work center code |
| `IsM_Aciklama` | nvarchar |  | Work center name |
| `IsM_iptal` | bit |  | 1 if the record is canceled |

## URUN_RECETELERI

Lines of product recipes (bills of materials)

> The recipe of a semi-finished product is in the same table, with the semi-finished product's code in `rec_anakod`. A multi-level bill of materials needs a recursive query.

**Primary key:** `rec_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rec_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `rec_RECno` instead |
| `rec_anakod` | nvarchar |  | Stock code of the product being made |
| `rec_anabirim` | tinyint |  | Unit index of the product |
| `rec_anamiktar` | float |  | Product quantity the recipe is based on |
| `rec_satirno` | int |  | Line number |
| `rec_tuketim_kod` | nvarchar |  | Code of the item consumed |
| `rec_tuketim_birim` | tinyint |  | Unit index of the item consumed |
| `rec_tuketim_miktar` | float |  | Consumption quantity |
| `rec_uretim_tuketim` | tinyint |  | Direction of the line (production or consumption) |
| `rec_depono` | int |  | Warehouse number |
| `rec_aciklama` | nvarchar |  | Description |
| `rec_safha_no` | smallint |  | Production phase in which the material is consumed |
| `rec_fireyuzde` | float |  | Scrap percentage |
| `rec_baslama_tarihi` | datetime |  | Start of validity of the recipe line |
| `rec_bitis_tarihi` | datetime |  | End of validity of the recipe line |
| `rec_iptal` | bit |  | 1 if the record is canceled |
| `rec_create_user` | smallint |  | Number of the user who created the record |
| `rec_create_date` | datetime |  | Date and time the record was created |
| `rec_lastup_user` | smallint |  | Number of the user who last changed the record |
| `rec_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `rec_anakod` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = rec_anakod |
| `rec_tuketim_kod` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = rec_tuketim_kod |

## URUN_ROTALARI

Operation sequence (routing) definitions of products

**Primary key:** `URt_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `URt_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `URt_RECno` instead |
| `URt_RotaUrunKodu` | nvarchar |  | Product code |
| `URt_OpKod` | nvarchar |  | Operation code |
| `URt_SabitHazirlikSuresi` | int |  | Fixed setup time |
| `URt_DegiskenOperasyonSuresi` | int |  | Variable time per unit |
| `URt_IsmerkeziveyaGrupKod` | nvarchar |  | Code of the work center or work center group |
| `URt_iptal` | bit |  | 1 if the record is canceled |
| `URt_create_user` | smallint |  | Number of the user who created the record |
| `URt_create_date` | datetime |  | Date and time the record was created |
| `URt_lastup_user` | smallint |  | Number of the user who last changed the record |
| `URt_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `URt_RotaUrunKodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = URt_RotaUrunKodu |
| `URt_OpKod` | [`URETIM_OPERASYONLARI`](#uretim_operasyonlari) | Op_Kodu = URt_OpKod |

## URETIM_GECIKME_NEDENLERI

Definitions of downtime and delay reasons in production

**Primary key:** `GckNdn_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GckNdn_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `GckNdn_RECno` instead |
| `GckNdn_kod` | nvarchar |  | Reason code |
| `GckNdn_aciklama` | nvarchar |  | Description of the reason |

## URETIM_OPERASYON_GECIKMELERI

Downtime and delays on operation records

**Primary key:** `opg_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `opg_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `opg_RECno` instead |
| `opg_OpTamam_uid` | uniqueidentifier |  | Key of the operation record it belongs to |
| `opg_GecikmeKodu` | nvarchar |  | Code of the delay reason |
| `opg_GecikmeSuresi` | - |  | Duration of the delay |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `opg_OpTamam_uid` | [`URETIM_OPERASYON_HAREKETLERI`](#uretim_operasyon_hareketleri) | OpT_Guid = opg_OpTamam_uid |
| `opg_GecikmeKodu` | [`URETIM_GECIKME_NEDENLERI`](#uretim_gecikme_nedenleri) | GckNdn_kod = opg_GecikmeKodu |

## STOK_SARF_RECETELERI

Consumption recipes of items

**Primary key:** `sr_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sr_Guid` | uniqueidentifier |  | Record key (v16 and later) |
| `sr_anakod` | nvarchar |  | Main item of the recipe |
| `sr_tarih` | datetime |  | Recipe date |
| `sr_aciklama` | nvarchar |  | Recipe description |
| `sr_recetecinsi` | tinyint |  | Recipe type * |
| `sr_anabirim` | tinyint |  | Unit number of the main item |
| `sr_anamiktar` | float |  | Main quantity the recipe is written for |
| `sr_parti_miktari` | float |  | Batch quantity |
| `sr_satirno` | int |  | Line number |
| `sr_tuketim_kod` | nvarchar |  | Consumed item |
| `sr_tuketim_miktar` | float |  | Consumed quantity |
| `sr_tuketim_birim` | tinyint |  | Unit number of the consumed item |
| `sr_depono` | int |  | Warehouse of the consumption |
| `sr_fireyuzde` | float |  | Scrap percentage |
| `sr_satir_acik` | nvarchar |  | Line description |
| `sr_iptal` | bit |  | 1 if the record is canceled |
| `sr_create_user` | smallint |  | Number of the user who created the record |
| `sr_create_date` | datetime |  | Date and time the record was created |
| `sr_lastup_user` | smallint |  | Number of the user who last changed the record |
| `sr_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `sr_anakod` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = sr_anakod |
| `sr_tuketim_kod` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = sr_tuketim_kod |
| `sr_depono` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | dep_no = sr_depono |

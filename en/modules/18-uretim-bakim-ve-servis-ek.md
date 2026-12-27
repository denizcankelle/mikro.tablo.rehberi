# Additional Production, Maintenance and Service Tables

[← Home](../README.md) · [Türkçe](../../moduller/18-uretim-bakim-ve-servis-ek.md) · 29 tables

| Table | Description |
|---|---|
| [`TEMEL_ROTALAR`](#temel_rotalar) | Basic production routes |
| [`TEMEL_URUN_RECETELERI`](#temel_urun_receteleri) | Basic product recipes |
| [`OPERASYON_RECETELERI`](#operasyon_receteleri) | Operation recipes |
| [`OPERASYON_MALIYET_DETAYLARI`](#operasyon_maliyet_detaylari) | Operation cost details |
| [`RECETE_KRITERLERI`](#recete_kriterleri) | Recipe criteria |
| [`DIIB_RECETELERI`](#diib_receteleri) | Inward processing permit recipes |
| [`URETIM_OPERASYON_DETAYLARI`](#uretim_operasyon_detaylari) | Details of production operations |
| [`URETIM_OPERASYON_CALISANLARI`](#uretim_operasyon_calisanlari) | Employees on production operations |
| [`URETIM_PLAN_MATRISI`](#uretim_plan_matrisi) | Production plan matrix |
| [`URETIM_MALIYET_DEVIR`](#uretim_maliyet_devir) | Production costs carried forward |
| [`URETIM_KOMBINE_HAMMADDE_HAREKETLERI`](#uretim_kombine_hammadde_hareketleri) | Raw materials used in combined production |
| [`URETIM_KOMBINE_URUN_HAREKETLERI`](#uretim_kombine_urun_hareketleri) | Products of combined production |
| [`TAKVIM_VARDIYA_DETAYLARI`](#takvim_vardiya_detaylari) | Shifts in the calendar |
| [`EKIP_TANIMLARI`](#ekip_tanimlari) | Teams |
| [`IPTAL_NEDENLERI`](#iptal_nedenleri) | Cancellation reasons |
| [`COZGU_ATKI_TANIMLARI`](#cozgu_atki_tanimlari) | Warp and weft definitions in weaving |
| [`DOKUMA_DESEN_TANIMLARI`](#dokuma_desen_tanimlari) | Weaving patterns |
| [`MAKINA_GRUPLARI`](#makina_gruplari) | Machine groups |
| [`MAKINA_SORUNLARI`](#makina_sorunlari) | Machine problems |
| [`MAKINA_BAKIM_ISEMIRLERI`](#makina_bakim_isemirleri) | Machine maintenance work orders |
| [`BAKIM_PDI_TANIMLARI`](#bakim_pdi_tanimlari) | Pre-delivery inspection (PDI) definitions |
| [`ARIZA_GRUPLARI`](#ariza_gruplari) | Fault groups |
| [`ARIZA_SINIFLARI`](#ariza_siniflari) | Fault classes |
| [`CIHAZ_DURUMLARI`](#cihaz_durumlari) | Device statuses in service |
| [`SIKAYET_TANIMLARI`](#sikayet_tanimlari) | Complaint definitions |
| [`SERVIS_MALZEME_PLANLARI`](#servis_malzeme_planlari) | Service material plans |
| [`SERVIS_ROTA_PLANLARI`](#servis_rota_planlari) | Service route plans |
| [`STOK_KALKON`](#stok_kalkon) | Quality control measurements of items and operations |
| [`URUNLER`](#urunler) | Production details of manufactured products |

## TEMEL_ROTALAR

Basic production routes

**Primary key:** `Rt_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Rt_Guid` | uniqueidentifier |  | Key of the record |
| `Rt_RotaUrunKodu` | nvarchar |  | Product code |
| `Rt_UstAciklama` | nvarchar |  | General description |
| `Rt_SatirNo` | int |  | Line number |
| `Rt_ID` | smallint |  | Record number |
| `Rt_BagliRotaID` | smallint |  | Number of the previous routing step |
| `Rt_OpKod` | nvarchar |  | Operation code |
| `Rt_ismerkezi_tipi` | tinyint |  | Work center type |
| `Rt_ismerkeziveyaGrupKod` | nvarchar |  | Code of the work center or work center group |
| `Rt_SabitHazirlikSuresi` | int |  | Fixed setup time |
| `Rt_DegiskenOperasyonSuresi` | int |  | Variable time per unit |
| `Rt_UretimMiktari` | float |  | Production quantity |
| `Rt_SabitOperasyonSuresi` | int |  | Fixed operation duration |
| `Rt_CikisPartiMiktari` | float |  | Exit lot quantity |
| `Rt_HazirlikElemanIhtiyaci` | float |  | Workers needed for setup |
| `Rt_OperasyonElemanIhtiyaci` | float |  | Workers needed for the operation |
| `Rt_Aciklama` | nvarchar |  | Description |
| `Rt_CalisanSayisi` | smallint |  | Worker count |
| `Rt_KalipKodu` | nvarchar |  | Mould code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Rt_RotaUrunKodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = Rt_RotaUrunKodu |
| `Rt_OpKod` | [`URETIM_OPERASYONLARI`](09-uretim.md#uretim_operasyonlari) | Op_Kodu = Rt_OpKod |
| `Rt_KalipKodu` | [`KALIP_APARAT_TANIMLARI`](15-diger-tablolar.md#kalip_aparat_tanimlari) | klp_kodu = Rt_KalipKodu |

## TEMEL_URUN_RECETELERI

Basic product recipes

**Primary key:** `mre_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `mre_Guid` | uniqueidentifier |  | Key of the record |
| `mre_ana_kodu` | nvarchar |  | Main product code |
| `mre_tarih` | datetime |  | Date |
| `mre_aciklama` | nvarchar |  | Description |
| `mre_ana_birim` | tinyint |  | Main unit |
| `mre_ana_miktar` | float |  | Main quantity |
| `mre_tuketim_turu` | tinyint |  | Consumption type |
| `mre_tuketim_kodu` | nvarchar |  | Consumption code |
| `mre_tuketim_miktari` | float |  | Consumption quantity |
| `mre_tuketim_birim` | tinyint |  | Index of the consumption unit |
| `mre_uretimtuketim` | tinyint |  | Whether it is production or consumption |
| `mre_satirno` | int |  | Line number |
| `mre_strdetay_acik` | nvarchar |  | Line description |
| `mre_depono` | int |  | Warehouse number |
| `mre_fire_yuzdesi` | float |  | Scrap percentage |
| `mre_PlanlamaTipi` | tinyint |  | Planning type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `mre_ana_kodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = mre_ana_kodu |
| `mre_tuketim_kodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = mre_tuketim_kodu |
| `mre_depono` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | dep_no = mre_depono |

## OPERASYON_RECETELERI

Operation recipes

**Primary key:** `opr_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `opr_Guid` | uniqueidentifier |  | Key of the record |
| `opr_operasyon_kodu` | nvarchar |  | Operation code |
| `opr_duzenleme_tarihi` | datetime |  | Issue date |
| `opr_aciklama` | nvarchar |  | Description |
| `opr_tuketim_kodu` | nvarchar |  | Consumption code |
| `opr_tuketim_miktari` | float |  | Consumption quantity |
| `opr_tuketim_birim` | tinyint |  | Index of the consumption unit |
| `opr_hesap_tipi` | tinyint |  | Ledger account type |
| `opr_ana_miktar_sure` | float |  | Main quantity or time |
| `opr_uretim_tuketim` | tinyint |  | Whether it is production or consumption |
| `opr_satirno` | int |  | Line number |
| `opr_satir_aciklamasi` | nvarchar |  | Line description |
| `opr_depono` | int |  | Warehouse number |
| `opr_alt_tukkod1` | nvarchar |  | Alternative consumed item 1 |
| `opr_alt_tukkod2` | nvarchar |  | Alternative consumed item 2 |
| `opr_alt_tukkod3` | nvarchar |  | Alternative consumed item 3 |
| `opr_alt_tukkod4` | nvarchar |  | Alternative consumed item 4 |
| `opr_alt_tukkod5` | nvarchar |  | Alternative consumed item 5 |
| `opr_alt_1_katsayi` | float |  | Coefficient of alternative item 1 |
| `opr_alt_2_katsayi` | float |  | Coefficient of alternative item 2 |
| `opr_alt_3_katsayi` | float |  | Coefficient of alternative item 3 |
| `opr_alt_4_katsayi` | float |  | Coefficient of alternative item 4 |
| `opr_alt_5_katsayi` | float |  | Coefficient of alternative item 5 |
| `opr_sarf_turu` | tinyint |  | Consumption type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `opr_operasyon_kodu` | [`URETIM_OPERASYONLARI`](09-uretim.md#uretim_operasyonlari) | Op_Kodu = opr_operasyon_kodu |
| `opr_tuketim_kodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = opr_tuketim_kodu |
| `opr_depono` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | dep_no = opr_depono |

## OPERASYON_MALIYET_DETAYLARI

Operation cost details

**Primary key:** `mkn_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `mkn_Guid` | uniqueidentifier |  | Key of the record |
| `mkn_hesap_kodu` | nvarchar |  | Account code |
| `mkn_srm_merkezi` | nvarchar |  | Responsibility center |
| `mkn_dagitim_sekli` | tinyint |  | Allocation method |
| `mkn_dagitilan_anahtar` | float |  | Allocated key |
| `mkn_dagitilan_maliyet_ana` | float |  | Allocated cost, main currency |
| `mkn_dagitilan_maliyet_alt` | float |  | Allocated cost, alternative currency |
| `mkn_dagitilan_maliyet_orj` | float |  | Allocated cost, original currency |
| `mkn_optamam_uid` | uniqueidentifier |  | Key of the operation movement |
| `mkn_masraf_nereye` | tinyint |  | Where the expense is charged |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `mkn_hesap_kodu` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | muh_hesap_kod = mkn_hesap_kodu |
| `mkn_srm_merkezi` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = mkn_srm_merkezi |
| `mkn_optamam_uid` | [`URETIM_OPERASYON_HAREKETLERI`](09-uretim.md#uretim_operasyon_hareketleri) | OpT_Guid = mkn_optamam_uid |

## RECETE_KRITERLERI

Recipe criteria

**Primary key:** `rk_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `rk_Guid` | uniqueidentifier |  | Key of the record |
| `rk_recete_uid` | uniqueidentifier |  | Key of the recipe line |
| `rk_satir_no` | int |  | Line number |
| `rk_tablo` | tinyint |  | Table number |
| `rk_alan_adi` | nvarchar |  | Field name |
| `rk_islem` | tinyint |  | Comparison operator |
| `rk_stringdata` | nvarchar |  | Value to compare with |
| `rk_baglanti_tipi` | tinyint |  | Link type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `rk_recete_uid` | [`URUN_RECETELERI`](09-uretim.md#urun_receteleri) | rec_Guid = rk_recete_uid |

## DIIB_RECETELERI

Inward processing permit recipes

**Primary key:** `DiibRe_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DiibRe_Guid` | uniqueidentifier |  | Key of the record |
| `DiibRe_diibnosu` | nvarchar |  | Inward processing permit number |
| `DiibRe_Satirno` | nvarchar |  | Line number |
| `DiibRe_Sira` | smallint |  | Order |
| `DiibRe_Anamiktar` | float |  | Main quantity |
| `DiibRe_ithstok1kulmiktar` | float |  | Quantity used from imported item 1 (fields numbered 1 to 20) |
| `DiibRe_ithstok1fireyuzdesi` | float |  | Waste percentage of imported item 1 (fields numbered 1 to 20) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DiibRe_diibnosu` | [`DIIB_TANIMLARI`](15-diger-tablolar.md#diib_tanimlari) | di_nosu = DiibRe_diibnosu |

## URETIM_OPERASYON_DETAYLARI

Details of production operations

**Primary key:** `Opd_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Opd_Guid` | uniqueidentifier |  | Key of the record |
| `Opd_OpKodu` | nvarchar |  | Operation code |
| `Opd_SatirNo` | int |  | Line number |
| `Opd_Oncelik` | tinyint |  | Priority |
| `Opd_Asgari_Miktar` | float |  | Minimum quantity |
| `Opd_Azami_Miktar` | float |  | Maximum quantity |
| `Opd_ismerkezi_tipi` | tinyint |  | Work center type |
| `Opd_IsmerkeziorGrupKod` | nvarchar |  | Code of the work center or work center group |
| `Opd_SabitHazirlikSuresi` | int |  | Fixed setup time |
| `Opd_OperasyonSuresi` | int |  | Operation duration |
| `Opd_UretimMiktari` | float |  | Production quantity |
| `Opd_SabitOperasyonSuresi` | int |  | Fixed operation duration |
| `Opd_KalipKodu` | nvarchar |  | Mould code |
| `Opd_HazirlikElemanIhtiyaci` | float |  | Workers needed for setup |
| `Opd_OperasyonElemanIhtiyaci` | float |  | Workers needed for the operation |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Opd_OpKodu` | [`URETIM_OPERASYONLARI`](09-uretim.md#uretim_operasyonlari) | Op_Kodu = Opd_OpKodu |
| `Opd_KalipKodu` | [`KALIP_APARAT_TANIMLARI`](15-diger-tablolar.md#kalip_aparat_tanimlari) | klp_kodu = Opd_KalipKodu |

## URETIM_OPERASYON_CALISANLARI

Employees on production operations

**Primary key:** `opc_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `opc_Guid` | uniqueidentifier |  | Key of the record |
| `opc_OpTamam_uid` | uniqueidentifier |  | Key of the operation movement |
| `opc_PersonelKodu` | nvarchar |  | Employee code |
| `opc_CalistigiSure` | int |  | Time worked |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `opc_OpTamam_uid` | [`URETIM_OPERASYON_HAREKETLERI`](09-uretim.md#uretim_operasyon_hareketleri) | OpT_Guid = opc_OpTamam_uid |
| `opc_PersonelKodu` | [`PERSONELLER`](13-personel.md#personeller) | per_kod = opc_PersonelKodu |

## URETIM_PLAN_MATRISI

Production plan matrix

**Primary key:** `upmd_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `upmd_Guid` | uniqueidentifier |  | Key of the record |
| `upmd_matriskodu` | nvarchar |  | Matrix code |
| `upmd_stokkodu` | nvarchar |  | Stock code |
| `upmd_donemno` | tinyint |  | Period number |
| `upmd_miktar` | float |  | Quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `upmd_stokkodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = upmd_stokkodu |

## URETIM_MALIYET_DEVIR

Production costs carried forward

**Primary key:** `umd_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `umd_Guid` | uniqueidentifier |  | Key of the record |
| `umd_isemrikodu` | nvarchar |  | Work order code |
| `umd_sevkedilen_malzeme` | float |  | Material sent to production |
| `umd_urune_yansiyan_malzeme` | float |  | Material charged to the product |
| `umd_urune_yansiyan_direkt_iscilik` | float |  | Direct labour charged to the product |
| `umd_gerceklesen_genel_uretim` | float |  | Actual production overhead |
| `umd_urune_yansiyan_genel_uretim` | float |  | Production overhead charged to the product |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `umd_isemrikodu` | [`ISEMIRLERI`](09-uretim.md#isemirleri) | is_Kod = umd_isemrikodu |

## URETIM_KOMBINE_HAMMADDE_HAREKETLERI

Raw materials used in combined production

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `kmh_ust_seri` | nvarchar |  | Series of the combined work order |
| `kmh_ust_grup` | nvarchar |  | Group of the combined work order |
| `kmh_ust_kombine_sira` | int |  | Sequence of the combined work order |
| `kmh_ust_isemri` | nvarchar |  | Code of the combined work order |
| `kmh_satirno` | int |  | Line number |
| `kmh_hamkodu` | nvarchar |  | Raw material code |
| `kmh_miktar` | float |  | Quantity |
| `kmh_evraksirano` | int |  | Document sequence |
| `kmh_kalanmiktar` | float |  | Remaining quantity |
| `kmh_operatorNo` | nvarchar |  | Operator number |
| `kmh_referansno` | nvarchar |  | Reference number |
| `kmh_BaslamaZamani` | datetime |  | Start time |
| `kmh_BitisZamani` | datetime |  | End time |
| `kmh_sevktarihi` | datetime |  | Dispatch date |
| `kmh_depono` | int |  | Warehouse number |
| `kmh_miktar2` | float |  | Second quantity |
| `kmh_harekettip` | tinyint |  | Movement type |
| `kmh_fasoncu_kodu` | nvarchar |  | Subcontractor code |
| `kmh_Parti` | nvarchar |  | Lot |
| `kmh_lot_no` | int |  | Lot number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `kmh_ust_isemri` | [`ISEMIRLERI`](09-uretim.md#isemirleri) | is_Kod = kmh_ust_isemri |
| `kmh_hamkodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = kmh_hamkodu |
| `kmh_depono` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | dep_no = kmh_depono |
| `kmh_fasoncu_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = kmh_fasoncu_kodu |

## URETIM_KOMBINE_URUN_HAREKETLERI

Products of combined production

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `kmu_ust_seri` | nvarchar |  | Series of the combined work order |
| `kmu_ust_grup` | nvarchar |  | Group of the combined work order |
| `kmu_ust_KombineSira` | int |  | Sequence of the combined work order |
| `kmu_ust_isemri` | nvarchar |  | Code of the combined work order |
| `kmu_satir_no` | int |  | Line number |
| `kmu_urun_kodu` | nvarchar |  | Product code |
| `kmu_miktar` | float |  | Quantity |
| `kmu_evraksirano` | int |  | Document sequence |
| `kmu_urunGirdiTarihi` | datetime |  | Product receipt date |
| `kmu_parti` | nvarchar |  | Lot |
| `kmu_Lotno` | int |  | Lot number |
| `kmu_SiparisSeri` | nvarchar |  | Order series |
| `kmu_SiparisSira` | int |  | Order number |
| `kmu_depono` | tinyint |  | Warehouse number |
| `kmu_rec_HamMKod_1` | nvarchar |  | Code of raw material 1 in the recipe (fields numbered 1 to 50) |
| `kmu_miktar2` | float |  | Second quantity |
| `kmu_hartip` | tinyint |  | Movement type |
| `kmu_fasoncukodu` | nvarchar |  | Subcontractor code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `kmu_ust_isemri` | [`ISEMIRLERI`](09-uretim.md#isemirleri) | is_Kod = kmu_ust_isemri |
| `kmu_urun_kodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = kmu_urun_kodu |
| `kmu_depono` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | dep_no = kmu_depono |
| `kmu_fasoncukodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = kmu_fasoncukodu |

## TAKVIM_VARDIYA_DETAYLARI

Shifts in the calendar

**Primary key:** `takvimhr_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `takvimhr_Guid` | uniqueidentifier |  | Key of the record |
| `takvimhr_takkodu` | nvarchar |  | Calendar code |
| `takvimhr_tarih` | datetime |  | Date |
| `takvimhr_vardkodu` | nvarchar |  | Shift code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `takvimhr_takkodu` | [`TAKVIMLER`](15-diger-tablolar.md#takvimler) | takvim_kodu = takvimhr_takkodu |
| `takvimhr_vardkodu` | [`VARDIYALAR`](15-diger-tablolar.md#vardiyalar) | vardiya_kodu = takvimhr_vardkodu |

## EKIP_TANIMLARI

Teams

**Primary key:** `ekp_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ekp_Guid` | uniqueidentifier |  | Key of the record |
| `ekp_kodu` | nvarchar |  | Code |
| `ekp_adi` | nvarchar |  | Name |
| `ekp_cari_kodu` | nvarchar |  | Account code |
| `ekp_personel_kodu1` | nvarchar |  | Employee code 1 |
| `ekp_personel_kodu2` | nvarchar |  | Employee code 2 |
| `ekp_personel_kodu3` | nvarchar |  | Employee code 3 |
| `ekp_personel_kodu4` | nvarchar |  | Employee code 4 |
| `ekp_personel_kodu5` | nvarchar |  | Employee code 5 |
| `ekp_personel_kodu6` | nvarchar |  | Employee code 6 |
| `ekp_personel_kodu7` | nvarchar |  | Employee code 7 |
| `ekp_personel_kodu8` | nvarchar |  | Employee code 8 |
| `ekp_personel_kodu9` | nvarchar |  | Employee code 9 |
| `ekp_personel_kodu10` | nvarchar |  | Employee code 10 |
| `ekp_personel_agirlik_puan1` | float |  | Employee weight points 1 |
| `ekp_personel_agirlik_puan2` | float |  | Employee weight points 2 |
| `ekp_personel_agirlik_puan3` | float |  | Employee weight points 3 |
| `ekp_personel_agirlik_puan4` | float |  | Employee weight points 4 |
| `ekp_personel_agirlik_puan5` | float |  | Employee weight points 5 |
| `ekp_personel_agirlik_puan6` | float |  | Employee weight points 6 |
| `ekp_personel_agirlik_puan7` | float |  | Employee weight points 7 |
| `ekp_personel_agirlik_puan8` | float |  | Employee weight points 8 |
| `ekp_personel_agirlik_puan9` | float |  | Employee weight points 9 |
| `ekp_personel_agirlik_puan10` | float |  | Employee weight points 10 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ekp_cari_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = ekp_cari_kodu |

## IPTAL_NEDENLERI

Cancellation reasons

**Primary key:** `ipt_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ipt_Guid` | uniqueidentifier |  | Key of the record |
| `ipt_kodu` | nvarchar |  | Code |
| `ipt_adi` | nvarchar |  | Name |

## COZGU_ATKI_TANIMLARI

Warp and weft definitions in weaving

**Primary key:** `ca_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ca_Guid` | uniqueidentifier |  | Key of the record |
| `ca_cozgu_atki` | tinyint |  | Whether it is warp or weft |
| `ca_stok_kodu` | nvarchar |  | Stock code |
| `ca_rapor_iplik` | tinyint |  | Yarn in the pattern repeat |
| `ca_id` | int |  | Record number |
| `ca_parent_id` | int |  | Number of the parent line |
| `ca_adi` | nvarchar |  | Name |
| `ca_tekrar_tel_sayisi` | int |  | Number of threads in the repeat |
| `ca_rapor_tipi` | tinyint |  | Report type |
| `ca_rapor_boyu` | float |  | Length of the pattern repeat |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ca_stok_kodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = ca_stok_kodu |

## DOKUMA_DESEN_TANIMLARI

Weaving patterns

**Primary key:** `dd_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `dd_Guid` | uniqueidentifier |  | Key of the record |
| `dd_stok_kodu` | nvarchar |  | Stock code |
| `dd_aciklama` | nvarchar |  | Description |
| `dd_tanim_tarihi` | datetime |  | Definition date |
| `dd_tanimlayan_kisi` | nvarchar |  | Defining person |
| `dd_enden_cekme_yuzdesi` | float |  | Width shrinkage percentage |
| `dd_boydan_cekme_yuzdesi` | float |  | Length shrinkage percentage |
| `dd_musteri_1` | nvarchar |  | Customer 1 |
| `dd_musteri_2` | nvarchar |  | Customer 2 |
| `dd_musteri_3` | nvarchar |  | Customer 3 |
| `dd_zemin_cozgu_stok_kodu` | nvarchar |  | Item code of the ground warp |
| `dd_zemin_cozgu_sikligi` | float |  | Density of the ground warp |
| `dd_hav_cozgu_stok_kodu` | nvarchar |  | Item code of the pile warp |
| `dd_hav_cozgu_sikligi` | float |  | Density of the pile warp |
| `dd_uretim_gramaji` | float |  | Production grammage |
| `dd_mamul_gramaji` | float |  | Finished product grammage |
| `dd_mamul_eni_cm` | float |  | Finished width (cm) |
| `dd_uretim_eni_cm` | float |  | Production width (cm) |
| `dd_dokuma_en_sayisi` | smallint |  | Number of woven widths |
| `dd_uretim_boyu` | float |  | Production length |
| `dd_mamul_boyu` | float |  | Finished product length |
| `dd_faydali_tarak_eni` | float |  | Useful reed width |
| `dd_ilmek_atki_sayisi` | smallint |  | Number of wefts per loop |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `dd_stok_kodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = dd_stok_kodu |
| `dd_zemin_cozgu_stok_kodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = dd_zemin_cozgu_stok_kodu |
| `dd_hav_cozgu_stok_kodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = dd_hav_cozgu_stok_kodu |

## MAKINA_GRUPLARI

Machine groups

**Primary key:** `makg_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `makg_Guid` | uniqueidentifier |  | Key of the record |
| `makg_kodu` | nvarchar |  | Code |
| `makg_aciklama` | nvarchar |  | Description |

## MAKINA_SORUNLARI

Machine problems

**Primary key:** `mks_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `mks_Guid` | uniqueidentifier |  | Key of the record |
| `mks_kod` | nvarchar |  | Code |
| `mks_ismi` | nvarchar |  | Name |

## MAKINA_BAKIM_ISEMIRLERI

Machine maintenance work orders

**Primary key:** `makisem_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `makisem_Guid` | uniqueidentifier |  | Key of the record |
| `makisem_kod` | nvarchar |  | Code |
| `makisem_isim` | nvarchar |  | Name |
| `makisem_aciklama` | nvarchar |  | Description |
| `makisem_makina_kod` | nvarchar |  | Machine code |
| `makisem_sorun_kod` | nvarchar |  | Problem code |
| `makisem_acan_per` | nvarchar |  | Employee who opened the work order |
| `makisem_bas_zaman` | datetime |  | Start time |
| `makisem_kapatan_per` | nvarchar |  | Employee who closed the work order |
| `makisem_bit_zaman` | datetime |  | End time |
| `makisem_durumu` | tinyint |  | Status |
| `makisem_aciklama1` | nvarchar |  | Description 1 |
| `makisem_aciklama2` | nvarchar |  | Description 2 |
| `makisem_aciklama3` | nvarchar |  | Description 3 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `makisem_makina_kod` | [`MAKINALAR`](15-diger-tablolar.md#makinalar) | mak_kod = makisem_makina_kod |
| `makisem_sorun_kod` | [`MAKINA_SORUNLARI`](#makina_sorunlari) | mks_kod = makisem_sorun_kod |

## BAKIM_PDI_TANIMLARI

Pre-delivery inspection (PDI) definitions

**Primary key:** `bpdi_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `bpdi_Guid` | uniqueidentifier |  | Key of the record |
| `bpdi_kodu` | nvarchar |  | Code |
| `bpdi_kontrol_tarihi` | datetime |  | Check date |
| `bpdi_stok_kodu` | nvarchar |  | Stock code |
| `bpdi_cihaz_seri` | nvarchar |  | Device serial number |
| `bpdi_sayac` | int |  | Meter |
| `bpdi_gidecegi_cari` | nvarchar |  | Account it will be sent to |
| `bpdi_perskodu` | nvarchar |  | Employee code |
| `bpdi_kontrol_sonucu` | tinyint |  | Check result |
| `bpdi_aciklama1` | nvarchar |  | Description 1 |
| `bpdi_aciklama2` | nvarchar |  | Description 2 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `bpdi_stok_kodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = bpdi_stok_kodu |
| `bpdi_gidecegi_cari` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = bpdi_gidecegi_cari |
| `bpdi_perskodu` | [`PERSONELLER`](13-personel.md#personeller) | per_kod = bpdi_perskodu |

## ARIZA_GRUPLARI

Fault groups

**Primary key:** `agr_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `agr_Guid` | uniqueidentifier |  | Key of the record |
| `agr_kodu` | nvarchar |  | Code |
| `agr_adi` | nvarchar |  | Name |

## ARIZA_SINIFLARI

Fault classes

**Primary key:** `asn_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `asn_Guid` | uniqueidentifier |  | Key of the record |
| `asn_kodu` | nvarchar |  | Code |
| `asn_adi` | nvarchar |  | Name |

## CIHAZ_DURUMLARI

Device statuses in service

**Primary key:** `cdr_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `cdr_Guid` | uniqueidentifier |  | Key of the record |
| `cdr_kod` | nvarchar |  | Code |
| `cdr_isim` | nvarchar |  | Name |

## SIKAYET_TANIMLARI

Complaint definitions

**Primary key:** `skyt_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `skyt_Guid` | uniqueidentifier |  | Key of the record |
| `skyt_kod` | nvarchar |  | Code |
| `skyt_isim` | nvarchar |  | Name |
| `skyt_personel_kod` | nvarchar |  | Employee code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `skyt_personel_kod` | [`PERSONELLER`](13-personel.md#personeller) | per_kod = skyt_personel_kod |

## SERVIS_MALZEME_PLANLARI

Service material plans

**Primary key:** `smpl_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `smpl_Guid` | uniqueidentifier |  | Key of the record |
| `smpl_isemri_kodu` | nvarchar |  | Work order code |
| `smpl_satirno` | int |  | Line number |
| `smpl_har_tarih` | datetime |  | Transaction date |
| `smpl_malzeme_kodu` | nvarchar |  | Material code |
| `smpl_miktar` | float |  | Quantity |
| `smpl_tutar` | float |  | Amount |
| `smpl_iskonto` | float |  | Discount |
| `smpl_aciklama` | nvarchar |  | Description |
| `smpl_depono` | int |  | Warehouse number |
| `smpl_garanti_dahili_fl` | bit |  | 1 if under warranty |
| `smpl_onaylandi_fl` | bit |  | 1 once approved |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `smpl_isemri_kodu` | [`SERVIS_ISEMIRLERI`](15-diger-tablolar.md#servis_isemirleri) | sis_kodu = smpl_isemri_kodu |
| `smpl_malzeme_kodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = smpl_malzeme_kodu |
| `smpl_depono` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | dep_no = smpl_depono |

## SERVIS_ROTA_PLANLARI

Service route plans

**Primary key:** `srpl_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `srpl_Guid` | uniqueidentifier |  | Key of the record |
| `srpl_isemri_kodu` | nvarchar |  | Work order code |
| `srpl_satirno` | int |  | Line number |
| `srpl_operasyon_kodu` | nvarchar |  | Operation code |
| `srpl_atanan_ekip` | nvarchar |  | Assigned team |
| `srpl_planlanan_sure` | int |  | Planned duration |
| `srpl_tamamlanan_sure` | int |  | Completed time |
| `srpl_planlanan_miktar` | float |  | Planned quantity |
| `srpl_tutar` | float |  | Amount |
| `srpl_planlanan_baslama_tarihi` | datetime |  | Planned start date |
| `srpl_aciklama` | nvarchar |  | Description |
| `srpl_garanti_dahili_fl` | bit |  | 1 if under warranty |
| `srpl_onaylandi_fl` | bit |  | 1 once approved |
| `srpl_kapandi_fl` | bit |  | 1 once closed |
| `srpl_iskonto` | float |  | Discount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `srpl_isemri_kodu` | [`SERVIS_ISEMIRLERI`](15-diger-tablolar.md#servis_isemirleri) | sis_kodu = srpl_isemri_kodu |
| `srpl_operasyon_kodu` | [`URETIM_OPERASYONLARI`](09-uretim.md#uretim_operasyonlari) | Op_Kodu = srpl_operasyon_kodu |
| `srpl_atanan_ekip` | [`EKIP_TANIMLARI`](#ekip_tanimlari) | ekp_kodu = srpl_atanan_ekip |

## STOK_KALKON

Quality control measurements of items and operations

**Primary key:** `skk_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `skk_Guid` | uniqueidentifier |  | Key of the record |
| `skk_tipi` | tinyint |  | Type |
| `skk_kodu` | nvarchar |  | Code |
| `skk_olcadi1` | nvarchar |  | Name of measurement 1 |
| `skk_olcadi2` | nvarchar |  | Name of measurement 2 |
| `skk_olcadi3` | nvarchar |  | Name of measurement 3 |
| `skk_olcadi4` | nvarchar |  | Name of measurement 4 |
| `skk_olcadi5` | nvarchar |  | Name of measurement 5 |
| `skk_olcadi6` | nvarchar |  | Name of measurement 6 |
| `skk_olcadi7` | nvarchar |  | Name of measurement 7 |
| `skk_olcadi8` | nvarchar |  | Name of measurement 8 |
| `skk_olcadi9` | nvarchar |  | Name of measurement 9 |
| `skk_olcadi10` | nvarchar |  | Name of measurement 10 |
| `skk_olcmin1` | float |  | Lower limit of measurement 1 |
| `skk_olcmin2` | float |  | Lower limit of measurement 2 |
| `skk_olcmin3` | float |  | Lower limit of measurement 3 |
| `skk_olcmin4` | float |  | Lower limit of measurement 4 |
| `skk_olcmin5` | float |  | Lower limit of measurement 5 |
| `skk_olcmin6` | float |  | Lower limit of measurement 6 |
| `skk_olcmin7` | float |  | Lower limit of measurement 7 |
| `skk_olcmin8` | float |  | Lower limit of measurement 8 |
| `skk_olcmin9` | float |  | Lower limit of measurement 9 |
| `skk_olcmin10` | float |  | Lower limit of measurement 10 |
| `skk_olcmax1` | float |  | Upper limit of measurement 1 |
| `skk_olcmax2` | float |  | Upper limit of measurement 2 |
| `skk_olcmax3` | float |  | Upper limit of measurement 3 |
| `skk_olcmax4` | float |  | Upper limit of measurement 4 |
| `skk_olcmax5` | float |  | Upper limit of measurement 5 |
| `skk_olcmax6` | float |  | Upper limit of measurement 6 |
| `skk_olcmax7` | float |  | Upper limit of measurement 7 |
| `skk_olcmax8` | float |  | Upper limit of measurement 8 |
| `skk_olcmax9` | float |  | Upper limit of measurement 9 |
| `skk_olcmax10` | float |  | Upper limit of measurement 10 |
| `skk_olcideal1` | float |  | Ideal value of measurement 1 |
| `skk_olcideal2` | float |  | Ideal value of measurement 2 |
| `skk_olcideal3` | float |  | Ideal value of measurement 3 |
| `skk_olcideal4` | float |  | Ideal value of measurement 4 |
| `skk_olcideal5` | float |  | Ideal value of measurement 5 |
| `skk_olcideal6` | float |  | Ideal value of measurement 6 |
| `skk_olcideal7` | float |  | Ideal value of measurement 7 |
| `skk_olcideal8` | float |  | Ideal value of measurement 8 |
| `skk_olcideal9` | float |  | Ideal value of measurement 9 |
| `skk_olcideal10` | float |  | Ideal value of measurement 10 |

## URUNLER

Production details of manufactured products

**Primary key:** `uru_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `uru_Guid` | uniqueidentifier |  | Key of the record |
| `uru_stok_kod` | nvarchar |  | Stock code |
| `uru_gider1` | float |  | Expense amount 1 |
| `uru_gider2` | float |  | Expense amount 2 |
| `uru_gider3` | float |  | Expense amount 3 |
| `uru_gider4` | float |  | Expense amount 4 |
| `uru_gider5` | float |  | Expense amount 5 |
| `uru_gider6` | float |  | Expense amount 6 |
| `uru_gider7` | float |  | Expense amount 7 |
| `uru_gider8` | float |  | Expense amount 8 |
| `uru_gider9` | float |  | Expense amount 9 |
| `uru_gider10` | float |  | Expense amount 10 |
| `uru_tip` | tinyint |  | Type |
| `uru_max_fire_yuz` | float |  | Maximum waste percentage |
| `uru_min_fire_yuz` | float |  | Minimum waste percentage |
| `uru_fasonmaliyet` | float |  | Subcontracting cost |
| `uru_partimiktari` | float |  | Batch quantity |
| `uru_uretimortakcarpani` | float |  | Production common multiplier |
| `uru_uretimsekli` | tinyint |  | Production method |
| `uru_ongorulendepo` | int |  | Expected warehouse number |
| `uru_ozel_tipi` | tinyint |  | Special type |
| `uru_masterrecete` | nvarchar |  | Master recipe |
| `uru_SorumlulukMerkezi` | nvarchar |  | Responsibility center code |
| `uru_varsayilanismerkezi` | nvarchar |  | Default work center |
| `uru_Muhgrup_kodu` | nvarchar |  | Stock accounting group code |
| `uru_masterkalip_kodu` | nvarchar |  | Master mould code |
| `uru_recete_ismi1` | nvarchar |  | Recipe name 1 |
| `uru_recete_ismi2` | nvarchar |  | Recipe name 2 |
| `uru_recete_ismi3` | nvarchar |  | Recipe name 3 |
| `uru_recete_ismi4` | nvarchar |  | Recipe name 4 |
| `uru_recete_ismi5` | nvarchar |  | Recipe name 5 |
| `uru_varsayilan_recete_tanim_kodu` | nvarchar |  | Default recipe definition code |
| `uru_varsayilan_recete_cins` | tinyint |  | Default recipe type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `uru_stok_kod` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = uru_stok_kod |
| `uru_ongorulendepo` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | dep_no = uru_ongorulendepo |
| `uru_SorumlulukMerkezi` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = uru_SorumlulukMerkezi |
| `uru_varsayilanismerkezi` | [`IS_MERKEZLERI`](09-uretim.md#is_merkezleri) | IsM_Kodu = uru_varsayilanismerkezi |

# Personnel and Payroll

[← Home](../README.md) · [Türkçe](../../moduller/13-personel.md) · 9 tables

| Table | Description |
|---|---|
| [`PERSONELLER`](#personeller) | Payroll employee cards |
| [`DEPARTMANLAR`](#departmanlar) | Department (organizational unit) definitions |
| [`PERSONEL_IZINLERI`](#personel_izinleri) | Leave taken by employees |
| [`PERSONEL_IZIN_TALEPLERI`](#personel_izin_talepleri) | Employees' leave requests |
| [`PERSONEL_TAHAKKUKLARI`](#personel_tahakkuklari) | Monthly payroll results |
| [`PERSONEL_TAHAKKUK_OZETLERI`](#personel_tahakkuk_ozetleri) | Annual payroll summary and carried-over leave of employees |
| [`PERSONEL_BOLGELERI`](#personel_bolgeleri) | Regions where employees work |
| [`PERSONEL_BOLUM_TANIMLARI`](#personel_bolum_tanimlari) | Employee departments |
| [`PERSONEL_MUHASEBE_GRUPLARI`](#personel_muhasebe_gruplari) | Employee accounting groups |

## PERSONELLER

Payroll employee cards

> Wage, identity and contact fields are personal data. Restrict who can query them.

**Primary key:** `per_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `per_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `per_RECno` instead |
| `per_kod` | nvarchar |  | Employee code |
| `per_adi` | nvarchar |  | First name |
| `per_soyadi` | nvarchar |  | Last name |
| `per_giris_tar` | datetime |  | Hire date |
| `per_cikis_tar` | datetime |  | Termination date |
| `per_cikis_neden` | nvarchar |  | Reason for termination |
| `per_ucret` | float |  | Wage |
| `per_ucr_tip` | tinyint |  | Wage type (hourly, daily, monthly) |
| `per_kim_gorev` | nvarchar |  | Job |
| `per_dept_kod` | nvarchar |  | Department code |
| `per_sube_no` | int |  | Branch number |
| `per_firma_no` | int |  | Company number |
| `per_unvan_kodu` | nvarchar |  | Title code |
| `per_nuf_dogum_tarih` | datetime |  | Date of birth |
| `Per_TcKimlikNo` | nvarchar |  | Turkish national ID number; personal data |
| `per_tel_no1` | nvarchar |  | Telephone number |
| `per_tel_no2` | nvarchar |  | Mobile phone |
| `Per_PersMailAddress` | nvarchar |  | E-mail address |
| `per_ucr_hesapno` | nvarchar |  | Account number the wage is paid into |
| `per_sicil_no` | nvarchar |  | Registry number |
| `per_tip` | tinyint |  | Type of employee |
| `per_kim_gorev_kod` | tinyint |  | Job code |
| `per_is_grup_kodu` | nvarchar |  | Work group code |
| `Per_Muh_Grup_Kodu` | nvarchar |  | Accounting group code |
| `per_calisma_kodu` | nvarchar |  | Code of the work arrangement definition |
| `per_okul_kodu` | nvarchar |  | Code of the school graduated from |
| `per_proje_kodu` | nvarchar |  | Project code |
| `per_Kidem_Tarih` | datetime |  | Reference date for seniority |
| `per_adr_cadde` | nvarchar |  | Street (cadde) |
| `per_adr_sokak` | nvarchar |  | Side street (sokak) |
| `per_adr_mahalle` | nvarchar |  | Neighborhood |
| `per_adr_semt` | nvarchar |  | Quarter |
| `per_adr_ilce` | nvarchar |  | District |
| `per_KEP_adresi` | nvarchar |  | Registered e-mail (KEP) address |
| `per_tel_cepno` | nvarchar |  | Mobile phone |
| `per_nuf_cinsiyet` | tinyint |  | Gender |
| `per_nuf_medeni_hal` | tinyint |  | Marital status |
| `per_nuf_dogum_yer` | nvarchar |  | Place of birth |
| `per_nuf_il` | nvarchar |  | Province of civil registration |
| `per_nuf_ilce` | nvarchar |  | District of civil registration |
| `per_Ehl_Sinif` | nvarchar |  | Driver's license class |
| `per_Ehl_Bel_No` | nvarchar |  | Driver's license number |
| `per_Ehl_Kart_No` | nvarchar |  | Driver card number |
| `per_iptal` | bit |  | 1 if the record is canceled |
| `per_create_user` | smallint |  | Number of the user who created the record |
| `per_create_date` | datetime |  | Date and time the record was created |
| `per_lastup_user` | smallint |  | Number of the user who last changed the record |
| `per_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `per_dept_kod` | [`DEPARTMANLAR`](#departmanlar) | pdp_kodu = per_dept_kod |

## DEPARTMANLAR

Department (organizational unit) definitions

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pdp_kodu` | nvarchar |  | Department code |
| `pdp_adi` | nvarchar |  | Department (organizational unit) name |

## PERSONEL_IZINLERI

Leave taken by employees

**Primary key:** `pz_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pz_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `pz_RECno` instead |
| `pz_pers_kod` | nvarchar |  | Employee code |
| `pz_izin_yil` | smallint |  | Year the leave belongs to |
| `pz_izin_tipi` | tinyint |  | Leave type |
| `pz_gun_sayisi` | float |  | Number of days |
| `pz_baslangictarih` | datetime |  | Start date |
| `pz_bitistarihi` | datetime |  | End date |
| `pz_BaslamaSaati` | float |  | Start time of the leave |
| `pz_saat` | float |  | Duration for hourly leave |
| `pz_yol_izni` | float |  | Travel leave |
| `pz_izin_aciklama` | nvarchar |  | Description |
| `pz_iptal` | bit |  | 1 if the record is canceled |
| `pz_create_user` | smallint |  | Number of the user who created the record |
| `pz_create_date` | datetime |  | Date and time the record was created |
| `pz_lastup_user` | smallint |  | Number of the user who last changed the record |
| `pz_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `pz_pers_kod` | [`PERSONELLER`](#personeller) | per_kod = pz_pers_kod |

## PERSONEL_IZIN_TALEPLERI

Employees' leave requests

**Primary key:** `pit_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pit_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `pit_RECno` instead |
| `pit_pers_kod` | nvarchar |  | Employee code |
| `pit_talep_tarihi` | datetime |  | Requisition date |
| `pit_izin_tipi` | tinyint |  | Leave type |
| `pit_gun_sayisi` | float |  | Number of days |
| `pit_baslangictarih` | datetime |  | Start date |
| `pit_BaslamaSaati` | float |  | Start time of the leave |
| `pit_yol_izni` | float |  | Travel leave |
| `pit_izin_durum` | tinyint |  | Status of the request |
| `pit_onaylayan_kullanici` | int |  | Approving user |
| `pit_amac` | nvarchar |  | Description |
| `pit_aciklama1` | nvarchar |  | Description |
| `pit_aciklama2` | nvarchar |  | Second description |
| `pit_iptal` | bit |  | 1 if the record is canceled |
| `pit_create_user` | smallint |  | Number of the user who created the record |
| `pit_create_date` | datetime |  | Date and time the record was created |
| `pit_lastup_user` | smallint |  | Number of the user who last changed the record |
| `pit_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `pit_pers_kod` | [`PERSONELLER`](#personeller) | per_kod = pit_pers_kod |

## PERSONEL_TAHAKKUKLARI

Monthly payroll results

**Primary key:** `pt_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pt_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `pt_RECno` instead |
| `pt_pkod` | nvarchar |  | Employee code |
| `pt_maliyil` | int |  | Fiscal year |
| `pt_tah_ay` | - |  | Month |
| `pt_net` | float |  | Net wage |
| `pt_brutucret` | float |  | Gross wage |
| `pt_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `pt_pkod` | [`PERSONELLER`](#personeller) | per_kod = pt_pkod |

## PERSONEL_TAHAKKUK_OZETLERI

Annual payroll summary and carried-over leave of employees

> Here the `pro_` prefix stands for the summary; it has nothing to do with the `PROJELER` and `PROFORMA_SIPARISLER` tables.

**Primary key:** `pro_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pro_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `pro_RECno` instead |
| `pro_kodozet` | nvarchar |  | Employee code |
| `pro_ozetyili` | int |  | Year |
| `pro_gecyil_devir_izin` | float |  | Leave carried over from the previous year (days) |
| `pro_gecyil_devir_saatlikizin` | float |  | Hourly leave carried over from the previous year |
| `pro_iptal` | bit |  | 1 if the record is canceled |
| `pro_create_user` | smallint |  | Number of the user who created the record |
| `pro_create_date` | datetime |  | Date and time the record was created |
| `pro_lastup_user` | smallint |  | Number of the user who last changed the record |
| `pro_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `pro_kodozet` | [`PERSONELLER`](#personeller) | per_kod = pro_kodozet |

## PERSONEL_BOLGELERI

Regions where employees work

**Primary key:** `pbl_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pbl_Guid` | uniqueidentifier |  | Record key (v16 and later) |
| `pbl_bolge_kodu` | nvarchar |  | Region code |
| `pbl_bolge_adi` | nvarchar |  | Region name |
| `pbl_iptal` | bit |  | 1 if the record is canceled |
| `pbl_create_user` | smallint |  | Number of the user who created the record |
| `pbl_create_date` | datetime |  | Date and time the record was created |
| `pbl_lastup_user` | smallint |  | Number of the user who last changed the record |
| `pbl_lastup_date` | datetime |  | Date and time of the last change |

## PERSONEL_BOLUM_TANIMLARI

Employee departments

**Primary key:** `bl_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `bl_Guid` | uniqueidentifier |  | Record key (v16 and later) |
| `bl_kod` | nvarchar |  | Department code |
| `bl_adi` | nvarchar |  | Department name |
| `bl_iptal` | bit |  | 1 if the record is canceled |
| `bl_create_user` | smallint |  | Number of the user who created the record |
| `bl_create_date` | datetime |  | Date and time the record was created |
| `bl_lastup_user` | smallint |  | Number of the user who last changed the record |
| `bl_lastup_date` | datetime |  | Date and time of the last change |

## PERSONEL_MUHASEBE_GRUPLARI

Employee accounting groups

> The table has 316 fields; the main ones with the accounts of the payroll slip are listed. The same name ending with `cns` holds the account type and with `grupno` the group number *.

**Primary key:** `pmg_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pmg_Guid` | uniqueidentifier |  | Record key (v16 and later) |
| `pmg_kodu` | nvarchar |  | Employee accounting group code |
| `pmg_adi` | nvarchar |  | Employee accounting group name |
| `pmg_alcnetkod` | nvarchar |  | Credit account of the net wage payable |
| `pmg_alcgvkodu` | nvarchar |  | Credit account of income tax |
| `pmg_alcdvkodu` | nvarchar |  | Credit account of stamp duty |
| `pmg_alcsskpaykod` | nvarchar |  | Credit account of the employee social security share |
| `pmg_alcsskisvhkod` | nvarchar |  | Credit account of the employer social security share * |
| `pmg_alcissigperpkod` | nvarchar |  | Credit account of the employee unemployment insurance share |
| `pmg_alcissigisvpkod` | nvarchar |  | Credit account of the employer unemployment insurance share |
| `pmg_brcnorkaz1kod … pmg_brcnorkaz6kod` | nvarchar |  | Debit accounts of normal earnings |
| `pmg_brcekkaz1kod … pmg_brcekkaz11kod` | nvarchar |  | Debit accounts of additional earnings |
| `pmg_brcsosyrd1kod … pmg_brcsosyrd32kod` | nvarchar |  | Debit accounts of social benefits |
| `pmg_brcsskisvgdkod` | nvarchar |  | Employer social security expense account |
| `pmg_brcissigisvgkod` | nvarchar |  | Employer unemployment insurance expense account |
| `pmg_ozelalacakkod1 … pmg_ozelalacakkod24` | nvarchar |  | Credit accounts of special deductions * |
| `pmg_iptal` | bit |  | 1 if the record is canceled |
| `pmg_create_user` | smallint |  | Number of the user who created the record |
| `pmg_create_date` | datetime |  | Date and time the record was created |
| `pmg_lastup_user` | smallint |  | Number of the user who last changed the record |
| `pmg_lastup_date` | datetime |  | Date and time of the last change |

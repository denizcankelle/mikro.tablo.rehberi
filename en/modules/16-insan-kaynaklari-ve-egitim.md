# Human Resources and Training

[← Home](../README.md) · [Türkçe](../../moduller/16-insan-kaynaklari-ve-egitim.md) · 58 tables

| Table | Description |
|---|---|
| [`PERSONEL_CALISMA_TANIMLARI`](#personel_calisma_tanimlari) | Employee working arrangements |
| [`PERSONEL_IS_GRUP_TANIMLARI`](#personel_is_grup_tanimlari) | Employee work groups |
| [`PERSONEL_EKKAZANC_TANIMLARI`](#personel_ekkazanc_tanimlari) | Additional earning types |
| [`PERSONEL_SOSYALYARDIM_TANIMLARI`](#personel_sosyalyardim_tanimlari) | Social benefit types |
| [`PERSONEL_SSK_TANIMLARI`](#personel_ssk_tanimlari) | Social security definitions for employees |
| [`PERSONEL_PRIM_DAGITIM_TANIMLARI`](#personel_prim_dagitim_tanimlari) | Bonus distribution definitions |
| [`PERSONEL_ICRA_ODEMELERI`](#personel_icra_odemeleri) | Wage garnishment payments of employees |
| [`PERSONEL_DEVAM_KONTROL_NEDENLERI`](#personel_devam_kontrol_nedenleri) | Reasons used in attendance control |
| [`PERSONEL_BELGE_TANIMLARI`](#personel_belge_tanimlari) | Document types in the employee file |
| [`PERSONEL_BELGE_GRUPLARI`](#personel_belge_gruplari) | Employee document groups |
| [`PERSONEL_BELGE_DETAYLARI`](#personel_belge_detaylari) | Records of employee documents |
| [`PERSONEL_KADRO_TANIMLARI`](#personel_kadro_tanimlari) | Staff position definitions |
| [`PERSONEL_KADRO_LIMITLERI`](#personel_kadro_limitleri) | Headcount limits per position |
| [`PERSONEL_KADRO_TARIHCESI`](#personel_kadro_tarihcesi) | Position history of employees |
| [`PERSONEL_KADRO_EGITIMLERI`](#personel_kadro_egitimleri) | Trainings required for a position |
| [`PERSONEL_KADRO_NITELIKLERI`](#personel_kadro_nitelikleri) | Qualifications required for a position |
| [`PERSONEL_KADRO_PERFORMANSLARI`](#personel_kadro_performanslari) | Performance criteria of a position |
| [`PERSONEL_KADRO_SORUMLULUKLARI`](#personel_kadro_sorumluluklari) | Responsibilities of a position |
| [`PERSONEL_KADRO_YETKILERI`](#personel_kadro_yetkileri) | Authorities of a position |
| [`PERSONEL_NITELIK_TANIMLARI`](#personel_nitelik_tanimlari) | Qualification definitions |
| [`PERSONEL_NITELIKLERI`](#personel_nitelikleri) | Employee qualifications |
| [`PERSONEL_SORUMLULUK_TANIMLARI`](#personel_sorumluluk_tanimlari) | Responsibility definitions |
| [`PERSONEL_YETKI_TANIMLARI`](#personel_yetki_tanimlari) | Authority definitions |
| [`PERSONEL_PERFORMANS_TANIMLARI`](#personel_performans_tanimlari) | Performance criterion definitions |
| [`PERSONEL_PERFORMANSLAR`](#personel_performanslar) | Employee performance results |
| [`PERSONEL_TALEPLERI`](#personel_talepleri) | Staff requests |
| [`PERSONEL_IS_BASVURULARI`](#personel_is_basvurulari) | Job applications |
| [`PERSONEL_BASVURU_PUAN_TANIMLARI`](#personel_basvuru_puan_tanimlari) | Application scoring definitions |
| [`PERSONEL_BASVURU_PUAN_DEGERLENDIRMELERI`](#personel_basvuru_puan_degerlendirmeleri) | Application scores |
| [`IS_ILANLARI`](#is_ilanlari) | Job postings |
| [`IS_ILAN_DETAYLARI`](#is_ilan_detaylari) | Job posting details |
| [`IK_FORMU`](#ik_formu) | Human resources forms |
| [`IK_ISGORUSME`](#ik_isgorusme) | Job interview records |
| [`IK_KRITER_TANIMLARI`](#ik_kriter_tanimlari) | Human resources evaluation criteria |
| [`IK_KRITER_GRUPLARI`](#ik_kriter_gruplari) | Evaluation criterion groups |
| [`MESLEK_TANIMLARI`](#meslek_tanimlari) | Occupations |
| [`OKUL_TANIMLARI`](#okul_tanimlari) | Schools |
| [`OKUL_BOLUM_TANIMLARI`](#okul_bolum_tanimlari) | School departments |
| [`ISKUR_TANIMLARI`](#iskur_tanimlari) | Definitions used in employment agency (ISKUR) notices |
| [`CALISMA_TAKVIMI`](#calisma_takvimi) | Work calendar |
| [`PERSONEL_EGITIM_TANIMLARI`](#personel_egitim_tanimlari) | Employee trainings |
| [`PERSONEL_EGITIM_DETAYLARI`](#personel_egitim_detaylari) | Details of employee trainings |
| [`PERSONEL_EGITIM_TALEPLERI`](#personel_egitim_talepleri) | Training requests |
| [`PERSONEL_EGITIM_SINAVLARI`](#personel_egitim_sinavlari) | Exams linked to trainings |
| [`PERSONEL_EGITIM_YERI_TANIMLARI`](#personel_egitim_yeri_tanimlari) | Training locations |
| [`PERSONEL_EGITMENLERI`](#personel_egitmenleri) | Instructors |
| [`PERSONEL_ALINAN_EGITIMLER`](#personel_alinan_egitimler) | Trainings taken by employees |
| [`PERSONEL_SINAV_TANIMLARI`](#personel_sinav_tanimlari) | Exam definitions |
| [`PERSONEL_SINAV_GRUPLARI`](#personel_sinav_gruplari) | Exam groups |
| [`PERSONEL_SINAV_LISTESI`](#personel_sinav_listesi) | Exam list |
| [`PERSONEL_SINAV_SORULARI`](#personel_sinav_sorulari) | Questions in exams |
| [`PERSONEL_SINAV_SORU_TANIMLARI`](#personel_sinav_soru_tanimlari) | Question definitions |
| [`PERSONEL_GIRILEN_SINAVLAR`](#personel_girilen_sinavlar) | Exams taken by employees |
| [`EGITIM_GRUP_TANIMLARI`](#egitim_grup_tanimlari) | Training groups |
| [`EGITIM_ALT_GRUP_TANIMLARI`](#egitim_alt_grup_tanimlari) | Training subgroups |
| [`EGITIM_GRUP_TIPLERI`](#egitim_grup_tipleri) | Training group types |
| [`EGITIM_KONU_TANIMLARI`](#egitim_konu_tanimlari) | Training topics |
| [`EGITIM_DEVAM_KONTROL`](#egitim_devam_kontrol) | Training attendance records |

## PERSONEL_CALISMA_TANIMLARI

Employee working arrangements

**Primary key:** `PC_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PC_Guid` | uniqueidentifier |  | Key of the record |
| `PC_Kodu` | nvarchar |  | Code |
| `PC_Ismi` | nvarchar |  | Name |
| `PC_Doviz_Cinsi` | tinyint |  | Currency |
| `PC_Gun_Calis_Saat` | float |  | Daily working hours |
| `PC_Ikr_Aylari1` | bit |  | 1 if a bonus is paid in month 1 |
| `PC_Ikr_Aylari2` | bit |  | 1 if a bonus is paid in month 2 |
| `PC_Ikr_Aylari3` | bit |  | 1 if a bonus is paid in month 3 |
| `PC_Ikr_Aylari4` | bit |  | 1 if a bonus is paid in month 4 |
| `PC_Ikr_Aylari5` | bit |  | 1 if a bonus is paid in month 5 |
| `PC_Ikr_Aylari6` | bit |  | 1 if a bonus is paid in month 6 |
| `PC_Ikr_Aylari7` | bit |  | 1 if a bonus is paid in month 7 |
| `PC_Ikr_Aylari8` | bit |  | 1 if a bonus is paid in month 8 |
| `PC_Ikr_Aylari9` | bit |  | 1 if a bonus is paid in month 9 |
| `PC_Ikr_Aylari10` | bit |  | 1 if a bonus is paid in month 10 |
| `PC_Ikr_Aylari11` | bit |  | 1 if a bonus is paid in month 11 |
| `PC_Ikr_Aylari12` | bit |  | 1 if a bonus is paid in month 12 |
| `PC_Yak_Aylari1` | bit |  | 1 if a fuel allowance is paid in month 1 |
| `PC_Yak_Aylari2` | bit |  | 1 if a fuel allowance is paid in month 2 |
| `PC_Yak_Aylari3` | bit |  | 1 if a fuel allowance is paid in month 3 |
| `PC_Yak_Aylari4` | bit |  | 1 if a fuel allowance is paid in month 4 |
| `PC_Yak_Aylari5` | bit |  | 1 if a fuel allowance is paid in month 5 |
| `PC_Yak_Aylari6` | bit |  | 1 if a fuel allowance is paid in month 6 |
| `PC_Yak_Aylari7` | bit |  | 1 if a fuel allowance is paid in month 7 |
| `PC_Yak_Aylari8` | bit |  | 1 if a fuel allowance is paid in month 8 |
| `PC_Yak_Aylari9` | bit |  | 1 if a fuel allowance is paid in month 9 |
| `PC_Yak_Aylari10` | bit |  | 1 if a fuel allowance is paid in month 10 |
| `PC_Yak_Aylari11` | bit |  | 1 if a fuel allowance is paid in month 11 |
| `PC_Yak_Aylari12` | bit |  | 1 if a fuel allowance is paid in month 12 |
| `PC_Bay_Aylari1` | bit |  | 1 if a holiday allowance is paid in month 1 |
| `PC_Bay_Aylari2` | bit |  | 1 if a holiday allowance is paid in month 2 |
| `PC_Bay_Aylari3` | bit |  | 1 if a holiday allowance is paid in month 3 |
| `PC_Bay_Aylari4` | bit |  | 1 if a holiday allowance is paid in month 4 |
| `PC_Bay_Aylari5` | bit |  | 1 if a holiday allowance is paid in month 5 |
| `PC_Bay_Aylari6` | bit |  | 1 if a holiday allowance is paid in month 6 |
| `PC_Bay_Aylari7` | bit |  | 1 if a holiday allowance is paid in month 7 |
| `PC_Bay_Aylari8` | bit |  | 1 if a holiday allowance is paid in month 8 |
| `PC_Bay_Aylari9` | bit |  | 1 if a holiday allowance is paid in month 9 |
| `PC_Bay_Aylari10` | bit |  | 1 if a holiday allowance is paid in month 10 |
| `PC_Bay_Aylari11` | bit |  | 1 if a holiday allowance is paid in month 11 |
| `PC_Bay_Aylari12` | bit |  | 1 if a holiday allowance is paid in month 12 |
| `PC_Ikr_Yuzde` | float |  | Bonus percentage |
| `PC_Ikr_hesap_sekli` | bit |  | Bonus calculation method |
| `PC_Av_Maas_Oran` | float |  | Advance as a rate of the salary |
| `PC_Av_Hesap_Sekli` | tinyint |  | Advance calculation method |
| `PC_Vardiya_Takvim` | nvarchar |  | Shift calendar |
| `PC_Ong_Yillik_Izin_Gunu` | smallint |  | Expected days of annual leave |
| `PC_Ong_Ucretli_Izin_Gunu` | smallint |  | Expected days of paid leave |
| `PC_Ong_Hastalik_Izin_Gunu` | smallint |  | Expected days of sick leave |
| `PC_Ong_Ucretsiz_Izin_Gunu` | smallint |  | Expected days of unpaid leave |
| `PC_Ong_Evlilik_Izin_Gunu` | smallint |  | Expected days of marriage leave |
| `PC_Ong_Dogum_Izin_Gunu` | smallint |  | Expected days of maternity leave |
| `PC_Ong_Babalik_Izin_Gunu` | smallint |  | Expected days of paternity leave |
| `PC_Ong_Olum_Izin_Gunu` | smallint |  | Expected days of bereavement leave |
| `PC_YarimIsGunu_Calisma_Saati` | float |  | Half work day working time |
| `PC_IzinHesaplamaSekli` | tinyint |  | Leave calculation method |
| `PC_HastalikHesaplamaSekli` | tinyint |  | Sickness calculation method |
| `PC_damga_vergisi_orani` | float |  | Stamp tax rate |

## PERSONEL_IS_GRUP_TANIMLARI

Employee work groups

**Primary key:** `ig_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ig_Guid` | uniqueidentifier |  | Key of the record |
| `ig_kod` | nvarchar |  | Code |
| `ig_adi` | nvarchar |  | Name |

## PERSONEL_EKKAZANC_TANIMLARI

Additional earning types

**Primary key:** `PEK_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PEK_Guid` | uniqueidentifier |  | Key of the record |
| `PEK_Kodu` | nvarchar |  | Code |
| `PEK_SiraNo` | smallint |  | Sequence number |
| `PEK_Carpan` | float |  | Multiplier |
| `PEK_Sabit` | float |  | Fixed amount |
| `PEK_Ssk` | tinyint |  | Whether subject to social security premium |
| `PEK_Gv` | tinyint |  | Whether subject to income tax |
| `PEK_Gv_Muaf` | float |  | Amount exempt from income tax |
| `PEK_Ssk_Muaf` | float |  | Amount exempt from social security premium |
| `PEK_SabitUcret` | float |  | Fixed wage |
| `PEK_Dv` | tinyint |  | Whether subject to stamp tax |
| `PEK_Dv_Muaf` | float |  | Amount exempt from stamp tax |

## PERSONEL_SOSYALYARDIM_TANIMLARI

Social benefit types

**Primary key:** `PSY_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PSY_Guid` | uniqueidentifier |  | Key of the record |
| `PSY_Kodu` | nvarchar |  | Code |
| `PSY_SiraNo` | smallint |  | Sequence number |
| `PSY_Tutar1` | float |  | Amount 1 |
| `PSY_Tutar2` | float |  | Amount 2 |
| `PSY_Tutar3` | float |  | Amount 3 |
| `PSY_Tutar4` | float |  | Amount 4 |
| `PSY_Tutar5` | float |  | Amount 5 |
| `PSY_Tutar6` | float |  | Amount 6 |
| `PSY_Tutar7` | float |  | Amount 7 |
| `PSY_Tutar8` | float |  | Amount 8 |
| `PSY_Tahno` | tinyint |  | Accrual number |
| `PSY_GunAy` | nvarchar |  | Whether it is daily or monthly |
| `PSY_BrutNet` | tinyint |  | Whether it is gross or net |
| `PSY_Ssk` | tinyint |  | Whether subject to social security premium |
| `PSY_Gv` | tinyint |  | Whether subject to income tax |
| `PSY_Dv` | tinyint |  | Whether subject to stamp tax |
| `PSY_Gv_Muaf` | float |  | Amount exempt from income tax |
| `PSY_Ssk_Muaf` | float |  | Amount exempt from social security premium |
| `PSY_Dv_Muaf` | float |  | Amount exempt from stamp tax |

## PERSONEL_SSK_TANIMLARI

Social security definitions for employees

**Primary key:** `ssk_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ssk_Guid` | uniqueidentifier |  | Key of the record |
| `ssk_Sira_No` | int |  | Sequence number |
| `ssk_ismi` | nvarchar |  | Name |
| `ssk_TehlikeDerecesi` | tinyint |  | Hazard class |
| `ssk_KazaYuzdesi` | float |  | Accident percentage |
| `ssk_subekodu` | nvarchar |  | Branch code |
| `ssk_BolCalDosNo` | nvarchar |  | Regional labour office file number |
| `ssk_cadde` | nvarchar |  | Street (cadde) |
| `ssk_mahalle` | nvarchar |  | Neighborhood |
| `ssk_sokak` | nvarchar |  | Side street (sokak) |
| `ssk_Adr_Semt` | nvarchar |  | Quarter |
| `ssk_Apt_No` | nvarchar |  | Building number |
| `ssk_Daire_No` | nvarchar |  | Door number |
| `ssk_posta_kodu` | nvarchar |  | Postal code |
| `ssk_ilce` | nvarchar |  | District |
| `ssk_il` | nvarchar |  | Province |
| `ssk_ulke` | nvarchar |  | Country |
| `ssk_adres_kodu` | nvarchar |  | Address code |
| `ssk_maasbankakodu` | nvarchar |  | Salary bank code |
| `ssk_sskno_Mahiyet` | nvarchar |  | Nature code of the social security number |
| `ssk_sskno_Iskolu` | nvarchar |  | Line of business code of the social security number |
| `ssk_sskno_SubeKodu` | nvarchar |  | Branch code of the social security number |
| `ssk_sskno_SiraNo` | nvarchar |  | Sequence number of the social security number |
| `ssk_sskno_IlKodu` | nvarchar |  | Province code of the social security number |
| `ssk_sskno_Ilce` | nvarchar |  | District code of the social security number |
| `ssk_sskno_Kontrol_No` | nvarchar |  | Check number of the social security number |
| `ssk_AraciKodu` | nvarchar |  | Intermediary code |
| `ssk_N_SSK_Yuzde` | float |  | Social security percentage for normal employees |
| `ssk_E_SSK_Yuzde` | float |  | Social security percentage for retired employees |
| `ssk_C_SSK_Yuzde` | float |  | Social security percentage for apprentices |
| `ssk_Y_SSK_Yuzde` | float |  | Social security percentage for foreign employees * |
| `ssk_Ana_Sig` | float |  | Maternity insurance |
| `ssk_N_Hast_Sig` | float |  | Sickness insurance for normal employees |
| `ssk_SGDP_Orani` | float |  | Social security support premium rate |
| `ssk_Calisma_Kodu` | nvarchar |  | Work code |
| `ssk_FirmaUnvani` | nvarchar |  | Company title |
| `ssk_FirmaUnvani2` | nvarchar |  | Continuation of the company title |
| `ssk_ebildirge_username` | nvarchar |  | e-Bildirge user name |
| `ssk_ebildirge_isyerikod` | nvarchar |  | e-Bildirge workplace code |
| `ssk_ebildirge_password` | nvarchar |  | e-Bildirge password; must not be used in reports |
| `ssk_ebildirge_isyerisifre` | nvarchar |  | e-Bildirge workplace password; must not be used in reports |
| `ssk_genel_saglik_sigortasi` | float |  | General health insurance |
| `ssk_Pasif_fl` | bit |  | 1 if inactive |
| `ssk_AcilisTarihi` | datetime |  | Opening date |
| `ssk_KapanisTarihi` | datetime |  | Closing date |
| `ssk_Ticaret_Sicil_No` | nvarchar |  | Trade registry number |
| `ssk_Nace_Kodu` | nvarchar |  | NACE activity code |
| `ssk_FirmaNo` | int |  | Company number |
| `ssk_SubeNo` | int |  | Branch number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ssk_maasbankakodu` | [`BANKALAR`](07-kasa-ve-banka.md#bankalar) | ban_kod = ssk_maasbankakodu |
| `ssk_FirmaNo` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = ssk_FirmaNo |

## PERSONEL_PRIM_DAGITIM_TANIMLARI

Bonus distribution definitions

**Primary key:** `prprm_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `prprm_Guid` | uniqueidentifier |  | Key of the record |
| `prprm_per_kod` | nvarchar |  | Employee code |
| `prprm_dgt_yuzde1` | float |  | Percentage of share 1 |
| `prprm_dgt_yuzde2` | float |  | Percentage of share 2 |
| `prprm_dgt_yuzde3` | float |  | Percentage of share 3 |
| `prprm_dgt_yuzde4` | float |  | Percentage of share 4 |
| `prprm_dgt_yuzde5` | float |  | Percentage of share 5 |
| `prprm_dgt_tip1` | tinyint |  | Type of share 1 |
| `prprm_dgt_tip2` | tinyint |  | Type of share 2 |
| `prprm_dgt_tip3` | tinyint |  | Type of share 3 |
| `prprm_dgt_tip4` | tinyint |  | Type of share 4 |
| `prprm_dgt_tip5` | tinyint |  | Type of share 5 |
| `prprm_dgt_per_kod1` | nvarchar |  | Employee receiving share 1 |
| `prprm_dgt_per_kod2` | nvarchar |  | Employee receiving share 2 |
| `prprm_dgt_per_kod3` | nvarchar |  | Employee receiving share 3 |
| `prprm_dgt_per_kod4` | nvarchar |  | Employee receiving share 4 |
| `prprm_dgt_per_kod5` | nvarchar |  | Employee receiving share 5 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `prprm_per_kod` | [`PERSONELLER`](13-personel.md#personeller) | per_kod = prprm_per_kod |

## PERSONEL_ICRA_ODEMELERI

Wage garnishment payments of employees

**Primary key:** `pio_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pio_Guid` | uniqueidentifier |  | Key of the record |
| `pio_perkodu` | nvarchar |  | Employee code |
| `pio_icrasira` | int |  | Enforcement sequence |
| `pio_taksitno` | int |  | Installment number |
| `pio_maliyil` | int |  | Fiscal year |
| `pio_tah_ay` | smallint |  | Month |
| `pio_tahno` | smallint |  | Accrual number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `pio_perkodu` | [`PERSONELLER`](13-personel.md#personeller) | per_kod = pio_perkodu |

## PERSONEL_DEVAM_KONTROL_NEDENLERI

Reasons used in attendance control

**Primary key:** `pdn_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pdn_Guid` | uniqueidentifier |  | Key of the record |
| `pdn_neden_kodu` | nvarchar |  | Reason code |
| `pdn_aciklama` | nvarchar |  | Description |

## PERSONEL_BELGE_TANIMLARI

Document types in the employee file

**Primary key:** `bel_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `bel_Guid` | uniqueidentifier |  | Key of the record |
| `bel_kod` | nvarchar |  | Code |
| `bel_isim` | nvarchar |  | Name |

## PERSONEL_BELGE_GRUPLARI

Employee document groups

**Primary key:** `bgr_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `bgr_Guid` | uniqueidentifier |  | Key of the record |
| `bgr_firmano` | int |  | Company number |
| `bgr_subeno` | int |  | Branch number |
| `bgr_kod` | nvarchar |  | Code |
| `bgr_isim` | nvarchar |  | Name |
| `bgr_belge_kod` | nvarchar |  | Document code |
| `bgr_zorunlu_fl` | bit |  | 1 if mandatory |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `bgr_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = bgr_firmano |
| `bgr_belge_kod` | [`PERSONEL_BELGE_TANIMLARI`](#personel_belge_tanimlari) | bel_kod = bgr_belge_kod |

## PERSONEL_BELGE_DETAYLARI

Records of employee documents

**Primary key:** `bdt_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `bdt_Guid` | uniqueidentifier |  | Key of the record |
| `bdt_pers_kod` | nvarchar |  | Employee code |
| `bdt_belge_kod` | nvarchar |  | Document code |
| `bdt_belge_no` | nvarchar |  | Document number |
| `bdt_belge_yeri` | nvarchar |  | Document place |
| `bdt_ulke_kodu` | nvarchar |  | Country code |
| `bdt_belge_baslangic` | datetime |  | Start date of the document |
| `bdt_belge_bitis` | datetime |  | End date of the document |
| `bdt_pozisyon` | tinyint |  | Position |
| `bdt_sorumlu` | nvarchar |  | Responsible person |
| `bdt_pozisyon_degisim_tarihi` | datetime |  | Position change date |
| `bdt_pozisyon_aciklama` | nvarchar |  | Position description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `bdt_pers_kod` | [`PERSONELLER`](13-personel.md#personeller) | per_kod = bdt_pers_kod |
| `bdt_belge_kod` | [`PERSONEL_BELGE_TANIMLARI`](#personel_belge_tanimlari) | bel_kod = bdt_belge_kod |
| `bdt_ulke_kodu` | [`ULKELER`](15-diger-tablolar.md#ulkeler) | ulke_ulkekodu = bdt_ulke_kodu |

## PERSONEL_KADRO_TANIMLARI

Staff position definitions

**Primary key:** `kdr_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `kdr_Guid` | uniqueidentifier |  | Key of the record |
| `kdr_kod` | nvarchar |  | Code |
| `kdr_aciklama` | nvarchar |  | Description |
| `kdr_rutbe` | nvarchar |  | Rank |
| `kdr_kadrosayisi` | int |  | Staff position count |
| `kdr_bagli_idari_amir` | nvarchar |  | Linked administrative manager |
| `kdr_bagli_teknik_amir` | nvarchar |  | Linked technical manager |
| `kdr_minimum_egitim` | tinyint |  | Minimum education level |
| `kdr_hedef_kadro1` | nvarchar |  | Target position 1 |
| `kdr_hedef_kadro2` | nvarchar |  | Target position 2 |
| `kdr_hedef_kadro3` | nvarchar |  | Target position 3 |
| `kdr_gorev_tanimi` | nvarchar |  | Duty definition |
| `kdr_sorumluluk_tanimi` | nvarchar |  | Responsibility definition |
| `kdr_semada_gosterme` | bit |  | 1 if hidden in the chart |
| `kdr_min_ucret` | float |  | Minimum wage |
| `kdr_max_ucret` | float |  | Maximum wage |
| `kdr_ucret_dcinsi` | tinyint |  | Currency of the wage |
| `kdr_unvan_kodu` | nvarchar |  | Title code |
| `kdr_gorev_kodu` | nvarchar |  | Job code |
| `kdr_raporlama_yap_kadro_kodu` | nvarchar |  | Code of the position reported to |
| `kdr_vekalet_kadro_kodu` | nvarchar |  | Code of the deputy position |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `kdr_unvan_kodu` | [`PERSONEL_UNVAN_TANIMLARI`](15-diger-tablolar.md#personel_unvan_tanimlari) | un_kod = kdr_unvan_kodu |
| `kdr_gorev_kodu` | [`PERSONEL_GOREV_TANIMLARI`](15-diger-tablolar.md#personel_gorev_tanimlari) | pgk_gorev_kodu = kdr_gorev_kodu |

## PERSONEL_KADRO_LIMITLERI

Headcount limits per position

**Primary key:** `pkl_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pkl_Guid` | uniqueidentifier |  | Key of the record |
| `pkl_tipi` | tinyint |  | Type |
| `pkl_kadro_kodu` | nvarchar |  | Staff position code |
| `pkl_kadro_no` | int |  | Staff position number |
| `pkl_cinsi` | tinyint |  | Type |
| `pkl_kodu` | nvarchar |  | Code |
| `pkl_periyod` | tinyint |  | Period |
| `pkl_limit` | float |  | Limit |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `pkl_kadro_kodu` | [`PERSONEL_KADRO_TANIMLARI`](#personel_kadro_tanimlari) | kdr_kod = pkl_kadro_kodu |

## PERSONEL_KADRO_TARIHCESI

Position history of employees

**Primary key:** `kt_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `kt_Guid` | uniqueidentifier |  | Key of the record |
| `kt_kadrokodu` | nvarchar |  | Staff position code |
| `kt_sirano` | int |  | Sequence number |
| `kt_personelkodu` | nvarchar |  | Employee code |
| `kt_atamatarihi` | datetime |  | Assignment date |
| `kt_ayrilmatarihi` | datetime |  | Leaving date |
| `kt_ayrilmasebebi` | nvarchar |  | Leaving reason |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `kt_kadrokodu` | [`PERSONEL_KADRO_TANIMLARI`](#personel_kadro_tanimlari) | kdr_kod = kt_kadrokodu |
| `kt_personelkodu` | [`PERSONELLER`](13-personel.md#personeller) | per_kod = kt_personelkodu |

## PERSONEL_KADRO_EGITIMLERI

Trainings required for a position

**Primary key:** `ke_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ke_Guid` | uniqueidentifier |  | Key of the record |
| `ke_kadrokod` | nvarchar |  | Staff position code |
| `ke_kadrosirano` | int |  | Staff position sequence number |
| `ke_satirno` | int |  | Line number |
| `ke_tipi` | tinyint |  | Type |
| `ke_egitimkod` | nvarchar |  | Training code |
| `ke_gecerliliktarihi` | datetime |  | Expiry date of validity |
| `ke_tamamlama_suresi` | int |  | Completion duration |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ke_kadrokod` | [`PERSONEL_KADRO_TANIMLARI`](#personel_kadro_tanimlari) | kdr_kod = ke_kadrokod |
| `ke_egitimkod` | [`PERSONEL_EGITIM_TANIMLARI`](#personel_egitim_tanimlari) | egt_kodu = ke_egitimkod |

## PERSONEL_KADRO_NITELIKLERI

Qualifications required for a position

**Primary key:** `kn_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `kn_Guid` | uniqueidentifier |  | Key of the record |
| `kn_kadrokod` | nvarchar |  | Staff position code |
| `kn_kadrosirano` | int |  | Staff position sequence number |
| `kn_satirno` | int |  | Line number |
| `kn_nitelikkod` | nvarchar |  | Skill code |
| `kn_gecerliliktarihi` | datetime |  | Expiry date of validity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `kn_kadrokod` | [`PERSONEL_KADRO_TANIMLARI`](#personel_kadro_tanimlari) | kdr_kod = kn_kadrokod |
| `kn_nitelikkod` | [`PERSONEL_NITELIK_TANIMLARI`](#personel_nitelik_tanimlari) | nt_kod = kn_nitelikkod |

## PERSONEL_KADRO_PERFORMANSLARI

Performance criteria of a position

**Primary key:** `kp_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `kp_Guid` | uniqueidentifier |  | Key of the record |
| `kp_kadrokod` | nvarchar |  | Staff position code |
| `kp_kadrosirano` | int |  | Staff position sequence number |
| `kp_satirno` | int |  | Line number |
| `kp_performanstipi` | tinyint |  | Performance type |
| `kp_performanskod` | nvarchar |  | Performance code |
| `kp_gecerliliktarihi` | datetime |  | Expiry date of validity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `kp_kadrokod` | [`PERSONEL_KADRO_TANIMLARI`](#personel_kadro_tanimlari) | kdr_kod = kp_kadrokod |
| `kp_performanskod` | [`PERSONEL_PERFORMANS_TANIMLARI`](#personel_performans_tanimlari) | prf_kodu = kp_performanskod |

## PERSONEL_KADRO_SORUMLULUKLARI

Responsibilities of a position

**Primary key:** `ks_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ks_Guid` | uniqueidentifier |  | Key of the record |
| `ks_kadrokod` | nvarchar |  | Staff position code |
| `ks_kadrosirano` | int |  | Staff position sequence number |
| `ks_satirno` | int |  | Line number |
| `ks_sorumlulukkod` | nvarchar |  | Responsibility code |
| `ks_gecerliliktarihi` | datetime |  | Expiry date of validity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ks_kadrokod` | [`PERSONEL_KADRO_TANIMLARI`](#personel_kadro_tanimlari) | kdr_kod = ks_kadrokod |
| `ks_sorumlulukkod` | [`PERSONEL_SORUMLULUK_TANIMLARI`](#personel_sorumluluk_tanimlari) | sr_kod = ks_sorumlulukkod |

## PERSONEL_KADRO_YETKILERI

Authorities of a position

**Primary key:** `ky_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ky_Guid` | uniqueidentifier |  | Key of the record |
| `ky_kadrokod` | nvarchar |  | Staff position code |
| `ky_kadrosirano` | int |  | Staff position sequence number |
| `ky_satirno` | int |  | Line number |
| `ky_yetkikod` | nvarchar |  | Authority code |
| `ky_gecerliliktarihi` | datetime |  | Expiry date of validity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ky_kadrokod` | [`PERSONEL_KADRO_TANIMLARI`](#personel_kadro_tanimlari) | kdr_kod = ky_kadrokod |
| `ky_yetkikod` | [`PERSONEL_YETKI_TANIMLARI`](#personel_yetki_tanimlari) | yt_kod = ky_yetkikod |

## PERSONEL_NITELIK_TANIMLARI

Qualification definitions

**Primary key:** `nt_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `nt_Guid` | uniqueidentifier |  | Key of the record |
| `nt_kod` | nvarchar |  | Code |
| `nt_aciklama` | nvarchar |  | Description |
| `nt_tipi` | tinyint |  | Type |
| `nt_aktif` | tinyint |  | Active |
| `nt_maxpuan` | float |  | Maximum points |
| `nt_toplamdakipayi` | float |  | Share in the total score |
| `nt_sozelpuanlar` | nvarchar |  | Verbal rating options |

## PERSONEL_NITELIKLERI

Employee qualifications

**Primary key:** `pn_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pn_Guid` | uniqueidentifier |  | Key of the record |
| `pn_perskod` | nvarchar |  | Employee code |
| `pn_satirno` | int |  | Line number |
| `pn_nitelikkod` | nvarchar |  | Skill code |
| `pn_puan` | float |  | Points |
| `pn_sozelpuan` | tinyint |  | Verbal points |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `pn_perskod` | [`PERSONELLER`](13-personel.md#personeller) | per_kod = pn_perskod |
| `pn_nitelikkod` | [`PERSONEL_NITELIK_TANIMLARI`](#personel_nitelik_tanimlari) | nt_kod = pn_nitelikkod |

## PERSONEL_SORUMLULUK_TANIMLARI

Responsibility definitions

**Primary key:** `sr_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sr_Guid` | uniqueidentifier |  | Key of the record |
| `sr_kod` | nvarchar |  | Code |
| `sr_aciklama` | nvarchar |  | Description |

## PERSONEL_YETKI_TANIMLARI

Authority definitions

**Primary key:** `yt_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `yt_Guid` | uniqueidentifier |  | Key of the record |
| `yt_kod` | nvarchar |  | Code |
| `yt_aciklama` | nvarchar |  | Description |

## PERSONEL_PERFORMANS_TANIMLARI

Performance criterion definitions

**Primary key:** `prf_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `prf_Guid` | uniqueidentifier |  | Key of the record |
| `prf_kodu` | nvarchar |  | Code |
| `prf_adi` | nvarchar |  | Name |
| `prf_tip` | tinyint |  | Type |
| `prf_sekil` | tinyint |  | Form |
| `prf_birim` | tinyint |  | Unit |
| `prf_maxmiktar` | float |  | Maximum quantity |
| `prf_degerlendir_fl` | bit |  | 1 if it is evaluated |

## PERSONEL_PERFORMANSLAR

Employee performance results

**Primary key:** `aprf_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `aprf_Guid` | uniqueidentifier |  | Key of the record |
| `aprf_firmano` | int |  | Company number |
| `aprf_subeno` | int |  | Branch number |
| `aprf_tarih` | datetime |  | Date |
| `aprf_tip` | tinyint |  | Type |
| `aprf_evrakno_seri` | nvarchar |  | Document series |
| `aprf_evrakno_sira` | int |  | Document sequence number |
| `aprf_satirno` | int |  | Line number |
| `aprf_belgeno` | nvarchar |  | Document number |
| `aprf_belge_tarih` | datetime |  | Document date |
| `aprf_veren_pers` | nvarchar |  | Employee who made the evaluation |
| `aprf_per_kodu` | nvarchar |  | Employee code |
| `aprf_perform_kodu` | nvarchar |  | Performance code |
| `aprf_aciklama` | nvarchar |  | Description |
| `aprf_miktar` | float |  | Quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `aprf_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = aprf_firmano |
| `aprf_veren_pers` | [`PERSONELLER`](13-personel.md#personeller) | per_kod = aprf_veren_pers |
| `aprf_per_kodu` | [`PERSONELLER`](13-personel.md#personeller) | per_kod = aprf_per_kodu |
| `aprf_perform_kodu` | [`PERSONEL_PERFORMANS_TANIMLARI`](#personel_performans_tanimlari) | prf_kodu = aprf_perform_kodu |

## PERSONEL_TALEPLERI

Staff requests

**Primary key:** `tlp_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `tlp_Guid` | uniqueidentifier |  | Key of the record |
| `tlp_kodu` | nvarchar |  | Code |
| `tlp_adi` | nvarchar |  | Name |
| `tlp_tarih` | datetime |  | Date |
| `tlp_bitistarih` | datetime |  | End date |
| `tlp_grv_kodu` | nvarchar |  | Job code |
| `tlp_dpt_kodu` | nvarchar |  | Department code |
| `tlp_eden_per_kodu` | nvarchar |  | Code of the requesting employee |
| `tlp_adet` | smallint |  | Quantity |
| `tlp_durum` | tinyint |  | Status |
| `tlp_aciklama1` | nvarchar |  | Description 1 |
| `tlp_aciklama2` | nvarchar |  | Description 2 |
| `tlp_aciklama3` | nvarchar |  | Description 3 |
| `tlp_aciklama4` | nvarchar |  | Description 4 |
| `tlp_aciklama5` | nvarchar |  | Description 5 |
| `tlp_kadro_kodu` | nvarchar |  | Staff position code |
| `tlp_nedeni` | tinyint |  | Reason |
| `tlp_cinsiyet` | tinyint |  | Gender |
| `tlp_medeni_hal` | tinyint |  | Marital status |
| `tlp_minyas` | int |  | Minimum age |
| `tlp_maxyas` | int |  | Maximum age |
| `tlp_askerlik` | tinyint |  | Military service |
| `tlp_ehliyet` | tinyint |  | Driving licence |
| `tlp_tecrube` | int |  | Experience |
| `tlp_dil_tipi` | tinyint |  | Foreign language |
| `tlp_dil_seviye` | tinyint |  | Language level |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `tlp_grv_kodu` | [`PERSONEL_GOREV_TANIMLARI`](15-diger-tablolar.md#personel_gorev_tanimlari) | pgk_gorev_kodu = tlp_grv_kodu |
| `tlp_dpt_kodu` | [`DEPARTMANLAR`](13-personel.md#departmanlar) | pdp_kodu = tlp_dpt_kodu |
| `tlp_eden_per_kodu` | [`PERSONELLER`](13-personel.md#personeller) | per_kod = tlp_eden_per_kodu |
| `tlp_kadro_kodu` | [`PERSONEL_KADRO_TANIMLARI`](#personel_kadro_tanimlari) | kdr_kod = tlp_kadro_kodu |

## PERSONEL_IS_BASVURULARI

Job applications

**Primary key:** `bas_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `bas_Guid` | uniqueidentifier |  | Key of the record |
| `bas_kodu` | nvarchar |  | Code |
| `bas_adi` | nvarchar |  | Name |
| `bas_soyadi` | nvarchar |  | Last name |
| `bas_tarih` | datetime |  | Date |
| `bas_cinsiyet` | tinyint |  | Gender |
| `bas_medeni_hal` | tinyint |  | Marital status |
| `bas_dogum_tarih` | datetime |  | Date of birth |
| `bas_dogum_yer` | nvarchar |  | Place of birth |
| `bas_tahsil_tipi` | tinyint |  | Education type |
| `bas_askerlik` | tinyint |  | Military service |
| `bas_tecil` | tinyint |  | Deferment |
| `bas_ehliyet` | tinyint |  | Driving licence |
| `bas_hobi` | nvarchar |  | Hobbies |
| `bas_ekbilgi` | nvarchar |  | Additional information |
| `bas_ulas_mail` | nvarchar |  | E-mail address |
| `bas_okul1_kodu` | nvarchar |  | Code of school 1 |
| `bas_okul2_kodu` | nvarchar |  | Code of school 2 |
| `bas_okul3_kodu` | nvarchar |  | Code of school 3 |
| `bas_okul4_kodu` | nvarchar |  | Code of school 4 |
| `bas_okul5_kodu` | nvarchar |  | Code of school 5 |
| `bas_okul6_kodu` | nvarchar |  | Code of school 6 |
| `bas_okul1_adi` | nvarchar |  | Name of school 1 |
| `bas_okul2_adi` | nvarchar |  | Name of school 2 |
| `bas_okul3_adi` | nvarchar |  | Name of school 3 |
| `bas_okul4_adi` | nvarchar |  | Name of school 4 |
| `bas_okul5_adi` | nvarchar |  | Name of school 5 |
| `bas_okul6_adi` | nvarchar |  | Name of school 6 |
| `bas_okul1_mezyil` | smallint |  | Graduation year of school 1 |
| `bas_okul2_mezyil` | smallint |  | Graduation year of school 2 |
| `bas_okul3_mezyil` | smallint |  | Graduation year of school 3 |
| `bas_okul4_mezyil` | smallint |  | Graduation year of school 4 |
| `bas_okul5_mezyil` | smallint |  | Graduation year of school 5 |
| `bas_okul6_mezyil` | smallint |  | Graduation year of school 6 |
| `bas_dil1_tipi` | tinyint |  | Language 1 |
| `bas_dil2_tipi` | tinyint |  | Language 2 |
| `bas_dil3_tipi` | tinyint |  | Language 3 |
| `bas_dil4_tipi` | tinyint |  | Language 4 |
| `bas_dil5_tipi` | tinyint |  | Language 5 |
| `bas_dil1_seviye` | tinyint |  | Level of language 1 |
| `bas_dil2_seviye` | tinyint |  | Level of language 2 |
| `bas_dil3_seviye` | tinyint |  | Level of language 3 |
| `bas_dil4_seviye` | tinyint |  | Level of language 4 |
| `bas_dil5_seviye` | tinyint |  | Level of language 5 |
| `bas_kurs1_konusu` | nvarchar |  | Subject of course 1 |
| `bas_kurs2_konusu` | nvarchar |  | Subject of course 2 |
| `bas_kurs3_konusu` | nvarchar |  | Subject of course 3 |
| `bas_kurs4_konusu` | nvarchar |  | Subject of course 4 |
| `bas_kurs5_konusu` | nvarchar |  | Subject of course 5 |
| `bas_kurs1_kurumu` | nvarchar |  | Institution of course 1 |
| `bas_kurs2_kurumu` | nvarchar |  | Institution of course 2 |
| `bas_kurs3_kurumu` | nvarchar |  | Institution of course 3 |
| `bas_kurs4_kurumu` | nvarchar |  | Institution of course 4 |
| `bas_kurs5_kurumu` | nvarchar |  | Institution of course 5 |
| `bas_sirk1_adi` | nvarchar |  | Name of former employer 1 |
| `bas_sirk2_adi` | nvarchar |  | Name of former employer 2 |
| `bas_sirk3_adi` | nvarchar |  | Name of former employer 3 |
| `bas_sirk4_adi` | nvarchar |  | Name of former employer 4 |
| `bas_sirk5_adi` | nvarchar |  | Name of former employer 5 |
| `bas_sirk1_girisyil` | datetime |  | Hire date of former employer 1 |
| `bas_sirk2_girisyil` | datetime |  | Hire date of former employer 2 |
| `bas_sirk3_girisyil` | datetime |  | Hire date of former employer 3 |
| `bas_sirk4_girisyil` | datetime |  | Hire date of former employer 4 |
| `bas_sirk5_girisyil` | datetime |  | Hire date of former employer 5 |
| `bas_sirk1_cikisyil` | datetime |  | Leaving date of former employer 1 |
| `bas_sirk2_cikisyil` | datetime |  | Leaving date of former employer 2 |
| `bas_sirk3_cikisyil` | datetime |  | Leaving date of former employer 3 |
| `bas_sirk4_cikisyil` | datetime |  | Leaving date of former employer 4 |
| `bas_sirk5_cikisyil` | datetime |  | Leaving date of former employer 5 |
| `bas_sirk1_ucret` | float |  | Wage at former employer 1 |
| `bas_sirk2_ucret` | float |  | Wage at former employer 2 |
| `bas_sirk3_ucret` | float |  | Wage at former employer 3 |
| `bas_sirk4_ucret` | float |  | Wage at former employer 4 |
| `bas_sirk5_ucret` | float |  | Wage at former employer 5 |
| `bas_refr1_adi` | nvarchar |  | Name of reference 1 |
| `bas_refr2_adi` | nvarchar |  | Name of reference 2 |
| `bas_refr3_adi` | nvarchar |  | Name of reference 3 |
| `bas_refr4_adi` | nvarchar |  | Name of reference 4 |
| `bas_refr5_adi` | nvarchar |  | Name of reference 5 |
| `bas_refr6_adi` | nvarchar |  | Name of reference 6 |
| `bas_refr7_adi` | nvarchar |  | Name of reference 7 |
| `bas_refr8_adi` | nvarchar |  | Name of reference 8 |
| `bas_refr9_adi` | nvarchar |  | Name of reference 9 |
| `bas_refr10_adi` | nvarchar |  | Name of reference 10 |
| `bas_refr1_iletisim` | nvarchar |  | Contact details of reference 1 |
| `bas_refr2_iletisim` | nvarchar |  | Contact details of reference 2 |
| `bas_refr3_iletisim` | nvarchar |  | Contact details of reference 3 |
| `bas_refr4_iletisim` | nvarchar |  | Contact details of reference 4 |
| `bas_refr5_iletisim` | nvarchar |  | Contact details of reference 5 |
| `bas_refr6_iletisim` | nvarchar |  | Contact details of reference 6 |
| `bas_refr7_iletisim` | nvarchar |  | Contact details of reference 7 |
| `bas_refr8_iletisim` | nvarchar |  | Contact details of reference 8 |
| `bas_refr9_iletisim` | nvarchar |  | Contact details of reference 9 |
| `bas_refr10_iletisim` | nvarchar |  | Contact details of reference 10 |
| `bas_bvis1_depkodu` | nvarchar |  | Department of the applied job 1 |
| `bas_bvis2_depkodu` | nvarchar |  | Department of the applied job 2 |
| `bas_bvis3_depkodu` | nvarchar |  | Department of the applied job 3 |
| `bas_bvis4_depkodu` | nvarchar |  | Department of the applied job 4 |
| `bas_bvis1_gorkodu` | nvarchar |  | Duty of the applied job 1 |
| `bas_bvis2_gorkodu` | nvarchar |  | Duty of the applied job 2 |
| `bas_bvis3_gorkodu` | nvarchar |  | Duty of the applied job 3 |
| `bas_bvis4_gorkodu` | nvarchar |  | Duty of the applied job 4 |
| `bas_bvis1_kadrokodu` | nvarchar |  | Staff position of the applied job 1 |
| `bas_bvis2_kadrokodu` | nvarchar |  | Staff position of the applied job 2 |
| `bas_bvis3_kadrokodu` | nvarchar |  | Staff position of the applied job 3 |
| `bas_bvis4_kadrokodu` | nvarchar |  | Staff position of the applied job 4 |
| `bas_ucret_talep` | float |  | Requested wage |
| `bas_ucret_talep_doviz` | tinyint |  | Currency of the requested wage |
| `bas_ucret_oneri` | float |  | Offered wage |
| `bas_ucret_oneri_doviz` | tinyint |  | Currency of the offered wage |
| `bas_durum` | tinyint |  | Status |
| `bas_iskurno` | nvarchar |  | Employment agency number |
| `bas_ozurlu` | bit |  | 1 if disabled |
| `bas_ozurderecesi` | tinyint |  | Degree of disability |
| `bas_perskodu` | nvarchar |  | Employee code |
| `bas_tckimlikno` | nvarchar |  | Turkish national ID number; personal data |
| `bas_nitelik1_kodu` | nvarchar |  | Skill code 1 |
| `bas_nitelik2_kodu` | nvarchar |  | Skill code 2 |
| `bas_nitelik3_kodu` | nvarchar |  | Skill code 3 |
| `bas_nitelik4_kodu` | nvarchar |  | Skill code 4 |
| `bas_nitelik5_kodu` | nvarchar |  | Skill code 5 |
| `bas_nitelik6_kodu` | nvarchar |  | Skill code 6 |
| `bas_nitelik7_kodu` | nvarchar |  | Skill code 7 |
| `bas_nitelik8_kodu` | nvarchar |  | Skill code 8 |
| `bas_nitelik9_kodu` | nvarchar |  | Skill code 9 |
| `bas_nitelik10_kodu` | nvarchar |  | Skill code 10 |
| `bas_sigara_fl` | bit |  | 1 if a smoker |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `bas_perskodu` | [`PERSONELLER`](13-personel.md#personeller) | per_kod = bas_perskodu |

## PERSONEL_BASVURU_PUAN_TANIMLARI

Application scoring definitions

**Primary key:** `bsp_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `bsp_Guid` | uniqueidentifier |  | Key of the record |
| `bsp_kodu` | nvarchar |  | Code |
| `bsp_adi` | nvarchar |  | Name |
| `bsp_maxpuan` | float |  | Maximum points |
| `bsp_agirlik` | float |  | Weight |

## PERSONEL_BASVURU_PUAN_DEGERLENDIRMELERI

Application scores

**Primary key:** `bsd_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `bsd_Guid` | uniqueidentifier |  | Key of the record |
| `bsd_tarih` | datetime |  | Date |
| `bsd_per_kodu` | nvarchar |  | Employee code |
| `bsd_bas_uid` | uniqueidentifier |  | Key of the job application |
| `bsd_puan_kodu` | nvarchar |  | Points code |
| `bsd_puan` | float |  | Points |
| `bsd_aciklama` | nvarchar |  | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `bsd_per_kodu` | [`PERSONELLER`](13-personel.md#personeller) | per_kod = bsd_per_kodu |
| `bsd_bas_uid` | [`PERSONEL_IS_BASVURULARI`](#personel_is_basvurulari) | bas_Guid = bsd_bas_uid |
| `bsd_puan_kodu` | [`PERSONEL_BASVURU_PUAN_TANIMLARI`](#personel_basvuru_puan_tanimlari) | bsp_kodu = bsd_puan_kodu |

## IS_ILANLARI

Job postings

**Primary key:** `iln_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `iln_Guid` | uniqueidentifier |  | Key of the record |
| `iln_kodu` | nvarchar |  | Code |
| `iln_aciklama` | nvarchar |  | Description |
| `iln_tecrube` | smallint |  | Experience |
| `iln_cinsiyet` | tinyint |  | Gender |
| `iln_net_ucret` | float |  | Net wage |
| `iln_doviz_cinsi` | tinyint |  | Currency |
| `iln_ilk_tarih` | datetime |  | First date |
| `iln_son_tarih` | datetime |  | Last date |
| `iln_kisi_sayisi` | smallint |  | Person count |

## IS_ILAN_DETAYLARI

Job posting details

**Primary key:** `ild_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ild_Guid` | uniqueidentifier |  | Key of the record |
| `ild_ilan_kodu` | nvarchar |  | Job posting code |
| `ild_tipi` | tinyint |  | Type |
| `ild_kodu` | nvarchar |  | Code |
| `ild_ilcekodu` | nvarchar |  | District code |
| `ild_aciklama1` | nvarchar |  | Description 1 |
| `ild_aciklama2` | nvarchar |  | Description 2 |
| `ild_aciklama3` | nvarchar |  | Description 3 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ild_ilan_kodu` | [`IS_ILANLARI`](#is_ilanlari) | iln_kodu = ild_ilan_kodu |

## IK_FORMU

Human resources forms

**Primary key:** `ikf_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ikf_Guid` | uniqueidentifier |  | Key of the record |
| `ikf_firmano` | int |  | Company number |
| `ikf_subeno` | int |  | Branch number |
| `ikf_tarih` | datetime |  | Date |
| `ikf_tipi` | tinyint |  | Type |
| `ikf_belgeno` | nvarchar |  | Document number |
| `ikf_belge_tarih` | datetime |  | Document date |
| `ikf_kod` | nvarchar |  | Code |
| `ikf_adi` | nvarchar |  | Name |
| `ikf_dept` | nvarchar |  | Department |
| `ikf_gorev` | nvarchar |  | Duty |
| `ikf_veren_pers` | nvarchar |  | Employee who made the evaluation |
| `ikf_per_kodu` | nvarchar |  | Employee code |
| `ikf_satirno` | int |  | Line number |
| `ikf_kriter` | nvarchar |  | Criterion |
| `ikf_satirpuan` | float |  | Line points |
| `ikf_degerlendir_fl` | bit |  | 1 if it is evaluated |
| `ikf_kadro` | nvarchar |  | Staff position |
| `ikf_aciklama1` | nvarchar |  | Description 1 |
| `ikf_aciklama2` | nvarchar |  | Description 2 |
| `ikf_aciklama3` | nvarchar |  | Description 3 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ikf_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = ikf_firmano |
| `ikf_veren_pers` | [`PERSONELLER`](13-personel.md#personeller) | per_kod = ikf_veren_pers |
| `ikf_per_kodu` | [`PERSONELLER`](13-personel.md#personeller) | per_kod = ikf_per_kodu |

## IK_ISGORUSME

Job interview records

**Primary key:** `ikg_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ikg_Guid` | uniqueidentifier |  | Key of the record |
| `ikg_firmano` | int |  | Company number |
| `ikg_subeno` | int |  | Branch number |
| `ikg_tarih` | datetime |  | Date |
| `ikg_bas_uid` | uniqueidentifier |  | Key of the job application |
| `ikg_pers_kod` | nvarchar |  | Employee code |
| `ikg_satirno` | int |  | Line number |
| `ikg_ikd_kodu` | nvarchar |  | Code of the evaluation criterion |
| `ikg_puan` | float |  | Points |
| `ikg_degerNotu` | nvarchar |  | Value note |
| `ikg_ilan_kodu` | nvarchar |  | Job posting code |
| `ikg_kadro_kodu` | nvarchar |  | Staff position code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ikg_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = ikg_firmano |
| `ikg_bas_uid` | [`PERSONEL_IS_BASVURULARI`](#personel_is_basvurulari) | bas_Guid = ikg_bas_uid |
| `ikg_pers_kod` | [`PERSONELLER`](13-personel.md#personeller) | per_kod = ikg_pers_kod |
| `ikg_ilan_kodu` | [`IS_ILANLARI`](#is_ilanlari) | iln_kodu = ikg_ilan_kodu |
| `ikg_kadro_kodu` | [`PERSONEL_KADRO_TANIMLARI`](#personel_kadro_tanimlari) | kdr_kod = ikg_kadro_kodu |

## IK_KRITER_TANIMLARI

Human resources evaluation criteria

**Primary key:** `ikk_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ikk_Guid` | uniqueidentifier |  | Key of the record |
| `ikk_firmano` | int |  | Company number |
| `ikk_subeno` | int |  | Branch number |
| `ikk_tipi` | tinyint |  | Type |
| `ikk_kodu` | nvarchar |  | Code |
| `ikk_adi` | nvarchar |  | Name |
| `ikk_uzunadi` | nvarchar |  | Long name |
| `ikk_aciklama1` | nvarchar |  | Description 1 |
| `ikk_aciklama2` | nvarchar |  | Description 2 |
| `ikk_aciklama3` | nvarchar |  | Description 3 |
| `ikk_maxpuan` | float |  | Maximum points |
| `ikk_agirlikort` | float |  | Weight in the average |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ikk_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = ikk_firmano |

## IK_KRITER_GRUPLARI

Evaluation criterion groups

**Primary key:** `ikg_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ikg_Guid` | uniqueidentifier |  | Key of the record |
| `ikg_firmano` | int |  | Company number |
| `ikg_subeno` | int |  | Branch number |
| `ikg_tipi` | tinyint |  | Type |
| `ikg_kod` | nvarchar |  | Code |
| `ikg_adi` | nvarchar |  | Name |
| `ikg_kriter_kod` | nvarchar |  | Criterion code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ikg_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = ikg_firmano |

## MESLEK_TANIMLARI

Occupations

**Primary key:** `mslk_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `mslk_Guid` | uniqueidentifier |  | Key of the record |
| `mslk_kod` | nvarchar |  | Code |
| `mslk_ismi` | nvarchar |  | Name |

## OKUL_TANIMLARI

Schools

**Primary key:** `okl_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `okl_Guid` | uniqueidentifier |  | Key of the record |
| `okl_kod` | nvarchar |  | Code |
| `okl_adi` | nvarchar |  | Name |
| `okl_tip` | tinyint |  | Type |

## OKUL_BOLUM_TANIMLARI

School departments

**Primary key:** `obt_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `obt_Guid` | uniqueidentifier |  | Key of the record |
| `obt_kod` | nvarchar |  | Code |
| `obt_adi` | nvarchar |  | Name |

## ISKUR_TANIMLARI

Definitions used in employment agency (ISKUR) notices

**Primary key:** `iskur_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `iskur_Guid` | uniqueidentifier |  | Key of the record |
| `iskur_adi` | nvarchar |  | Name |
| `iskur_isyerino` | nvarchar |  | Workplace number |
| `iskur_cadde` | nvarchar |  | Street (cadde) |
| `iskur_mahalle` | nvarchar |  | Neighborhood |
| `iskur_sokak` | nvarchar |  | Side street (sokak) |
| `iskur_Semt` | nvarchar |  | Quarter |
| `iskur_Apt_No` | nvarchar |  | Building number |
| `iskur_Daire_No` | nvarchar |  | Door number |
| `iskur_posta_kodu` | nvarchar |  | Postal code |
| `iskur_ilce` | nvarchar |  | District |
| `iskur_il` | nvarchar |  | Province |
| `iskur_ulke` | nvarchar |  | Country |
| `iskur_adres_kodu` | nvarchar |  | Address code |
| `iskur_tel_ulke_kodu` | nvarchar |  | Telephone country code |
| `iskur_tel_bolge_kodu` | nvarchar |  | Telephone area code |
| `iskur_tel_no1` | nvarchar |  | Phone number 1 |
| `iskur_tel_no2` | nvarchar |  | Phone number 2 |
| `iskur_tel_faxno` | nvarchar |  | Fax number |
| `iskur_tel_modem` | nvarchar |  | Modem telephone number |

## CALISMA_TAKVIMI

Work calendar

**Primary key:** `cal_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `cal_Guid` | uniqueidentifier |  | Key of the record |
| `cal_tipi` | tinyint |  | Type |
| `cal_baslangictarihi` | datetime |  | Start date |
| `cal_bitistarihi` | datetime |  | End date |
| `cal_aciklama` | nvarchar |  | Description |

## PERSONEL_EGITIM_TANIMLARI

Employee trainings

**Primary key:** `egt_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `egt_Guid` | uniqueidentifier |  | Key of the record |
| `egt_kodu` | nvarchar |  | Code |
| `egt_adi` | nvarchar |  | Name |
| `egt_tipi` | tinyint |  | Type |
| `egt_puan` | float |  | Points |
| `egt_suresi` | int |  | Duration |
| `egt_peryodu` | tinyint |  | Period |
| `egt_bastar` | datetime |  | Start date |
| `egt_bitistar` | datetime |  | End date |
| `egt_plan_butce` | float |  | Planned budget |
| `egt_doviz_cinsi` | tinyint |  | Currency |
| `egt_doviz_kuru` | float |  | Exchange rate |
| `egt_egitim_yer_kodu` | nvarchar |  | Training place code |
| `egt_konu_kodu` | nvarchar |  | Subject code |
| `egt_amac_kodu` | nvarchar |  | Purpose code |
| `egt_aciklama1` | nvarchar |  | Description 1 |
| `egt_aciklama2` | nvarchar |  | Description 2 |
| `egt_aciklama3` | nvarchar |  | Description 3 |
| `egt_maxKatilimci` | int |  | Maximum number of participants |
| `egt_sertifika_fl` | bit |  | 1 if a certificate is given |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `egt_egitim_yer_kodu` | [`PERSONEL_EGITIM_YERI_TANIMLARI`](#personel_egitim_yeri_tanimlari) | pey_kod = egt_egitim_yer_kodu |
| `egt_konu_kodu` | [`EGITIM_KONU_TANIMLARI`](#egitim_konu_tanimlari) | ekonu_kodu = egt_konu_kodu |

## PERSONEL_EGITIM_DETAYLARI

Details of employee trainings

**Primary key:** `edet_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `edet_Guid` | uniqueidentifier |  | Key of the record |
| `edet_kodu` | nvarchar |  | Code |
| `edet_detaytipi` | tinyint |  | Detail type |
| `edet_satirno` | int |  | Line number |
| `edet_hartipi` | tinyint |  | Movement type |
| `edet_harkodu` | nvarchar |  | Movement code |
| `edet_aciklama` | nvarchar |  | Description |
| `edet_miktar` | float |  | Quantity |
| `edet_birim` | tinyint |  | Unit |
| `edet_tutar` | float |  | Amount |
| `edet_doviz_cinsi` | tinyint |  | Currency |
| `edet_doviz_kuru` | float |  | Exchange rate |

## PERSONEL_EGITIM_TALEPLERI

Training requests

**Primary key:** `pet_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pet_Guid` | uniqueidentifier |  | Key of the record |
| `pet_perskodu` | nvarchar |  | Employee code |
| `pet_taleptarihi` | datetime |  | Requisition date |
| `pet_egitimkodu` | nvarchar |  | Training code |
| `pet_talepdurumu` | tinyint |  | Request status |
| `pet_onaylayan_kullanici` | int |  | Approving user |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `pet_perskodu` | [`PERSONELLER`](13-personel.md#personeller) | per_kod = pet_perskodu |
| `pet_egitimkodu` | [`PERSONEL_EGITIM_TANIMLARI`](#personel_egitim_tanimlari) | egt_kodu = pet_egitimkodu |
| `pet_onaylayan_kullanici` | [`KULLANICILAR`](14-genel-tanimlar.md#kullanicilar) | User_no = pet_onaylayan_kullanici |

## PERSONEL_EGITIM_SINAVLARI

Exams linked to trainings

**Primary key:** `pes_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pes_Guid` | uniqueidentifier |  | Key of the record |
| `pes_tipi` | tinyint |  | Type |
| `pes_kodu` | nvarchar |  | Code |
| `pes_sinavkodu` | nvarchar |  | Exam code |
| `pes_sirano` | int |  | Sequence number |
| `pes_puan` | float |  | Points |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `pes_sinavkodu` | [`PERSONEL_SINAV_TANIMLARI`](#personel_sinav_tanimlari) | snv_kodu = pes_sinavkodu |

## PERSONEL_EGITIM_YERI_TANIMLARI

Training locations

**Primary key:** `pey_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pey_Guid` | uniqueidentifier |  | Key of the record |
| `pey_kod` | nvarchar |  | Code |
| `pey_adi` | nvarchar |  | Name |
| `pey_ucret` | float |  | Wage |
| `pey_doviz_cinsi` | tinyint |  | Currency |
| `pey_ucret_birimi` | tinyint |  | Wage unit |
| `pey_bagli_cari_kodu` | nvarchar |  | Linked account code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `pey_bagli_cari_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = pey_bagli_cari_kodu |

## PERSONEL_EGITMENLERI

Instructors

**Primary key:** `egm_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `egm_Guid` | uniqueidentifier |  | Key of the record |
| `egm_kodu` | nvarchar |  | Code |
| `egm_adi` | nvarchar |  | Name |
| `egm_firma` | nvarchar |  | Company |
| `egm_bagli_cari_kodu` | nvarchar |  | Linked account code |
| `egm_bagli_pers_kodu` | nvarchar |  | Linked employee code |
| `egm_tipi` | tinyint |  | Type |
| `egm_mailadres` | nvarchar |  | E-mail address |
| `egm_Ucret` | float |  | Wage |
| `egm_Ucret_tipi` | tinyint |  | Wage type |
| `egm_doviz_cinsi` | tinyint |  | Currency |
| `egm_konu_kodu` | nvarchar |  | Subject code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `egm_bagli_cari_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = egm_bagli_cari_kodu |
| `egm_bagli_pers_kodu` | [`PERSONELLER`](13-personel.md#personeller) | per_kod = egm_bagli_pers_kodu |
| `egm_konu_kodu` | [`EGITIM_KONU_TANIMLARI`](#egitim_konu_tanimlari) | ekonu_kodu = egm_konu_kodu |

## PERSONEL_ALINAN_EGITIMLER

Trainings taken by employees

**Primary key:** `aeg_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `aeg_Guid` | uniqueidentifier |  | Record key (v16 and later) |
| `aeg_firmano` | int |  | Company number |
| `aeg_subeno` | int |  | Branch number |
| `aeg_tarih` | datetime |  | Document date |
| `aeg_evrakno_seri` | nvarchar |  | Document series |
| `aeg_evrakno_sira` | int |  | Document sequence number |
| `aeg_satirno` | int |  | Document line number |
| `aeg_egitim_kodu` | nvarchar |  | Code of the training taken |
| `aeg_egitim_grup_kodu` | nvarchar |  | Training group code |
| `aeg_egitim_alt_grup_kodu` | nvarchar |  | Training subgroup code |
| `aeg_per_kodu` | nvarchar |  | Employee who took the training |
| `aeg_durumu` | tinyint |  | Training status * |
| `aeg_bastar` | datetime |  | Training start date |
| `aeg_bitistar` | datetime |  | Training end date |
| `aeg_butce` | float |  | Training budget |
| `aeg_sinav_puan` | float |  | Exam score |
| `aeg_Onay_puan1 … aeg_Onay_puan3` | float |  | Scores given by the approvers * |
| `aeg_aciklama1 … aeg_aciklama3` | nvarchar |  | Notes |
| `aeg_bagli_talep_uid` | uniqueidentifier |  | Record of the training request it is linked to |
| `aeg_iptal` | bit |  | 1 if the record is canceled |
| `aeg_create_user` | smallint |  | Number of the user who created the record |
| `aeg_create_date` | datetime |  | Date and time the record was created |
| `aeg_lastup_user` | smallint |  | Number of the user who last changed the record |
| `aeg_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `aeg_per_kodu` | [`PERSONELLER`](13-personel.md#personeller) | per_kod = aeg_per_kodu |

## PERSONEL_SINAV_TANIMLARI

Exam definitions

**Primary key:** `snv_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `snv_Guid` | uniqueidentifier |  | Key of the record |
| `snv_kodu` | nvarchar |  | Code |
| `snv_adi` | nvarchar |  | Name |
| `snv_maxpuan` | float |  | Maximum points |
| `snv_tipi` | tinyint |  | Type |
| `snv_kapsam` | tinyint |  | Scope |
| `snv_nitelik` | nvarchar |  | Skill |
| `snv_suresi` | int |  | Duration |

## PERSONEL_SINAV_GRUPLARI

Exam groups

**Primary key:** `sng_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sng_Guid` | uniqueidentifier |  | Key of the record |
| `sng_kodu` | nvarchar |  | Code |
| `sng_adi` | nvarchar |  | Name |
| `sng_anagrupkodu` | nvarchar |  | Main group code |

## PERSONEL_SINAV_LISTESI

Exam list

**Primary key:** `slt_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `slt_Guid` | uniqueidentifier |  | Key of the record |
| `slt_tarih` | datetime |  | Date |
| `slt_sinav_kodu` | nvarchar |  | Exam code |
| `slt_katilmadi` | bit |  | 1 if absent |
| `slt_kapsam` | tinyint |  | Scope |
| `slt_kapsam_kodu` | nvarchar |  | Scope code |
| `slt_aciklama` | nvarchar |  | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `slt_sinav_kodu` | [`PERSONEL_SINAV_TANIMLARI`](#personel_sinav_tanimlari) | snv_kodu = slt_sinav_kodu |

## PERSONEL_SINAV_SORULARI

Questions in exams

**Primary key:** `pss_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pss_Guid` | uniqueidentifier |  | Key of the record |
| `pss_tipi` | tinyint |  | Type |
| `pss_kodu` | nvarchar |  | Code |
| `pss_sorukodu` | nvarchar |  | Question code |
| `pss_puan` | float |  | Points |
| `pss_olculennitelik` | nvarchar |  | Skill measured by the question |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `pss_sorukodu` | [`PERSONEL_SINAV_SORU_TANIMLARI`](#personel_sinav_soru_tanimlari) | pst_kodu = pss_sorukodu |

## PERSONEL_SINAV_SORU_TANIMLARI

Question definitions

**Primary key:** `pst_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pst_Guid` | uniqueidentifier |  | Key of the record |
| `pst_kodu` | nvarchar |  | Code |
| `pst_soru` | nvarchar |  | Question |
| `pst_sorutipi` | tinyint |  | Question type |

## PERSONEL_GIRILEN_SINAVLAR

Exams taken by employees

**Primary key:** `asn_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `asn_Guid` | uniqueidentifier |  | Key of the record |
| `asn_tarih` | datetime |  | Date |
| `asn_kapsam` | tinyint |  | Scope |
| `asn_per_kodu` | nvarchar |  | Employee code |
| `asn_sinav_kodu` | nvarchar |  | Exam code |
| `asn_puan` | float |  | Points |
| `asn_aciklama` | nvarchar |  | Description |
| `asn_sinav_yeri` | nvarchar |  | Exam place |
| `asn_sinavi_yapan_tipi` | tinyint |  | Type of the examiner |
| `asn_sinavi_yapan` | nvarchar |  | Examiner |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `asn_per_kodu` | [`PERSONELLER`](13-personel.md#personeller) | per_kod = asn_per_kodu |
| `asn_sinav_kodu` | [`PERSONEL_SINAV_TANIMLARI`](#personel_sinav_tanimlari) | snv_kodu = asn_sinav_kodu |

## EGITIM_GRUP_TANIMLARI

Training groups

**Primary key:** `egr_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `egr_Guid` | uniqueidentifier |  | Key of the record |
| `egr_firmano` | int |  | Company number |
| `egr_subeno` | int |  | Branch number |
| `egr_kod` | nvarchar |  | Code |
| `egr_adi` | nvarchar |  | Name |
| `egr_tip_kodu` | nvarchar |  | Type code |
| `egr_egitim_kodu` | nvarchar |  | Training code |
| `egr_alt_grup_kodu` | nvarchar |  | Subgroup code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `egr_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = egr_firmano |
| `egr_tip_kodu` | [`EGITIM_GRUP_TIPLERI`](#egitim_grup_tipleri) | egt_kodu = egr_tip_kodu |
| `egr_egitim_kodu` | [`PERSONEL_EGITIM_TANIMLARI`](#personel_egitim_tanimlari) | egt_kodu = egr_egitim_kodu |

## EGITIM_ALT_GRUP_TANIMLARI

Training subgroups

**Primary key:** `eag_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `eag_Guid` | uniqueidentifier |  | Key of the record |
| `eag_firmano` | int |  | Company number |
| `eag_subeno` | int |  | Branch number |
| `eag_kod` | nvarchar |  | Code |
| `eag_adi` | nvarchar |  | Name |
| `eag_egitim_kodu` | nvarchar |  | Training code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `eag_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = eag_firmano |
| `eag_egitim_kodu` | [`PERSONEL_EGITIM_TANIMLARI`](#personel_egitim_tanimlari) | egt_kodu = eag_egitim_kodu |

## EGITIM_GRUP_TIPLERI

Training group types

**Primary key:** `egt_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `egt_Guid` | uniqueidentifier |  | Key of the record |
| `egt_kodu` | nvarchar |  | Code |
| `egt_adi` | nvarchar |  | Name |

## EGITIM_KONU_TANIMLARI

Training topics

**Primary key:** `ekonu_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ekonu_Guid` | uniqueidentifier |  | Key of the record |
| `ekonu_kodu` | nvarchar |  | Code |
| `ekonu_adi` | nvarchar |  | Name |
| `ekonu_tip` | tinyint |  | Type |

## EGITIM_DEVAM_KONTROL

Training attendance records

**Primary key:** `dk_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `dk_Guid` | uniqueidentifier |  | Key of the record |
| `dk_evrakno_seri` | nvarchar |  | Document series |
| `dk_evrakno_sira` | int |  | Document sequence number |
| `dk_satirno` | int |  | Line number |
| `dk_egitimkodu` | nvarchar |  | Training code |
| `dk_perskod` | nvarchar |  | Employee code |
| `dk_tarih` | datetime |  | Date |
| `dk_girsaat` | datetime |  | Entry time |
| `dk_ciksaat` | datetime |  | Exit time |
| `dk_mazeret` | nvarchar |  | Excuse |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `dk_egitimkodu` | [`PERSONEL_EGITIM_TANIMLARI`](#personel_egitim_tanimlari) | egt_kodu = dk_egitimkodu |
| `dk_perskod` | [`PERSONELLER`](13-personel.md#personeller) | per_kod = dk_perskod |

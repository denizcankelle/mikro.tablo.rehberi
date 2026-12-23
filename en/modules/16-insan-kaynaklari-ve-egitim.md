# Human Resources and Training

[← Home](../README.md) · [Türkçe](../../moduller/16-insan-kaynaklari-ve-egitim.md) · 58 tables

| Table | Description |
|---|---|
| [`PERSONEL_CALISMA_TANIMLARI`](#personel_calisma_tanimlari) | Employee working arrangements * |
| [`PERSONEL_IS_GRUP_TANIMLARI`](#personel_is_grup_tanimlari) | Employee work groups * |
| [`PERSONEL_EKKAZANC_TANIMLARI`](#personel_ekkazanc_tanimlari) | Additional earning types * |
| [`PERSONEL_SOSYALYARDIM_TANIMLARI`](#personel_sosyalyardim_tanimlari) | Social benefit types * |
| [`PERSONEL_SSK_TANIMLARI`](#personel_ssk_tanimlari) | Social security definitions for employees * |
| [`PERSONEL_PRIM_DAGITIM_TANIMLARI`](#personel_prim_dagitim_tanimlari) | Bonus distribution definitions * |
| [`PERSONEL_ICRA_ODEMELERI`](#personel_icra_odemeleri) | Wage garnishment payments of employees * |
| [`PERSONEL_DEVAM_KONTROL_NEDENLERI`](#personel_devam_kontrol_nedenleri) | Reasons used in attendance control * |
| [`PERSONEL_BELGE_TANIMLARI`](#personel_belge_tanimlari) | Document types in the employee file * |
| [`PERSONEL_BELGE_GRUPLARI`](#personel_belge_gruplari) | Employee document groups * |
| [`PERSONEL_BELGE_DETAYLARI`](#personel_belge_detaylari) | Records of employee documents * |
| [`PERSONEL_KADRO_TANIMLARI`](#personel_kadro_tanimlari) | Staff position definitions * |
| [`PERSONEL_KADRO_LIMITLERI`](#personel_kadro_limitleri) | Headcount limits per position * |
| [`PERSONEL_KADRO_TARIHCESI`](#personel_kadro_tarihcesi) | Position history of employees * |
| [`PERSONEL_KADRO_EGITIMLERI`](#personel_kadro_egitimleri) | Trainings required for a position * |
| [`PERSONEL_KADRO_NITELIKLERI`](#personel_kadro_nitelikleri) | Qualifications required for a position * |
| [`PERSONEL_KADRO_PERFORMANSLARI`](#personel_kadro_performanslari) | Performance criteria of a position * |
| [`PERSONEL_KADRO_SORUMLULUKLARI`](#personel_kadro_sorumluluklari) | Responsibilities of a position * |
| [`PERSONEL_KADRO_YETKILERI`](#personel_kadro_yetkileri) | Authorities of a position * |
| [`PERSONEL_NITELIK_TANIMLARI`](#personel_nitelik_tanimlari) | Qualification definitions * |
| [`PERSONEL_NITELIKLERI`](#personel_nitelikleri) | Employee qualifications * |
| [`PERSONEL_SORUMLULUK_TANIMLARI`](#personel_sorumluluk_tanimlari) | Responsibility definitions * |
| [`PERSONEL_YETKI_TANIMLARI`](#personel_yetki_tanimlari) | Authority definitions * |
| [`PERSONEL_PERFORMANS_TANIMLARI`](#personel_performans_tanimlari) | Performance criterion definitions * |
| [`PERSONEL_PERFORMANSLAR`](#personel_performanslar) | Employee performance results * |
| [`PERSONEL_TALEPLERI`](#personel_talepleri) | Staff requests * |
| [`PERSONEL_IS_BASVURULARI`](#personel_is_basvurulari) | Job applications * |
| [`PERSONEL_BASVURU_PUAN_TANIMLARI`](#personel_basvuru_puan_tanimlari) | Application scoring definitions * |
| [`PERSONEL_BASVURU_PUAN_DEGERLENDIRMELERI`](#personel_basvuru_puan_degerlendirmeleri) | Application scores * |
| [`IS_ILANLARI`](#is_ilanlari) | Job postings * |
| [`IS_ILAN_DETAYLARI`](#is_ilan_detaylari) | Job posting details * |
| [`IK_FORMU`](#ik_formu) | Human resources forms * |
| [`IK_ISGORUSME`](#ik_isgorusme) | Job interview records * |
| [`IK_KRITER_TANIMLARI`](#ik_kriter_tanimlari) | Human resources evaluation criteria * |
| [`IK_KRITER_GRUPLARI`](#ik_kriter_gruplari) | Evaluation criterion groups * |
| [`MESLEK_TANIMLARI`](#meslek_tanimlari) | Occupations * |
| [`OKUL_TANIMLARI`](#okul_tanimlari) | Schools * |
| [`OKUL_BOLUM_TANIMLARI`](#okul_bolum_tanimlari) | School departments * |
| [`ISKUR_TANIMLARI`](#iskur_tanimlari) | Definitions used in employment agency (ISKUR) notices * |
| [`CALISMA_TAKVIMI`](#calisma_takvimi) | Work calendar * |
| [`PERSONEL_EGITIM_TANIMLARI`](#personel_egitim_tanimlari) | Employee trainings * |
| [`PERSONEL_EGITIM_DETAYLARI`](#personel_egitim_detaylari) | Details of employee trainings * |
| [`PERSONEL_EGITIM_TALEPLERI`](#personel_egitim_talepleri) | Training requests * |
| [`PERSONEL_EGITIM_SINAVLARI`](#personel_egitim_sinavlari) | Exams linked to trainings * |
| [`PERSONEL_EGITIM_YERI_TANIMLARI`](#personel_egitim_yeri_tanimlari) | Training locations * |
| [`PERSONEL_EGITMENLERI`](#personel_egitmenleri) | Instructors * |
| [`PERSONEL_ALINAN_EGITIMLER`](#personel_alinan_egitimler) | Trainings taken by employees |
| [`PERSONEL_SINAV_TANIMLARI`](#personel_sinav_tanimlari) | Exam definitions * |
| [`PERSONEL_SINAV_GRUPLARI`](#personel_sinav_gruplari) | Exam groups * |
| [`PERSONEL_SINAV_LISTESI`](#personel_sinav_listesi) | Exam list * |
| [`PERSONEL_SINAV_SORULARI`](#personel_sinav_sorulari) | Questions in exams * |
| [`PERSONEL_SINAV_SORU_TANIMLARI`](#personel_sinav_soru_tanimlari) | Question definitions * |
| [`PERSONEL_GIRILEN_SINAVLAR`](#personel_girilen_sinavlar) | Exams taken by employees * |
| [`EGITIM_GRUP_TANIMLARI`](#egitim_grup_tanimlari) | Training groups * |
| [`EGITIM_ALT_GRUP_TANIMLARI`](#egitim_alt_grup_tanimlari) | Training subgroups * |
| [`EGITIM_GRUP_TIPLERI`](#egitim_grup_tipleri) | Training group types * |
| [`EGITIM_KONU_TANIMLARI`](#egitim_konu_tanimlari) | Training topics * |
| [`EGITIM_DEVAM_KONTROL`](#egitim_devam_kontrol) | Training attendance records * |

## PERSONEL_CALISMA_TANIMLARI

Employee working arrangements *

## PERSONEL_IS_GRUP_TANIMLARI

Employee work groups *

## PERSONEL_EKKAZANC_TANIMLARI

Additional earning types *

## PERSONEL_SOSYALYARDIM_TANIMLARI

Social benefit types *

## PERSONEL_SSK_TANIMLARI

Social security definitions for employees *

## PERSONEL_PRIM_DAGITIM_TANIMLARI

Bonus distribution definitions *

## PERSONEL_ICRA_ODEMELERI

Wage garnishment payments of employees *

## PERSONEL_DEVAM_KONTROL_NEDENLERI

Reasons used in attendance control *

## PERSONEL_BELGE_TANIMLARI

Document types in the employee file *

## PERSONEL_BELGE_GRUPLARI

Employee document groups *

## PERSONEL_BELGE_DETAYLARI

Records of employee documents *

## PERSONEL_KADRO_TANIMLARI

Staff position definitions *

## PERSONEL_KADRO_LIMITLERI

Headcount limits per position *

## PERSONEL_KADRO_TARIHCESI

Position history of employees *

## PERSONEL_KADRO_EGITIMLERI

Trainings required for a position *

## PERSONEL_KADRO_NITELIKLERI

Qualifications required for a position *

## PERSONEL_KADRO_PERFORMANSLARI

Performance criteria of a position *

## PERSONEL_KADRO_SORUMLULUKLARI

Responsibilities of a position *

## PERSONEL_KADRO_YETKILERI

Authorities of a position *

## PERSONEL_NITELIK_TANIMLARI

Qualification definitions *

## PERSONEL_NITELIKLERI

Employee qualifications *

## PERSONEL_SORUMLULUK_TANIMLARI

Responsibility definitions *

## PERSONEL_YETKI_TANIMLARI

Authority definitions *

## PERSONEL_PERFORMANS_TANIMLARI

Performance criterion definitions *

## PERSONEL_PERFORMANSLAR

Employee performance results *

## PERSONEL_TALEPLERI

Staff requests *

## PERSONEL_IS_BASVURULARI

Job applications *

## PERSONEL_BASVURU_PUAN_TANIMLARI

Application scoring definitions *

## PERSONEL_BASVURU_PUAN_DEGERLENDIRMELERI

Application scores *

## IS_ILANLARI

Job postings *

## IS_ILAN_DETAYLARI

Job posting details *

## IK_FORMU

Human resources forms *

## IK_ISGORUSME

Job interview records *

## IK_KRITER_TANIMLARI

Human resources evaluation criteria *

## IK_KRITER_GRUPLARI

Evaluation criterion groups *

## MESLEK_TANIMLARI

Occupations *

## OKUL_TANIMLARI

Schools *

## OKUL_BOLUM_TANIMLARI

School departments *

## ISKUR_TANIMLARI

Definitions used in employment agency (ISKUR) notices *

## CALISMA_TAKVIMI

Work calendar *

## PERSONEL_EGITIM_TANIMLARI

Employee trainings *

## PERSONEL_EGITIM_DETAYLARI

Details of employee trainings *

## PERSONEL_EGITIM_TALEPLERI

Training requests *

## PERSONEL_EGITIM_SINAVLARI

Exams linked to trainings *

## PERSONEL_EGITIM_YERI_TANIMLARI

Training locations *

## PERSONEL_EGITMENLERI

Instructors *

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

Exam definitions *

## PERSONEL_SINAV_GRUPLARI

Exam groups *

## PERSONEL_SINAV_LISTESI

Exam list *

## PERSONEL_SINAV_SORULARI

Questions in exams *

## PERSONEL_SINAV_SORU_TANIMLARI

Question definitions *

## PERSONEL_GIRILEN_SINAVLAR

Exams taken by employees *

## EGITIM_GRUP_TANIMLARI

Training groups *

## EGITIM_ALT_GRUP_TANIMLARI

Training subgroups *

## EGITIM_GRUP_TIPLERI

Training group types *

## EGITIM_KONU_TANIMLARI

Training topics *

## EGITIM_DEVAM_KONTROL

Training attendance records *

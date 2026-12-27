# Companies, Users and General Definitions

[← Home](../README.md) · [Türkçe](../../moduller/14-genel-tanimlar.md) · 26 tables

| Table | Description |
|---|---|
| [`FIRMALAR`](#firmalar) | Company definitions |
| [`SUBELER`](#subeler) | Branch definitions |
| [`KULLANICILAR`](#kullanicilar) | Program users |
| [`VERI_TABANLARI`](#veri_tabanlari) | Company databases defined in the program |
| [`DOVIZ_KURLARI`](#doviz_kurlari) | Daily exchange rates |
| [`KUR_ISIMLERI`](#kur_isimleri) | Currency definitions |
| [`STOKLAR_USER`](#stoklar_user) | User-defined fields of the stock card |
| [`CARI_HESAPLAR_USER`](#cari_hesaplar_user) | User-defined fields of the account card |
| [`STOK_HAREKETLERI_USER`](#stok_hareketleri_user) | User-defined fields of the stock movement |
| [`VERI_TABANI_PARAMETRELERI`](#veri_tabani_parametreleri) | Program settings specific to the company database; stored in binary form |
| [`EVRAK_GENEL_PARAMETRELERI`](#evrak_genel_parametreleri) | Settings of the document screens |
| [`FIRMA_TEMSILCILERI`](#firma_temsilcileri) | Company representatives |
| [`FIRMA_MALIYIL_BILGILERI`](#firma_maliyil_bilgileri) | Fiscal year information of the company |
| [`FIRMA_MALIYIL_URETIM_PARAMETRELERI`](#firma_maliyil_uretim_parametreleri) | Production parameters of the fiscal year |
| [`FIRMA_MALIYIL_BEYANNAME_PARAMETRELERI`](#firma_maliyil_beyanname_parametreleri) | Tax return parameters of the fiscal year |
| [`YASAKLI_KAYITLAR`](#yasakli_kayitlar) | Records hidden from a user |
| [`YASAKLI_VERITABANLARI`](#yasakli_veritabanlari) | Databases a user cannot open |
| [`mye_AttachedFiles`](#mye_attachedfiles) | Names of the files attached to records |
| [`mye_DeletedRecords`](#mye_deletedrecords) | Backup of the deleted records |
| [`mye_ImageData`](#mye_imagedata) | Images attached to records |
| [`mye_TextData`](#mye_textdata) | Long texts attached to records |
| [`mye_UpdatedFields`](#mye_updatedfields) | Change history by field: old and new value |
| [`mye_UserDataScheme`](#mye_userdatascheme) | Definitions of the fields users add to tables |
| [`mye_TableFilters`](#mye_tablefilters) | List filters saved by users |
| [`mye_PlanImages`](#mye_planimages) | Plan and sketch images attached to records |
| [`mye_PlanPins`](#mye_planpins) | Pins on the plan image |

## FIRMALAR

Company definitions

**Primary key:** `fir_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `fir_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `fir_RECno` instead |
| `fir_sirano` | int |  | Company number |
| `fir_unvan` | nvarchar |  | Company name |
| `fir_unvan2` | nvarchar |  | Second line of the company name |
| `fir_FVergiDaire` | nvarchar |  | Tax office |
| `fir_FVergiNo` | nvarchar |  | Tax number |
| `fir_web_sayfasi` | nvarchar |  | Website |
| `fir_TicSicilNo` | nvarchar |  | Trade registry number |
| `fir_KEP_adresi` | nvarchar |  | Registered e-mail (KEP) address |
| `fir_nace_kodu` | nvarchar |  | NACE activity code |
| `fir_iptal` | bit |  | 1 if the record is canceled |
| `fir_create_user` | smallint |  | Number of the user who created the record |
| `fir_create_date` | datetime |  | Date and time the record was created |
| `fir_lastup_user` | smallint |  | Number of the user who last changed the record |
| `fir_lastup_date` | datetime |  | Date and time of the last change |

## SUBELER

Branch definitions

**Primary key:** `Sube_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Sube_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `Sube_RECno` instead |
| `Sube_no` | int |  | Branch number |
| `Sube_adi` | nvarchar |  | Branch name |
| `Sube_kodu` | nvarchar |  | Branch code |
| `Sube_bag_firma` | int |  | Number of the company it belongs to |
| `sube_Cadde` | nvarchar |  | Street (cadde) |
| `sube_Sokak` | nvarchar |  | Side street (sokak) |
| `sube_Ilce` | nvarchar |  | District |
| `sube_Il` | nvarchar |  | Province |
| `sube_Mahalle` | nvarchar |  | Neighborhood |
| `sube_Semt` | nvarchar |  | Quarter |
| `sube_Apt_No` | nvarchar |  | Building number |
| `sube_Daire_No` | nvarchar |  | Door number |
| `sube_Posta_Kodu` | nvarchar |  | Postal code |
| `sube_Ulke` | nvarchar |  | Country |
| `sube_TelNo1` | nvarchar |  | First telephone number |
| `sube_TelNo2` | nvarchar |  | Second telephone number |
| `sube_TelFaxno` | nvarchar |  | Fax number |
| `sube_yetkili_email` | nvarchar |  | E-mail address of the person in charge |
| `sube_muhgrupkodu` | nvarchar |  | Accounting group code |
| `Sube_iptal` | bit |  | 1 if the record is canceled |
| `Sube_create_user` | smallint |  | Number of the user who created the record |
| `Sube_create_date` | datetime |  | Date and time the record was created |
| `Sube_lastup_user` | smallint |  | Number of the user who last changed the record |
| `Sube_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Sube_bag_firma` | [`FIRMALAR`](#firmalar) | fir_sirano = Sube_bag_firma |

## KULLANICILAR

Program users

> It is in the main database (for example `MikroDB_V16`). If it is not visible under the same name in the company database, add the database name: `MikroDB_V16.dbo.KULLANICILAR`.

**Primary key:** `User_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `User_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `User_RECno` instead |
| `User_no` | int |  | User number; create_user and lastup_user fields in tables refer to it |
| `User_name` | nvarchar |  | Short user name |
| `User_LongName` | nvarchar |  | Full name |
| `User_EMail` | nvarchar |  | E-mail address |
| `User_Ceptel` | nvarchar |  | Mobile phone |
| `User_pasif` | bit |  | Whether it is no longer in use |
| `User_iptal` | bit |  | 1 if the record is canceled |
| `User_create_user` | smallint |  | Number of the user who created the record |
| `User_create_date` | datetime |  | Date and time the record was created |
| `User_lastup_user` | smallint |  | Number of the user who last changed the record |
| `User_lastup_date` | datetime |  | Date and time of the last change |

## VERI_TABANLARI

Company databases defined in the program

> It is in the main database.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DB_kod` | nvarchar |  | Database code; the last part of the company database name |

## DOVIZ_KURLARI

Daily exchange rates

> It is in the main database. If there is no record for a date, the latest earlier rate is used.

**Primary key:** `dov_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `dov_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `dov_RECno` instead |
| `dov_no` | tinyint |  | Currency number; currency fields on cards refer to it |
| `dov_tarih` | datetime |  | Rate date |
| `dov_fiyat1` | float |  | Foreign exchange buying rate |
| `dov_fiyat2` | float |  | Foreign exchange selling rate |
| `dov_fiyat3` | float |  | Banknote buying rate |
| `dov_fiyat4` | float |  | Banknote selling rate |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `dov_no` | [`KUR_ISIMLERI`](#kur_isimleri) | Kur_No = dov_no |

## KUR_ISIMLERI

Currency definitions

> It is in the main database.

**Primary key:** `Kur_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Kur_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `Kur_RECno` instead |
| `Kur_No` | tinyint |  | Currency number |
| `Kur_adi` | nvarchar |  | Currency name |
| `Kur_sembol` | nvarchar |  | Currency symbol |

## STOKLAR_USER

User-defined fields of the stock card

> The other fields differ in every installation; they take the names defined in the program.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Record_uid` | uniqueidentifier |  | Key of the main record (v16 and later) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Record_uid` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_Guid = Record_uid |

## CARI_HESAPLAR_USER

User-defined fields of the account card

> The other fields differ in every installation; they take the names defined in the program.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Record_uid` | uniqueidentifier |  | Key of the main record (v16 and later) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Record_uid` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_Guid = Record_uid |

## STOK_HAREKETLERI_USER

User-defined fields of the stock movement

> The other fields differ in every installation; they take the names defined in the program.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Record_uid` | uniqueidentifier |  | Key of the main record (v16 and later) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Record_uid` | [`STOK_HAREKETLERI`](04-stok-hareketleri-ve-depo.md#stok_hareketleri) | sth_Guid = Record_uid |

## VERI_TABANI_PARAMETRELERI

Program settings specific to the company database; stored in binary form

> The content is binary, so it cannot be read with SQL; settings are changed in the program.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Param_id` | int |  | Number of the settings group |
| `Param_item` | int |  | Part order within the group |
| `Param_size` | int |  | Size of the part |
| `Param_buf` | - |  | Binary content of the setting |

## EVRAK_GENEL_PARAMETRELERI

Settings of the document screens

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `egp_program_no` | int |  | Number of the program (menu) the setting belongs to |

## FIRMA_TEMSILCILERI

Company representatives

> The table also has home address and civil registry fields (`tms_Ikm…`, `tms_nuf_…`); they are personal data.

**Primary key:** `tms_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `tms_Guid` | uniqueidentifier |  | Record key (v16 and later) |
| `tms_Bag_Firma_No` | int |  | Number of the company |
| `tms_Kodu` | nvarchar |  | Representative code |
| `tms_Adi` | nvarchar |  | First name |
| `tms_Soyadi` | nvarchar |  | Last name |
| `tms_Sifat` | tinyint |  | Role of the representative * |
| `tms_VDaire` | nvarchar |  | Tax office |
| `tms_VKimlikNo` | nvarchar |  | Tax ID number |
| `tms_TcKimlikNo` | nvarchar |  | Turkish national ID number |
| `tms_Hisse` | float |  | Partnership share |
| `tms_TicOdaSicilNo` | nvarchar |  | Chamber of commerce registration number |
| `tms_Uyruk` | nvarchar |  | Nationality |
| `tms_Email` | nvarchar |  | E-mail address |
| `tms_IsCadde` | nvarchar |  | Street of the business address |
| `tms_IsIlce` | nvarchar |  | District of the business address |
| `tms_IsIl` | nvarchar |  | Province of the business address |
| `tms_IsPosta_Kodu` | nvarchar |  | Postal code of the business address |
| `tms_IsTelNo1 … tms_IsTelNo2` | nvarchar |  | Business phones |
| `tms_sozlesme_tarihi` | datetime |  | Agreement date |
| `tms_sozlesme_no` | nvarchar |  | Agreement number |
| `tms_sozlesme_aciklama` | nvarchar |  | Agreement description |
| `tms_iptal` | bit |  | 1 if the record is canceled |
| `tms_create_user` | smallint |  | Number of the user who created the record |
| `tms_create_date` | datetime |  | Date and time the record was created |
| `tms_lastup_user` | smallint |  | Number of the user who last changed the record |
| `tms_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `tms_Bag_Firma_No` | [`FIRMALAR`](#firmalar) | fir_sirano = tms_Bag_Firma_No |

## FIRMA_MALIYIL_BILGILERI

Fiscal year information of the company

> The table has 152 fields; the main ones are listed. It also holds the user name and password for e-declarations; do not export the table as it is.

**Primary key:** `fmy_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `fmy_Guid` | uniqueidentifier |  | Record key (v16 and later) |
| `fmy_sirano` | int |  | Company number |
| `fmy_maliyil` | int |  | Fiscal year |
| `fmy_yevmiye_tarih` | datetime |  | Last journal date * |
| `fmy_evrak_ilk_tarih` | datetime |  | First date on which documents can be entered |
| `fmy_evrak_son_tarih` | datetime |  | Last date on which documents can be entered |
| `fmy_faiz_orani1 … fmy_faiz_orani12` | float |  | Interest rates, month by month |
| `fmy_firma_muh_kodu` | nvarchar |  | G/L account of the company * |
| `fmy_stopaj_orani` | float |  | Withholding tax rate |
| `fmy_kdv_orani` | float |  | VAT rate |
| `fmy_satistevkifatmuhkodu` | nvarchar |  | Sales VAT withholding account |
| `fmy_alistevkifatmuhkodu` | nvarchar |  | Purchase VAT withholding account |
| `fmy_karyuvarlamamuhkodu` | nvarchar |  | Rounding gain account |
| `fmy_zararyuvarlamamuhkodu` | nvarchar |  | Rounding loss account |
| `fmy_otvmuhkodu` | nvarchar |  | Special consumption tax account |
| `fmy_oivmuhkodu` | nvarchar |  | Special communication tax account |
| `fmy_damgapulumuhkodu` | nvarchar |  | Stamp duty account |
| `fmy_yansitma_hesaplari1 … fmy_yansitma_hesaplari14` | nvarchar |  | Expense reflection accounts |
| `fmy_alis_irs_mal_bed_muhkodu` | nvarchar |  | Goods value account of purchase delivery notes not invoiced yet |
| `fmy_satis_irs_mal_bed_muhkodu` | nvarchar |  | Goods value account of sales delivery notes not invoiced yet |
| `fmy_alacaksenedireeskontmuhkodu` | nvarchar |  | Rediscount account of notes receivable |
| `fmy_borcsenedireeskontmuhkodu` | nvarchar |  | Rediscount account of notes payable |
| `fmy_arge_gider_hesapkodu` | nvarchar |  | R&D expense account |
| `fmy_pazarlama_gider_hesapkodu` | nvarchar |  | Marketing expense account |
| `fmy_yonetim_gider_hesapkodu` | nvarchar |  | General administration expense account |
| `fmy_finansman_gider_hesapkodu` | nvarchar |  | Finance expense account |
| `fmy_iptal` | bit |  | 1 if the record is canceled |
| `fmy_create_user` | smallint |  | Number of the user who created the record |
| `fmy_create_date` | datetime |  | Date and time the record was created |
| `fmy_lastup_user` | smallint |  | Number of the user who last changed the record |
| `fmy_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fmy_sirano` | [`FIRMALAR`](#firmalar) | fir_sirano = fmy_sirano |

## FIRMA_MALIYIL_URETIM_PARAMETRELERI

Production parameters of the fiscal year

> The table has 317 fields. Items 2 to 5 have fields of the same form, such as `fmu_gug_isim_2` and `fmu_gug_tutar_2_0`.

**Primary key:** `fmu_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `fmu_Guid` | uniqueidentifier |  | Record key (v16 and later) |
| `fmu_sirano` | int |  | Company number |
| `fmu_maliyil` | int |  | Fiscal year |
| `fmu_dig_isim_1` | nvarchar |  | Name of direct labor item 1 * |
| `fmu_dig_tutar_1_0 … fmu_dig_tutar_1_12` | float |  | Monthly amounts of direct labor item 1; 0 is the balance brought forward * |
| `fmu_dig_birikim_muhkodu_1` | nvarchar |  | Accumulation account of direct labor item 1 * |
| `fmu_gug_isim_1` | nvarchar |  | Name of production overhead item 1 |
| `fmu_gug_tutar_1_0 … fmu_gug_tutar_1_12` | float |  | Monthly amounts of production overhead item 1; 0 is the balance brought forward * |
| `fmu_gug_birikim_muhkodu_1` | nvarchar |  | Accumulation account of production overhead item 1 |
| `fmu_dfgeneluretimyansitmamuhkodu1 … fmu_dfgeneluretimyansitmamuhkodu5` | nvarchar |  | Production overhead reflection accounts |
| `fmu_dfdirektiscilikyansitmamuhkodu1 … fmu_dfdirektiscilikyansitmamuhkodu5` | nvarchar |  | Direct labor reflection accounts |
| `fmu_dfstokbirikimmuhkodu` | nvarchar |  | Stock accumulation account |
| `fmu_dfstokyansitmamuhkodu` | nvarchar |  | Stock reflection account |
| `fmu_dfhizmetbirikimmuhkodu` | nvarchar |  | Service accumulation account |
| `fmu_dfhizmetyansitmamuhkodu` | nvarchar |  | Service reflection account |
| `fmu_dfyarimamulmuhkodu` | nvarchar |  | Semi-finished goods account |
| `fmu_ilkmadde_gider_hesapkodu` | nvarchar |  | Raw material expense account |
| `fmu_iscilik_gider_hesapkodu` | nvarchar |  | Labor expense account |
| `fmu_geneluretim_gider_hesapkodu` | nvarchar |  | Production overhead expense account |
| `fmu_hizmeturetim_gider_hesapkodu` | nvarchar |  | Service production expense account |
| `fmu_iptal` | bit |  | 1 if the record is canceled |
| `fmu_create_user` | smallint |  | Number of the user who created the record |
| `fmu_create_date` | datetime |  | Date and time the record was created |
| `fmu_lastup_user` | smallint |  | Number of the user who last changed the record |
| `fmu_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fmu_sirano` | [`FIRMALAR`](#firmalar) | fir_sirano = fmu_sirano |

## FIRMA_MALIYIL_BEYANNAME_PARAMETRELERI

Tax return parameters of the fiscal year

> The table has 239 fields. Exemption lines go from 1 to 10 in the same form.

**Primary key:** `fmyb_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `fmyb_Guid` | uniqueidentifier |  | Record key (v16 and later) |
| `fmyb_sirano` | int |  | Company number |
| `fmyb_maliyil` | int |  | Fiscal year |
| `fmyb_kdv_hesap_sekli` | tinyint |  | How VAT is calculated * |
| `fmyb_kdv_normal_matrah_vergi1 … fmyb_kdv_normal_matrah_vergi4` | tinyint |  | VAT rate numbers of the normal tax base lines |
| `fmyb_kdv_tevk_matrah_vergi1 … fmyb_kdv_tevk_matrah_vergi4` | tinyint |  | VAT rate numbers of the withholding tax base lines |
| `fmyb_kdv_isl_tev_hesap_kodu1 … fmyb_kdv_isl_tev_hesap_kodu4` | nvarchar |  | Accounts of transactions with withholding |
| `fmyb_kdv_kismi_ist_matheskod1` | nvarchar |  | Tax base account of partial exemption line 1 |
| `fmyb_kdv_kismi_ist_yukkdvkod1` | nvarchar |  | Incurred VAT account of partial exemption line 1 |
| `fmyb_kdv_tam_ist_matheskod1` | nvarchar |  | Tax base account of full exemption line 1 |
| `fmyb_kdv_tam_ist_yukkdvkod1` | nvarchar |  | Incurred VAT account of full exemption line 1 |
| `fmyb_kdv_diger_ist_matheskod1` | nvarchar |  | Tax base account of other exemption line 1 |
| `fmyb_kdv_diger_ist_yukkdvkod1` | nvarchar |  | Incurred VAT account of other exemption line 1 |
| `fmyb_iptal` | bit |  | 1 if the record is canceled |
| `fmyb_create_user` | smallint |  | Number of the user who created the record |
| `fmyb_create_date` | datetime |  | Date and time the record was created |
| `fmyb_lastup_user` | smallint |  | Number of the user who last changed the record |
| `fmyb_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fmyb_sirano` | [`FIRMALAR`](#firmalar) | fir_sirano = fmyb_sirano |

## YASAKLI_KAYITLAR

Records hidden from a user

**Primary key:** `yk_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `yk_Guid` | uniqueidentifier |  | Key of the record |
| `yk_kullanicino` | int |  | User number |
| `yk_tablono` | smallint |  | Table number |
| `yk_kayitid` | uniqueidentifier |  | Key of the blocked record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `yk_kullanicino` | [`KULLANICILAR`](#kullanicilar) | User_no = yk_kullanicino |

## YASAKLI_VERITABANLARI

Databases a user cannot open

**Primary key:** `yv_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `yv_Guid` | uniqueidentifier |  | Key of the record |
| `yv_kullanici_no` | int |  | User number |
| `yv_tablono` | smallint |  | Table number |
| `yv_kayitid` | uniqueidentifier |  | Key of the blocked record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `yv_kullanici_no` | [`KULLANICILAR`](#kullanicilar) | User_no = yv_kullanici_no |

## mye_AttachedFiles

Names of the files attached to records

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TableID` | int |  | Number of the table the record belongs to |
| `Record_uid` | uniqueidentifier |  | Key of the related record |
| `AttachmentNo` | int |  | Attachment number |
| `FileName` | nvarchar |  | File name |

## mye_DeletedRecords

Backup of the deleted records

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `KeyField` | int |  | Line number |
| `TableID` | int |  | Number of the table the record belongs to |
| `Record_uid` | uniqueidentifier |  | Key of the related record |
| `del_user` | int |  | Number of the user who deleted |
| `del_date` | datetime |  | Deletion date |
| `del_buffer` | image |  | Binary data of the deleted record |

## mye_ImageData

Images attached to records

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TableID` | int |  | Number of the table the record belongs to |
| `Record_uid` | uniqueidentifier |  | Key of the related record |
| `ImageID` | int |  | Image number |
| `Data` | image |  | Stored data |

## mye_TextData

Long texts attached to records

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TableID` | int |  | Number of the table the record belongs to |
| `Record_uid` | uniqueidentifier |  | Key of the related record |
| `Data` | nvarchar |  | Stored data |

## mye_UpdatedFields

Change history by field: old and new value

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `KeyField` | int |  | Line number |
| `TableID` | int |  | Number of the table the record belongs to |
| `Record_uid` | uniqueidentifier |  | Key of the related record |
| `FieldType` | int |  | Field type |
| `FieldName` | nvarchar |  | Field name |
| `upd_user` | int |  | Number of the user who changed it |
| `upd_date` | datetime |  | Date of the change |
| `upd_olddata` | nvarchar |  | Old value |
| `upd_newdata` | nvarchar |  | New value |

## mye_UserDataScheme

Definitions of the fields users add to tables

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TableID` | int |  | Number of the table the record belongs to |
| `FieldOrder` | int |  | Order of the field |
| `FieldName` | nvarchar |  | Field name |
| `DisplayName` | nvarchar |  | Displayed name |
| `FieldType` | tinyint |  | Field type |
| `FieldLength` | int |  | Field length |
| `DecimalLength` | int |  | Number of decimals |
| `LookUpKind` | tinyint |  | Kind of the lookup |
| `LookUpTable` | int |  | Table of the lookup |
| `LookUpField` | nvarchar |  | Field of the lookup |
| `LookUpChoose` | nvarchar |  | Fixed choices |
| `LookUpMultiSelect` | bit |  | 1 if multiple choice is allowed |
| `LookUpString` | nvarchar |  | Query text of the lookup |
| `GroupName` | nvarchar |  | Name of the field group |

## mye_TableFilters

List filters saved by users

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `UserID` | int |  | User number |
| `TableID` | int |  | Number of the table the record belongs to |
| `FilterStr` | nvarchar |  | Filter text |
| `FilterStream` | image |  | Binary data of the filter |

## mye_PlanImages

Plan and sketch images attached to records

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pi_TableID` | int |  | Number of the table the record belongs to |
| `pi_Record_uid` | uniqueidentifier |  | Key of the related record |
| `pi_image` | image |  | Image data |
| `pi_leftmargin` | int |  | Left margin |
| `pi_topmargin` | int |  | Top margin |
| `pi_zoom` | int |  | Zoom level |

## mye_PlanPins

Pins on the plan image

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pp_TableID` | int |  | Number of the table the record belongs to |
| `pp_Record_uid` | uniqueidentifier |  | Key of the related record |
| `pp_order` | int |  | Order |
| `pp_pointx` | int |  | Horizontal position |
| `pp_pointy` | int |  | Vertical position |
| `pp_color` | int |  | Colour |
| `pp_con_Record_uid` | uniqueidentifier |  | Key of the record the pin points to |

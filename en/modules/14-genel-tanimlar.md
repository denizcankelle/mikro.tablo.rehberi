# Companies, Users and General Definitions

[← Home](../README.md) · [Türkçe](../../moduller/14-genel-tanimlar.md) · 11 tables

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
| `User_pasif` | - |  | Whether it is no longer in use |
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

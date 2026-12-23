# Accounting

[← Home](../README.md) · [Türkçe](../../moduller/08-muhasebe.md) · 7 tables

| Table | Description |
|---|---|
| [`MUHASEBE_HESAP_PLANI`](#muhasebe_hesap_plani) | Chart of accounts |
| [`MUHASEBE_FISLERI`](#muhasebe_fisleri) | Lines of accounting slips; there is no separate header table |
| [`MUHASEBE_FIS_DETAYLARI`](#muhasebe_fis_detaylari) | E-ledger and document details of accounting slip lines |
| [`SORUMLULUK_MERKEZLERI`](#sorumluluk_merkezleri) | Responsibility (cost) centers |
| [`PROJELER`](#projeler) | Project cards |
| [`MUHASEBE_HESAP_GRUPLARI`](#muhasebe_hesap_gruplari) | G/L account groups |
| [`MUHASEBE_FIS_GRUBU_TANIMLARI`](#muhasebe_fis_grubu_tanimlari) | Accounting slip groups |

## MUHASEBE_HESAP_PLANI

Chart of accounts

**Primary key:** `muh_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `muh_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `muh_RECno` instead |
| `muh_hesap_kod` | nvarchar |  | Account code; levels are separated by dots (e.g. 120.01.001) |
| `muh_hesap_isim1` | nvarchar |  | Account name |
| `muh_hesap_isim2` | nvarchar |  | Second name of the account |
| `muh_hesap_tip` | tinyint |  | Account type (main account, subsidiary account, etc.) |
| `muh_doviz_cinsi` | tinyint |  | Currency |
| `muh_kurfarki_fl` | bit |  | 1 if exchange differences are calculated |
| `muh_sorum_merk` | tinyint |  | Whether a responsibility center is mandatory |
| `muh_kilittarihi` | datetime |  | No entries can be posted up to this date |
| `muh_grupkodu` | nvarchar |  | Account group code |
| `muh_proje_detayi` | tinyint |  | Whether project detail is tracked |
| `muh_calisma_sekli` | tinyint |  | How the account operates |
| `muh_hes_dav_bicimi` | tinyint |  | Behavior of the account (debit, credit) * |
| `muh_miktar_oto_fl` | bit |  | 1 if quantity is transferred automatically |
| `muh_ticariden_bilgi_girisi_fl` | bit |  | 1 if open to postings from the commercial modules |
| `muh_iptal` | bit |  | 1 if the record is canceled |
| `muh_create_user` | smallint |  | Number of the user who created the record |
| `muh_create_date` | datetime |  | Date and time the record was created |
| `muh_lastup_user` | smallint |  | Number of the user who last changed the record |
| `muh_lastup_date` | datetime |  | Date and time of the last change |

## MUHASEBE_FISLERI

Lines of accounting slips; there is no separate header table

> There are no separate debit and credit fields. `fis_meblag0 > 0` is debit, `fis_meblag0 < 0` is credit; a balanced slip sums to zero.

> A slip is identified by company, fiscal year, `fis_tarih`, `fis_tur` and `fis_sira_no` together.

**Primary key:** `fis_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `fis_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `fis_RECno` instead |
| `fis_firmano` | int |  | Company number |
| `fis_subeno` | int |  | Branch number |
| `fis_maliyil` | int |  | Fiscal year |
| `fis_tarih` | datetime |  | Slip date |
| `fis_sira_no` | int |  | Sequence number of the slip within the day |
| `fis_tur` | tinyint |  | 0 journal, 1 cash receipt, 2 cash payment, 3 opening, 4 closing * |
| `fis_hesap_kod` | nvarchar |  | Account code |
| `fis_satir_no` | int |  | Line number |
| `fis_aciklama1` | nvarchar |  | Description |
| `fis_meblag0` | float |  | Amount in the main currency (TRY); positive is debit, negative is credit |
| `fis_meblag1` | float |  | Amount in the alternative currency |
| `fis_meblag2` | float |  | Amount in the account's own currency |
| `fis_sorumluluk_kodu` | nvarchar |  | Responsibility center code |
| `fis_proje_kodu` | nvarchar |  | Project code |
| `fis_ticari_tip` | tinyint |  | Type of the commercial record that generated the slip |
| `fis_ticari_uid` | uniqueidentifier |  | Key of the commercial record that generated the slip |
| `fis_kurfarkifl` | bit |  | 1 if it is an exchange difference line |
| `fis_ticari_evraktip` | tinyint |  | Type of the document that generated the slip |
| `fis_tic_evrak_seri` | nvarchar |  | Series of the document that generated the slip |
| `fis_tic_evrak_sira` | int |  | Sequence number of the document that generated the slip |
| `fis_tic_belgeno` | nvarchar |  | Document number of the document that generated the slip |
| `fis_tic_belgetarihi` | datetime |  | Document date of the document that generated the slip |
| `fis_yevmiye_no` | int |  | Journal entry number |
| `fis_katagori` | smallint |  | Slip category |
| `fis_evrak_DBCno` | smallint |  | Database number of the document that generated the slip |
| `fis_fmahsup_tipi` | tinyint |  | Subtype of the journal slip |
| `fis_grupkodu` | nvarchar |  | Slip group code |
| `fis_iptal` | bit |  | 1 if the record is canceled |
| `fis_create_user` | smallint |  | Number of the user who created the record |
| `fis_create_date` | datetime |  | Date and time the record was created |
| `fis_lastup_user` | smallint |  | Number of the user who last changed the record |
| `fis_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fis_hesap_kod` | [`MUHASEBE_HESAP_PLANI`](#muhasebe_hesap_plani) | muh_hesap_kod = fis_hesap_kod |
| `fis_sorumluluk_kodu` | [`SORUMLULUK_MERKEZLERI`](#sorumluluk_merkezleri) | som_kod = fis_sorumluluk_kodu |
| `fis_proje_kodu` | [`PROJELER`](#projeler) | pro_kodu = fis_proje_kodu |

## MUHASEBE_FIS_DETAYLARI

E-ledger and document details of accounting slip lines

**Primary key:** `mfd_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `mfd_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `mfd_RECno` instead |
| `mfd_evraktip` | tinyint |  | Document type |
| `mfd_evrak_seri` | nvarchar |  | Document series |
| `mfd_evrak_sira` | int |  | Document sequence number |
| `mfd_cariunvan` | nvarchar |  | Company name of the counterparty |
| `mfd_belgeno` | nvarchar |  | Document number |
| `mfd_aciklama` | nvarchar |  | Description |
| `mfd_evraktur` | tinyint |  | Type of the document |
| `mfd_belgetarihi` | datetime |  | Document date |
| `mfd_kisaevraktipi` | nvarchar |  | Short name of the document type |
| `mfd_carikodu` | nvarchar |  | Account code of the counterparty |
| `mfd_e_belgemi` | bit |  | 1 if the document is electronic |
| `mfd_iptal` | bit |  | 1 if the record is canceled |
| `mfd_create_user` | smallint |  | Number of the user who created the record |
| `mfd_create_date` | datetime |  | Date and time the record was created |
| `mfd_lastup_user` | smallint |  | Number of the user who last changed the record |
| `mfd_lastup_date` | datetime |  | Date and time of the last change |

## SORUMLULUK_MERKEZLERI

Responsibility (cost) centers

**Primary key:** `som_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `som_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `som_RECno` instead |
| `som_kod` | nvarchar |  | Responsibility center code |
| `som_isim` | nvarchar |  | Responsibility center name |
| `som_tipi` | tinyint |  | Responsibility center type * |
| `som_DagAnahKodu` | nvarchar |  | Distribution key code |
| `som_MuhArtikeli` | nvarchar |  | Suffix added to the G/L account code |
| `som_satis_fiyat_liste_no` | int |  | Sales price list to use |

## PROJELER

Project cards

**Primary key:** `pro_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pro_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `pro_RECno` instead |
| `pro_kodu` | nvarchar |  | Project code |
| `pro_adi` | nvarchar |  | Project name |
| `pro_musterikodu` | nvarchar |  | Customer of the project |
| `pro_sormerkodu` | nvarchar |  | Responsibility center code |
| `pro_bolgekodu` | nvarchar |  | Region code |
| `pro_sektorkodu` | nvarchar |  | Sector code |
| `pro_grupkodu` | nvarchar |  | Project group code |
| `pro_muh_kod_artikeli` | nvarchar |  | Accounting assignment code |
| `pro_baslangic_tarihi` | datetime |  | Start date |
| `pro_bitis_tarihi` | datetime |  | End date |
| `pro_durumu` | tinyint |  | Project status |
| `pro_aciklama` | nvarchar |  | Description |
| `pro_ana_projekodu` | nvarchar |  | Code of the parent project |
| `pro_iptal` | bit |  | 1 if the record is canceled |
| `pro_create_user` | smallint |  | Number of the user who created the record |
| `pro_create_date` | datetime |  | Date and time the record was created |
| `pro_lastup_user` | smallint |  | Number of the user who last changed the record |
| `pro_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `pro_musterikodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = pro_musterikodu |
| `pro_sormerkodu` | [`SORUMLULUK_MERKEZLERI`](#sorumluluk_merkezleri) | som_kod = pro_sormerkodu |

## MUHASEBE_HESAP_GRUPLARI

G/L account groups

**Primary key:** `mhg_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `mhg_Guid` | uniqueidentifier |  | Record key (v16 and later) |
| `mhg_kodu` | nvarchar |  | Account group code |
| `mhg_aciklama` | nvarchar |  | Account group description |
| `mhg_iptal` | bit |  | 1 if the record is canceled |
| `mhg_create_user` | smallint |  | Number of the user who created the record |
| `mhg_create_date` | datetime |  | Date and time the record was created |
| `mhg_lastup_user` | smallint |  | Number of the user who last changed the record |
| `mhg_lastup_date` | datetime |  | Date and time of the last change |

## MUHASEBE_FIS_GRUBU_TANIMLARI

Accounting slip groups

**Primary key:** `mfg_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `mfg_Guid` | uniqueidentifier |  | Record key (v16 and later) |
| `mfg_kodu` | nvarchar |  | Slip group code |
| `mfg_aciklama` | nvarchar |  | Slip group description |
| `mfg_iptal` | bit |  | 1 if the record is canceled |
| `mfg_create_user` | smallint |  | Number of the user who created the record |
| `mfg_create_date` | datetime |  | Date and time the record was created |
| `mfg_lastup_user` | smallint |  | Number of the user who last changed the record |
| `mfg_lastup_date` | datetime |  | Date and time of the last change |

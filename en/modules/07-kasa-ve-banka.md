# Cash, Bank and Loans

[← Home](../README.md) · [Türkçe](../../moduller/07-kasa-ve-banka.md) · 4 tables

| Table | Description |
|---|---|
| [`KASALAR`](#kasalar) | Cash accounts; besides cash, check, promissory note and card holdings are also kept here |
| [`BANKALAR`](#bankalar) | Bank account cards |
| [`KREDI_SOZLESMESI_TANIMLARI`](#kredi_sozlesmesi_tanimlari) | Bank loan agreements |
| [`KREDI_SOZLESMESI_TAKSIT_TANIMLARI`](#kredi_sozlesmesi_taksit_tanimlari) | Installments of loan agreements |

## KASALAR

Cash accounts; besides cash, check, promissory note and card holdings are also kept here

> Cash transactions are found in `CARI_HESAP_HAREKETLERI` with `cha_cari_cins = 4` or `cha_kasa_hizmet = 4`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `kas_kod` | nvarchar |  | Cash account code |
| `kas_isim` | nvarchar |  | Cash account name |
| `kas_tip` | tinyint |  | Type of cash account (cash, check, promissory note, etc.) * |
| `kas_firma_no` | int |  | Company it belongs to |
| `kas_muh_kod` | nvarchar |  | G/L account code |
| `kas_doviz_cinsi` | tinyint |  | Currency |
| `kas_iptal` | bit |  | 1 if the record is canceled |
| `kas_create_user` | smallint |  | Number of the user who created the record |
| `kas_create_date` | datetime |  | Date and time the record was created |
| `kas_lastup_user` | smallint |  | Number of the user who last changed the record |
| `kas_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `kas_muh_kod` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | muh_hesap_kod = kas_muh_kod |

## BANKALAR

Bank account cards

> Bank transactions are found in `CARI_HESAP_HAREKETLERI` with `cha_cari_cins = 2` or `cha_kasa_hizmet = 2`.

**Primary key:** `ban_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ban_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `ban_RECno` instead |
| `ban_kod` | nvarchar |  | Code of the bank account |
| `ban_ismi` | nvarchar |  | Name of the bank account |
| `ban_sube` | nvarchar |  | Branch name |
| `ban_hesapno` | nvarchar |  | Account number |
| `ban_IBANKodu` | nvarchar |  | IBAN |
| `ban_firma_no` | int |  | Company it belongs to |
| `ban_doviz_cinsi` | tinyint |  | Currency |
| `ban_muh_kod` | nvarchar |  | G/L account code |
| `ban_TCMB_Kodu` | nvarchar |  | Central bank code of the bank |
| `ban_TCMB_Sube_Kodu` | nvarchar |  | Central bank code of the branch |
| `ban_TCMB_Il_kodu` | nvarchar |  | Province code of the branch |
| `ban_SwiftKodu` | nvarchar |  | SWIFT code |
| `ban_adr_cadde` | nvarchar |  | Street (cadde) |
| `ban_adr_sokak` | nvarchar |  | Side street (sokak) |
| `ban_adr_ilce` | nvarchar |  | District |
| `ban_adr_il` | nvarchar |  | Province |
| `ban_adr_ulke` | nvarchar |  | Country |
| `ban_tel_no1` | nvarchar |  | First telephone number |
| `ban_hesap_tip` | tinyint |  | Account type |
| `ban_musteri_no` | nvarchar |  | Customer number at the bank |
| `ban_temsilci` | nvarchar |  | Customer representative at the bank |
| `ban_adr_mahalle` | nvarchar |  | Neighborhood |
| `ban_adr_Semt` | nvarchar |  | Quarter |
| `ban_adr_posta_kodu` | nvarchar |  | Postal code |
| `ban_tel_no2` | nvarchar |  | Second telephone number |
| `ban_tel_faxno` | nvarchar |  | Fax number |
| `ban_tah_cek_muh_kod` | nvarchar |  | G/L account for checks sent for collection |
| `ban_tem_muh_kod` | nvarchar |  | G/L account for instruments given as collateral |
| `ban_ufrs_muh_kod` | nvarchar |  | IFRS G/L account |
| `ban_vade_fark_yuzde` | float |  | Late payment charge percentage |
| `ban_iptal` | bit |  | 1 if the record is canceled |
| `ban_create_user` | smallint |  | Number of the user who created the record |
| `ban_create_date` | datetime |  | Date and time the record was created |
| `ban_lastup_user` | smallint |  | Number of the user who last changed the record |
| `ban_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ban_muh_kod` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | muh_hesap_kod = ban_muh_kod |

## KREDI_SOZLESMESI_TANIMLARI

Bank loan agreements

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `krsoz_kodu` | nvarchar |  | Agreement code |
| `krsoz_sozbankakodu` | nvarchar |  | Bank that granted the loan |
| `krsoz_kreditutari` | float |  | Loan amount |
| `krsoz_iptal` | bit |  | 1 if the record is canceled |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `krsoz_sozbankakodu` | [`BANKALAR`](#bankalar) | ban_kod = krsoz_sozbankakodu |

## KREDI_SOZLESMESI_TAKSIT_TANIMLARI

Installments of loan agreements

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `krsoztaksit_sozkodu` | nvarchar |  | Agreement code |
| `krsoztaksit_vade` | datetime |  | Due date of the installment |
| `krsoztaksit_anapara` | float |  | Principal amount |
| `krsoztaksit_faiz` | float |  | Interest amount |
| `krsoztaksit_bsmv` | float |  | Banking and insurance transactions tax (BSMV) amount |
| `krsoztaksit_kalananapara` | float |  | Remaining principal |
| `krsoztaksit_faizorani` | float |  | Interest rate |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `krsoztaksit_sozkodu` | [`KREDI_SOZLESMESI_TANIMLARI`](#kredi_sozlesmesi_tanimlari) | krsoz_kodu = krsoztaksit_sozkodu |

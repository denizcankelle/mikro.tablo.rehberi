# Cash, Bank and Loans

[← Home](../README.md) · [Türkçe](../../moduller/07-kasa-ve-banka.md) · 7 tables

| Table | Description |
|---|---|
| [`KASALAR`](#kasalar) | Cash accounts; besides cash, check, promissory note and card holdings are also kept here |
| [`BANKALAR`](#bankalar) | Bank account cards |
| [`KREDI_SOZLESMESI_TANIMLARI`](#kredi_sozlesmesi_tanimlari) | Bank loan agreements |
| [`KREDI_SOZLESMESI_TAKSIT_TANIMLARI`](#kredi_sozlesmesi_taksit_tanimlari) | Installments of loan agreements |
| [`KREDI_KARTLARI`](#kredi_kartlari) | Credit card records |
| [`FINANSAL_SOZLESMELER`](#finansal_sozlesmeler) | Finance leases and similar contracts |
| [`FINANSAL_SOZLESME_TAKSITLERI`](#finansal_sozlesme_taksitleri) | Installments of financial contracts |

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
| `krsoz_aciklama` | nvarchar |  | Agreement description |
| `krsoz_firmano` | int |  | Company number |
| `krsoz_subeno` | int |  | Branch number |
| `krsoz_dovizcinsi` | tinyint |  | Loan currency |
| `krsoz_tipi` | tinyint |  | Loan type * |
| `krsoz_kullanimtarihi` | datetime |  | Date the loan was drawn |
| `krsoz_kapanistarihi` | datetime |  | Loan closing date |
| `krsoz_taksitsayisi` | smallint |  | Number of installments |
| `krsoz_taksitaraligi` | smallint |  | Interval between installments |
| `krsoz_taksittipi` | tinyint |  | Installment type * |
| `krsoz_faiztipi` | tinyint |  | Interest type * |
| `krsoz_faizorani` | float |  | Interest rate |
| `krsoz_faiztutari` | float |  | Total interest amount |
| `krsoz_bmsvorani` | float |  | Banking and insurance transaction tax rate |
| `krsoz_kkdforani` | float |  | Resource utilization support fund (KKDF) rate |
| `krsoz_alinanucret` | float |  | Fee charged by the bank |
| `krsoz_anaparamuhkodu` | nvarchar |  | Principal account |
| `krsoz_uvanaparamuhkodu` | nvarchar |  | Long-term principal account |
| `krsoz_faizmuhkodu` | nvarchar |  | Interest expense account |
| `krsoz_bsmvmuhkodu` | nvarchar |  | Banking and insurance transaction tax account |
| `krsoz_kkdfmuhkodu` | nvarchar |  | KKDF account |
| `krsoz_ucretmuhkodu` | nvarchar |  | Bank fee account |
| `krsoz_ftgecerliliktarihi1 … krsoz_ftgecerliliktarihi20` | datetime |  | Dates from which the variable interest rates apply |
| `krsoz_ftfaizorani1 … krsoz_ftfaizorani20` | float |  | Interest rates of these dates for variable interest |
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
| `krsoztaksit_taksitno` | smallint |  | Installment number |
| `krsoztaksit_taksit` | float |  | Installment amount |
| `krsoztaksit_kkdf` | float |  | KKDF amount |
| `krsoztaksit_odemeevrakseri` | nvarchar |  | Series of the payment document |
| `krsoztaksit_odemeevraksira` | int |  | Sequence number of the payment document |
| `krsoztaksit_odenen_ana` | float |  | Amount paid, in the main currency |
| `krsoztaksit_odenen_alt` | float |  | Amount paid, in the alternative currency |
| `krsoztaksit_odenen_orj` | float |  | Amount paid, in the loan currency |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `krsoztaksit_sozkodu` | [`KREDI_SOZLESMESI_TANIMLARI`](#kredi_sozlesmesi_tanimlari) | krsoz_kodu = krsoztaksit_sozkodu |

## KREDI_KARTLARI

Credit card records

> Card data is confidential; do not put it in reports, exports or test databases.

**Primary key:** `kka_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `kka_Guid` | uniqueidentifier |  | Record key (v16 and later) |
| `kka_yetkili_uid` | uniqueidentifier |  | Contact record of the card holder * |
| `kka_no` | nvarchar |  | Card number |
| `kka_sonay` | nvarchar |  | Expiry month |
| `kka_sonyil` | nvarchar |  | Expiry year |
| `kka_tipi` | tinyint |  | Card type * |
| `kka_isim` | nvarchar |  | Name on the card |
| `kka_BankaKodu` | nvarchar |  | Code of the issuing bank |
| `kka_iptal` | bit |  | 1 if the record is canceled |
| `kka_create_user` | smallint |  | Number of the user who created the record |
| `kka_create_date` | datetime |  | Date and time the record was created |
| `kka_lastup_user` | smallint |  | Number of the user who last changed the record |
| `kka_lastup_date` | datetime |  | Date and time of the last change |

## FINANSAL_SOZLESMELER

Finance leases and similar contracts

**Primary key:** `FS_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FS_Guid` | uniqueidentifier |  | Record key (v16 and later) |
| `FS_firmano` | int |  | Company number |
| `FS_subeno` | int |  | Branch number |
| `FS_sozkodu` | nvarchar |  | Agreement code |
| `FS_sozaciklama` | nvarchar |  | Agreement description |
| `FS_sozcarikodu` | nvarchar |  | Account code of the leasing company |
| `FS_KVertfingidkodu` | nvarchar |  | Short-term deferred finance expense account |
| `FS_UVertfingidkodu` | nvarchar |  | Long-term deferred finance expense account |
| `FS_finasmangidkodu` | nvarchar |  | Finance expense account |
| `FS_KVfinkiraborckodu` | nvarchar |  | Short-term finance lease liability account |
| `FS_UVfinkiraborckodu` | nvarchar |  | Long-term finance lease liability account |
| `FS_TaksitSayisi` | smallint |  | Number of installments |
| `FS_dovizcinsi` | tinyint |  | Agreement currency |
| `FS_iptal` | bit |  | 1 if the record is canceled |
| `FS_create_user` | smallint |  | Number of the user who created the record |
| `FS_create_date` | datetime |  | Date and time the record was created |
| `FS_lastup_user` | smallint |  | Number of the user who last changed the record |
| `FS_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FS_sozcarikodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = FS_sozcarikodu |

## FINANSAL_SOZLESME_TAKSITLERI

Installments of financial contracts

**Primary key:** `FST_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FST_Guid` | uniqueidentifier |  | Record key (v16 and later) |
| `FST_sozkodu` | nvarchar |  | Agreement the installment belongs to |
| `FST_taksitno` | smallint |  | Installment number |
| `FST_vade` | datetime |  | Installment due date |
| `FST_anapara` | float |  | Principal amount |
| `FST_faiz` | float |  | Interest amount |
| `FST_uzunvade` | bit |  | 1 if the installment is part of the long-term debt |
| `FST_faturaseri` | nvarchar |  | Series of the installment invoice |
| `FST_faturasira` | int |  | Sequence number of the installment invoice |
| `FST_iptal` | bit |  | 1 if the record is canceled |
| `FST_create_user` | smallint |  | Number of the user who created the record |
| `FST_create_date` | datetime |  | Date and time the record was created |
| `FST_lastup_user` | smallint |  | Number of the user who last changed the record |
| `FST_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FST_sozkodu` | [`FINANSAL_SOZLESMELER`](#finansal_sozlesmeler) | FS_sozkodu = FST_sozkodu |

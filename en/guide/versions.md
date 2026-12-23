# Versions and Databases

[← Home](../README.md) · [Türkçe](../../mikro/surum-farklari.md)

## Main database and company database

Mikro uses two kinds of database:

| Database | Example name | What it holds |
|---|---|---|
| Main database | `MikroDB_V16` | Shared tables such as [`KULLANICILAR`](../modules/14-genel-tanimlar.md#kullanicilar), [`VERI_TABANLARI`](../modules/14-genel-tanimlar.md#veri_tabanlari), [`DOVIZ_KURLARI`](../modules/14-genel-tanimlar.md#doviz_kurlari) and [`KUR_ISIMLERI`](../modules/14-genel-tanimlar.md#kur_isimleri) |
| Company database | `MikroDB_V16_FIRMA` | All records of the company, such as [`CARI_HESAPLAR`](../modules/01-cari-hesaplar.md#cari_hesaplar), [`STOKLAR`](../modules/03-stok-kartlari.md#stoklar) and [`STOK_HAREKETLERI`](../modules/04-stok-hareketleri-ve-depo.md#stok_hareketleri) |

The last part of the name is the code given to the company database in the program. The prefix depends on the version: `MikroDB_V15` in v15, `MikroDB_V16` in v16, and `MikroDesktop` in newer installations. Jump and Fly use the same table names.

Unlike Logo, the company and period number are not part of the table name. Table names are the same for every company; the database you connect to determines the company. If one database holds several companies and branches, fields such as `cha_firmano` and `cha_subeno` separate them.

```sql
USE MikroDB_V16_FIRMA;

SELECT TOP 10 h.sth_tarih, h.sth_stok_kod, h.sth_miktar, k.User_name
FROM dbo.STOK_HAREKETLERI h
LEFT JOIN MikroDB_V16.dbo.KULLANICILAR k ON k.User_no = h.sth_create_user
ORDER BY h.sth_tarih DESC;
```

## Key difference between v15 and v16 or later

In v15 every row has an integer number. From v16 on it was replaced by a `Guid`. This is why old queries do not work on the new version.

| Subject | v15 | v16 and later |
|---|---|---|
| Key of the row | `sth_RECno` | `sth_Guid` |
| Link to another row | `..._recid_dbcno` and `..._recid_recno` pair | `..._uid` |
| Stock line to invoice | `sth_fat_recid_dbcno`, `sth_fat_recid_recno` | `sth_fat_uid` = `cha_Guid` |
| Stock line to order | `sth_sip_recid_dbcno`, `sth_sip_recid_recno` | `sth_sip_uid` = `sip_Guid` |
| Account transaction to order | `cha_sip_recid_dbcno`, `cha_sip_recid_recno` | `cha_sip_uid` = `sip_Guid` |
| Empty link | 0 | `00000000-0000-0000-0000-000000000000` |

In v15 a link uses two fields: `RECid_DBCno` is the number of the database where the record was created, `RECid_RECno` is the row number there.

```sql
-- v15
SELECT h.sth_stok_kod, c.cha_belge_no
FROM dbo.STOK_HAREKETLERI h
JOIN dbo.CARI_HESAP_HAREKETLERI c
  ON c.cha_RECid_DBCno = h.sth_fat_recid_dbcno AND c.cha_RECid_RECno = h.sth_fat_recid_recno;

-- v16 and later
SELECT h.sth_stok_kod, c.cha_belge_no
FROM dbo.STOK_HAREKETLERI h
JOIN dbo.CARI_HESAP_HAREKETLERI c ON c.cha_Guid = h.sth_fat_uid;
```

To find out which version you have:

```sql
SELECT COL_LENGTH('dbo.STOKLAR', 'sto_Guid') AS HAS_GUID, COL_LENGTH('dbo.STOKLAR', 'sto_RECno') AS HAS_RECNO;
```

The column that is not empty shows the key you use.

## System fields found in every table

The fields below exist in almost every table with the table's own prefix (such as `sto_iptal`, `cha_iptal`). The field lists in this guide include the most used ones.

| Field | Meaning |
|---|---|
| `_Guid` | Record key (v16 and later) |
| `_RECno` | Row number (v15) |
| `_DBCno` | Number of the database where the record was created |
| `_iptal` | 1 if the record is canceled |
| `_fileid` | Number of the table (`STOKLAR` 13, `STOK_HAREKETLERI` 16, `CARI_HESAP_HAREKETLERI` 51, etc.) |
| `_hidden`, `_kilitli`, `_degisti` | Hidden, locked and changed flags |
| `_checksum` | Checksum |
| `_create_user`, `_create_date` | User who created the record and when |
| `_lastup_user`, `_lastup_date` | User who last changed it and when |
| `_special1`, `_special2`, `_special3` | Four-character custom fields; integrations use them to leave a marker |

## User-defined fields

Custom fields added in the program are not written to the main table but to a twin table ending in `_USER`: `CARI_HESAPLAR_USER`, `STOKLAR_USER`, `STOK_HAREKETLERI_USER`. `Record_uid` in that table is the `Guid` of the main record. Orders, quotations, checks and notes, barcodes, price lists, account addresses and representatives also have a `_USER` twin (such as `SIPARISLER_USER`, `ODEME_EMIRLERI_USER`).

```sql
SELECT s.sto_kod, u.*
FROM dbo.STOKLAR s
LEFT JOIN dbo.STOKLAR_USER u ON u.Record_uid = s.sto_Guid;
```

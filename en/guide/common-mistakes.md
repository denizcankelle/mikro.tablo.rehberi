# Common Mistakes

[← Home](../README.md) · [Türkçe](../../mikro/sik-yapilan-hatalar.md)

## 1. Including cash and bank transactions in a customer/vendor balance

`CARI_HESAP_HAREKETLERI` holds not only customers and vendors but also cash, bank, service and expense accounts. `cha_cari_cins` tells what kind of code `cha_kod` holds. Use the condition `cha_cari_cins = 0` when calculating a customer/vendor balance. Add `cha_tpoz = 0` to leave out closed (paid at once) transactions.

## 2. Looking for the customer in `cha_kod` on a cash invoice

On a closed invoice `cha_kod` is the code of the cash or bank account. The customer is in `cha_ciro_cari_kodu`.

```sql
SELECT CASE WHEN cha_tpoz = 1 THEN cha_ciro_cari_kodu ELSE cha_kod END AS CUSTOMER,
       cha_belge_no, cha_meblag
FROM dbo.CARI_HESAP_HAREKETLERI
WHERE cha_evrak_tip = 63 AND cha_iptal = 0;
```

## 3. Assuming the due date is a number of days or a date

`cha_vade` is an integer and comes in three forms: 0, a negative number of days, or `YYYYMMDD`. A query using `DATEADD(day, cha_vade, cha_tarihi)` treats 20260215 as days and fails with an overflow error.

```sql
SELECT CASE WHEN cha_vade >= 19000101 THEN CONVERT(date, CAST(cha_vade AS varchar(8)), 112)
            WHEN cha_vade < 0 THEN CAST(DATEADD(day, -cha_vade, cha_tarihi) AS date)
            ELSE CAST(cha_tarihi AS date) END AS DUE_DATE
FROM dbo.CARI_HESAP_HAREKETLERI;
```

## 4. Counting both warehouse fields in warehouse quantities

On receipt and issue lines both `sth_giris_depo_no` and `sth_cikis_depo_no` may be filled. `sth_tip` determines which one applies: the receiving warehouse for a receipt, the issuing warehouse for an issue, both for a transfer. A transfer is a single line; if it is skipped, warehouse balances are wrong. The [stock status report](../reports/03-stok-durumu.sql) shows the correct way.

## 5. Adding value difference lines to the quantity

Lines with `sth_cins = 9` only correct the amount; they are not goods movements. Leave them out when summing quantities.

## 6. Assuming `sth_tutar` is the net amount

`sth_tutar` and `sip_tutar` are amounts before discounts and exclude VAT. For the net amount subtract the six discounts and add any expenses:

```sql
SELECT sth_tutar - (sth_iskonto1 + sth_iskonto2 + sth_iskonto3 + sth_iskonto4 + sth_iskonto5 + sth_iskonto6)
       + (sth_masraf1 + sth_masraf2 + sth_masraf3 + sth_masraf4) AS NET
FROM dbo.STOK_HAREKETLERI;
```

The amount is in the movement currency. Multiply by `sth_har_doviz_kuru` for TRY.

## 7. Identifying returns by `sth_normal_iade` alone

The return flag is 1 both for goods coming back from a customer and for goods sent back to a vendor. On a customer return goods come in (`sth_tip = 0`), on a vendor return goods go out (`sth_tip = 1`). Counting every line with `sth_tip = 1` as a sale adds vendor returns to sales.

## 8. Reversing the `sip_tip` codes

0 is an order received from a customer, 1 an order placed with a vendor. For open orders do not look at the quantity alone; a line with `sip_kapat_fl = 1` is closed even if it was not fully delivered.

## 9. Reading the VAT rate directly from the card

`sto_perakende_vergi`, `sto_toptan_vergi`, `sth_vergi_pntr` and `sip_vergi_pntr` hold an index, not a rate. A value of 3 does not mean 3%. Find the rate with `fn_VergiYuzde` or look at the tax definitions in the program.

## 10. Forgetting canceled records

A canceled record is not deleted; its `_iptal` field becomes 1. Filter each table with its own prefix: `sth_iptal = 0`, `cha_iptal = 0`, `sip_iptal = 0`.

## 11. Searching for unlinked lines with `NULL`

From v16 on an empty link is not `NULL` but a `Guid` made of zeros. To find delivery notes that have not been invoiced:

```sql
SELECT sth_evrakno_seri, sth_evrakno_sira, sth_stok_kod, sth_miktar
FROM dbo.STOK_HAREKETLERI
WHERE sth_iptal = 0 AND sth_tip = 1 AND sth_evraktip = 1
  AND sth_fat_uid = '00000000-0000-0000-0000-000000000000';
```

## 12. Taking an empty date for a real one

Mikro usually writes an empty date as `1899-12-30`. Treat this value as empty in fields such as `sck_duzen_tarih` and `fis_tarih`.

## 13. Looking for debit and credit fields in accounting

`MUHASEBE_FISLERI` has a single amount: `fis_meblag0`. A positive value is debit, a negative value is credit. If you do not leave out the closing slip (`fis_tur = 4`) at year end, all balances appear as zero.

## 14. Writing directly to the tables

When Mikro saves a document it updates the stock, account, order and summary tables together. An `INSERT` or `UPDATE` on just one of them corrupts balances. Use Mikro's own API to add records; the queries in this guide are for reading only.

## 15. Counting exchange difference entries twice in a balance

Rows in `CARI_HESAP_HAREKETLERI` can be excluded for some currencies. A row with `cha_meblag_ana_doviz_icin_gecersiz_fl = 1` is not part of the main currency balance, and one with `cha_meblag_orj_doviz_icin_gecersiz_fl = 1` is not part of the transaction currency balance. If you use foreign currency accounts, compare the balance with `fn_CariHesapAnaDovizBakiye`.

## 16. Joining barcodes or prices without the unit

The same item can have barcodes for a piece, a case and a pallet, and the price can differ by unit too. If you do not match `bar_birimpntr` with `sfiyat_birim_pntr`, rows multiply.

```sql
SELECT b.bar_kodu, s.sto_kod, s.sto_isim, f.sfiyat_fiyati
FROM dbo.BARKOD_TANIMLARI b
JOIN dbo.STOKLAR s ON s.sto_kod = b.bar_stokkodu
LEFT JOIN dbo.STOK_SATIS_FIYAT_LISTELERI f
       ON f.sfiyat_stokkod = b.bar_stokkodu AND f.sfiyat_birim_pntr = b.bar_birimpntr
      AND f.sfiyat_listesirano = 1 AND f.sfiyat_deposirano = 0 AND f.sfiyat_odemeplan = 0
WHERE b.bar_iptal = 0;
```

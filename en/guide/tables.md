# Most Used Tables and Codes

[← Home](../README.md) · [Türkçe](../../mikro/tablolar.md)

## Where to start

| You are looking for | Table |
|---|---|
| Customer or vendor card | [`CARI_HESAPLAR`](../modules/01-cari-hesaplar.md#cari_hesaplar), addresses [`CARI_HESAP_ADRESLERI`](../modules/01-cari-hesaplar.md#cari_hesap_adresleri), contacts [`CARI_HESAP_YETKILILERI`](../modules/01-cari-hesaplar.md#cari_hesap_yetkilileri) |
| Account balance, statement, receipts, payments | [`CARI_HESAP_HAREKETLERI`](../modules/02-cari-hareketler.md#cari_hesap_hareketleri) |
| Stock card | [`STOKLAR`](../modules/03-stok-kartlari.md#stoklar) |
| Barcode | [`BARKOD_TANIMLARI`](../modules/03-stok-kartlari.md#barkod_tanimlari) |
| Sales price | [`STOK_SATIS_FIYAT_LISTELERI`](../modules/05-fiyat-ve-kosullar.md#stok_satis_fiyat_listeleri), list definition [`STOK_SATIS_FIYAT_LISTE_TANIMLARI`](../modules/05-fiyat-ve-kosullar.md#stok_satis_fiyat_liste_tanimlari) |
| Quantity on hand, delivery note and invoice lines | [`STOK_HAREKETLERI`](../modules/04-stok-hareketleri-ve-depo.md#stok_hareketleri) |
| Invoice header | [`CARI_HESAP_HAREKETLERI`](../modules/02-cari-hareketler.md#cari_hesap_hareketleri) (`cha_evrak_tip` 63 sales, 0 purchase) |
| Sales and purchase orders | [`SIPARISLER`](../modules/06-siparis-ve-teklif.md#siparisler) |
| Quotation | [`VERILEN_TEKLIFLER`](../modules/06-siparis-ve-teklif.md#verilen_teklifler) |
| Purchase requisition | [`SATINALMA_TALEPLERI`](../modules/06-siparis-ve-teklif.md#satinalma_talepleri) |
| Installment due dates | [`CARI_HAREKET_ODEME_VADELERI`](../modules/02-cari-hareketler.md#cari_hareket_odeme_vadeleri), settlement of debits [`CARI_HAREKET_BORC_ALACAK_ESLEME`](../modules/02-cari-hareketler.md#cari_hareket_borc_alacak_esleme) |
| Checks and promissory notes | [`ODEME_EMIRLERI`](../modules/02-cari-hareketler.md#odeme_emirleri) |
| Cash and bank account cards | [`KASALAR`](../modules/07-kasa-ve-banka.md#kasalar), [`BANKALAR`](../modules/07-kasa-ve-banka.md#bankalar) |
| Accounting slips, trial balance | [`MUHASEBE_FISLERI`](../modules/08-muhasebe.md#muhasebe_fisleri), chart of accounts [`MUHASEBE_HESAP_PLANI`](../modules/08-muhasebe.md#muhasebe_hesap_plani) |
| Service and expense cards | [`HIZMET_HESAPLARI`](../modules/10-hizmet-masraf-demirbas.md#hizmet_hesaplari), [`MASRAF_HESAPLARI`](../modules/10-hizmet-masraf-demirbas.md#masraf_hesaplari) |
| Batch, lot and serial number | [`PARTILOT`](../modules/03-stok-kartlari.md#partilot), [`STOK_SERINO_TANIMLARI`](../modules/03-stok-kartlari.md#stok_serino_tanimlari), [`CIHAZ_HAREKETLERI`](../modules/12-dis-ticaret-ve-servis.md#cihaz_hareketleri) |
| Recipe (bill of materials) and work order | [`URUN_RECETELERI`](../modules/09-uretim.md#urun_receteleri), [`ISEMIRLERI`](../modules/09-uretim.md#isemirleri), [`URETIM_MALZEME_PLANLAMA`](../modules/09-uretim.md#uretim_malzeme_planlama) |
| Warehouse | [`DEPOLAR`](../modules/04-stok-hareketleri-ve-depo.md#depolar), inter-warehouse orders [`DEPOLAR_ARASI_SIPARISLER`](../modules/04-stok-hareketleri-ve-depo.md#depolar_arasi_siparisler) |
| Stock and account totals by period | [`STOK_HAREKETLERI_OZET`](../modules/04-stok-hareketleri-ve-depo.md#stok_hareketleri_ozet), [`CARI_HESAP_HAREKETLERI_OZET`](../modules/02-cari-hareketler.md#cari_hesap_hareketleri_ozet) |
| Color and size definitions | [`STOK_RENK_TANIMLARI`](../modules/03-stok-kartlari.md#stok_renk_tanimlari), [`STOK_BEDEN_TANIMLARI`](../modules/03-stok-kartlari.md#stok_beden_tanimlari) |
| Leave, payroll | [`PERSONEL_IZINLERI`](../modules/13-personel.md#personel_izinleri), [`PERSONEL_TAHAKKUKLARI`](../modules/13-personel.md#personel_tahakkuklari), [`PERSONEL_TAHAKKUK_OZETLERI`](../modules/13-personel.md#personel_tahakkuk_ozetleri) |
| Stock count | [`SAYIM_SONUCLARI`](../modules/04-stok-hareketleri-ve-depo.md#sayim_sonuclari) |
| Sales representative | [`CARI_PERSONEL_TANIMLARI`](../modules/01-cari-hesaplar.md#cari_personel_tanimlari) (payroll employees [`PERSONELLER`](../modules/13-personel.md#personeller)) |
| E-invoice number and unique ID (ETTN) | [`E_FATURA_DETAYLARI`](../modules/11-e-belge.md#e_fatura_detaylari) |
| Invoice a return invoice is based on | [`EBELGE_EVRAK_HAREKETLERI`](../modules/11-e-belge.md#ebelge_evrak_hareketleri) |
| Description lines at the foot of documents | [`EVRAK_ACIKLAMALARI`](../modules/06-siparis-ve-teklif.md#evrak_aciklamalari) |
| Program user | [`KULLANICILAR`](../modules/14-genel-tanimlar.md#kullanicilar) |
| Exchange rate | [`DOVIZ_KURLARI`](../modules/14-genel-tanimlar.md#doviz_kurlari), currency names [`KUR_ISIMLERI`](../modules/14-genel-tanimlar.md#kur_isimleri) |

## Field prefixes

In Mikro the fields of every table start with the table's own prefix. Knowing the prefix tells you which table a field in a query comes from.

| Prefix | Table | Prefix | Table |
|---|---|---|---|
| `cari_` | `CARI_HESAPLAR` | `sto_` | `STOKLAR` |
| `cari_per_` | `CARI_PERSONEL_TANIMLARI` | `sth_` | `STOK_HAREKETLERI` |
| `adr_` | `CARI_HESAP_ADRESLERI` | `bar_` | `BARKOD_TANIMLARI` |
| `mye_` | `CARI_HESAP_YETKILILERI` | `sfiyat_` | `STOK_SATIS_FIYAT_LISTELERI` |
| `cha_` | `CARI_HESAP_HAREKETLERI` | `sfl_` | `STOK_SATIS_FIYAT_LISTE_TANIMLARI` |
| `sck_` | `ODEME_EMIRLERI` | `dep_` | `DEPOLAR` |
| `odp_` | `ODEME_PLANLARI` | `sip_` | `SIPARISLER` |
| `kas_`, `ban_` | `KASALAR`, `BANKALAR` | `ssip_` | `DEPOLAR_ARASI_SIPARISLER` |
| `fis_`, `muh_` | `MUHASEBE_FISLERI`, `MUHASEBE_HESAP_PLANI` | `tkl_` | `VERILEN_TEKLIFLER` |
| `hiz_`, `his_` | `HIZMET_HESAPLARI`, `MASRAF_HESAPLARI` | `rec_`, `is_` | `URUN_RECETELERI`, `ISEMIRLERI` |

The `pro_` prefix is shared by `PROJELER`, `PROFORMA_SIPARISLER` and `PERSONEL_TAHAKKUK_OZETLERI`.

Less common prefixes: `cop_` installment due dates, `chk_` settlement, `egk_` document descriptions, `ebh_` additional e-document information, `prh_` promotion records, `sho_` and `cho_` period totals, `sdp_` warehouse settings of an item, `opg_` production delays.

## Document numbers

Orders, stock movements and account transactions have no separate header table in Mikro. Lines of the same document are brought together by type, series and sequence.

| Document | Fields read together |
|---|---|
| Stock document | `sth_tip`, `sth_cins`, `sth_normal_iade`, `sth_evraktip`, `sth_evrakno_seri`, `sth_evrakno_sira` |
| Account document | `cha_evrak_tip`, `cha_evrakno_seri`, `cha_evrakno_sira` |
| Order | `sip_tip`, `sip_cins`, `sip_evrakno_seri`, `sip_evrakno_sira` |
| Accounting slip | `fis_maliyil`, `fis_tarih`, `fis_tur`, `fis_sira_no` |

`sth_belge_no` and `cha_belge_no` hold the number printed on the document.

## Code lists

The meaning of codes marked `*` could not be verified in open sources; check them in your own data.

### `sth_tip`: direction of the stock movement

| Code | Meaning |
|---|---|
| 0 | Receipt |
| 1 | Issue |
| 2 | Transfer between warehouses |

### `sth_cins`: kind of stock movement

| Code | Meaning | Code | Meaning |
|---|---|---|---|
| 0 | Wholesale | 8 | Subcontracting * |
| 1 | Retail | 9 | Value difference |
| 2 | Foreign trade | 10 | Stock count |
| 3 | Stock reclassification | 11 | Opening * |
| 4 | Scrap, loss | 12 | Import and export * |
| 5 | Consumption, expense | 13 | Wholesale produce market (hal) * |
| 6 | Transfer | 16 | Produce broker (kabzımal) purchase |
| 7 | Production | 17 | Expense voucher (gider pusulası) |

### `sth_evraktip`: type of stock document

| Code | Meaning | Code | Meaning |
|---|---|---|---|
| 0 | Warehouse issue slip | 10 | Clearance from bonded warehouse |
| 1 | Outgoing delivery note | 11 | Transfer between bonded warehouses |
| 2 | Warehouse transfer slip | 12 | Warehouse receipt slip |
| 3 | Incoming invoice | 13 | Incoming delivery note |
| 4 | Outgoing invoice | 14 | Subcontracting receipt and issue slip |
| 5 | Allocation of import expenses | 15 | Inter-warehouse sales slip |
| 6 | Stock reclassification slip | 16 | Expense voucher (gider pusulası) |
| 7 | Production slip | 17 | Inter-warehouse transport slip |
| 8 | Inflation cost | 18 | Transfer to fixed assets |
| 9 | Additional cost allocation | | |

### `sth_normal_iade` and `cha_normal_Iade`

0 normal, 1 return. The direction shows who returned the goods to whom:

| Case | `sth_tip` | `sth_normal_iade` | `sth_evraktip` | `cha_evrak_tip` | `cha_tip` |
|---|---|---|---|---|---|
| Sales invoice | 1 | 0 | 4 | 63 | 0 |
| Purchase invoice | 0 | 0 | 3 | 0 | 1 |
| Return from a customer (goods come in) | 0 | 1 | 3 | 0 | 1 |
| Return to a vendor (goods go out) | 1 | 1 | 4 | 63 | 0 |

### `cha_tip` and `cha_tpoz`

- `cha_tip`: 0 debit, 1 credit.
- `cha_tpoz`: 0 open (posted to the customer/vendor account), 1 closed (paid at once; posted to an account such as cash or bank).

### `cha_cari_cins` and `cha_kasa_hizmet`: kind of account

| Code | Meaning | Code | Meaning |
|---|---|---|---|
| 0 | Customer/vendor | 5 | Expense |
| 1 | Account staff (representative) | 6 | G/L account * |
| 2 | Bank | 7 | Employee * |
| 3 | Service | 8 | Fixed asset * |
| 4 | Cash | | |

Higher codes are for accounts such as import files, contracts and credit cards *.

### `cha_evrak_tip`: type of account document (common ones)

| Code | Meaning | Code | Meaning |
|---|---|---|---|
| 0 | Purchase invoice | 34 | Incoming bank transfer |
| 1 | Collection receipt | 35 | Outgoing bank transfer |
| 2 | Cash receipt slip | 36 | Company promissory note paid through a bank |
| 3 | Promissory note receipt list | 37 | Cash expense slip |
| 4 | Check receipt list | 38 | Company check paid through a bank |
| 19 | Checks given as collateral | 57 | Transfer between customer/vendor accounts |
| 29 | Opening slip | 58 | Transfer between banks |
| 31 | Debit memo | 59 | Exchange difference transfer |
| 32 | Credit memo | 63 | Sales invoice |
| 33 | General transfer memo | 64 | Payment receipt |
| 65 | Cash payment slip | 110 | Transfer between cash accounts |

The list has more than 130 codes. This query shows the ones used in your own data:

```sql
SELECT cha_evrak_tip, cha_cinsi, cha_tip, COUNT(*) AS LINE_COUNT
FROM dbo.CARI_HESAP_HAREKETLERI
GROUP BY cha_evrak_tip, cha_cinsi, cha_tip
ORDER BY LINE_COUNT DESC;
```

### `cha_cinsi`: kind of account transaction (common ones)

| Code | Meaning | Code | Meaning |
|---|---|---|---|
| 0 | Cash | 10 | Late payment charge invoice * |
| 1 | Customer check | 11 | Exchange difference invoice * |
| 2 | Customer promissory note | 15 | Value difference invoice |
| 3 | Company check | 17 | Customer bank transfer |
| 4 | Company promissory note | 19 | Customer credit card |
| 5 | Debit/credit memo | 20 | Company bank transfer |
| 6 | Wholesale invoice | 22 | Company credit card |
| 7 | Retail invoice | 26 | Expense voucher (gider pusulası) |
| 8 | Service invoice | 35 | Produce broker (kabzımal) invoice |

### `cha_vade`: due date

It is an integer, not a date.

| Value | Meaning |
|---|---|
| 0 | Cash; the due date is the transaction date |
| Negative number | Term in days (`-30` = 30 days) |
| 19000101 and above | Due date in `YYYYMMDD` format |

In `sip_opno` and `sth_odeme_op` a small positive number is a plan number in [`ODEME_PLANLARI`](../modules/02-cari-hareketler.md#odeme_planlari).

### `sip_tip`: direction of the order

| Code | Meaning |
|---|---|
| 0 | Demand: order received from a customer |
| 1 | Supply: order placed with a vendor |

Some examples on the internet have these two codes reversed. Try them on a customer order you know.

### `sip_cins`: kind of order

| Code | Meaning |
|---|---|
| 0 | Normal |
| 1 | Consignment * |
| 2 | Proforma * |
| 3 | Foreign trade * |
| 4 | Subcontracting * |
| 5 | Internal consumption * |

### `sck_tip`: type of check, promissory note or payment record

| Code | Meaning | Code | Meaning |
|---|---|---|---|
| 0 | Customer check | 6 | Customer credit card |
| 1 | Customer promissory note | 7 | Company bank transfer |
| 2 | Company check | 9 | Company credit card |
| 3 | Company promissory note | 11 | Company letter of guarantee |
| 4 | Customer bank transfer | | |

### `sck_sonpoz` and `cha_sntck_poz`: status of a check or promissory note

| Code | Meaning | Code | Meaning |
|---|---|---|---|
| 0 | In portfolio | 6 | Unpaid, in portfolio * |
| 1 | Endorsed | 8 | In legal collection * |
| 2 | Sent for collection | 9 | Partly paid * |
| 3 | Given as collateral | 10 | Paid |
| 4 | Returned * | | |

### `fis_tur`: type of accounting slip

0 journal; 1 cash receipt, 2 cash payment, 3 opening, 4 closing *.

## Mikro's built-in functions

The database contains functions installed by the program. The names below appear in queries of open source projects. Parameters can differ by version, so check the definition in SQL Server Management Studio.

| Function | Returns |
|---|---|
| `fn_EldekiMiktar` | Quantity of an item in all warehouses |
| `fn_DepodakiMiktar` | Quantity of an item in one warehouse on a date |
| `fn_CariHesapAnaDovizBakiye` | Balance of a customer/vendor in the main currency |
| `fn_StokSatisFiyati` | Sales price of an item |
| `fn_SiparisNetTutar` | Net amount of an order line |
| `fn_VergiYuzde` | Rate for a tax index |
| `fn_KurBul` | Exchange rate on a date |
| `fn_DovizSembolu` | Symbol of a currency number |
| `fn_StokIsmi`, `fn_CarininIsminiBul` | Item or account name from its code |

These functions run separately for every row. In a report with thousands of rows it is much faster to calculate the total yourself; use the function to check the result.

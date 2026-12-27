[Türkçe](../README.md)

# Mikro Table Guide

A reference to the SQL Server database of Mikro ERP (Jump, Fly, v15, v16 and v17), a Turkish ERP system. 425 tables and 7,631 fields with their keys, types, descriptions and relationships. 2 more tables are listed by name and purpose.

> **Note:** The descriptions were prepared with the help of AI. This project is not official Mikro Yazılım documentation and may contain errors. Tables change by version and installation; check them on your own system before use.

**[Search tables, fields and ready-made queries](https://denizcankelle.github.io/mikro.tablo.rehberi/en/)** (works on phones too)

## Modules

| Module | Tables |
|---|---|
| [Customer/Vendor Accounts](modules/01-cari-hesaplar.md) | 11 |
| [Account Transactions and Payments](modules/02-cari-hareketler.md) | 7 |
| [Stock Cards](modules/03-stok-kartlari.md) | 24 |
| [Stock Movements and Warehouses](modules/04-stok-hareketleri-ve-depo.md) | 10 |
| [Prices and Commercial Terms](modules/05-fiyat-ve-kosullar.md) | 8 |
| [Orders and Quotations](modules/06-siparis-ve-teklif.md) | 7 |
| [Cash, Bank and Loans](modules/07-kasa-ve-banka.md) | 7 |
| [Accounting](modules/08-muhasebe.md) | 7 |
| [Production](modules/09-uretim.md) | 12 |
| [Services, Expenses and Fixed Assets](modules/10-hizmet-masraf-demirbas.md) | 6 |
| [E-Documents](modules/11-e-belge.md) | 2 |
| [Foreign Trade, Service and Maintenance](modules/12-dis-ticaret-ve-servis.md) | 7 |
| [Personnel and Payroll](modules/13-personel.md) | 9 |
| [Companies, Users and General Definitions](modules/14-genel-tanimlar.md) | 26 |
| [Other Tables](modules/15-diger-tablolar.md) | 81 |
| [Human Resources and Training](modules/16-insan-kaynaklari-ve-egitim.md) | 58 |
| [Rentals, Shopping Malls and Fuel Stations](modules/17-kira-avm-ve-istasyon.md) | 28 |
| [Additional Production, Maintenance and Service Tables](modules/18-uretim-bakim-ve-servis-ek.md) | 29 |
| [Additional Accounting, Tax and IFRS Tables](modules/19-muhasebe-vergi-ve-ufrs-ek.md) | 37 |
| [Additional Sales, Inventory and System Tables](modules/20-satis-stok-ve-sistem-ek.md) | 51 |

Each table shows its main fields, not all of them. You can get the full list of your own database with the [schema query](../dogrulama/semayi-listele.sql).

## Other files

- [List of all tables](https://denizcankelle.github.io/mikro.tablo.rehberi/en/tablolar.html): a separate page for each table
- [Changes](CHANGELOG.md)
- [Quick start: most used tables, field prefixes and code lists](guide/tables.md)
- [Versions and databases](guide/versions.md): main and company databases, the key difference between v15 and v16, system fields
- [Ready-made reports](reports/README.md): aging, balances and statement, stock, open orders, monthly sales, sales by representative, slow-moving stock, checks and notes, cash and bank, trial balance, work order progress, profitability, inventory turnover, purchasing performance, VAT check
- How to: [Mikro: customer and vendor balance query](https://denizcankelle.github.io/erp.tablo.rehberi/en/nasil/mikro-cari-bakiye.html), [Mikro: which table holds sales invoice lines?](https://denizcankelle.github.io/erp.tablo.rehberi/en/nasil/mikro-satis-faturasi-satirlari.html), [Mikro: how is the stock quantity calculated?](https://denizcankelle.github.io/erp.tablo.rehberi/en/nasil/mikro-stok-miktari.html)
- [Table relationships](guide/relations.md) ([view on the site](https://denizcankelle.github.io/erp.tablo.rehberi/en/sema/mikro.html))
- [Common mistakes](guide/common-mistakes.md): cash invoices, the due date field, warehouse quantities, returns, the VAT index
- [Checking against your own system](../dogrulama/README.md) (in Turkish)

Search and table equivalents across all programs: [ERP Table Guide](https://denizcankelle.github.io/erp.tablo.rehberi/en/)

AI tools such as Claude can read table and field names straight from this guide: [AI connection (MCP)](https://github.com/denizcankelle/erp.tablo.rehberi/blob/main/mcp/README.md#english)

## Turkish terms

| Turkish | Meaning |
|---|---|
| Cari hesap | Customer/vendor account; one card can be both |
| Evrak, fiş | Document, slip |
| İrsaliye | Delivery note that legally accompanies goods |
| Çek, senet | Check, promissory note |
| Kasa | Cash account |
| KDV, tevkifat | VAT, VAT withholding |
| ÖTV (OTV), ÖİV (OIV) | Special consumption tax, special communication tax |
| e-Fatura, e-Arşiv, e-İrsaliye | E-invoice, e-archive invoice, e-delivery note |
| ETTN | Unique ID of an e-document |

## Reading notes

- The meaning of fields marked `*` and types shown as `-` could not be verified in open sources. Check them in your own database before use.
- Every field name was checked in at least one public source: about a third in openly licensed projects, the rest in public projects without a stated license.
- Types are SQL Server types. Some were inferred from the field name and similar fields. Lengths are not given; text lengths vary by version.
- Field names follow v16 and later. In v15 there are number fields instead of `Guid` and `_uid` fields; see [versions](guide/versions.md).
- Upper and lower case are mixed in field names (such as `cha_normal_Iade`). This is not a problem in a usual SQL Server installation.
- Example queries only read data.

## Sources

Table and field names were compared with these openly licensed projects. The descriptions were written for this guide; no text or code was taken from the sources.

- [Retrosero/mikro_sync](https://github.com/Retrosero/mikro_sync), MIT: account, stock, movement, price and check/note fields (v15)
- [ahmetdeveci3112-crypto/mikro-erp-sql-rehberi](https://github.com/ahmetdeveci3112-crypto/mikro-erp-sql-rehberi), MIT
- [gulmezeren2-byte/erp-report-engine](https://github.com/gulmezeren2-byte/erp-report-engine), MIT
- [trendsenfoni/b4b-server](https://github.com/trendsenfoni/b4b-server), Apache 2.0: order fields
- [thisisalitek/baharoglu](https://github.com/thisisalitek/baharoglu) and [mrteksoftwares/baharoglu2026](https://github.com/mrteksoftwares/baharoglu2026), MIT

The field names and types of 293 tables come from the list of Mikro tables published on the [RaporZone](https://mikro.raporzone.com/tablolar/) website. No description text was taken from the site; the descriptions were written for this guide from the field names.

Names not found in these projects were looked up in other public projects. The meaning of codes was compared with how those projects use them; the ones that could not be verified are marked `*`. Mikro's own documentation was not used as a source.

## Contributing

If you see a missing or wrong description, fill in the [correction form](https://github.com/denizcankelle/mikro.tablo.rehberi/issues/new?template=fix-description.yml) or open a pull request. Do not share real company data, passwords or connection details, and do not copy text from Mikro's documentation. English texts are in `ceviri/en.json`; after a change run `python arac/veri_uret.py`, `python arac/en_uret.py`, `python arac/sayfa_uret.py` and `python arac/denetle.py` in that order.

## License

[Apache 2.0](../LICENSE). Notices are in [NOTICE](../NOTICE).

Mikro, Mikro Jump and Mikro Fly are trademarks of Mikro Yazılım. This project is not affiliated with Mikro Yazılım.

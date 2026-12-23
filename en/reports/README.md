# Ready-Made Reports

[← Home](../README.md) · [Türkçe](../../mikro/raporlar/README.md)

| Report | What it shows |
|---|---|
| [Receivables aging](01-cari-yaslandirma.sql) | Open receivables by due date in 30/60/90 day buckets |
| [Account balances](02-cari-bakiyeleri.sql) | Debit, credit and balance of customers and vendors |
| [Stock status](03-stok-durumu.sql) | Quantity on hand by warehouse |
| [Open sales orders](04-acik-satis-siparisleri.sql) | Undelivered customer orders and delays |
| [Open purchase orders](05-acik-satinalma-siparisleri.sql) | Vendor orders not yet received and delays |
| [Monthly sales](06-aylik-satis.sql) | Sales, returns and net sales by month |
| [Best-selling items](07-en-cok-satan-urunler.sql) | Top 50 items by quantity and amount, net of returns |
| [Slow-moving stock](08-hareketsiz-stok.sql) | Items with no issue for a long time |
| [Check and promissory note portfolio](09-cek-senet-portfoyu.sql) | Open customer checks and notes, their due date and where they are held |
| [Cash and bank balances](10-kasa-ve-banka-bakiyeleri.sql) | Amounts in, out and remaining on cash and bank accounts |
| [Trial balance](11-mizan.sql) | Debit, credit and balance by G/L account |
| [Items below minimum stock](12-en-az-stok-altindakiler.sql) | Items under their minimum stock and orders on the way |
| [Account statement](13-cari-ekstre.sql) | Opening balance, transactions and running balance of one account |
| [Sales by representative](14-temsilci-satislari.sql) | Sales, returns and number of customers by sales representative |
| [Delivery notes not invoiced](15-faturalanmamis-irsaliyeler.sql) | Outgoing and incoming delivery notes with no invoice, and days waiting |
| [Company check payment schedule](16-firma-cek-odeme-takvimi.sql) | Our own checks and promissory notes payable by month |
| [Last purchase and sales price](17-son-alis-ve-satis-fiyati.sql) | Last purchase price compared with the list sales price |
| [Work order progress](18-is-emri-ilerleme.sql) | Planned and completed quantity by operation on active work orders |
| [Item profitability](19-urun-karliligi.sql) | Net sales, cost, profit and margin by item |
| [Inventory turnover](20-stok-devir-hizi.sql) | Issues divided by average stock, and days on hand |
| [Purchasing performance](21-satinalma-performansi.sql) | On-time delivery, delay and fill rate by vendor |
| [VAT check](22-kdv-kontrolu.sql) | Stock lines that match no known VAT rate |

## Before you run them

- The queries are written for **SQL Server (T-SQL)** and run in the company database, for example `MikroDB_V16_FIRMA`. Select your database with `USE` first.
- Change dates and similar values in the `DECLARE` line at the top of each query.
- The queries use v16 and later names. Except for the report on delivery notes not invoiced, they use no `Guid` fields, so they rely on the same fields in v15; they have not been tested on v15.
- If the company uses a separate database for each fiscal year, a report sees only the year you are connected to. Balances from the previous year come through the opening slip.
- If one database holds several companies or branches, filter with fields such as `cha_firmano`, `cha_subeno`, `sth_firmano` and `sth_subeno`.
- TRY amounts use the exchange rate on the transaction (`cha_d_kur`, `sth_har_doviz_kuru`). To see a foreign currency account in its own currency, do not multiply by the rate, and group by `cha_d_cins`.
- The queries only read data.
- They were tested with made-up data on DuckDB, not on a real Mikro system. Do not rely on a result before comparing it with Mikro's own account balance, inventory, order and trial balance reports.

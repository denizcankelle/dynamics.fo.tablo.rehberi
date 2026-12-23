# Reports

[← Home](../README.md)

| Report | What it shows |
|---|---|
| [Customer aging](01-musteri-yaslandirma.sql) | Open receivables by days overdue: 30/60/90 |
| [Open vendor items](02-satici-acik-kalemler.sql) | Invoices to pay, due date and delay |
| [Customer and vendor balances](03-cari-bakiye.sql) | Current balances from open items |
| [Trial balance](04-mizan.sql) | Opening balance, debit, credit and closing balance by main account |
| [Account transactions](05-muavin.sql) | Voucher lines of a main account |
| [Stock on hand](06-stok-durumu.sql) | Physical, reserved, available quantity and value by warehouse |
| [Open sales orders](07-acik-satis-siparisleri.sql) | Order lines not yet delivered |
| [Open purchase orders](08-acik-satinalma-siparisleri.sql) | Order lines not yet received |
| [Monthly sales](09-aylik-satis.sql) | Sales, returns and net sales by month |
| [Best-selling items](10-en-cok-satan-urunler.sql) | Quantity and amount net of returns |
| [Slow-moving stock](11-hareketsiz-stok.sql) | Items with no issue for a long time |
| [Open production orders](12-acik-uretim-emirleri.sql) | Scheduled, started and remaining quantity, delay |
| [Tax summary](13-vergi-ozeti.sql) | Tax base and tax by month and tax code |
| [Net value of fixed assets](14-duran-varlik-degeri.sql) | Total of transactions by asset and book |
| [Bank balances](15-banka-bakiyeleri.sql) | Balances of bank accounts on a date |
| [Customer contact list](16-musteri-iletisim.sql) | Main address, phone and email of customers |
| [Item profitability](17-urun-karliligi.sql) | Net sales, cost, profit and margin by item |
| [Inventory turnover](18-stok-devir-hizi.sql) | Issues divided by average stock, and days on hand |
| [Purchasing performance](19-satinalma-performansi.sql) | On-time delivery, delay and fill rate by vendor |
| [VAT check](20-kdv-kontrolu.sql) | Differences between recorded VAT and VAT calculated from the rate |

## Before you run them

- The queries are for **SQL Server** (T-SQL). They also work with the same names on Synapse Link or Fabric, for the tables you export.
- Replace `usmf` with your own company code. Company codes: `SELECT ID, NAME FROM DATAAREA`.
- Change the dates in the `p` section at the top of each query.
- If you use more than one data partition, add a `PARTITION` filter.
- You cannot connect directly to the production database: [how to reach the data](../guide/tables.md#how-to-reach-the-data).
- On large databases, try a short date range first. The queries only read data.
- The queries were tested with made-up data, not on a real database.

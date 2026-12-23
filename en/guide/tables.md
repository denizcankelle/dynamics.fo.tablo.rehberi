# Most Used Tables and Codes

[← Home](../README.md)

## Where to start

| Looking for | Table |
|---|---|
| Customer, vendor | [`CustTable`](../modules/04-musteri.md#custtable), [`VendTable`](../modules/05-satici.md#vendtable); names in [`DirPartyTable`](../modules/22-kurulus-adres.md#dirpartytable) |
| Address, phone, email | [`LogisticsPostalAddress`](../modules/22-kurulus-adres.md#logisticspostaladdress), [`LogisticsElectronicAddress`](../modules/22-kurulus-adres.md#logisticselectronicaddress) |
| Item, product name | [`InventTable`](../modules/13-urun.md#inventtable), [`EcoResProductTranslation`](../modules/13-urun.md#ecoresproducttranslation) |
| On-hand inventory | [`InventSum`](../modules/14-stok.md#inventsum), dimensions [`InventDim`](../modules/14-stok.md#inventdim) |
| Inventory transactions | [`InventTrans`](../modules/14-stok.md#inventtrans), origin [`InventTransOrigin`](../modules/14-stok.md#inventtransorigin) |
| Sales order | [`SalesTable`](../modules/09-satis.md#salestable), [`SalesLine`](../modules/09-satis.md#salesline) |
| Customer invoice, packing slip | [`CustInvoiceJour`](../modules/04-musteri.md#custinvoicejour), [`CustInvoiceTrans`](../modules/04-musteri.md#custinvoicetrans), [`CustPackingSlipJour`](../modules/09-satis.md#custpackingslipjour) |
| Purchase order | [`PurchTable`](../modules/12-satinalma.md#purchtable), [`PurchLine`](../modules/12-satinalma.md#purchline) |
| Vendor invoice, product receipt | [`VendInvoiceJour`](../modules/05-satici.md#vendinvoicejour), [`VendInvoiceTrans`](../modules/05-satici.md#vendinvoicetrans), [`VendPackingSlipJour`](../modules/12-satinalma.md#vendpackingslipjour) |
| Subledger transactions, open items | [`CustTrans`](../modules/04-musteri.md#custtrans), [`CustTransOpen`](../modules/04-musteri.md#custtransopen), [`VendTrans`](../modules/05-satici.md#vendtrans), [`VendTransOpen`](../modules/05-satici.md#vendtransopen) |
| Which payment settled which invoice? | [`CustSettlement`](../modules/04-musteri.md#custsettlement), [`VendSettlement`](../modules/05-satici.md#vendsettlement) |
| Ledger entries | [`GeneralJournalEntry`](../modules/01-genel-muhasebe.md#generaljournalentry), [`GeneralJournalAccountEntry`](../modules/01-genel-muhasebe.md#generaljournalaccountentry) |
| Journals | [`LedgerJournalTable`](../modules/01-genel-muhasebe.md#ledgerjournaltable), [`LedgerJournalTrans`](../modules/01-genel-muhasebe.md#ledgerjournaltrans) |
| Chart of accounts, financial dimensions | [`MainAccount`](../modules/01-genel-muhasebe.md#mainaccount), [`DimensionAttributeValueCombination`](../modules/02-boyut.md#dimensionattributevaluecombination) |
| Tax | [`TaxTrans`](../modules/07-vergi.md#taxtrans), [`TaxTable`](../modules/07-vergi.md#taxtable) |
| Bank | [`BankAccountTable`](../modules/06-banka.md#bankaccounttable), [`BankAccountTrans`](../modules/06-banka.md#bankaccounttrans) |
| Production order, BOM | [`ProdTable`](../modules/16-uretim.md#prodtable), [`BOMTable`](../modules/16-uretim.md#bomtable), [`BOM`](../modules/16-uretim.md#bom), [`BOMVersion`](../modules/16-uretim.md#bomversion) |
| Planned orders | [`ReqPO`](../modules/17-planlama.md#reqpo), [`ReqTrans`](../modules/17-planlama.md#reqtrans) |
| Warehouse work, load, shipment | [`WHSWorkTable`](../modules/15-depo.md#whsworktable), [`WHSLoadTable`](../modules/15-depo.md#whsloadtable), [`WHSShipmentTable`](../modules/15-depo.md#whsshipmenttable) |
| Fixed assets | [`AssetTable`](../modules/08-duran-varlik.md#assettable), [`AssetBook`](../modules/08-duran-varlik.md#assetbook), [`AssetTrans`](../modules/08-duran-varlik.md#assettrans) |
| Projects | [`ProjTable`](../modules/18-proje.md#projtable), [`ProjEmplTrans`](../modules/18-proje.md#projempltrans), [`ProjCostTrans`](../modules/18-proje.md#projcosttrans), [`ProjItemTrans`](../modules/18-proje.md#projitemtrans) |
| Companies | [`CompanyInfo`](../modules/22-kurulus-adres.md#companyinfo), [`DataArea`](../modules/22-kurulus-adres.md#dataarea) |
| Users, change log | [`UserInfo`](../modules/23-sistem.md#userinfo), [`SysDataBaseLog`](../modules/23-sistem.md#sysdatabaselog) |

## How to reach the data

In the cloud version you cannot connect to the production database with SQL. You find the same table and field names in these places:

- **Azure Synapse Link or the Microsoft Fabric link:** the tables you select are copied to a data lake and you query them there.
- **Bring your own database (BYOD):** data entities are exported, not tables, so names differ.
- **Sandbox (UAT) environment:** SQL Server Management Studio can be used with temporary access.
- **Development environments and on-premises installations:** connect directly to the `AxDB` database.
- **Dynamics AX 2012:** most main tables have the same names and most of the queries work there too. Tables of newer modules are missing.

## Basic concepts

### Company: `DataAreaId`

Company-specific tables carry the four-letter company code in `DataAreaId` (for example `usmf`). Without a filter you get the records of all companies, and joins must match it too. Product, party, address, ledger entry and main account tables are shared and do not have this column. Each table page says which kind it is.

### Links by `RecId` and by code

Every table has a `RecId`, which is the primary key. Older tables are linked by code (`SalesLine.SalesId`, `CustTrans.AccountNum`), newer ones by `RecId` (`GeneralJournalAccountEntry.GeneralJournalEntry`).

### Where is the name?

Customer and vendor records do not hold the name. `Party` points to [`DirPartyTable`](../modules/22-kurulus-adres.md#dirpartytable), where the name is in `Name`. The product name is not in [`InventTable`](../modules/13-urun.md#inventtable) either, but in [`EcoResProductTranslation`](../modules/13-urun.md#ecoresproducttranslation) by language:

```sql
SELECT i.ItemId, c.Name
FROM InventTable i
LEFT JOIN EcoResProductTranslation c ON c.Product = i.Product AND c.LanguageId = 'tr'
WHERE i.DataAreaId = 'usmf';
```

### Inventory dimensions

Site, warehouse, location, batch, serial, color and size are not stored one by one but as a single number, `InventDimId`. [`InventDim`](../modules/14-stok.md#inventdim) gives its meaning.

### Ledger account and financial dimensions

`LedgerDimension` points to the combination of account and dimensions ([`DimensionAttributeValueCombination`](../modules/02-boyut.md#dimensionattributevaluecombination)). `DefaultDimension` holds only dimensions ([`DimensionAttributeValueSet`](../modules/02-boyut.md#dimensionattributevalueset)). On ledger lines the main account is also in `MainAccount` and the readable text in `LedgerAccount`.

### Amount names

Fields ending in `MST` are in the company currency, fields ending in `Cur` in the transaction currency. Fields with `Reporting` are in the reporting currency.

### Empty values

An empty date is stored as `1900-01-01`, empty text as `''` and an empty link as `0`. `NULL` is hardly ever used.

## Code lists

### `SalesTable.SalesStatus`, `SalesLine.SalesStatus`: sales status

| Code | Meaning |
|---|---|
| 0 | None |
| 1 | Open order (Backorder) |
| 2 | Delivered |
| 3 | Invoiced |
| 4 | Canceled |

`PurchStatus` in purchasing uses the same numbers; 2 means received.

### `SalesTable.SalesType`: order type

| Code | Meaning |
|---|---|
| 0 | Journal (draft) |
| 2 | Subscription |
| 3 | Sales order |
| 4 | Returned order |
| 6 | Item requirements |

### `InventTrans.StatusIssue` and `StatusReceipt`: inventory transaction status *

| Code | Issue (`StatusIssue`) | Receipt (`StatusReceipt`) |
|---|---|---|
| 0 | Not an issue | Not a receipt |
| 1 | Sold (invoiced) | Purchased (invoiced) |
| 2 | Deducted (shipped) | Received |
| 3 | Picked | Registered |
| 4 | Reserved physical | Arrived |
| 5 | Reserved ordered | Ordered |
| 6 | On order | Quotation |
| 7 | Quotation | |

### `InventTransOrigin.ReferenceCategory`: origin of the transaction

| Code | Meaning | Code | Meaning |
|---|---|---|---|
| 0 | Sales order | 9 | BOM line |
| 2 | Production | 10 | BOM |
| 3 | Purchase order | 12 | Project |
| 4 | Transaction | 13 | Counting |
| 5 | Inventory adjustment | 15 | Quarantine order |
| 6 | Transfer journal | 20 | Fixed assets |
| 7 | Weighted average closing | 21 | Transfer order shipment |
| 8 | Production line | | |

### `ProdTable.ProdStatus`: production order status

| Code | Meaning |
|---|---|
| 0 | Created |
| 1 | Estimated |
| 2 | Scheduled |
| 3 | Released |
| 4 | Started |
| 5 | Reported as finished |
| 7 | Ended |

### `CustTrans.TransType`, `VendTrans.TransType`, `BankAccountTrans.LedgerTransType`

| Code | Meaning | Code | Meaning |
|---|---|---|---|
| 0 | None | 8 | Customer |
| 1 | Transfer | 9 | Currency revaluation |
| 2 | Sales order | 12 | Fixed assets |
| 3 | Purchase order | 13 | Collection letter |
| 4 | Inventory | 14 | Vendor |
| 5 | Production | 15 | Payment |
| 6 | Project | 16 | Sales tax |
| 7 | Interest | 17 | Bank |

### `LedgerJournalTrans.AccountType`: account type of a journal line

| Code | Meaning |
|---|---|
| 0 | Ledger |
| 1 | Customer |
| 2 | Vendor |
| 3 | Project |
| 5 | Fixed assets |
| 6 | Bank |

The numbers come from Microsoft's AX 2012 reference pages and stayed the same in Finance & Operations. The list marked with `*` could not be verified there. You can see the codes of any other field in your own system with this query:

```sql
SELECT t.NAME, v.ENUMVALUE, v.NAME AS KOD
FROM ENUMIDTABLE t
JOIN ENUMVALUETABLE v ON v.ENUMID = t.ID
WHERE t.NAME = 'SalesStatus'
ORDER BY v.ENUMVALUE;
```

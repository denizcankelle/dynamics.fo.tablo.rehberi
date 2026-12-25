[Türkçe](../README.md)

# Dynamics 365 Finance & Operations Table Guide

A reference for Microsoft Dynamics 365 Finance and Supply Chain Management (formerly Dynamics AX, Axapta), organized by module. 675 tables and 11,612 fields with their types, descriptions, codes and relations.

> **Note:** The descriptions were prepared with the help of AI. This project is not official Microsoft documentation and may contain errors. Tables vary by version and extensions; check your own system before relying on them.

**[Search tables, fields or ready-made queries](https://denizcankelle.github.io/dynamics.fo.tablo.rehberi/en/)** (works on phones too). Type your company code and the queries will use it.

Business Central (formerly Navision) is a different product with its own guide: [Business Central Table Guide](https://denizcankelle.github.io/dynamics.bc.tablo.rehberi/en/).

## Modules

| Module | Tables |
|---|---|
| [General Ledger](modules/01-genel-muhasebe.md) | 57 |
| [Financial Dimensions](modules/02-boyut.md) | 20 |
| [Budgeting](modules/03-butce.md) | 16 |
| [Accounts Receivable](modules/04-musteri.md) | 47 |
| [Accounts Payable](modules/05-satici.md) | 37 |
| [Cash and Bank](modules/06-banka.md) | 18 |
| [Tax](modules/07-vergi.md) | 24 |
| [Fixed Assets](modules/08-duran-varlik.md) | 19 |
| [Sales](modules/09-satis.md) | 31 |
| [Prices and Discounts](modules/10-fiyat.md) | 13 |
| [Sales and Marketing (CRM)](modules/11-crm.md) | 15 |
| [Procurement](modules/12-satinalma.md) | 27 |
| [Product Information](modules/13-urun.md) | 43 |
| [Inventory Management](modules/14-stok.md) | 39 |
| [Warehouse Management](modules/15-depo.md) | 47 |
| [Production](modules/16-uretim.md) | 48 |
| [Master Planning](modules/17-planlama.md) | 20 |
| [Project Management](modules/18-proje.md) | 37 |
| [Service and Asset Management](modules/19-servis.md) | 10 |
| [Human Resources and Expenses](modules/20-insan-kaynaklari.md) | 16 |
| [Retail and Commerce](modules/21-perakende.md) | 32 |
| [Organization, Address and Currency](modules/22-kurulus-adres.md) | 33 |
| [System, Security and Workflow](modules/23-sistem.md) | 26 |

## Other pages

- [List of all tables](https://denizcankelle.github.io/dynamics.fo.tablo.rehberi/en/tablolar.html): a separate page for each table
- [Quick start: most used tables, how to reach the data, basic concepts and code lists](guide/tables.md)
- [Reports](reports/README.md): aging, balances, trial balance, account transactions, stock, open orders, monthly sales, slow-moving stock, production, tax, fixed assets, bank, profitability, inventory turnover, purchasing performance, VAT check
- How to: [Dynamics 365 F&O (AX): open sales orders query](https://denizcankelle.github.io/erp.tablo.rehberi/en/nasil/dynamics-365-fo-acik-siparisler.html), [Dynamics 365 F&O (AX): customer balance query](https://denizcankelle.github.io/erp.tablo.rehberi/en/nasil/dynamics-365-fo-musteri-bakiyesi.html), [Dynamics 365 F&O (AX): which table holds on-hand inventory?](https://denizcankelle.github.io/erp.tablo.rehberi/en/nasil/dynamics-365-fo-stok-miktari.html)
- [Table relations](guide/relations.md) ([view on the site](https://denizcankelle.github.io/erp.tablo.rehberi/en/sema/dynamics-365-fo.html))
- [Common mistakes](guide/common-mistakes.md)
- [Checking against your own system](../dogrulama/README.md) (Turkish)
- [Version and changes](CHANGELOG.md)

Search across all programs and table equivalents: [ERP Table Guide](https://denizcankelle.github.io/erp.tablo.rehberi/en/)

AI tools such as Claude can read table and field names straight from this guide: [AI connection (MCP)](https://github.com/denizcankelle/erp.tablo.rehberi/blob/main/mcp/README.md#english)

## Reading notes

- **Names:** table and field names are written as in the application. In SQL they mostly appear in capitals (`SALESTABLE`); SQL Server does not distinguish case.
- **Company:** only company-specific tables have `DataAreaId`; each table page says so.
- **System fields:** `RecId`, `Partition` and `RecVersion` are in every table. `CreatedDateTime`, `CreatedBy`, `ModifiedDateTime` and `ModifiedBy` exist where they are enabled.
- **Fields without a description:** for some tables, rarely used fields are listed by name only in a note.
- **Not included:** country-specific fields and tables (such as `_IN`, `_BR`, `_RU`), temporary tables, data entities and partner extensions. The source has 6,023 tables; the most used ones were selected here.
- **`*` mark:** well-known information that could not be verified in the source. In 15 tables (such as `HcmWorker`, `UnitOfMeasure`, `UserInfo`) the fields are listed briefly with this mark.
- "Company currency" is Microsoft's accounting currency (`MST`), "lot ID" is `InventTransId`, and "party" is the shared person or organization record.
- The sample queries are for SQL Server and only read data.

## How it was prepared

Tables, fields, types and related tables were read by a script from the Finance & Operations definitions in Microsoft's Common Data Model repository. The relation rows use target tables named in that source; the linking field was matched by field name and key field. Code numbers come from reference pages on Microsoft Learn. The reports were run with made-up data on DuckDB (translated from T-SQL) and the results were compared with values worked out by hand.

## Sources

- [microsoft/CDM](https://github.com/microsoft/CDM), `schemaDocuments/core/operationsCommon` (`dd21d715`, January 2025), Creative Commons Attribution 4.0: table and field names, types, related tables
- [Microsoft Learn, AX 2012 enum reference](https://learn.microsoft.com/previous-versions/dynamics/ax-2012/reference/): code numbers

The descriptions were written for this guide; no description text was taken from the source.

## Contributing

If you see a missing or wrong description, fill in the [correction form](https://github.com/denizcankelle/dynamics.fo.tablo.rehberi/issues/new?template=fix-description.yml) or open a pull request. Do not share real company data, passwords or connection details, and do not copy text from Microsoft documentation. The English texts are in `ceviri/en.json`; after a change, run `python arac/veri_uret.py`, `python arac/en_uret.py`, `python arac/sayfa_uret.py` and `python arac/denetle.py` in this order. GitHub runs the same check automatically.

## License

[Apache 2.0](../LICENSE). Names and relations taken from the source are under CC BY 4.0; notices are in the [NOTICE](../NOTICE) file.

Microsoft, Dynamics 365, Dynamics AX, Azure and SQL Server are trademarks of Microsoft Corporation. This project is not affiliated with Microsoft.

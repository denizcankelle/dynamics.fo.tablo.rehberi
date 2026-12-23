# Table Relations

[← Home](../README.md)

There are no foreign keys in the database; relations are defined in the application. When you join company-specific tables, match `DataAreaId` too.

## Sales

```mermaid
erDiagram
    DirPartyTable ||--o{ CustTable : "Party"
    CustTable ||--o{ SalesTable : "CustAccount"
    SalesTable ||--o{ SalesLine : "SalesId"
    InventTable ||--o{ SalesLine : "ItemId"
    SalesTable ||--o{ CustPackingSlipJour : "SalesId"
    CustPackingSlipJour ||--o{ CustPackingSlipTrans : "PackingSlipId"
    SalesTable ||--o{ CustInvoiceJour : "SalesId"
    CustInvoiceJour ||--o{ CustInvoiceTrans : "InvoiceId"
    CustTable ||--o{ CustTrans : "AccountNum"
    CustTrans ||--o{ CustTransOpen : "RefRecId"
    CustTrans ||--o{ CustSettlement : "TransRecId"
```

[`CustInvoiceTrans`](../modules/04-musteri.md#custinvoicetrans) and [`CustInvoiceJour`](../modules/04-musteri.md#custinvoicejour) are joined on four fields: `SalesId`, `InvoiceId`, `InvoiceDate` and `numberSequenceGroup`, plus the company.

## Purchasing

```mermaid
erDiagram
    DirPartyTable ||--o{ VendTable : "Party"
    VendTable ||--o{ PurchTable : "OrderAccount"
    PurchTable ||--o{ PurchLine : "PurchId"
    PurchTable ||--o{ VendPackingSlipJour : "PurchId"
    VendPackingSlipJour ||--o{ VendPackingSlipTrans : "PackingSlipId"
    PurchTable ||--o{ VendInvoiceJour : "PurchId"
    VendInvoiceJour ||--o{ VendInvoiceTrans : "InvoiceId"
    VendTable ||--o{ VendTrans : "AccountNum"
    VendTrans ||--o{ VendTransOpen : "RefRecId"
```

## General ledger

```mermaid
erDiagram
    CompanyInfo ||--|| Ledger : "PrimaryForLegalEntity"
    LedgerChartOfAccounts ||--o{ Ledger : "ChartOfAccounts"
    LedgerChartOfAccounts ||--o{ MainAccount : "LedgerChartOfAccounts"
    Ledger ||--o{ GeneralJournalEntry : "Ledger"
    GeneralJournalEntry ||--o{ GeneralJournalAccountEntry : "GeneralJournalEntry"
    MainAccount ||--o{ GeneralJournalAccountEntry : "MainAccount"
    DimensionAttributeValueCombination ||--o{ GeneralJournalAccountEntry : "LedgerDimension"
    SubledgerVoucherGeneralJournalEntry }o--|| GeneralJournalEntry : "GeneralJournalEntry"
    LedgerJournalTable ||--o{ LedgerJournalTrans : "JournalNum"
```

## Products and inventory

```mermaid
erDiagram
    EcoResProduct ||--o{ InventTable : "Product"
    EcoResProduct ||--o{ EcoResProductTranslation : "Product"
    InventTable ||--o{ InventSum : "ItemId"
    InventDim ||--o{ InventSum : "InventDimId"
    InventTable ||--o{ InventTrans : "ItemId"
    InventTransOrigin ||--o{ InventTrans : "InventTransOrigin"
    InventDim ||--o{ InventTrans : "InventDimId"
    InventSite ||--o{ InventLocation : "InventSiteId"
    InventLocation ||--o{ WMSLocation : "inventLocationId"
```

## Production

```mermaid
erDiagram
    InventTable ||--o{ BOMVersion : "ItemId"
    BOMTable ||--o{ BOMVersion : "BOMId"
    BOMTable ||--o{ BOM : "BOMId"
    RouteTable ||--o{ Route : "RouteId"
    InventTable ||--o{ ProdTable : "ItemId"
    ProdTable ||--o{ ProdBOM : "ProdId"
    ProdTable ||--o{ ProdRoute : "ProdId"
    ProdTable ||--o{ ProdCalcTrans : "TransRefId"
```

To go from a document line to its inventory transactions use `InventTransId` (lot ID): `SalesLine.InventTransId` → `InventTransOrigin.InventTransId`, then `InventTrans.InventTransOrigin` = `InventTransOrigin.RecId`.

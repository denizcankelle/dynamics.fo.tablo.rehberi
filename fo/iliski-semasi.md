# Tablo İlişki Şeması

[← Ana sayfa](../README.md)

Veritabanında yabancı anahtar yoktur, ilişkiler uygulamada tanımlıdır. Şirkete özel tabloları bağlarken `DataAreaId` sütununu da eşitleyin.

## Satış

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

[`CustInvoiceTrans`](../moduller/04-musteri.md#custinvoicetrans) ile [`CustInvoiceJour`](../moduller/04-musteri.md#custinvoicejour) dört alanla bağlanır: `SalesId`, `InvoiceId`, `InvoiceDate` ve `numberSequenceGroup`; şirket ayrıca eşitlenir.

## Satınalma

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

## Muhasebe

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

## Ürün ve stok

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

## Üretim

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

Belge satırından stok hareketine giderken `InventTransId` (lot kimliği) kullanılır: `SalesLine.InventTransId` → `InventTransOrigin.InventTransId`, oradan `InventTrans.InventTransOrigin` = `InventTransOrigin.RecId`.

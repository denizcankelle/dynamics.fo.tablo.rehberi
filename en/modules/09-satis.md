# Sales

[← Home](../README.md) · [Türkçe](../../moduller/09-satis.md) · 31 tables

| Table | Description |
|---|---|
| [`SalesTable`](#salestable) | Sales order header |
| [`SalesLine`](#salesline) | Sales order lines |
| [`SalesQuotationTable`](#salesquotationtable) | Sales quotation header |
| [`SalesQuotationLine`](#salesquotationline) | Sales quotation lines |
| [`CustQuotationJour`](#custquotationjour) | Quotation documents sent |
| [`CustQuotationTrans`](#custquotationtrans) | Lines of a sent quotation |
| [`CustConfirmJour`](#custconfirmjour) | Order confirmations |
| [`CustConfirmTrans`](#custconfirmtrans) | Order confirmation lines |
| [`CustPackingSlipJour`](#custpackingslipjour) | Sales packing slip header |
| [`CustPackingSlipTrans`](#custpackingsliptrans) | Sales packing slip lines |
| [`CustPackingSlipSalesLink`](#custpackingslipsaleslink) | Link between packing slip and sales order |
| [`SalesParmTable`](#salesparmtable) | Header data of order posting |
| [`SalesParmLine`](#salesparmline) | Line data of order posting |
| [`SalesPool`](#salespool) | Sales order pools |
| [`SalesOrigin`](#salesorigin) | Sales origins |
| [`SalesParameters`](#salesparameters) | Sales parameters |
| [`SalesAgreementHeader`](#salesagreementheader) | Sales agreement header |
| [`SalesCarrier`](#salescarrier) | Carriers |
| [`SalesBasket`](#salesbasket) | Sales basket |
| [`SalesTableDelete`](#salestabledelete) | Voided sales orders |
| [`ReturnReasonCode`](#returnreasoncode) | Return reason codes |
| [`ReturnDispositionCode`](#returndispositioncode) | Return disposition codes |
| [`DlvMode`](#dlvmode) | Modes of delivery |
| [`DlvTerm`](#dlvterm) | Delivery terms |
| [`DlvReason`](#dlvreason) | Delivery reasons |
| [`CommissionSalesGroup`](#commissionsalesgroup) | Commission sales groups |
| [`CommissionSalesRep`](#commissionsalesrep) | Sales representatives earning commission |
| [`CommissionCalc`](#commissioncalc) | Commission calculation rules |
| [`CommissionTrans`](#commissiontrans) | Commission transactions |
| [`MCRHoldCodeTable`](#mcrholdcodetable) | Order hold codes |
| [`MCRHoldCodeTrans`](#mcrholdcodetrans) | Orders on hold |

## SalesTable

Sales order header

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `EInvoiceLineSpec`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LineDisc` | nvarchar |  | Line discount |
| `SalesId` | nvarchar |  | Sales ID |
| `AddressRefRecId` | bigint |  | Address record reference |
| `AddressRefTableId` | int |  | Address reference table ID |
| `AutoSummaryModuleType` | int |  | Auto summary module type |
| `BankCentralBankPurposeCode` | nvarchar |  | Bank central bank purpose code |
| `BankCentralBankPurposeText` | nvarchar |  | Bank central bank purpose text |
| `BankDocumentType` | int |  | Bank document type |
| `CashDisc` | nvarchar |  | Cash discount |
| `CashDiscBaseDate` | datetime |  | Cash discount base date |
| `CashDiscBaseDays` | int |  | Cash discount base days |
| `CashDiscPercent` | numeric |  | Cash discount percent |
| `CommissionGroup` | nvarchar |  | Commission group |
| `ContactPersonId` | nvarchar |  | Contact person ID |
| `CountyOrigDest` | nvarchar |  | County original destination |
| `CovStatus` | int |  | Coverage status |
| `CreditCardApprovalAmount` | numeric |  | Credit card approval amount |
| `CreditCardAuthorization` | nvarchar |  | Credit card authorization |
| `CreditCardAuthorizationError` | int |  | Credit card authorization error |
| `CreditCardCustRefId` | bigint |  | Credit card customer reference ID |
| `CreditNoteReasonCode` | bigint |  | Credit note reason code |
| `CurrencyCode` | nvarchar |  | Currency code |
| `CustAccount` | nvarchar |  | Customer account |
| `CustGroup` | nvarchar |  | Customer group |
| `CustInvoiceId` | nvarchar |  | Customer invoice ID |
| `CustomerRef` | nvarchar |  | Customer reference |
| `Deadline` | datetime |  | Deadline |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DeliveryDate` | datetime |  | Delivery date |
| `DeliveryDateControlType` | int |  | Delivery date control type |
| `DeliveryName` | nvarchar |  | Delivery name |
| `DeliveryPostalAddress` | bigint |  | Delivery postal address |
| `DirectDebitMandate` | bigint |  | Direct debit mandate |
| `DiscPercent` | numeric |  | Discount percent |
| `DlvMode` | nvarchar |  | Mode of delivery |
| `DlvReason` | nvarchar |  | Delivery reason |
| `DlvTerm` | nvarchar |  | Delivery terms |
| `DocumentStatus` | int |  | Document status |
| `EInvoiceAccountCode` | nvarchar |  | E-invoice account code |
| `Email` | nvarchar |  | Email |
| `EndDisc` | nvarchar |  | End discount |
| `EnterpriseNumber` | nvarchar |  | Enterprise number |
| `Estimate` | numeric |  | Estimate |
| `ExportReason` | nvarchar |  | Export reason |
| `FixedDueDate` | datetime |  | Fixed due date |
| `FixedExchRate` | numeric |  | Fixed exchange rate |
| `FreightSlipType` | int |  | Freight slip type |
| `FreightZone` | nvarchar |  | Freight zone |
| `GiroType` | int |  | Giro type |
| `InclTax` | int |  | Incl tax |
| `InterCompanyAllowIndirectCreation` | int |  | Intercompany allow indirect creation |
| `InterCompanyAllowIndirectCreationOrig` | int |  | Intercompany allow indirect creation original |
| `InterCompanyAutoCreateOrders` | int |  | Intercompany auto create orders |
| `InterCompanyCompanyId` | nvarchar |  | Intercompany company ID |
| `InterCompanyDirectDelivery` | int |  | Intercompany direct delivery |
| `InterCompanyDirectDeliveryOrig` | int |  | Intercompany direct delivery original |
| `InterCompanyOrder` | int |  | Intercompany order |
| `InterCompanyOrigin` | int |  | Intercompany origin |
| `InterCompanyOriginalCustAccount` | nvarchar |  | Intercompany original customer account |
| `InterCompanyOriginalSalesId` | nvarchar |  | Intercompany original sales ID |
| `InterCompanyPurchId` | nvarchar |  | Intercompany purchase ID |
| `InventLocationId` | nvarchar |  | Warehouse ID |
| `InventSiteId` | nvarchar |  | Site ID |
| `InvoiceAccount` | nvarchar |  | Invoice account (the party being invoiced) |
| `LanguageId` | nvarchar |  | Language ID |
| `Listcode` | int |  | EU sales list code |
| `ManualEntryChangepolicy` | bigint |  | Manual entry change policy |
| `MarkupGroup` | nvarchar |  | Markup group |
| `MatchingAgreement` | bigint |  | Matching agreement |
| `MCROrderStopped` | int |  | Order stopped |
| `MultiLineDisc` | nvarchar |  | Multi line discount |
| `NumberSequenceGroup` | nvarchar |  | Number sequence group |
| `OneTimeCustomer` | int |  | One time customer |
| `Payment` | nvarchar |  | Terms of payment |
| `PaymentSched` | nvarchar |  | Payment scheduled |
| `PaymMode` | nvarchar |  | Payment mode |
| `PaymSpec` | nvarchar |  | Payment spec |
| `PdsBatchAttribAutoRes` | int |  | Batch attribute automatic reservation |
| `PdsCustRebateGroupId` | nvarchar |  | Customer rebate group ID |
| `PdsRebateProgramTMAGroup` | nvarchar |  | Rebate program group |
| `Port` | nvarchar |  | Port |
| `PostingProfile` | nvarchar |  | Posting profile |
| `PriceGroupId` | nvarchar |  | Price group ID |
| `ProjId` | nvarchar |  | Project ID |
| `PurchId` | nvarchar |  | Purchase ID |
| `PurchOrderFormNum` | nvarchar |  | Purchase order form number |
| `QuotationId` | nvarchar |  | Quotation ID |
| `ReceiptDateConfirmed` | datetime |  | Receipt date confirmed |
| `ReceiptDateRequested` | datetime |  | Receipt date requested |
| `ReleaseStatus` | int |  | Release status |
| `Reservation` | int |  | Reservation |
| `RetailChannelTable` | bigint |  | Retail channel table |
| `ReturnDeadline` | datetime |  | Return deadline |
| `ReturnItemNum` | nvarchar |  | Return item number |
| `ReturnReasonCodeId` | nvarchar |  | Return reason code ID |
| `ReturnReplacementCreated` | int |  | Return replacement created |
| `ReturnReplacementId` | nvarchar |  | Return replacement ID |
| `ReturnStatus` | int |  | Return status |
| `SalesGroup` | nvarchar |  | Sales group |
| `SalesName` | nvarchar |  | Sales name |
| `SalesOriginId` | nvarchar |  | Sales origin ID |
| `SalesPoolId` | nvarchar |  | Sales pool ID |
| `SalesStatus` | int |  | Sales status (0 none, 1 open order, 2 delivered, 3 invoiced, 4 canceled) |
| `SalesType` | int |  | Sales type (0 journal, 2 subscription, 3 sales order, 4 returned order, 6 item requirements) |
| `SalesUnitId` | nvarchar |  | Sales unit ID |
| `SettleVoucher` | int |  | Settle voucher |
| `ShipCarrierAccount` | nvarchar |  | Carrier account |
| `ShipCarrierAccountCode` | nvarchar |  | Carrier account code |
| `ShipCarrierBlindShipment` | int |  | Carrier blind shipment |
| `ShipCarrierDeliveryContact` | nvarchar |  | Carrier delivery contact |
| `ShipCarrierDlvType` | int |  | Carrier delivery type |
| `ShipCarrierExpeditedShipment` | int |  | Carrier expedited shipment |
| `ShipCarrierFuelSurcharge` | int |  | Carrier fuel surcharge |
| `ShipCarrierId` | nvarchar |  | Carrier ID |
| `ShipCarrierName` | nvarchar |  | Carrier name |
| `ShipCarrierPostalAddress` | bigint |  | Carrier postal address |
| `ShipCarrierResidential` | int |  | Carrier residential |
| `ShippingDateConfirmed` | datetime |  | Shipping date confirmed |
| `ShippingDateRequested` | datetime |  | Shipping date requested |
| `SkipUpdate` | int |  | Skip update |
| `smmCampaignId` | nvarchar |  | Campaign ID |
| `smmSalesAmountTotal` | numeric |  | Sales amount total |
| `SourceDocumentHeader` | bigint |  | Source document header |
| `StatProcId` | nvarchar |  | Statistics process ID |
| `SystemEntryChangePolicy` | bigint |  | System entry change policy |
| `SystemEntrySource` | int |  | System entry source |
| `TaxGroup` | nvarchar |  | Tax group |
| `Touched` | int |  | Touched |
| `TransactionCode` | nvarchar |  | Transaction code |
| `Transport` | nvarchar |  | Transport |
| `TransportationDocument` | bigint |  | Transportation document |
| `URL` | nvarchar |  | URL |
| `VATNum` | nvarchar |  | VAT number |
| `WorkerSalesResponsible` | bigint |  | Worker sales responsible |
| `WorkerSalesTaker` | bigint |  | Worker sales taker |
| `SkipCreateMarkup` | int |  | Skip create markup |
| `SkipLineUpdate` | int |  | Skip line update |
| `AccountingDistributionTemplate` | bigint |  | Accounting distribution template |
| `FundingSource` | bigint |  | Funding source |
| `ReportingCurrencyFixedExchRate` | numeric |  | Reporting currency fixed exchange rate |
| `ASOHOrderClass` | nvarchar |  | Order class |
| `CredManExcludeSalesOrder` | int |  | Exclude the sales order from credit control |
| `CredManReleasedFromCreditControl` | int |  | Released from credit control |
| `CredManRejected` | int |  | Rejected by credit control |
| `CredManId` | nvarchar |  | Credit management ID |
| `CredManInCreditControl` | int |  | Held in credit control |
| `DOMIterations` | int |  | Distributed order management: number of runs |
| `DOMProcessed` | int |  | Distributed order management: processed |
| `DOMProcessedDateTime` | datetime |  | Distributed order management: time processed |
| `DOMIgnore` | int |  | Ignored by distributed order management |
| `DOMExceptionType` | int |  | Distributed order management: exception type |
| `RevRecFollowOriginalPricingMethod` | int |  | Follow the original pricing method in revenue allocation |
| `RevRecContractEndDate` | datetime |  | Revenue recognition contract end date |
| `RevRecContractStartDate` | datetime |  | Revenue recognition contract start date |
| `RevRecLatestReverseJournal` | bigint |  | Latest revenue reversal journal |
| `RevRecMultipleSOReallocation` | int |  | Revenue reallocation across several orders |
| `RevRecReallocationId` | nvarchar |  | Revenue recognition reallocation ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CashDisc` | [`CashDisc`](05-satici.md#cashdisc) | matches CashDiscCode |
| `ContactPersonId` | [`ContactPerson`](11-crm.md#contactperson) | matches ContactPersonId |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `CustAccount` | [`CustTable`](04-musteri.md#custtable) | matches AccountNum |
| `CustGroup` | [`CustGroup`](04-musteri.md#custgroup) | matches CustGroup |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | matches RecId |
| `DlvMode` | [`DlvMode`](#dlvmode) | matches Code |
| `DlvTerm` | [`DlvTerm`](#dlvterm) | matches Code |
| `InterCompanyOriginalCustAccount` | [`CustTable`](04-musteri.md#custtable) | matches AccountNum |
| `InterCompanyPurchId` | [`PurchTable`](12-satinalma.md#purchtable) | matches PurchId |
| `InventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | matches InventLocationId |
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | matches SiteId |
| `InvoiceAccount` | [`CustTable`](04-musteri.md#custtable) | matches AccountNum |
| `MarkupGroup` | [`MarkupGroup`](05-satici.md#markupgroup) | matches GroupId |
| `Payment` | [`PaymTerm`](05-satici.md#paymterm) | matches PaymTermId |
| `PaymentSched` | [`PaymSched`](05-satici.md#paymsched) | matches Name |
| `PaymMode` | [`CustPaymModeTable`](04-musteri.md#custpaymmodetable) | matches PaymMode |
| `PostingProfile` | [`CustLedger`](04-musteri.md#custledger) | matches PostingProfile |
| `PriceGroupId` | [`PriceDiscGroup`](10-fiyat.md#pricediscgroup) | matches GroupId |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | matches ProjId |
| `PurchId` | [`PurchTable`](12-satinalma.md#purchtable) | matches PurchId |
| `ReturnReasonCodeId` | [`ReturnReasonCode`](#returnreasoncode) | matches ReasonCodeId |
| `SalesGroup` | [`CommissionSalesGroup`](#commissionsalesgroup) | matches GroupId |
| `SalesOriginId` | [`SalesOrigin`](#salesorigin) | matches OriginId |
| `SalesPoolId` | [`SalesPool`](#salespool) | matches SalesPoolId |
| `SalesUnitId` | [`smmSalesUnit`](11-crm.md#smmsalesunit) | matches SalesUnitId |
| `SourceDocumentHeader` | [`SourceDocumentHeader`](01-genel-muhasebe.md#sourcedocumentheader) | matches RecId |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |

## SalesLine

Sales order lines

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ActivityNumber` | nvarchar |  | Activity number |
| `AddressRefRecId` | bigint |  | Address record reference |
| `AddressRefTableId` | int |  | Address reference table ID |
| `AgreementSkipAutoLink` | int |  | Agreement skip auto link |
| `BarCode` | nvarchar |  | Barcode |
| `BarCodeType` | nvarchar |  | Barcode type |
| `Blocked` | int |  | Blocked |
| `Complete` | int |  | Complete |
| `ConfirmedDlv` | datetime |  | Confirmed delivery |
| `CostPrice` | numeric |  | Cost price |
| `CountyOrigDest` | nvarchar |  | County original destination |
| `CreditNoteReasonCode` | bigint |  | Credit note reason code |
| `CurrencyCode` | nvarchar |  | Currency code |
| `CustAccount` | nvarchar |  | Customer account |
| `CustGroup` | nvarchar |  | Customer group |
| `CustomerLineNum` | int |  | Customer line number |
| `CustomerRef` | nvarchar |  | Customer reference |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DeliveryDateControlType` | int |  | Delivery date control type |
| `DeliveryName` | nvarchar |  | Delivery name |
| `DeliveryPostalAddress` | bigint |  | Delivery postal address |
| `DeliveryType` | int |  | Delivery type |
| `DlvMode` | nvarchar |  | Mode of delivery |
| `DlvTerm` | nvarchar |  | Delivery terms |
| `EInvoiceAccountCode` | nvarchar |  | E-invoice account code |
| `ExpectedRetQty` | numeric |  | Expected return quantity |
| `ExternalItemId` | nvarchar |  | External item ID |
| `InterCompanyInventTransId` | nvarchar |  | Intercompany lot ID |
| `InterCompanyOrigin` | int |  | Intercompany origin |
| `InventDeliverNow` | numeric |  | Inventory deliver now |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `InventRefId` | nvarchar |  | Inventory reference ID |
| `InventRefTransId` | nvarchar |  | Reference lot ID |
| `InventRefType` | int |  | Inventory reference type |
| `InventTransId` | nvarchar |  | Lot ID (link to inventory transactions) |
| `InventTransIdReturn` | nvarchar |  | Lot ID return |
| `ItemBOMId` | nvarchar |  | Item BOM ID |
| `ItemId` | nvarchar |  | Item number |
| `ItemReplaced` | int |  | Item replaced |
| `ItemRouteId` | nvarchar |  | Item route ID |
| `LedgerDimension` | bigint |  | Account and dimension combination (LedgerDimension) |
| `LineAmount` | numeric |  | Line amount |
| `LineDeliveryType` | int |  | Line delivery type |
| `LineDisc` | numeric |  | Line discount |
| `LineHeader` | nvarchar |  | Line header |
| `LineNum` | numeric |  | Line number |
| `LinePercent` | numeric |  | Line percent |
| `ManualEntryChangepolicy` | bigint |  | Manual entry change policy |
| `MatchingAgreementLine` | bigint |  | Matching agreement line |
| `MCROrderLine2PriceHistoryRef` | bigint |  | Order line 2 price history reference |
| `MultiLnDisc` | numeric |  | Multi line discount |
| `MultiLnPercent` | numeric |  | Multi line percent |
| `Name` | nvarchar |  | Name |
| `OverDeliveryPct` | numeric |  | Over delivery percent |
| `PackingUnit` | nvarchar |  | Packing unit |
| `PackingUnitQty` | numeric |  | Packing unit quantity |
| `PdsBatchAttribAutoRes` | int |  | Batch attribute automatic reservation |
| `PdsCWExpectedRetQty` | numeric |  | Catch weight expected return quantity |
| `PdsCWInventDeliverNow` | numeric |  | Catch weight inventory deliver now |
| `PdsCWQty` | numeric |  | Catch weight quantity |
| `PdsCWRemainInventFinancial` | numeric |  | Catch weight remaining inventory financial |
| `PdsCWRemainInventPhysical` | numeric |  | Catch weight remaining inventory physical |
| `PdsExcludeFromRebate` | int |  | Exclude from rebate |
| `PdsItemRebateGroupId` | nvarchar |  | Item rebate group ID |
| `PdsSameLot` | int |  | Same lot |
| `PdsSameLotOverride` | int |  | Same lot override |
| `Port` | nvarchar |  | Port |
| `PriceUnit` | numeric |  | Price unit |
| `ProjCategoryId` | nvarchar |  | Project category ID |
| `ProjId` | nvarchar |  | Project ID |
| `ProjLinePropertyId` | nvarchar |  | Project line property ID |
| `ProjTransId` | nvarchar |  | Project transaction ID |
| `PSAContractLineNum` | nvarchar |  | Project contract line number |
| `PSAProjProposalInventQty` | numeric |  | Project proposal inventory quantity |
| `PSAProjProposalQty` | numeric |  | Project proposal quantity |
| `PurchorderFormNum` | nvarchar |  | Purchase order form number |
| `QtyOrdered` | numeric |  | Quantity ordered |
| `ReceiptDateConfirmed` | datetime |  | Receipt date confirmed |
| `ReceiptDateRequested` | datetime |  | Receipt date requested |
| `RemainInventFinancial` | numeric |  | Remaining inventory financial |
| `RemainInventPhysical` | numeric |  | Physical remaining quantity (inventory unit) |
| `RemainSalesFinancial` | numeric |  | Remaining sales financial |
| `RemainSalesPhysical` | numeric |  | Remaining sales physical |
| `Reservation` | int |  | Reservation |
| `RetailBlockQty` | numeric |  | Retail block quantity |
| `RetailVariantId` | nvarchar |  | Retail variant ID |
| `ReturnAllowReservation` | int |  | Return allow reservation |
| `ReturnArrivalDate` | datetime |  | Return arrival date |
| `ReturnClosedDate` | datetime |  | Return closed date |
| `ReturnDeadline` | datetime |  | Return deadline |
| `ReturnDispositionCodeId` | nvarchar |  | Return disposition code ID |
| `ReturnStatus` | int |  | Return status |
| `SalesCategory` | bigint |  | Sales category |
| `SalesDeliverNow` | numeric |  | Sales deliver now |
| `SalesGroup` | nvarchar |  | Sales group |
| `SalesId` | nvarchar |  | Sales ID |
| `SalesMarkup` | numeric |  | Sales markup |
| `SalesPrice` | numeric |  | Sales price |
| `SalesQty` | numeric |  | Sales quantity |
| `SalesStatus` | int |  | Sales status (0 none, 1 open order, 2 delivered, 3 invoiced, 4 canceled) |
| `SalesType` | int |  | Sales type (0 journal, 2 subscription, 3 sales order, 4 returned order, 6 item requirements) |
| `SalesUnit` | nvarchar |  | Sales unit |
| `Scrap` | int |  | Scrap |
| `ServiceOrderId` | nvarchar |  | Service order ID |
| `ShipCarrierAccount` | nvarchar |  | Carrier account |
| `ShipCarrierAccountCode` | nvarchar |  | Carrier account code |
| `ShipCarrierDlvType` | int |  | Carrier delivery type |
| `ShipCarrierId` | nvarchar |  | Carrier ID |
| `ShipCarrierName` | nvarchar |  | Carrier name |
| `ShipCarrierPostalAddress` | bigint |  | Carrier postal address |
| `ShippingDateConfirmed` | datetime |  | Shipping date confirmed |
| `ShippingDateRequested` | datetime |  | Shipping date requested |
| `SkipUpdate` | int |  | Skip update |
| `SourceDocumentLine` | bigint |  | Source document line |
| `StatProcId` | nvarchar |  | Statistics process ID |
| `StatTriangularDeal` | int |  | Statistics triangular deal |
| `StockedProduct` | int |  | Stocked product |
| `SystemEntryChangePolicy` | bigint |  | System entry change policy |
| `SystemEntrySource` | int |  | System entry source |
| `TaxAutogenerated` | int |  | Tax generated automatically |
| `TaxGroup` | nvarchar |  | Tax group |
| `TaxItemGroup` | nvarchar |  | Tax item group |
| `TaxWithholdGroup` | nvarchar |  | Tax withholding group |
| `TransactionCode` | nvarchar |  | Transaction code |
| `Transport` | nvarchar |  | Transport |
| `UnderDeliveryPct` | numeric |  | Under delivery percent |
| `IntrastatCommodity` | bigint |  | Intrastat commodity code record |
| `OrigCountryRegionId` | nvarchar |  | Original country/region ID |
| `OrigStateId` | nvarchar |  | Original state ID |
| `QuantityErrorCorrectionMethods` | varbinary |  | Quantity error correction methods |
| `SkipCreateMarkup` | int |  | Skip create markup |
| `SourcingCompanyId` | nvarchar |  | Sourcing company ID |
| `SourcingInventSiteId` | nvarchar |  | Sourcing site ID |
| `SourcingInventLocationId` | nvarchar |  | Sourcing warehouse ID |
| `SourcingVendAccount` | nvarchar |  | Sourcing vendor account |
| `SourcingOrigin` | int |  | Sourcing origin |
| `SkipDefaultingSourcingVendor` | int |  | Do not default the sourcing vendor |
| `SkipIntercompanyPurchOrderAccountingDistribution` | int |  | Skip accounting distribution of the intercompany order |
| `LineCreationSequenceNumber` | int |  | Line creation sequence number |
| `SyncPurchLine` | int |  | Sync purchase line |
| `SyncIntercompanyPurchLine` | int |  | Sync intercompany purchase line |
| `SkipDeliveryScheduleUpdate` | int |  | Skip delivery schedule update |
| `SkipAssignInventTransId` | int |  | Skip assign lot ID |
| `AutoCreateInterCompanyOrders` | int |  | Auto create intercompany orders |
| `AccountingDistributionTemplate` | bigint |  | Accounting distribution template |
| `SkipPriceDiscCalc` | int |  | Skip price discount calculation |
| `McrMarginPercent` | numeric |  | Margin percent |
| `McrMarginUpdated` | int |  | Margin updated |
| `SalesSalesOrderCreationMethod` | int |  | Sales order creation method |
| `BillSchProrate` | int |  | Prorate the billing schedule |
| `BillSchIsActualDate` | int |  | Use actual dates in the billing schedule |
| `BillSchPercent` | int |  | Billing schedule percentage |
| `BillSchFrequency` | int |  | Billing frequency |
| `BillSchRenewable` | int |  | Billing schedule renewable |
| `BillSchRenewalDate` | datetime |  | Billing schedule renewal date |
| `BillSchNumberOfInstallments` | int |  | Number of payment |
| `DOMIterations` | int |  | Distributed order management: number of runs |
| `DOMProcessed` | int |  | Distributed order management: processed |
| `DOMProcessedDateTime` | datetime |  | Distributed order management: time processed |
| `DOMRecVersion` | int |  | Distributed order management: record version |
| `DOMIgnore` | int |  | Ignored by distributed order management |
| `DOMExceptionType` | int |  | Distributed order management: exception type |
| `RevRecRevenueScheduleID` | nvarchar |  | Revenue recognition revenue schedule ID |
| `RevRecOccurrences` | int |  | Revenue recognition occurrences |
| `RevRecBundle` | int |  | Revenue recognition bundle |
| `RevRecIsBundleComponent` | int |  | Revenue recognition is bundle component |
| `RevRecBundleNetAmount` | numeric |  | Revenue recognition bundle net amount |
| `RevRecBundleParent` | nvarchar |  | Revenue recognition bundle parent |
| `RevRecBundleQty` | numeric |  | Revenue recognition bundle quantity |
| `RevRecBundleRatio` | numeric |  | Revenue recognition bundle ratio |
| `RevRecContractEndDate` | datetime |  | Revenue recognition contract end date |
| `RevRecContractStartDate` | datetime |  | Revenue recognition contract start date |
| `RevRecBundleLineDisc` | numeric |  | Revenue recognition bundle line discount |
| `RevRecBundleLinePercent` | numeric |  | Revenue recognition bundle line percent |
| `RevRecBundleQtyOrdered` | numeric |  | Revenue recognition bundle quantity ordered |
| `RevRecBundleRemainInventPhysical` | numeric |  | Revenue recognition bundle remaining inventory physical |
| `RevRecBundleRemainSalesPhysical` | numeric |  | Revenue recognition bundle remaining sales physical |
| `RevRecBundleSalesPrice` | numeric |  | Revenue recognition bundle sales price |
| `RevRecBundleSalesStatus` | int |  | Revenue recognition bundle sales status |
| `RevRecBundleMainParent` | nvarchar |  | Revenue recognition bundle main parent |
| `BillSchRevRecArrears` | int |  | Recognize revenue in arrears |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BarCodeType` | [`BarcodeSetup`](13-urun.md#barcodesetup) | matches barcodeSetupId |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `CustAccount` | [`CustTable`](04-musteri.md#custtable) | matches AccountNum |
| `CustGroup` | [`CustGroup`](04-musteri.md#custgroup) | matches CustGroup |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | matches RecId |
| `DlvMode` | [`DlvMode`](#dlvmode) | matches Code |
| `DlvTerm` | [`DlvTerm`](#dlvterm) | matches Code |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemBOMId` | [`BOMTable`](16-uretim.md#bomtable) | matches BOMId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `ItemRouteId` | [`RouteTable`](16-uretim.md#routetable) | matches RouteId |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |
| `ProjCategoryId` | [`ProjCategory`](18-proje.md#projcategory) | matches CategoryId |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | matches ProjId |
| `ProjLinePropertyId` | [`ProjLineProperty`](18-proje.md#projlineproperty) | matches LinePropertyId |
| `ReturnDispositionCodeId` | [`ReturnDispositionCode`](#returndispositioncode) | matches DispositionCodeId |
| `SalesGroup` | [`CommissionSalesGroup`](#commissionsalesgroup) | matches GroupId |
| `SalesId` | [`SalesTable`](#salestable) | matches SalesId |
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | matches RecId |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |
| `OrigCountryRegionId` | [`LogisticsAddressCountryRegion`](22-kurulus-adres.md#logisticsaddresscountryregion) | matches CountryRegionId |
| `SourcingVendAccount` | [`VendTable`](05-satici.md#vendtable) | matches AccountNum |

## SalesQuotationTable

Sales quotation header

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `PSAEstdProjDuration`, `PSAEstProjEndDate`, `PSAEstProjStartDate`, `PSAExternalDescription`, `PSAInternalDescription`, `PSAWizardNotOk`, `ServiceId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LineDisc` | nvarchar |  | Line discount |
| `QuotationId` | nvarchar |  | Quotation ID |
| `AddressRefRecId` | bigint |  | Address record reference |
| `AddressRefTableId` | int |  | Address reference table ID |
| `BankDocumentType` | int |  | Bank document type |
| `BusRelAccount` | nvarchar |  | Bus rel account |
| `CallListID` | nvarchar |  | Call list |
| `CampaignId` | nvarchar |  | Campaign ID |
| `CashDisc` | nvarchar |  | Cash discount |
| `CashDiscPercent` | numeric |  | Cash discount percent |
| `CommissionGroup` | nvarchar |  | Commission group |
| `ConfirmDate` | datetime |  | Confirm date |
| `ContactPersonId` | nvarchar |  | Contact person ID |
| `CountyOrigDest` | nvarchar |  | County original destination |
| `CovStatus` | int |  | Coverage status |
| `CurrencyCode` | nvarchar |  | Currency code |
| `CustAccount` | nvarchar |  | Customer account |
| `CustomerRef` | nvarchar |  | Customer reference |
| `CustPurchaseOrder` | nvarchar |  | Customer purchase order |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DeliveryDateControlType` | int |  | Delivery date control type |
| `DeliveryName` | nvarchar |  | Delivery name |
| `DeliveryPostalAddress` | bigint |  | Delivery postal address |
| `DiscPercent` | numeric |  | Discount percent |
| `DlvMode` | nvarchar |  | Mode of delivery |
| `DlvReason` | nvarchar |  | Delivery reason |
| `DlvTerm` | nvarchar |  | Delivery terms |
| `DocuConclusion` | nvarchar |  | Document conclusion |
| `DocuIntro` | nvarchar |  | Document introduction |
| `DocuTitle` | nvarchar |  | Document title |
| `Email` | nvarchar |  | Email |
| `EndDisc` | nvarchar |  | End discount |
| `EnterpriseNumber` | nvarchar |  | Enterprise number |
| `Estimate` | numeric |  | Estimate |
| `ExportReason` | nvarchar |  | Export reason |
| `FixedDueDate` | datetime |  | Fixed due date |
| `FixedExchRate` | numeric |  | Fixed exchange rate |
| `ReportingCurrencyFixedExchRate` | numeric |  | Reporting currency fixed exchange rate |
| `FreightSlipType` | int |  | Freight slip type |
| `FreightZone` | nvarchar |  | Freight zone |
| `InclTax` | int |  | Incl tax |
| `InventLocationId` | nvarchar |  | Warehouse ID |
| `InventSiteId` | nvarchar |  | Site ID |
| `InvoiceAccount` | nvarchar |  | Invoice account (the party being invoiced) |
| `LanguageId` | nvarchar |  | Language ID |
| `Listcode` | int |  | EU sales list code |
| `ManualEntryChangepolicy` | bigint |  | Manual entry change policy |
| `MarkupGroup` | nvarchar |  | Markup group |
| `ModelId` | nvarchar |  | Model ID |
| `MultiLineDisc` | nvarchar |  | Multi line discount |
| `NumberSequenceGroup` | nvarchar |  | Number sequence group |
| `OpportunityId` | nvarchar |  | Opportunity ID |
| `OrigQuotationId` | nvarchar |  | Original quotation ID |
| `Payment` | nvarchar |  | Terms of payment |
| `PaymMode` | nvarchar |  | Payment mode |
| `PaymSpec` | nvarchar |  | Payment spec |
| `Port` | nvarchar |  | Port |
| `PostingProfile` | nvarchar |  | Posting profile |
| `PriceGroupId` | nvarchar |  | Price group ID |
| `ProjIdRef` | nvarchar |  | Project ID reference |
| `ProjInvoiceProjId` | nvarchar |  | Project invoice project ID |
| `PSASchedCalendarId` | nvarchar |  | Scheduled calendar ID |
| `PSASchedIgnoreCalendar` | int |  | Scheduled ignore calendar |
| `QuotationCategory` | nvarchar |  | Quotation category |
| `QuotationExpiryDate` | datetime |  | Quotation expiry date |
| `QuotationFollowupActivity` | nvarchar |  | Quotation follow-up activity |
| `QuotationFollowUpDate` | datetime |  | Quotation follow up date |
| `QuotationName` | nvarchar |  | Quotation name |
| `QuotationStatus` | int |  | Quotation status |
| `QuotationType` | int |  | Quotation type |
| `ReasonId` | nvarchar |  | Reason ID |
| `ReceiptDateRequested` | datetime |  | Receipt date requested |
| `RetailChannelTable` | bigint |  | Retail channel table |
| `SalesGroup` | nvarchar |  | Sales group |
| `SalesIdRef` | nvarchar |  | Sales order created from the quotation |
| `SalesOriginId` | nvarchar |  | Sales origin ID |
| `SalesPoolId` | nvarchar |  | Sales pool ID |
| `SalesUnitId` | nvarchar |  | Sales unit ID |
| `SettleVoucher` | int |  | Settle voucher |
| `ShippingDateRequested` | datetime |  | Shipping date requested |
| `StatProcId` | nvarchar |  | Statistics process ID |
| `SystemEntryChangePolicy` | bigint |  | System entry change policy |
| `SystemEntrySource` | int |  | System entry source |
| `TaxGroup` | nvarchar |  | Tax group |
| `TemplateActive` | int |  | Template active |
| `TemplateGroupId` | nvarchar |  | Template group ID |
| `TemplateName` | nvarchar |  | Template name |
| `Touched` | int |  | Touched |
| `TransactionCode` | nvarchar |  | Transaction code |
| `TransferredToForecast` | int |  | Transferred to the forecast |
| `TransferredToItemReq` | int |  | Transferred to item requirements |
| `Transport` | nvarchar |  | Transport |
| `URL` | nvarchar |  | URL |
| `VATNum` | nvarchar |  | VAT number |
| `WorkerSalesResponsible` | bigint |  | Worker sales responsible |
| `WorkerSalesTaker` | bigint |  | Worker sales taker |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CashDisc` | [`CashDisc`](05-satici.md#cashdisc) | matches CashDiscCode |
| `ContactPersonId` | [`ContactPerson`](11-crm.md#contactperson) | matches ContactPersonId |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `CustAccount` | [`CustTable`](04-musteri.md#custtable) | matches AccountNum |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | matches RecId |
| `DlvMode` | [`DlvMode`](#dlvmode) | matches Code |
| `DlvTerm` | [`DlvTerm`](#dlvterm) | matches Code |
| `InventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | matches InventLocationId |
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | matches SiteId |
| `MarkupGroup` | [`MarkupGroup`](05-satici.md#markupgroup) | matches GroupId |
| `ModelId` | [`ForecastModel`](17-planlama.md#forecastmodel) | matches ModelId |
| `Payment` | [`PaymTerm`](05-satici.md#paymterm) | matches PaymTermId |
| `PaymMode` | [`CustPaymModeTable`](04-musteri.md#custpaymmodetable) | matches PaymMode |
| `PostingProfile` | [`CustLedger`](04-musteri.md#custledger) | matches PostingProfile |
| `PriceGroupId` | [`PriceDiscGroup`](10-fiyat.md#pricediscgroup) | matches GroupId |
| `ProjInvoiceProjId` | [`ProjInvoiceTable`](18-proje.md#projinvoicetable) | matches ProjInvoiceProjId |
| `SalesGroup` | [`CommissionSalesGroup`](#commissionsalesgroup) | matches GroupId |
| `SalesOriginId` | [`SalesOrigin`](#salesorigin) | matches OriginId |
| `SalesPoolId` | [`SalesPool`](#salespool) | matches SalesPoolId |
| `SalesUnitId` | [`smmSalesUnit`](11-crm.md#smmsalesunit) | matches SalesUnitId |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |

## SalesQuotationLine

Sales quotation lines

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OffsetCompany` | nvarchar |  | Offset company |
| `AccountType` | int |  | Account type |
| `AddressRefRecId` | bigint |  | Address record reference |
| `AddressRefTableId` | int |  | Address reference table ID |
| `BarCode` | nvarchar |  | Barcode |
| `BarCodeType` | nvarchar |  | Barcode type |
| `Company` | nvarchar |  | Company |
| `ConfirmedDlv` | datetime |  | Confirmed delivery |
| `CostPrice` | numeric |  | Cost price |
| `CountyOrigDest` | nvarchar |  | County original destination |
| `CurrencyCode` | nvarchar |  | Currency code |
| `CustAccount` | nvarchar |  | Customer account |
| `CustomerRef` | nvarchar |  | Customer reference |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DeliveryDateControlType` | int |  | Delivery date control type |
| `DeliveryName` | nvarchar |  | Delivery name |
| `DeliveryPostalAddress` | bigint |  | Delivery postal address |
| `DlvMode` | nvarchar |  | Mode of delivery |
| `DlvTerm` | nvarchar |  | Delivery terms |
| `EndDate` | datetime |  | End date |
| `ExternalItemId` | nvarchar |  | External item ID |
| `InventDeliverNow` | numeric |  | Inventory deliver now |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `InventRefId` | nvarchar |  | Inventory reference ID |
| `InventRefTransId` | nvarchar |  | Reference lot ID |
| `InventRefType` | int |  | Inventory reference type |
| `InventTransId` | nvarchar |  | Lot ID (link to inventory transactions) |
| `ItemBOMId` | nvarchar |  | Item BOM ID |
| `ItemId` | nvarchar |  | Item number |
| `ItemRouteId` | nvarchar |  | Item route ID |
| `LedgerDimension` | bigint |  | Account and dimension combination (LedgerDimension) |
| `LineAmount` | numeric |  | Line amount |
| `LineDeliveryType` | int |  | Line delivery type |
| `LineDisc` | numeric |  | Line discount |
| `LineHeader` | nvarchar |  | Line header |
| `LineNum` | numeric |  | Line number |
| `LinePercent` | numeric |  | Line percent |
| `LinePropertyId` | nvarchar |  | Line property ID |
| `ManualEntryChangepolicy` | bigint |  | Manual entry change policy |
| `MCROrderLine2PriceHistoryRef` | bigint |  | Order line 2 price history reference |
| `MultiLnDisc` | numeric |  | Multi line discount |
| `MultiLnPercent` | numeric |  | Multi line percent |
| `Name` | nvarchar |  | Name |
| `NewSalesPrice` | numeric |  | New sales price |
| `NewTotalContributionRatio` | numeric |  | New total contribution ratio |
| `OffsetAccountType` | int |  | Offset account type |
| `OffsetLedgerDimension` | bigint |  | Offset account |
| `OffsetTxt` | nvarchar |  | Offset text |
| `OrigCostPrice` | numeric |  | Original cost price |
| `OverDeliveryPct` | numeric |  | Over delivery percent |
| `PackingUnit` | nvarchar |  | Packing unit |
| `PackingUnitQty` | numeric |  | Packing unit quantity |
| `PdsCWDeliverNow` | numeric |  | Catch weight deliver now |
| `PdsCWQty` | numeric |  | Catch weight quantity |
| `PdsCWRemainInventPhysical` | numeric |  | Catch weight remaining inventory physical |
| `Port` | nvarchar |  | Port |
| `PriceCalcId` | nvarchar |  | Price calculation ID |
| `PriceUnit` | numeric |  | Price unit |
| `ProjActivity` | nvarchar |  | Project activity |
| `ProjCategoryId` | nvarchar |  | Project category ID |
| `ProjDescription` | nvarchar |  | Project description |
| `ProjectResource` | bigint |  | Project resource |
| `ProjTransType` | int |  | Project transaction type |
| `PSARefRecId` | bigint |  | Record reference |
| `QtyOrdered` | numeric |  | Quantity ordered |
| `QuotationId` | nvarchar |  | Quotation ID |
| `QuotationStatus` | int |  | Quotation status |
| `QuotationType` | int |  | Quotation type |
| `ReceiptDateRequested` | datetime |  | Receipt date requested |
| `RemainInventPhysical` | numeric |  | Physical remaining quantity (inventory unit) |
| `RemainSalesFinancial` | numeric |  | Remaining sales financial |
| `RemainSalesPhysical` | numeric |  | Remaining sales physical |
| `RetailVariantId` | nvarchar |  | Retail variant ID |
| `SalesCategory` | bigint |  | Sales category |
| `SalesDeliverNow` | numeric |  | Sales deliver now |
| `SalesGroup` | nvarchar |  | Sales group |
| `SalesMarkup` | numeric |  | Sales markup |
| `SalesPrice` | numeric |  | Sales price |
| `SalesQty` | numeric |  | Sales quantity |
| `SalesUnit` | nvarchar |  | Sales unit |
| `ShippingDateRequested` | datetime |  | Shipping date requested |
| `StartDate` | datetime |  | Start date |
| `StatProcId` | nvarchar |  | Statistics process ID |
| `StatTriangularDeal` | int |  | Statistics triangular deal |
| `StockedProduct` | int |  | Stocked product |
| `SystemEntryChangePolicy` | bigint |  | System entry change policy |
| `SystemEntrySource` | int |  | System entry source |
| `TaxAutoGenerated` | int |  | Tax generated automatically |
| `TaxGroup` | nvarchar |  | Tax group |
| `TaxItemGroup` | nvarchar |  | Tax item group |
| `TransactionCode` | nvarchar |  | Transaction code |
| `TransDate` | datetime |  | Transaction date |
| `Transferred2Forecast` | int |  | Transferred to the forecast |
| `Transferred2ItemReq` | int |  | Transferred to item requirements |
| `Transferred2Journal` | int |  | Transferred to a journal |
| `Transport` | nvarchar |  | Transport |
| `UnderDeliveryPct` | numeric |  | Under delivery percent |
| `IntrastatCommodity` | bigint |  | Intrastat commodity code record |
| `OrigCountryRegionId` | nvarchar |  | Original country/region ID |
| `OrigStateId` | nvarchar |  | Original state ID |
| `LineCreationSequenceNumber` | int |  | Line creation sequence number |
| `SkipDeliveryScheduleUpdate` | int |  | Skip delivery schedule update |
| `SkipAssignInventTransId` | int |  | Skip assign lot ID |
| `SkipDefaultingCostPrice` | int |  | Do not default the cost price |
| `SkipDefaultingSalesPrice` | int |  | Do not default the sales price |
| `QuantityErrorCorrectionMethods` | varbinary |  | Quantity error correction methods |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BarCodeType` | [`BarcodeSetup`](13-urun.md#barcodesetup) | matches barcodeSetupId |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `CustAccount` | [`CustTable`](04-musteri.md#custtable) | matches AccountNum |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | matches RecId |
| `DlvMode` | [`DlvMode`](#dlvmode) | matches Code |
| `DlvTerm` | [`DlvTerm`](#dlvterm) | matches Code |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemBOMId` | [`BOMTable`](16-uretim.md#bomtable) | matches BOMId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `ItemRouteId` | [`RouteTable`](16-uretim.md#routetable) | matches RouteId |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |
| `LinePropertyId` | [`ProjLineProperty`](18-proje.md#projlineproperty) | matches LinePropertyId |
| `OffsetLedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |
| `ProjCategoryId` | [`ProjCategory`](18-proje.md#projcategory) | matches CategoryId |
| `SalesGroup` | [`CommissionSalesGroup`](#commissionsalesgroup) | matches GroupId |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |
| `OrigCountryRegionId` | [`LogisticsAddressCountryRegion`](22-kurulus-adres.md#logisticsaddresscountryregion) | matches CountryRegionId |

## CustQuotationJour

Quotation documents sent

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `Assessment`, `QuotationAmount`, `QuotationAmountMST`, `QuotationDocNum`, `RespiteDate`, `RoundOffMST`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OrderAccount` | nvarchar |  | Order account (the party that ordered) |
| `BusRelAccount` | nvarchar |  | Bus rel account |
| `CampaignId` | nvarchar |  | Campaign ID |
| `CashDiscCode` | nvarchar |  | Cash discount code |
| `CashDiscPercent` | numeric |  | Cash discount percent |
| `CostValue` | numeric |  | Cost value |
| `CurrencyCode` | nvarchar |  | Currency code |
| `CustGroup` | nvarchar |  | Customer group |
| `CustomerRef` | nvarchar |  | Customer reference |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DeliveryName` | nvarchar |  | Delivery name |
| `DeliveryPostalAddress` | bigint |  | Delivery postal address |
| `DlvMode` | nvarchar |  | Mode of delivery |
| `DlvTerm` | nvarchar |  | Delivery terms |
| `EndDisc` | numeric |  | End discount |
| `EndDiscMST` | numeric |  | End discount (company currency) |
| `ExchRate` | numeric |  | Exchange rate |
| `ExchRateSecondary` | numeric |  | Exchange rate secondary |
| `FixedDueDate` | datetime |  | Fixed due date |
| `InclTax` | int |  | Incl tax |
| `InterCompanyPosted` | int |  | Intercompany posted |
| `InvoiceAccount` | nvarchar |  | Invoice account (the party being invoiced) |
| `LanguageId` | nvarchar |  | Language ID |
| `ModelId` | nvarchar |  | Model ID |
| `ParmId` | nvarchar |  | Parm ID |
| `Payment` | nvarchar |  | Terms of payment |
| `ProjIdRef` | nvarchar |  | Project ID reference |
| `ProjInvoiceProjId` | nvarchar |  | Project invoice project ID |
| `PurchaseOrder` | nvarchar |  | Purchase order |
| `Qty` | numeric |  | Quantity |
| `QuotationDate` | datetime |  | Quotation date |
| `QuotationId` | nvarchar |  | Quotation ID |
| `QuotationType` | int |  | Quotation type |
| `RoundOff` | numeric |  | Round off |
| `SalesBalance` | numeric |  | Sales balance |
| `SalesBalanceMST` | numeric |  | Sales balance (company currency) |
| `SalesId` | nvarchar |  | Sales ID |
| `SumLineDisc` | numeric |  | Sum line discount |
| `SumLineDiscMST` | numeric |  | Sum line discount (company currency) |
| `SumMarkup` | numeric |  | Sum markup |
| `SumMarkupMST` | numeric |  | Sum markup (company currency) |
| `SumTax` | numeric |  | Sum tax |
| `SumTaxMST` | numeric |  | Sum tax (company currency) |
| `Triangulation` | int |  | Triangulation |
| `Volume` | numeric |  | Volume |
| `Weight` | numeric |  | Weight |
| `WorkerSalesTaker` | bigint |  | Worker sales taker |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CashDiscCode` | [`CashDisc`](05-satici.md#cashdisc) | matches CashDiscCode |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `CustGroup` | [`CustGroup`](04-musteri.md#custgroup) | matches CustGroup |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | matches RecId |
| `DlvMode` | [`DlvMode`](#dlvmode) | matches Code |
| `DlvTerm` | [`DlvTerm`](#dlvterm) | matches Code |
| `ModelId` | [`ForecastModel`](17-planlama.md#forecastmodel) | matches ModelId |
| `Payment` | [`PaymTerm`](05-satici.md#paymterm) | matches PaymTermId |
| `ProjInvoiceProjId` | [`ProjInvoiceTable`](18-proje.md#projinvoicetable) | matches ProjInvoiceProjId |
| `SalesId` | [`SalesTable`](#salestable) | matches SalesId |

## CustQuotationTrans

Lines of a sent quotation

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OffsetCompany` | nvarchar |  | Offset company |
| `AccountType` | int |  | Account type |
| `ActivityId` | nvarchar |  | Activity ID |
| `Company` | nvarchar |  | Company |
| `CurrencyCode` | nvarchar |  | Currency code |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DiscAmount` | numeric |  | Discount amount |
| `DiscPercent` | numeric |  | Discount percent |
| `DlvDate` | datetime |  | Delivery date |
| `DlvTerm` | nvarchar |  | Delivery terms |
| `EndDate` | datetime |  | End date |
| `ExternalItemId` | nvarchar |  | External item ID |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `InventQty` | numeric |  | Inventory quantity |
| `InventTransId` | nvarchar |  | Lot ID (link to inventory transactions) |
| `ItemId` | nvarchar |  | Item number |
| `LedgerDimension` | bigint |  | Account and dimension combination (LedgerDimension) |
| `LineAmount` | numeric |  | Line amount |
| `LineAmountMST` | numeric |  | Line amount (company currency) |
| `LineAmountTax` | numeric |  | Line amount tax |
| `LineAmountTaxMST` | numeric |  | Line amount tax (company currency) |
| `LineDisc` | numeric |  | Line discount |
| `LineHeader` | nvarchar |  | Line header |
| `LineNum` | numeric |  | Line number |
| `LinePercent` | numeric |  | Line percent |
| `LinePropertyId` | nvarchar |  | Line property ID |
| `MultiLnDisc` | numeric |  | Multi line discount |
| `MultiLnPercent` | numeric |  | Multi line percent |
| `Name` | nvarchar |  | Name |
| `OffsetAccountType` | int |  | Offset account type |
| `OffsetTxt` | nvarchar |  | Offset text |
| `origQuotationId` | nvarchar |  | Original quotation ID |
| `OrigSalesId` | nvarchar |  | Original sales ID |
| `PdsCWQty` | numeric |  | Catch weight quantity |
| `PriceUnit` | numeric |  | Price unit |
| `ProjCategoryId` | nvarchar |  | Project category ID |
| `ProjDescription` | nvarchar |  | Project description |
| `ProjectResource` | bigint |  | Project resource |
| `ProjTransType` | int |  | Project transaction type |
| `Qty` | numeric |  | Quantity |
| `QuotationDate` | datetime |  | Quotation date |
| `QuotationId` | nvarchar |  | Quotation ID |
| `SalesCategory` | bigint |  | Sales category |
| `SalesGroup` | nvarchar |  | Sales group |
| `SalesId` | nvarchar |  | Sales ID |
| `SalesMarkup` | numeric |  | Sales markup |
| `SalesPrice` | numeric |  | Sales price |
| `SalesUnit` | nvarchar |  | Sales unit |
| `StartDate` | datetime |  | Start date |
| `StockedProduct` | int |  | Stocked product |
| `TaxAmount` | numeric |  | Tax amount |
| `TaxAmountMST` | numeric |  | Tax amount (company currency) |
| `TaxGroup` | nvarchar |  | Tax group |
| `TaxItemGroup` | nvarchar |  | Tax item group |
| `TaxWriteCode` | nvarchar |  | Tax write code |
| `TransDate` | datetime |  | Transaction date |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `DlvTerm` | [`DlvTerm`](#dlvterm) | matches Code |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |
| `LinePropertyId` | [`ProjLineProperty`](18-proje.md#projlineproperty) | matches LinePropertyId |
| `ProjCategoryId` | [`ProjCategory`](18-proje.md#projcategory) | matches CategoryId |
| `SalesGroup` | [`CommissionSalesGroup`](#commissionsalesgroup) | matches GroupId |
| `SalesId` | [`SalesTable`](#salestable) | matches SalesId |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |

## CustConfirmJour

Order confirmations

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ConfirmAmount`, `ConfirmDocNum`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OrderAccount` | nvarchar |  | Order account (the party that ordered) |
| `CashDiscCode` | nvarchar |  | Cash discount code |
| `CashDiscPercent` | numeric |  | Cash discount percent |
| `ConfirmDate` | datetime |  | Confirm date |
| `ConfirmId` | nvarchar |  | Confirm ID |
| `CostValue` | numeric |  | Cost value |
| `CurrencyCode` | nvarchar |  | Currency code |
| `CustGroup` | nvarchar |  | Customer group |
| `CustomerRef` | nvarchar |  | Customer reference |
| `Deadline` | datetime |  | Deadline |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DeliveryName` | nvarchar |  | Delivery name |
| `DeliveryPostalAddress` | bigint |  | Delivery postal address |
| `DlvMode` | nvarchar |  | Mode of delivery |
| `DlvTerm` | nvarchar |  | Delivery terms |
| `EndDisc` | numeric |  | End discount |
| `ExchRate` | numeric |  | Exchange rate |
| `ExchRateSecondary` | numeric |  | Exchange rate secondary |
| `FixedDueDate` | datetime |  | Fixed due date |
| `InclTax` | int |  | Incl tax |
| `InterCompanyPosted` | int |  | Intercompany posted |
| `InvoiceAccount` | nvarchar |  | Invoice account (the party being invoiced) |
| `LanguageId` | nvarchar |  | Language ID |
| `ParmId` | nvarchar |  | Parm ID |
| `Payment` | nvarchar |  | Terms of payment |
| `PurchaseOrder` | nvarchar |  | Purchase order |
| `Qty` | numeric |  | Quantity |
| `RoundOff` | numeric |  | Round off |
| `SalesBalance` | numeric |  | Sales balance |
| `SalesId` | nvarchar |  | Sales ID |
| `SumLineDisc` | numeric |  | Sum line discount |
| `SumMarkup` | numeric |  | Sum markup |
| `SumTax` | numeric |  | Sum tax |
| `Triangulation` | int |  | Triangulation |
| `Volume` | numeric |  | Volume |
| `Weight` | numeric |  | Weight |
| `WorkerSalesTaker` | bigint |  | Worker sales taker |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CashDiscCode` | [`CashDisc`](05-satici.md#cashdisc) | matches CashDiscCode |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `CustGroup` | [`CustGroup`](04-musteri.md#custgroup) | matches CustGroup |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | matches RecId |
| `DlvMode` | [`DlvMode`](#dlvmode) | matches Code |
| `DlvTerm` | [`DlvTerm`](#dlvterm) | matches Code |
| `Payment` | [`PaymTerm`](05-satici.md#paymterm) | matches PaymTermId |
| `SalesId` | [`SalesTable`](#salestable) | matches SalesId |

## CustConfirmTrans

Order confirmation lines

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ConfirmDate` | datetime |  | Confirm date |
| `ConfirmId` | nvarchar |  | Confirm ID |
| `CurrencyCode` | nvarchar |  | Currency code |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DiscAmount` | numeric |  | Discount amount |
| `DiscPercent` | numeric |  | Discount percent |
| `DlvDate` | datetime |  | Delivery date |
| `DlvTerm` | nvarchar |  | Delivery terms |
| `ExternalItemId` | nvarchar |  | External item ID |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `InventQty` | numeric |  | Inventory quantity |
| `InventTransId` | nvarchar |  | Lot ID (link to inventory transactions) |
| `ItemId` | nvarchar |  | Item number |
| `LineAmount` | numeric |  | Line amount |
| `LineAmountTax` | numeric |  | Line amount tax |
| `LineDisc` | numeric |  | Line discount |
| `LineHeader` | nvarchar |  | Line header |
| `LineNum` | numeric |  | Line number |
| `LinePercent` | numeric |  | Line percent |
| `MultiLnDisc` | numeric |  | Multi line discount |
| `MultiLnPercent` | numeric |  | Multi line percent |
| `Name` | nvarchar |  | Name |
| `OrigSalesId` | nvarchar |  | Original sales ID |
| `PdsCWQty` | numeric |  | Catch weight quantity |
| `PriceUnit` | numeric |  | Price unit |
| `Qty` | numeric |  | Quantity |
| `SalesCategory` | bigint |  | Sales category |
| `SalesGroup` | nvarchar |  | Sales group |
| `SalesId` | nvarchar |  | Sales ID |
| `SalesMarkup` | numeric |  | Sales markup |
| `SalesPrice` | numeric |  | Sales price |
| `SalesUnit` | nvarchar |  | Sales unit |
| `StockedProduct` | int |  | Stocked product |
| `TaxAmount` | numeric |  | Tax amount |
| `TaxGroup` | nvarchar |  | Tax group |
| `TaxItemGroup` | nvarchar |  | Tax item group |
| `TaxWriteCode` | nvarchar |  | Tax write code |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `DlvTerm` | [`DlvTerm`](#dlvterm) | matches Code |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `SalesGroup` | [`CommissionSalesGroup`](#commissionsalesgroup) | matches GroupId |
| `SalesId` | [`SalesTable`](#salestable) | matches SalesId |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |

## CustPackingSlipJour

Sales packing slip header

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OrderAccount` | nvarchar |  | Order account (the party that ordered) |
| `BillOfLadingId` | nvarchar |  | Bill of lading ID |
| `BOLAddress` | nvarchar |  | Address on the bill of lading |
| `BOLCarrierName` | nvarchar |  | BOL carrier name |
| `BOLFreightedBy` | int |  | BOL freighted by |
| `BOLPackageAppearance` | nvarchar |  | Package appearance on the bill of lading |
| `Compiler` | bigint |  | Compiled by |
| `ContactPersonId` | nvarchar |  | Contact person ID |
| `CustomerRef` | nvarchar |  | Customer reference |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DeliveryDate` | datetime |  | Delivery date |
| `DeliveryName` | nvarchar |  | Delivery name |
| `DeliveryPostalAddress` | bigint |  | Delivery postal address |
| `DlvMode` | nvarchar |  | Mode of delivery |
| `DlvReason` | nvarchar |  | Delivery reason |
| `DlvTerm` | nvarchar |  | Delivery terms |
| `DocumentDate` | datetime |  | Document date |
| `ExportReason` | nvarchar |  | Export reason |
| `FreightSlipNum` | nvarchar |  | Freight slip number |
| `FreightSlipType` | int |  | Freight slip type |
| `InterCompanyCompanyId` | nvarchar |  | Intercompany company ID |
| `InterCompanyPosted` | int |  | Intercompany posted |
| `InterCompanyPurchId` | nvarchar |  | Intercompany purchase ID |
| `InternalPackingSlipId` | nvarchar |  | Internal packing slip number |
| `IntrastatDispatch` | nvarchar |  | Intrastat dispatch number |
| `inventLocationId` | nvarchar |  | Warehouse ID |
| `InvoiceAccount` | nvarchar |  | Invoice account (the party being invoiced) |
| `InvoicePostalAddress` | bigint |  | Invoice postal address |
| `InvoicingName` | nvarchar |  | Invoicing name |
| `LanguageId` | nvarchar |  | Language ID |
| `LedgerVoucher` | nvarchar |  | Ledger voucher |
| `ListCode` | int |  | EU sales list code |
| `NumberSequenceGroup` | nvarchar |  | Number sequence group |
| `PackingSlipId` | nvarchar |  | Packing slip ID |
| `ParmId` | nvarchar |  | Parm ID |
| `PdsCWQty` | numeric |  | Catch weight quantity |
| `Printed` | int |  | Printed |
| `PrintMgmtSiteId` | nvarchar |  | Print mgmt site ID |
| `PurchaseOrder` | nvarchar |  | Purchase order |
| `Qty` | numeric |  | Quantity |
| `RefNum` | int |  | Reference number |
| `ReturnItemNum` | nvarchar |  | Return item number |
| `ReturnPackingSlipId` | nvarchar |  | Return packing slip ID |
| `SalesId` | nvarchar |  | Sales ID |
| `SalesType` | int |  | Sales type (0 journal, 2 subscription, 3 sales order, 4 returned order, 6 item requirements) |
| `ShipCarrierAccount` | nvarchar |  | Carrier account |
| `ShipCarrierBlindShipment` | int |  | Carrier blind shipment |
| `ShipCarrierDeliveryContact` | nvarchar |  | Carrier delivery contact |
| `ShipCarrierEmail` | nvarchar |  | Carrier e-mail |
| `ShipCarrierId` | nvarchar |  | Carrier ID |
| `ShipCarrierPhone` | nvarchar |  | Carrier phone |
| `SourceDocumentHeader` | bigint |  | Source document header |
| `TransportationDeliveryContractor` | bigint |  | Transport contractor |
| `TransportationDeliveryLoader` | bigint |  | Loader |
| `TransportationDeliveryOwner` | bigint |  | Owner of the goods |
| `TransportationDocument` | bigint |  | Transportation document |
| `Volume` | numeric |  | Volume |
| `Weight` | numeric |  | Weight |
| `WorkerSalesTaker` | bigint |  | Worker sales taker |
| `BankLCExportLine` | bigint |  | Bank LC export line |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ContactPersonId` | [`ContactPerson`](11-crm.md#contactperson) | matches ContactPersonId |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | matches RecId |
| `DlvMode` | [`DlvMode`](#dlvmode) | matches Code |
| `DlvTerm` | [`DlvTerm`](#dlvterm) | matches Code |
| `inventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | matches InventLocationId |
| `SalesId` | [`SalesTable`](#salestable) | matches SalesId |
| `SourceDocumentHeader` | [`SourceDocumentHeader`](01-genel-muhasebe.md#sourcedocumentheader) | matches RecId |

## CustPackingSlipTrans

Sales packing slip lines

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AmountCur` | numeric |  | Amount in transaction currency |
| `CountryRegionOfShipment` | nvarchar |  | Country/region of shipment |
| `CurrencyCode` | nvarchar |  | Currency code |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DeliveryDate` | datetime |  | Delivery date |
| `DeliveryPostalAddress` | bigint |  | Delivery postal address |
| `DeliveryType` | int |  | Delivery type |
| `DlvTerm` | nvarchar |  | Delivery terms |
| `ExternalItemId` | nvarchar |  | External item ID |
| `FullyMatched` | int |  | Fully matched |
| `InterCompanyInventTransId` | nvarchar |  | Intercompany lot ID |
| `IntrastatDispatchId` | nvarchar |  | Intrastat dispatch number |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `inventQty` | numeric |  | Inventory quantity |
| `InventRefId` | nvarchar |  | Inventory reference ID |
| `InventRefTransId` | nvarchar |  | Reference lot ID |
| `InventRefType` | int |  | Inventory reference type |
| `InventTransId` | nvarchar |  | Lot ID (link to inventory transactions) |
| `InvoiceTransRefRecId` | bigint |  | Invoice transaction record reference |
| `IntrastatCommodity` | bigint |  | Intrastat commodity code record |
| `ItemId` | nvarchar |  | Item number |
| `LineHeader` | nvarchar |  | Line header |
| `LineNum` | numeric |  | Line number |
| `Name` | nvarchar |  | Name |
| `NumberSequenceGroup` | nvarchar |  | Number sequence group |
| `Ordered` | numeric |  | Ordered |
| `OrigCountryRegionId` | nvarchar |  | Original country/region ID |
| `OrigSalesId` | nvarchar |  | Original sales ID |
| `OrigStateId` | nvarchar |  | Original state ID |
| `PackingSlipId` | nvarchar |  | Packing slip ID |
| `PdsCWQty` | numeric |  | Catch weight quantity |
| `PdsCWRemain` | numeric |  | Catch weight remaining |
| `Port` | nvarchar |  | Port |
| `PriceUnit` | numeric |  | Price unit |
| `Qty` | numeric |  | Quantity |
| `Remain` | numeric |  | Remaining |
| `RemainInvent` | numeric |  | Remaining inventory |
| `SalesCategory` | bigint |  | Sales category |
| `SalesGroup` | nvarchar |  | Sales group |
| `SalesId` | nvarchar |  | Sales ID |
| `SalesLineShippingDateConfirmed` | datetime |  | Confirmed ship date of the sales line |
| `SalesLineShippingDateRequested` | datetime |  | Requested ship date of the sales line |
| `SalesUnit` | nvarchar |  | Sales unit |
| `Scrap` | int |  | Scrap |
| `SourceDocumentLine` | bigint |  | Source document line |
| `StatProcId` | nvarchar |  | Statistics process ID |
| `StatValueMST` | numeric |  | Statistical value in the accounting currency |
| `StockedProduct` | int |  | Stocked product |
| `TransactionCode` | nvarchar |  | Transaction code |
| `Transport` | nvarchar |  | Transport |
| `ValueMST` | numeric |  | Value (company currency) |
| `Weight` | numeric |  | Weight |
| `ItemCodeId` | nvarchar |  | Item code ID |
| `ParmLine` | bigint |  | Posting parameter line |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | matches RecId |
| `DlvTerm` | [`DlvTerm`](#dlvterm) | matches Code |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `OrigCountryRegionId` | [`LogisticsAddressCountryRegion`](22-kurulus-adres.md#logisticsaddresscountryregion) | matches CountryRegionId |
| `SalesGroup` | [`CommissionSalesGroup`](#commissionsalesgroup) | matches GroupId |
| `SalesId` | [`SalesTable`](#salestable) | matches SalesId |
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | matches RecId |

## CustPackingSlipSalesLink

Link between packing slip and sales order

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CustomerRef` | nvarchar |  | Customer reference |
| `deliveryDate` | datetime |  | Delivery date |
| `deliveryName` | nvarchar |  | Delivery name |
| `DeliveryPostalAddress` | bigint |  | Delivery postal address |
| `invoiceAccount` | nvarchar |  | Invoice account (the party being invoiced) |
| `orderAccount` | nvarchar |  | Order account (the party that ordered) |
| `origSalesId` | nvarchar |  | Original sales ID |
| `packingSlipId` | nvarchar |  | Packing slip ID |
| `parmId` | nvarchar |  | Parm ID |
| `PurchaseOrder` | nvarchar |  | Purchase order |
| `salesId` | nvarchar |  | Sales ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | matches RecId |

## SalesParmTable

Header data of order posting

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `BatchType`, `CustPackingSlipJour`, `AllowLineLevelTaxAdjustments`, `CredManReleaseReasonId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BankLCExportLine` | bigint |  | Bank LC export line |
| `BatchAdministration` | int |  | Batch administration |
| `CashDiscBaseDate` | datetime |  | Cash discount base date |
| `CashDiscBaseDays` | int |  | Cash discount base days |
| `CurrencyCode` | nvarchar |  | Currency code |
| `CustAccount` | nvarchar |  | Customer account |
| `CustBankAccountId` | nvarchar |  | Customer bank account ID |
| `DeliveryName` | nvarchar |  | Delivery name |
| `DeliveryPostalAddress` | bigint |  | Delivery postal address |
| `DlvMode` | nvarchar |  | Mode of delivery |
| `DlvTerm` | nvarchar |  | Delivery terms |
| `DocumentDate` | datetime |  | Document date |
| `EndDateTime` | datetime |  | End date time |
| `FixedDueDate` | datetime |  | Fixed due date |
| `InventSiteId` | nvarchar |  | Site ID |
| `InvoiceAccount` | nvarchar |  | Invoice account (the party being invoiced) |
| `Log` | nvarchar |  | Log |
| `MCRPackingBoxName` | nvarchar |  | Packing box name |
| `Ordering` | int |  | Ordering |
| `ParmId` | nvarchar |  | Parm ID |
| `ParmJobStatus` | int |  | Parm job status |
| `PostponeVAT` | int |  | Postpone VAT |
| `ProjId` | nvarchar |  | Project ID |
| `ReturnDeadline` | datetime |  | Return deadline |
| `ReturnItemNum` | nvarchar |  | Return item number |
| `ReturnPackingSlipId` | nvarchar |  | Return packing slip ID |
| `ReturnStatus` | int |  | Return status |
| `SalesId` | nvarchar |  | Sales ID |
| `SalesName` | nvarchar |  | Sales name |
| `ShipCarrierAccount` | nvarchar |  | Carrier account |
| `ShipCarrierId` | nvarchar |  | Carrier ID |
| `ShipCarrierPostalAddress` | bigint |  | Carrier postal address |
| `StartDateTime` | datetime |  | Start date time |
| `Storno` | int |  | Storno |
| `TableRefId` | nvarchar |  | Table reference ID |
| `Transdate` | datetime |  | Transaction date |
| `TransportationDocument` | bigint |  | Transportation document |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `CustAccount` | [`CustTable`](04-musteri.md#custtable) | matches AccountNum |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | matches RecId |
| `DlvMode` | [`DlvMode`](#dlvmode) | matches Code |
| `DlvTerm` | [`DlvTerm`](#dlvterm) | matches Code |
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | matches SiteId |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | matches ProjId |
| `SalesId` | [`SalesTable`](#salestable) | matches SalesId |

## SalesParmLine

Line data of order posting

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `DeliverNow`, `PdsCWPreviousDeliverNow`, `PreviousDeliverNow`, `SalesLineRecId`, `BillSchFromBillingSchedules`, `BillSchFromBillingSchedulesNotProcessed`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `changedManually` | int |  | Changed manually |
| `closed` | int |  | Closed (date or flag) |
| `Complete` | int |  | Complete |
| `CustAccount` | nvarchar |  | Customer account |
| `DeliveryName` | nvarchar |  | Delivery name |
| `DeliveryPostalAddress` | bigint |  | Delivery postal address |
| `DlvMode` | nvarchar |  | Mode of delivery |
| `DlvTerm` | nvarchar |  | Delivery terms |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `InventNow` | numeric |  | Inventory now |
| `InventTransId` | nvarchar |  | Lot ID (link to inventory transactions) |
| `InvoiceAccount` | nvarchar |  | Invoice account (the party being invoiced) |
| `ItemId` | nvarchar |  | Item number |
| `LineAmount` | numeric |  | Line amount |
| `LineNum` | numeric |  | Line number |
| `OrigSalesId` | nvarchar |  | Original sales ID |
| `PackingUnit` | nvarchar |  | Packing unit |
| `PackingUnitQty` | numeric |  | Packing unit quantity |
| `ParmId` | nvarchar |  | Parm ID |
| `PdsCWDeliverNow` | numeric |  | Catch weight deliver now |
| `PdsCWRemainAfterInvent` | numeric |  | Catch weight remaining after inventory |
| `PdsCWRemainBefore` | numeric |  | Catch weight remaining before |
| `PreviousInventNow` | numeric |  | Previous inventory now |
| `RemainAfter` | numeric |  | Remaining after |
| `RemainAfterInvent` | numeric |  | Remaining after inventory |
| `RemainBefore` | numeric |  | Remaining before |
| `RemainBeforeInvent` | numeric |  | Remaining before inventory |
| `RemainBeforeInventPhysical` | numeric |  | Remaining before inventory physical |
| `SalesCategory` | bigint |  | Sales category |
| `Scrap` | int |  | Scrap |
| `ShipCarrierAccount` | nvarchar |  | Carrier account |
| `ShipCarrierId` | nvarchar |  | Carrier ID |
| `ShipCarrierPostalAddress` | bigint |  | Carrier postal address |
| `TableRefId` | nvarchar |  | Table reference ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CustAccount` | [`CustTable`](04-musteri.md#custtable) | matches AccountNum |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | matches RecId |
| `DlvMode` | [`DlvMode`](#dlvmode) | matches Code |
| `DlvTerm` | [`DlvTerm`](#dlvterm) | matches Code |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |

## SalesPool

Sales order pools

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | nvarchar |  | Name |
| `SalesPoolId` | nvarchar |  | Sales pool ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## SalesOrigin

Sales origins

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `OriginId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## SalesParameters

Sales parameters

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ApplySmartRoundingAfterConversion`, `BillOfLading`, `BOLfreightChargeTerms`, `BOLfreightCounted`, `BOLlanguageId`, `BOLtrailerLoaded`, `CancelSales`, `CustQuotationTypeId`, `DeleteHeading`, `DeleteLine`, `DeliveryDateUpdateInLines`, `EmplPhoneTypeId`, `EPSalesOriginId`, `LeadTimeSalesDefault`, `MCRAcceptableSalesMargin`, `MCRAllowOutOfBalance`, `MCRCheckHoldNumberOfDays`, `MCRCheckHoldThresholdAmt`, `MCRCopyNotes`, `MCRDefQuoteConvHoldCode`, `MCRHoldCodeNoteType`, `MCRHoldOrderDisplayColor`, `MCROverpaidReviewThreshold`, `MCROverUnderPaymentPrompt`, `MCRPickStagingUseReservation`, `MCRPromptForItemList`, `MCRQuestionableSalesMargin`, `MCRUnderpaidReviewThreshold`, `OrderEntryStatistics`, `PickinglistDefaultLanguage`, `PickRouteStatusOnUpdate`, `PrePrintLevelShippingLabel`, `QuotationNumOfDaysExpiryDate`, `QuotationNumOfDaysFollowUpDate`, `ReduceInvoice`, `ReducePackingSlip`, `ReducePickingList`, `ReturnPeriodOfValidity`, `ShippingStat`, `SplitDeliveryConfirmation`, `SplitDeliveryInvoice`, `SplitDeliveryPackingSlip`, `SplitDeliveryPickingList`, `SplitSiteInvoice`, `SplitSitePackingSlip`, `SplitSitePickingList`, `TransportationDocumentOnPackingSlip`, `UseSettleExchRate`, `ValidDays`, `DocumentTimezonePreference`, `InvoiceTimezonePreference`, `PackingSlipTimezonePreference`, `ERFormatMappingSalesInvoice`, `ERFormatMappingSalesCreditNote`, `ERFormatMappingProjectInvoice`, `ERFormatMappingProjectCreditNote`, `ERFormatMappingCollection`, `DeferDirectDeliveryCreation`, `CheckMultipleWareHouses`, `ASOHDefaultCheck`, `ASOHMandatoryCheck`, `ASOHMandatoryHold`, `ASOHHoldsControl`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccesLevelInvoiced` | int |  | Acces level invoiced |
| `ATPApplyDemandTimeFence` | int |  | ATP delayed demand offset in days |
| `ATPApplySupplyTimeFence` | int |  | ATP delayed supply offset in days |
| `ATPBackwardDemandTimeFence` | int |  | ATP backward demand time fence in days |
| `ATPBackwardSupplyTimeFence` | int |  | ATP backward supply time fence in days |
| `ATPInclPlannedOrders` | int |  | Include planned orders in ATP |
| `ATPTimeFence` | int |  | Available-to-promise (ATP) time fence in days |
| `BOLcarrierName` | nvarchar |  | BOL carrier name |
| `BOLFreightedBy` | int |  | BOL freighted by |
| `Delivery2Invoice` | nvarchar |  | Delivery 2 invoice |
| `DeliveryDateControlType` | int |  | Delivery date control type |
| `Disc` | int |  | Discount |
| `ExchangeRateType` | bigint |  | Exchange rate type |
| `GenericCurrency` | nvarchar |  | Generic currency |
| `IsMatchingAgreementSearchEnabled` | int |  | Is matching agreement search enabled? |
| `Key` | int |  | Key |
| `MarkupHeading` | int |  | Markup heading |
| `MarkupLine` | int |  | Markup line |
| `MCREnableMarginAlert` | int |  | Enable margin alert |
| `OrderBatchTaskSize` | int |  | Order batch task size |
| `OrderType` | int |  | Order type |
| `OverDelivery` | int |  | Over delivery |
| `PdsBatchAttribAutoRes` | int |  | Batch attribute automatic reservation |
| `PostPackingSlip` | int |  | Post packing slip |
| `PriceDateType` | int |  | Price date type |
| `PromptQty` | int |  | Prompt quantity |
| `PromptTransfer` | int |  | Prompt transfer |
| `Reservation` | int |  | Reservation |
| `SalesOriginId` | nvarchar |  | Sales origin ID |
| `SalesPoolId` | nvarchar |  | Sales pool ID |
| `SettleVoucher` | int |  | Settle voucher |
| `SubDelivery` | int |  | Sub delivery |
| `SummaryErrorTolerance` | int |  | Summary error tolerance |
| `SummaryUpdateBy` | int |  | Summary update by |
| `CalendarDays` | int |  | Calendar days |
| `DecimalPrecisionCheckQty` | int |  | Decimal precision check quantity |
| `DefaultLanguage` | int |  | Default language |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ExchangeRateType` | [`ExchangeRateType`](22-kurulus-adres.md#exchangeratetype) | matches RecId |
| `SalesOriginId` | [`SalesOrigin`](#salesorigin) | matches OriginId |
| `SalesPoolId` | [`SalesPool`](#salespool) | matches SalesPoolId |

## SalesAgreementHeader

Sales agreement header

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `CustomerDataAreaId`, `SalesNumberSequence`, `SellingLegalEntity`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CustAccount` | nvarchar |  | Customer account |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CustAccount` | [`CustTable`](04-musteri.md#custtable) | matches AccountNum |

## SalesCarrier

Carriers

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `CarrierName`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Location` | bigint |  | Location |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## SalesBasket

Sales basket

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ECPCustSignUpId`, `Guest`, `InternalExternal`, `PriceCalc`, `SalesBasketId`, `Touch`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PriceGroupId` | nvarchar |  | Price group ID |
| `ContactPersonId` | nvarchar |  | Contact person ID |
| `CurrencyCode` | nvarchar |  | Currency code |
| `CustAccount` | nvarchar |  | Customer account |
| `CustomerRef` | nvarchar |  | Customer reference |
| `DeliveryDate` | datetime |  | Delivery date |
| `DeliveryLocation` | bigint |  | Delivery location |
| `DeliveryName` | nvarchar |  | Delivery name |
| `DiscPercent` | numeric |  | Discount percent |
| `EndDisc` | nvarchar |  | End discount |
| `InclTax` | int |  | Incl tax |
| `InventLocationId` | nvarchar |  | Warehouse ID |
| `InventSiteId` | nvarchar |  | Site ID |
| `LineDisc` | nvarchar |  | Line discount |
| `ManualEntryChangepolicy` | bigint |  | Manual entry change policy |
| `MultiLineDisc` | nvarchar |  | Multi line discount |
| `PurchOrderFormNum` | nvarchar |  | Purchase order form number |
| `SalesType` | int |  | Sales type (0 journal, 2 subscription, 3 sales order, 4 returned order, 6 item requirements) |
| `SessionId` | int |  | Session ID |
| `SystemEntryChangePolicy` | bigint |  | System entry change policy |
| `SystemEntrySource` | int |  | System entry source |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PriceGroupId` | [`PriceDiscGroup`](10-fiyat.md#pricediscgroup) | matches GroupId |
| `ContactPersonId` | [`ContactPerson`](11-crm.md#contactperson) | matches ContactPersonId |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `CustAccount` | [`CustTable`](04-musteri.md#custtable) | matches AccountNum |
| `InventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | matches InventLocationId |
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | matches SiteId |

## SalesTableDelete

Voided sales orders

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Cancelled` | int |  | Cancelled |
| `CustAccount` | nvarchar |  | Customer account |
| `InvoiceAccount` | nvarchar |  | Invoice account (the party being invoiced) |
| `ProjId` | nvarchar |  | Project ID |
| `SalesId` | nvarchar |  | Sales ID |
| `SalesName` | nvarchar |  | Sales name |
| `SalesTable` | varbinary |  | Sales table |
| `SalesType` | int |  | Sales type (0 journal, 2 subscription, 3 sales order, 4 returned order, 6 item requirements) |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CustAccount` | [`CustTable`](04-musteri.md#custtable) | matches AccountNum |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | matches ProjId |
| `SalesId` | [`SalesTable`](#salestable) | matches SalesId |

## ReturnReasonCode

Return reason codes

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ReasonCodeGroupId`, `ReasonCodeId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## ReturnDispositionCode

Return disposition codes

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `DispositionAction`, `DispositionCodeId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## DlvMode

Modes of delivery

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `MCRExpedite`, `DOMPriority`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | nvarchar |  | Code |
| `MarkupGroup` | nvarchar |  | Markup group |
| `ShipCarrierAccountCode` | nvarchar |  | Carrier account code |
| `ShipCarrierDlvType` | int |  | Carrier delivery type |
| `ShipCarrierId` | nvarchar |  | Carrier ID |
| `ShipCarrierName` | nvarchar |  | Carrier name |
| `Transport` | nvarchar |  | Transport |
| `Txt` | nvarchar |  | Description text |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `MarkupGroup` | [`MarkupGroup`](05-satici.md#markupgroup) | matches GroupId |

## DlvTerm

Delivery terms

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ShipCarrierApplyFreeMinimum`, `ShipCarrierFreeMinimum`, `ShipCarrierFreightApplied`, `TaxLocationRole`, `FreightChargeTerm`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | nvarchar |  | Code |
| `IntrastatCode` | nvarchar |  | Intrastat code |
| `Txt` | nvarchar |  | Description text |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## DlvReason

Delivery reasons

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | nvarchar |  | Code |
| `Txt` | nvarchar |  | Description text |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## CommissionSalesGroup

Commission sales groups

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GroupId` | nvarchar |  | Group ID |
| `Name` | nvarchar |  | Name |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## CommissionSalesRep

Sales representatives earning commission

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `CustomersContact`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GroupId` | nvarchar |  | Group ID |
| `Person` | bigint |  | Person |
| `Proportion` | numeric |  | Commission share (percent) |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## CommissionCalc

Commission calculation rules

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `CommissionBase`, `CommissionBasis`, `CustomerCode`, `CustomerRelation`, `DiscLevel`, `SalesRepCode`, `SalesRepRelation`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FromDate` | datetime |  | From date |
| `ItemCode` | int |  | Item code |
| `ItemRelation` | nvarchar |  | Item relation |
| `SearchAgain` | int |  | Search again |
| `ToDate` | datetime |  | To date |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## CommissionTrans

Commission transactions

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AmountCur` | numeric |  | Amount in transaction currency |
| `AmountMST` | numeric |  | Amount in company currency |
| `CurrencyCode` | nvarchar |  | Currency code |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `InvoiceDate` | datetime |  | Invoice date |
| `InvoiceId` | nvarchar |  | Invoice ID |
| `ItemId` | nvarchar |  | Item number |
| `Person` | bigint |  | Person |
| `SalesCategory` | bigint |  | Sales category |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |

## MCRHoldCodeTable

Order hold codes

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `MCRAvailCalc`, `MCRDefaultSOHoldCode`, `MCRHoldCodeDescription`, `MCRHoldCodeDisplayColor`, `MCRUnReserve`, `RoleRefRecID`, `ASOHAutoFollowingHold`, `ASOHOrderEventType`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `MCRHoldCode` | nvarchar |  | Hold code |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## MCRHoldCodeTrans

Orders on hold

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `MCRUser`, `MCRCheckedOut`, `MCRCheckedOutDateTime`, `MCRCheckedOutTo`, `MCRCleared`, `MCRClearedUser`, `MCRComment`, `MCRHoldClearDateTime`, `MCRHoldCodeComment`, `MCRHoldDateTime`, `MCRHoldUser`, `RetailInfocodeId`, `ASOHFollowingHold`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `InventRefId` | nvarchar |  | Inventory reference ID |
| `MCRHoldCode` | nvarchar |  | Hold code |
| `MCRReasonCode` | nvarchar |  | Reason code |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

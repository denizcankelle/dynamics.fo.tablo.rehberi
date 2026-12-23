# Procurement

[← Home](../README.md) · [Türkçe](../../moduller/12-satinalma.md) · 27 tables

| Table | Description |
|---|---|
| [`PurchTable`](#purchtable) | Purchase order header |
| [`PurchLine`](#purchline) | Purchase order lines |
| [`PurchTableHistory`](#purchtablehistory) | Purchase order versions |
| [`PurchLineHistory`](#purchlinehistory) | Versions of purchase order lines |
| [`PurchReqTable`](#purchreqtable) | Purchase requisition header |
| [`PurchReqLine`](#purchreqline) | Purchase requisition lines |
| [`PurchReqBusinessJustificationCodes`](#purchreqbusinessjustificationcodes) | Business justification codes |
| [`PurchRFQCaseTable`](#purchrfqcasetable) | Request for quotation case header |
| [`PurchRFQCaseLine`](#purchrfqcaseline) | Request for quotation case lines |
| [`PurchRFQTable`](#purchrfqtable) | Request for quotation sent to a vendor |
| [`PurchRFQLine`](#purchrfqline) | Lines of a request sent to a vendor |
| [`PurchRFQReplyTable`](#purchrfqreplytable) | Vendor bid header |
| [`PurchRFQReplyLine`](#purchrfqreplyline) | Vendor bid lines |
| [`VendPurchOrderJour`](#vendpurchorderjour) | Purchase order confirmations |
| [`VendPackingSlipJour`](#vendpackingslipjour) | Product receipt header |
| [`VendPackingSlipTrans`](#vendpackingsliptrans) | Product receipt lines |
| [`VendPackingSlipPurchLink`](#vendpackingslippurchlink) | Link between product receipt and purchase order |
| [`VendReceiptsListJour`](#vendreceiptslistjour) | Receipts list header |
| [`VendReceiptsListTrans`](#vendreceiptslisttrans) | Receipts list lines |
| [`PurchParmTable`](#purchparmtable) | Header data of purchase posting |
| [`PurchParmLine`](#purchparmline) | Line data of purchase posting |
| [`PurchPool`](#purchpool) | Purchase order pools |
| [`PurchParameters`](#purchparameters) | Procurement parameters |
| [`PurchAgreementHeader`](#purchagreementheader) | Purchase agreement header |
| [`VendCategory`](#vendcategory) | Procurement categories of a vendor |
| [`ConsignmentReplenishmentOrderHeader`](#consignmentreplenishmentorderheader) | Consignment replenishment order header |
| [`ConsignmentReplenishmentOrderLine`](#consignmentreplenishmentorderline) | Consignment replenishment order lines |

## PurchTable

Purchase order header

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `RetailDriverDetails`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OrderAccount` | nvarchar |  | Order account (the party that ordered) |
| `LineDisc` | nvarchar |  | Line discount |
| `AccountingDate` | datetime |  | Accounting date |
| `AccountingDistributionTemplate` | bigint |  | Accounting distribution template |
| `AddressRefRecId` | bigint |  | Address record reference |
| `AddressRefTableId` | int |  | Address reference table ID |
| `AutoSummaryModuleType` | int |  | Auto summary module type |
| `AvailSalesDate` | datetime |  | Avail sales date |
| `BankCentralBankPurposeCode` | nvarchar |  | Bank central bank purpose code |
| `BankCentralBankPurposeText` | nvarchar |  | Bank central bank purpose text |
| `BankDocumentType` | int |  | Bank document type |
| `CashDisc` | nvarchar |  | Cash discount |
| `CashDiscPercent` | numeric |  | Cash discount percent |
| `ChangeRequestRequired` | int |  | Change request required |
| `ConfirmedDlv` | datetime |  | Confirmed delivery |
| `ConfirmedDlvEarliest` | datetime |  | Confirmed delivery earliest |
| `ConfirmingPO` | bigint |  | Confirming PO |
| `ContactPersonId` | nvarchar |  | Contact person ID |
| `CountyOrigDest` | nvarchar |  | County original destination |
| `CovStatus` | int |  | Coverage status |
| `CrossDockingDate` | datetime |  | Cross docking date |
| `CurrencyCode` | nvarchar |  | Currency code |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DeliveryDate` | datetime |  | Delivery date |
| `DeliveryName` | nvarchar |  | Delivery name |
| `DeliveryPostalAddress` | bigint |  | Delivery postal address |
| `DeliveryType` | int |  | Delivery type |
| `DiscPercent` | numeric |  | Discount percent |
| `DlvMode` | nvarchar |  | Mode of delivery |
| `DlvTerm` | nvarchar |  | Delivery terms |
| `DocumentState` | int |  | Document state |
| `DocumentStatus` | int |  | Document status |
| `Email` | nvarchar |  | Email |
| `EndDisc` | nvarchar |  | End discount |
| `EnterpriseNumber` | nvarchar |  | Enterprise number |
| `ExchangeRateDate` | datetime |  | Exchange rate date |
| `FinalizeClosingDate` | datetime |  | Finalize closing date |
| `FixedDueDate` | datetime |  | Fixed due date |
| `FixedExchRate` | numeric |  | Fixed exchange rate |
| `FreightSlipType` | int |  | Freight slip type |
| `FreightZone` | nvarchar |  | Freight zone |
| `FSHAutoCreated` | int |  | Created automatically |
| `InclTax` | int |  | Incl tax |
| `InterCompanyAllowIndirectCreation` | int |  | Intercompany allow indirect creation |
| `InterCompanyCompanyId` | nvarchar |  | Intercompany company ID |
| `InterCompanyCustPurchOrderFormNum` | nvarchar |  | Intercompany customer purchase order form number |
| `InterCompanyDirectDelivery` | int |  | Intercompany direct delivery |
| `InterCompanyOrder` | int |  | Intercompany order |
| `InterCompanyOrigin` | int |  | Intercompany origin |
| `InterCompanyOriginalCustAccount` | nvarchar |  | Intercompany original customer account |
| `InterCompanyOriginalSalesId` | nvarchar |  | Intercompany original sales ID |
| `InterCompanySalesId` | nvarchar |  | Intercompany sales ID |
| `InventLocationId` | nvarchar |  | Warehouse ID |
| `InventSiteId` | nvarchar |  | Site ID |
| `InvoiceAccount` | nvarchar |  | Invoice account (the party being invoiced) |
| `IsEncumbranceRequired` | int |  | Is encumbrance required? |
| `IsModified` | int |  | Is modified? |
| `ItemBuyerGroupId` | nvarchar |  | Item buyer group ID |
| `LanguageId` | nvarchar |  | Language ID |
| `ListCode` | int |  | EU sales list code |
| `LocalDeliveryDate` | datetime |  | Local delivery date |
| `ManualEntryChangepolicy` | bigint |  | Manual entry change policy |
| `MarkupGroup` | nvarchar |  | Markup group |
| `MatchingAgreement` | bigint |  | Matching agreement |
| `MCRDropShipment` | int |  | Drop shipment |
| `MultiLineDisc` | nvarchar |  | Multi line discount |
| `NumberSequenceGroup` | nvarchar |  | Number sequence group |
| `OneTimeSupplier` | int |  | One time supplier |
| `OneTimeVendor` | int |  | One time vendor |
| `Payment` | nvarchar |  | Terms of payment |
| `PaymentSched` | nvarchar |  | Payment scheduled |
| `PaymMode` | nvarchar |  | Payment mode |
| `PaymSpec` | nvarchar |  | Payment spec |
| `Port` | nvarchar |  | Port |
| `PostingProfile` | nvarchar |  | Posting profile |
| `PriceGroupId` | nvarchar |  | Price group ID |
| `ProjId` | nvarchar |  | Project ID |
| `PurchaseType` | int |  | Purchase type |
| `PurchId` | nvarchar |  | Purchase ID |
| `PurchName` | nvarchar |  | Purchase name |
| `PurchPoolId` | nvarchar |  | Purchase pool ID |
| `PurchStatus` | int |  | Purchase status (0 none, 1 open order, 2 received, 3 invoiced, 4 canceled) |
| `ReasonTableRef` | bigint |  | Reason table reference |
| `ReceiptDateConfirmed` | datetime |  | Receipt date confirmed |
| `ReplenishmentLocation` | nvarchar |  | Replenishment location |
| `ReqAttention` | nvarchar |  | Requirement attention |
| `Requester` | bigint |  | Requester |
| `RetailRetailStatusType` | int |  | Retail retail status type |
| `ReturnItemNum` | nvarchar |  | Return item number |
| `ReturnReasonCodeId` | nvarchar |  | Return reason code ID |
| `ReturnReplacementCreated` | int |  | Return replacement created |
| `ServiceAddress` | nvarchar |  | Service address |
| `ServiceCategory` | nvarchar |  | Service category |
| `ServiceDate` | datetime |  | Service date |
| `ServiceName` | nvarchar |  | Service name |
| `SettleVoucher` | int |  | Settle voucher |
| `ShippingDateConfirmed` | datetime |  | Shipping date confirmed |
| `ShippingDateRequested` | datetime |  | Shipping date requested |
| `SkipUpdate` | int |  | Skip update |
| `SourceDocumentHeader` | bigint |  | Source document header |
| `SourceDocumentLine` | bigint |  | Source document line |
| `StatProcId` | nvarchar |  | Statistics process ID |
| `SystemEntryChangePolicy` | bigint |  | System entry change policy |
| `SystemEntrySource` | int |  | System entry source |
| `TAMVendRebateGroupId` | nvarchar |  | Vendor rebate group |
| `TaxGroup` | nvarchar |  | Tax group |
| `TransactionCode` | nvarchar |  | Transaction code |
| `Transport` | nvarchar |  | Transport |
| `TransportationDocument` | bigint |  | Transportation document |
| `URL` | nvarchar |  | URL |
| `VATNum` | nvarchar |  | VAT number |
| `VendGroup` | nvarchar |  | Vendor group |
| `VendorRef` | nvarchar |  | Vendor reference |
| `WorkerPurchPlacer` | bigint |  | Worker purchase placer |
| `SkipCreateMarkup` | int |  | Skip create markup |
| `SkipVersioning` | int |  | Skip versioning |
| `PurchaseOrderHeaderCreationMethod` | int |  | Purchase order header creation method |
| `PurchOrderFormNum` | nvarchar |  | Purchase order form number |
| `BillToAddress` | bigint |  | Bill to address |
| `ReportingCurrencyFixedExchRate` | numeric |  | Reporting currency fixed exchange rate |
| `CXMLOrderEnable` | int |  | Send orders by cXML |
| `ExtensionQuantity` | numeric |  | Extension quantity |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `OrderAccount` | [`VendTable`](05-satici.md#vendtable) | matches AccountNum |
| `CashDisc` | [`CashDisc`](05-satici.md#cashdisc) | matches CashDiscCode |
| `ContactPersonId` | [`ContactPerson`](11-crm.md#contactperson) | matches ContactPersonId |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | matches RecId |
| `DlvMode` | [`DlvMode`](09-satis.md#dlvmode) | matches Code |
| `DlvTerm` | [`DlvTerm`](09-satis.md#dlvterm) | matches Code |
| `InterCompanySalesId` | [`SalesTable`](09-satis.md#salestable) | matches SalesId |
| `InventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | matches InventLocationId |
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | matches SiteId |
| `InvoiceAccount` | [`VendTable`](05-satici.md#vendtable) | matches AccountNum |
| `ItemBuyerGroupId` | [`InventBuyerGroup`](13-urun.md#inventbuyergroup) | matches Group |
| `MarkupGroup` | [`MarkupGroup`](05-satici.md#markupgroup) | matches GroupId |
| `Payment` | [`PaymTerm`](05-satici.md#paymterm) | matches PaymTermId |
| `PaymentSched` | [`PaymSched`](05-satici.md#paymsched) | matches Name |
| `PaymMode` | [`VendPaymModeTable`](05-satici.md#vendpaymmodetable) | matches PaymMode |
| `PostingProfile` | [`VendLedger`](05-satici.md#vendledger) | matches PostingProfile |
| `PriceGroupId` | [`PriceDiscGroup`](10-fiyat.md#pricediscgroup) | matches GroupId |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | matches ProjId |
| `PurchPoolId` | [`PurchPool`](#purchpool) | matches PurchPoolId |
| `ReasonTableRef` | [`ReasonTableRef`](01-genel-muhasebe.md#reasontableref) | matches RecId |
| `ReturnReasonCodeId` | [`ReturnReasonCode`](09-satis.md#returnreasoncode) | matches ReasonCodeId |
| `SourceDocumentHeader` | [`SourceDocumentHeader`](01-genel-muhasebe.md#sourcedocumentheader) | matches RecId |
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | matches RecId |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `VendGroup` | [`VendGroup`](05-satici.md#vendgroup) | matches VendGroup |

## PurchLine

Purchase order lines

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `RetailLineNumEx1`, `RetailTempValueEx2`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TaxItemGroup` | nvarchar |  | Tax item group |
| `TaxGroup` | nvarchar |  | Tax group |
| `AccountingDistributionTemplate` | bigint |  | Accounting distribution template |
| `ActivityNumber` | nvarchar |  | Activity number |
| `AddressRefRecId` | bigint |  | Address record reference |
| `AddressRefTableId` | int |  | Address reference table ID |
| `AgreementSkipAutoLink` | int |  | Agreement skip auto link |
| `AssetBookId` | nvarchar |  | Asset book ID |
| `AssetGroup` | nvarchar |  | Asset group |
| `AssetId` | nvarchar |  | Asset ID |
| `AssetTransTypePurch` | int |  | Asset transaction type purchase |
| `BarCode` | nvarchar |  | Barcode |
| `BarCodeType` | nvarchar |  | Barcode type |
| `Blocked` | int |  | Blocked |
| `Complete` | int |  | Complete |
| `ConfirmedDlv` | datetime |  | Confirmed delivery |
| `ConfirmedTaxAmount` | numeric |  | Confirmed tax amount |
| `ConfirmedTaxWriteCode` | nvarchar |  | Confirmed tax write code |
| `CountyOrigDest` | nvarchar |  | County original destination |
| `CovRef` | int |  | Coverage reference |
| `CreateFixedAsset` | int |  | Create fixed asset |
| `CurrencyCode` | nvarchar |  | Currency code |
| `CustomerRef` | nvarchar |  | Customer reference |
| `CustPurchaseOrderFormNum` | nvarchar |  | Customer purchase order form number |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DeliveryDate` | datetime |  | Delivery date |
| `DeliveryName` | nvarchar |  | Delivery name |
| `DeliveryPostalAddress` | bigint |  | Delivery postal address |
| `DeliveryType` | int |  | Delivery type |
| `DepreciationStartDate` | datetime |  | Depreciation start date |
| `DiscAmount` | numeric |  | Discount amount |
| `DiscPercent` | numeric |  | Discount percent |
| `EditableInWorkflow` | int |  | Editable in workflow |
| `ExternalItemId` | nvarchar |  | External item ID |
| `InterCompanyInventTransId` | nvarchar |  | Intercompany lot ID |
| `InterCompanyOrigin` | int |  | Intercompany origin |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `InventInvoiceNow` | numeric |  | Inventory invoice now |
| `InventReceivedNow` | numeric |  | Inventory received now |
| `InventRefId` | nvarchar |  | Inventory reference ID |
| `InventRefTransId` | nvarchar |  | Reference lot ID |
| `InventTransId` | nvarchar |  | Lot ID (link to inventory transactions) |
| `IsDeleted` | int |  | Is deleted? |
| `IsFinalized` | int |  | Is finalized? |
| `IsInvoiceMatched` | int |  | Is invoice matched? |
| `IsModified` | int |  | Is modified? |
| `IsPwp` | int |  | Pay when paid |
| `ItemBOMId` | nvarchar |  | Item BOM ID |
| `ItemId` | nvarchar |  | Item number |
| `ItemRefType` | int |  | Item reference type |
| `ItemRouteId` | nvarchar |  | Item route ID |
| `LedgerDimension` | bigint |  | Account and dimension combination (LedgerDimension) |
| `LineAmount` | numeric |  | Line amount |
| `LineDeliveryType` | int |  | Line delivery type |
| `LineDisc` | numeric |  | Line discount |
| `LineHeader` | nvarchar |  | Line header |
| `LineNumber` | bigint |  | Line number |
| `LinePercent` | numeric |  | Line percent |
| `ManualEntryChangepolicy` | bigint |  | Manual entry change policy |
| `ManualModifiedField` | int |  | Manual modified field |
| `MatchingAgreementLine` | bigint |  | Matching agreement line |
| `MatchingPolicy` | int |  | Matching policy |
| `MCRDropShipComment` | nvarchar |  | Drop ship comment |
| `MCRDropShipment` | int |  | Drop shipment |
| `MCRDropShipStatus` | int |  | Drop ship status |
| `MCROrderLine2PriceHistoryRef` | bigint |  | Order line 2 price history reference |
| `MultiLnDisc` | numeric |  | Multi line discount |
| `MultiLnPercent` | numeric |  | Multi line percent |
| `Name` | nvarchar |  | Name |
| `OverDeliveryPct` | numeric |  | Over delivery percent |
| `PackedWHSLine` | varbinary |  | Packed WHS line |
| `PDSCalculationId` | nvarchar |  | Calculation ID |
| `PdsCWInventReceivedNow` | numeric |  | Catch weight inventory received now |
| `PdsCWQty` | numeric |  | Catch weight quantity |
| `PdsCWRemainInventFinancial` | numeric |  | Catch weight remaining inventory financial |
| `PdsCWRemainInventPhysical` | numeric |  | Catch weight remaining inventory physical |
| `PlanReference` | bigint |  | Plan reference |
| `Port` | nvarchar |  | Port |
| `PriceUnit` | numeric |  | Price unit |
| `ProcurementCategory` | bigint |  | Procurement category |
| `ProjCategoryId` | nvarchar |  | Project category ID |
| `ProjId` | nvarchar |  | Project ID |
| `ProjLinePropertyId` | nvarchar |  | Project line property ID |
| `ProjSalesCurrencyId` | nvarchar |  | Project sales currency ID |
| `ProjSalesPrice` | numeric |  | Project sales price |
| `ProjSalesUnitId` | nvarchar |  | Project sales unit ID |
| `ProjTaxGroupId` | nvarchar |  | Project tax group ID |
| `ProjTaxItemGroupId` | nvarchar |  | Project tax item group ID |
| `ProjTransId` | nvarchar |  | Project transaction ID |
| `ProjWorker` | bigint |  | Project worker |
| `PSARetainScheduleId` | nvarchar |  | Retain schedule ID |
| `PSATotalRetainAmount` | numeric |  | Total retain amount |
| `PurchaseType` | int |  | Purchase type |
| `PurchId` | nvarchar |  | Purchase ID |
| `PurchMarkup` | numeric |  | Purchase markup |
| `PurchPrice` | numeric |  | Purchase price |
| `PurchQty` | numeric |  | Purchase quantity |
| `PurchReceivedNow` | numeric |  | Purchase received now |
| `PurchReqId` | nvarchar |  | Purchase requirement ID |
| `PurchReqLineRefId` | uniqueidentifier |  | Purchase requirement line reference ID |
| `PurchStatus` | int |  | Purchase status (0 none, 1 open order, 2 received, 3 invoiced, 4 canceled) |
| `PurchUnit` | nvarchar |  | Purchase unit |
| `QtyOrdered` | numeric |  | Quantity ordered |
| `RBOPackageLineNum` | numeric |  | Package line number |
| `Remainder` | numeric |  | Remainder |
| `RemainInventFinancial` | numeric |  | Remaining inventory financial |
| `RemainInventPhysical` | numeric |  | Physical remaining quantity (inventory unit) |
| `RemainPurchFinancial` | numeric |  | Remaining purchase financial |
| `RemainPurchPhysical` | numeric |  | Remaining purchase physical |
| `ReqAttention` | nvarchar |  | Requirement attention |
| `ReqPlanIdSched` | nvarchar |  | Requirement plan ID scheduled |
| `ReqPOId` | nvarchar |  | Requirement PO ID |
| `Requester` | bigint |  | Requester |
| `RetailPackageId` | nvarchar |  | Retail package ID |
| `ReturnActionId` | nvarchar |  | Return action ID |
| `ReturnDispositionCodeId` | nvarchar |  | Return disposition code ID |
| `ReturnStatus` | int |  | Return status |
| `Scrap` | int |  | Scrap |
| `ServiceAddress` | nvarchar |  | Service address |
| `ServiceDate` | datetime |  | Service date |
| `ShippingDateConfirmed` | datetime |  | Shipping date confirmed |
| `ShippingDateRequested` | datetime |  | Shipping date requested |
| `SkipUpdate` | int |  | Skip update |
| `SourceDocumentLine` | bigint |  | Source document line |
| `StatProcId` | nvarchar |  | Statistics process ID |
| `StatTriangularDeal` | int |  | Statistics triangular deal |
| `StockedProduct` | int |  | Stocked product |
| `SystemEntryChangePolicy` | bigint |  | System entry change policy |
| `SystemEntrySource` | int |  | System entry source |
| `TAMItemVendRebateGroupId` | nvarchar |  | Vendor rebate item group |
| `Tax1099Amount` | numeric |  | Amount to report on the 1099 form (US) |
| `Tax1099Fields` | bigint |  | Box on the 1099 form (US) |
| `Tax1099RecId` | bigint |  | 1099 box definition record (US) |
| `Tax1099State` | nvarchar |  | 1099 state (US) |
| `Tax1099StateAmount` | numeric |  | 1099 state amount (US) |
| `TaxAutogenerated` | int |  | Tax generated automatically |
| `TransactionCode` | nvarchar |  | Transaction code |
| `Transport` | nvarchar |  | Transport |
| `UnderDeliveryPct` | numeric |  | Under delivery percent |
| `VariantId` | nvarchar |  | Variant ID |
| `VendAccount` | nvarchar |  | Vendor account |
| `VendGroup` | nvarchar |  | Vendor group |
| `WfDeliveryDueState` | int |  | Wf delivery due state |
| `WfInvReceivedState` | int |  | Wf inventory received state |
| `WorkflowState` | int |  | Workflow state |
| `CreditedVendInvoiceTrans` | bigint |  | Credited vendor invoice transaction |
| `IntrastatCommodity` | bigint |  | Intrastat commodity code record |
| `OrigCountryRegionId` | nvarchar |  | Original country/region ID |
| `OrigStateId` | nvarchar |  | Original state ID |
| `SkipCreateMarkup` | int |  | Skip create markup |
| `IntercompanyOSOSourcingInventSiteId` | nvarchar |  | Intercompany OSO sourcing site ID |
| `IntercompanyOSOSourcingInventLocationId` | nvarchar |  | Intercompany OSO sourcing warehouse ID |
| `PurchaseOrderLineCreationMethod` | int |  | Purchase order line creation method |
| `SyncIntercompanySalesLine` | int |  | Sync intercompany sales line |
| `SkipDeliveryScheduleUpdate` | int |  | Skip delivery schedule update |
| `SkipPriceDiscCalc` | int |  | Skip price discount calculation |
| `PurchSupplierAuxId` | nvarchar |  | Supplier auxiliary part ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `AssetBookId` | [`AssetBookTable`](08-duran-varlik.md#assetbooktable) | matches BookId |
| `AssetGroup` | [`AssetGroup`](08-duran-varlik.md#assetgroup) | matches GroupId |
| `AssetId` | [`AssetTable`](08-duran-varlik.md#assettable) | matches AssetId |
| `BarCodeType` | [`BarcodeSetup`](13-urun.md#barcodesetup) | matches barcodeSetupId |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | matches RecId |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemBOMId` | [`BOMTable`](16-uretim.md#bomtable) | matches BOMId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `ItemRouteId` | [`RouteTable`](16-uretim.md#routetable) | matches RouteId |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |
| `ProjCategoryId` | [`ProjCategory`](18-proje.md#projcategory) | matches CategoryId |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | matches ProjId |
| `ProjLinePropertyId` | [`ProjLineProperty`](18-proje.md#projlineproperty) | matches LinePropertyId |
| `ProjTaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `ProjTaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |
| `PurchId` | [`PurchTable`](#purchtable) | matches PurchId |
| `ReturnDispositionCodeId` | [`ReturnDispositionCode`](09-satis.md#returndispositioncode) | matches DispositionCodeId |
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | matches RecId |
| `VendAccount` | [`VendTable`](05-satici.md#vendtable) | matches AccountNum |
| `VendGroup` | [`VendGroup`](05-satici.md#vendgroup) | matches VendGroup |
| `OrigCountryRegionId` | [`LogisticsAddressCountryRegion`](22-kurulus-adres.md#logisticsaddresscountryregion) | matches CountryRegionId |

## PurchTableHistory

Purchase order versions

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LineDisc` | nvarchar |  | Line discount |
| `OrderAccount` | nvarchar |  | Order account (the party that ordered) |
| `AccountingDate` | datetime |  | Accounting date |
| `AccountingDistributionTemplate` | bigint |  | Accounting distribution template |
| `AddressRefRecId` | bigint |  | Address record reference |
| `AddressRefTableId` | int |  | Address reference table ID |
| `AutoSummaryModuleType` | int |  | Auto summary module type |
| `BankCentralBankPurposeCode` | nvarchar |  | Bank central bank purpose code |
| `BankCentralBankPurposeText` | nvarchar |  | Bank central bank purpose text |
| `BankDocumentType` | int |  | Bank document type |
| `CashDisc` | nvarchar |  | Cash discount |
| `CashDiscPercent` | numeric |  | Cash discount percent |
| `ConfirmedDlvEarliest` | datetime |  | Confirmed delivery earliest |
| `ConfirmingPO` | bigint |  | Confirming PO |
| `ContactPersonId` | nvarchar |  | Contact person ID |
| `CountyOrigDest` | nvarchar |  | County original destination |
| `CovStatus` | int |  | Coverage status |
| `CurrencyCode` | nvarchar |  | Currency code |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DeliveryDate` | datetime |  | Delivery date |
| `DeliveryName` | nvarchar |  | Delivery name |
| `DeliveryPostalAddress` | bigint |  | Delivery postal address |
| `DeliveryType` | int |  | Delivery type |
| `DiscPercent` | numeric |  | Discount percent |
| `DlvMode` | nvarchar |  | Mode of delivery |
| `DlvTerm` | nvarchar |  | Delivery terms |
| `DocumentState` | int |  | Document state |
| `DocumentStatus` | int |  | Document status |
| `Email` | nvarchar |  | Email |
| `EndDisc` | nvarchar |  | End discount |
| `EnterpriseNumber` | nvarchar |  | Enterprise number |
| `FinalizeClosingDate` | datetime |  | Finalize closing date |
| `FixedDueDate` | datetime |  | Fixed due date |
| `FixedExchRate` | numeric |  | Fixed exchange rate |
| `FreightSlipType` | int |  | Freight slip type |
| `FreightZone` | nvarchar |  | Freight zone |
| `InclTax` | int |  | Incl tax |
| `InterCompanyAllowIndirectCreation` | int |  | Intercompany allow indirect creation |
| `InterCompanyCompanyId` | nvarchar |  | Intercompany company ID |
| `InterCompanyCustPurchOrderFormNum` | nvarchar |  | Intercompany customer purchase order form number |
| `InterCompanyDirectDelivery` | int |  | Intercompany direct delivery |
| `InterCompanyOrder` | int |  | Intercompany order |
| `InterCompanyOrigin` | int |  | Intercompany origin |
| `InterCompanyOriginalCustAccount` | nvarchar |  | Intercompany original customer account |
| `InterCompanyOriginalSalesId` | nvarchar |  | Intercompany original sales ID |
| `InterCompanySalesId` | nvarchar |  | Intercompany sales ID |
| `InventLocationId` | nvarchar |  | Warehouse ID |
| `InventSiteId` | nvarchar |  | Site ID |
| `InvoiceAccount` | nvarchar |  | Invoice account (the party being invoiced) |
| `IsEncumbranceRequired` | int |  | Is encumbrance required? |
| `ItemBuyerGroupId` | nvarchar |  | Item buyer group ID |
| `LanguageId` | nvarchar |  | Language ID |
| `Listcode` | int |  | EU sales list code |
| `MarkupGroup` | nvarchar |  | Markup group |
| `MatchingAgreement` | bigint |  | Matching agreement |
| `MultiLineDisc` | nvarchar |  | Multi line discount |
| `NumberSequenceGroup` | nvarchar |  | Number sequence group |
| `OneTimeVendor` | int |  | One time vendor |
| `Payment` | nvarchar |  | Terms of payment |
| `PaymentSched` | nvarchar |  | Payment scheduled |
| `PaymMode` | nvarchar |  | Payment mode |
| `PaymSpec` | nvarchar |  | Payment spec |
| `Port` | nvarchar |  | Port |
| `PostingProfile` | nvarchar |  | Posting profile |
| `PriceGroupId` | nvarchar |  | Price group ID |
| `ProjId` | nvarchar |  | Project ID |
| `PurchaseType` | int |  | Purchase type |
| `PurchId` | nvarchar |  | Purchase ID |
| `PurchName` | nvarchar |  | Purchase name |
| `PurchPoolId` | nvarchar |  | Purchase pool ID |
| `PurchStatus` | int |  | Purchase status (0 none, 1 open order, 2 received, 3 invoiced, 4 canceled) |
| `ReasonTableRef` | bigint |  | Reason table reference |
| `ReceiptDateConfirmed` | datetime |  | Receipt date confirmed |
| `ReqAttention` | nvarchar |  | Requirement attention |
| `Requester` | bigint |  | Requester |
| `ReturnItemNum` | nvarchar |  | Return item number |
| `ReturnReasonCodeId` | nvarchar |  | Return reason code ID |
| `ReturnReplacementCreated` | int |  | Return replacement created |
| `SettleVoucher` | int |  | Settle voucher |
| `ShippingDateConfirmed` | datetime |  | Shipping date confirmed |
| `ShippingDateRequested` | datetime |  | Shipping date requested |
| `SkipUpdate` | int |  | Skip update |
| `SourceDocumentHeader` | bigint |  | Source document header |
| `SourceDocumentLine` | bigint |  | Source document line |
| `StatProcId` | nvarchar |  | Statistics process ID |
| `TaxGroup` | nvarchar |  | Tax group |
| `TransactionCode` | nvarchar |  | Transaction code |
| `Transport` | nvarchar |  | Transport |
| `TransportationDocument` | bigint |  | Transportation document |
| `URL` | nvarchar |  | URL |
| `ValidFrom` | datetime |  | Valid from |
| `ValidTo` | datetime |  | Valid to |
| `VATNum` | nvarchar |  | VAT number |
| `VendGroup` | nvarchar |  | Vendor group |
| `VendorRef` | nvarchar |  | Vendor reference |
| `WorkerPurchPlacer` | bigint |  | Worker purchase placer |
| `PurchaseOrderHeaderCreationMethod` | int |  | Purchase order header creation method |
| `PurchOrderFormNum` | nvarchar |  | Purchase order form number |
| `ReportingCurrencyFixedExchRate` | numeric |  | Reporting currency fixed exchange rate |
| `CXMLOrderEnable` | int |  | Send orders by cXML |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CashDisc` | [`CashDisc`](05-satici.md#cashdisc) | matches CashDiscCode |
| `ContactPersonId` | [`ContactPerson`](11-crm.md#contactperson) | matches ContactPersonId |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | matches RecId |
| `DlvMode` | [`DlvMode`](09-satis.md#dlvmode) | matches Code |
| `DlvTerm` | [`DlvTerm`](09-satis.md#dlvterm) | matches Code |
| `InventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | matches InventLocationId |
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | matches SiteId |
| `ItemBuyerGroupId` | [`InventBuyerGroup`](13-urun.md#inventbuyergroup) | matches Group |
| `MarkupGroup` | [`MarkupGroup`](05-satici.md#markupgroup) | matches GroupId |
| `Payment` | [`PaymTerm`](05-satici.md#paymterm) | matches PaymTermId |
| `PaymentSched` | [`PaymSched`](05-satici.md#paymsched) | matches Name |
| `PaymMode` | [`VendPaymModeTable`](05-satici.md#vendpaymmodetable) | matches PaymMode |
| `PostingProfile` | [`VendLedger`](05-satici.md#vendledger) | matches PostingProfile |
| `PriceGroupId` | [`PriceDiscGroup`](10-fiyat.md#pricediscgroup) | matches GroupId |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | matches ProjId |
| `PurchId` | [`PurchTable`](#purchtable) | matches PurchId |
| `PurchPoolId` | [`PurchPool`](#purchpool) | matches PurchPoolId |
| `ReasonTableRef` | [`ReasonTableRef`](01-genel-muhasebe.md#reasontableref) | matches RecId |
| `ReturnReasonCodeId` | [`ReturnReasonCode`](09-satis.md#returnreasoncode) | matches ReasonCodeId |
| `SourceDocumentHeader` | [`SourceDocumentHeader`](01-genel-muhasebe.md#sourcedocumentheader) | matches RecId |
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | matches RecId |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `VendGroup` | [`VendGroup`](05-satici.md#vendgroup) | matches VendGroup |

## PurchLineHistory

Versions of purchase order lines

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TaxItemGroup` | nvarchar |  | Tax item group |
| `TaxGroup` | nvarchar |  | Tax group |
| `AccountingDistributionTemplate` | bigint |  | Accounting distribution template |
| `ActivityNumber` | nvarchar |  | Activity number |
| `AddressRefRecId` | bigint |  | Address record reference |
| `AddressRefTableId` | int |  | Address reference table ID |
| `AgreementSkipAutoLink` | int |  | Agreement skip auto link |
| `AssetBookId` | nvarchar |  | Asset book ID |
| `AssetGroup` | nvarchar |  | Asset group |
| `AssetId` | nvarchar |  | Asset ID |
| `AssetTransTypePurch` | int |  | Asset transaction type purchase |
| `BarCode` | nvarchar |  | Barcode |
| `BarCodeType` | nvarchar |  | Barcode type |
| `Blocked` | int |  | Blocked |
| `Complete` | int |  | Complete |
| `ConfirmedDlv` | datetime |  | Confirmed delivery |
| `ConfirmedTaxAmount` | numeric |  | Confirmed tax amount |
| `ConfirmedTaxWriteCode` | nvarchar |  | Confirmed tax write code |
| `CountyOrigDest` | nvarchar |  | County original destination |
| `CovRef` | int |  | Coverage reference |
| `CreateFixedAsset` | int |  | Create fixed asset |
| `CurrencyCode` | nvarchar |  | Currency code |
| `CustomerRef` | nvarchar |  | Customer reference |
| `CustPurchaseOrderFormNum` | nvarchar |  | Customer purchase order form number |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DeliveryDate` | datetime |  | Delivery date |
| `DeliveryName` | nvarchar |  | Delivery name |
| `DeliveryPostalAddress` | bigint |  | Delivery postal address |
| `DeliveryType` | int |  | Delivery type |
| `DepreciationStartDate` | datetime |  | Depreciation start date |
| `DiscAmount` | numeric |  | Discount amount |
| `DiscPercent` | numeric |  | Discount percent |
| `ExternalItemId` | nvarchar |  | External item ID |
| `InterCompanyInventTransId` | nvarchar |  | Intercompany lot ID |
| `InterCompanyOrigin` | int |  | Intercompany origin |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `InventReceivedNow` | numeric |  | Inventory received now |
| `InventRefId` | nvarchar |  | Inventory reference ID |
| `InventRefTransId` | nvarchar |  | Reference lot ID |
| `InventTransId` | nvarchar |  | Lot ID (link to inventory transactions) |
| `IsFinalized` | int |  | Is finalized? |
| `ItemBOMId` | nvarchar |  | Item BOM ID |
| `ItemId` | nvarchar |  | Item number |
| `ItemRefType` | int |  | Item reference type |
| `ItemRouteId` | nvarchar |  | Item route ID |
| `LedgerDimension` | bigint |  | Account and dimension combination (LedgerDimension) |
| `LineAmount` | numeric |  | Line amount |
| `LineDeliveryType` | int |  | Line delivery type |
| `LineDisc` | numeric |  | Line discount |
| `LineHeader` | nvarchar |  | Line header |
| `LineNumber` | bigint |  | Line number |
| `LinePercent` | numeric |  | Line percent |
| `MatchingAgreementLine` | bigint |  | Matching agreement line |
| `MatchingPolicy` | int |  | Matching policy |
| `MCRDropShipComment` | nvarchar |  | Drop ship comment |
| `MCRDropShipment` | int |  | Drop shipment |
| `MCRDropShipStatus` | int |  | Drop ship status |
| `MultiLnDisc` | numeric |  | Multi line discount |
| `MultiLnPercent` | numeric |  | Multi line percent |
| `Name` | nvarchar |  | Name |
| `OverDeliveryPct` | numeric |  | Over delivery percent |
| `PdsCWInventReceivedNow` | numeric |  | Catch weight inventory received now |
| `PdsCWQty` | numeric |  | Catch weight quantity |
| `PdsCWRemainInventFinancial` | numeric |  | Catch weight remaining inventory financial |
| `PdsCWRemainInventPhysical` | numeric |  | Catch weight remaining inventory physical |
| `Port` | nvarchar |  | Port |
| `PriceUnit` | numeric |  | Price unit |
| `ProcurementCategory` | bigint |  | Procurement category |
| `ProjCategoryId` | nvarchar |  | Project category ID |
| `ProjId` | nvarchar |  | Project ID |
| `ProjLinePropertyId` | nvarchar |  | Project line property ID |
| `ProjSalesCurrencyId` | nvarchar |  | Project sales currency ID |
| `ProjSalesPrice` | numeric |  | Project sales price |
| `ProjSalesUnitId` | nvarchar |  | Project sales unit ID |
| `ProjTaxGroupId` | nvarchar |  | Project tax group ID |
| `ProjTaxItemGroupId` | nvarchar |  | Project tax item group ID |
| `ProjTransId` | nvarchar |  | Project transaction ID |
| `ProjWorker` | bigint |  | Project worker |
| `PurchaseType` | int |  | Purchase type |
| `PurchId` | nvarchar |  | Purchase ID |
| `PurchMarkup` | numeric |  | Purchase markup |
| `PurchPrice` | numeric |  | Purchase price |
| `PurchQty` | numeric |  | Purchase quantity |
| `PurchReceivedNow` | numeric |  | Purchase received now |
| `PurchReqId` | nvarchar |  | Purchase requirement ID |
| `PurchReqLineRefId` | uniqueidentifier |  | Purchase requirement line reference ID |
| `PurchStatus` | int |  | Purchase status (0 none, 1 open order, 2 received, 3 invoiced, 4 canceled) |
| `PurchUnit` | nvarchar |  | Purchase unit |
| `QtyOrdered` | numeric |  | Quantity ordered |
| `RemainInventFinancial` | numeric |  | Remaining inventory financial |
| `RemainInventPhysical` | numeric |  | Physical remaining quantity (inventory unit) |
| `RemainPurchFinancial` | numeric |  | Remaining purchase financial |
| `RemainPurchPhysical` | numeric |  | Remaining purchase physical |
| `ReqAttention` | nvarchar |  | Requirement attention |
| `ReqPlanIdSched` | nvarchar |  | Requirement plan ID scheduled |
| `ReqPOId` | nvarchar |  | Requirement PO ID |
| `Requester` | bigint |  | Requester |
| `ReturnActionId` | nvarchar |  | Return action ID |
| `ReturnDispositionCodeId` | nvarchar |  | Return disposition code ID |
| `ReturnStatus` | int |  | Return status |
| `Scrap` | int |  | Scrap |
| `ShippingDateConfirmed` | datetime |  | Shipping date confirmed |
| `ShippingDateRequested` | datetime |  | Shipping date requested |
| `SkipUpdate` | int |  | Skip update |
| `SourceDocumentLine` | bigint |  | Source document line |
| `StatProcId` | nvarchar |  | Statistics process ID |
| `StatTriangularDeal` | int |  | Statistics triangular deal |
| `StockedProduct` | int |  | Stocked product |
| `Tax1099Amount` | numeric |  | Amount to report on the 1099 form (US) |
| `Tax1099Fields` | bigint |  | Box on the 1099 form (US) |
| `Tax1099RecId` | bigint |  | 1099 box definition record (US) |
| `Tax1099State` | nvarchar |  | 1099 state (US) |
| `Tax1099StateAmount` | numeric |  | 1099 state amount (US) |
| `TaxAutogenerated` | int |  | Tax generated automatically |
| `TransactionCode` | nvarchar |  | Transaction code |
| `Transport` | nvarchar |  | Transport |
| `UnderDeliveryPct` | numeric |  | Under delivery percent |
| `ValidFrom` | datetime |  | Valid from |
| `ValidTo` | datetime |  | Valid to |
| `VendAccount` | nvarchar |  | Vendor account |
| `VendGroup` | nvarchar |  | Vendor group |
| `IntrastatCommodity` | bigint |  | Intrastat commodity code record |
| `OrigCountryRegionId` | nvarchar |  | Original country/region ID |
| `OrigStateId` | nvarchar |  | Original state ID |
| `PurchaseOrderLineCreationMethod` | int |  | Purchase order line creation method |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `AssetBookId` | [`AssetBookTable`](08-duran-varlik.md#assetbooktable) | matches BookId |
| `AssetGroup` | [`AssetGroup`](08-duran-varlik.md#assetgroup) | matches GroupId |
| `AssetId` | [`AssetTable`](08-duran-varlik.md#assettable) | matches AssetId |
| `BarCodeType` | [`BarcodeSetup`](13-urun.md#barcodesetup) | matches barcodeSetupId |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | matches RecId |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemBOMId` | [`BOMTable`](16-uretim.md#bomtable) | matches BOMId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `ItemRouteId` | [`RouteTable`](16-uretim.md#routetable) | matches RouteId |
| `LedgerDimension` | [`DimensionAttributeValueCombination`](02-boyut.md#dimensionattributevaluecombination) | matches RecId |
| `ProjCategoryId` | [`ProjCategory`](18-proje.md#projcategory) | matches CategoryId |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | matches ProjId |
| `ProjLinePropertyId` | [`ProjLineProperty`](18-proje.md#projlineproperty) | matches LinePropertyId |
| `ProjTaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `ProjTaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |
| `ReturnDispositionCodeId` | [`ReturnDispositionCode`](09-satis.md#returndispositioncode) | matches DispositionCodeId |
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | matches RecId |
| `VendAccount` | [`VendTable`](05-satici.md#vendtable) | matches AccountNum |
| `VendGroup` | [`VendGroup`](05-satici.md#vendgroup) | matches VendGroup |

## PurchReqTable

Purchase requisition header

> Shared by all companies; there is no `DataAreaId` column.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BusinessJustification` | bigint |  | Business justification |
| `CompanyInfoDefault` | bigint |  | Default buying legal entity |
| `HoldExplanation` | nvarchar |  | Hold explanation |
| `IsModified` | int |  | Is modified? |
| `IsWorkflowToBeResubmitted` | int |  | Is workflow to be resubmitted? |
| `OnHold` | int |  | Is it on hold? |
| `Originator` | bigint |  | Originator |
| `ProjId` | nvarchar |  | Project ID |
| `ProjIdDataArea` | nvarchar |  | Project ID data area |
| `PurchReqId` | nvarchar |  | Purchase requirement ID |
| `PurchReqName` | nvarchar |  | Purchase requisition name |
| `PurchReqType` | int |  | Purchase requisition type |
| `RequiredDate` | datetime |  | Required date |
| `RequisitionPurpose` | int |  | Requisition purpose |
| `RequisitionStatus` | int |  | Requisition status |
| `SourceDocumentHeader` | bigint |  | Source document header |
| `SubmittedBy` | nvarchar |  | Submitted by |
| `SubmittedDateTime` | datetime |  | Submitted date and time |
| `TransDate` | datetime |  | Transaction date |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | matches ProjId |
| `SourceDocumentHeader` | [`SourceDocumentHeader`](01-genel-muhasebe.md#sourcedocumentheader) | matches RecId |

## PurchReqLine

Purchase requisition lines

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `AssetRuleQualifierOptionLocal`, `AssetRuleQualifierOptionName`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountingDistributionTemplate` | bigint |  | Accounting distribution template |
| `ActivityNumber` | nvarchar |  | Activity number |
| `ActivityNumberDataArea` | nvarchar |  | Company of the activity |
| `AddressRefRecId` | bigint |  | Address record reference |
| `AddressRefTableId` | int |  | Address reference table ID |
| `AssetGroup` | nvarchar |  | Asset group |
| `AssetGroupDataArea` | nvarchar |  | Company of the asset group |
| `AssetRuleQualifierOption` | bigint |  | Asset rule qualifier option |
| `Attention` | nvarchar |  | Attention |
| `BusinessJustification` | bigint |  | Business justification |
| `BuyingLegalEntity` | bigint |  | Buying legal entity |
| `CurrencyCode` | nvarchar |  | Currency code |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DeliveryName` | nvarchar |  | Delivery name |
| `DeliveryPostalAddress` | bigint |  | Delivery postal address |
| `ExternalItemId` | nvarchar |  | External item ID |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `InventDimIdDataArea` | nvarchar |  | Inventory dim data area ID |
| `InventLocationId` | nvarchar |  | Warehouse ID |
| `InventLocationIdDataArea` | nvarchar |  | Company of the warehouse |
| `IsModified` | int |  | Is modified? |
| `IsPreEncumbranceRequired` | int |  | Pre-encumbrance required |
| `IsPrepayment` | int |  | Prepayment |
| `IsPurchaseOrderGenerationManual` | int |  | Create the purchase order manually |
| `IsSaved` | int |  | Saved |
| `ItemId` | nvarchar |  | Item number |
| `ItemIdDataArea` | nvarchar |  | Company of the item |
| `ItemIdNonCatalog` | nvarchar |  | Non-catalog item ID |
| `LineAmount` | numeric |  | Line amount |
| `LineComplete` | int |  | Line complete |
| `LineDisc` | numeric |  | Line discount |
| `LineNum` | numeric |  | Line number |
| `LinePercent` | numeric |  | Line percent |
| `LineRefId` | uniqueidentifier |  | Line reference ID |
| `LineType` | int |  | Line type |
| `Name` | nvarchar |  | Name |
| `PrePaymentDetails` | nvarchar |  | Prepayment details |
| `PriceDiscountTransfer` | int |  | Transfer price and discount to the order |
| `PriceUnit` | numeric |  | Price unit |
| `ProcurementCategory` | bigint |  | Procurement category |
| `ProjCategoryId` | nvarchar |  | Project category ID |
| `ProjCategoryIdDataArea` | nvarchar |  | Company of the project category |
| `ProjId` | nvarchar |  | Project ID |
| `ProjIdDataArea` | nvarchar |  | Project ID data area |
| `ProjLinePropertyId` | nvarchar |  | Project line property ID |
| `ProjLinePropertyIdDataArea` | nvarchar |  | Company of the project line property |
| `ProjSalesCurrencyId` | nvarchar |  | Project sales currency ID |
| `ProjSalesPrice` | numeric |  | Project sales price |
| `ProjSalesUnitOfMeasure` | bigint |  | Project sales unit ID |
| `ProjTaxGroupId` | nvarchar |  | Project tax group ID |
| `ProjTaxGroupIdDataArea` | nvarchar |  | Company of the project tax group |
| `ProjTaxItemGroupId` | nvarchar |  | Project tax item group ID |
| `ProjTaxItemGroupIdDataArea` | nvarchar |  | Company of the project item tax group |
| `ProjTransId` | nvarchar |  | Project transaction ID |
| `ProjTransIdDataArea` | nvarchar |  | Company of the project transaction |
| `PurchAgreement` | bigint |  | Purchase agreement |
| `PurchId` | nvarchar |  | Purchase ID |
| `PurchIdDataArea` | nvarchar |  | Company of the purchase order |
| `PurchLineCreated` | int |  | Purchase line created |
| `PurchMarkup` | numeric |  | Purchase markup |
| `PurchPrice` | numeric |  | Purchase price |
| `PurchQty` | numeric |  | Purchase quantity |
| `PurchReqConsolidationStatus` | int |  | Requisition consolidation status |
| `PurchReqTable` | bigint |  | Purchase requisition header |
| `PurchRFQCaseId` | nvarchar |  | Request for quotation case |
| `PurchRFQCaseIdDataArea` | nvarchar |  | Company of the request for quotation case |
| `PurchUnitOfMeasure` | bigint |  | Purchase unit |
| `ReasonRefRecId` | bigint |  | Reason record reference |
| `ReceivingOperatingUnit` | bigint |  | Receiving operating unit |
| `RequiredDate` | datetime |  | Required date |
| `Requisitioner` | bigint |  | Requester |
| `RequisitionPurpose` | int |  | Requisition purpose |
| `RequisitionStatus` | int |  | Requisition status |
| `RFQRequirement` | int |  | Request for quotation required |
| `SequenceNumber` | int |  | Sequence number |
| `SourceDocumentLine` | bigint |  | Source document line |
| `TaxGroup` | nvarchar |  | Tax group |
| `TaxGroupDataArea` | nvarchar |  | Company of the tax group |
| `TaxItemGroup` | nvarchar |  | Tax item group |
| `TaxItemGroupDataArea` | nvarchar |  | Company of the item tax group |
| `TransDate` | datetime |  | Transaction date |
| `URL` | nvarchar |  | URL |
| `VendAccount` | nvarchar |  | Vendor account |
| `VendAccountDataArea` | nvarchar |  | Company of the vendor |
| `VendQuoteNumber` | nvarchar |  | Vendor quote number |
| `IsPriceDiscCalculated` | int |  | Price and discount calculated |
| `PurchSupplierAuxId` | nvarchar |  | Supplier auxiliary part ID |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AssetGroup` | [`AssetGroup`](08-duran-varlik.md#assetgroup) | matches GroupId |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | matches RecId |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `InventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | matches InventLocationId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `ProjCategoryId` | [`ProjCategory`](18-proje.md#projcategory) | matches CategoryId |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | matches ProjId |
| `ProjLinePropertyId` | [`ProjLineProperty`](18-proje.md#projlineproperty) | matches LinePropertyId |
| `ProjTaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `ProjTaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |
| `PurchId` | [`PurchTable`](#purchtable) | matches PurchId |
| `PurchReqTable` | [`PurchReqTable`](#purchreqtable) | matches RecId |
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | matches RecId |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |
| `VendAccount` | [`VendTable`](05-satici.md#vendtable) | matches AccountNum |

## PurchReqBusinessJustificationCodes

Business justification codes

> Shared by all companies; there is no `DataAreaId` column.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `Reason` | nvarchar |  | Reason |
| `RecId` | bigint |  | Record ID (primary key) |

## PurchRFQCaseTable

Request for quotation case header

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `AllowAlternates`, `AllowBidByInvitationOnly`, `isAmended`, `IsSealed`, `RFQCloseVisibilityType`, `RFQReplyHeaderCurrencyCode`, `RFQReplyHeaderDeliveryDate`, `RFQReplyHeaderDlvTerm`, `RFQReplyHeaderDocumentation`, `RFQReplyHeaderEndDiscPct`, `RFQReplyHeaderMarkup`, `RFQReplyHeaderPayment`, `RFQReplyHeaderValidFromDate`, `RFQReplyHeaderValidToDate`, `RFQReplyHeaderVendRef`, `RFQReplyLineDeliveryDate`, `RFQReplyLineDocumentation`, `RFQReplyLineExternalItemFreeTxt`, `RFQReplyLineExternalItemId`, `RFQReplyLineLeadTime`, `RFQReplyLineLineDisc`, `RFQReplyLineMarkup`, `RFQReplyLineMultiLnDisc`, `RFQReplyLineMultiLnPercent`, `RFQReplyLinePercent`, `RFQReplyLinePriceUnit`, `RFQReplyLineQuantity`, `RFQReplyLineUnit`, `RFQReplyLineValidFromDate`, `RFQReplyLineValidToDate`, `RFQReplyLineWorkingdays`, `RFQVendNum`, `ShowRFQReplyLineLineDiscEP`, `ShowRFQReplyLineMarkupEP`, `ShowRFQReplyLineMultiLnDiscEP`, `ShowRFQReplyLineMultiLnPercentEP`, `ShowRFQReplyLinePercentEP`, `ShowRFQReplyLinePriceUnitEP`, `SitesEmailId`, `SitesSvcPage`, `UnsealedDateTime`, `CancellationReason`, `CanceledDateTime`, `CanceledPurchReqId`, `CancelledDateTime`, `CancelledPurchReqId`, `IsVendorQuestionEnabled`, `VendorQuestionCutoffDateTime`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountingDistributionTemplate` | bigint |  | Accounting distribution template |
| `AddressRefRecId` | bigint |  | Address record reference |
| `AddressRefTableId` | int |  | Address reference table ID |
| `BidType` | int |  | Bid type |
| `CurrencyCode` | nvarchar |  | Currency code |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DeliveryDate` | datetime |  | Delivery date |
| `DeliveryName` | nvarchar |  | Delivery name |
| `DeliveryPostalAddress` | bigint |  | Delivery postal address |
| `DlvMode` | nvarchar |  | Mode of delivery |
| `DlvTerm` | nvarchar |  | Delivery terms |
| `ExpiryDateTime` | datetime |  | Expiry date time |
| `InclTax` | int |  | Incl tax |
| `InventLocationId` | nvarchar |  | Warehouse ID |
| `InventSiteId` | nvarchar |  | Site ID |
| `ItemBuyerGroup` | nvarchar |  | Item buyer group |
| `LanguageId` | nvarchar |  | Language ID |
| `Name` | nvarchar |  | Name |
| `NumberSequenceGroup` | nvarchar |  | Number sequence group |
| `Payment` | nvarchar |  | Terms of payment |
| `PaymMode` | nvarchar |  | Payment mode |
| `ProjId` | nvarchar |  | Project ID |
| `Requester` | bigint |  | Requester |
| `RequestingDepartment` | nvarchar |  | Requesting department |
| `ResponsibleWorkerId` | bigint |  | Responsible worker ID |
| `RFQCaseId` | nvarchar |  | Request for quotation case ID |
| `RFQType` | int |  | Request for quotation type |
| `SolicitationType` | bigint |  | Solicitation type |
| `StatusHigh` | int |  | Status high |
| `StatusLow` | int |  | Status low |
| `ValidityDateEnd` | datetime |  | Validity date end |
| `ValidityDateStart` | datetime |  | Validity date start |
| `AgreementClassification` | bigint |  | Agreement classification |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | matches RecId |
| `DlvMode` | [`DlvMode`](09-satis.md#dlvmode) | matches Code |
| `DlvTerm` | [`DlvTerm`](09-satis.md#dlvterm) | matches Code |
| `InventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | matches InventLocationId |
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | matches SiteId |
| `Payment` | [`PaymTerm`](05-satici.md#paymterm) | matches PaymTermId |
| `PaymMode` | [`VendPaymModeTable`](05-satici.md#vendpaymmodetable) | matches PaymMode |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | matches ProjId |
| `AgreementClassification` | [`AgreementClassification`](10-fiyat.md#agreementclassification) | matches RecId |

## PurchRFQCaseLine

Request for quotation case lines

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `LineItemType`, `PdsCWRemainPurchPhysical`, `reqLineRefId`, `ToBeDeleted`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountingDistributionTemplate` | bigint |  | Accounting distribution template |
| `ActivityNumber` | nvarchar |  | Activity number |
| `AddressRefRecId` | bigint |  | Address record reference |
| `AddressRefTableId` | int |  | Address reference table ID |
| `AssetBookId` | nvarchar |  | Asset book ID |
| `AssetId` | nvarchar |  | Asset ID |
| `AssetTransTypePurch` | int |  | Asset transaction type purchase |
| `CategoryId` | bigint |  | Category ID |
| `ConfirmedDlv` | datetime |  | Confirmed delivery |
| `CurrencyCode` | nvarchar |  | Currency code |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DeliveryDate` | datetime |  | Delivery date |
| `DeliveryName` | nvarchar |  | Delivery name |
| `DeliveryPostalAddress` | bigint |  | Delivery postal address |
| `ExpiryDateTime` | datetime |  | Expiry date time |
| `ExternalItemId` | nvarchar |  | External item ID |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `InventRefId` | nvarchar |  | Inventory reference ID |
| `InventRefTransId` | nvarchar |  | Reference lot ID |
| `InventTransId` | nvarchar |  | Lot ID (link to inventory transactions) |
| `ItemId` | nvarchar |  | Item number |
| `ItemName` | nvarchar |  | Item name |
| `ItemRefType` | int |  | Item reference type |
| `LineAmount` | numeric |  | Line amount |
| `LineDisc` | numeric |  | Line discount |
| `LineNum` | numeric |  | Line number |
| `LineNumber` | bigint |  | Line number |
| `LinePercent` | numeric |  | Line percent |
| `MultiLnDisc` | numeric |  | Multi line discount |
| `MultiLnPercent` | numeric |  | Multi line percent |
| `Name` | nvarchar |  | Name |
| `PdsCWQty` | numeric |  | Catch weight quantity |
| `PdsCWRemainInventPhysical` | numeric |  | Catch weight remaining inventory physical |
| `PriceUnit` | numeric |  | Price unit |
| `ProjCategoryId` | nvarchar |  | Project category ID |
| `ProjId` | nvarchar |  | Project ID |
| `ProjLinePropertyId` | nvarchar |  | Project line property ID |
| `ProjSalesCurrencyId` | nvarchar |  | Project sales currency ID |
| `ProjSalesPrice` | numeric |  | Project sales price |
| `ProjSalesUnitId` | nvarchar |  | Project sales unit ID |
| `ProjTaxGroupId` | nvarchar |  | Project tax group ID |
| `ProjTaxItemGroupId` | nvarchar |  | Project tax item group ID |
| `ProjTransId` | nvarchar |  | Project transaction ID |
| `PurchMarkup` | numeric |  | Purchase markup |
| `PurchPrice` | numeric |  | Purchase price |
| `PurchQty` | numeric |  | Purchase quantity |
| `PurchUnit` | nvarchar |  | Purchase unit |
| `QtyOrdered` | numeric |  | Quantity ordered |
| `RemainInventPhysical` | numeric |  | Physical remaining quantity (inventory unit) |
| `RemainPurchPhysical` | numeric |  | Remaining purchase physical |
| `ReqPlanIdSched` | nvarchar |  | Requirement plan ID scheduled |
| `ReqPOId` | nvarchar |  | Requirement PO ID |
| `RFQCaseId` | nvarchar |  | Request for quotation case ID |
| `RFQType` | int |  | Request for quotation type |
| `StatusHigh` | int |  | Status high |
| `StatusLow` | int |  | Status low |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AssetBookId` | [`AssetBookTable`](08-duran-varlik.md#assetbooktable) | matches BookId |
| `AssetId` | [`AssetTable`](08-duran-varlik.md#assettable) | matches AssetId |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | matches RecId |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `ProjCategoryId` | [`ProjCategory`](18-proje.md#projcategory) | matches CategoryId |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | matches ProjId |
| `ProjLinePropertyId` | [`ProjLineProperty`](18-proje.md#projlineproperty) | matches LinePropertyId |
| `ProjTaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `ProjTaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |

## PurchRFQTable

Request for quotation sent to a vendor

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `VendPriceGroupId`, `SitesPageURL`, `ReplySubmittedBy`, `IsBidInProgress`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccountingDistributionTemplate` | bigint |  | Accounting distribution template |
| `AddressRefRecId` | bigint |  | Address record reference |
| `AddressRefTableId` | int |  | Address reference table ID |
| `AgreementId` | nvarchar |  | Agreement ID |
| `BidType` | int |  | Bid type |
| `CashDisc` | nvarchar |  | Cash discount |
| `ContactPerson` | nvarchar |  | Contact person |
| `CurrencyCode` | nvarchar |  | Currency code |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DeliveryDate` | datetime |  | Delivery date |
| `DeliveryName` | nvarchar |  | Delivery name |
| `DeliveryPostalAddress` | bigint |  | Delivery postal address |
| `DiscPercent` | numeric |  | Discount percent |
| `DlvMode` | nvarchar |  | Mode of delivery |
| `DlvTerm` | nvarchar |  | Delivery terms |
| `Email` | nvarchar |  | Email |
| `EndDisc` | nvarchar |  | End discount |
| `EnterpriseNumber` | nvarchar |  | Enterprise number |
| `ExpiryDateTime` | datetime |  | Expiry date time |
| `InclTax` | int |  | Incl tax |
| `InventLocationId` | nvarchar |  | Warehouse ID |
| `InventSiteId` | nvarchar |  | Site ID |
| `ItemBuyerGroup` | nvarchar |  | Item buyer group |
| `LanguageId` | nvarchar |  | Language ID |
| `LineDisc` | nvarchar |  | Line discount |
| `MarkupGroup` | nvarchar |  | Markup group |
| `MultiLineDisc` | nvarchar |  | Multi line discount |
| `Name` | nvarchar |  | Name |
| `NumberSequenceGroup` | nvarchar |  | Number sequence group |
| `Payment` | nvarchar |  | Terms of payment |
| `PaymentSched` | nvarchar |  | Payment scheduled |
| `PaymMode` | nvarchar |  | Payment mode |
| `PaymSpec` | nvarchar |  | Payment spec |
| `Phone` | nvarchar |  | Phone |
| `PriceGroup` | nvarchar |  | Price group |
| `ProjId` | nvarchar |  | Project ID |
| `PurchId` | nvarchar |  | Purchase ID |
| `ReasonId` | nvarchar |  | Reason ID |
| `ReasonRef` | bigint |  | Reason reference |
| `Requester` | bigint |  | Requester |
| `ResponsibleWorkerId` | bigint |  | Responsible worker ID |
| `RFQCaseId` | nvarchar |  | Request for quotation case ID |
| `RFQId` | nvarchar |  | Request for quotation ID |
| `RFQName` | nvarchar |  | Request for quotation name |
| `RFQType` | int |  | Request for quotation type |
| `SolicitationType` | bigint |  | Solicitation type |
| `StatusHigh` | int |  | Status high |
| `StatusLow` | int |  | Status low |
| `TaxGroup` | nvarchar |  | Tax group |
| `ValidityDateEnd` | datetime |  | Validity date end |
| `ValidityDateStart` | datetime |  | Validity date start |
| `VATNum` | nvarchar |  | VAT number |
| `VendAccount` | nvarchar |  | Vendor account |
| `VendReplyDate` | datetime |  | Vendor reply date |
| `RequestingDepartment` | nvarchar |  | Requesting department |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CashDisc` | [`CashDisc`](05-satici.md#cashdisc) | matches CashDiscCode |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | matches RecId |
| `DlvMode` | [`DlvMode`](09-satis.md#dlvmode) | matches Code |
| `DlvTerm` | [`DlvTerm`](09-satis.md#dlvterm) | matches Code |
| `InventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | matches InventLocationId |
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | matches SiteId |
| `MarkupGroup` | [`MarkupGroup`](05-satici.md#markupgroup) | matches GroupId |
| `Payment` | [`PaymTerm`](05-satici.md#paymterm) | matches PaymTermId |
| `PaymentSched` | [`PaymSched`](05-satici.md#paymsched) | matches Name |
| `PaymMode` | [`VendPaymModeTable`](05-satici.md#vendpaymmodetable) | matches PaymMode |
| `PriceGroup` | [`PriceDiscGroup`](10-fiyat.md#pricediscgroup) | matches GroupId |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | matches ProjId |
| `PurchId` | [`PurchTable`](#purchtable) | matches PurchId |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `VendAccount` | [`VendTable`](05-satici.md#vendtable) | matches AccountNum |

## PurchRFQLine

Lines of a request sent to a vendor

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `RFQCaseLineLineNumber`, `RFQCaseLineRefRecId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ProjSalesCurrencyId` | nvarchar |  | Project sales currency ID |
| `AccountingDistributionTemplate` | bigint |  | Accounting distribution template |
| `ActivityNumber` | nvarchar |  | Activity number |
| `AddressRefRecId` | bigint |  | Address record reference |
| `AddressRefTableId` | int |  | Address reference table ID |
| `AgreementId` | nvarchar |  | Agreement ID |
| `AssetBookId` | nvarchar |  | Asset book ID |
| `AssetId` | nvarchar |  | Asset ID |
| `AssetTransTypePurch` | int |  | Asset transaction type purchase |
| `CategoryId` | bigint |  | Category ID |
| `ConfirmedDlv` | datetime |  | Confirmed delivery |
| `CurrencyCode` | nvarchar |  | Currency code |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DeliveryDate` | datetime |  | Delivery date |
| `DeliveryName` | nvarchar |  | Delivery name |
| `DeliveryPostalAddress` | bigint |  | Delivery postal address |
| `ExpiryDateTime` | datetime |  | Expiry date time |
| `ExternalItemId` | nvarchar |  | External item ID |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `InventRefId` | nvarchar |  | Inventory reference ID |
| `InventRefTransId` | nvarchar |  | Reference lot ID |
| `InventRefType` | int |  | Inventory reference type |
| `InventTransId` | nvarchar |  | Lot ID (link to inventory transactions) |
| `IsAlternate` | int |  | Is alternate? |
| `ItemId` | nvarchar |  | Item number |
| `ItemName` | nvarchar |  | Item name |
| `LineAmount` | numeric |  | Line amount |
| `LineDisc` | numeric |  | Line discount |
| `LineNum` | numeric |  | Line number |
| `LinePercent` | numeric |  | Line percent |
| `LineType` | int |  | Line type |
| `MultiLnDisc` | numeric |  | Multi line discount |
| `MultiLnPercent` | numeric |  | Multi line percent |
| `Name` | nvarchar |  | Name |
| `PdsCWQty` | numeric |  | Catch weight quantity |
| `PriceUnit` | numeric |  | Price unit |
| `ProjCategoryId` | nvarchar |  | Project category ID |
| `ProjId` | nvarchar |  | Project ID |
| `ProjLinePropertyId` | nvarchar |  | Project line property ID |
| `ProjSalesPrice` | numeric |  | Project sales price |
| `ProjSalesUnitId` | nvarchar |  | Project sales unit ID |
| `ProjTaxGroupId` | nvarchar |  | Project tax group ID |
| `ProjTaxItemGroupId` | nvarchar |  | Project tax item group ID |
| `ProjTransId` | nvarchar |  | Project transaction ID |
| `PurchId` | nvarchar |  | Purchase ID |
| `PurchMarkup` | numeric |  | Purchase markup |
| `PurchPrice` | numeric |  | Purchase price |
| `PurchQty` | numeric |  | Purchase quantity |
| `PurchUnit` | nvarchar |  | Purchase unit |
| `QtyOrdered` | numeric |  | Quantity ordered |
| `ReasonId` | nvarchar |  | Reason ID |
| `ReasonRef` | bigint |  | Reason reference |
| `ReqPlanIdSched` | nvarchar |  | Requirement plan ID scheduled |
| `ReqPOId` | nvarchar |  | Requirement PO ID |
| `RFQId` | nvarchar |  | Request for quotation ID |
| `RFQType` | int |  | Request for quotation type |
| `Status` | int |  | Status |
| `TaxGroup` | nvarchar |  | Tax group |
| `TaxItemGroup` | nvarchar |  | Tax item group |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AssetBookId` | [`AssetBookTable`](08-duran-varlik.md#assetbooktable) | matches BookId |
| `AssetId` | [`AssetTable`](08-duran-varlik.md#assettable) | matches AssetId |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | matches RecId |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `ProjCategoryId` | [`ProjCategory`](18-proje.md#projcategory) | matches CategoryId |
| `ProjId` | [`ProjTable`](18-proje.md#projtable) | matches ProjId |
| `ProjLinePropertyId` | [`ProjLineProperty`](18-proje.md#projlineproperty) | matches LinePropertyId |
| `ProjTaxGroupId` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `ProjTaxItemGroupId` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |
| `PurchId` | [`PurchTable`](#purchtable) | matches PurchId |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |

## PurchRFQReplyTable

Vendor bid header

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `TotalScore`, `VendRef`, `ReplyProgressStatus`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CurrencyCode` | nvarchar |  | Currency code |
| `DeliveryDate` | datetime |  | Delivery date |
| `DiscPercent` | numeric |  | Discount percent |
| `DlvMode` | nvarchar |  | Mode of delivery |
| `DlvTerm` | nvarchar |  | Delivery terms |
| `DoSeal` | int |  | Do seal |
| `Payment` | nvarchar |  | Terms of payment |
| `Rank` | int |  | Rank |
| `RFQId` | nvarchar |  | Request for quotation ID |
| `RFQMark` | int |  | Request for quotation mark |
| `ValidFrom` | datetime |  | Valid from |
| `ValidityDateEnd` | datetime |  | Validity date end |
| `ValidityDateStart` | datetime |  | Validity date start |
| `ValidTo` | datetime |  | Valid to |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `DlvMode` | [`DlvMode`](09-satis.md#dlvmode) | matches Code |
| `DlvTerm` | [`DlvTerm`](09-satis.md#dlvterm) | matches Code |
| `Payment` | [`PaymTerm`](05-satici.md#paymterm) | matches PaymTermId |

## PurchRFQReplyLine

Vendor bid lines

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ReplyReceived`, `RFQLineRecId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CalendarDays` | int |  | Calendar days |
| `Comment` | nvarchar |  | Comment |
| `DeliveryDate` | datetime |  | Delivery date |
| `DoSeal` | int |  | Do seal |
| `ExternalItemId` | nvarchar |  | External item ID |
| `IsAlternate` | int |  | Is alternate? |
| `LeadTime` | int |  | Lead time |
| `LineAmount` | numeric |  | Line amount |
| `LineDisc` | numeric |  | Line discount |
| `LineNum` | numeric |  | Line number |
| `LinePercent` | numeric |  | Line percent |
| `MultiLnDisc` | numeric |  | Multi line discount |
| `MultiLnPercent` | numeric |  | Multi line percent |
| `Name` | nvarchar |  | Name |
| `PdsCWQty` | numeric |  | Catch weight quantity |
| `PriceUnit` | numeric |  | Price unit |
| `PurchMarkup` | numeric |  | Purchase markup |
| `PurchPrice` | numeric |  | Purchase price |
| `PurchQty` | numeric |  | Purchase quantity |
| `PurchUnit` | nvarchar |  | Purchase unit |
| `QtyOrdered` | numeric |  | Quantity ordered |
| `RFQId` | nvarchar |  | Request for quotation ID |
| `RFQMark` | int |  | Request for quotation mark |
| `ValidFrom` | datetime |  | Valid from |
| `ValidTo` | datetime |  | Valid to |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## VendPurchOrderJour

Purchase order confirmations

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `AmountPrepay`, `AmountPurchaseOrder`, `IsPrepay`, `PurchaseOrderId`, `PurchaseOrderVoucher`, `PurchOrderDate`, `PurchOrderDocNum`, `PurchTableHistory`, `PurchTableVersion`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Amount` | numeric |  | Amount |
| `ConfirmingPO` | bigint |  | Confirming PO |
| `CountryRegionId` | nvarchar |  | Country/region ID |
| `DeliveryName` | nvarchar |  | Delivery name |
| `DeliveryPostalAddress` | bigint |  | Delivery postal address |
| `EndDisc` | numeric |  | End discount |
| `ExchRate` | numeric |  | Exchange rate |
| `ExchRateSecondary` | numeric |  | Exchange rate secondary |
| `InterCompanyPosted` | int |  | Intercompany posted |
| `OrderAccount` | nvarchar |  | Order account (the party that ordered) |
| `ParmId` | nvarchar |  | Parm ID |
| `PurchId` | nvarchar |  | Purchase ID |
| `Qty` | numeric |  | Quantity |
| `RoundOff` | numeric |  | Round off |
| `SalesOrderbalance` | numeric |  | Sales orderbalance |
| `SumLineDisc` | numeric |  | Sum line discount |
| `SumMarkup` | numeric |  | Sum markup |
| `SumTax` | numeric |  | Sum tax |
| `Triangulation` | int |  | Triangulation |
| `Volume` | numeric |  | Volume |
| `Weight` | numeric |  | Weight |
| `TransportationDocument` | bigint |  | Transportation document |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CountryRegionId` | [`LogisticsAddressCountryRegion`](22-kurulus-adres.md#logisticsaddresscountryregion) | matches CountryRegionId |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | matches RecId |
| `PurchId` | [`PurchTable`](#purchtable) | matches PurchId |

## VendPackingSlipJour

Product receipt header

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OrderAccount` | nvarchar |  | Order account (the party that ordered) |
| `CountryRegionId` | nvarchar |  | Country/region ID |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DeliveryDate` | datetime |  | Delivery date |
| `DeliveryName` | nvarchar |  | Delivery name |
| `DeliveryPostalAddress` | bigint |  | Delivery postal address |
| `DeliveryType` | int |  | Delivery type |
| `DlvMode` | nvarchar |  | Mode of delivery |
| `DlvTerm` | nvarchar |  | Delivery terms |
| `DocumentDate` | datetime |  | Document date |
| `FreightSlipNum` | nvarchar |  | Freight slip number |
| `FreightSlipType` | int |  | Freight slip type |
| `InterCompanyCompanyId` | nvarchar |  | Intercompany company ID |
| `InterCompanyPosted` | int |  | Intercompany posted |
| `InterCompanySalesId` | nvarchar |  | Intercompany sales ID |
| `IntrastatDispatch` | nvarchar |  | Intrastat dispatch number |
| `InvoiceAccount` | nvarchar |  | Invoice account (the party being invoiced) |
| `ItemBuyerGroupId` | nvarchar |  | Item buyer group ID |
| `LanguageId` | nvarchar |  | Language ID |
| `NumberSequenceGroup` | nvarchar |  | Number sequence group |
| `PackingSlipId` | nvarchar |  | Packing slip ID |
| `PurchaseType` | int |  | Purchase type |
| `PurchId` | nvarchar |  | Purchase ID |
| `ReqAttention` | nvarchar |  | Requirement attention |
| `Requester` | bigint |  | Requester |
| `ReturnItemNum` | nvarchar |  | Return item number |
| `SourceDocumentHeader` | bigint |  | Source document header |
| `TransportationDocument` | bigint |  | Transportation document |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CountryRegionId` | [`LogisticsAddressCountryRegion`](22-kurulus-adres.md#logisticsaddresscountryregion) | matches CountryRegionId |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | matches RecId |
| `DlvMode` | [`DlvMode`](09-satis.md#dlvmode) | matches Code |
| `DlvTerm` | [`DlvTerm`](09-satis.md#dlvterm) | matches Code |
| `ItemBuyerGroupId` | [`InventBuyerGroup`](13-urun.md#inventbuyergroup) | matches Group |
| `PurchId` | [`PurchTable`](#purchtable) | matches PurchId |
| `SourceDocumentHeader` | [`SourceDocumentHeader`](01-genel-muhasebe.md#sourcedocumentheader) | matches RecId |

## VendPackingSlipTrans

Product receipt lines

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DestCountryRegionId` | nvarchar |  | Destination country/region ID |
| `AccountingDate` | datetime |  | Accounting date |
| `CostLedgerVoucher` | nvarchar |  | Cost ledger voucher |
| `DefaultDimension` | bigint |  | Default financial dimensions |
| `DeliveryDate` | datetime |  | Delivery date |
| `DestCounty` | nvarchar |  | Destination county |
| `DestState` | nvarchar |  | Destination state |
| `ExternalItemId` | nvarchar |  | External item ID |
| `FullyMatched` | int |  | Fully matched |
| `InterCompanyInventTransId` | nvarchar |  | Intercompany lot ID |
| `IntrastatDispatchId` | nvarchar |  | Intrastat dispatch number |
| `InventDate` | datetime |  | Inventory date |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `InventQty` | numeric |  | Inventory quantity |
| `InventRefId` | nvarchar |  | Inventory reference ID |
| `InventRefTransId` | nvarchar |  | Reference lot ID |
| `InventRefType` | int |  | Inventory reference type |
| `InventTransId` | nvarchar |  | Lot ID (link to inventory transactions) |
| `InvoiceTransRefRecId` | bigint |  | Invoice transaction record reference |
| `IntrastatCommodity` | bigint |  | Intrastat commodity code record |
| `ItemId` | nvarchar |  | Item number |
| `LineNum` | numeric |  | Line number |
| `Name` | nvarchar |  | Name |
| `NumberSequenceGroup` | nvarchar |  | Number sequence group |
| `Ordered` | numeric |  | Ordered |
| `OrigCountryRegionId` | nvarchar |  | Original country/region ID |
| `OrigPurchid` | nvarchar |  | Original purchase ID |
| `OrigStateId` | nvarchar |  | Original state ID |
| `PackingSlipId` | nvarchar |  | Packing slip ID |
| `PdsCWOrdered` | numeric |  | Catch weight ordered |
| `PdsCWQty` | numeric |  | Catch weight quantity |
| `PdsCWRemain` | numeric |  | Catch weight remaining |
| `Port` | nvarchar |  | Port |
| `PriceUnit` | numeric |  | Price unit |
| `ProcurementCategory` | bigint |  | Procurement category |
| `PurchaseLineExpectedDeliveryDate` | datetime |  | Expected delivery date of the purchase line |
| `PurchaseLineLineNumber` | bigint |  | Purchase line line number |
| `PurchUnit` | nvarchar |  | Purchase unit |
| `Qty` | numeric |  | Quantity |
| `ReasonTableRef` | bigint |  | Reason table reference |
| `Remain` | numeric |  | Remaining |
| `RemainInvent` | numeric |  | Remaining inventory |
| `ReturnActionId` | nvarchar |  | Return action ID |
| `SourceDocumentLine` | bigint |  | Source document line |
| `StatProcId` | nvarchar |  | Statistics process ID |
| `StockedProduct` | int |  | Stocked product |
| `TransactionCode` | nvarchar |  | Transaction code |
| `Transport` | nvarchar |  | Transport |
| `ValueMST` | numeric |  | Value (company currency) |
| `VendPackingSlipJour` | bigint |  | Vendor packing slip jour |
| `Weight` | numeric |  | Weight |
| `WorkerPurchaser` | bigint |  | Buyer |
| `ItemCodeId` | nvarchar |  | Item code ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DestCountryRegionId` | [`LogisticsAddressCountryRegion`](22-kurulus-adres.md#logisticsaddresscountryregion) | matches CountryRegionId |
| `DefaultDimension` | [`DimensionAttributeValueSet`](02-boyut.md#dimensionattributevalueset) | matches RecId |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `OrigCountryRegionId` | [`LogisticsAddressCountryRegion`](22-kurulus-adres.md#logisticsaddresscountryregion) | matches CountryRegionId |
| `ReasonTableRef` | [`ReasonTableRef`](01-genel-muhasebe.md#reasontableref) | matches RecId |
| `SourceDocumentLine` | [`SourceDocumentLine`](01-genel-muhasebe.md#sourcedocumentline) | matches RecId |
| `VendPackingSlipJour` | [`VendPackingSlipJour`](#vendpackingslipjour) | matches RecId |

## VendPackingSlipPurchLink

Link between product receipt and purchase order

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `deliveryDate` | datetime |  | Delivery date |
| `invoiceAccount` | nvarchar |  | Invoice account (the party being invoiced) |
| `orderAccount` | nvarchar |  | Order account (the party that ordered) |
| `origPurchId` | nvarchar |  | Original purchase ID |
| `packingSlipId` | nvarchar |  | Packing slip ID |
| `VendPackingSlipJour` | bigint |  | Vendor packing slip jour |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `VendPackingSlipJour` | [`VendPackingSlipJour`](#vendpackingslipjour) | matches RecId |

## VendReceiptsListJour

Receipts list header

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `VendAccount` | nvarchar |  | Vendor account |
| `DeliveryDate` | datetime |  | Delivery date |
| `DeliveryName` | nvarchar |  | Delivery name |
| `DeliveryPostalAddress` | bigint |  | Delivery postal address |
| `DlvMode` | nvarchar |  | Mode of delivery |
| `DlvTerm` | nvarchar |  | Delivery terms |
| `InterCompanyPosted` | int |  | Intercompany posted |
| `InvoiceAccount` | nvarchar |  | Invoice account (the party being invoiced) |
| `LanguageId` | nvarchar |  | Language ID |
| `ParmId` | nvarchar |  | Parm ID |
| `PurchId` | nvarchar |  | Purchase ID |
| `ReceiptsListDate` | datetime |  | Receipts list date |
| `ReceiptsListId` | nvarchar |  | Receipts list ID |
| `ReqAttention` | nvarchar |  | Requirement attention |
| `Requester` | bigint |  | Requester |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `VendAccount` | [`VendTable`](05-satici.md#vendtable) | matches AccountNum |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | matches RecId |
| `DlvMode` | [`DlvMode`](09-satis.md#dlvmode) | matches Code |
| `DlvTerm` | [`DlvTerm`](09-satis.md#dlvterm) | matches Code |
| `PurchId` | [`PurchTable`](#purchtable) | matches PurchId |

## VendReceiptsListTrans

Receipts list lines

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `PdsCWInventQty`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DeliveryDate` | datetime |  | Delivery date |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `InventQty` | numeric |  | Inventory quantity |
| `InventTransId` | nvarchar |  | Lot ID (link to inventory transactions) |
| `ItemId` | nvarchar |  | Item number |
| `LineNum` | numeric |  | Line number |
| `Name` | nvarchar |  | Name |
| `OrigPurchId` | nvarchar |  | Original purchase ID |
| `ProcurementCategory` | bigint |  | Procurement category |
| `PurchaseLineLineNumber` | bigint |  | Purchase line line number |
| `PurchId` | nvarchar |  | Purchase ID |
| `PurchQty` | numeric |  | Purchase quantity |
| `PurchUnit` | nvarchar |  | Purchase unit |
| `ReasonTableRef` | bigint |  | Reason table reference |
| `ReceiptsListDate` | datetime |  | Receipts list date |
| `ReceiptsListId` | nvarchar |  | Receipts list ID |
| `StockedProduct` | int |  | Stocked product |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `PurchId` | [`PurchTable`](#purchtable) | matches PurchId |
| `ReasonTableRef` | [`ReasonTableRef`](01-genel-muhasebe.md#reasontableref) | matches RecId |

## PurchParmTable

Header data of purchase posting

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OrderAccount` | nvarchar |  | Order account (the party that ordered) |
| `BankLCImportLine` | bigint |  | Bank LC import line |
| `BatchAdministration` | int |  | Batch administration |
| `CashDisc` | numeric |  | Cash discount |
| `CashDiscCode` | nvarchar |  | Cash discount code |
| `CashDiscDate` | datetime |  | Cash discount date |
| `CashDiscPercent` | numeric |  | Cash discount percent |
| `CountyOrigDest` | nvarchar |  | County original destination |
| `CurrencyCode` | nvarchar |  | Currency code |
| `DeliveryName` | nvarchar |  | Delivery name |
| `DeliveryPostalAddress` | bigint |  | Delivery postal address |
| `Description` | nvarchar |  | Description |
| `DocumentDate` | datetime |  | Document date |
| `DocumentNum` | nvarchar |  | Document number |
| `DocumentOrigin` | int |  | Document origin |
| `EndDateTime` | datetime |  | End date time |
| `EndDisc` | numeric |  | End discount |
| `EnterpriseNumber` | nvarchar |  | Enterprise number |
| `EUROTriangulation` | int |  | EURO triangulation |
| `ExchRate` | numeric |  | Exchange rate |
| `ExchRateSecondary` | numeric |  | Exchange rate secondary |
| `FixedDueDate` | datetime |  | Fixed due date |
| `FixedExchRate` | int |  | Fixed exchange rate |
| `Hold` | int |  | Hold |
| `IgnoreCalculatedSalesTax` | int |  | Ignore calculated sales tax |
| `InclTax` | int |  | Incl tax |
| `InvoiceAccount` | nvarchar |  | Invoice account (the party being invoiced) |
| `InvoiceReleaseDate` | datetime |  | Invoice release date |
| `InvoiceRoundOff` | numeric |  | Invoice round off |
| `LastMatchVariance` | int |  | Last match variance |
| `Log` | nvarchar |  | Log |
| `Num` | nvarchar |  | Number |
| `NumberSequenceGroup` | nvarchar |  | Number sequence group |
| `Ordering` | int |  | Ordering |
| `ParmId` | nvarchar |  | Parm ID |
| `ParmJobStatus` | int |  | Parm job status |
| `Payment` | nvarchar |  | Terms of payment |
| `PaymentSched` | nvarchar |  | Payment scheduled |
| `PaymId` | nvarchar |  | Payment ID |
| `PaymMode` | nvarchar |  | Payment mode |
| `PaymSpec` | nvarchar |  | Payment spec |
| `Port` | nvarchar |  | Port |
| `PostingProfile` | nvarchar |  | Posting profile |
| `PurchId` | nvarchar |  | Purchase ID |
| `PurchName` | nvarchar |  | Purchase name |
| `ReCalculate` | int |  | Re calculate |
| `ReleaseDateComment` | nvarchar |  | Release date comment |
| `RemittanceLocation` | bigint |  | Remittance location |
| `SettleVoucher` | int |  | Settle voucher |
| `StartDateTime` | datetime |  | Start date time |
| `StatProcId` | nvarchar |  | Statistics process ID |
| `Storno` | int |  | Storno |
| `TableRefId` | nvarchar |  | Table reference ID |
| `TaxGroup` | nvarchar |  | Tax group |
| `TaxRoundOff` | numeric |  | Tax round off |
| `TransactionCode` | nvarchar |  | Transaction code |
| `TransDate` | datetime |  | Transaction date |
| `Transport` | nvarchar |  | Transport |
| `VarianceApproved` | int |  | Variance approved |
| `VarianceApprovedDateTime` | datetime |  | Variance approved date time |
| `VarianceComment` | nvarchar |  | Variance comment |
| `VATNum` | nvarchar |  | VAT number |
| `VendBankAccountID` | nvarchar |  | Vendor bank account ID |
| `VendInvoiceGroup` | nvarchar |  | Vendor invoice group |
| `VendInvoiceSaveStatus` | int |  | Vendor invoice save status |
| `VendPackingSlipJour` | bigint |  | Vendor packing slip jour |
| `VendPaymentGroup` | nvarchar |  | Vendor payment group |
| `WorkflowState` | int |  | Workflow state |
| `ReportingCurrencyExchangeRate` | numeric |  | Reporting currency exchange rate |
| `LoadId` | nvarchar |  | Load ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CashDisc` | [`CashDisc`](05-satici.md#cashdisc) | matches CashDiscCode |
| `CashDiscCode` | [`CashDisc`](05-satici.md#cashdisc) | matches CashDiscCode |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | matches RecId |
| `Payment` | [`PaymTerm`](05-satici.md#paymterm) | matches PaymTermId |
| `PaymentSched` | [`PaymSched`](05-satici.md#paymsched) | matches Name |
| `PaymMode` | [`VendPaymModeTable`](05-satici.md#vendpaymmodetable) | matches PaymMode |
| `PostingProfile` | [`VendLedger`](05-satici.md#vendledger) | matches PostingProfile |
| `PurchId` | [`PurchTable`](#purchtable) | matches PurchId |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `VendPackingSlipJour` | [`VendPackingSlipJour`](#vendpackingslipjour) | matches RecId |
| `LoadId` | [`WHSLoadTable`](15-depo.md#whsloadtable) | matches LoadId |

## PurchParmLine

Line data of purchase posting

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `PdsCWPreviousReceiveNow`, `PdsCWRemainBeforeInvent`, `PreviousDeviationQty`, `PreviousReceiveNow`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OrderAccount` | nvarchar |  | Order account (the party that ordered) |
| `changedManually` | int |  | Changed manually |
| `closed` | int |  | Closed (date or flag) |
| `currencyCode` | nvarchar |  | Currency code |
| `DeliveryName` | nvarchar |  | Delivery name |
| `DeliveryPostalAddress` | bigint |  | Delivery postal address |
| `Description` | nvarchar |  | Description |
| `DocumentOrigin` | int |  | Document origin |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `InventNow` | numeric |  | Inventory now |
| `InventTransId` | nvarchar |  | Lot ID (link to inventory transactions) |
| `InvoiceAccount` | nvarchar |  | Invoice account (the party being invoiced) |
| `ItemId` | nvarchar |  | Item number |
| `LineAmount` | numeric |  | Line amount |
| `LineDisc` | numeric |  | Line discount |
| `LineNum` | numeric |  | Line number |
| `LinePercent` | numeric |  | Line percent |
| `MultiLnDisc` | numeric |  | Multi line discount |
| `MultiLnPercent` | numeric |  | Multi line percent |
| `Ordering` | int |  | Ordering |
| `OrigPurchId` | nvarchar |  | Original purchase ID |
| `ParmId` | nvarchar |  | Parm ID |
| `PdsCountryOfOrigin1` | nvarchar |  | Country of origin 1 |
| `PdsCountryOfOrigin2` | nvarchar |  | Country of origin 2 |
| `PdsCWReceiveNow` | numeric |  | Catch weight receive now |
| `PdsCWRemainAfterInvent` | numeric |  | Catch weight remaining after inventory |
| `PdsUseVendBatchDate` | int |  | Use vendor batch date |
| `PdsUseVendBatchExp` | int |  | Use vendor batch expense |
| `PdsVendBatchDate` | datetime |  | Vendor batch date |
| `PdsVendBatchId` | nvarchar |  | Vendor batch ID |
| `PdsVendExpiryDate` | datetime |  | Vendor expiry date |
| `PreviousInventNow` | numeric |  | Previous inventory now |
| `PriceUnit` | numeric |  | Price unit |
| `ProcurementCategory` | bigint |  | Procurement category |
| `PurchaseLineLineNumber` | bigint |  | Purchase line line number |
| `PurchLineRecId` | bigint |  | Purchase line record reference |
| `PurchMarkup` | numeric |  | Purchase markup |
| `PurchPrice` | numeric |  | Purchase price |
| `ReasonTableRef` | bigint |  | Reason table reference |
| `ReceiveNow` | numeric |  | Receive now |
| `RemainAfter` | numeric |  | Remaining after |
| `RemainAfterInvent` | numeric |  | Remaining after inventory |
| `RemainBefore` | numeric |  | Remaining before |
| `RemainBeforeInvent` | numeric |  | Remaining before inventory |
| `RemainBeforeInventPhysical` | numeric |  | Remaining before inventory physical |
| `TableRefId` | nvarchar |  | Table reference ID |
| `Tax1099Amount` | numeric |  | Amount to report on the 1099 form (US) |
| `Tax1099Fields` | bigint |  | Box on the 1099 form (US) |
| `Tax1099State` | nvarchar |  | 1099 state (US) |
| `Tax1099StateAmount` | numeric |  | 1099 state amount (US) |
| `TaxGroup` | nvarchar |  | Tax group |
| `TaxItemGroup` | nvarchar |  | Tax item group |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | matches RecId |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `ReasonTableRef` | [`ReasonTableRef`](01-genel-muhasebe.md#reasontableref) | matches RecId |
| `TaxGroup` | [`TaxGroupHeading`](07-vergi.md#taxgroupheading) | matches TaxGroup |
| `TaxItemGroup` | [`TaxItemGroupHeading`](07-vergi.md#taxitemgroupheading) | matches TaxItemGroup |

## PurchPool

Purchase order pools

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | nvarchar |  | Name |
| `PurchPoolId` | nvarchar |  | Purchase pool ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## PurchParameters

Procurement parameters

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `CheckPackingSlip`, `Include3wayMatch`, `IntercompanyAgreementAutoSearch`, `MCRAutoDropShip`, `MCRMarginAlertsThreshold`, `PrintAmountOnPurchaseOrder`, `PSABlankItemId`, `PurchaseCycle`, `ReturnActionDefault`, `ProductReceiptCharges`, `DisallowLineRenumbering`, `PurchRegisteredQuantitySelectionRule`, `EnableBillToAddress`, `ERModelMappingVendInvoice`, `DoSetReleasedPOToDraft`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AccesLevelInvoiced` | int |  | Acces level invoiced |
| `AutomaticTotalDiscount` | int |  | Automatic total discount |
| `ChangeRequestAllowOverride` | int |  | Change request allow override |
| `ChangeRequestEnabled` | int |  | Change request enabled |
| `Delivery2Invoice` | nvarchar |  | Delivery 2 invoice |
| `Disc` | int |  | Discount |
| `IsMatchingAgreementSearchEnabled` | int |  | Is matching agreement search enabled? |
| `Key` | int |  | Key |
| `MarkupHeading` | int |  | Markup heading |
| `MarkupLine` | int |  | Markup line |
| `MCREnableMarginAlert` | int |  | Enable margin alert |
| `MCREnablePriceDetails` | int |  | Enable price details |
| `OrderBatchTaskSize` | int |  | Order batch task size |
| `OverDelivery` | int |  | Over delivery |
| `PriceDateType` | int |  | Price date type |
| `PromptQty` | int |  | Prompt quantity |
| `PromptTransfer` | int |  | Prompt transfer |
| `PurchaseType` | int |  | Purchase type |
| `PurchPoolId` | nvarchar |  | Purchase pool ID |
| `SubDelivery` | int |  | Sub delivery |
| `SummaryErrorTolerance` | int |  | Summary error tolerance |
| `SummaryUpdateBy` | int |  | Summary update by |
| `DecimalPrecisionCheckQty` | int |  | Decimal precision check quantity |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PurchPoolId` | [`PurchPool`](#purchpool) | matches PurchPoolId |

## PurchAgreementHeader

Purchase agreement header

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `PurchNumberSequence`, `VendorDataAreaId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BuyingLegalEntity` | bigint |  | Buying legal entity |
| `VendAccount` | nvarchar |  | Vendor account |
| `PrimaryResponsibleWorker` | bigint |  | Primary responsible worker |
| `SecondaryResponsibleWorker` | bigint |  | Secondary responsible worker |
| `MatchingPolicy` | int |  | Matching policy |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `VendAccount` | [`VendTable`](05-satici.md#vendtable) | matches AccountNum |

## VendCategory

Procurement categories of a vendor

> Shared by all companies; there is no `DataAreaId` column.

> Fields without a description: `VendorDataArea`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Category` | bigint |  | Category |
| `VendorAccount` | nvarchar |  | Vendor account |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `VendorAccount` | [`VendTable`](05-satici.md#vendtable) | matches AccountNum |

## ConsignmentReplenishmentOrderHeader

Consignment replenishment order header

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `DefaultReceivingSiteId`, `DefaultReceivingWarehouseId`, `OrderVendorAccountNumber`, `ReplenishmentOrderStatus`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AddressRefTableId` | int |  | Address reference table ID |
| `AddressRefRecId` | bigint |  | Address record reference |
| `ContactPersonId` | nvarchar |  | Contact person ID |
| `DeliveryAddressName` | nvarchar |  | Delivery address name |
| `DeliveryPostalAddress` | bigint |  | Delivery postal address |
| `ReplenishmentOrderNumber` | nvarchar |  | Replenishment order number |
| `ConfirmedDeliveryDate` | datetime |  | Confirmed delivery date |
| `RequestedDeliveryDate` | datetime |  | Requested delivery date |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ContactPersonId` | [`ContactPerson`](11-crm.md#contactperson) | matches ContactPersonId |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | matches RecId |

## ConsignmentReplenishmentOrderLine

Consignment replenishment order lines

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ReplenishmentInventoryQuantity`, `ReplenishmentOrderLineStatus`, `ReplenishmentQuantity`, `ReplenishmentUnitId`, `RemainingInventoryPhysicalQuantity`, `RemainingReplenishmentPhysicalQuantity`, `ReceiveReplenishmentQuantityNow`, `ReceiveInventoryQuantityNow`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AddressRefTableId` | int |  | Address reference table ID |
| `AddressRefRecId` | bigint |  | Address record reference |
| `ConfirmedDeliveryDate` | datetime |  | Confirmed delivery date |
| `DeliveryAddressName` | nvarchar |  | Delivery address name |
| `DeliveryPostalAddress` | bigint |  | Delivery postal address |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `ItemId` | nvarchar |  | Item number |
| `InventTransId` | nvarchar |  | Lot ID (link to inventory transactions) |
| `LineNumber` | bigint |  | Line number |
| `ReplenishmentOrderNumber` | nvarchar |  | Replenishment order number |
| `RequestedDeliveryDate` | datetime |  | Requested delivery date |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | matches RecId |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |

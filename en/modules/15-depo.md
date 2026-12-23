# Warehouse Management

[← Home](../README.md) · [Türkçe](../../moduller/15-depo.md) · 47 tables

| Table | Description |
|---|---|
| [`WMSLocation`](#wmslocation) | Warehouse locations |
| [`WMSAisle`](#wmsaisle) | Aisles |
| [`WMSOrder`](#wmsorder) | Output orders |
| [`WMSOrderTrans`](#wmsordertrans) | Picking lines of an output order |
| [`WMSPickingRoute`](#wmspickingroute) | Picking routes |
| [`WMSShipment`](#wmsshipment) | Shipments of the older warehouse module |
| [`WMSJournalTable`](#wmsjournaltable) | Arrival journal header |
| [`WMSJournalTrans`](#wmsjournaltrans) | Arrival journal lines |
| [`WHSLoadTable`](#whsloadtable) | Load header |
| [`WHSLoadLine`](#whsloadline) | Load lines |
| [`WHSShipmentTable`](#whsshipmenttable) | Shipments |
| [`WHSWaveTable`](#whswavetable) | Waves |
| [`WHSWaveLine`](#whswaveline) | Wave lines |
| [`WHSWaveTemplateTable`](#whswavetemplatetable) | Wave templates |
| [`WHSWorkTable`](#whsworktable) | Warehouse work header |
| [`WHSWorkLine`](#whsworkline) | Warehouse work lines |
| [`WHSWorkClassTable`](#whsworkclasstable) | Work classes |
| [`WHSWorkUser`](#whsworkuser) | Mobile device users |
| [`WHSWorkTemplateTable`](#whsworktemplatetable) | Work templates |
| [`WHSWorkInventTrans`](#whsworkinventtrans) | Inventory transactions of warehouse work |
| [`WHSWorker`](#whsworker) | Warehouse workers |
| [`WHSLicensePlate`](#whslicenseplate) | License plates |
| [`WHSContainerTable`](#whscontainertable) | Containers |
| [`WHSContainerLine`](#whscontainerline) | Container lines |
| [`WHSContainerType`](#whscontainertype) | Container types |
| [`WHSLocationProfile`](#whslocationprofile) | Location profiles |
| [`WHSLocationType`](#whslocationtype) | Location types |
| [`WHSZone`](#whszone) | Zones |
| [`WHSZoneGroup`](#whszonegroup) | Zone groups |
| [`WHSLocDirTable`](#whslocdirtable) | Location directives |
| [`WHSLocDirLine`](#whslocdirline) | Location directive lines |
| [`WHSLocDirAction`](#whslocdiraction) | Location directive actions |
| [`WHSReplenishmentTemplate`](#whsreplenishmenttemplate) | Replenishment templates |
| [`WHSReservationHierarchy`](#whsreservationhierarchy) | Reservation hierarchies |
| [`WHSInventReserve`](#whsinventreserve) | Inventory reservations by hierarchy level |
| [`WHSInventTable`](#whsinventtable) | Warehouse management settings of an item |
| [`WHSUOMSeqGroupTable`](#whsuomseqgrouptable) | Unit sequence groups |
| [`WHSUOMSeqGroupLine`](#whsuomseqgroupline) | Unit sequence group lines |
| [`WHSRFMenuItemTable`](#whsrfmenuitemtable) | Mobile device menu items |
| [`WHSASNItem`](#whsasnitem) | Advance shipping notice (ASN) items |
| [`WHSParameters`](#whsparameters) | Warehouse management parameters |
| [`TMSCarrier`](#tmscarrier) | Shipping carriers |
| [`TMSCarrierService`](#tmscarrierservice) | Services of a carrier |
| [`TMSRouteTable`](#tmsroutetable) | Transportation routes |
| [`TMSRouteSegment`](#tmsroutesegment) | Route segments |
| [`TMSFreightBillDetail`](#tmsfreightbilldetail) | Freight bill details |
| [`TMSAppointment`](#tmsappointment) | Dock appointments |

## WMSLocation

Warehouse locations

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `MCRReservationPriority`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `absoluteHeight` | numeric |  | Absolute height |
| `aisleId` | nvarchar |  | Aisle ID |
| `checkText` | nvarchar |  | Check text of the location |
| `depth` | numeric |  | Depth |
| `height` | numeric |  | Height |
| `inputBlockingCauseId` | nvarchar |  | Input blocking cause |
| `inputLocation` | nvarchar |  | Input location |
| `inventLocationId` | nvarchar |  | Warehouse ID |
| `LastCountedUTCDateTime` | datetime |  | Last counted |
| `level` | int |  | Level |
| `locationType` | int |  | Location type (picking, bulk, dock) |
| `LocProfileId` | nvarchar |  | Location profile ID |
| `manualName` | int |  | Name entered manually |
| `manualSortCode` | int |  | Sort code entered manually |
| `maxVolume` | numeric |  | Max volume |
| `maxWeight` | numeric |  | Max weight |
| `outputBlockingCauseId` | nvarchar |  | Output blocking cause |
| `position` | int |  | Position |
| `rack` | int |  | Rack |
| `sortCode` | int |  | Sort code |
| `volume` | numeric |  | Volume |
| `width` | numeric |  | Width |
| `wMSLocationId` | nvarchar |  | Location ID |
| `ZoneId` | nvarchar |  | Zone ID |
| `AdditionalZone1` | nvarchar |  | Additional zone 1 |
| `AdditionalZone2` | nvarchar |  | Additional zone 2 |
| `AdditionalZone3` | nvarchar |  | Additional zone 3 |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `inventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | matches InventLocationId |

## WMSAisle

Aisles

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `aisleNo`, `sortDescending`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `aisleId` | nvarchar |  | Aisle ID |
| `inventLocationId` | nvarchar |  | Warehouse ID |
| `name` | nvarchar |  | Name |
| `sortCode` | int |  | Sort code |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `inventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | matches InventLocationId |

## WMSOrder

Output orders

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `PdsCWQtyNoShipment`, `PdsCWQtyRequested`, `qtyNoShipment`, `qtyRequested`, `shipmentGroupingRefId`, `shipmentGroupingTransType`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `customer` | nvarchar |  | Customer |
| `DeliveryPostalAddress` | bigint |  | Delivery postal address |
| `dlvDate` | datetime |  | Delivery date |
| `dlvMode` | nvarchar |  | Mode of delivery |
| `dlvTerm` | nvarchar |  | Delivery terms |
| `FreightSlipType` | int |  | Freight slip type |
| `freightZone` | nvarchar |  | Freight zone |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `inventTransId` | nvarchar |  | Lot ID (link to inventory transactions) |
| `inventTransRefId` | nvarchar |  | Inventory transaction reference ID |
| `inventTransType` | int |  | Inventory transaction type |
| `itemId` | nvarchar |  | Item number |
| `orderId` | nvarchar |  | Order ID |
| `PdsCWQty` | numeric |  | Catch weight quantity |
| `postTransfer` | int |  | Post transfer |
| `qty` | numeric |  | Quantity |
| `status` | int |  | Status |
| `toInventDimId` | nvarchar |  | To inventory dim ID |
| `type` | int |  | Type |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | matches RecId |
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `toInventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |

## WMSOrderTrans

Picking lines of an output order

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `expeditionTime`, `isReserved`, `itemSortCode`, `PdsCWZeroCWLine`, `preReserved`, `shipmentIdOriginal`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `customer` | nvarchar |  | Customer |
| `DeliveryPostalAddress` | bigint |  | Delivery postal address |
| `dlvDate` | datetime |  | Delivery date |
| `expectedExpeditionTime` | int |  | Expected expedition time |
| `expeditionStatus` | int |  | Expedition status |
| `inventDimFixed` | int |  | Inventory dim fixed |
| `inventDimId` | nvarchar |  | Inventory dimension ID |
| `inventTransId` | nvarchar |  | Lot ID (link to inventory transactions) |
| `inventTransRefId` | nvarchar |  | Inventory transaction reference ID |
| `inventTransType` | int |  | Inventory transaction type |
| `itemId` | nvarchar |  | Item number |
| `operatorWorker` | bigint |  | Operator worker |
| `orderId` | nvarchar |  | Order ID |
| `orderType` | int |  | Order type |
| `PdsCWQty` | numeric |  | Catch weight quantity |
| `postTransfer` | int |  | Post transfer |
| `qty` | numeric |  | Quantity |
| `routeId` | nvarchar |  | Route ID |
| `shipmentId` | nvarchar |  | Shipment ID |
| `sortCode` | int |  | Sort code |
| `toInventDimId` | nvarchar |  | To inventory dim ID |
| `volume` | numeric |  | Volume |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | matches RecId |
| `inventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `toInventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |

## WMSPickingRoute

Picking routes

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ActivationDateTime`, `autoDecreaseQty`, `MCRPickingWaveRef`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `customer` | nvarchar |  | Customer |
| `DeliveryName` | nvarchar |  | Delivery name |
| `DeliveryPostalAddress` | bigint |  | Delivery postal address |
| `DlvDate` | datetime |  | Delivery date |
| `DlvModeId` | nvarchar |  | Mode of delivery ID |
| `DlvTermId` | nvarchar |  | Delivery terms ID |
| `endDateTime` | datetime |  | End date time |
| `expectedExpeditionTime` | int |  | Expected expedition time |
| `expeditionStatus` | int |  | Expedition status |
| `InterCompanyPosted` | int |  | Intercompany posted |
| `inventLocationId` | nvarchar |  | Warehouse ID |
| `MCRPackingBoxName` | nvarchar |  | Packing box name |
| `operatorWorker` | bigint |  | Operator worker |
| `ParmId` | nvarchar |  | Parm ID |
| `pickingRouteID` | nvarchar |  | Picking route ID |
| `PrintMgmtSiteId` | nvarchar |  | Print mgmt site ID |
| `priority` | int |  | Priority |
| `shipmentId` | nvarchar |  | Shipment ID |
| `shipmentType` | int |  | Shipment type |
| `startDateTime` | datetime |  | Start date time |
| `transRefId` | nvarchar |  | Transaction reference ID |
| `transType` | int |  | Transaction type |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | matches RecId |
| `DlvModeId` | [`DlvMode`](09-satis.md#dlvmode) | matches Code |
| `DlvTermId` | [`DlvTerm`](09-satis.md#dlvterm) | matches Code |
| `inventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | matches InventLocationId |

## WMSShipment

Shipments of the older warehouse module

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `autoAddStop`, `isShipmentMultiSiteActivated`, `outputPort`, `packedQuery`, `packingType`, `pickExpeditionStatus`, `RequestedShipDate`, `requireAllReserved`, `shippingDateTime`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `inventLocationId` | nvarchar |  | Warehouse ID |
| `InventSiteId` | nvarchar |  | Site ID |
| `name` | nvarchar |  | Name |
| `shipmentId` | nvarchar |  | Shipment ID |
| `shipmentType` | int |  | Shipment type |
| `status` | int |  | Status |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `inventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | matches InventLocationId |
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | matches SiteId |

## WMSJournalTable

Arrival journal header

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `packingSlip`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `blockUserGroupId` | nvarchar |  | Block user group ID |
| `blockUserId` | nvarchar |  | Block user ID |
| `checkPickingLocation` | int |  | Check picking location |
| `createQuarantineOrder` | int |  | Create quarantine order |
| `deletePostedLines` | int |  | Delete posted lines |
| `description` | nvarchar |  | Description |
| `inventDimId` | nvarchar |  | Inventory dimension ID |
| `inventTransRefId` | nvarchar |  | Inventory transaction reference ID |
| `inventTransType` | int |  | Inventory transaction type |
| `journalId` | nvarchar |  | Journal ID |
| `journalIdOriginal` | nvarchar |  | Journal ID original |
| `journalNameId` | nvarchar |  | Journal name ID |
| `journalType` | int |  | Journal type |
| `numOfLines` | int |  | Number of lines |
| `posted` | int |  | Posted |
| `postedDateTime` | datetime |  | Posted date time |
| `postedUserId` | nvarchar |  | Posted user ID |
| `ReturnDispositionCodeId` | nvarchar |  | Return disposition code ID |
| `ReturnItemNum` | nvarchar |  | Return item number |
| `sessionId` | int |  | Session ID |
| `sessionLoginDateTime` | datetime |  | Session login date time |
| `systemBlocked` | int |  | System blocked |
| `vendAccount` | nvarchar |  | Vendor account |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `inventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ReturnDispositionCodeId` | [`ReturnDispositionCode`](09-satis.md#returndispositioncode) | matches DispositionCodeId |

## WMSJournalTrans

Arrival journal lines

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `isReturnOrder`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `checkPickingLocation` | int |  | Check picking location |
| `createQuarantineOrder` | int |  | Create quarantine order |
| `inventDimId` | nvarchar |  | Inventory dimension ID |
| `inventTransId` | nvarchar |  | Lot ID (link to inventory transactions) |
| `inventTransRefId` | nvarchar |  | Inventory transaction reference ID |
| `inventTransType` | int |  | Inventory transaction type |
| `itemId` | nvarchar |  | Item number |
| `journalId` | nvarchar |  | Journal ID |
| `lineNum` | numeric |  | Line number |
| `PdsCWQty` | numeric |  | Catch weight quantity |
| `qty` | numeric |  | Quantity |
| `ReturnDispositionCodeId` | nvarchar |  | Return disposition code ID |
| `ReturnItemNum` | nvarchar |  | Return item number |
| `transDate` | datetime |  | Transaction date |
| `vendAccount` | nvarchar |  | Vendor account |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `inventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ReturnDispositionCodeId` | [`ReturnDispositionCode`](09-satis.md#returndispositioncode) | matches DispositionCodeId |

## WHSLoadTable

Load header

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ActualGrossWeight`, `ActualNetWeight`, `ActualTareWeight`, `CarNumber`, `CustVendRef`, `CutOffUTCDateTime`, `ETA`, `ETD`, `FinalDestination`, `HouseBill`, `InspectionSeal`, `LastUpdateUTCDateTime`, `LateShipReasonCode`, `LoadArrivalUTCDateTime`, `LoadDepth`, `Loader`, `LoadFloorStack`, `LoadHeight`, `LoadPaysFreight`, `LoadReferenceNum`, `LoadTipVolume`, `LoadTipWeight`, `LoadUserDef1`, `LoadUserDef2`, `LoadUserDef3`, `LoadWidth`, `MaxFreightPieces`, `RequiredSailUTCDateTime`, `SealNum`, `SystemTareWeight`, `TransportationTemplateId`, `PackingSlipType`, `ActualVolume`, `LoadingStrategy`, `AllowLoadSplitShipConfirm`, `LoadBuildTemplateName`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CarrierCode` | nvarchar |  | Carrier code |
| `OriginHubCode` | nvarchar |  | Origin hub code |
| `AccountNum` | nvarchar |  | Account number (customer, vendor or account code) |
| `BillOfLadingId` | nvarchar |  | Bill of lading ID |
| `BookingNum` | nvarchar |  | Booking number |
| `BrokerCode` | nvarchar |  | Broker code |
| `CarrierGroupCode` | nvarchar |  | Carrier group code |
| `CarrierServiceCode` | nvarchar |  | Carrier service code |
| `DestinationHubCode` | nvarchar |  | Destination hub code |
| `DestinationName` | nvarchar |  | Destination name |
| `DestinationPostalAddress` | bigint |  | Destination postal address |
| `Invalid` | int |  | Invalid |
| `InventLocationId` | nvarchar |  | Warehouse ID |
| `InventSiteId` | nvarchar |  | Site ID |
| `LoadDirection` | int |  | Load direction |
| `LoadId` | nvarchar |  | Load ID |
| `LoadNetWeight` | numeric |  | Net load weight |
| `LoadSchedShipUTCDateTime` | datetime |  | Scheduled ship date and time (UTC) |
| `LoadShipConfirmUTCDateTime` | datetime |  | Ship confirm date and time (UTC) |
| `LoadStatus` | int |  | Load status |
| `LoadTemplateId` | nvarchar |  | Load template ID |
| `LoadWeight` | numeric |  | Load weight |
| `ModeCode` | nvarchar |  | Mode code |
| `OrderNum` | nvarchar |  | Order number |
| `OriginName` | nvarchar |  | Origin name |
| `OriginPostalAddress` | bigint |  | Origin postal address |
| `ProNum` | nvarchar |  | Pro number |
| `RouteCode` | nvarchar |  | Route code |
| `SailUTCDateTime` | datetime |  | Sail date time (UTC) |
| `TractorNumber` | nvarchar |  | Tractor number |
| `TrailerNumber` | nvarchar |  | Trailer number |
| `VesselName` | nvarchar |  | Vessel name |
| `VoyageNum` | nvarchar |  | Voyage number |
| `CredManInCreditControl` | int |  | Held in credit control |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CarrierCode` | [`TMSCarrier`](#tmscarrier) | matches CarrierCode |
| `InventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | matches InventLocationId |
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | matches SiteId |

## WHSLoadLine

Load lines

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `LoadClosedUTCDateTime`, `LoadInProcessUTCDateTime`, `LoadOpenUTCDateTime`, `LoadReadyToShipUTCDateTime`, `PackingQty`, `ParentInventTransType`, `ParentOrderNum`, `QtyLeftToStructure`, `ReleaseToWarehouseId`, `TransportRequest`, `PickedWeight`, `CrossDockEvaluatedQuantity`, `CrossDockQuantity`, `CrossDockReservedPhysical`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Invalid` | int |  | Invalid |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `InventQty` | numeric |  | Inventory quantity |
| `InventTransId` | nvarchar |  | Lot ID (link to inventory transactions) |
| `InventTransType` | int |  | Inventory transaction type |
| `ItemId` | nvarchar |  | Item number |
| `LoadDirection` | int |  | Load direction |
| `LoadId` | nvarchar |  | Load ID |
| `OrderNum` | nvarchar |  | Order number |
| `OverDeliveryPct` | numeric |  | Over delivery percent |
| `PickedQty` | numeric |  | Picked |
| `Qty` | numeric |  | Quantity |
| `ShipmentId` | nvarchar |  | Shipment ID |
| `UnderDeliveryPct` | numeric |  | Under delivery percent |
| `UOM` | nvarchar |  | UOM |
| `WorkCreatedQty` | numeric |  | Work created quantity |
| `ShipConsolidationPolicy` | bigint |  | Ship consolidation policy |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `LoadId` | [`WHSLoadTable`](#whsloadtable) | matches LoadId |
| `ShipmentId` | [`WHSShipmentTable`](#whsshipmenttable) | matches ShipmentId |

## WHSShipmentTable

Shipments

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `CountryRegionISOCode`, `CustomerReq`, `DropOffUTCDateTime`, `FreightTermCode`, `ShipmentArrivalUTCDateTime`, `StopNum`, `ManifestedWeight`, `ManifestedWeightUOM`, `WaveLabelsPrintedDateTime`, `WaveLabelsPrintedBy`, `WaveLabelsPrinted`, `HMIMMultimodalDGId`, `HMIMCarrOfMerchByRoadId`, `HMIMAirWaybillNum`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CarrierCode` | nvarchar |  | Carrier code |
| `AccountNum` | nvarchar |  | Account number (customer, vendor or account code) |
| `Address` | nvarchar |  | Address |
| `BillOfLadingId` | nvarchar |  | Bill of lading ID |
| `BrokerCode` | nvarchar |  | Broker code |
| `CarrierGroupCode` | nvarchar |  | Carrier group code |
| `CarrierServiceCode` | nvarchar |  | Carrier service code |
| `CustomerRef` | nvarchar |  | Customer reference |
| `DeliveryName` | nvarchar |  | Delivery name |
| `DeliveryPostalAddress` | bigint |  | Delivery postal address |
| `DlvTermId` | nvarchar |  | Delivery terms ID |
| `InventLocationId` | nvarchar |  | Warehouse ID |
| `InventSiteId` | nvarchar |  | Site ID |
| `LoadDirection` | int |  | Load direction |
| `LoadId` | nvarchar |  | Load ID |
| `ModeCode` | nvarchar |  | Mode code |
| `OrderNum` | nvarchar |  | Order number |
| `ProNum` | nvarchar |  | Pro number |
| `Reference` | nvarchar |  | Reference |
| `RouteCode` | nvarchar |  | Route code |
| `SCAC` | nvarchar |  | Standard carrier alpha code (US) |
| `ShipCarrierAccount` | nvarchar |  | Carrier account |
| `ShipConfirmUTCDateTime` | datetime |  | Shipment confirm date and time (UTC) |
| `ShipmentId` | nvarchar |  | Shipment ID |
| `ShipmentStatus` | int |  | Shipment status |
| `WaveId` | nvarchar |  | Wave ID |
| `WayBill` | nvarchar |  | Transportation document |
| `WorkTransType` | int |  | Work transaction type |
| `ShipConsolidationPolicy` | bigint |  | Ship consolidation policy |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CarrierCode` | [`TMSCarrier`](#tmscarrier) | matches CarrierCode |
| `DeliveryPostalAddress` | [`LogisticsPostalAddress`](22-kurulus-adres.md#logisticspostaladdress) | matches RecId |
| `DlvTermId` | [`DlvTerm`](09-satis.md#dlvterm) | matches Code |
| `InventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | matches InventLocationId |
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | matches SiteId |
| `LoadId` | [`WHSLoadTable`](#whsloadtable) | matches LoadId |
| `WaveId` | [`WHSWaveTable`](#whswavetable) | matches WaveId |

## WHSWaveTable

Waves

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `DemandWaveId`, `Execute`, `ExecutingUTCDateTime`, `HeldUTCDateTime`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `InventLocationId` | nvarchar |  | Warehouse ID |
| `InventSiteId` | nvarchar |  | Site ID |
| `ReleasedUTCDateTime` | datetime |  | Released date and time (UTC) |
| `WaveAttributeCode` | nvarchar |  | Wave attribute code |
| `WaveId` | nvarchar |  | Wave ID |
| `WaveStatus` | int |  | Wave status |
| `WaveTemplateName` | nvarchar |  | Wave template name |
| `WorkBuildId` | nvarchar |  | Work build ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `InventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | matches InventLocationId |
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | matches SiteId |

## WHSWaveLine

Wave lines

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `SkipBatchValidation`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LoadId` | nvarchar |  | Load ID |
| `OrderNum` | nvarchar |  | Order number |
| `ShipmentId` | nvarchar |  | Shipment ID |
| `WaveId` | nvarchar |  | Wave ID |
| `WorkTransType` | int |  | Work transaction type |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `LoadId` | [`WHSLoadTable`](#whsloadtable) | matches LoadId |
| `ShipmentId` | [`WHSShipmentTable`](#whsshipmenttable) | matches ShipmentId |
| `WaveId` | [`WHSWaveTable`](#whswavetable) | matches WaveId |

## WHSWaveTemplateTable

Wave templates

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `AssignableWave`, `AutoCreateWave`, `AutoExecuteWaveAtLoadPost`, `AutoExecuteWaveAtThreshold`, `AutoReleaseReplenWork`, `AutoReleaseWave`, `Valid`, `WaveLineThreshold`, `WaveMaxWeight`, `WaveShipmentLimit`, `WaveTemplateDesc`, `WaveTemplateQuery`, `WaveTemplateSequence`, `WaveTemplateType`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `InventLocationId` | nvarchar |  | Warehouse ID |
| `InventSiteId` | nvarchar |  | Site ID |
| `WaveAttributeCode` | nvarchar |  | Wave attribute code |
| `WaveTemplateName` | nvarchar |  | Wave template name |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `InventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | matches InventLocationId |
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | matches SiteId |

## WHSWorkTable

Warehouse work header

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `HasWorkLineLoadLineDetails`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ActualTime` | numeric |  | Actual time |
| `AutoExecute` | int |  | Auto execute |
| `CombinedWorkId` | nvarchar |  | Combined work ID |
| `ContainerId` | nvarchar |  | Container ID |
| `CycleCountPlanOverview` | bigint |  | Cycle count plan overview |
| `DispositionCode` | nvarchar |  | Disposition code |
| `EstimatedTime` | numeric |  | Estimated time |
| `Frozen` | int |  | Frozen |
| `InventJournalId` | nvarchar |  | Inventory journal ID |
| `InventLocationId` | nvarchar |  | Warehouse ID |
| `InventSiteId` | nvarchar |  | Site ID |
| `LoadId` | nvarchar |  | Load ID |
| `LockedUser` | nvarchar |  | Locked user |
| `OrderNum` | nvarchar |  | Order number |
| `ShipmentId` | nvarchar |  | Shipment ID |
| `TargetLicensePlateId` | nvarchar |  | Target license plate ID |
| `TransTxt` | nvarchar |  | Transaction text |
| `UserManuallyAssigned` | int |  | User manually assigned |
| `UseWorkForWaveReplen` | int |  | Use work for wave replen |
| `WaveId` | nvarchar |  | Wave ID |
| `WorkBuildId` | nvarchar |  | Work build ID |
| `WorkCancelledByUser` | nvarchar |  | Work cancelled by user |
| `WorkCancelledUTCDateTime` | datetime |  | Work cancelled date time (UTC) |
| `WorkClosedUTCDateTime` | datetime |  | Work closed date time (UTC) |
| `WorkCountError` | nvarchar |  | Work count error |
| `WorkCreatedBy` | nvarchar |  | Work created by |
| `WorkId` | nvarchar |  | Work ID |
| `WorkInProcessUTCDateTime` | datetime |  | Work in process date time (UTC) |
| `WorkIsMultiSKU` | int |  | Work is multi SKU |
| `WorkManuallyCompletedBy` | nvarchar |  | Work manually completed by |
| `WorkPoolId` | nvarchar |  | Work pool ID |
| `WorkPriority` | int |  | Work priority |
| `WorkStatus` | int |  | Work status |
| `WorkTemplateCode` | nvarchar |  | Work template code |
| `WorkTransType` | int |  | Work transaction type |
| `CancelReplenWhenDemandCanceled` | int |  | Cancel replen when demand canceled |
| `ReplenishmentDependentWorkBlockingPolicy` | int |  | Replenishment dependent work blocking policy |
| `IsPartialCycleCountWork` | int |  | Is partial cycle count work? |
| `ImmediateReplenishmentUnitId` | nvarchar |  | Immediate replenishment unit ID |
| `InventQualityOrderId` | nvarchar |  | Inventory quality order ID |
| `ClusterProfileId` | nvarchar |  | Cluster profile ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `InventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | matches InventLocationId |
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | matches SiteId |
| `LoadId` | [`WHSLoadTable`](#whsloadtable) | matches LoadId |
| `ShipmentId` | [`WHSShipmentTable`](#whsshipmenttable) | matches ShipmentId |
| `WaveId` | [`WHSWaveTable`](#whswavetable) | matches WaveId |
| `InventQualityOrderId` | [`InventQualityOrderTable`](14-stok.md#inventqualityordertable) | matches QualityOrderId |

## WHSWorkLine

Warehouse work lines

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ExtraInventHandlingQty`, `WMHEWorkLinePairId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ActualTime` | numeric |  | Actual time |
| `AskForNewLicensePlate` | int |  | Ask for new license plate |
| `AvailPhysical` | numeric |  | Avail physical |
| `ContainerId` | nvarchar |  | Container ID |
| `EstimatedTime` | numeric |  | Estimated time |
| `FEFOBatchId` | nvarchar |  | FEFO batch ID |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `InventQtyRemain` | numeric |  | Inventory quantity remaining |
| `InventQtyWork` | numeric |  | Inventory quantity work |
| `InventTransId` | nvarchar |  | Lot ID (link to inventory transactions) |
| `IsAnchored` | int |  | Is anchored? |
| `ItemId` | nvarchar |  | Item number |
| `LineNum` | numeric |  | Line number |
| `LoadId` | nvarchar |  | Load ID |
| `LoadLineRefRecId` | bigint |  | Load line record reference |
| `LocatedLPId` | nvarchar |  | Located LP ID |
| `Mandatory` | int |  | Mandatory |
| `OrderNum` | nvarchar |  | Order number |
| `QtyRemain` | numeric |  | Quantity remaining |
| `QtyWork` | numeric |  | Quantity work |
| `ReplenDemand` | int |  | Replen demand |
| `ShipmentId` | nvarchar |  | Shipment ID |
| `Skipped` | int |  | Skipped |
| `sortCode` | int |  | Sort code |
| `UnitId` | nvarchar |  | Unit ID |
| `UserId` | nvarchar |  | User ID |
| `WMSLocationId` | nvarchar |  | Location ID |
| `WorkClassId` | nvarchar |  | Work class ID |
| `WorkClosedUTCDateTime` | datetime |  | Work closed date time (UTC) |
| `WorkId` | nvarchar |  | Work ID |
| `WorkInProcessUTCDateTime` | datetime |  | Work in process date time (UTC) |
| `WorkStatus` | int |  | Work status |
| `WorkStop` | int |  | Work stop |
| `WorkTemplateLineRecId` | bigint |  | Work template line record reference |
| `WorkType` | int |  | Work type |
| `WorkTypeCustomCode` | nvarchar |  | Work type custom code |
| `ZoneId` | nvarchar |  | Zone ID |
| `CapturedWeight` | numeric |  | Captured weight |
| `OutboundSortPosition` | bigint |  | Outbound sort position |
| `InventTransOriginIdSupply` | bigint |  | Inventory transaction origin ID supply |
| `OrderCommittedInventDimId` | nvarchar |  | Order committed inventory dim ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `LoadId` | [`WHSLoadTable`](#whsloadtable) | matches LoadId |
| `ShipmentId` | [`WHSShipmentTable`](#whsshipmenttable) | matches ShipmentId |
| `WMSLocationId` | [`WMSLocation`](#wmslocation) | matches wMSLocationId |
| `WorkId` | [`WHSWorkTable`](#whsworktable) | matches WorkId |

## WHSWorkClassTable

Work classes

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `WorkClassId` | nvarchar |  | Work class ID |
| `WorkTransType` | int |  | Work transaction type |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## WHSWorkUser

Mobile device users

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `AllowLocOverridePick`, `AllowLocOverridePut`, `MenuName`, `UserPasswordHash`, `UserPasswordIterations`, `UserPasswordSalt`, `WorkCountIsSupervisor`, `WorkCountMaxPercent`, `WorkCountMaxQty`, `WorkCountMaxValue`, `AllowOverpickSales`, `AllowOverpickTransfer`, `AllowInventoryMovementWithAssociatedWork`, `AllowManualItemReallocation`, `AuthenticationFailures`, `UserGuid`, `AllowAdjustmentsFromUserLocation`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Disabled` | int |  | Is it disabled? |
| `UserDefaultWarehouse` | nvarchar |  | Default warehouse of the user |
| `UserId` | nvarchar |  | User ID |
| `UserName` | nvarchar |  | User name |
| `Worker` | bigint |  | Worker |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## WHSWorkTemplateTable

Work templates

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `BatchAllocationStrategy`, `DefaultWorkPriority`, `MaxQty`, `MaxUnitId`, `UsePackingQty`, `WorkTemplateDesc`, `WorkTemplateErrorText`, `WorkTemplatePriority`, `WorkTemplateQuery`, `WorkTemplateValid`, `MaxEstimatedPickTime`, `MaxPickLines`, `MaxQtyWorkHeader`, `MaxVolumeWorkHeader`, `MaxWeightWorkHeader`, `LicensePlateLabelBuildConfig`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AutoExecute` | int |  | Auto execute |
| `InventLocationId` | nvarchar |  | Warehouse ID |
| `InventSiteId` | nvarchar |  | Site ID |
| `MaxVolume` | numeric |  | Max volume |
| `MaxWeight` | numeric |  | Max weight |
| `WorkPoolId` | nvarchar |  | Work pool ID |
| `WorkTemplateCode` | nvarchar |  | Work template code |
| `WorkTransType` | int |  | Work transaction type |
| `ReplenishmentDependentWorkBlockingPolicy` | int |  | Replenishment dependent work blocking policy |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `InventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | matches InventLocationId |
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | matches SiteId |

## WHSWorkInventTrans

Inventory transactions of warehouse work

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `InventTransIdParent`, `WorkHasReservation`, `TransactionWeight`, `RemainingTransactionWeight`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `InventDimIdFrom` | nvarchar |  | From inventory dimension ID |
| `InventDimIdTo` | nvarchar |  | To inventory dimension ID |
| `InventQtyRemain` | numeric |  | Inventory quantity remaining |
| `InventTransIdFrom` | nvarchar |  | From lot ID |
| `InventTransIdTo` | nvarchar |  | Receipt lot ID |
| `ItemId` | nvarchar |  | Item number |
| `LineNum` | numeric |  | Line number |
| `Qty` | numeric |  | Quantity |
| `TransDateTime` | datetime |  | Transaction date and time |
| `WorkId` | nvarchar |  | Work ID |
| `InventTransOriginIdSupply` | bigint |  | Inventory transaction origin ID supply |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `WorkId` | [`WHSWorkTable`](#whsworktable) | matches WorkId |

## WHSWorker

Warehouse workers

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `PackProfileId`, `DefaultPackingStationLocation`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CloseContainerProfileId` | nvarchar |  | Close container profile ID |
| `Worker` | bigint |  | Worker |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## WHSLicensePlate

License plates

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `LicensePlateLevel`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AgingDate` | datetime |  | Aging date |
| `ContainerTypeCode` | nvarchar |  | Container type code |
| `LicensePlateId` | nvarchar |  | License plate ID |
| `LicensePlateParent` | nvarchar |  | Parent license plate |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## WHSContainerTable

Containers

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `CloseContainerUTCDateTime`, `ContainerBuildId`, `ContainerGroupId`, `ContainerLevel`, `ContainerNum`, `ContainerStatus`, `ErrorContainer`, `MasterTrackingNum`, `NMFCCode`, `ParentContainerId`, `ShipCarrierTrackingNum`, `WaveExecutionID`, `WeightUOM`, `ContainerReleased`, `ContainerGroupingLicensePlateId`, `ContainerizationTable`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ContainerAttributeCode` | nvarchar |  | Container attribute code |
| `ContainerId` | nvarchar |  | Container ID |
| `ContainerTypeCode` | nvarchar |  | Container type code |
| `Height` | numeric |  | Height |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `Length` | numeric |  | Length |
| `ShipmentId` | nvarchar |  | Shipment ID |
| `STCCCode` | nvarchar |  | Standard transportation commodity code (US) |
| `Weight` | numeric |  | Weight |
| `Width` | numeric |  | Width |
| `CloseContainerProfileId` | nvarchar |  | Close container profile ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ShipmentId` | [`WHSShipmentTable`](#whsshipmenttable) | matches ShipmentId |

## WHSContainerLine

Container lines

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `LoadLine`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ContainerId` | nvarchar |  | Container ID |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `ItemId` | nvarchar |  | Item number |
| `Qty` | numeric |  | Quantity |
| `ShipmentId` | nvarchar |  | Shipment ID |
| `UnitId` | nvarchar |  | Unit ID |
| `CapturedWeight` | numeric |  | Captured weight |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `ShipmentId` | [`WHSShipmentTable`](#whsshipmenttable) | matches ShipmentId |

## WHSContainerType

Container types

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `TareWeight`, `ContainerHeight`, `ContainerLength`, `ContainerVolume`, `ContainerWidth`, `FlexibleVolumeDimensions`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ContainerAttributeCode` | nvarchar |  | Container attribute code |
| `ContainerTypeCode` | nvarchar |  | Container type code |
| `Description` | nvarchar |  | Description |
| `Height` | numeric |  | Height |
| `Length` | numeric |  | Length |
| `MaxVolume` | numeric |  | Max volume |
| `MaxWeight` | numeric |  | Max weight |
| `Width` | numeric |  | Width |
| `UnitId` | nvarchar |  | Unit ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## WHSLocationProfile

Location profiles

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `AllowMixedStatus`, `CycleCountable`, `DimensionFillPCT`, `DockMgmtProfileId`, `FillPercentage`, `GenCheckDigit`, `IgnoreBatchDates`, `LocFormatId`, `LPControlled`, `StorageUnit`, `TotalVolume`, `UsableDepth`, `UsableHeight`, `UsableVolume`, `UsableWidth`, `AllowedContainerTypeGroup`, `EnableLocationActivityDateTimeUpdate`, `EnableItemInLocationUpdate`, `EnableLocationStatusUpdate`, `WorkAvailabilityThresholdType`, `ReplenishmentExceedLocationCapacity`, `ReplenishmentOverflowCapacityPercent`, `ReplenishmentOverflowCapacityQty`, `ReplenishmentOverflowCapacityUnit`, `EnableLocationLicensePlatePositioning`, `DisplayMobileDeviceLocationLicensePlatePositioning`, `ProductDimFixed`, `EnableLocationProductDimensionSpecificMixing`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AllowMixedBatches` | int |  | Are mixed batches allowed? |
| `AllowMixedItems` | int |  | Are mixed items allowed? |
| `AllowNegative` | int |  | Allow negative |
| `Depth` | numeric |  | Depth |
| `Height` | numeric |  | Height |
| `LocProfileId` | nvarchar |  | Location profile ID |
| `LocProfileName` | nvarchar |  | Location profile name |
| `LocType` | nvarchar |  | Location type |
| `MaxWeight` | numeric |  | Max weight |
| `Width` | numeric |  | Width |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## WHSLocationType

Location types

> Company-specific: filter on `DataAreaId`.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `LocType` | nvarchar |  | Location type |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## WHSZone

Zones

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ZoneName`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ZoneGroupId` | nvarchar |  | Zone group ID |
| `ZoneId` | nvarchar |  | Zone ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## WHSZoneGroup

Zone groups

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ZoneGroupName`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ZoneGroupId` | nvarchar |  | Zone group ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## WHSLocDirTable

Location directives

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `MultiSKU`, `LocateBy`, `ApplicableDispositionCodeRule`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DispositionCode` | nvarchar |  | Disposition code |
| `InventLocationId` | nvarchar |  | Warehouse ID |
| `InventSiteId` | nvarchar |  | Site ID |
| `LocDirHintCode` | nvarchar |  | Location directive hint code |
| `LocDirName` | nvarchar |  | Location directive name |
| `LocDirQuery` | varbinary |  | Location directive query |
| `LocSeqNum` | int |  | Location sequence number |
| `WorkTransType` | int |  | Work transaction type |
| `WorkType` | int |  | Work type |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `InventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | matches InventLocationId |
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | matches SiteId |

## WHSLocDirLine

Location directive lines

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `AllowSplit`, `LocatePackingQty`, `LocateQty`, `RestrictByUOM`, `ToQty`, `RoundUpToHandlingUnit`, `ImmediateReplenishmentTemplateId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FromQty` | numeric |  | From quantity |
| `LocSeqNum` | int |  | Location sequence number |
| `RefRecId` | bigint |  | Record reference |
| `UnitID` | nvarchar |  | Unit ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## WHSLocDirAction

Location directive actions

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `BatchEnabled`, `LocDirStrategy`, `UseInventFixedLocation`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AllowNegative` | int |  | Allow negative |
| `LocDirName` | nvarchar |  | Location directive name |
| `LocDirQuery` | varbinary |  | Location directive query |
| `LocSeqNum` | int |  | Location sequence number |
| `RefRecId` | bigint |  | Record reference |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## WHSReplenishmentTemplate

Replenishment templates

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ReplenishmentType`, `ReplenishTemplateId`, `WaveStepCode`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `UseWorkForWaveReplen` | int |  | Use work for wave replen |
| `CancelReplenWhenDemandCanceled` | int |  | Cancel replen when demand canceled |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## WHSReservationHierarchy

Reservation hierarchies

> Shared by all companies; there is no `DataAreaId` column.

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `Name` | nvarchar |  | Name |
| `RecId` | bigint |  | Record ID (primary key) |

## WHSInventReserve

Inventory reservations by hierarchy level

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `HierarchyLevel`, `ParentInventDimId`, `CWReservPhysical`, `CWAvailOrdered`, `CWAvailPhysical`, `CWReservOrdered`, `IsItemCatchWeightEnabled`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AvailOrdered` | numeric |  | Avail ordered |
| `AvailPhysical` | numeric |  | Avail physical |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `ItemId` | nvarchar |  | Item number |
| `ReservOrdered` | numeric |  | Reserved ordered |
| `ReservPhysical` | numeric |  | Reserved physical |
| `ConfigId` | nvarchar |  | Config ID |
| `InventBatchId` | nvarchar |  | Batch ID |
| `InventColorId` | nvarchar |  | Color ID |
| `InventLocationId` | nvarchar |  | Warehouse ID |
| `InventSerialId` | nvarchar |  | Serial number ID |
| `InventSiteId` | nvarchar |  | Site ID |
| `InventSizeId` | nvarchar |  | Size ID |
| `InventStatusId` | nvarchar |  | Inventory status ID |
| `InventStyleId` | nvarchar |  | Style ID |
| `InventVersionId` | nvarchar |  | Inventory version ID |
| `LicensePlateId` | nvarchar |  | License plate ID |
| `wMSLocationId` | nvarchar |  | Location ID |
| `InventDimension1` | nvarchar |  | Flexible inventory dimension 1 |
| `InventDimension2` | nvarchar |  | Flexible inventory dimension 2 |
| `InventDimension3` | nvarchar |  | Flexible inventory dimension 3 |
| `InventDimension4` | nvarchar |  | Flexible inventory dimension 4 |
| `InventDimension5` | nvarchar |  | Flexible inventory dimension 5 |
| `InventDimension6` | nvarchar |  | Flexible inventory dimension 6 |
| `InventDimension7` | nvarchar |  | Flexible inventory dimension 7 |
| `InventDimension8` | nvarchar |  | Flexible inventory dimension 8 |
| `InventDimension9` | datetime |  | Flexible inventory dimension 9 (date and time) |
| `InventDimension10` | numeric |  | Flexible inventory dimension 10 (number) |
| `InventDimension11` | nvarchar |  | Flexible inventory dimension 11 |
| `InventDimension12` | nvarchar |  | Flexible inventory dimension 12 |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |

## WHSInventTable

Warehouse management settings of an item

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `AllowMaterialOverPick`, `FilterChanged`, `FilterCode`, `FilterGroup`, `MaxPickQty`, `PackageClassId`, `PackSizeCateogryId`, `PhysDimId`, `PickWCNeg`, `ProdQty`, `RFDescription1`, `RFDescription2`, `CatchWeightItemHandlingPolicyName`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ItemId` | nvarchar |  | Item number |
| `UOMSeqGroupId` | nvarchar |  | UOM sequence group ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |

## WHSUOMSeqGroupTable

Unit sequence groups

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `UOMSeqGroupName`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `UOMSeqGroupId` | nvarchar |  | UOM sequence group ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## WHSUOMSeqGroupLine

Unit sequence group lines

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `CycleCountUOM`, `DefaultProdUnitId`, `DefaultPurchUnitId`, `LicensePlatePackType`, `UnitizationGrouping`, `DefaultMaterialConsumpUnitId`, `WaveLabelTypeId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LineNum` | numeric |  | Line number |
| `UnitId` | nvarchar |  | Unit ID |
| `UOMSeqGroupId` | nvarchar |  | UOM sequence group ID |
| `DefaultContainerTypeCode` | nvarchar |  | Default container type code |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## WHSRFMenuItemTable

Mobile device menu items

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `AdjustmentTypeCode`, `AllowFullSplit`, `AllowLicensePlatePutOverride`, `AllowLocationOverflow`, `Anchor`, `AnchorBy`, `CycleCountFirstPass`, `DefaultData`, `DisableCycleCountThreshold`, `GenerateLP`, `GroupPutaway`, `LocVerification`, `MenuItemDirectedBy`, `MenuItemMode`, `OverrideInventBatchId`, `OverrideTargetLP`, `PageSize`, `PickOldestBatch`, `PickPack`, `PrintLabel`, `RFDisplayPickSummary`, `RFDisplayStatus`, `RFSysGroupField`, `RFSysGroupFieldNum`, `RFSysGroupLabel`, `RFTitle`, `ScheduleMovement`, `ShowBatchDisposition`, `ShowDisposition`, `ShowFilter`, `Unitization`, `UseExistingWork`, `WorkActivity`, `WorkAuditTemplateId`, `WorkCreationProcess`, `HandleByLP`, `WorkerKeepsOrigWork`, `ConfirmCancel`, `WHSAllowEndJob`, `WorkListFieldList`, `WorkListQuery`, `AllowShippingOverpick`, `BlockReceivingASNItem`, `LicensePlateConsolidationCancelRemainingOriginWorkLines`, `MixedLPReceivingMode`, `DisplayContainerTypeCode`, `WillContainerRemovalCancelRelatedWork`, `CancelReplenishmentWorkWithDependentWork`, `WHSWorkListFieldList`, `WHSWorkListQuery`, `WorkListMaximumDisplayedRecords`, `AreOlderBatchesWithinWarehouseDisplayed`, `IsWorkListGroupingFilterDisplayed`, `EditCountingReasonCode`, `DisplayCountingReasonCode`, `DefaultCountingReasonCode`, `AllowedShipConfirmationType`, `GenerateCatchWeightTag`, `ProcessGuideUseFramework`, `GroupPick`, `CartonGroupQuery`, `SortTemplateId`, `WaveLabelPrintMode`, `DeferredPutProcessingPolicy`, `AssignPutawayCluster`, `LoadLineQuantityOverreceipt`, `UseExistingCatchWeightTag`, `ReceivingSummaryPageDisplayRule`, `RFFastValidation`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ClusterProfileId` | nvarchar |  | Cluster profile ID |
| `LocDirHintCode` | nvarchar |  | Location directive hint code |
| `MenuItemName` | nvarchar |  | Menu item name |
| `WorkTemplateCode` | nvarchar |  | Work template code |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## WHSASNItem

Advance shipping notice (ASN) items

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `BatchExpirationDate`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | nvarchar |  | Description |
| `InventDimId` | nvarchar |  | Inventory dimension ID |
| `InventTransId` | nvarchar |  | Lot ID (link to inventory transactions) |
| `ItemId` | nvarchar |  | Item number |
| `LicensePlateId` | nvarchar |  | License plate ID |
| `LoadId` | nvarchar |  | Load ID |
| `LoadLineRefRecId` | bigint |  | Load line record reference |
| `Module` | int |  | Module |
| `PurchId` | nvarchar |  | Purchase ID |
| `Qty` | numeric |  | Quantity |
| `ShipmentId` | nvarchar |  | Shipment ID |
| `UOM` | nvarchar |  | UOM |
| `WorkCreatedQty` | numeric |  | Work created quantity |
| `CapturedWeight` | numeric |  | Captured weight |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `InventDimId` | [`InventDim`](14-stok.md#inventdim) | matches inventDimId |
| `ItemId` | [`InventTable`](13-urun.md#inventtable) | matches ItemId |
| `LoadId` | [`WHSLoadTable`](#whsloadtable) | matches LoadId |
| `PurchId` | [`PurchTable`](12-satinalma.md#purchtable) | matches PurchId |
| `ShipmentId` | [`WHSShipmentTable`](#whsshipmenttable) | matches ShipmentId |

## WHSParameters

Warehouse management parameters

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `DefaultAdjustmentTypeCode`, `UserLocType`, `ASNMissingItemCode`, `AutoCleanEmptyLoadManifest`, `AutoCreateLoad`, `AutoCreateLoadPO`, `AutoCreateLoadTO`, `BOLNoteType`, `ConsolidateLoads`, `ContainerizationLog`, `CustFilterCode`, `CycleCountAdjustmentTypeCode`, `CycleCountWorkPriority`, `DisplayCreditMaxCheckDialog`, `DefaultCycleCountWorkClassId`, `DefaultLPUOM`, `DefaultReturnJournal`, `DefaultStatusOnSOTO`, `DefaultWhseTransJournal`, `EnableCustFilters`, `EnableVendFilters`, `ExecuteWaveInBatch`, `FilterWildcard`, `FulfillmentRate`, `FulfillmentType`, `GenericWorkUserId`, `LoadNoteType`, `LoadPlanning`, `LoadSynchronizationPolicy`, `NumDaysToMix`, `PackingLocType`, `PackingLocationType`, `PackingScreenNoteType`, `ParametersKey`, `PrintSettings`, `ReportFileName`, `RetainTmpWorkTable`, `RFErrorRecords`, `RFNoteType`, `RFSessionLogging`, `ScannedQtyLimit`, `ShipFinalLocType`, `ShipPickListNoteType`, `StageLocType`, `ToteReuse`, `UCCCompanyPrefix`, `UnregisterAtWorkCancel`, `VendFilterCode`, `WaveBatchGroup`, `WaveExecutionHistoryLog`, `WaveLockWait`, `WorkCreateHistoryLog`, `EnableOrderLoadHistory`, `EnableWarehouseLoadHistory`, `WaveProgressLog`, `FulfillmentErrorTolerance`, `DefaultFreightCounted`, `DefaultTrailerLoaded`, `CreatePendingAllocationLog`, `FulfillmentRateCheck`, `SalesOrderFulfillmentPolicy`, `TransferOrderFulfillmentPolicy`, `TransferOrderReceivingProcess`, `EnableWaveStepCode`, `WaveLabelBOLNumGen`, `SortingLocationType`, `AllowMultipleProductReceiptsForLoad`, `HMIMMultimodalDGRegCode`, `HMIMCarrOfMerchByRoadGroupProduct`, `HMIMHazardousMaterialGroupDesc`, `HMIMDomesticLanguage`, `HMIMExportLanguage`, `HMIMStockListLimitsRegCode`, `EnablePurchaseOrderRegistrationInExternalReview`, `HMIMWarning`, `HMIMFooterMsg`, `TransitWarehouseLicensePlatePolicy`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BarcodeSetupId` | nvarchar |  | Barcode setup ID |
| `DefaultStatusId` | nvarchar |  | Default status ID |
| `WorkPriority` | int |  | Work priority |
| `DefaultContainerTypeCode` | nvarchar |  | Default container type code |
| `WorkProcessingPolicyName` | nvarchar |  | Work processing policy name |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## TMSCarrier

Shipping carriers

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `IsBroker`, `LoadTender`, `ProNumberCode`, `RatingEnabled`, `TrackingURL`, `WebsiteURL`, `AverageContainerWeight`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Active` | int |  | Active |
| `CarrierCode` | nvarchar |  | Carrier code |
| `ModeCode` | nvarchar |  | Mode code |
| `Name` | nvarchar |  | Name |
| `SCAC` | nvarchar |  | Standard carrier alpha code (US) |
| `VendorCode` | nvarchar |  | Vendor code |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

## TMSCarrierService

Services of a carrier

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `MethodCode`, `VolumeFactor`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BillingGroupId` | nvarchar |  | Billing group ID |
| `CarrierCode` | nvarchar |  | Carrier code |
| `CarrierServiceCode` | nvarchar |  | Carrier service code |
| `DlvModeId` | nvarchar |  | Mode of delivery ID |
| `ExternalCode` | nvarchar |  | External code |
| `LoadTemplateId` | nvarchar |  | Load template ID |
| `Name` | nvarchar |  | Name |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CarrierCode` | [`TMSCarrier`](#tmscarrier) | matches CarrierCode |
| `DlvModeId` | [`DlvMode`](09-satis.md#dlvmode) | matches Code |

## TMSRouteTable

Transportation routes

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `Action`, `HasErrors`, `RouteConfigCode`, `RouteGuideName`, `RoutePlanName`, `TotalRate`, `IsScheduledRoute`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CarrierCode` | nvarchar |  | Carrier code |
| `CarrierServiceCode` | nvarchar |  | Carrier service code |
| `CurrencyCode` | nvarchar |  | Currency code |
| `CustomerRate` | numeric |  | Customer rate |
| `DeliveryUTCDateTime` | datetime |  | Delivery date time (UTC) |
| `Id` | nvarchar |  | ID |
| `ModeCode` | nvarchar |  | Mode code |
| `RefRecId` | bigint |  | Record reference |
| `RefTableId` | int |  | Reference table ID |
| `RouteId` | nvarchar |  | Route ID |
| `ShipperRate` | numeric |  | Shipper rate |
| `ShipUTCDateTime` | datetime |  | Ship date time (UTC) |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CarrierCode` | [`TMSCarrier`](#tmscarrier) | matches CarrierCode |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |

## TMSRouteSegment

Route segments

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ActualArrivalUTCDateTime`, `ActualShipUTCDateTime`, `DestinationLocation`, `DestinationResidential`, `DestinationResponsibleForPayment`, `DestinationVendorCode`, `DestinationVendorInvoiceCode`, `FirstReceivingUTCDateTime`, `LastReceivingUTCDateTime`, `Miles`, `OriginLocation`, `OriginResidential`, `OriginResponsibleForPayment`, `OriginVendorCode`, `OriginVendorInvoiceCode`, `ResponsibleForPayment`, `ScheduledArrivalUTCDateTime`, `ScheduledShipUTCDateTime`, `TransitTime`, `TransportationOrderNum`, `VesselArrivalUTCDateTime`, `TMSRouteSegmentConfig`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `VendorCode` | nvarchar |  | Vendor code |
| `OriginHubCode` | nvarchar |  | Origin hub code |
| `BookingNum` | nvarchar |  | Booking number |
| `CarrierCode` | nvarchar |  | Carrier code |
| `CarrierGroupCode` | nvarchar |  | Carrier group code |
| `CarrierServiceCode` | nvarchar |  | Carrier service code |
| `CurrencyCode` | nvarchar |  | Currency code |
| `CustomerRate` | numeric |  | Customer rate |
| `DestinationHubCode` | nvarchar |  | Destination hub code |
| `DestinationName` | nvarchar |  | Destination name |
| `DlvTermId` | nvarchar |  | Delivery terms ID |
| `Manual` | int |  | Manual |
| `ModeCode` | nvarchar |  | Mode code |
| `OriginName` | nvarchar |  | Origin name |
| `RateCur` | numeric |  | Rate (transaction currency) |
| `RouteCode` | nvarchar |  | Route code |
| `SailUTCDateTime` | datetime |  | Sail date time (UTC) |
| `Sequence` | int |  | Sequence |
| `ShipperRate` | numeric |  | Shipper rate |
| `VendorInvoiceCode` | nvarchar |  | Vendor invoice code |
| `VesselName` | nvarchar |  | Vessel name |
| `VoyageNum` | nvarchar |  | Voyage number |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CarrierCode` | [`TMSCarrier`](#tmscarrier) | matches CarrierCode |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `DlvTermId` | [`DlvTerm`](09-satis.md#dlvterm) | matches Code |

## TMSFreightBillDetail

Freight bill details

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `Dimension1`, `Dimension10`, `Dimension2`, `Dimension3`, `Dimension4`, `Dimension5`, `Dimension6`, `Dimension7`, `Dimension8`, `Dimension9`, `EquipmentCode`, `FBRate`, `FreightBillId`, `FreightBillMatchStatus`, `FreightBillTypeId`, `HubMasterCode`, `RateId`, `RateNote`, `RateUnit`, `RateUnitRate`, `RelatedAccountNum`, `RelatedOrderNum`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BillingGroupId` | nvarchar |  | Billing group ID |
| `BillOfLadingId` | nvarchar |  | Bill of lading ID |
| `BookingNum` | nvarchar |  | Booking number |
| `CarrierCode` | nvarchar |  | Carrier code |
| `CarrierServiceCode` | nvarchar |  | Carrier service code |
| `CurrencyCode` | nvarchar |  | Currency code |
| `DeliveryUTCDateTime` | datetime |  | Delivery date time (UTC) |
| `DestinationPostalAddress` | bigint |  | Destination postal address |
| `Direction` | int |  | Direction |
| `ExternalCode` | nvarchar |  | External code |
| `InventLocationId` | nvarchar |  | Warehouse ID |
| `InventSiteId` | nvarchar |  | Site ID |
| `LineType` | int |  | Line type |
| `LoadId` | nvarchar |  | Load ID |
| `ModeCode` | nvarchar |  | Mode code |
| `OriginPostalAddress` | bigint |  | Origin postal address |
| `ProNum` | nvarchar |  | Pro number |
| `Qty` | numeric |  | Quantity |
| `RateCur` | numeric |  | Rate (transaction currency) |
| `RouteCode` | nvarchar |  | Route code |
| `Sequence` | int |  | Sequence |
| `ShipmentId` | nvarchar |  | Shipment ID |
| `ShipUTCDateTime` | datetime |  | Ship date time (UTC) |
| `STCCCode` | nvarchar |  | Standard transportation commodity code (US) |
| `TractorNumber` | nvarchar |  | Tractor number |
| `TrailerNumber` | nvarchar |  | Trailer number |
| `Value` | nvarchar |  | Value |
| `VendorCode` | nvarchar |  | Vendor code |
| `VendorInvoiceCode` | nvarchar |  | Vendor invoice code |
| `VesselName` | nvarchar |  | Vessel name |
| `VoyageNum` | nvarchar |  | Voyage number |
| `Weight` | numeric |  | Weight |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CarrierCode` | [`TMSCarrier`](#tmscarrier) | matches CarrierCode |
| `CurrencyCode` | [`Currency`](22-kurulus-adres.md#currency) | matches CurrencyCode |
| `InventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | matches InventLocationId |
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | matches SiteId |
| `LoadId` | [`WHSLoadTable`](#whsloadtable) | matches LoadId |
| `ShipmentId` | [`WHSShipmentTable`](#whsshipmenttable) | matches ShipmentId |

## TMSAppointment

Dock appointments

> Company-specific: filter on `DataAreaId`.

> Fields without a description: `ApptCustomerPickup`, `ApptDirection`, `ApptFromUTCDateTime`, `ApptId`, `ApptNote`, `ApptRefNum`, `ApptRefType`, `ApptStatus`, `ApptToUTCDateTime`, `CalendarTypeId`

**Primary key:** `RecId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CarrierCode` | nvarchar |  | Carrier code |
| `AccountNum` | nvarchar |  | Account number (customer, vendor or account code) |
| `BrokerCode` | nvarchar |  | Broker code |
| `InventLocationId` | nvarchar |  | Warehouse ID |
| `InventSiteId` | nvarchar |  | Site ID |
| `Name` | nvarchar |  | Name |
| `OrderNum` | nvarchar |  | Order number |
| `TractorNumber` | nvarchar |  | Tractor number |
| `TrailerNumber` | nvarchar |  | Trailer number |
| `WMSLocationId` | nvarchar |  | Location ID |
| `DataAreaId` | nvarchar | 4 | Company code |
| `RecId` | bigint |  | Record ID (primary key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CarrierCode` | [`TMSCarrier`](#tmscarrier) | matches CarrierCode |
| `InventLocationId` | [`InventLocation`](14-stok.md#inventlocation) | matches InventLocationId |
| `InventSiteId` | [`InventSite`](14-stok.md#inventsite) | matches SiteId |
| `WMSLocationId` | [`WMSLocation`](#wmslocation) | matches wMSLocationId |

class BaseURL {
  static final String _baseUrl = "http://65.0.106.155/api/method";
  static var token = 'SalesAppFd454fF45tadfl464ak4wkjprjwesd33';
  static var userlogin = "$_baseUrl/login";
  static var getItems =
      "$_baseUrl/erp_mobile_api.hook.api.get_doctype_list_data?";
  static var getItemsIds = "$_baseUrl/erp_mobile_api.hook.api.get_id_details?";
  static var getPriceList =
      "$_baseUrl/erp_mobile_api.hook.api.get_doctype_list_data?";
  static var getItemGroup =
      "$_baseUrl/erp_mobile_api.hook.api.get_item_group_dropdown?";
  static var getItemCode =
      "$_baseUrl/erp_mobile_api.hook.api.get_item_dropdown?";
  static var getEntryType =
      "$_baseUrl/erp_mobile_api.hook.api.get_stock_entry_type_dropdown?";
  static var getWareHouse =
      "$_baseUrl/erp_mobile_api.hook.api.get_warehouse_dropdown?";
  static var getUnits = "$_baseUrl/erp_mobile_api.hook.api.get_uom_dropdown?";
  static var getWarehouse =
      "$_baseUrl/erp_mobile_api.hook.api.get_warehouse_dropdown?";
  static var getManufacturer =
      "$_baseUrl/erp_mobile_api.hook.api.get_manufacturer_dropdown?";
  static var getCustomer =
      "$_baseUrl/erp_mobile_api.hook.api.get_customer_dropdown?";
  static var getCostCenter =
      "$_baseUrl/erp_mobile_api.hook.api.get_cost_centre_dropdown?";
  static var getSupplierGroup =
      "$_baseUrl/erp_mobile_api.hook.api.get_supplier_group_dropdown?";
  static var getCustomerGroup =
      "$_baseUrl/erp_mobile_api.hook.api.get_customer_group_dropdown?";
  static var getTerriotry =
      "$_baseUrl/erp_mobile_api.hook.api.get_territory_dropdown?";
  static var createItem = "$_baseUrl/erp_mobile_api.hook.item.create_item";
  static var createGroup =
      "$_baseUrl/erp_mobile_api.hook.item_group.create_item_group";
  static var createItemPrice =
      "$_baseUrl/erp_mobile_api.hook.item_price.create_item_price";
  static var updateItem = "$_baseUrl/erp_mobile_api.hook.item.update_item";
  static var deleteItem = "$_baseUrl/erp_mobile_api.hook.api.delete_doc";
  static var updateGroup =
      "$_baseUrl/erp_mobile_api.hook.item_group.update_item_group";
  static var getCurrencynew =
      "$_baseUrl/erp_mobile_api.hook.api.get_currency_dropdown?";
  static var getCountry =
      "$_baseUrl/erp_mobile_api.hook.api.get_country_dropdown?";
  static var getUomCategory =
      "$_baseUrl/erp_mobile_api.hook.api.get_uom_category_dropdown?";
  static var createPriceList =
      "$_baseUrl/erp_mobile_api.hook.price_list.create_price_list";
  static var updatePriceList =
      "$_baseUrl/erp_mobile_api.hook.price_list.update_price_list";
  static var updateItemPrice =
      "$_baseUrl/erp_mobile_api.hook.item_price.update_item_price";
  static var getSupplier = "$_baseUrl/erp_mobile_api.hook.api.get_supplier_dropdown?";
  static var getDrivers = "$_baseUrl/erp_mobile_api.hook.api.get_driver_dropdown?";
  static var getAddress = "$_baseUrl/erp_mobile_api.hook.api.get_address_dropdown?";
  static var getVehicles = "$_baseUrl/erp_mobile_api.hook.api.get_vehicle_dropdown?";
 // static var getCostCenter = "$_baseUrl/erp_mobile_api.hook.api.get_cost_centre_dropdown?";
  static var getShippingAccount =
      "$_baseUrl/erp_mobile_api.hook.api.get_account_dropdown?";
  static var createShippingRule =
      "$_baseUrl/erp_mobile_api.hook.shipping_rule.create_shipping_rule";
  static var updateShippingRule =
      "$_baseUrl/erp_mobile_api.hook.shipping_rule.update_shipping_rule";
  static var createPriceRule =
      "$_baseUrl/erp_mobile_api.hook.pricing_rule.create_pricing_rule";
  static var updatePriceRule =
      "$_baseUrl/erp_mobile_api.hook.pricing_rule.update_pricing_rule";
  static var createItemManufacturer =
      "$_baseUrl/erp_mobile_api.hook.item_manufacturer.create_item_manufacturer";
  static var updateItemManufacturer =
      "$_baseUrl/erp_mobile_api.hook.item_manufacturer.update_item_manufacturer";
  static var createItemAlternate =
      "$_baseUrl/erp_mobile_api.hook.item_alternative.create_item_alternative";
  static var updateItemAlternate =
      "$_baseUrl/erp_mobile_api.hook.item_alternative.update_item_alternative";
  static var createProductsBundle =
      "$_baseUrl/erp_mobile_api.hook.product_bundle.create_product_bundle";
  static var updateProductsBundle =
      "$_baseUrl/erp_mobile_api.hook.product_bundle.update_product_bundle";
  static var createMaterialReq =
      "$_baseUrl/erp_mobile_api.hook.material_request.create_material_request";
  static var updateMaterialReq =
      "$_baseUrl/erp_mobile_api.hook.material_request.update_material_request";
  static var createStockEntry =
      "$_baseUrl/erp_mobile_api.hook.stock_entry.create_stock_entry";
  static var updateStockEntry =
      "$_baseUrl/erp_mobile_api.hook.stock_entry.update_stock_entry";
  static var createDeliveryNote =
      "$_baseUrl/erp_mobile_api.hook.delivery_note.create_delivery_note";
  static var updateDeliveryNote =
      "$_baseUrl/erp_mobile_api.hook.delivery_note.update_delivery_note";
 /* static var updateGroup =
      "$_baseUrl/erp_mobile_api.hook.item_group.update_item_group";
  static var getCurrencynew =
      "$_baseUrl/erp_mobile_api.hook.api.get_currency_dropdown?";
  static var getCountry =
      "$_baseUrl/erp_mobile_api.hook.api.get_country_dropdown?";
  static var createPriceList =
      "$_baseUrl/erp_mobile_api.hook.price_list.create_price_list";
  static var updatePriceList =
      "$_baseUrl/erp_mobile_api.hook.price_list.update_price_list";
  static var updateItemPrice =
      "$_baseUrl/erp_mobile_api.hook.item_price.update_item_price";
  static var getShippingAccount =
      "$_baseUrl/erp_mobile_api.hook.api.get_account_dropdown?";
  static var createShippingRule =
      "$_baseUrl/erp_mobile_api.hook.shipping_rule.create_shipping_rule";
  static var updateShippingRule =
      "$_baseUrl/erp_mobile_api.hook.shipping_rule.update_shipping_rule";
  static var createPriceRule =
      "$_baseUrl/erp_mobile_api.hook.pricing_rule.create_pricing_rule";
  static var updatePriceRule =
      "$_baseUrl/erp_mobile_api.hook.pricing_rule.update_pricing_rule";
  static var createItemManufacturer =
      "$_baseUrl/erp_mobile_api.hook.item_manufacturer.create_item_manufacturer";
  static var updateItemManufacturer =
      "$_baseUrl/erp_mobile_api.hook.item_manufacturer.update_item_manufacturer";
  static var createItemAlternate =
      "$_baseUrl/erp_mobile_api.hook.item_alternative.create_item_alternative";
  static var updateItemAlternate =
      "$_baseUrl/erp_mobile_api.hook.item_alternative.update_item_alternative";
  static var createProductsBundle =
      "$_baseUrl/erp_mobile_api.hook.product_bundle.create_product_bundle";
  static var updateProductsBundle =
      "$_baseUrl/erp_mobile_api.hook.product_bundle.update_product_bundle";*/




  static var createSupplier =
      "$_baseUrl/erp_mobile_api.hook.supplier.create_supplier";
  static var updateSupplier =
      "$_baseUrl/erp_mobile_api.hook.supplier.update_supplier";
  static var createCustomer =
      "$_baseUrl/erp_mobile_api.hook.customer.create_customer";
  static var updateCustomer =
      "$_baseUrl/erp_mobile_api.hook.customer.update_customer";
  static var createSupplierGroup =
      "$_baseUrl/erp_mobile_api.hook.supplier_group.create_supplier_group";
  static var updateSupplierGroup =
      "$_baseUrl/erp_mobile_api.hook.supplier_group.update_supplier_group";
  static var createCustomerGroup =
      "$_baseUrl/erp_mobile_api.hook.customer_group.create_customer_group";
  static var updateCustomerGroup =
      "$_baseUrl/erp_mobile_api.hook.customer_group.update_customer_group";
  static var createCostCenter =
      "$_baseUrl/erp_mobile_api.hook.cost_center.create_cost_center";
  static var updateCostCenter =
      "$_baseUrl/erp_mobile_api.hook.cost_center.update_cost_center";

  // static var getSupplierGroup = "$_baseUrl/erp_mobile_api.hook.api.get_supplier_group_dropdown?";
  static var getPriceListDropdown =
      "$_baseUrl/erp_mobile_api.hook.api.get_price_list_dropdown?";
  static var getPaymentTerm =
      "$_baseUrl/erp_mobile_api.hook.api.get_payment_term_dropdown?";
  static var getSalesPerson =
      "$_baseUrl/erp_mobile_api.hook.api.get_sales_person_dropdown?";
  static var submitDocument = "$_baseUrl/erp_mobile_api.hook.api.submit_doc";
  static var cancelDocument = "$_baseUrl/erp_mobile_api.hook.api.cancel_doc";
  static var ammendDocument = "$_baseUrl/erp_mobile_api.hook.api.cancel_doc";
  static var createPurchaseReceipt =
      "$_baseUrl/erp_mobile_api.hook.purchase_receipt.create_purchase_receipt";
  static var updatePurchaseReceipt =
      "$_baseUrl/erp_mobile_api.hook.purchase_receipt.update_purchase_receipt";
  static var createPickList =
      "$_baseUrl/erp_mobile_api.hook.pick_list.create_pick_list";
  static var updatePickList =
      "$_baseUrl/erp_mobile_api.hook.pick_list.update_pick_list";
  static var createDeliveryTrip =
      "$_baseUrl/erp_mobile_api.hook.delivery_trip.create_delivery_trip";
  static var updateDeliveryTrip =
      "$_baseUrl/erp_mobile_api.hook.delivery_trip.update_delivery_trip";
  static var createStockReconsile =
      "$_baseUrl/erp_mobile_api.hook.stock_reconcilliation.create_stock_reconcilliation";
  static var updateStockReconsile =
      "$_baseUrl/erp_mobile_api.hook.stock_reconcilliation.update_stock_reconcilliation";
  static var createWarehouse =
      "$_baseUrl/erp_mobile_api.hook.warehouse.create_warehouse";
  static var updateWarehouse =
      "$_baseUrl/erp_mobile_api.hook.warehouse.update_warehouse";
  static var createUom = "$_baseUrl/erp_mobile_api.hook.uom.create_uom";
  static var updateUom = "$_baseUrl/erp_mobile_api.hook.uom.update_uom";
  static var createBrand = "$_baseUrl/erp_mobile_api.hook.brand.create_brand";
  static var updateBrand = "$_baseUrl/erp_mobile_api.hook.brand.update_brand";
  static var createItemAttr =
      "$_baseUrl/erp_mobile_api.hook.item_attribute.create_item_attribute";
  static var updateItemAttr =
      "$_baseUrl/erp_mobile_api.hook.item_attribute.update_item_attribute";
}

# 01. Heavy Priority APIs

APIs with >= 30 parsed fields or >= 10 verified unused fields.

## categoryUri

**API Name:** `categoryUri`
**Endpoint:** `/api/v1/categories`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 152 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`CategoryModel` — 186 references)
- `name` (`CategoryModel` — 125 references)
- `parent_id` (`CategoryModel` — 2 references)
- `position` (`CategoryModel` — 37 references)
- `created_at` (`CategoryModel` — 49 references)
- `updated_at` (`CategoryModel` — 39 references)
- `image_full_url` (`CategoryModel` — 81 references)
- `total_size` (`ItemModel` — 33 references)
- `limit` (`ItemModel` — 13 references)
- `id` (`ItemModel` — 185 references)
- `name` (`ItemModel` — 124 references)
- `description` (`ItemModel` — 35 references)
- `image_full_url` (`ItemModel` — 80 references)
- `category_id` (`ItemModel` — 4 references)
- `price` (`ItemModel` — 31 references)
- `tax` (`ItemModel` — 7 references)
- `discount` (`ItemModel` — 44 references)
- `discount_type` (`ItemModel` — 40 references)
- `available_time_starts` (`ItemModel` — 10 references)
- `available_time_ends` (`ItemModel` — 9 references)
- `store_id` (`ItemModel` — 39 references)
- `store_name` (`ItemModel` — 17 references)
- `zone_id` (`ItemModel` — 35 references)
- `store_discount` (`ItemModel` — 20 references)
- `schedule_order` (`ItemModel` — 8 references)
- `avg_rating` (`ItemModel` — 32 references)
- `rating_count` (`ItemModel` — 28 references)
- `module_id` (`ItemModel` — 45 references)
- `module_type` (`ItemModel` — 57 references)
- `veg` (`ItemModel` — 11 references)
- `stock` (`ItemModel` — 19 references)
- `unit_type` (`ItemModel` — 16 references)
- `available_date_starts` (`ItemModel` — 6 references)
- `organic` (`ItemModel` — 3 references)
- `maximum_cart_quantity` (`ItemModel` — 7 references)
- `flash_sale` (`ItemModel` — 3 references)
- `halal_tag_status` (`ItemModel` — 9 references)
- `is_halal` (`ItemModel` — 9 references)
- `is_prescription_required` (`ItemModel` — 6 references)
- `nutritions_name` (`ItemModel` — 3 references)
- *...and 103 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `pos_system` (`StoreModel.posSystem`)
- `attributes` (`StoreModel.attributes`)
- `tax_type` (`StoreModel.taxType`)
- `unit_id` (`StoreModel.unitId`)
- `recommended` (`StoreModel.recommended`)
- `maximum_cart_quantity` (`StoreModel.maximumCartQuantity`)
- `is_approved` (`StoreModel.isApproved`)
- `expiry_date` (`StoreModel.expiryDate`)
- `total_package_renewed` (`StoreModel.totalPackageRenewed`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 9 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 9/152 fields (5.9%). Exact byte reduction requires live response measurement.

---

## storeCategoryUri

**API Name:** `storeCategoryUri`
**Endpoint:** `/api/v1/categories/for-stores`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 152 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`CategoryModel` — 186 references)
- `name` (`CategoryModel` — 125 references)
- `parent_id` (`CategoryModel` — 2 references)
- `position` (`CategoryModel` — 37 references)
- `created_at` (`CategoryModel` — 49 references)
- `updated_at` (`CategoryModel` — 39 references)
- `image_full_url` (`CategoryModel` — 81 references)
- `total_size` (`ItemModel` — 33 references)
- `limit` (`ItemModel` — 13 references)
- `id` (`ItemModel` — 185 references)
- `name` (`ItemModel` — 124 references)
- `description` (`ItemModel` — 35 references)
- `image_full_url` (`ItemModel` — 80 references)
- `category_id` (`ItemModel` — 4 references)
- `price` (`ItemModel` — 31 references)
- `tax` (`ItemModel` — 7 references)
- `discount` (`ItemModel` — 44 references)
- `discount_type` (`ItemModel` — 40 references)
- `available_time_starts` (`ItemModel` — 10 references)
- `available_time_ends` (`ItemModel` — 9 references)
- `store_id` (`ItemModel` — 39 references)
- `store_name` (`ItemModel` — 17 references)
- `zone_id` (`ItemModel` — 35 references)
- `store_discount` (`ItemModel` — 20 references)
- `schedule_order` (`ItemModel` — 8 references)
- `avg_rating` (`ItemModel` — 32 references)
- `rating_count` (`ItemModel` — 28 references)
- `module_id` (`ItemModel` — 45 references)
- `module_type` (`ItemModel` — 57 references)
- `veg` (`ItemModel` — 11 references)
- `stock` (`ItemModel` — 19 references)
- `unit_type` (`ItemModel` — 16 references)
- `available_date_starts` (`ItemModel` — 6 references)
- `organic` (`ItemModel` — 3 references)
- `maximum_cart_quantity` (`ItemModel` — 7 references)
- `flash_sale` (`ItemModel` — 3 references)
- `halal_tag_status` (`ItemModel` — 9 references)
- `is_halal` (`ItemModel` — 9 references)
- `is_prescription_required` (`ItemModel` — 6 references)
- `nutritions_name` (`ItemModel` — 3 references)
- *...and 103 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `pos_system` (`StoreModel.posSystem`)
- `attributes` (`StoreModel.attributes`)
- `tax_type` (`StoreModel.taxType`)
- `unit_id` (`StoreModel.unitId`)
- `recommended` (`StoreModel.recommended`)
- `maximum_cart_quantity` (`StoreModel.maximumCartQuantity`)
- `is_approved` (`StoreModel.isApproved`)
- `expiry_date` (`StoreModel.expiryDate`)
- `total_package_renewed` (`StoreModel.totalPackageRenewed`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 9 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 9/152 fields (5.9%). Exact byte reduction requires live response measurement.

---

## storeItemUri

**API Name:** `storeItemUri`
**Endpoint:** `/api/v1/items/latest`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 211 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`AddressModel` — 185 references)
- `address_type` (`AddressModel` — 16 references)
- `contact_person_number` (`AddressModel` — 16 references)
- `address` (`AddressModel` — 44 references)
- `additional_address` (`AddressModel` — 3 references)
- `latitude` (`AddressModel` — 47 references)
- `longitude` (`AddressModel` — 47 references)
- `zone_ids` (`AddressModel` — 30 references)
- `_method` (`AddressModel` — 5 references)
- `contact_person_name` (`AddressModel` — 14 references)
- `road` (`AddressModel` — 9 references)
- `house` (`AddressModel` — 11 references)
- `floor` (`AddressModel` — 15 references)
- `area_ids` (`AddressModel` — 6 references)
- `contact_person_email` (`AddressModel` — 33 references)
- `total_size` (`CartSuggestItemModel` — 33 references)
- `limit` (`CartSuggestItemModel` — 13 references)
- `offset` (`CartSuggestItemModel` — 48 references)
- `total_size` (`ItemModel` — 33 references)
- `limit` (`ItemModel` — 13 references)
- `id` (`ItemModel` — 185 references)
- `name` (`ItemModel` — 124 references)
- `description` (`ItemModel` — 35 references)
- `image_full_url` (`ItemModel` — 80 references)
- `category_id` (`ItemModel` — 4 references)
- `price` (`ItemModel` — 31 references)
- `tax` (`ItemModel` — 7 references)
- `discount` (`ItemModel` — 44 references)
- `discount_type` (`ItemModel` — 40 references)
- `available_time_starts` (`ItemModel` — 10 references)
- `available_time_ends` (`ItemModel` — 9 references)
- `store_id` (`ItemModel` — 39 references)
- `store_name` (`ItemModel` — 17 references)
- `zone_id` (`ItemModel` — 35 references)
- `store_discount` (`ItemModel` — 20 references)
- `schedule_order` (`ItemModel` — 8 references)
- `avg_rating` (`ItemModel` — 32 references)
- `rating_count` (`ItemModel` — 28 references)
- `module_id` (`ItemModel` — 45 references)
- `module_type` (`ItemModel` — 57 references)
- *...and 161 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `created_by` (`StoreBannerModel.createdBy`)
- `pos_system` (`StoreModel.posSystem`)
- `attributes` (`StoreModel.attributes`)
- `tax_type` (`StoreModel.taxType`)
- `unit_id` (`StoreModel.unitId`)
- `recommended` (`StoreModel.recommended`)
- `maximum_cart_quantity` (`StoreModel.maximumCartQuantity`)
- `is_approved` (`StoreModel.isApproved`)
- `expiry_date` (`StoreModel.expiryDate`)
- `total_package_renewed` (`StoreModel.totalPackageRenewed`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 10 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 10/211 fields (4.7%). Exact byte reduction requires live response measurement.

---

## popularItemUri

**API Name:** `popularItemUri`
**Endpoint:** `/api/v1/items/popular`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 126 fields).

### 1. REQUIRED FIELDS – KEEP
- `total_size` (`BasicMedicineModel` — 33 references)
- `limit` (`BasicMedicineModel` — 13 references)
- `offset` (`BasicMedicineModel` — 48 references)
- `id` (`BasicMedicineModel` — 185 references)
- `position` (`BasicMedicineModel` — 36 references)
- `name` (`BasicMedicineModel` — 124 references)
- `unit` (`BasicMedicineModel` — 16 references)
- `created_at` (`BasicMedicineModel` — 48 references)
- `updated_at` (`BasicMedicineModel` — 38 references)
- `module_name` (`BasicMedicineModel` — 12 references)
- `module_type` (`BasicMedicineModel` — 57 references)
- `thumbnail` (`BasicMedicineModel` — 4 references)
- `status` (`BasicMedicineModel` — 42 references)
- `stores_count` (`BasicMedicineModel` — 5 references)
- `icon` (`BasicMedicineModel` — 31 references)
- `theme_id` (`BasicMedicineModel` — 5 references)
- `description` (`BasicMedicineModel` — 35 references)
- `all_zone_service` (`BasicMedicineModel` — 3 references)
- `image` (`BasicMedicineModel` — 20 references)
- `parent_id` (`BasicMedicineModel` — 1 references)
- `priority` (`BasicMedicineModel` — 1 references)
- `module_id` (`BasicMedicineModel` — 45 references)
- `slug` (`BasicMedicineModel` — 6 references)
- `featured` (`BasicMedicineModel` — 6 references)
- `id` (`CommonConditionModel` — 185 references)
- `name` (`CommonConditionModel` — 124 references)
- `slug` (`CommonConditionModel` — 6 references)
- `status` (`CommonConditionModel` — 42 references)
- `created_at` (`CommonConditionModel` — 48 references)
- `updated_at` (`CommonConditionModel` — 38 references)
- `items_count` (`CommonConditionModel` — 1 references)
- `translationable_type` (`CommonConditionModel` — 10 references)
- `translationable_id` (`CommonConditionModel` — 10 references)
- `locale` (`CommonConditionModel` — 35 references)
- `key` (`CommonConditionModel` — 427 references)
- `value` (`CommonConditionModel` — 36 references)
- `total_size` (`Item` — 33 references)
- `limit` (`Item` — 13 references)
- `id` (`Item` — 185 references)
- `name` (`Item` — 124 references)
- *...and 84 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `products_count` (`BasicMedicineModel.productsCount`)
- `childes_count` (`BasicMedicineModel.childesCount`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 2 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 2/126 fields (1.6%). Exact byte reduction requires live response measurement.

---

## reviewedItemUri

**API Name:** `reviewedItemUri`
**Endpoint:** `/api/v1/items/most-reviewed`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 126 fields).

### 1. REQUIRED FIELDS – KEEP
- `total_size` (`BasicMedicineModel` — 33 references)
- `limit` (`BasicMedicineModel` — 13 references)
- `offset` (`BasicMedicineModel` — 48 references)
- `id` (`BasicMedicineModel` — 185 references)
- `position` (`BasicMedicineModel` — 36 references)
- `name` (`BasicMedicineModel` — 124 references)
- `unit` (`BasicMedicineModel` — 16 references)
- `created_at` (`BasicMedicineModel` — 48 references)
- `updated_at` (`BasicMedicineModel` — 38 references)
- `module_name` (`BasicMedicineModel` — 12 references)
- `module_type` (`BasicMedicineModel` — 57 references)
- `thumbnail` (`BasicMedicineModel` — 4 references)
- `status` (`BasicMedicineModel` — 42 references)
- `stores_count` (`BasicMedicineModel` — 5 references)
- `icon` (`BasicMedicineModel` — 31 references)
- `theme_id` (`BasicMedicineModel` — 5 references)
- `description` (`BasicMedicineModel` — 35 references)
- `all_zone_service` (`BasicMedicineModel` — 3 references)
- `image` (`BasicMedicineModel` — 20 references)
- `parent_id` (`BasicMedicineModel` — 1 references)
- `priority` (`BasicMedicineModel` — 1 references)
- `module_id` (`BasicMedicineModel` — 45 references)
- `slug` (`BasicMedicineModel` — 6 references)
- `featured` (`BasicMedicineModel` — 6 references)
- `id` (`CommonConditionModel` — 185 references)
- `name` (`CommonConditionModel` — 124 references)
- `slug` (`CommonConditionModel` — 6 references)
- `status` (`CommonConditionModel` — 42 references)
- `created_at` (`CommonConditionModel` — 48 references)
- `updated_at` (`CommonConditionModel` — 38 references)
- `items_count` (`CommonConditionModel` — 1 references)
- `translationable_type` (`CommonConditionModel` — 10 references)
- `translationable_id` (`CommonConditionModel` — 10 references)
- `locale` (`CommonConditionModel` — 35 references)
- `key` (`CommonConditionModel` — 427 references)
- `value` (`CommonConditionModel` — 36 references)
- `total_size` (`Item` — 33 references)
- `limit` (`Item` — 13 references)
- `id` (`Item` — 185 references)
- `name` (`Item` — 124 references)
- *...and 84 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `products_count` (`BasicMedicineModel.productsCount`)
- `childes_count` (`BasicMedicineModel.childesCount`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 2 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 2/126 fields (1.6%). Exact byte reduction requires live response measurement.

---

## categoryItemUri

**API Name:** `categoryItemUri`
**Endpoint:** `/api/v1/categories/items/`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 152 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`CategoryModel` — 186 references)
- `name` (`CategoryModel` — 125 references)
- `parent_id` (`CategoryModel` — 2 references)
- `position` (`CategoryModel` — 37 references)
- `created_at` (`CategoryModel` — 49 references)
- `updated_at` (`CategoryModel` — 39 references)
- `image_full_url` (`CategoryModel` — 81 references)
- `total_size` (`ItemModel` — 33 references)
- `limit` (`ItemModel` — 13 references)
- `id` (`ItemModel` — 185 references)
- `name` (`ItemModel` — 124 references)
- `description` (`ItemModel` — 35 references)
- `image_full_url` (`ItemModel` — 80 references)
- `category_id` (`ItemModel` — 4 references)
- `price` (`ItemModel` — 31 references)
- `tax` (`ItemModel` — 7 references)
- `discount` (`ItemModel` — 44 references)
- `discount_type` (`ItemModel` — 40 references)
- `available_time_starts` (`ItemModel` — 10 references)
- `available_time_ends` (`ItemModel` — 9 references)
- `store_id` (`ItemModel` — 39 references)
- `store_name` (`ItemModel` — 17 references)
- `zone_id` (`ItemModel` — 35 references)
- `store_discount` (`ItemModel` — 20 references)
- `schedule_order` (`ItemModel` — 8 references)
- `avg_rating` (`ItemModel` — 32 references)
- `rating_count` (`ItemModel` — 28 references)
- `module_id` (`ItemModel` — 45 references)
- `module_type` (`ItemModel` — 57 references)
- `veg` (`ItemModel` — 11 references)
- `stock` (`ItemModel` — 19 references)
- `unit_type` (`ItemModel` — 16 references)
- `available_date_starts` (`ItemModel` — 6 references)
- `organic` (`ItemModel` — 3 references)
- `maximum_cart_quantity` (`ItemModel` — 7 references)
- `flash_sale` (`ItemModel` — 3 references)
- `halal_tag_status` (`ItemModel` — 9 references)
- `is_halal` (`ItemModel` — 9 references)
- `is_prescription_required` (`ItemModel` — 6 references)
- `nutritions_name` (`ItemModel` — 3 references)
- *...and 103 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `pos_system` (`StoreModel.posSystem`)
- `attributes` (`StoreModel.attributes`)
- `tax_type` (`StoreModel.taxType`)
- `unit_id` (`StoreModel.unitId`)
- `recommended` (`StoreModel.recommended`)
- `maximum_cart_quantity` (`StoreModel.maximumCartQuantity`)
- `is_approved` (`StoreModel.isApproved`)
- `expiry_date` (`StoreModel.expiryDate`)
- `total_package_renewed` (`StoreModel.totalPackageRenewed`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 9 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 9/152 fields (5.9%). Exact byte reduction requires live response measurement.

---

## categoryStoreUri

**API Name:** `categoryStoreUri`
**Endpoint:** `/api/v1/categories/stores/`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 152 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`CategoryModel` — 186 references)
- `name` (`CategoryModel` — 125 references)
- `parent_id` (`CategoryModel` — 2 references)
- `position` (`CategoryModel` — 37 references)
- `created_at` (`CategoryModel` — 49 references)
- `updated_at` (`CategoryModel` — 39 references)
- `image_full_url` (`CategoryModel` — 81 references)
- `total_size` (`ItemModel` — 33 references)
- `limit` (`ItemModel` — 13 references)
- `id` (`ItemModel` — 185 references)
- `name` (`ItemModel` — 124 references)
- `description` (`ItemModel` — 35 references)
- `image_full_url` (`ItemModel` — 80 references)
- `category_id` (`ItemModel` — 4 references)
- `price` (`ItemModel` — 31 references)
- `tax` (`ItemModel` — 7 references)
- `discount` (`ItemModel` — 44 references)
- `discount_type` (`ItemModel` — 40 references)
- `available_time_starts` (`ItemModel` — 10 references)
- `available_time_ends` (`ItemModel` — 9 references)
- `store_id` (`ItemModel` — 39 references)
- `store_name` (`ItemModel` — 17 references)
- `zone_id` (`ItemModel` — 35 references)
- `store_discount` (`ItemModel` — 20 references)
- `schedule_order` (`ItemModel` — 8 references)
- `avg_rating` (`ItemModel` — 32 references)
- `rating_count` (`ItemModel` — 28 references)
- `module_id` (`ItemModel` — 45 references)
- `module_type` (`ItemModel` — 57 references)
- `veg` (`ItemModel` — 11 references)
- `stock` (`ItemModel` — 19 references)
- `unit_type` (`ItemModel` — 16 references)
- `available_date_starts` (`ItemModel` — 6 references)
- `organic` (`ItemModel` — 3 references)
- `maximum_cart_quantity` (`ItemModel` — 7 references)
- `flash_sale` (`ItemModel` — 3 references)
- `halal_tag_status` (`ItemModel` — 9 references)
- `is_halal` (`ItemModel` — 9 references)
- `is_prescription_required` (`ItemModel` — 6 references)
- `nutritions_name` (`ItemModel` — 3 references)
- *...and 103 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `pos_system` (`StoreModel.posSystem`)
- `attributes` (`StoreModel.attributes`)
- `tax_type` (`StoreModel.taxType`)
- `unit_id` (`StoreModel.unitId`)
- `recommended` (`StoreModel.recommended`)
- `maximum_cart_quantity` (`StoreModel.maximumCartQuantity`)
- `is_approved` (`StoreModel.isApproved`)
- `expiry_date` (`StoreModel.expiryDate`)
- `total_package_renewed` (`StoreModel.totalPackageRenewed`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 9 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 9/152 fields (5.9%). Exact byte reduction requires live response measurement.

---

## configUri

**API Name:** `configUri`
**Endpoint:** `/api/v1/config`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 72 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`AddressModel` — 185 references)
- `address_type` (`AddressModel` — 16 references)
- `contact_person_number` (`AddressModel` — 16 references)
- `address` (`AddressModel` — 44 references)
- `additional_address` (`AddressModel` — 3 references)
- `latitude` (`AddressModel` — 47 references)
- `longitude` (`AddressModel` — 47 references)
- `zone_ids` (`AddressModel` — 30 references)
- `_method` (`AddressModel` — 5 references)
- `contact_person_name` (`AddressModel` — 14 references)
- `road` (`AddressModel` — 9 references)
- `house` (`AddressModel` — 11 references)
- `floor` (`AddressModel` — 15 references)
- `area_ids` (`AddressModel` — 6 references)
- `contact_person_email` (`AddressModel` — 33 references)
- `fixed_header_title` (`LandingModel` — 1 references)
- `fixed_header_sub_title` (`LandingModel` — 1 references)
- `fixed_header_image_full_url` (`LandingModel` — 1 references)
- `fixed_module_title` (`LandingModel` — 1 references)
- `fixed_module_sub_title` (`LandingModel` — 1 references)
- `fixed_location_title` (`LandingModel` — 1 references)
- `join_seller_title` (`LandingModel` — 1 references)
- `join_seller_sub_title` (`LandingModel` — 1 references)
- `join_seller_button_name` (`LandingModel` — 1 references)
- `join_delivery_man_title` (`LandingModel` — 1 references)
- `join_delivery_man_sub_title` (`LandingModel` — 1 references)
- `join_delivery_man_button_name` (`LandingModel` — 1 references)
- `download_user_app_title` (`LandingModel` — 1 references)
- `download_user_app_sub_title` (`LandingModel` — 1 references)
- `download_user_app_image_full_url` (`LandingModel` — 1 references)
- `download_user_app_links` (`LandingModel` — 1 references)
- `available_zone_status` (`LandingModel` — 1 references)
- `available_zone_title` (`LandingModel` — 1 references)
- `available_zone_short_description` (`LandingModel` — 1 references)
- `available_zone_image_full_url` (`LandingModel` — 1 references)
- `join_seller_status` (`LandingModel` — 1 references)
- `join_delivery_man_status` (`LandingModel` — 1 references)
- `id` (`LandingModel` — 185 references)
- `title` (`LandingModel` — 72 references)
- `image_full_url` (`LandingModel` — 80 references)
- *...and 29 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `join_seller_button_url` (`LandingModel.joinSellerButtonUrl`)
- `join_delivery_man_button_url` (`LandingModel.joinDeliveryManButtonUrl`)
- `available_zone_image` (`LandingModel.availableZoneImage`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 3 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 3/72 fields (4.2%). Exact byte reduction requires live response measurement.

---

## trackUri

**API Name:** `trackUri`
**Endpoint:** `/api/v1/customer/order/track?order_id=`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 134 fields).

### 1. REQUIRED FIELDS – KEEP
- `total_size` (`CancellationData` — 33 references)
- `limit` (`CancellationData` — 13 references)
- `offset` (`CancellationData` — 48 references)
- `id` (`CancellationData` — 185 references)
- `reason` (`CancellationData` — 5 references)
- `user_type` (`CancellationData` — 2 references)
- `status` (`CancellationData` — 42 references)
- `created_at` (`CancellationData` — 48 references)
- `updated_at` (`CancellationData` — 38 references)
- `total_size` (`OrderCancellationBody` — 33 references)
- `limit` (`OrderCancellationBody` — 13 references)
- `offset` (`OrderCancellationBody` — 48 references)
- `id` (`OrderCancellationBody` — 185 references)
- `reason` (`OrderCancellationBody` — 5 references)
- `user_type` (`OrderCancellationBody` — 2 references)
- `status` (`OrderCancellationBody` — 42 references)
- `created_at` (`OrderCancellationBody` — 48 references)
- `updated_at` (`OrderCancellationBody` — 38 references)
- `id` (`OrderDetailsModel` — 185 references)
- `item_id` (`OrderDetailsModel` — 4 references)
- `order_id` (`OrderDetailsModel` — 22 references)
- `price` (`OrderDetailsModel` — 31 references)
- `item_details` (`OrderDetailsModel` — 4 references)
- `discount_type` (`OrderDetailsModel` — 40 references)
- `quantity` (`OrderDetailsModel` — 16 references)
- `created_at` (`OrderDetailsModel` — 48 references)
- `updated_at` (`OrderDetailsModel` — 38 references)
- `item_campaign_id` (`OrderDetailsModel` — 2 references)
- `image_full_url` (`OrderDetailsModel` — 80 references)
- `is_guest` (`OrderDetailsModel` — 3 references)
- `name` (`OrderDetailsModel` — 124 references)
- `total_size` (`PaginatedOrderModel` — 33 references)
- `limit` (`PaginatedOrderModel` — 13 references)
- `id` (`PaginatedOrderModel` — 185 references)
- `user_id` (`PaginatedOrderModel` — 8 references)
- `order_amount` (`PaginatedOrderModel` — 9 references)
- `coupon_discount_amount` (`PaginatedOrderModel` — 1 references)
- `payment_status` (`PaginatedOrderModel` — 6 references)
- `order_status` (`PaginatedOrderModel` — 12 references)
- `total_tax_amount` (`PaginatedOrderModel` — 1 references)
- *...and 80 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `discount_on_item` (`OrderDetailsModel.discountOnItem`)
- `tax_amount` (`OrderDetailsModel.taxAmount`)
- `variant` (`OrderDetailsModel.variant`)
- `total_add_on_price` (`OrderDetailsModel.totalAddOnPrice`)
- `coupon_discount_title` (`PaginatedOrderModel.couponDiscountTitle`)
- `coupon_code` (`PaginatedOrderModel.couponCode`)
- `canceled` (`PaginatedOrderModel.canceled`)
- `refund_requested` (`PaginatedOrderModel.refundRequested`)
- `refunded` (`PaginatedOrderModel.refunded`)
- `failed` (`PaginatedOrderModel.failed`)
- `refund_cancellation_note` (`PaginatedOrderModel.refundCancellationNote`)
- `refund_customer_note` (`PaginatedOrderModel.refundCustomerNote`)
- `processing_time` (`PaginatedOrderModel.processingTime`)
- `available` (`PaginatedOrderModel.available`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 14 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 14/134 fields (10.4%). Exact byte reduction requires live response measurement.

---

## registerUri

**API Name:** `registerUri`
**Endpoint:** `/api/v1/auth/sign-up`
**HTTP Method:** `POST`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 35 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`AddressModel` — 185 references)
- `address_type` (`AddressModel` — 16 references)
- `contact_person_number` (`AddressModel` — 16 references)
- `address` (`AddressModel` — 44 references)
- `additional_address` (`AddressModel` — 3 references)
- `latitude` (`AddressModel` — 47 references)
- `longitude` (`AddressModel` — 47 references)
- `zone_ids` (`AddressModel` — 30 references)
- `_method` (`AddressModel` — 5 references)
- `contact_person_name` (`AddressModel` — 14 references)
- `road` (`AddressModel` — 9 references)
- `house` (`AddressModel` — 11 references)
- `floor` (`AddressModel` — 15 references)
- `area_ids` (`AddressModel` — 6 references)
- `contact_person_email` (`AddressModel` — 33 references)
- `f_name` (`SignUpBodyModel` — 23 references)
- `l_name` (`SignUpBodyModel` — 23 references)
- `phone` (`SignUpBodyModel` — 45 references)
- `email` (`SignUpBodyModel` — 35 references)
- `password` (`SignUpBodyModel` — 6 references)
- `ref_code` (`SignUpBodyModel` — 2 references)
- `cm_firebase_token` (`SignUpBodyModel` — 1 references)
- `guest_id` (`SignUpBodyModel` — 10 references)
- `name` (`SignUpBodyModel` — 124 references)
- `email` (`SocialLogInBody` — 35 references)
- `token` (`SocialLogInBody` — 17 references)
- `medium` (`SocialLogInBody` — 2 references)
- `phone` (`SocialLogInBody` — 45 references)
- `cm_firebase_token` (`SocialLogInBody` — 1 references)
- `access_token` (`SocialLogInBody` — 1 references)
- `login_type` (`SocialLogInBody` — 6 references)
- `verified` (`SocialLogInBody` — 1 references)
- `guest_id` (`SocialLogInBody` — 10 references)
- `platform` (`SocialLogInBody` — 1 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `unique_id` (`SocialLogInBody.uniqueId`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 1 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 1/35 fields (2.9%). Exact byte reduction requires live response measurement.

---

## loginUri

**API Name:** `loginUri`
**Endpoint:** `/api/v1/auth/login`
**HTTP Method:** `POST`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 35 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`AddressModel` — 185 references)
- `address_type` (`AddressModel` — 16 references)
- `contact_person_number` (`AddressModel` — 16 references)
- `address` (`AddressModel` — 44 references)
- `additional_address` (`AddressModel` — 3 references)
- `latitude` (`AddressModel` — 47 references)
- `longitude` (`AddressModel` — 47 references)
- `zone_ids` (`AddressModel` — 30 references)
- `_method` (`AddressModel` — 5 references)
- `contact_person_name` (`AddressModel` — 14 references)
- `road` (`AddressModel` — 9 references)
- `house` (`AddressModel` — 11 references)
- `floor` (`AddressModel` — 15 references)
- `area_ids` (`AddressModel` — 6 references)
- `contact_person_email` (`AddressModel` — 33 references)
- `f_name` (`SignUpBodyModel` — 23 references)
- `l_name` (`SignUpBodyModel` — 23 references)
- `phone` (`SignUpBodyModel` — 45 references)
- `email` (`SignUpBodyModel` — 35 references)
- `password` (`SignUpBodyModel` — 6 references)
- `ref_code` (`SignUpBodyModel` — 2 references)
- `cm_firebase_token` (`SignUpBodyModel` — 1 references)
- `guest_id` (`SignUpBodyModel` — 10 references)
- `name` (`SignUpBodyModel` — 124 references)
- `email` (`SocialLogInBody` — 35 references)
- `token` (`SocialLogInBody` — 17 references)
- `medium` (`SocialLogInBody` — 2 references)
- `phone` (`SocialLogInBody` — 45 references)
- `cm_firebase_token` (`SocialLogInBody` — 1 references)
- `access_token` (`SocialLogInBody` — 1 references)
- `login_type` (`SocialLogInBody` — 6 references)
- `verified` (`SocialLogInBody` — 1 references)
- `guest_id` (`SocialLogInBody` — 10 references)
- `platform` (`SocialLogInBody` — 1 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `unique_id` (`SocialLogInBody.uniqueId`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 1 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 1/35 fields (2.9%). Exact byte reduction requires live response measurement.

---

## tokenUri

**API Name:** `tokenUri`
**Endpoint:** `/api/v1/customer/cm-firebase-token`
**HTTP Method:** `POST`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 35 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`AddressModel` — 185 references)
- `address_type` (`AddressModel` — 16 references)
- `contact_person_number` (`AddressModel` — 16 references)
- `address` (`AddressModel` — 44 references)
- `additional_address` (`AddressModel` — 3 references)
- `latitude` (`AddressModel` — 47 references)
- `longitude` (`AddressModel` — 47 references)
- `zone_ids` (`AddressModel` — 30 references)
- `_method` (`AddressModel` — 5 references)
- `contact_person_name` (`AddressModel` — 14 references)
- `road` (`AddressModel` — 9 references)
- `house` (`AddressModel` — 11 references)
- `floor` (`AddressModel` — 15 references)
- `area_ids` (`AddressModel` — 6 references)
- `contact_person_email` (`AddressModel` — 33 references)
- `f_name` (`SignUpBodyModel` — 23 references)
- `l_name` (`SignUpBodyModel` — 23 references)
- `phone` (`SignUpBodyModel` — 45 references)
- `email` (`SignUpBodyModel` — 35 references)
- `password` (`SignUpBodyModel` — 6 references)
- `ref_code` (`SignUpBodyModel` — 2 references)
- `cm_firebase_token` (`SignUpBodyModel` — 1 references)
- `guest_id` (`SignUpBodyModel` — 10 references)
- `name` (`SignUpBodyModel` — 124 references)
- `email` (`SocialLogInBody` — 35 references)
- `token` (`SocialLogInBody` — 17 references)
- `medium` (`SocialLogInBody` — 2 references)
- `phone` (`SocialLogInBody` — 45 references)
- `cm_firebase_token` (`SocialLogInBody` — 1 references)
- `access_token` (`SocialLogInBody` — 1 references)
- `login_type` (`SocialLogInBody` — 6 references)
- `verified` (`SocialLogInBody` — 1 references)
- `guest_id` (`SocialLogInBody` — 10 references)
- `platform` (`SocialLogInBody` — 1 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `unique_id` (`SocialLogInBody.uniqueId`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 1 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 1/35 fields (2.9%). Exact byte reduction requires live response measurement.

---

## placeOrderUri

**API Name:** `placeOrderUri`
**Endpoint:** `/api/v1/customer/order/place`
**HTTP Method:** `POST (Multipart)`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 52 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`OfflineMethodModel` — 185 references)
- `method_name` (`OfflineMethodModel` — 3 references)
- `status` (`OfflineMethodModel` — 42 references)
- `created_at` (`OfflineMethodModel` — 48 references)
- `updated_at` (`OfflineMethodModel` — 38 references)
- `input_name` (`OfflineMethodModel` — 3 references)
- `input_data` (`OfflineMethodModel` — 3 references)
- `customer_input` (`OfflineMethodModel` — 1 references)
- `customer_placeholder` (`OfflineMethodModel` — 1 references)
- `is_required` (`OfflineMethodModel` — 1 references)
- `order_type` (`PlaceOrderBodyModel` — 19 references)
- `payment_method` (`PlaceOrderBodyModel` — 8 references)
- `order_note` (`PlaceOrderBodyModel` — 2 references)
- `coupon_code` (`PlaceOrderBodyModel` — 1 references)
- `store_id` (`PlaceOrderBodyModel` — 40 references)
- `schedule_at` (`PlaceOrderBodyModel` — 4 references)
- `address` (`PlaceOrderBodyModel` — 45 references)
- `receiver_details` (`PlaceOrderBodyModel` — 6 references)
- `latitude` (`PlaceOrderBodyModel` — 48 references)
- `longitude` (`PlaceOrderBodyModel` — 48 references)
- `contact_person_name` (`PlaceOrderBodyModel` — 15 references)
- `contact_person_number` (`PlaceOrderBodyModel` — 17 references)
- `address_type` (`PlaceOrderBodyModel` — 17 references)
- `charge_payer` (`PlaceOrderBodyModel` — 2 references)
- `road` (`PlaceOrderBodyModel` — 10 references)
- `apartment` (`PlaceOrderBodyModel` — 12 references)
- `floor` (`PlaceOrderBodyModel` — 16 references)
- `dm_tips` (`PlaceOrderBodyModel` — 3 references)
- `unavailable_item_note` (`PlaceOrderBodyModel` — 2 references)
- `delivery_instruction` (`PlaceOrderBodyModel` — 2 references)
- `cutlery` (`PlaceOrderBodyModel` — 4 references)
- `guest_id` (`PlaceOrderBodyModel` — 11 references)
- `extra_packaging_amount` (`PlaceOrderBodyModel` — 7 references)
- `password` (`PlaceOrderBodyModel` — 7 references)
- `item_id` (`PlaceOrderBodyModel` — 5 references)
- `item_campaign_id` (`PlaceOrderBodyModel` — 3 references)
- `price` (`PlaceOrderBodyModel` — 32 references)
- `variant` (`PlaceOrderBodyModel` — 1 references)
- `quantity` (`PlaceOrderBodyModel` — 17 references)
- `add_on_ids` (`PlaceOrderBodyModel` — 5 references)
- *...and 6 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `sender_zone_id` (`PlaceOrderBodyModel.senderZoneId`)
- `parcel_category_id` (`PlaceOrderBodyModel.parcelCategoryId`)
- `partial_payment` (`PlaceOrderBodyModel.partialPayment`)
- `contact_person_email` (`PlaceOrderBodyModel.guestEmail`)
- `create_new_user` (`PlaceOrderBodyModel.createNewUser`)
- `cart_id` (`PlaceOrderBodyModel.cartId`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 6 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 6/52 fields (11.5%). Exact byte reduction requires live response measurement.

---

## placePrescriptionOrderUri

**API Name:** `placePrescriptionOrderUri`
**Endpoint:** `/api/v1/customer/order/prescription/place`
**HTTP Method:** `POST (Multipart)`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 52 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`OfflineMethodModel` — 185 references)
- `method_name` (`OfflineMethodModel` — 3 references)
- `status` (`OfflineMethodModel` — 42 references)
- `created_at` (`OfflineMethodModel` — 48 references)
- `updated_at` (`OfflineMethodModel` — 38 references)
- `input_name` (`OfflineMethodModel` — 3 references)
- `input_data` (`OfflineMethodModel` — 3 references)
- `customer_input` (`OfflineMethodModel` — 1 references)
- `customer_placeholder` (`OfflineMethodModel` — 1 references)
- `is_required` (`OfflineMethodModel` — 1 references)
- `order_type` (`PlaceOrderBodyModel` — 19 references)
- `payment_method` (`PlaceOrderBodyModel` — 8 references)
- `order_note` (`PlaceOrderBodyModel` — 2 references)
- `coupon_code` (`PlaceOrderBodyModel` — 1 references)
- `store_id` (`PlaceOrderBodyModel` — 40 references)
- `schedule_at` (`PlaceOrderBodyModel` — 4 references)
- `address` (`PlaceOrderBodyModel` — 45 references)
- `receiver_details` (`PlaceOrderBodyModel` — 6 references)
- `latitude` (`PlaceOrderBodyModel` — 48 references)
- `longitude` (`PlaceOrderBodyModel` — 48 references)
- `contact_person_name` (`PlaceOrderBodyModel` — 15 references)
- `contact_person_number` (`PlaceOrderBodyModel` — 17 references)
- `address_type` (`PlaceOrderBodyModel` — 17 references)
- `charge_payer` (`PlaceOrderBodyModel` — 2 references)
- `road` (`PlaceOrderBodyModel` — 10 references)
- `apartment` (`PlaceOrderBodyModel` — 12 references)
- `floor` (`PlaceOrderBodyModel` — 16 references)
- `dm_tips` (`PlaceOrderBodyModel` — 3 references)
- `unavailable_item_note` (`PlaceOrderBodyModel` — 2 references)
- `delivery_instruction` (`PlaceOrderBodyModel` — 2 references)
- `cutlery` (`PlaceOrderBodyModel` — 4 references)
- `guest_id` (`PlaceOrderBodyModel` — 11 references)
- `extra_packaging_amount` (`PlaceOrderBodyModel` — 7 references)
- `password` (`PlaceOrderBodyModel` — 7 references)
- `item_id` (`PlaceOrderBodyModel` — 5 references)
- `item_campaign_id` (`PlaceOrderBodyModel` — 3 references)
- `price` (`PlaceOrderBodyModel` — 32 references)
- `variant` (`PlaceOrderBodyModel` — 1 references)
- `quantity` (`PlaceOrderBodyModel` — 17 references)
- `add_on_ids` (`PlaceOrderBodyModel` — 5 references)
- *...and 6 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `sender_zone_id` (`PlaceOrderBodyModel.senderZoneId`)
- `parcel_category_id` (`PlaceOrderBodyModel.parcelCategoryId`)
- `partial_payment` (`PlaceOrderBodyModel.partialPayment`)
- `contact_person_email` (`PlaceOrderBodyModel.guestEmail`)
- `create_new_user` (`PlaceOrderBodyModel.createNewUser`)
- `cart_id` (`PlaceOrderBodyModel.cartId`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 6 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 6/52 fields (11.5%). Exact byte reduction requires live response measurement.

---

## zoneUri

**API Name:** `zoneUri`
**Endpoint:** `/api/v1/config/get-zone-id`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 75 fields).

### 1. REQUIRED FIELDS – KEEP
- `result` (`Location` — 1 references)
- `status` (`Location` — 42 references)
- `formatted_address` (`Location` — 1 references)
- `geometry` (`Location` — 1 references)
- `icon` (`Location` — 31 references)
- `name` (`Location` — 124 references)
- `place_id` (`Location` — 3 references)
- `reference` (`Location` — 3 references)
- `types` (`Location` — 1 references)
- `url` (`Location` — 7 references)
- `location` (`Location` — 11 references)
- `lat` (`Location` — 14 references)
- `lng` (`Location` — 14 references)
- `northeast` (`Location` — 3 references)
- `southwest` (`Location` — 3 references)
- `height` (`Location` — 65 references)
- `width` (`Location` — 112 references)
- `id` (`ZoneData` — 185 references)
- `status` (`ZoneData` — 42 references)
- `cash_on_delivery` (`ZoneData` — 8 references)
- `digital_payment` (`ZoneData` — 8 references)
- `offline_payment` (`ZoneData` — 7 references)
- `increased_delivery_fee` (`ZoneData` — 4 references)
- `increased_delivery_fee_status` (`ZoneData` — 5 references)
- `increase_delivery_charge_message` (`ZoneData` — 1 references)
- `module_name` (`ZoneData` — 12 references)
- `module_type` (`ZoneData` — 57 references)
- `thumbnail` (`ZoneData` — 4 references)
- `stores_count` (`ZoneData` — 5 references)
- `created_at` (`ZoneData` — 48 references)
- `updated_at` (`ZoneData` — 38 references)
- `icon` (`ZoneData` — 31 references)
- `theme_id` (`ZoneData` — 5 references)
- `description` (`ZoneData` — 35 references)
- `all_zone_service` (`ZoneData` — 3 references)
- `pivot` (`ZoneData` — 10 references)
- `zone_id` (`ZoneData` — 35 references)
- `module_id` (`ZoneData` — 45 references)
- `per_km_shipping_charge` (`ZoneData` — 8 references)
- `minimum_shipping_charge` (`ZoneData` — 8 references)
- *...and 25 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `adr_address` (`Location.adrAddress`)
- `icon_background_color` (`Location.iconBackgroundColor`)
- `icon_mask_base_uri` (`Location.iconMaskBaseUri`)
- `utc_offset` (`Location.utcOffset`)
- `website` (`Location.website`)
- `long_name` (`Location.longName`)
- `short_name` (`Location.shortName`)
- `viewport` (`Location.viewport`)
- `html_attributions` (`Location.htmlAttributions`)
- `photo_reference` (`Location.photoReference`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 10 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 10/75 fields (13.3%). Exact byte reduction requires live response measurement.

---

## checkZoneUri

**API Name:** `checkZoneUri`
**Endpoint:** `/api/v1/zone/check`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 56 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`PackageModel` — 185 references)
- `package_name` (`PackageModel` — 1 references)
- `price` (`PackageModel` — 31 references)
- `validity` (`PackageModel` — 3 references)
- `max_order` (`PackageModel` — 2 references)
- `max_product` (`PackageModel` — 2 references)
- `pos` (`PackageModel` — 2 references)
- `mobile_app` (`PackageModel` — 2 references)
- `chat` (`PackageModel` — 7 references)
- `review` (`PackageModel` — 4 references)
- `self_delivery` (`PackageModel` — 2 references)
- `status` (`PackageModel` — 42 references)
- `created_at` (`PackageModel` — 48 references)
- `updated_at` (`PackageModel` — 38 references)
- `colour` (`PackageModel` — 131 references)
- `tax` (`StoreBodyModel` — 7 references)
- `lat` (`StoreBodyModel` — 14 references)
- `lng` (`StoreBodyModel` — 14 references)
- `f_name` (`StoreBodyModel` — 23 references)
- `l_name` (`StoreBodyModel` — 23 references)
- `phone` (`StoreBodyModel` — 45 references)
- `email` (`StoreBodyModel` — 35 references)
- `password` (`StoreBodyModel` — 6 references)
- `zone_id` (`StoreBodyModel` — 35 references)
- `module_id` (`StoreBodyModel` — 45 references)
- `business_plan` (`StoreBodyModel` — 1 references)
- `package_id` (`StoreBodyModel` — 4 references)
- `type` (`StoreBodyModel` — 43 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `default` (`PackageModel.def`)
- `translation` (`StoreBodyModel.translation`)
- `min_delivery_time` (`StoreBodyModel.minDeliveryTime`)
- `max_delivery_time` (`StoreBodyModel.maxDeliveryTime`)
- `iban` (`StoreBodyModel.iban`)
- `delivery_time_type` (`StoreBodyModel.deliveryTimeType`)
- `pickup_zone_id` (`StoreBodyModel.pickUpZoneIds`)
- `national_address` (`StoreBodyModel.nationalAddress`)
- `cr_number` (`StoreBodyModel.crNumber`)
- `organisation_id_number` (`StoreBodyModel.organisationId`)
- `vat_included` (`StoreBodyModel.isVatIncluded`)
- `management_contact_no` (`StoreBodyModel.mgmtContact`)
- `management_email` (`StoreBodyModel.mgmtEmail`)
- `management_contact_no_marketing` (`StoreBodyModel.mgmtContactMarketing`)
- `management_email_marketing` (`StoreBodyModel.mgmtEmailMarketing`)
- `number_of_branches` (`StoreBodyModel.numberOfBranches`)
- `branch_name` (`StoreBodyModel.branchName`)
- `branch_google_map_location` (`StoreBodyModel.branchLocation`)
- `branch_coordinates` (`StoreBodyModel.branchCoordinates`)
- `branch_contact` (`StoreBodyModel.branchContact`)
- `bank_name` (`StoreBodyModel.bankName`)
- `beneficiary_name` (`StoreBodyModel.beneficiaryName`)
- `accounting_finance_email` (`StoreBodyModel.accountingEmail`)
- `owner_contact_email` (`StoreBodyModel.ownerContactEmail`)
- `manager_name` (`StoreBodyModel.managerName`)
- `manager_contact_no` (`StoreBodyModel.managerContact`)
- `manager_contact_email` (`StoreBodyModel.managerEmail`)
- `account_vat` (`StoreBodyModel.vatNumber`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 28 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 28/56 fields (50.0%). Exact byte reduction requires live response measurement.

---

## customerInfoUri

**API Name:** `customerInfoUri`
**Endpoint:** `/api/v1/customer/info`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 32 fields).

### 1. REQUIRED FIELDS – KEEP
- `verification_on` (`UpdateProfileResponseModel` — 3 references)
- `verification_medium` (`UpdateProfileResponseModel` — 2 references)
- `message` (`UpdateProfileResponseModel` — 48 references)
- `name` (`UpdateUserModel` — 124 references)
- `email` (`UpdateUserModel` — 35 references)
- `phone` (`UpdateUserModel` — 45 references)
- `otp` (`UpdateUserModel` — 13 references)
- `session_info` (`UpdateUserModel` — 1 references)
- `verification_on` (`UpdateUserModel` — 3 references)
- `verification_medium` (`UpdateUserModel` — 2 references)
- `id` (`UserInfoModel` — 185 references)
- `f_name` (`UserInfoModel` — 23 references)
- `l_name` (`UserInfoModel` — 23 references)
- `email` (`UserInfoModel` — 35 references)
- `image_full_url` (`UserInfoModel` — 80 references)
- `phone` (`UserInfoModel` — 45 references)
- `created_at` (`UserInfoModel` — 48 references)
- `password` (`UserInfoModel` — 6 references)
- `order_count` (`UserInfoModel` — 3 references)
- `wallet_balance` (`UserInfoModel` — 11 references)
- `loyalty_point` (`UserInfoModel` — 6 references)
- `ref_code` (`UserInfoModel` — 2 references)
- `userinfo` (`UserInfoModel` — 7 references)
- `is_valid_for_discount` (`UserInfoModel` — 4 references)
- `discount_amount` (`UserInfoModel` — 3 references)
- `discount_amount_type` (`UserInfoModel` — 1 references)
- `validity` (`UserInfoModel` — 3 references)
- `is_phone_verified` (`UserInfoModel` — 7 references)
- `is_email_verified` (`UserInfoModel` — 6 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `button_type` (`UpdateUserModel.buttonType`)
- `member_since_days` (`UserInfoModel.memberSinceDays`)
- `social_id` (`UserInfoModel.socialId`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 3 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 3/32 fields (9.4%). Exact byte reduction requires live response measurement.

---

## runningOrderListUri

**API Name:** `runningOrderListUri`
**Endpoint:** `/api/v1/customer/order/running-orders`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 134 fields).

### 1. REQUIRED FIELDS – KEEP
- `total_size` (`CancellationData` — 33 references)
- `limit` (`CancellationData` — 13 references)
- `offset` (`CancellationData` — 48 references)
- `id` (`CancellationData` — 185 references)
- `reason` (`CancellationData` — 5 references)
- `user_type` (`CancellationData` — 2 references)
- `status` (`CancellationData` — 42 references)
- `created_at` (`CancellationData` — 48 references)
- `updated_at` (`CancellationData` — 38 references)
- `total_size` (`OrderCancellationBody` — 33 references)
- `limit` (`OrderCancellationBody` — 13 references)
- `offset` (`OrderCancellationBody` — 48 references)
- `id` (`OrderCancellationBody` — 185 references)
- `reason` (`OrderCancellationBody` — 5 references)
- `user_type` (`OrderCancellationBody` — 2 references)
- `status` (`OrderCancellationBody` — 42 references)
- `created_at` (`OrderCancellationBody` — 48 references)
- `updated_at` (`OrderCancellationBody` — 38 references)
- `id` (`OrderDetailsModel` — 185 references)
- `item_id` (`OrderDetailsModel` — 4 references)
- `order_id` (`OrderDetailsModel` — 22 references)
- `price` (`OrderDetailsModel` — 31 references)
- `item_details` (`OrderDetailsModel` — 4 references)
- `discount_type` (`OrderDetailsModel` — 40 references)
- `quantity` (`OrderDetailsModel` — 16 references)
- `created_at` (`OrderDetailsModel` — 48 references)
- `updated_at` (`OrderDetailsModel` — 38 references)
- `item_campaign_id` (`OrderDetailsModel` — 2 references)
- `image_full_url` (`OrderDetailsModel` — 80 references)
- `is_guest` (`OrderDetailsModel` — 3 references)
- `name` (`OrderDetailsModel` — 124 references)
- `total_size` (`PaginatedOrderModel` — 33 references)
- `limit` (`PaginatedOrderModel` — 13 references)
- `id` (`PaginatedOrderModel` — 185 references)
- `user_id` (`PaginatedOrderModel` — 8 references)
- `order_amount` (`PaginatedOrderModel` — 9 references)
- `coupon_discount_amount` (`PaginatedOrderModel` — 1 references)
- `payment_status` (`PaginatedOrderModel` — 6 references)
- `order_status` (`PaginatedOrderModel` — 12 references)
- `total_tax_amount` (`PaginatedOrderModel` — 1 references)
- *...and 80 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `discount_on_item` (`OrderDetailsModel.discountOnItem`)
- `tax_amount` (`OrderDetailsModel.taxAmount`)
- `variant` (`OrderDetailsModel.variant`)
- `total_add_on_price` (`OrderDetailsModel.totalAddOnPrice`)
- `coupon_discount_title` (`PaginatedOrderModel.couponDiscountTitle`)
- `coupon_code` (`PaginatedOrderModel.couponCode`)
- `canceled` (`PaginatedOrderModel.canceled`)
- `refund_requested` (`PaginatedOrderModel.refundRequested`)
- `refunded` (`PaginatedOrderModel.refunded`)
- `failed` (`PaginatedOrderModel.failed`)
- `refund_cancellation_note` (`PaginatedOrderModel.refundCancellationNote`)
- `refund_customer_note` (`PaginatedOrderModel.refundCustomerNote`)
- `processing_time` (`PaginatedOrderModel.processingTime`)
- `available` (`PaginatedOrderModel.available`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 14 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 14/134 fields (10.4%). Exact byte reduction requires live response measurement.

---

## historyOrderListUri

**API Name:** `historyOrderListUri`
**Endpoint:** `/api/v1/customer/order/list`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 134 fields).

### 1. REQUIRED FIELDS – KEEP
- `total_size` (`CancellationData` — 33 references)
- `limit` (`CancellationData` — 13 references)
- `offset` (`CancellationData` — 48 references)
- `id` (`CancellationData` — 185 references)
- `reason` (`CancellationData` — 5 references)
- `user_type` (`CancellationData` — 2 references)
- `status` (`CancellationData` — 42 references)
- `created_at` (`CancellationData` — 48 references)
- `updated_at` (`CancellationData` — 38 references)
- `total_size` (`OrderCancellationBody` — 33 references)
- `limit` (`OrderCancellationBody` — 13 references)
- `offset` (`OrderCancellationBody` — 48 references)
- `id` (`OrderCancellationBody` — 185 references)
- `reason` (`OrderCancellationBody` — 5 references)
- `user_type` (`OrderCancellationBody` — 2 references)
- `status` (`OrderCancellationBody` — 42 references)
- `created_at` (`OrderCancellationBody` — 48 references)
- `updated_at` (`OrderCancellationBody` — 38 references)
- `id` (`OrderDetailsModel` — 185 references)
- `item_id` (`OrderDetailsModel` — 4 references)
- `order_id` (`OrderDetailsModel` — 22 references)
- `price` (`OrderDetailsModel` — 31 references)
- `item_details` (`OrderDetailsModel` — 4 references)
- `discount_type` (`OrderDetailsModel` — 40 references)
- `quantity` (`OrderDetailsModel` — 16 references)
- `created_at` (`OrderDetailsModel` — 48 references)
- `updated_at` (`OrderDetailsModel` — 38 references)
- `item_campaign_id` (`OrderDetailsModel` — 2 references)
- `image_full_url` (`OrderDetailsModel` — 80 references)
- `is_guest` (`OrderDetailsModel` — 3 references)
- `name` (`OrderDetailsModel` — 124 references)
- `total_size` (`PaginatedOrderModel` — 33 references)
- `limit` (`PaginatedOrderModel` — 13 references)
- `id` (`PaginatedOrderModel` — 185 references)
- `user_id` (`PaginatedOrderModel` — 8 references)
- `order_amount` (`PaginatedOrderModel` — 9 references)
- `coupon_discount_amount` (`PaginatedOrderModel` — 1 references)
- `payment_status` (`PaginatedOrderModel` — 6 references)
- `order_status` (`PaginatedOrderModel` — 12 references)
- `total_tax_amount` (`PaginatedOrderModel` — 1 references)
- *...and 80 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `discount_on_item` (`OrderDetailsModel.discountOnItem`)
- `tax_amount` (`OrderDetailsModel.taxAmount`)
- `variant` (`OrderDetailsModel.variant`)
- `total_add_on_price` (`OrderDetailsModel.totalAddOnPrice`)
- `coupon_discount_title` (`PaginatedOrderModel.couponDiscountTitle`)
- `coupon_code` (`PaginatedOrderModel.couponCode`)
- `canceled` (`PaginatedOrderModel.canceled`)
- `refund_requested` (`PaginatedOrderModel.refundRequested`)
- `refunded` (`PaginatedOrderModel.refunded`)
- `failed` (`PaginatedOrderModel.failed`)
- `refund_cancellation_note` (`PaginatedOrderModel.refundCancellationNote`)
- `refund_customer_note` (`PaginatedOrderModel.refundCustomerNote`)
- `processing_time` (`PaginatedOrderModel.processingTime`)
- `available` (`PaginatedOrderModel.available`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 14 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 14/134 fields (10.4%). Exact byte reduction requires live response measurement.

---

## orderCancelUri

**API Name:** `orderCancelUri`
**Endpoint:** `/api/v1/customer/order/cancel`
**HTTP Method:** `POST`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 134 fields).

### 1. REQUIRED FIELDS – KEEP
- `total_size` (`CancellationData` — 33 references)
- `limit` (`CancellationData` — 13 references)
- `offset` (`CancellationData` — 48 references)
- `id` (`CancellationData` — 185 references)
- `reason` (`CancellationData` — 5 references)
- `user_type` (`CancellationData` — 2 references)
- `status` (`CancellationData` — 42 references)
- `created_at` (`CancellationData` — 48 references)
- `updated_at` (`CancellationData` — 38 references)
- `total_size` (`OrderCancellationBody` — 33 references)
- `limit` (`OrderCancellationBody` — 13 references)
- `offset` (`OrderCancellationBody` — 48 references)
- `id` (`OrderCancellationBody` — 185 references)
- `reason` (`OrderCancellationBody` — 5 references)
- `user_type` (`OrderCancellationBody` — 2 references)
- `status` (`OrderCancellationBody` — 42 references)
- `created_at` (`OrderCancellationBody` — 48 references)
- `updated_at` (`OrderCancellationBody` — 38 references)
- `id` (`OrderDetailsModel` — 185 references)
- `item_id` (`OrderDetailsModel` — 4 references)
- `order_id` (`OrderDetailsModel` — 22 references)
- `price` (`OrderDetailsModel` — 31 references)
- `item_details` (`OrderDetailsModel` — 4 references)
- `discount_type` (`OrderDetailsModel` — 40 references)
- `quantity` (`OrderDetailsModel` — 16 references)
- `created_at` (`OrderDetailsModel` — 48 references)
- `updated_at` (`OrderDetailsModel` — 38 references)
- `item_campaign_id` (`OrderDetailsModel` — 2 references)
- `image_full_url` (`OrderDetailsModel` — 80 references)
- `is_guest` (`OrderDetailsModel` — 3 references)
- `name` (`OrderDetailsModel` — 124 references)
- `total_size` (`PaginatedOrderModel` — 33 references)
- `limit` (`PaginatedOrderModel` — 13 references)
- `id` (`PaginatedOrderModel` — 185 references)
- `user_id` (`PaginatedOrderModel` — 8 references)
- `order_amount` (`PaginatedOrderModel` — 9 references)
- `coupon_discount_amount` (`PaginatedOrderModel` — 1 references)
- `payment_status` (`PaginatedOrderModel` — 6 references)
- `order_status` (`PaginatedOrderModel` — 12 references)
- `total_tax_amount` (`PaginatedOrderModel` — 1 references)
- *...and 80 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `discount_on_item` (`OrderDetailsModel.discountOnItem`)
- `tax_amount` (`OrderDetailsModel.taxAmount`)
- `variant` (`OrderDetailsModel.variant`)
- `total_add_on_price` (`OrderDetailsModel.totalAddOnPrice`)
- `coupon_discount_title` (`PaginatedOrderModel.couponDiscountTitle`)
- `coupon_code` (`PaginatedOrderModel.couponCode`)
- `canceled` (`PaginatedOrderModel.canceled`)
- `refund_requested` (`PaginatedOrderModel.refundRequested`)
- `refunded` (`PaginatedOrderModel.refunded`)
- `failed` (`PaginatedOrderModel.failed`)
- `refund_cancellation_note` (`PaginatedOrderModel.refundCancellationNote`)
- `refund_customer_note` (`PaginatedOrderModel.refundCustomerNote`)
- `processing_time` (`PaginatedOrderModel.processingTime`)
- `available` (`PaginatedOrderModel.available`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 14 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 14/134 fields (10.4%). Exact byte reduction requires live response measurement.

---

## codSwitchUri

**API Name:** `codSwitchUri`
**Endpoint:** `/api/v1/customer/order/payment-method`
**HTTP Method:** `POST`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 134 fields).

### 1. REQUIRED FIELDS – KEEP
- `total_size` (`CancellationData` — 33 references)
- `limit` (`CancellationData` — 13 references)
- `offset` (`CancellationData` — 48 references)
- `id` (`CancellationData` — 185 references)
- `reason` (`CancellationData` — 5 references)
- `user_type` (`CancellationData` — 2 references)
- `status` (`CancellationData` — 42 references)
- `created_at` (`CancellationData` — 48 references)
- `updated_at` (`CancellationData` — 38 references)
- `total_size` (`OrderCancellationBody` — 33 references)
- `limit` (`OrderCancellationBody` — 13 references)
- `offset` (`OrderCancellationBody` — 48 references)
- `id` (`OrderCancellationBody` — 185 references)
- `reason` (`OrderCancellationBody` — 5 references)
- `user_type` (`OrderCancellationBody` — 2 references)
- `status` (`OrderCancellationBody` — 42 references)
- `created_at` (`OrderCancellationBody` — 48 references)
- `updated_at` (`OrderCancellationBody` — 38 references)
- `id` (`OrderDetailsModel` — 185 references)
- `item_id` (`OrderDetailsModel` — 4 references)
- `order_id` (`OrderDetailsModel` — 22 references)
- `price` (`OrderDetailsModel` — 31 references)
- `item_details` (`OrderDetailsModel` — 4 references)
- `discount_type` (`OrderDetailsModel` — 40 references)
- `quantity` (`OrderDetailsModel` — 16 references)
- `created_at` (`OrderDetailsModel` — 48 references)
- `updated_at` (`OrderDetailsModel` — 38 references)
- `item_campaign_id` (`OrderDetailsModel` — 2 references)
- `image_full_url` (`OrderDetailsModel` — 80 references)
- `is_guest` (`OrderDetailsModel` — 3 references)
- `name` (`OrderDetailsModel` — 124 references)
- `total_size` (`PaginatedOrderModel` — 33 references)
- `limit` (`PaginatedOrderModel` — 13 references)
- `id` (`PaginatedOrderModel` — 185 references)
- `user_id` (`PaginatedOrderModel` — 8 references)
- `order_amount` (`PaginatedOrderModel` — 9 references)
- `coupon_discount_amount` (`PaginatedOrderModel` — 1 references)
- `payment_status` (`PaginatedOrderModel` — 6 references)
- `order_status` (`PaginatedOrderModel` — 12 references)
- `total_tax_amount` (`PaginatedOrderModel` — 1 references)
- *...and 80 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `discount_on_item` (`OrderDetailsModel.discountOnItem`)
- `tax_amount` (`OrderDetailsModel.taxAmount`)
- `variant` (`OrderDetailsModel.variant`)
- `total_add_on_price` (`OrderDetailsModel.totalAddOnPrice`)
- `coupon_discount_title` (`PaginatedOrderModel.couponDiscountTitle`)
- `coupon_code` (`PaginatedOrderModel.couponCode`)
- `canceled` (`PaginatedOrderModel.canceled`)
- `refund_requested` (`PaginatedOrderModel.refundRequested`)
- `refunded` (`PaginatedOrderModel.refunded`)
- `failed` (`PaginatedOrderModel.failed`)
- `refund_cancellation_note` (`PaginatedOrderModel.refundCancellationNote`)
- `refund_customer_note` (`PaginatedOrderModel.refundCustomerNote`)
- `processing_time` (`PaginatedOrderModel.processingTime`)
- `available` (`PaginatedOrderModel.available`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 14 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 14/134 fields (10.4%). Exact byte reduction requires live response measurement.

---

## orderDetailsUri

**API Name:** `orderDetailsUri`
**Endpoint:** `/api/v1/customer/order/details?order_id=`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 134 fields).

### 1. REQUIRED FIELDS – KEEP
- `total_size` (`CancellationData` — 33 references)
- `limit` (`CancellationData` — 13 references)
- `offset` (`CancellationData` — 48 references)
- `id` (`CancellationData` — 185 references)
- `reason` (`CancellationData` — 5 references)
- `user_type` (`CancellationData` — 2 references)
- `status` (`CancellationData` — 42 references)
- `created_at` (`CancellationData` — 48 references)
- `updated_at` (`CancellationData` — 38 references)
- `total_size` (`OrderCancellationBody` — 33 references)
- `limit` (`OrderCancellationBody` — 13 references)
- `offset` (`OrderCancellationBody` — 48 references)
- `id` (`OrderCancellationBody` — 185 references)
- `reason` (`OrderCancellationBody` — 5 references)
- `user_type` (`OrderCancellationBody` — 2 references)
- `status` (`OrderCancellationBody` — 42 references)
- `created_at` (`OrderCancellationBody` — 48 references)
- `updated_at` (`OrderCancellationBody` — 38 references)
- `id` (`OrderDetailsModel` — 185 references)
- `item_id` (`OrderDetailsModel` — 4 references)
- `order_id` (`OrderDetailsModel` — 22 references)
- `price` (`OrderDetailsModel` — 31 references)
- `item_details` (`OrderDetailsModel` — 4 references)
- `discount_type` (`OrderDetailsModel` — 40 references)
- `quantity` (`OrderDetailsModel` — 16 references)
- `created_at` (`OrderDetailsModel` — 48 references)
- `updated_at` (`OrderDetailsModel` — 38 references)
- `item_campaign_id` (`OrderDetailsModel` — 2 references)
- `image_full_url` (`OrderDetailsModel` — 80 references)
- `is_guest` (`OrderDetailsModel` — 3 references)
- `name` (`OrderDetailsModel` — 124 references)
- `total_size` (`PaginatedOrderModel` — 33 references)
- `limit` (`PaginatedOrderModel` — 13 references)
- `id` (`PaginatedOrderModel` — 185 references)
- `user_id` (`PaginatedOrderModel` — 8 references)
- `order_amount` (`PaginatedOrderModel` — 9 references)
- `coupon_discount_amount` (`PaginatedOrderModel` — 1 references)
- `payment_status` (`PaginatedOrderModel` — 6 references)
- `order_status` (`PaginatedOrderModel` — 12 references)
- `total_tax_amount` (`PaginatedOrderModel` — 1 references)
- *...and 80 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `discount_on_item` (`OrderDetailsModel.discountOnItem`)
- `tax_amount` (`OrderDetailsModel.taxAmount`)
- `variant` (`OrderDetailsModel.variant`)
- `total_add_on_price` (`OrderDetailsModel.totalAddOnPrice`)
- `coupon_discount_title` (`PaginatedOrderModel.couponDiscountTitle`)
- `coupon_code` (`PaginatedOrderModel.couponCode`)
- `canceled` (`PaginatedOrderModel.canceled`)
- `refund_requested` (`PaginatedOrderModel.refundRequested`)
- `refunded` (`PaginatedOrderModel.refunded`)
- `failed` (`PaginatedOrderModel.failed`)
- `refund_cancellation_note` (`PaginatedOrderModel.refundCancellationNote`)
- `refund_customer_note` (`PaginatedOrderModel.refundCustomerNote`)
- `processing_time` (`PaginatedOrderModel.processingTime`)
- `available` (`PaginatedOrderModel.available`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 14 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 14/134 fields (10.4%). Exact byte reduction requires live response measurement.

---

## updateProfileUri

**API Name:** `updateProfileUri`
**Endpoint:** `/api/v1/customer/update-profile`
**HTTP Method:** `POST, POST (Multipart)`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 32 fields).

### 1. REQUIRED FIELDS – KEEP
- `verification_on` (`UpdateProfileResponseModel` — 3 references)
- `verification_medium` (`UpdateProfileResponseModel` — 2 references)
- `message` (`UpdateProfileResponseModel` — 48 references)
- `name` (`UpdateUserModel` — 124 references)
- `email` (`UpdateUserModel` — 35 references)
- `phone` (`UpdateUserModel` — 45 references)
- `otp` (`UpdateUserModel` — 13 references)
- `session_info` (`UpdateUserModel` — 1 references)
- `verification_on` (`UpdateUserModel` — 3 references)
- `verification_medium` (`UpdateUserModel` — 2 references)
- `id` (`UserInfoModel` — 185 references)
- `f_name` (`UserInfoModel` — 23 references)
- `l_name` (`UserInfoModel` — 23 references)
- `email` (`UserInfoModel` — 35 references)
- `image_full_url` (`UserInfoModel` — 80 references)
- `phone` (`UserInfoModel` — 45 references)
- `created_at` (`UserInfoModel` — 48 references)
- `password` (`UserInfoModel` — 6 references)
- `order_count` (`UserInfoModel` — 3 references)
- `wallet_balance` (`UserInfoModel` — 11 references)
- `loyalty_point` (`UserInfoModel` — 6 references)
- `ref_code` (`UserInfoModel` — 2 references)
- `userinfo` (`UserInfoModel` — 7 references)
- `is_valid_for_discount` (`UserInfoModel` — 4 references)
- `discount_amount` (`UserInfoModel` — 3 references)
- `discount_amount_type` (`UserInfoModel` — 1 references)
- `validity` (`UserInfoModel` — 3 references)
- `is_phone_verified` (`UserInfoModel` — 7 references)
- `is_email_verified` (`UserInfoModel` — 6 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `button_type` (`UpdateUserModel.buttonType`)
- `member_since_days` (`UserInfoModel.memberSinceDays`)
- `social_id` (`UserInfoModel.socialId`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 3 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 3/32 fields (9.4%). Exact byte reduction requires live response measurement.

---

## searchUri

**API Name:** `searchUri`
**Endpoint:** `/api/v1/`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 283 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`AddressModel` — 185 references)
- `address_type` (`AddressModel` — 16 references)
- `contact_person_number` (`AddressModel` — 16 references)
- `address` (`AddressModel` — 44 references)
- `additional_address` (`AddressModel` — 3 references)
- `latitude` (`AddressModel` — 47 references)
- `longitude` (`AddressModel` — 47 references)
- `zone_ids` (`AddressModel` — 30 references)
- `_method` (`AddressModel` — 5 references)
- `contact_person_name` (`AddressModel` — 14 references)
- `road` (`AddressModel` — 9 references)
- `house` (`AddressModel` — 11 references)
- `floor` (`AddressModel` — 15 references)
- `area_ids` (`AddressModel` — 6 references)
- `contact_person_email` (`AddressModel` — 33 references)
- `total_size` (`CartSuggestItemModel` — 33 references)
- `limit` (`CartSuggestItemModel` — 13 references)
- `offset` (`CartSuggestItemModel` — 48 references)
- `id` (`CategoryModel` — 186 references)
- `name` (`CategoryModel` — 125 references)
- `parent_id` (`CategoryModel` — 2 references)
- `position` (`CategoryModel` — 37 references)
- `created_at` (`CategoryModel` — 49 references)
- `updated_at` (`CategoryModel` — 39 references)
- `image_full_url` (`CategoryModel` — 81 references)
- `total_size` (`Item` — 33 references)
- `limit` (`Item` — 13 references)
- `id` (`Item` — 185 references)
- `name` (`Item` — 124 references)
- `description` (`Item` — 35 references)
- `image_full_url` (`Item` — 80 references)
- `category_id` (`Item` — 4 references)
- `price` (`Item` — 31 references)
- `tax` (`Item` — 7 references)
- `discount` (`Item` — 44 references)
- `discount_type` (`Item` — 40 references)
- `available_time_starts` (`Item` — 10 references)
- `available_time_ends` (`Item` — 9 references)
- `store_id` (`Item` — 39 references)
- `store_name` (`Item` — 17 references)
- *...and 233 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `created_by` (`StoreBannerModel.createdBy`)
- `pos_system` (`StoreModel.posSystem`)
- `attributes` (`StoreModel.attributes`)
- `tax_type` (`StoreModel.taxType`)
- `unit_id` (`StoreModel.unitId`)
- `recommended` (`StoreModel.recommended`)
- `maximum_cart_quantity` (`StoreModel.maximumCartQuantity`)
- `is_approved` (`StoreModel.isApproved`)
- `expiry_date` (`StoreModel.expiryDate`)
- `total_package_renewed` (`StoreModel.totalPackageRenewed`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 10 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 10/283 fields (3.5%). Exact byte reduction requires live response measurement.

---

## itemDetailsUri

**API Name:** `itemDetailsUri`
**Endpoint:** `/api/v1/items/details/`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 126 fields).

### 1. REQUIRED FIELDS – KEEP
- `total_size` (`BasicMedicineModel` — 33 references)
- `limit` (`BasicMedicineModel` — 13 references)
- `offset` (`BasicMedicineModel` — 48 references)
- `id` (`BasicMedicineModel` — 185 references)
- `position` (`BasicMedicineModel` — 36 references)
- `name` (`BasicMedicineModel` — 124 references)
- `unit` (`BasicMedicineModel` — 16 references)
- `created_at` (`BasicMedicineModel` — 48 references)
- `updated_at` (`BasicMedicineModel` — 38 references)
- `module_name` (`BasicMedicineModel` — 12 references)
- `module_type` (`BasicMedicineModel` — 57 references)
- `thumbnail` (`BasicMedicineModel` — 4 references)
- `status` (`BasicMedicineModel` — 42 references)
- `stores_count` (`BasicMedicineModel` — 5 references)
- `icon` (`BasicMedicineModel` — 31 references)
- `theme_id` (`BasicMedicineModel` — 5 references)
- `description` (`BasicMedicineModel` — 35 references)
- `all_zone_service` (`BasicMedicineModel` — 3 references)
- `image` (`BasicMedicineModel` — 20 references)
- `parent_id` (`BasicMedicineModel` — 1 references)
- `priority` (`BasicMedicineModel` — 1 references)
- `module_id` (`BasicMedicineModel` — 45 references)
- `slug` (`BasicMedicineModel` — 6 references)
- `featured` (`BasicMedicineModel` — 6 references)
- `id` (`CommonConditionModel` — 185 references)
- `name` (`CommonConditionModel` — 124 references)
- `slug` (`CommonConditionModel` — 6 references)
- `status` (`CommonConditionModel` — 42 references)
- `created_at` (`CommonConditionModel` — 48 references)
- `updated_at` (`CommonConditionModel` — 38 references)
- `items_count` (`CommonConditionModel` — 1 references)
- `translationable_type` (`CommonConditionModel` — 10 references)
- `translationable_id` (`CommonConditionModel` — 10 references)
- `locale` (`CommonConditionModel` — 35 references)
- `key` (`CommonConditionModel` — 427 references)
- `value` (`CommonConditionModel` — 36 references)
- `total_size` (`Item` — 33 references)
- `limit` (`Item` — 13 references)
- `id` (`Item` — 185 references)
- `name` (`Item` — 124 references)
- *...and 84 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `products_count` (`BasicMedicineModel.productsCount`)
- `childes_count` (`BasicMedicineModel.childesCount`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 2 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 2/126 fields (1.6%). Exact byte reduction requires live response measurement.

---

## storeUri

**API Name:** `storeUri`
**Endpoint:** `/api/v1/stores/get-stores`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 211 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`AddressModel` — 185 references)
- `address_type` (`AddressModel` — 16 references)
- `contact_person_number` (`AddressModel` — 16 references)
- `address` (`AddressModel` — 44 references)
- `additional_address` (`AddressModel` — 3 references)
- `latitude` (`AddressModel` — 47 references)
- `longitude` (`AddressModel` — 47 references)
- `zone_ids` (`AddressModel` — 30 references)
- `_method` (`AddressModel` — 5 references)
- `contact_person_name` (`AddressModel` — 14 references)
- `road` (`AddressModel` — 9 references)
- `house` (`AddressModel` — 11 references)
- `floor` (`AddressModel` — 15 references)
- `area_ids` (`AddressModel` — 6 references)
- `contact_person_email` (`AddressModel` — 33 references)
- `total_size` (`CartSuggestItemModel` — 33 references)
- `limit` (`CartSuggestItemModel` — 13 references)
- `offset` (`CartSuggestItemModel` — 48 references)
- `total_size` (`ItemModel` — 33 references)
- `limit` (`ItemModel` — 13 references)
- `id` (`ItemModel` — 185 references)
- `name` (`ItemModel` — 124 references)
- `description` (`ItemModel` — 35 references)
- `image_full_url` (`ItemModel` — 80 references)
- `category_id` (`ItemModel` — 4 references)
- `price` (`ItemModel` — 31 references)
- `tax` (`ItemModel` — 7 references)
- `discount` (`ItemModel` — 44 references)
- `discount_type` (`ItemModel` — 40 references)
- `available_time_starts` (`ItemModel` — 10 references)
- `available_time_ends` (`ItemModel` — 9 references)
- `store_id` (`ItemModel` — 39 references)
- `store_name` (`ItemModel` — 17 references)
- `zone_id` (`ItemModel` — 35 references)
- `store_discount` (`ItemModel` — 20 references)
- `schedule_order` (`ItemModel` — 8 references)
- `avg_rating` (`ItemModel` — 32 references)
- `rating_count` (`ItemModel` — 28 references)
- `module_id` (`ItemModel` — 45 references)
- `module_type` (`ItemModel` — 57 references)
- *...and 161 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `created_by` (`StoreBannerModel.createdBy`)
- `pos_system` (`StoreModel.posSystem`)
- `attributes` (`StoreModel.attributes`)
- `tax_type` (`StoreModel.taxType`)
- `unit_id` (`StoreModel.unitId`)
- `recommended` (`StoreModel.recommended`)
- `maximum_cart_quantity` (`StoreModel.maximumCartQuantity`)
- `is_approved` (`StoreModel.isApproved`)
- `expiry_date` (`StoreModel.expiryDate`)
- `total_package_renewed` (`StoreModel.totalPackageRenewed`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 10 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 10/211 fields (4.7%). Exact byte reduction requires live response measurement.

---

## popularStoreUri

**API Name:** `popularStoreUri`
**Endpoint:** `/api/v1/stores/popular`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 211 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`AddressModel` — 185 references)
- `address_type` (`AddressModel` — 16 references)
- `contact_person_number` (`AddressModel` — 16 references)
- `address` (`AddressModel` — 44 references)
- `additional_address` (`AddressModel` — 3 references)
- `latitude` (`AddressModel` — 47 references)
- `longitude` (`AddressModel` — 47 references)
- `zone_ids` (`AddressModel` — 30 references)
- `_method` (`AddressModel` — 5 references)
- `contact_person_name` (`AddressModel` — 14 references)
- `road` (`AddressModel` — 9 references)
- `house` (`AddressModel` — 11 references)
- `floor` (`AddressModel` — 15 references)
- `area_ids` (`AddressModel` — 6 references)
- `contact_person_email` (`AddressModel` — 33 references)
- `total_size` (`CartSuggestItemModel` — 33 references)
- `limit` (`CartSuggestItemModel` — 13 references)
- `offset` (`CartSuggestItemModel` — 48 references)
- `total_size` (`ItemModel` — 33 references)
- `limit` (`ItemModel` — 13 references)
- `id` (`ItemModel` — 185 references)
- `name` (`ItemModel` — 124 references)
- `description` (`ItemModel` — 35 references)
- `image_full_url` (`ItemModel` — 80 references)
- `category_id` (`ItemModel` — 4 references)
- `price` (`ItemModel` — 31 references)
- `tax` (`ItemModel` — 7 references)
- `discount` (`ItemModel` — 44 references)
- `discount_type` (`ItemModel` — 40 references)
- `available_time_starts` (`ItemModel` — 10 references)
- `available_time_ends` (`ItemModel` — 9 references)
- `store_id` (`ItemModel` — 39 references)
- `store_name` (`ItemModel` — 17 references)
- `zone_id` (`ItemModel` — 35 references)
- `store_discount` (`ItemModel` — 20 references)
- `schedule_order` (`ItemModel` — 8 references)
- `avg_rating` (`ItemModel` — 32 references)
- `rating_count` (`ItemModel` — 28 references)
- `module_id` (`ItemModel` — 45 references)
- `module_type` (`ItemModel` — 57 references)
- *...and 161 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `created_by` (`StoreBannerModel.createdBy`)
- `pos_system` (`StoreModel.posSystem`)
- `attributes` (`StoreModel.attributes`)
- `tax_type` (`StoreModel.taxType`)
- `unit_id` (`StoreModel.unitId`)
- `recommended` (`StoreModel.recommended`)
- `maximum_cart_quantity` (`StoreModel.maximumCartQuantity`)
- `is_approved` (`StoreModel.isApproved`)
- `expiry_date` (`StoreModel.expiryDate`)
- `total_package_renewed` (`StoreModel.totalPackageRenewed`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 10 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 10/211 fields (4.7%). Exact byte reduction requires live response measurement.

---

## latestStoreUri

**API Name:** `latestStoreUri`
**Endpoint:** `/api/v1/stores/latest`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 211 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`AddressModel` — 185 references)
- `address_type` (`AddressModel` — 16 references)
- `contact_person_number` (`AddressModel` — 16 references)
- `address` (`AddressModel` — 44 references)
- `additional_address` (`AddressModel` — 3 references)
- `latitude` (`AddressModel` — 47 references)
- `longitude` (`AddressModel` — 47 references)
- `zone_ids` (`AddressModel` — 30 references)
- `_method` (`AddressModel` — 5 references)
- `contact_person_name` (`AddressModel` — 14 references)
- `road` (`AddressModel` — 9 references)
- `house` (`AddressModel` — 11 references)
- `floor` (`AddressModel` — 15 references)
- `area_ids` (`AddressModel` — 6 references)
- `contact_person_email` (`AddressModel` — 33 references)
- `total_size` (`CartSuggestItemModel` — 33 references)
- `limit` (`CartSuggestItemModel` — 13 references)
- `offset` (`CartSuggestItemModel` — 48 references)
- `total_size` (`ItemModel` — 33 references)
- `limit` (`ItemModel` — 13 references)
- `id` (`ItemModel` — 185 references)
- `name` (`ItemModel` — 124 references)
- `description` (`ItemModel` — 35 references)
- `image_full_url` (`ItemModel` — 80 references)
- `category_id` (`ItemModel` — 4 references)
- `price` (`ItemModel` — 31 references)
- `tax` (`ItemModel` — 7 references)
- `discount` (`ItemModel` — 44 references)
- `discount_type` (`ItemModel` — 40 references)
- `available_time_starts` (`ItemModel` — 10 references)
- `available_time_ends` (`ItemModel` — 9 references)
- `store_id` (`ItemModel` — 39 references)
- `store_name` (`ItemModel` — 17 references)
- `zone_id` (`ItemModel` — 35 references)
- `store_discount` (`ItemModel` — 20 references)
- `schedule_order` (`ItemModel` — 8 references)
- `avg_rating` (`ItemModel` — 32 references)
- `rating_count` (`ItemModel` — 28 references)
- `module_id` (`ItemModel` — 45 references)
- `module_type` (`ItemModel` — 57 references)
- *...and 161 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `created_by` (`StoreBannerModel.createdBy`)
- `pos_system` (`StoreModel.posSystem`)
- `attributes` (`StoreModel.attributes`)
- `tax_type` (`StoreModel.taxType`)
- `unit_id` (`StoreModel.unitId`)
- `recommended` (`StoreModel.recommended`)
- `maximum_cart_quantity` (`StoreModel.maximumCartQuantity`)
- `is_approved` (`StoreModel.isApproved`)
- `expiry_date` (`StoreModel.expiryDate`)
- `total_package_renewed` (`StoreModel.totalPackageRenewed`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 10 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 10/211 fields (4.7%). Exact byte reduction requires live response measurement.

---

## topOfferStoreUri

**API Name:** `topOfferStoreUri`
**Endpoint:** `/api/v1/stores/top-offer-near-me`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 211 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`AddressModel` — 185 references)
- `address_type` (`AddressModel` — 16 references)
- `contact_person_number` (`AddressModel` — 16 references)
- `address` (`AddressModel` — 44 references)
- `additional_address` (`AddressModel` — 3 references)
- `latitude` (`AddressModel` — 47 references)
- `longitude` (`AddressModel` — 47 references)
- `zone_ids` (`AddressModel` — 30 references)
- `_method` (`AddressModel` — 5 references)
- `contact_person_name` (`AddressModel` — 14 references)
- `road` (`AddressModel` — 9 references)
- `house` (`AddressModel` — 11 references)
- `floor` (`AddressModel` — 15 references)
- `area_ids` (`AddressModel` — 6 references)
- `contact_person_email` (`AddressModel` — 33 references)
- `total_size` (`CartSuggestItemModel` — 33 references)
- `limit` (`CartSuggestItemModel` — 13 references)
- `offset` (`CartSuggestItemModel` — 48 references)
- `total_size` (`ItemModel` — 33 references)
- `limit` (`ItemModel` — 13 references)
- `id` (`ItemModel` — 185 references)
- `name` (`ItemModel` — 124 references)
- `description` (`ItemModel` — 35 references)
- `image_full_url` (`ItemModel` — 80 references)
- `category_id` (`ItemModel` — 4 references)
- `price` (`ItemModel` — 31 references)
- `tax` (`ItemModel` — 7 references)
- `discount` (`ItemModel` — 44 references)
- `discount_type` (`ItemModel` — 40 references)
- `available_time_starts` (`ItemModel` — 10 references)
- `available_time_ends` (`ItemModel` — 9 references)
- `store_id` (`ItemModel` — 39 references)
- `store_name` (`ItemModel` — 17 references)
- `zone_id` (`ItemModel` — 35 references)
- `store_discount` (`ItemModel` — 20 references)
- `schedule_order` (`ItemModel` — 8 references)
- `avg_rating` (`ItemModel` — 32 references)
- `rating_count` (`ItemModel` — 28 references)
- `module_id` (`ItemModel` — 45 references)
- `module_type` (`ItemModel` — 57 references)
- *...and 161 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `created_by` (`StoreBannerModel.createdBy`)
- `pos_system` (`StoreModel.posSystem`)
- `attributes` (`StoreModel.attributes`)
- `tax_type` (`StoreModel.taxType`)
- `unit_id` (`StoreModel.unitId`)
- `recommended` (`StoreModel.recommended`)
- `maximum_cart_quantity` (`StoreModel.maximumCartQuantity`)
- `is_approved` (`StoreModel.isApproved`)
- `expiry_date` (`StoreModel.expiryDate`)
- `total_package_renewed` (`StoreModel.totalPackageRenewed`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 10 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 10/211 fields (4.7%). Exact byte reduction requires live response measurement.

---

## storeDetailsUri

**API Name:** `storeDetailsUri`
**Endpoint:** `/api/v1/stores/details/`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 211 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`AddressModel` — 185 references)
- `address_type` (`AddressModel` — 16 references)
- `contact_person_number` (`AddressModel` — 16 references)
- `address` (`AddressModel` — 44 references)
- `additional_address` (`AddressModel` — 3 references)
- `latitude` (`AddressModel` — 47 references)
- `longitude` (`AddressModel` — 47 references)
- `zone_ids` (`AddressModel` — 30 references)
- `_method` (`AddressModel` — 5 references)
- `contact_person_name` (`AddressModel` — 14 references)
- `road` (`AddressModel` — 9 references)
- `house` (`AddressModel` — 11 references)
- `floor` (`AddressModel` — 15 references)
- `area_ids` (`AddressModel` — 6 references)
- `contact_person_email` (`AddressModel` — 33 references)
- `total_size` (`CartSuggestItemModel` — 33 references)
- `limit` (`CartSuggestItemModel` — 13 references)
- `offset` (`CartSuggestItemModel` — 48 references)
- `total_size` (`ItemModel` — 33 references)
- `limit` (`ItemModel` — 13 references)
- `id` (`ItemModel` — 185 references)
- `name` (`ItemModel` — 124 references)
- `description` (`ItemModel` — 35 references)
- `image_full_url` (`ItemModel` — 80 references)
- `category_id` (`ItemModel` — 4 references)
- `price` (`ItemModel` — 31 references)
- `tax` (`ItemModel` — 7 references)
- `discount` (`ItemModel` — 44 references)
- `discount_type` (`ItemModel` — 40 references)
- `available_time_starts` (`ItemModel` — 10 references)
- `available_time_ends` (`ItemModel` — 9 references)
- `store_id` (`ItemModel` — 39 references)
- `store_name` (`ItemModel` — 17 references)
- `zone_id` (`ItemModel` — 35 references)
- `store_discount` (`ItemModel` — 20 references)
- `schedule_order` (`ItemModel` — 8 references)
- `avg_rating` (`ItemModel` — 32 references)
- `rating_count` (`ItemModel` — 28 references)
- `module_id` (`ItemModel` — 45 references)
- `module_type` (`ItemModel` — 57 references)
- *...and 161 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `created_by` (`StoreBannerModel.createdBy`)
- `pos_system` (`StoreModel.posSystem`)
- `attributes` (`StoreModel.attributes`)
- `tax_type` (`StoreModel.taxType`)
- `unit_id` (`StoreModel.unitId`)
- `recommended` (`StoreModel.recommended`)
- `maximum_cart_quantity` (`StoreModel.maximumCartQuantity`)
- `is_approved` (`StoreModel.isApproved`)
- `expiry_date` (`StoreModel.expiryDate`)
- `total_package_renewed` (`StoreModel.totalPackageRenewed`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 10 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 10/211 fields (4.7%). Exact byte reduction requires live response measurement.

---

## basicCampaignUri

**API Name:** `basicCampaignUri`
**Endpoint:** `/api/v1/campaigns/basic`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 52 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`BasicCampaignModel` — 185 references)
- `title` (`BasicCampaignModel` — 72 references)
- `image_full_url` (`BasicCampaignModel` — 80 references)
- `description` (`BasicCampaignModel` — 35 references)
- `available_date_starts` (`BasicCampaignModel` — 5 references)
- `available_date_ends` (`BasicCampaignModel` — 1 references)
- `start_time` (`BasicCampaignModel` — 8 references)
- `end_time` (`BasicCampaignModel` — 9 references)
- `total_size` (`Item` — 33 references)
- `limit` (`Item` — 13 references)
- `id` (`Item` — 185 references)
- `name` (`Item` — 124 references)
- `description` (`Item` — 35 references)
- `image_full_url` (`Item` — 80 references)
- `category_id` (`Item` — 4 references)
- `price` (`Item` — 31 references)
- `tax` (`Item` — 7 references)
- `discount` (`Item` — 44 references)
- `discount_type` (`Item` — 40 references)
- `available_time_starts` (`Item` — 10 references)
- `available_time_ends` (`Item` — 9 references)
- `store_id` (`Item` — 39 references)
- `store_name` (`Item` — 17 references)
- `zone_id` (`Item` — 35 references)
- `store_discount` (`Item` — 20 references)
- `schedule_order` (`Item` — 8 references)
- `avg_rating` (`Item` — 32 references)
- `rating_count` (`Item` — 28 references)
- `module_id` (`Item` — 45 references)
- `module_type` (`Item` — 57 references)
- `veg` (`Item` — 11 references)
- `stock` (`Item` — 19 references)
- `unit_type` (`Item` — 16 references)
- `available_date_starts` (`Item` — 6 references)
- `organic` (`Item` — 3 references)
- `maximum_cart_quantity` (`Item` — 7 references)
- `flash_sale` (`Item` — 3 references)
- `halal_tag_status` (`Item` — 9 references)
- `is_halal` (`Item` — 9 references)
- `is_prescription_required` (`Item` — 6 references)
- *...and 12 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## itemCampaignUri

**API Name:** `itemCampaignUri`
**Endpoint:** `/api/v1/campaigns/item`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 52 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`BasicCampaignModel` — 185 references)
- `title` (`BasicCampaignModel` — 72 references)
- `image_full_url` (`BasicCampaignModel` — 80 references)
- `description` (`BasicCampaignModel` — 35 references)
- `available_date_starts` (`BasicCampaignModel` — 5 references)
- `available_date_ends` (`BasicCampaignModel` — 1 references)
- `start_time` (`BasicCampaignModel` — 8 references)
- `end_time` (`BasicCampaignModel` — 9 references)
- `total_size` (`Item` — 33 references)
- `limit` (`Item` — 13 references)
- `id` (`Item` — 185 references)
- `name` (`Item` — 124 references)
- `description` (`Item` — 35 references)
- `image_full_url` (`Item` — 80 references)
- `category_id` (`Item` — 4 references)
- `price` (`Item` — 31 references)
- `tax` (`Item` — 7 references)
- `discount` (`Item` — 44 references)
- `discount_type` (`Item` — 40 references)
- `available_time_starts` (`Item` — 10 references)
- `available_time_ends` (`Item` — 9 references)
- `store_id` (`Item` — 39 references)
- `store_name` (`Item` — 17 references)
- `zone_id` (`Item` — 35 references)
- `store_discount` (`Item` — 20 references)
- `schedule_order` (`Item` — 8 references)
- `avg_rating` (`Item` — 32 references)
- `rating_count` (`Item` — 28 references)
- `module_id` (`Item` — 45 references)
- `module_type` (`Item` — 57 references)
- `veg` (`Item` — 11 references)
- `stock` (`Item` — 19 references)
- `unit_type` (`Item` — 16 references)
- `available_date_starts` (`Item` — 6 references)
- `organic` (`Item` — 3 references)
- `maximum_cart_quantity` (`Item` — 7 references)
- `flash_sale` (`Item` — 3 references)
- `halal_tag_status` (`Item` — 9 references)
- `is_halal` (`Item` — 9 references)
- `is_prescription_required` (`Item` — 6 references)
- *...and 12 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## basicCampaignDetailsUri

**API Name:** `basicCampaignDetailsUri`
**Endpoint:** `/api/v1/campaigns/basic-campaign-details?basic_campaign_id=`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 52 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`BasicCampaignModel` — 185 references)
- `title` (`BasicCampaignModel` — 72 references)
- `image_full_url` (`BasicCampaignModel` — 80 references)
- `description` (`BasicCampaignModel` — 35 references)
- `available_date_starts` (`BasicCampaignModel` — 5 references)
- `available_date_ends` (`BasicCampaignModel` — 1 references)
- `start_time` (`BasicCampaignModel` — 8 references)
- `end_time` (`BasicCampaignModel` — 9 references)
- `total_size` (`Item` — 33 references)
- `limit` (`Item` — 13 references)
- `id` (`Item` — 185 references)
- `name` (`Item` — 124 references)
- `description` (`Item` — 35 references)
- `image_full_url` (`Item` — 80 references)
- `category_id` (`Item` — 4 references)
- `price` (`Item` — 31 references)
- `tax` (`Item` — 7 references)
- `discount` (`Item` — 44 references)
- `discount_type` (`Item` — 40 references)
- `available_time_starts` (`Item` — 10 references)
- `available_time_ends` (`Item` — 9 references)
- `store_id` (`Item` — 39 references)
- `store_name` (`Item` — 17 references)
- `zone_id` (`Item` — 35 references)
- `store_discount` (`Item` — 20 references)
- `schedule_order` (`Item` — 8 references)
- `avg_rating` (`Item` — 32 references)
- `rating_count` (`Item` — 28 references)
- `module_id` (`Item` — 45 references)
- `module_type` (`Item` — 57 references)
- `veg` (`Item` — 11 references)
- `stock` (`Item` — 19 references)
- `unit_type` (`Item` — 16 references)
- `available_date_starts` (`Item` — 6 references)
- `organic` (`Item` — 3 references)
- `maximum_cart_quantity` (`Item` — 7 references)
- `flash_sale` (`Item` — 3 references)
- `halal_tag_status` (`Item` — 9 references)
- `is_halal` (`Item` — 9 references)
- `is_prescription_required` (`Item` — 6 references)
- *...and 12 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## interestUri

**API Name:** `interestUri`
**Endpoint:** `/api/v1/customer/update-interest`
**HTTP Method:** `POST`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 152 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`CategoryModel` — 186 references)
- `name` (`CategoryModel` — 125 references)
- `parent_id` (`CategoryModel` — 2 references)
- `position` (`CategoryModel` — 37 references)
- `created_at` (`CategoryModel` — 49 references)
- `updated_at` (`CategoryModel` — 39 references)
- `image_full_url` (`CategoryModel` — 81 references)
- `total_size` (`ItemModel` — 33 references)
- `limit` (`ItemModel` — 13 references)
- `id` (`ItemModel` — 185 references)
- `name` (`ItemModel` — 124 references)
- `description` (`ItemModel` — 35 references)
- `image_full_url` (`ItemModel` — 80 references)
- `category_id` (`ItemModel` — 4 references)
- `price` (`ItemModel` — 31 references)
- `tax` (`ItemModel` — 7 references)
- `discount` (`ItemModel` — 44 references)
- `discount_type` (`ItemModel` — 40 references)
- `available_time_starts` (`ItemModel` — 10 references)
- `available_time_ends` (`ItemModel` — 9 references)
- `store_id` (`ItemModel` — 39 references)
- `store_name` (`ItemModel` — 17 references)
- `zone_id` (`ItemModel` — 35 references)
- `store_discount` (`ItemModel` — 20 references)
- `schedule_order` (`ItemModel` — 8 references)
- `avg_rating` (`ItemModel` — 32 references)
- `rating_count` (`ItemModel` — 28 references)
- `module_id` (`ItemModel` — 45 references)
- `module_type` (`ItemModel` — 57 references)
- `veg` (`ItemModel` — 11 references)
- `stock` (`ItemModel` — 19 references)
- `unit_type` (`ItemModel` — 16 references)
- `available_date_starts` (`ItemModel` — 6 references)
- `organic` (`ItemModel` — 3 references)
- `maximum_cart_quantity` (`ItemModel` — 7 references)
- `flash_sale` (`ItemModel` — 3 references)
- `halal_tag_status` (`ItemModel` — 9 references)
- `is_halal` (`ItemModel` — 9 references)
- `is_prescription_required` (`ItemModel` — 6 references)
- `nutritions_name` (`ItemModel` — 3 references)
- *...and 103 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `pos_system` (`StoreModel.posSystem`)
- `attributes` (`StoreModel.attributes`)
- `tax_type` (`StoreModel.taxType`)
- `unit_id` (`StoreModel.unitId`)
- `recommended` (`StoreModel.recommended`)
- `maximum_cart_quantity` (`StoreModel.maximumCartQuantity`)
- `is_approved` (`StoreModel.isApproved`)
- `expiry_date` (`StoreModel.expiryDate`)
- `total_package_renewed` (`StoreModel.totalPackageRenewed`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 9 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 9/152 fields (5.9%). Exact byte reduction requires live response measurement.

---

## suggestedItemUri

**API Name:** `suggestedItemUri`
**Endpoint:** `/api/v1/customer/suggested-items`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 65 fields).

### 1. REQUIRED FIELDS – KEEP
- `total_size` (`Item` — 33 references)
- `limit` (`Item` — 13 references)
- `id` (`Item` — 185 references)
- `name` (`Item` — 124 references)
- `description` (`Item` — 35 references)
- `image_full_url` (`Item` — 80 references)
- `category_id` (`Item` — 4 references)
- `price` (`Item` — 31 references)
- `tax` (`Item` — 7 references)
- `discount` (`Item` — 44 references)
- `discount_type` (`Item` — 40 references)
- `available_time_starts` (`Item` — 10 references)
- `available_time_ends` (`Item` — 9 references)
- `store_id` (`Item` — 39 references)
- `store_name` (`Item` — 17 references)
- `zone_id` (`Item` — 35 references)
- `store_discount` (`Item` — 20 references)
- `schedule_order` (`Item` — 8 references)
- `avg_rating` (`Item` — 32 references)
- `rating_count` (`Item` — 28 references)
- `module_id` (`Item` — 45 references)
- `module_type` (`Item` — 57 references)
- `veg` (`Item` — 11 references)
- `stock` (`Item` — 19 references)
- `unit_type` (`Item` — 16 references)
- `available_date_starts` (`Item` — 6 references)
- `organic` (`Item` — 3 references)
- `maximum_cart_quantity` (`Item` — 7 references)
- `flash_sale` (`Item` — 3 references)
- `halal_tag_status` (`Item` — 9 references)
- `is_halal` (`Item` — 9 references)
- `is_prescription_required` (`Item` — 6 references)
- `nutritions_name` (`Item` — 3 references)
- `allergies_name` (`Item` — 3 references)
- `generic_name` (`Item` — 7 references)
- `delivery_time` (`Item` — 5 references)
- `store_open` (`Item` — 7 references)
- `store_active` (`Item` — 7 references)
- `type` (`Item` — 43 references)
- `title` (`Item` — 72 references)
- *...and 25 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## distanceMatrixUri

**API Name:** `distanceMatrixUri`
**Endpoint:** `/api/v1/config/distance-api`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 52 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`OfflineMethodModel` — 185 references)
- `method_name` (`OfflineMethodModel` — 3 references)
- `status` (`OfflineMethodModel` — 42 references)
- `created_at` (`OfflineMethodModel` — 48 references)
- `updated_at` (`OfflineMethodModel` — 38 references)
- `input_name` (`OfflineMethodModel` — 3 references)
- `input_data` (`OfflineMethodModel` — 3 references)
- `customer_input` (`OfflineMethodModel` — 1 references)
- `customer_placeholder` (`OfflineMethodModel` — 1 references)
- `is_required` (`OfflineMethodModel` — 1 references)
- `order_type` (`PlaceOrderBodyModel` — 19 references)
- `payment_method` (`PlaceOrderBodyModel` — 8 references)
- `order_note` (`PlaceOrderBodyModel` — 2 references)
- `coupon_code` (`PlaceOrderBodyModel` — 1 references)
- `store_id` (`PlaceOrderBodyModel` — 40 references)
- `schedule_at` (`PlaceOrderBodyModel` — 4 references)
- `address` (`PlaceOrderBodyModel` — 45 references)
- `receiver_details` (`PlaceOrderBodyModel` — 6 references)
- `latitude` (`PlaceOrderBodyModel` — 48 references)
- `longitude` (`PlaceOrderBodyModel` — 48 references)
- `contact_person_name` (`PlaceOrderBodyModel` — 15 references)
- `contact_person_number` (`PlaceOrderBodyModel` — 17 references)
- `address_type` (`PlaceOrderBodyModel` — 17 references)
- `charge_payer` (`PlaceOrderBodyModel` — 2 references)
- `road` (`PlaceOrderBodyModel` — 10 references)
- `apartment` (`PlaceOrderBodyModel` — 12 references)
- `floor` (`PlaceOrderBodyModel` — 16 references)
- `dm_tips` (`PlaceOrderBodyModel` — 3 references)
- `unavailable_item_note` (`PlaceOrderBodyModel` — 2 references)
- `delivery_instruction` (`PlaceOrderBodyModel` — 2 references)
- `cutlery` (`PlaceOrderBodyModel` — 4 references)
- `guest_id` (`PlaceOrderBodyModel` — 11 references)
- `extra_packaging_amount` (`PlaceOrderBodyModel` — 7 references)
- `password` (`PlaceOrderBodyModel` — 7 references)
- `item_id` (`PlaceOrderBodyModel` — 5 references)
- `item_campaign_id` (`PlaceOrderBodyModel` — 3 references)
- `price` (`PlaceOrderBodyModel` — 32 references)
- `variant` (`PlaceOrderBodyModel` — 1 references)
- `quantity` (`PlaceOrderBodyModel` — 17 references)
- `add_on_ids` (`PlaceOrderBodyModel` — 5 references)
- *...and 6 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `sender_zone_id` (`PlaceOrderBodyModel.senderZoneId`)
- `parcel_category_id` (`PlaceOrderBodyModel.parcelCategoryId`)
- `partial_payment` (`PlaceOrderBodyModel.partialPayment`)
- `contact_person_email` (`PlaceOrderBodyModel.guestEmail`)
- `create_new_user` (`PlaceOrderBodyModel.createNewUser`)
- `cart_id` (`PlaceOrderBodyModel.cartId`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 6 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 6/52 fields (11.5%). Exact byte reduction requires live response measurement.

---

## searchLocationUri

**API Name:** `searchLocationUri`
**Endpoint:** `/api/v1/config/place-api-autocomplete`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 75 fields).

### 1. REQUIRED FIELDS – KEEP
- `result` (`Location` — 1 references)
- `status` (`Location` — 42 references)
- `formatted_address` (`Location` — 1 references)
- `geometry` (`Location` — 1 references)
- `icon` (`Location` — 31 references)
- `name` (`Location` — 124 references)
- `place_id` (`Location` — 3 references)
- `reference` (`Location` — 3 references)
- `types` (`Location` — 1 references)
- `url` (`Location` — 7 references)
- `location` (`Location` — 11 references)
- `lat` (`Location` — 14 references)
- `lng` (`Location` — 14 references)
- `northeast` (`Location` — 3 references)
- `southwest` (`Location` — 3 references)
- `height` (`Location` — 65 references)
- `width` (`Location` — 112 references)
- `id` (`ZoneData` — 185 references)
- `status` (`ZoneData` — 42 references)
- `cash_on_delivery` (`ZoneData` — 8 references)
- `digital_payment` (`ZoneData` — 8 references)
- `offline_payment` (`ZoneData` — 7 references)
- `increased_delivery_fee` (`ZoneData` — 4 references)
- `increased_delivery_fee_status` (`ZoneData` — 5 references)
- `increase_delivery_charge_message` (`ZoneData` — 1 references)
- `module_name` (`ZoneData` — 12 references)
- `module_type` (`ZoneData` — 57 references)
- `thumbnail` (`ZoneData` — 4 references)
- `stores_count` (`ZoneData` — 5 references)
- `created_at` (`ZoneData` — 48 references)
- `updated_at` (`ZoneData` — 38 references)
- `icon` (`ZoneData` — 31 references)
- `theme_id` (`ZoneData` — 5 references)
- `description` (`ZoneData` — 35 references)
- `all_zone_service` (`ZoneData` — 3 references)
- `pivot` (`ZoneData` — 10 references)
- `zone_id` (`ZoneData` — 35 references)
- `module_id` (`ZoneData` — 45 references)
- `per_km_shipping_charge` (`ZoneData` — 8 references)
- `minimum_shipping_charge` (`ZoneData` — 8 references)
- *...and 25 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `adr_address` (`Location.adrAddress`)
- `icon_background_color` (`Location.iconBackgroundColor`)
- `icon_mask_base_uri` (`Location.iconMaskBaseUri`)
- `utc_offset` (`Location.utcOffset`)
- `website` (`Location.website`)
- `long_name` (`Location.longName`)
- `short_name` (`Location.shortName`)
- `viewport` (`Location.viewport`)
- `html_attributions` (`Location.htmlAttributions`)
- `photo_reference` (`Location.photoReference`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 10 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 10/75 fields (13.3%). Exact byte reduction requires live response measurement.

---

## placeDetailsUri

**API Name:** `placeDetailsUri`
**Endpoint:** `/api/v1/config/place-api-details`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 139 fields).

### 1. REQUIRED FIELDS – KEEP
- `total_size` (`Data` — 33 references)
- `limit` (`Data` — 13 references)
- `offset` (`Data` — 48 references)
- `id` (`Data` — 185 references)
- `message` (`Data` — 48 references)
- `translationable_type` (`Data` — 10 references)
- `translationable_id` (`Data` — 10 references)
- `locale` (`Data` — 35 references)
- `key` (`Data` — 427 references)
- `value` (`Data` — 36 references)
- `created_at` (`Data` — 48 references)
- `updated_at` (`Data` — 38 references)
- `result` (`Location` — 1 references)
- `status` (`Location` — 42 references)
- `formatted_address` (`Location` — 1 references)
- `geometry` (`Location` — 1 references)
- `icon` (`Location` — 31 references)
- `name` (`Location` — 124 references)
- `place_id` (`Location` — 3 references)
- `reference` (`Location` — 3 references)
- `types` (`Location` — 1 references)
- `url` (`Location` — 7 references)
- `location` (`Location` — 11 references)
- `lat` (`Location` — 14 references)
- `lng` (`Location` — 14 references)
- `northeast` (`Location` — 3 references)
- `southwest` (`Location` — 3 references)
- `height` (`Location` — 65 references)
- `width` (`Location` — 112 references)
- `id` (`ParcelCategoryModel` — 185 references)
- `image_full_url` (`ParcelCategoryModel` — 80 references)
- `name` (`ParcelCategoryModel` — 124 references)
- `description` (`ParcelCategoryModel` — 35 references)
- `created_at` (`ParcelCategoryModel` — 48 references)
- `updated_at` (`ParcelCategoryModel` — 38 references)
- `parcel_per_km_shipping_charge` (`ParcelCategoryModel` — 2 references)
- `parcel_minimum_shipping_charge` (`ParcelCategoryModel` — 2 references)
- `total_size` (`ParcelInstructionModel` — 33 references)
- `limit` (`ParcelInstructionModel` — 13 references)
- `offset` (`ParcelInstructionModel` — 48 references)
- *...and 86 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `adr_address` (`Location.adrAddress`)
- `icon_background_color` (`Location.iconBackgroundColor`)
- `icon_mask_base_uri` (`Location.iconMaskBaseUri`)
- `utc_offset` (`Location.utcOffset`)
- `website` (`Location.website`)
- `long_name` (`Location.longName`)
- `short_name` (`Location.shortName`)
- `viewport` (`Location.viewport`)
- `html_attributions` (`Location.htmlAttributions`)
- `photo_reference` (`Location.photoReference`)
- `section_title` (`VideoContentModel.sectionTitle`)
- `why_choose_url` (`WhyChooseModel.whyChooseUrl`)
- `why_choose_s3_url` (`WhyChooseModel.whyChooses3Url`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 13 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 13/139 fields (9.4%). Exact byte reduction requires live response measurement.

---

## geocodeUri

**API Name:** `geocodeUri`
**Endpoint:** `/api/v1/config/geocode-api`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 75 fields).

### 1. REQUIRED FIELDS – KEEP
- `result` (`Location` — 1 references)
- `status` (`Location` — 42 references)
- `formatted_address` (`Location` — 1 references)
- `geometry` (`Location` — 1 references)
- `icon` (`Location` — 31 references)
- `name` (`Location` — 124 references)
- `place_id` (`Location` — 3 references)
- `reference` (`Location` — 3 references)
- `types` (`Location` — 1 references)
- `url` (`Location` — 7 references)
- `location` (`Location` — 11 references)
- `lat` (`Location` — 14 references)
- `lng` (`Location` — 14 references)
- `northeast` (`Location` — 3 references)
- `southwest` (`Location` — 3 references)
- `height` (`Location` — 65 references)
- `width` (`Location` — 112 references)
- `id` (`ZoneData` — 185 references)
- `status` (`ZoneData` — 42 references)
- `cash_on_delivery` (`ZoneData` — 8 references)
- `digital_payment` (`ZoneData` — 8 references)
- `offline_payment` (`ZoneData` — 7 references)
- `increased_delivery_fee` (`ZoneData` — 4 references)
- `increased_delivery_fee_status` (`ZoneData` — 5 references)
- `increase_delivery_charge_message` (`ZoneData` — 1 references)
- `module_name` (`ZoneData` — 12 references)
- `module_type` (`ZoneData` — 57 references)
- `thumbnail` (`ZoneData` — 4 references)
- `stores_count` (`ZoneData` — 5 references)
- `created_at` (`ZoneData` — 48 references)
- `updated_at` (`ZoneData` — 38 references)
- `icon` (`ZoneData` — 31 references)
- `theme_id` (`ZoneData` — 5 references)
- `description` (`ZoneData` — 35 references)
- `all_zone_service` (`ZoneData` — 3 references)
- `pivot` (`ZoneData` — 10 references)
- `zone_id` (`ZoneData` — 35 references)
- `module_id` (`ZoneData` — 45 references)
- `per_km_shipping_charge` (`ZoneData` — 8 references)
- `minimum_shipping_charge` (`ZoneData` — 8 references)
- *...and 25 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `adr_address` (`Location.adrAddress`)
- `icon_background_color` (`Location.iconBackgroundColor`)
- `icon_mask_base_uri` (`Location.iconMaskBaseUri`)
- `utc_offset` (`Location.utcOffset`)
- `website` (`Location.website`)
- `long_name` (`Location.longName`)
- `short_name` (`Location.shortName`)
- `viewport` (`Location.viewport`)
- `html_attributions` (`Location.htmlAttributions`)
- `photo_reference` (`Location.photoReference`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 10 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 10/75 fields (13.3%). Exact byte reduction requires live response measurement.

---

## socialLoginUri

**API Name:** `socialLoginUri`
**Endpoint:** `/api/v1/auth/social-login`
**HTTP Method:** `POST`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 35 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`AddressModel` — 185 references)
- `address_type` (`AddressModel` — 16 references)
- `contact_person_number` (`AddressModel` — 16 references)
- `address` (`AddressModel` — 44 references)
- `additional_address` (`AddressModel` — 3 references)
- `latitude` (`AddressModel` — 47 references)
- `longitude` (`AddressModel` — 47 references)
- `zone_ids` (`AddressModel` — 30 references)
- `_method` (`AddressModel` — 5 references)
- `contact_person_name` (`AddressModel` — 14 references)
- `road` (`AddressModel` — 9 references)
- `house` (`AddressModel` — 11 references)
- `floor` (`AddressModel` — 15 references)
- `area_ids` (`AddressModel` — 6 references)
- `contact_person_email` (`AddressModel` — 33 references)
- `f_name` (`SignUpBodyModel` — 23 references)
- `l_name` (`SignUpBodyModel` — 23 references)
- `phone` (`SignUpBodyModel` — 45 references)
- `email` (`SignUpBodyModel` — 35 references)
- `password` (`SignUpBodyModel` — 6 references)
- `ref_code` (`SignUpBodyModel` — 2 references)
- `cm_firebase_token` (`SignUpBodyModel` — 1 references)
- `guest_id` (`SignUpBodyModel` — 10 references)
- `name` (`SignUpBodyModel` — 124 references)
- `email` (`SocialLogInBody` — 35 references)
- `token` (`SocialLogInBody` — 17 references)
- `medium` (`SocialLogInBody` — 2 references)
- `phone` (`SocialLogInBody` — 45 references)
- `cm_firebase_token` (`SocialLogInBody` — 1 references)
- `access_token` (`SocialLogInBody` — 1 references)
- `login_type` (`SocialLogInBody` — 6 references)
- `verified` (`SocialLogInBody` — 1 references)
- `guest_id` (`SocialLogInBody` — 10 references)
- `platform` (`SocialLogInBody` — 1 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `unique_id` (`SocialLogInBody.uniqueId`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 1 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 1/35 fields (2.9%). Exact byte reduction requires live response measurement.

---

## updateZoneUri

**API Name:** `updateZoneUri`
**Endpoint:** `/api/v1/customer/update-zone`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 35 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`AddressModel` — 185 references)
- `address_type` (`AddressModel` — 16 references)
- `contact_person_number` (`AddressModel` — 16 references)
- `address` (`AddressModel` — 44 references)
- `additional_address` (`AddressModel` — 3 references)
- `latitude` (`AddressModel` — 47 references)
- `longitude` (`AddressModel` — 47 references)
- `zone_ids` (`AddressModel` — 30 references)
- `_method` (`AddressModel` — 5 references)
- `contact_person_name` (`AddressModel` — 14 references)
- `road` (`AddressModel` — 9 references)
- `house` (`AddressModel` — 11 references)
- `floor` (`AddressModel` — 15 references)
- `area_ids` (`AddressModel` — 6 references)
- `contact_person_email` (`AddressModel` — 33 references)
- `f_name` (`SignUpBodyModel` — 23 references)
- `l_name` (`SignUpBodyModel` — 23 references)
- `phone` (`SignUpBodyModel` — 45 references)
- `email` (`SignUpBodyModel` — 35 references)
- `password` (`SignUpBodyModel` — 6 references)
- `ref_code` (`SignUpBodyModel` — 2 references)
- `cm_firebase_token` (`SignUpBodyModel` — 1 references)
- `guest_id` (`SignUpBodyModel` — 10 references)
- `name` (`SignUpBodyModel` — 124 references)
- `email` (`SocialLogInBody` — 35 references)
- `token` (`SocialLogInBody` — 17 references)
- `medium` (`SocialLogInBody` — 2 references)
- `phone` (`SocialLogInBody` — 45 references)
- `cm_firebase_token` (`SocialLogInBody` — 1 references)
- `access_token` (`SocialLogInBody` — 1 references)
- `login_type` (`SocialLogInBody` — 6 references)
- `verified` (`SocialLogInBody` — 1 references)
- `guest_id` (`SocialLogInBody` — 10 references)
- `platform` (`SocialLogInBody` — 1 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `unique_id` (`SocialLogInBody.uniqueId`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 1 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 1/35 fields (2.9%). Exact byte reduction requires live response measurement.

---

## moduleUri

**API Name:** `moduleUri`
**Endpoint:** `/api/v1/module`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 98 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`AddressModel` — 185 references)
- `address_type` (`AddressModel` — 16 references)
- `contact_person_number` (`AddressModel` — 16 references)
- `address` (`AddressModel` — 44 references)
- `additional_address` (`AddressModel` — 3 references)
- `latitude` (`AddressModel` — 47 references)
- `longitude` (`AddressModel` — 47 references)
- `zone_ids` (`AddressModel` — 30 references)
- `_method` (`AddressModel` — 5 references)
- `contact_person_name` (`AddressModel` — 14 references)
- `road` (`AddressModel` — 9 references)
- `house` (`AddressModel` — 11 references)
- `floor` (`AddressModel` — 15 references)
- `area_ids` (`AddressModel` — 6 references)
- `contact_person_email` (`AddressModel` — 33 references)
- `f_name` (`DeliveryManBody` — 23 references)
- `l_name` (`DeliveryManBody` — 23 references)
- `phone` (`DeliveryManBody` — 45 references)
- `email` (`DeliveryManBody` — 35 references)
- `password` (`DeliveryManBody` — 6 references)
- `zone_id` (`DeliveryManBody` — 35 references)
- `vehicle_id` (`DeliveryManBody` — 1 references)
- `id` (`DeliveryManVehicleModel` — 185 references)
- `type` (`DeliveryManVehicleModel` — 43 references)
- `fixed_header_title` (`LandingModel` — 1 references)
- `fixed_header_sub_title` (`LandingModel` — 1 references)
- `fixed_header_image_full_url` (`LandingModel` — 1 references)
- `fixed_module_title` (`LandingModel` — 1 references)
- `fixed_module_sub_title` (`LandingModel` — 1 references)
- `fixed_location_title` (`LandingModel` — 1 references)
- `join_seller_title` (`LandingModel` — 1 references)
- `join_seller_sub_title` (`LandingModel` — 1 references)
- `join_seller_button_name` (`LandingModel` — 1 references)
- `join_delivery_man_title` (`LandingModel` — 1 references)
- `join_delivery_man_sub_title` (`LandingModel` — 1 references)
- `join_delivery_man_button_name` (`LandingModel` — 1 references)
- `download_user_app_title` (`LandingModel` — 1 references)
- `download_user_app_sub_title` (`LandingModel` — 1 references)
- `download_user_app_image_full_url` (`LandingModel` — 1 references)
- `download_user_app_links` (`LandingModel` — 1 references)
- *...and 48 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `identity_type` (`DeliveryManBody.identityType`)
- `identity_number` (`DeliveryManBody.identityNumber`)
- `earning` (`DeliveryManBody.earning`)
- `join_seller_button_url` (`LandingModel.joinSellerButtonUrl`)
- `join_delivery_man_button_url` (`LandingModel.joinDeliveryManButtonUrl`)
- `available_zone_image` (`LandingModel.availableZoneImage`)
- `coordinates` (`ZoneDataModel.coordinates`)
- `restaurant_wise_topic` (`ZoneDataModel.restaurantWiseTopic`)
- `customer_wise_topic` (`ZoneDataModel.customerWiseTopic`)
- `deliveryman_wise_topic` (`ZoneDataModel.deliverymanWiseTopic`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 10 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 10/98 fields (10.2%). Exact byte reduction requires live response measurement.

---

## parcelCategoryUri

**API Name:** `parcelCategoryUri`
**Endpoint:** `/api/v1/parcel-category`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 64 fields).

### 1. REQUIRED FIELDS – KEEP
- `total_size` (`Data` — 33 references)
- `limit` (`Data` — 13 references)
- `offset` (`Data` — 48 references)
- `id` (`Data` — 185 references)
- `message` (`Data` — 48 references)
- `translationable_type` (`Data` — 10 references)
- `translationable_id` (`Data` — 10 references)
- `locale` (`Data` — 35 references)
- `key` (`Data` — 427 references)
- `value` (`Data` — 36 references)
- `created_at` (`Data` — 48 references)
- `updated_at` (`Data` — 38 references)
- `id` (`ParcelCategoryModel` — 185 references)
- `image_full_url` (`ParcelCategoryModel` — 80 references)
- `name` (`ParcelCategoryModel` — 124 references)
- `description` (`ParcelCategoryModel` — 35 references)
- `created_at` (`ParcelCategoryModel` — 48 references)
- `updated_at` (`ParcelCategoryModel` — 38 references)
- `parcel_per_km_shipping_charge` (`ParcelCategoryModel` — 2 references)
- `parcel_minimum_shipping_charge` (`ParcelCategoryModel` — 2 references)
- `total_size` (`ParcelInstructionModel` — 33 references)
- `limit` (`ParcelInstructionModel` — 13 references)
- `offset` (`ParcelInstructionModel` — 48 references)
- `id` (`ParcelInstructionModel` — 185 references)
- `instruction` (`ParcelInstructionModel` — 2 references)
- `status` (`ParcelInstructionModel` — 42 references)
- `created_at` (`ParcelInstructionModel` — 48 references)
- `updated_at` (`ParcelInstructionModel` — 38 references)
- `translationable_type` (`ParcelInstructionModel` — 10 references)
- `translationable_id` (`ParcelInstructionModel` — 10 references)
- `locale` (`ParcelInstructionModel` — 35 references)
- `key` (`ParcelInstructionModel` — 427 references)
- `value` (`ParcelInstructionModel` — 36 references)
- `banner_type` (`VideoContentModel` — 1 references)
- `banner_video` (`VideoContentModel` — 1 references)
- `banner_image_full_url` (`VideoContentModel` — 1 references)
- `banner_video_content_full_url` (`VideoContentModel` — 1 references)
- `id` (`VideoContentModel` — 185 references)
- `module_id` (`VideoContentModel` — 45 references)
- `key` (`VideoContentModel` — 427 references)
- *...and 21 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `section_title` (`VideoContentModel.sectionTitle`)
- `why_choose_url` (`WhyChooseModel.whyChooseUrl`)
- `why_choose_s3_url` (`WhyChooseModel.whyChooses3Url`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 3 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 3/64 fields (4.7%). Exact byte reduction requires live response measurement.

---

## subscriptionUri

**API Name:** `subscriptionUri`
**Endpoint:** `/api/v1/newsletter/subscribe`
**HTTP Method:** `POST`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 72 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`AddressModel` — 185 references)
- `address_type` (`AddressModel` — 16 references)
- `contact_person_number` (`AddressModel` — 16 references)
- `address` (`AddressModel` — 44 references)
- `additional_address` (`AddressModel` — 3 references)
- `latitude` (`AddressModel` — 47 references)
- `longitude` (`AddressModel` — 47 references)
- `zone_ids` (`AddressModel` — 30 references)
- `_method` (`AddressModel` — 5 references)
- `contact_person_name` (`AddressModel` — 14 references)
- `road` (`AddressModel` — 9 references)
- `house` (`AddressModel` — 11 references)
- `floor` (`AddressModel` — 15 references)
- `area_ids` (`AddressModel` — 6 references)
- `contact_person_email` (`AddressModel` — 33 references)
- `fixed_header_title` (`LandingModel` — 1 references)
- `fixed_header_sub_title` (`LandingModel` — 1 references)
- `fixed_header_image_full_url` (`LandingModel` — 1 references)
- `fixed_module_title` (`LandingModel` — 1 references)
- `fixed_module_sub_title` (`LandingModel` — 1 references)
- `fixed_location_title` (`LandingModel` — 1 references)
- `join_seller_title` (`LandingModel` — 1 references)
- `join_seller_sub_title` (`LandingModel` — 1 references)
- `join_seller_button_name` (`LandingModel` — 1 references)
- `join_delivery_man_title` (`LandingModel` — 1 references)
- `join_delivery_man_sub_title` (`LandingModel` — 1 references)
- `join_delivery_man_button_name` (`LandingModel` — 1 references)
- `download_user_app_title` (`LandingModel` — 1 references)
- `download_user_app_sub_title` (`LandingModel` — 1 references)
- `download_user_app_image_full_url` (`LandingModel` — 1 references)
- `download_user_app_links` (`LandingModel` — 1 references)
- `available_zone_status` (`LandingModel` — 1 references)
- `available_zone_title` (`LandingModel` — 1 references)
- `available_zone_short_description` (`LandingModel` — 1 references)
- `available_zone_image_full_url` (`LandingModel` — 1 references)
- `join_seller_status` (`LandingModel` — 1 references)
- `join_delivery_man_status` (`LandingModel` — 1 references)
- `id` (`LandingModel` — 185 references)
- `title` (`LandingModel` — 72 references)
- `image_full_url` (`LandingModel` — 80 references)
- *...and 29 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `join_seller_button_url` (`LandingModel.joinSellerButtonUrl`)
- `join_delivery_man_button_url` (`LandingModel.joinDeliveryManButtonUrl`)
- `available_zone_image` (`LandingModel.availableZoneImage`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 3 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 3/72 fields (4.2%). Exact byte reduction requires live response measurement.

---

## customerRemoveUri

**API Name:** `customerRemoveUri`
**Endpoint:** `/api/v1/customer/remove-account`
**HTTP Method:** `DELETE, POST`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 32 fields).

### 1. REQUIRED FIELDS – KEEP
- `verification_on` (`UpdateProfileResponseModel` — 3 references)
- `verification_medium` (`UpdateProfileResponseModel` — 2 references)
- `message` (`UpdateProfileResponseModel` — 48 references)
- `name` (`UpdateUserModel` — 124 references)
- `email` (`UpdateUserModel` — 35 references)
- `phone` (`UpdateUserModel` — 45 references)
- `otp` (`UpdateUserModel` — 13 references)
- `session_info` (`UpdateUserModel` — 1 references)
- `verification_on` (`UpdateUserModel` — 3 references)
- `verification_medium` (`UpdateUserModel` — 2 references)
- `id` (`UserInfoModel` — 185 references)
- `f_name` (`UserInfoModel` — 23 references)
- `l_name` (`UserInfoModel` — 23 references)
- `email` (`UserInfoModel` — 35 references)
- `image_full_url` (`UserInfoModel` — 80 references)
- `phone` (`UserInfoModel` — 45 references)
- `created_at` (`UserInfoModel` — 48 references)
- `password` (`UserInfoModel` — 6 references)
- `order_count` (`UserInfoModel` — 3 references)
- `wallet_balance` (`UserInfoModel` — 11 references)
- `loyalty_point` (`UserInfoModel` — 6 references)
- `ref_code` (`UserInfoModel` — 2 references)
- `userinfo` (`UserInfoModel` — 7 references)
- `is_valid_for_discount` (`UserInfoModel` — 4 references)
- `discount_amount` (`UserInfoModel` — 3 references)
- `discount_amount_type` (`UserInfoModel` — 1 references)
- `validity` (`UserInfoModel` — 3 references)
- `is_phone_verified` (`UserInfoModel` — 7 references)
- `is_email_verified` (`UserInfoModel` — 6 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `button_type` (`UpdateUserModel.buttonType`)
- `member_since_days` (`UserInfoModel.memberSinceDays`)
- `social_id` (`UserInfoModel.socialId`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 3 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 3/32 fields (9.4%). Exact byte reduction requires live response measurement.

---

## zoneListUri

**API Name:** `zoneListUri`
**Endpoint:** `/api/v1/zone/list`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 40 fields).

### 1. REQUIRED FIELDS – KEEP
- `f_name` (`DeliveryManBody` — 23 references)
- `l_name` (`DeliveryManBody` — 23 references)
- `phone` (`DeliveryManBody` — 45 references)
- `email` (`DeliveryManBody` — 35 references)
- `password` (`DeliveryManBody` — 6 references)
- `zone_id` (`DeliveryManBody` — 35 references)
- `vehicle_id` (`DeliveryManBody` — 1 references)
- `id` (`DeliveryManVehicleModel` — 185 references)
- `type` (`DeliveryManVehicleModel` — 43 references)
- `id` (`ModuleModel` — 185 references)
- `module_name` (`ModuleModel` — 12 references)
- `module_type` (`ModuleModel` — 57 references)
- `thumbnail_full_url` (`ModuleModel` — 2 references)
- `icon_full_url` (`ModuleModel` — 6 references)
- `theme_id` (`ModuleModel` — 5 references)
- `description` (`ModuleModel` — 35 references)
- `stores_count` (`ModuleModel` — 5 references)
- `created_at` (`ModuleModel` — 48 references)
- `updated_at` (`ModuleModel` — 38 references)
- `name` (`ModuleModel` — 124 references)
- `status` (`ModuleModel` — 42 references)
- `cash_on_delivery` (`ModuleModel` — 8 references)
- `digital_payment` (`ModuleModel` — 8 references)
- `id` (`ZoneDataModel` — 185 references)
- `name` (`ZoneDataModel` — 124 references)
- `status` (`ZoneDataModel` — 42 references)
- `created_at` (`ZoneDataModel` — 48 references)
- `updated_at` (`ZoneDataModel` — 38 references)
- `minimum_shipping_charge` (`ZoneDataModel` — 8 references)
- `per_km_shipping_charge` (`ZoneDataModel` — 8 references)
- `type` (`ZoneDataModel` — 43 references)
- `lat` (`ZoneDataModel` — 14 references)
- `lng` (`ZoneDataModel` — 14 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `identity_type` (`DeliveryManBody.identityType`)
- `identity_number` (`DeliveryManBody.identityNumber`)
- `earning` (`DeliveryManBody.earning`)
- `coordinates` (`ZoneDataModel.coordinates`)
- `restaurant_wise_topic` (`ZoneDataModel.restaurantWiseTopic`)
- `customer_wise_topic` (`ZoneDataModel.customerWiseTopic`)
- `deliveryman_wise_topic` (`ZoneDataModel.deliverymanWiseTopic`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 7 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 7/40 fields (17.5%). Exact byte reduction requires live response measurement.

---

## storeRegisterUri

**API Name:** `storeRegisterUri`
**Endpoint:** `/api/v1/auth/vendor/register`
**HTTP Method:** `POST (Multipart)`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 56 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`PackageModel` — 185 references)
- `package_name` (`PackageModel` — 1 references)
- `price` (`PackageModel` — 31 references)
- `validity` (`PackageModel` — 3 references)
- `max_order` (`PackageModel` — 2 references)
- `max_product` (`PackageModel` — 2 references)
- `pos` (`PackageModel` — 2 references)
- `mobile_app` (`PackageModel` — 2 references)
- `chat` (`PackageModel` — 7 references)
- `review` (`PackageModel` — 4 references)
- `self_delivery` (`PackageModel` — 2 references)
- `status` (`PackageModel` — 42 references)
- `created_at` (`PackageModel` — 48 references)
- `updated_at` (`PackageModel` — 38 references)
- `colour` (`PackageModel` — 131 references)
- `tax` (`StoreBodyModel` — 7 references)
- `lat` (`StoreBodyModel` — 14 references)
- `lng` (`StoreBodyModel` — 14 references)
- `f_name` (`StoreBodyModel` — 23 references)
- `l_name` (`StoreBodyModel` — 23 references)
- `phone` (`StoreBodyModel` — 45 references)
- `email` (`StoreBodyModel` — 35 references)
- `password` (`StoreBodyModel` — 6 references)
- `zone_id` (`StoreBodyModel` — 35 references)
- `module_id` (`StoreBodyModel` — 45 references)
- `business_plan` (`StoreBodyModel` — 1 references)
- `package_id` (`StoreBodyModel` — 4 references)
- `type` (`StoreBodyModel` — 43 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `default` (`PackageModel.def`)
- `translation` (`StoreBodyModel.translation`)
- `min_delivery_time` (`StoreBodyModel.minDeliveryTime`)
- `max_delivery_time` (`StoreBodyModel.maxDeliveryTime`)
- `iban` (`StoreBodyModel.iban`)
- `delivery_time_type` (`StoreBodyModel.deliveryTimeType`)
- `pickup_zone_id` (`StoreBodyModel.pickUpZoneIds`)
- `national_address` (`StoreBodyModel.nationalAddress`)
- `cr_number` (`StoreBodyModel.crNumber`)
- `organisation_id_number` (`StoreBodyModel.organisationId`)
- `vat_included` (`StoreBodyModel.isVatIncluded`)
- `management_contact_no` (`StoreBodyModel.mgmtContact`)
- `management_email` (`StoreBodyModel.mgmtEmail`)
- `management_contact_no_marketing` (`StoreBodyModel.mgmtContactMarketing`)
- `management_email_marketing` (`StoreBodyModel.mgmtEmailMarketing`)
- `number_of_branches` (`StoreBodyModel.numberOfBranches`)
- `branch_name` (`StoreBodyModel.branchName`)
- `branch_google_map_location` (`StoreBodyModel.branchLocation`)
- `branch_coordinates` (`StoreBodyModel.branchCoordinates`)
- `branch_contact` (`StoreBodyModel.branchContact`)
- `bank_name` (`StoreBodyModel.bankName`)
- `beneficiary_name` (`StoreBodyModel.beneficiaryName`)
- `accounting_finance_email` (`StoreBodyModel.accountingEmail`)
- `owner_contact_email` (`StoreBodyModel.ownerContactEmail`)
- `manager_name` (`StoreBodyModel.managerName`)
- `manager_contact_no` (`StoreBodyModel.managerContact`)
- `manager_contact_email` (`StoreBodyModel.managerEmail`)
- `account_vat` (`StoreBodyModel.vatNumber`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 28 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 28/56 fields (50.0%). Exact byte reduction requires live response measurement.

---

## dmRegisterUri

**API Name:** `dmRegisterUri`
**Endpoint:** `/api/v1/auth/delivery-man/store`
**HTTP Method:** `POST (Multipart)`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 40 fields).

### 1. REQUIRED FIELDS – KEEP
- `f_name` (`DeliveryManBody` — 23 references)
- `l_name` (`DeliveryManBody` — 23 references)
- `phone` (`DeliveryManBody` — 45 references)
- `email` (`DeliveryManBody` — 35 references)
- `password` (`DeliveryManBody` — 6 references)
- `zone_id` (`DeliveryManBody` — 35 references)
- `vehicle_id` (`DeliveryManBody` — 1 references)
- `id` (`DeliveryManVehicleModel` — 185 references)
- `type` (`DeliveryManVehicleModel` — 43 references)
- `id` (`ModuleModel` — 185 references)
- `module_name` (`ModuleModel` — 12 references)
- `module_type` (`ModuleModel` — 57 references)
- `thumbnail_full_url` (`ModuleModel` — 2 references)
- `icon_full_url` (`ModuleModel` — 6 references)
- `theme_id` (`ModuleModel` — 5 references)
- `description` (`ModuleModel` — 35 references)
- `stores_count` (`ModuleModel` — 5 references)
- `created_at` (`ModuleModel` — 48 references)
- `updated_at` (`ModuleModel` — 38 references)
- `name` (`ModuleModel` — 124 references)
- `status` (`ModuleModel` — 42 references)
- `cash_on_delivery` (`ModuleModel` — 8 references)
- `digital_payment` (`ModuleModel` — 8 references)
- `id` (`ZoneDataModel` — 185 references)
- `name` (`ZoneDataModel` — 124 references)
- `status` (`ZoneDataModel` — 42 references)
- `created_at` (`ZoneDataModel` — 48 references)
- `updated_at` (`ZoneDataModel` — 38 references)
- `minimum_shipping_charge` (`ZoneDataModel` — 8 references)
- `per_km_shipping_charge` (`ZoneDataModel` — 8 references)
- `type` (`ZoneDataModel` — 43 references)
- `lat` (`ZoneDataModel` — 14 references)
- `lng` (`ZoneDataModel` — 14 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `identity_type` (`DeliveryManBody.identityType`)
- `identity_number` (`DeliveryManBody.identityNumber`)
- `earning` (`DeliveryManBody.earning`)
- `coordinates` (`ZoneDataModel.coordinates`)
- `restaurant_wise_topic` (`ZoneDataModel.restaurantWiseTopic`)
- `customer_wise_topic` (`ZoneDataModel.customerWiseTopic`)
- `deliveryman_wise_topic` (`ZoneDataModel.deliverymanWiseTopic`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 7 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 7/40 fields (17.5%). Exact byte reduction requires live response measurement.

---

## refundReasonUri

**API Name:** `refundReasonUri`
**Endpoint:** `/api/v1/customer/order/refund-reasons`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 134 fields).

### 1. REQUIRED FIELDS – KEEP
- `total_size` (`CancellationData` — 33 references)
- `limit` (`CancellationData` — 13 references)
- `offset` (`CancellationData` — 48 references)
- `id` (`CancellationData` — 185 references)
- `reason` (`CancellationData` — 5 references)
- `user_type` (`CancellationData` — 2 references)
- `status` (`CancellationData` — 42 references)
- `created_at` (`CancellationData` — 48 references)
- `updated_at` (`CancellationData` — 38 references)
- `total_size` (`OrderCancellationBody` — 33 references)
- `limit` (`OrderCancellationBody` — 13 references)
- `offset` (`OrderCancellationBody` — 48 references)
- `id` (`OrderCancellationBody` — 185 references)
- `reason` (`OrderCancellationBody` — 5 references)
- `user_type` (`OrderCancellationBody` — 2 references)
- `status` (`OrderCancellationBody` — 42 references)
- `created_at` (`OrderCancellationBody` — 48 references)
- `updated_at` (`OrderCancellationBody` — 38 references)
- `id` (`OrderDetailsModel` — 185 references)
- `item_id` (`OrderDetailsModel` — 4 references)
- `order_id` (`OrderDetailsModel` — 22 references)
- `price` (`OrderDetailsModel` — 31 references)
- `item_details` (`OrderDetailsModel` — 4 references)
- `discount_type` (`OrderDetailsModel` — 40 references)
- `quantity` (`OrderDetailsModel` — 16 references)
- `created_at` (`OrderDetailsModel` — 48 references)
- `updated_at` (`OrderDetailsModel` — 38 references)
- `item_campaign_id` (`OrderDetailsModel` — 2 references)
- `image_full_url` (`OrderDetailsModel` — 80 references)
- `is_guest` (`OrderDetailsModel` — 3 references)
- `name` (`OrderDetailsModel` — 124 references)
- `total_size` (`PaginatedOrderModel` — 33 references)
- `limit` (`PaginatedOrderModel` — 13 references)
- `id` (`PaginatedOrderModel` — 185 references)
- `user_id` (`PaginatedOrderModel` — 8 references)
- `order_amount` (`PaginatedOrderModel` — 9 references)
- `coupon_discount_amount` (`PaginatedOrderModel` — 1 references)
- `payment_status` (`PaginatedOrderModel` — 6 references)
- `order_status` (`PaginatedOrderModel` — 12 references)
- `total_tax_amount` (`PaginatedOrderModel` — 1 references)
- *...and 80 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `discount_on_item` (`OrderDetailsModel.discountOnItem`)
- `tax_amount` (`OrderDetailsModel.taxAmount`)
- `variant` (`OrderDetailsModel.variant`)
- `total_add_on_price` (`OrderDetailsModel.totalAddOnPrice`)
- `coupon_discount_title` (`PaginatedOrderModel.couponDiscountTitle`)
- `coupon_code` (`PaginatedOrderModel.couponCode`)
- `canceled` (`PaginatedOrderModel.canceled`)
- `refund_requested` (`PaginatedOrderModel.refundRequested`)
- `refunded` (`PaginatedOrderModel.refunded`)
- `failed` (`PaginatedOrderModel.failed`)
- `refund_cancellation_note` (`PaginatedOrderModel.refundCancellationNote`)
- `refund_customer_note` (`PaginatedOrderModel.refundCustomerNote`)
- `processing_time` (`PaginatedOrderModel.processingTime`)
- `available` (`PaginatedOrderModel.available`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 14 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 14/134 fields (10.4%). Exact byte reduction requires live response measurement.

---

## supportReasonUri

**API Name:** `supportReasonUri`
**Endpoint:** `/api/v1/customer/automated-message`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 134 fields).

### 1. REQUIRED FIELDS – KEEP
- `total_size` (`CancellationData` — 33 references)
- `limit` (`CancellationData` — 13 references)
- `offset` (`CancellationData` — 48 references)
- `id` (`CancellationData` — 185 references)
- `reason` (`CancellationData` — 5 references)
- `user_type` (`CancellationData` — 2 references)
- `status` (`CancellationData` — 42 references)
- `created_at` (`CancellationData` — 48 references)
- `updated_at` (`CancellationData` — 38 references)
- `total_size` (`OrderCancellationBody` — 33 references)
- `limit` (`OrderCancellationBody` — 13 references)
- `offset` (`OrderCancellationBody` — 48 references)
- `id` (`OrderCancellationBody` — 185 references)
- `reason` (`OrderCancellationBody` — 5 references)
- `user_type` (`OrderCancellationBody` — 2 references)
- `status` (`OrderCancellationBody` — 42 references)
- `created_at` (`OrderCancellationBody` — 48 references)
- `updated_at` (`OrderCancellationBody` — 38 references)
- `id` (`OrderDetailsModel` — 185 references)
- `item_id` (`OrderDetailsModel` — 4 references)
- `order_id` (`OrderDetailsModel` — 22 references)
- `price` (`OrderDetailsModel` — 31 references)
- `item_details` (`OrderDetailsModel` — 4 references)
- `discount_type` (`OrderDetailsModel` — 40 references)
- `quantity` (`OrderDetailsModel` — 16 references)
- `created_at` (`OrderDetailsModel` — 48 references)
- `updated_at` (`OrderDetailsModel` — 38 references)
- `item_campaign_id` (`OrderDetailsModel` — 2 references)
- `image_full_url` (`OrderDetailsModel` — 80 references)
- `is_guest` (`OrderDetailsModel` — 3 references)
- `name` (`OrderDetailsModel` — 124 references)
- `total_size` (`PaginatedOrderModel` — 33 references)
- `limit` (`PaginatedOrderModel` — 13 references)
- `id` (`PaginatedOrderModel` — 185 references)
- `user_id` (`PaginatedOrderModel` — 8 references)
- `order_amount` (`PaginatedOrderModel` — 9 references)
- `coupon_discount_amount` (`PaginatedOrderModel` — 1 references)
- `payment_status` (`PaginatedOrderModel` — 6 references)
- `order_status` (`PaginatedOrderModel` — 12 references)
- `total_tax_amount` (`PaginatedOrderModel` — 1 references)
- *...and 80 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `discount_on_item` (`OrderDetailsModel.discountOnItem`)
- `tax_amount` (`OrderDetailsModel.taxAmount`)
- `variant` (`OrderDetailsModel.variant`)
- `total_add_on_price` (`OrderDetailsModel.totalAddOnPrice`)
- `coupon_discount_title` (`PaginatedOrderModel.couponDiscountTitle`)
- `coupon_code` (`PaginatedOrderModel.couponCode`)
- `canceled` (`PaginatedOrderModel.canceled`)
- `refund_requested` (`PaginatedOrderModel.refundRequested`)
- `refunded` (`PaginatedOrderModel.refunded`)
- `failed` (`PaginatedOrderModel.failed`)
- `refund_cancellation_note` (`PaginatedOrderModel.refundCancellationNote`)
- `refund_customer_note` (`PaginatedOrderModel.refundCustomerNote`)
- `processing_time` (`PaginatedOrderModel.processingTime`)
- `available` (`PaginatedOrderModel.available`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 14 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 14/134 fields (10.4%). Exact byte reduction requires live response measurement.

---

## refundRequestUri

**API Name:** `refundRequestUri`
**Endpoint:** `/api/v1/customer/order/refund-request`
**HTTP Method:** `POST (Multipart)`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 134 fields).

### 1. REQUIRED FIELDS – KEEP
- `total_size` (`CancellationData` — 33 references)
- `limit` (`CancellationData` — 13 references)
- `offset` (`CancellationData` — 48 references)
- `id` (`CancellationData` — 185 references)
- `reason` (`CancellationData` — 5 references)
- `user_type` (`CancellationData` — 2 references)
- `status` (`CancellationData` — 42 references)
- `created_at` (`CancellationData` — 48 references)
- `updated_at` (`CancellationData` — 38 references)
- `total_size` (`OrderCancellationBody` — 33 references)
- `limit` (`OrderCancellationBody` — 13 references)
- `offset` (`OrderCancellationBody` — 48 references)
- `id` (`OrderCancellationBody` — 185 references)
- `reason` (`OrderCancellationBody` — 5 references)
- `user_type` (`OrderCancellationBody` — 2 references)
- `status` (`OrderCancellationBody` — 42 references)
- `created_at` (`OrderCancellationBody` — 48 references)
- `updated_at` (`OrderCancellationBody` — 38 references)
- `id` (`OrderDetailsModel` — 185 references)
- `item_id` (`OrderDetailsModel` — 4 references)
- `order_id` (`OrderDetailsModel` — 22 references)
- `price` (`OrderDetailsModel` — 31 references)
- `item_details` (`OrderDetailsModel` — 4 references)
- `discount_type` (`OrderDetailsModel` — 40 references)
- `quantity` (`OrderDetailsModel` — 16 references)
- `created_at` (`OrderDetailsModel` — 48 references)
- `updated_at` (`OrderDetailsModel` — 38 references)
- `item_campaign_id` (`OrderDetailsModel` — 2 references)
- `image_full_url` (`OrderDetailsModel` — 80 references)
- `is_guest` (`OrderDetailsModel` — 3 references)
- `name` (`OrderDetailsModel` — 124 references)
- `total_size` (`PaginatedOrderModel` — 33 references)
- `limit` (`PaginatedOrderModel` — 13 references)
- `id` (`PaginatedOrderModel` — 185 references)
- `user_id` (`PaginatedOrderModel` — 8 references)
- `order_amount` (`PaginatedOrderModel` — 9 references)
- `coupon_discount_amount` (`PaginatedOrderModel` — 1 references)
- `payment_status` (`PaginatedOrderModel` — 6 references)
- `order_status` (`PaginatedOrderModel` — 12 references)
- `total_tax_amount` (`PaginatedOrderModel` — 1 references)
- *...and 80 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `discount_on_item` (`OrderDetailsModel.discountOnItem`)
- `tax_amount` (`OrderDetailsModel.taxAmount`)
- `variant` (`OrderDetailsModel.variant`)
- `total_add_on_price` (`OrderDetailsModel.totalAddOnPrice`)
- `coupon_discount_title` (`PaginatedOrderModel.couponDiscountTitle`)
- `coupon_code` (`PaginatedOrderModel.couponCode`)
- `canceled` (`PaginatedOrderModel.canceled`)
- `refund_requested` (`PaginatedOrderModel.refundRequested`)
- `refunded` (`PaginatedOrderModel.refunded`)
- `failed` (`PaginatedOrderModel.failed`)
- `refund_cancellation_note` (`PaginatedOrderModel.refundCancellationNote`)
- `refund_customer_note` (`PaginatedOrderModel.refundCustomerNote`)
- `processing_time` (`PaginatedOrderModel.processingTime`)
- `available` (`PaginatedOrderModel.available`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 14 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 14/134 fields (10.4%). Exact byte reduction requires live response measurement.

---

## vehicleChargeUri

**API Name:** `vehicleChargeUri`
**Endpoint:** `/api/v1/vehicle/extra_charge`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 52 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`OfflineMethodModel` — 185 references)
- `method_name` (`OfflineMethodModel` — 3 references)
- `status` (`OfflineMethodModel` — 42 references)
- `created_at` (`OfflineMethodModel` — 48 references)
- `updated_at` (`OfflineMethodModel` — 38 references)
- `input_name` (`OfflineMethodModel` — 3 references)
- `input_data` (`OfflineMethodModel` — 3 references)
- `customer_input` (`OfflineMethodModel` — 1 references)
- `customer_placeholder` (`OfflineMethodModel` — 1 references)
- `is_required` (`OfflineMethodModel` — 1 references)
- `order_type` (`PlaceOrderBodyModel` — 19 references)
- `payment_method` (`PlaceOrderBodyModel` — 8 references)
- `order_note` (`PlaceOrderBodyModel` — 2 references)
- `coupon_code` (`PlaceOrderBodyModel` — 1 references)
- `store_id` (`PlaceOrderBodyModel` — 40 references)
- `schedule_at` (`PlaceOrderBodyModel` — 4 references)
- `address` (`PlaceOrderBodyModel` — 45 references)
- `receiver_details` (`PlaceOrderBodyModel` — 6 references)
- `latitude` (`PlaceOrderBodyModel` — 48 references)
- `longitude` (`PlaceOrderBodyModel` — 48 references)
- `contact_person_name` (`PlaceOrderBodyModel` — 15 references)
- `contact_person_number` (`PlaceOrderBodyModel` — 17 references)
- `address_type` (`PlaceOrderBodyModel` — 17 references)
- `charge_payer` (`PlaceOrderBodyModel` — 2 references)
- `road` (`PlaceOrderBodyModel` — 10 references)
- `apartment` (`PlaceOrderBodyModel` — 12 references)
- `floor` (`PlaceOrderBodyModel` — 16 references)
- `dm_tips` (`PlaceOrderBodyModel` — 3 references)
- `unavailable_item_note` (`PlaceOrderBodyModel` — 2 references)
- `delivery_instruction` (`PlaceOrderBodyModel` — 2 references)
- `cutlery` (`PlaceOrderBodyModel` — 4 references)
- `guest_id` (`PlaceOrderBodyModel` — 11 references)
- `extra_packaging_amount` (`PlaceOrderBodyModel` — 7 references)
- `password` (`PlaceOrderBodyModel` — 7 references)
- `item_id` (`PlaceOrderBodyModel` — 5 references)
- `item_campaign_id` (`PlaceOrderBodyModel` — 3 references)
- `price` (`PlaceOrderBodyModel` — 32 references)
- `variant` (`PlaceOrderBodyModel` — 1 references)
- `quantity` (`PlaceOrderBodyModel` — 17 references)
- `add_on_ids` (`PlaceOrderBodyModel` — 5 references)
- *...and 6 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `sender_zone_id` (`PlaceOrderBodyModel.senderZoneId`)
- `parcel_category_id` (`PlaceOrderBodyModel.parcelCategoryId`)
- `partial_payment` (`PlaceOrderBodyModel.partialPayment`)
- `contact_person_email` (`PlaceOrderBodyModel.guestEmail`)
- `create_new_user` (`PlaceOrderBodyModel.createNewUser`)
- `cart_id` (`PlaceOrderBodyModel.cartId`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 6 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 6/52 fields (11.5%). Exact byte reduction requires live response measurement.

---

## vehiclesUri

**API Name:** `vehiclesUri`
**Endpoint:** `/api/v1/get-vehicles`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 40 fields).

### 1. REQUIRED FIELDS – KEEP
- `f_name` (`DeliveryManBody` — 23 references)
- `l_name` (`DeliveryManBody` — 23 references)
- `phone` (`DeliveryManBody` — 45 references)
- `email` (`DeliveryManBody` — 35 references)
- `password` (`DeliveryManBody` — 6 references)
- `zone_id` (`DeliveryManBody` — 35 references)
- `vehicle_id` (`DeliveryManBody` — 1 references)
- `id` (`DeliveryManVehicleModel` — 185 references)
- `type` (`DeliveryManVehicleModel` — 43 references)
- `id` (`ModuleModel` — 185 references)
- `module_name` (`ModuleModel` — 12 references)
- `module_type` (`ModuleModel` — 57 references)
- `thumbnail_full_url` (`ModuleModel` — 2 references)
- `icon_full_url` (`ModuleModel` — 6 references)
- `theme_id` (`ModuleModel` — 5 references)
- `description` (`ModuleModel` — 35 references)
- `stores_count` (`ModuleModel` — 5 references)
- `created_at` (`ModuleModel` — 48 references)
- `updated_at` (`ModuleModel` — 38 references)
- `name` (`ModuleModel` — 124 references)
- `status` (`ModuleModel` — 42 references)
- `cash_on_delivery` (`ModuleModel` — 8 references)
- `digital_payment` (`ModuleModel` — 8 references)
- `id` (`ZoneDataModel` — 185 references)
- `name` (`ZoneDataModel` — 124 references)
- `status` (`ZoneDataModel` — 42 references)
- `created_at` (`ZoneDataModel` — 48 references)
- `updated_at` (`ZoneDataModel` — 38 references)
- `minimum_shipping_charge` (`ZoneDataModel` — 8 references)
- `per_km_shipping_charge` (`ZoneDataModel` — 8 references)
- `type` (`ZoneDataModel` — 43 references)
- `lat` (`ZoneDataModel` — 14 references)
- `lng` (`ZoneDataModel` — 14 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `identity_type` (`DeliveryManBody.identityType`)
- `identity_number` (`DeliveryManBody.identityNumber`)
- `earning` (`DeliveryManBody.earning`)
- `coordinates` (`ZoneDataModel.coordinates`)
- `restaurant_wise_topic` (`ZoneDataModel.restaurantWiseTopic`)
- `customer_wise_topic` (`ZoneDataModel.customerWiseTopic`)
- `deliveryman_wise_topic` (`ZoneDataModel.deliverymanWiseTopic`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 7 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 7/40 fields (17.5%). Exact byte reduction requires live response measurement.

---

## storeRecommendedItemUri

**API Name:** `storeRecommendedItemUri`
**Endpoint:** `/api/v1/items/recommended`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 211 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`AddressModel` — 185 references)
- `address_type` (`AddressModel` — 16 references)
- `contact_person_number` (`AddressModel` — 16 references)
- `address` (`AddressModel` — 44 references)
- `additional_address` (`AddressModel` — 3 references)
- `latitude` (`AddressModel` — 47 references)
- `longitude` (`AddressModel` — 47 references)
- `zone_ids` (`AddressModel` — 30 references)
- `_method` (`AddressModel` — 5 references)
- `contact_person_name` (`AddressModel` — 14 references)
- `road` (`AddressModel` — 9 references)
- `house` (`AddressModel` — 11 references)
- `floor` (`AddressModel` — 15 references)
- `area_ids` (`AddressModel` — 6 references)
- `contact_person_email` (`AddressModel` — 33 references)
- `total_size` (`CartSuggestItemModel` — 33 references)
- `limit` (`CartSuggestItemModel` — 13 references)
- `offset` (`CartSuggestItemModel` — 48 references)
- `total_size` (`ItemModel` — 33 references)
- `limit` (`ItemModel` — 13 references)
- `id` (`ItemModel` — 185 references)
- `name` (`ItemModel` — 124 references)
- `description` (`ItemModel` — 35 references)
- `image_full_url` (`ItemModel` — 80 references)
- `category_id` (`ItemModel` — 4 references)
- `price` (`ItemModel` — 31 references)
- `tax` (`ItemModel` — 7 references)
- `discount` (`ItemModel` — 44 references)
- `discount_type` (`ItemModel` — 40 references)
- `available_time_starts` (`ItemModel` — 10 references)
- `available_time_ends` (`ItemModel` — 9 references)
- `store_id` (`ItemModel` — 39 references)
- `store_name` (`ItemModel` — 17 references)
- `zone_id` (`ItemModel` — 35 references)
- `store_discount` (`ItemModel` — 20 references)
- `schedule_order` (`ItemModel` — 8 references)
- `avg_rating` (`ItemModel` — 32 references)
- `rating_count` (`ItemModel` — 28 references)
- `module_id` (`ItemModel` — 45 references)
- `module_type` (`ItemModel` — 57 references)
- *...and 161 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `created_by` (`StoreBannerModel.createdBy`)
- `pos_system` (`StoreModel.posSystem`)
- `attributes` (`StoreModel.attributes`)
- `tax_type` (`StoreModel.taxType`)
- `unit_id` (`StoreModel.unitId`)
- `recommended` (`StoreModel.recommended`)
- `maximum_cart_quantity` (`StoreModel.maximumCartQuantity`)
- `is_approved` (`StoreModel.isApproved`)
- `expiry_date` (`StoreModel.expiryDate`)
- `total_package_renewed` (`StoreModel.totalPackageRenewed`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 10 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 10/211 fields (4.7%). Exact byte reduction requires live response measurement.

---

## orderCancellationUri

**API Name:** `orderCancellationUri`
**Endpoint:** `/api/v1/customer/order/cancellation-reasons`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 134 fields).

### 1. REQUIRED FIELDS – KEEP
- `total_size` (`CancellationData` — 33 references)
- `limit` (`CancellationData` — 13 references)
- `offset` (`CancellationData` — 48 references)
- `id` (`CancellationData` — 185 references)
- `reason` (`CancellationData` — 5 references)
- `user_type` (`CancellationData` — 2 references)
- `status` (`CancellationData` — 42 references)
- `created_at` (`CancellationData` — 48 references)
- `updated_at` (`CancellationData` — 38 references)
- `total_size` (`OrderCancellationBody` — 33 references)
- `limit` (`OrderCancellationBody` — 13 references)
- `offset` (`OrderCancellationBody` — 48 references)
- `id` (`OrderCancellationBody` — 185 references)
- `reason` (`OrderCancellationBody` — 5 references)
- `user_type` (`OrderCancellationBody` — 2 references)
- `status` (`OrderCancellationBody` — 42 references)
- `created_at` (`OrderCancellationBody` — 48 references)
- `updated_at` (`OrderCancellationBody` — 38 references)
- `id` (`OrderDetailsModel` — 185 references)
- `item_id` (`OrderDetailsModel` — 4 references)
- `order_id` (`OrderDetailsModel` — 22 references)
- `price` (`OrderDetailsModel` — 31 references)
- `item_details` (`OrderDetailsModel` — 4 references)
- `discount_type` (`OrderDetailsModel` — 40 references)
- `quantity` (`OrderDetailsModel` — 16 references)
- `created_at` (`OrderDetailsModel` — 48 references)
- `updated_at` (`OrderDetailsModel` — 38 references)
- `item_campaign_id` (`OrderDetailsModel` — 2 references)
- `image_full_url` (`OrderDetailsModel` — 80 references)
- `is_guest` (`OrderDetailsModel` — 3 references)
- `name` (`OrderDetailsModel` — 124 references)
- `total_size` (`PaginatedOrderModel` — 33 references)
- `limit` (`PaginatedOrderModel` — 13 references)
- `id` (`PaginatedOrderModel` — 185 references)
- `user_id` (`PaginatedOrderModel` — 8 references)
- `order_amount` (`PaginatedOrderModel` — 9 references)
- `coupon_discount_amount` (`PaginatedOrderModel` — 1 references)
- `payment_status` (`PaginatedOrderModel` — 6 references)
- `order_status` (`PaginatedOrderModel` — 12 references)
- `total_tax_amount` (`PaginatedOrderModel` — 1 references)
- *...and 80 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `discount_on_item` (`OrderDetailsModel.discountOnItem`)
- `tax_amount` (`OrderDetailsModel.taxAmount`)
- `variant` (`OrderDetailsModel.variant`)
- `total_add_on_price` (`OrderDetailsModel.totalAddOnPrice`)
- `coupon_discount_title` (`PaginatedOrderModel.couponDiscountTitle`)
- `coupon_code` (`PaginatedOrderModel.couponCode`)
- `canceled` (`PaginatedOrderModel.canceled`)
- `refund_requested` (`PaginatedOrderModel.refundRequested`)
- `refunded` (`PaginatedOrderModel.refunded`)
- `failed` (`PaginatedOrderModel.failed`)
- `refund_cancellation_note` (`PaginatedOrderModel.refundCancellationNote`)
- `refund_customer_note` (`PaginatedOrderModel.refundCustomerNote`)
- `processing_time` (`PaginatedOrderModel.processingTime`)
- `available` (`PaginatedOrderModel.available`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 14 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 14/134 fields (10.4%). Exact byte reduction requires live response measurement.

---

## cartStoreSuggestedItemsUri

**API Name:** `cartStoreSuggestedItemsUri`
**Endpoint:** `/api/v1/items/suggested`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 211 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`AddressModel` — 185 references)
- `address_type` (`AddressModel` — 16 references)
- `contact_person_number` (`AddressModel` — 16 references)
- `address` (`AddressModel` — 44 references)
- `additional_address` (`AddressModel` — 3 references)
- `latitude` (`AddressModel` — 47 references)
- `longitude` (`AddressModel` — 47 references)
- `zone_ids` (`AddressModel` — 30 references)
- `_method` (`AddressModel` — 5 references)
- `contact_person_name` (`AddressModel` — 14 references)
- `road` (`AddressModel` — 9 references)
- `house` (`AddressModel` — 11 references)
- `floor` (`AddressModel` — 15 references)
- `area_ids` (`AddressModel` — 6 references)
- `contact_person_email` (`AddressModel` — 33 references)
- `total_size` (`CartSuggestItemModel` — 33 references)
- `limit` (`CartSuggestItemModel` — 13 references)
- `offset` (`CartSuggestItemModel` — 48 references)
- `total_size` (`ItemModel` — 33 references)
- `limit` (`ItemModel` — 13 references)
- `id` (`ItemModel` — 185 references)
- `name` (`ItemModel` — 124 references)
- `description` (`ItemModel` — 35 references)
- `image_full_url` (`ItemModel` — 80 references)
- `category_id` (`ItemModel` — 4 references)
- `price` (`ItemModel` — 31 references)
- `tax` (`ItemModel` — 7 references)
- `discount` (`ItemModel` — 44 references)
- `discount_type` (`ItemModel` — 40 references)
- `available_time_starts` (`ItemModel` — 10 references)
- `available_time_ends` (`ItemModel` — 9 references)
- `store_id` (`ItemModel` — 39 references)
- `store_name` (`ItemModel` — 17 references)
- `zone_id` (`ItemModel` — 35 references)
- `store_discount` (`ItemModel` — 20 references)
- `schedule_order` (`ItemModel` — 8 references)
- `avg_rating` (`ItemModel` — 32 references)
- `rating_count` (`ItemModel` — 28 references)
- `module_id` (`ItemModel` — 45 references)
- `module_type` (`ItemModel` — 57 references)
- *...and 161 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `created_by` (`StoreBannerModel.createdBy`)
- `pos_system` (`StoreModel.posSystem`)
- `attributes` (`StoreModel.attributes`)
- `tax_type` (`StoreModel.taxType`)
- `unit_id` (`StoreModel.unitId`)
- `recommended` (`StoreModel.recommended`)
- `maximum_cart_quantity` (`StoreModel.maximumCartQuantity`)
- `is_approved` (`StoreModel.isApproved`)
- `expiry_date` (`StoreModel.expiryDate`)
- `total_package_renewed` (`StoreModel.totalPackageRenewed`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 10 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 10/211 fields (4.7%). Exact byte reduction requires live response measurement.

---

## landingPageUri

**API Name:** `landingPageUri`
**Endpoint:** `/api/v1/flutter-landing-page`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 72 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`AddressModel` — 185 references)
- `address_type` (`AddressModel` — 16 references)
- `contact_person_number` (`AddressModel` — 16 references)
- `address` (`AddressModel` — 44 references)
- `additional_address` (`AddressModel` — 3 references)
- `latitude` (`AddressModel` — 47 references)
- `longitude` (`AddressModel` — 47 references)
- `zone_ids` (`AddressModel` — 30 references)
- `_method` (`AddressModel` — 5 references)
- `contact_person_name` (`AddressModel` — 14 references)
- `road` (`AddressModel` — 9 references)
- `house` (`AddressModel` — 11 references)
- `floor` (`AddressModel` — 15 references)
- `area_ids` (`AddressModel` — 6 references)
- `contact_person_email` (`AddressModel` — 33 references)
- `fixed_header_title` (`LandingModel` — 1 references)
- `fixed_header_sub_title` (`LandingModel` — 1 references)
- `fixed_header_image_full_url` (`LandingModel` — 1 references)
- `fixed_module_title` (`LandingModel` — 1 references)
- `fixed_module_sub_title` (`LandingModel` — 1 references)
- `fixed_location_title` (`LandingModel` — 1 references)
- `join_seller_title` (`LandingModel` — 1 references)
- `join_seller_sub_title` (`LandingModel` — 1 references)
- `join_seller_button_name` (`LandingModel` — 1 references)
- `join_delivery_man_title` (`LandingModel` — 1 references)
- `join_delivery_man_sub_title` (`LandingModel` — 1 references)
- `join_delivery_man_button_name` (`LandingModel` — 1 references)
- `download_user_app_title` (`LandingModel` — 1 references)
- `download_user_app_sub_title` (`LandingModel` — 1 references)
- `download_user_app_image_full_url` (`LandingModel` — 1 references)
- `download_user_app_links` (`LandingModel` — 1 references)
- `available_zone_status` (`LandingModel` — 1 references)
- `available_zone_title` (`LandingModel` — 1 references)
- `available_zone_short_description` (`LandingModel` — 1 references)
- `available_zone_image_full_url` (`LandingModel` — 1 references)
- `join_seller_status` (`LandingModel` — 1 references)
- `join_delivery_man_status` (`LandingModel` — 1 references)
- `id` (`LandingModel` — 185 references)
- `title` (`LandingModel` — 72 references)
- `image_full_url` (`LandingModel` — 80 references)
- *...and 29 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `join_seller_button_url` (`LandingModel.joinSellerButtonUrl`)
- `join_delivery_man_button_url` (`LandingModel.joinDeliveryManButtonUrl`)
- `available_zone_image` (`LandingModel.availableZoneImage`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 3 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 3/72 fields (4.2%). Exact byte reduction requires live response measurement.

---

## mostTipsUri

**API Name:** `mostTipsUri`
**Endpoint:** `/api/v1/most-tips`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 52 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`OfflineMethodModel` — 185 references)
- `method_name` (`OfflineMethodModel` — 3 references)
- `status` (`OfflineMethodModel` — 42 references)
- `created_at` (`OfflineMethodModel` — 48 references)
- `updated_at` (`OfflineMethodModel` — 38 references)
- `input_name` (`OfflineMethodModel` — 3 references)
- `input_data` (`OfflineMethodModel` — 3 references)
- `customer_input` (`OfflineMethodModel` — 1 references)
- `customer_placeholder` (`OfflineMethodModel` — 1 references)
- `is_required` (`OfflineMethodModel` — 1 references)
- `order_type` (`PlaceOrderBodyModel` — 19 references)
- `payment_method` (`PlaceOrderBodyModel` — 8 references)
- `order_note` (`PlaceOrderBodyModel` — 2 references)
- `coupon_code` (`PlaceOrderBodyModel` — 1 references)
- `store_id` (`PlaceOrderBodyModel` — 40 references)
- `schedule_at` (`PlaceOrderBodyModel` — 4 references)
- `address` (`PlaceOrderBodyModel` — 45 references)
- `receiver_details` (`PlaceOrderBodyModel` — 6 references)
- `latitude` (`PlaceOrderBodyModel` — 48 references)
- `longitude` (`PlaceOrderBodyModel` — 48 references)
- `contact_person_name` (`PlaceOrderBodyModel` — 15 references)
- `contact_person_number` (`PlaceOrderBodyModel` — 17 references)
- `address_type` (`PlaceOrderBodyModel` — 17 references)
- `charge_payer` (`PlaceOrderBodyModel` — 2 references)
- `road` (`PlaceOrderBodyModel` — 10 references)
- `apartment` (`PlaceOrderBodyModel` — 12 references)
- `floor` (`PlaceOrderBodyModel` — 16 references)
- `dm_tips` (`PlaceOrderBodyModel` — 3 references)
- `unavailable_item_note` (`PlaceOrderBodyModel` — 2 references)
- `delivery_instruction` (`PlaceOrderBodyModel` — 2 references)
- `cutlery` (`PlaceOrderBodyModel` — 4 references)
- `guest_id` (`PlaceOrderBodyModel` — 11 references)
- `extra_packaging_amount` (`PlaceOrderBodyModel` — 7 references)
- `password` (`PlaceOrderBodyModel` — 7 references)
- `item_id` (`PlaceOrderBodyModel` — 5 references)
- `item_campaign_id` (`PlaceOrderBodyModel` — 3 references)
- `price` (`PlaceOrderBodyModel` — 32 references)
- `variant` (`PlaceOrderBodyModel` — 1 references)
- `quantity` (`PlaceOrderBodyModel` — 17 references)
- `add_on_ids` (`PlaceOrderBodyModel` — 5 references)
- *...and 6 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `sender_zone_id` (`PlaceOrderBodyModel.senderZoneId`)
- `parcel_category_id` (`PlaceOrderBodyModel.parcelCategoryId`)
- `partial_payment` (`PlaceOrderBodyModel.partialPayment`)
- `contact_person_email` (`PlaceOrderBodyModel.guestEmail`)
- `create_new_user` (`PlaceOrderBodyModel.createNewUser`)
- `cart_id` (`PlaceOrderBodyModel.cartId`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 6 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 6/52 fields (11.5%). Exact byte reduction requires live response measurement.

---

## guestLoginUri

**API Name:** `guestLoginUri`
**Endpoint:** `/api/v1/auth/guest/request`
**HTTP Method:** `POST`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 35 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`AddressModel` — 185 references)
- `address_type` (`AddressModel` — 16 references)
- `contact_person_number` (`AddressModel` — 16 references)
- `address` (`AddressModel` — 44 references)
- `additional_address` (`AddressModel` — 3 references)
- `latitude` (`AddressModel` — 47 references)
- `longitude` (`AddressModel` — 47 references)
- `zone_ids` (`AddressModel` — 30 references)
- `_method` (`AddressModel` — 5 references)
- `contact_person_name` (`AddressModel` — 14 references)
- `road` (`AddressModel` — 9 references)
- `house` (`AddressModel` — 11 references)
- `floor` (`AddressModel` — 15 references)
- `area_ids` (`AddressModel` — 6 references)
- `contact_person_email` (`AddressModel` — 33 references)
- `f_name` (`SignUpBodyModel` — 23 references)
- `l_name` (`SignUpBodyModel` — 23 references)
- `phone` (`SignUpBodyModel` — 45 references)
- `email` (`SignUpBodyModel` — 35 references)
- `password` (`SignUpBodyModel` — 6 references)
- `ref_code` (`SignUpBodyModel` — 2 references)
- `cm_firebase_token` (`SignUpBodyModel` — 1 references)
- `guest_id` (`SignUpBodyModel` — 10 references)
- `name` (`SignUpBodyModel` — 124 references)
- `email` (`SocialLogInBody` — 35 references)
- `token` (`SocialLogInBody` — 17 references)
- `medium` (`SocialLogInBody` — 2 references)
- `phone` (`SocialLogInBody` — 45 references)
- `cm_firebase_token` (`SocialLogInBody` — 1 references)
- `access_token` (`SocialLogInBody` — 1 references)
- `login_type` (`SocialLogInBody` — 6 references)
- `verified` (`SocialLogInBody` — 1 references)
- `guest_id` (`SocialLogInBody` — 10 references)
- `platform` (`SocialLogInBody` — 1 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `unique_id` (`SocialLogInBody.uniqueId`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 1 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 1/35 fields (2.9%). Exact byte reduction requires live response measurement.

---

## offlineMethodListUri

**API Name:** `offlineMethodListUri`
**Endpoint:** `/api/v1/offline_payment_method_list`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 52 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`OfflineMethodModel` — 185 references)
- `method_name` (`OfflineMethodModel` — 3 references)
- `status` (`OfflineMethodModel` — 42 references)
- `created_at` (`OfflineMethodModel` — 48 references)
- `updated_at` (`OfflineMethodModel` — 38 references)
- `input_name` (`OfflineMethodModel` — 3 references)
- `input_data` (`OfflineMethodModel` — 3 references)
- `customer_input` (`OfflineMethodModel` — 1 references)
- `customer_placeholder` (`OfflineMethodModel` — 1 references)
- `is_required` (`OfflineMethodModel` — 1 references)
- `order_type` (`PlaceOrderBodyModel` — 19 references)
- `payment_method` (`PlaceOrderBodyModel` — 8 references)
- `order_note` (`PlaceOrderBodyModel` — 2 references)
- `coupon_code` (`PlaceOrderBodyModel` — 1 references)
- `store_id` (`PlaceOrderBodyModel` — 40 references)
- `schedule_at` (`PlaceOrderBodyModel` — 4 references)
- `address` (`PlaceOrderBodyModel` — 45 references)
- `receiver_details` (`PlaceOrderBodyModel` — 6 references)
- `latitude` (`PlaceOrderBodyModel` — 48 references)
- `longitude` (`PlaceOrderBodyModel` — 48 references)
- `contact_person_name` (`PlaceOrderBodyModel` — 15 references)
- `contact_person_number` (`PlaceOrderBodyModel` — 17 references)
- `address_type` (`PlaceOrderBodyModel` — 17 references)
- `charge_payer` (`PlaceOrderBodyModel` — 2 references)
- `road` (`PlaceOrderBodyModel` — 10 references)
- `apartment` (`PlaceOrderBodyModel` — 12 references)
- `floor` (`PlaceOrderBodyModel` — 16 references)
- `dm_tips` (`PlaceOrderBodyModel` — 3 references)
- `unavailable_item_note` (`PlaceOrderBodyModel` — 2 references)
- `delivery_instruction` (`PlaceOrderBodyModel` — 2 references)
- `cutlery` (`PlaceOrderBodyModel` — 4 references)
- `guest_id` (`PlaceOrderBodyModel` — 11 references)
- `extra_packaging_amount` (`PlaceOrderBodyModel` — 7 references)
- `password` (`PlaceOrderBodyModel` — 7 references)
- `item_id` (`PlaceOrderBodyModel` — 5 references)
- `item_campaign_id` (`PlaceOrderBodyModel` — 3 references)
- `price` (`PlaceOrderBodyModel` — 32 references)
- `variant` (`PlaceOrderBodyModel` — 1 references)
- `quantity` (`PlaceOrderBodyModel` — 17 references)
- `add_on_ids` (`PlaceOrderBodyModel` — 5 references)
- *...and 6 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `sender_zone_id` (`PlaceOrderBodyModel.senderZoneId`)
- `parcel_category_id` (`PlaceOrderBodyModel.parcelCategoryId`)
- `partial_payment` (`PlaceOrderBodyModel.partialPayment`)
- `contact_person_email` (`PlaceOrderBodyModel.guestEmail`)
- `create_new_user` (`PlaceOrderBodyModel.createNewUser`)
- `cart_id` (`PlaceOrderBodyModel.cartId`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 6 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 6/52 fields (11.5%). Exact byte reduction requires live response measurement.

---

## storeBannersUri

**API Name:** `storeBannersUri`
**Endpoint:** `/api/v1/banners/`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 211 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`AddressModel` — 185 references)
- `address_type` (`AddressModel` — 16 references)
- `contact_person_number` (`AddressModel` — 16 references)
- `address` (`AddressModel` — 44 references)
- `additional_address` (`AddressModel` — 3 references)
- `latitude` (`AddressModel` — 47 references)
- `longitude` (`AddressModel` — 47 references)
- `zone_ids` (`AddressModel` — 30 references)
- `_method` (`AddressModel` — 5 references)
- `contact_person_name` (`AddressModel` — 14 references)
- `road` (`AddressModel` — 9 references)
- `house` (`AddressModel` — 11 references)
- `floor` (`AddressModel` — 15 references)
- `area_ids` (`AddressModel` — 6 references)
- `contact_person_email` (`AddressModel` — 33 references)
- `total_size` (`CartSuggestItemModel` — 33 references)
- `limit` (`CartSuggestItemModel` — 13 references)
- `offset` (`CartSuggestItemModel` — 48 references)
- `total_size` (`ItemModel` — 33 references)
- `limit` (`ItemModel` — 13 references)
- `id` (`ItemModel` — 185 references)
- `name` (`ItemModel` — 124 references)
- `description` (`ItemModel` — 35 references)
- `image_full_url` (`ItemModel` — 80 references)
- `category_id` (`ItemModel` — 4 references)
- `price` (`ItemModel` — 31 references)
- `tax` (`ItemModel` — 7 references)
- `discount` (`ItemModel` — 44 references)
- `discount_type` (`ItemModel` — 40 references)
- `available_time_starts` (`ItemModel` — 10 references)
- `available_time_ends` (`ItemModel` — 9 references)
- `store_id` (`ItemModel` — 39 references)
- `store_name` (`ItemModel` — 17 references)
- `zone_id` (`ItemModel` — 35 references)
- `store_discount` (`ItemModel` — 20 references)
- `schedule_order` (`ItemModel` — 8 references)
- `avg_rating` (`ItemModel` — 32 references)
- `rating_count` (`ItemModel` — 28 references)
- `module_id` (`ItemModel` — 45 references)
- `module_type` (`ItemModel` — 57 references)
- *...and 161 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `created_by` (`StoreBannerModel.createdBy`)
- `pos_system` (`StoreModel.posSystem`)
- `attributes` (`StoreModel.attributes`)
- `tax_type` (`StoreModel.taxType`)
- `unit_id` (`StoreModel.unitId`)
- `recommended` (`StoreModel.recommended`)
- `maximum_cart_quantity` (`StoreModel.maximumCartQuantity`)
- `is_approved` (`StoreModel.isApproved`)
- `expiry_date` (`StoreModel.expiryDate`)
- `total_package_renewed` (`StoreModel.totalPackageRenewed`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 10 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 10/211 fields (4.7%). Exact byte reduction requires live response measurement.

---

## recommendedItemsUri

**API Name:** `recommendedItemsUri`
**Endpoint:** `/api/v1/items/recommended?filter=`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 126 fields).

### 1. REQUIRED FIELDS – KEEP
- `total_size` (`BasicMedicineModel` — 33 references)
- `limit` (`BasicMedicineModel` — 13 references)
- `offset` (`BasicMedicineModel` — 48 references)
- `id` (`BasicMedicineModel` — 185 references)
- `position` (`BasicMedicineModel` — 36 references)
- `name` (`BasicMedicineModel` — 124 references)
- `unit` (`BasicMedicineModel` — 16 references)
- `created_at` (`BasicMedicineModel` — 48 references)
- `updated_at` (`BasicMedicineModel` — 38 references)
- `module_name` (`BasicMedicineModel` — 12 references)
- `module_type` (`BasicMedicineModel` — 57 references)
- `thumbnail` (`BasicMedicineModel` — 4 references)
- `status` (`BasicMedicineModel` — 42 references)
- `stores_count` (`BasicMedicineModel` — 5 references)
- `icon` (`BasicMedicineModel` — 31 references)
- `theme_id` (`BasicMedicineModel` — 5 references)
- `description` (`BasicMedicineModel` — 35 references)
- `all_zone_service` (`BasicMedicineModel` — 3 references)
- `image` (`BasicMedicineModel` — 20 references)
- `parent_id` (`BasicMedicineModel` — 1 references)
- `priority` (`BasicMedicineModel` — 1 references)
- `module_id` (`BasicMedicineModel` — 45 references)
- `slug` (`BasicMedicineModel` — 6 references)
- `featured` (`BasicMedicineModel` — 6 references)
- `id` (`CommonConditionModel` — 185 references)
- `name` (`CommonConditionModel` — 124 references)
- `slug` (`CommonConditionModel` — 6 references)
- `status` (`CommonConditionModel` — 42 references)
- `created_at` (`CommonConditionModel` — 48 references)
- `updated_at` (`CommonConditionModel` — 38 references)
- `items_count` (`CommonConditionModel` — 1 references)
- `translationable_type` (`CommonConditionModel` — 10 references)
- `translationable_id` (`CommonConditionModel` — 10 references)
- `locale` (`CommonConditionModel` — 35 references)
- `key` (`CommonConditionModel` — 427 references)
- `value` (`CommonConditionModel` — 36 references)
- `total_size` (`Item` — 33 references)
- `limit` (`Item` — 13 references)
- `id` (`Item` — 185 references)
- `name` (`Item` — 124 references)
- *...and 84 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `products_count` (`BasicMedicineModel.productsCount`)
- `childes_count` (`BasicMedicineModel.childesCount`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 2 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 2/126 fields (1.6%). Exact byte reduction requires live response measurement.

---

## visitAgainStoreUri

**API Name:** `visitAgainStoreUri`
**Endpoint:** `/api/v1/customer/visit-again`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 211 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`AddressModel` — 185 references)
- `address_type` (`AddressModel` — 16 references)
- `contact_person_number` (`AddressModel` — 16 references)
- `address` (`AddressModel` — 44 references)
- `additional_address` (`AddressModel` — 3 references)
- `latitude` (`AddressModel` — 47 references)
- `longitude` (`AddressModel` — 47 references)
- `zone_ids` (`AddressModel` — 30 references)
- `_method` (`AddressModel` — 5 references)
- `contact_person_name` (`AddressModel` — 14 references)
- `road` (`AddressModel` — 9 references)
- `house` (`AddressModel` — 11 references)
- `floor` (`AddressModel` — 15 references)
- `area_ids` (`AddressModel` — 6 references)
- `contact_person_email` (`AddressModel` — 33 references)
- `total_size` (`CartSuggestItemModel` — 33 references)
- `limit` (`CartSuggestItemModel` — 13 references)
- `offset` (`CartSuggestItemModel` — 48 references)
- `total_size` (`ItemModel` — 33 references)
- `limit` (`ItemModel` — 13 references)
- `id` (`ItemModel` — 185 references)
- `name` (`ItemModel` — 124 references)
- `description` (`ItemModel` — 35 references)
- `image_full_url` (`ItemModel` — 80 references)
- `category_id` (`ItemModel` — 4 references)
- `price` (`ItemModel` — 31 references)
- `tax` (`ItemModel` — 7 references)
- `discount` (`ItemModel` — 44 references)
- `discount_type` (`ItemModel` — 40 references)
- `available_time_starts` (`ItemModel` — 10 references)
- `available_time_ends` (`ItemModel` — 9 references)
- `store_id` (`ItemModel` — 39 references)
- `store_name` (`ItemModel` — 17 references)
- `zone_id` (`ItemModel` — 35 references)
- `store_discount` (`ItemModel` — 20 references)
- `schedule_order` (`ItemModel` — 8 references)
- `avg_rating` (`ItemModel` — 32 references)
- `rating_count` (`ItemModel` — 28 references)
- `module_id` (`ItemModel` — 45 references)
- `module_type` (`ItemModel` — 57 references)
- *...and 161 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `created_by` (`StoreBannerModel.createdBy`)
- `pos_system` (`StoreModel.posSystem`)
- `attributes` (`StoreModel.attributes`)
- `tax_type` (`StoreModel.taxType`)
- `unit_id` (`StoreModel.unitId`)
- `recommended` (`StoreModel.recommended`)
- `maximum_cart_quantity` (`StoreModel.maximumCartQuantity`)
- `is_approved` (`StoreModel.isApproved`)
- `expiry_date` (`StoreModel.expiryDate`)
- `total_package_renewed` (`StoreModel.totalPackageRenewed`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 10 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 10/211 fields (4.7%). Exact byte reduction requires live response measurement.

---

## discountedItemsUri

**API Name:** `discountedItemsUri`
**Endpoint:** `/api/v1/items/discounted`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 126 fields).

### 1. REQUIRED FIELDS – KEEP
- `total_size` (`BasicMedicineModel` — 33 references)
- `limit` (`BasicMedicineModel` — 13 references)
- `offset` (`BasicMedicineModel` — 48 references)
- `id` (`BasicMedicineModel` — 185 references)
- `position` (`BasicMedicineModel` — 36 references)
- `name` (`BasicMedicineModel` — 124 references)
- `unit` (`BasicMedicineModel` — 16 references)
- `created_at` (`BasicMedicineModel` — 48 references)
- `updated_at` (`BasicMedicineModel` — 38 references)
- `module_name` (`BasicMedicineModel` — 12 references)
- `module_type` (`BasicMedicineModel` — 57 references)
- `thumbnail` (`BasicMedicineModel` — 4 references)
- `status` (`BasicMedicineModel` — 42 references)
- `stores_count` (`BasicMedicineModel` — 5 references)
- `icon` (`BasicMedicineModel` — 31 references)
- `theme_id` (`BasicMedicineModel` — 5 references)
- `description` (`BasicMedicineModel` — 35 references)
- `all_zone_service` (`BasicMedicineModel` — 3 references)
- `image` (`BasicMedicineModel` — 20 references)
- `parent_id` (`BasicMedicineModel` — 1 references)
- `priority` (`BasicMedicineModel` — 1 references)
- `module_id` (`BasicMedicineModel` — 45 references)
- `slug` (`BasicMedicineModel` — 6 references)
- `featured` (`BasicMedicineModel` — 6 references)
- `id` (`CommonConditionModel` — 185 references)
- `name` (`CommonConditionModel` — 124 references)
- `slug` (`CommonConditionModel` — 6 references)
- `status` (`CommonConditionModel` — 42 references)
- `created_at` (`CommonConditionModel` — 48 references)
- `updated_at` (`CommonConditionModel` — 38 references)
- `items_count` (`CommonConditionModel` — 1 references)
- `translationable_type` (`CommonConditionModel` — 10 references)
- `translationable_id` (`CommonConditionModel` — 10 references)
- `locale` (`CommonConditionModel` — 35 references)
- `key` (`CommonConditionModel` — 427 references)
- `value` (`CommonConditionModel` — 36 references)
- `total_size` (`Item` — 33 references)
- `limit` (`Item` — 13 references)
- `id` (`Item` — 185 references)
- `name` (`Item` — 124 references)
- *...and 84 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `products_count` (`BasicMedicineModel.productsCount`)
- `childes_count` (`BasicMedicineModel.childesCount`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 2 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 2/126 fields (1.6%). Exact byte reduction requires live response measurement.

---

## whyChooseUri

**API Name:** `whyChooseUri`
**Endpoint:** `/api/v1/other-banners/why-choose`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 64 fields).

### 1. REQUIRED FIELDS – KEEP
- `total_size` (`Data` — 33 references)
- `limit` (`Data` — 13 references)
- `offset` (`Data` — 48 references)
- `id` (`Data` — 185 references)
- `message` (`Data` — 48 references)
- `translationable_type` (`Data` — 10 references)
- `translationable_id` (`Data` — 10 references)
- `locale` (`Data` — 35 references)
- `key` (`Data` — 427 references)
- `value` (`Data` — 36 references)
- `created_at` (`Data` — 48 references)
- `updated_at` (`Data` — 38 references)
- `id` (`ParcelCategoryModel` — 185 references)
- `image_full_url` (`ParcelCategoryModel` — 80 references)
- `name` (`ParcelCategoryModel` — 124 references)
- `description` (`ParcelCategoryModel` — 35 references)
- `created_at` (`ParcelCategoryModel` — 48 references)
- `updated_at` (`ParcelCategoryModel` — 38 references)
- `parcel_per_km_shipping_charge` (`ParcelCategoryModel` — 2 references)
- `parcel_minimum_shipping_charge` (`ParcelCategoryModel` — 2 references)
- `total_size` (`ParcelInstructionModel` — 33 references)
- `limit` (`ParcelInstructionModel` — 13 references)
- `offset` (`ParcelInstructionModel` — 48 references)
- `id` (`ParcelInstructionModel` — 185 references)
- `instruction` (`ParcelInstructionModel` — 2 references)
- `status` (`ParcelInstructionModel` — 42 references)
- `created_at` (`ParcelInstructionModel` — 48 references)
- `updated_at` (`ParcelInstructionModel` — 38 references)
- `translationable_type` (`ParcelInstructionModel` — 10 references)
- `translationable_id` (`ParcelInstructionModel` — 10 references)
- `locale` (`ParcelInstructionModel` — 35 references)
- `key` (`ParcelInstructionModel` — 427 references)
- `value` (`ParcelInstructionModel` — 36 references)
- `banner_type` (`VideoContentModel` — 1 references)
- `banner_video` (`VideoContentModel` — 1 references)
- `banner_image_full_url` (`VideoContentModel` — 1 references)
- `banner_video_content_full_url` (`VideoContentModel` — 1 references)
- `id` (`VideoContentModel` — 185 references)
- `module_id` (`VideoContentModel` — 45 references)
- `key` (`VideoContentModel` — 427 references)
- *...and 21 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `section_title` (`VideoContentModel.sectionTitle`)
- `why_choose_url` (`WhyChooseModel.whyChooseUrl`)
- `why_choose_s3_url` (`WhyChooseModel.whyChooses3Url`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 3 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 3/64 fields (4.7%). Exact byte reduction requires live response measurement.

---

## videoContentUri

**API Name:** `videoContentUri`
**Endpoint:** `/api/v1/other-banners/video-content`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 64 fields).

### 1. REQUIRED FIELDS – KEEP
- `total_size` (`Data` — 33 references)
- `limit` (`Data` — 13 references)
- `offset` (`Data` — 48 references)
- `id` (`Data` — 185 references)
- `message` (`Data` — 48 references)
- `translationable_type` (`Data` — 10 references)
- `translationable_id` (`Data` — 10 references)
- `locale` (`Data` — 35 references)
- `key` (`Data` — 427 references)
- `value` (`Data` — 36 references)
- `created_at` (`Data` — 48 references)
- `updated_at` (`Data` — 38 references)
- `id` (`ParcelCategoryModel` — 185 references)
- `image_full_url` (`ParcelCategoryModel` — 80 references)
- `name` (`ParcelCategoryModel` — 124 references)
- `description` (`ParcelCategoryModel` — 35 references)
- `created_at` (`ParcelCategoryModel` — 48 references)
- `updated_at` (`ParcelCategoryModel` — 38 references)
- `parcel_per_km_shipping_charge` (`ParcelCategoryModel` — 2 references)
- `parcel_minimum_shipping_charge` (`ParcelCategoryModel` — 2 references)
- `total_size` (`ParcelInstructionModel` — 33 references)
- `limit` (`ParcelInstructionModel` — 13 references)
- `offset` (`ParcelInstructionModel` — 48 references)
- `id` (`ParcelInstructionModel` — 185 references)
- `instruction` (`ParcelInstructionModel` — 2 references)
- `status` (`ParcelInstructionModel` — 42 references)
- `created_at` (`ParcelInstructionModel` — 48 references)
- `updated_at` (`ParcelInstructionModel` — 38 references)
- `translationable_type` (`ParcelInstructionModel` — 10 references)
- `translationable_id` (`ParcelInstructionModel` — 10 references)
- `locale` (`ParcelInstructionModel` — 35 references)
- `key` (`ParcelInstructionModel` — 427 references)
- `value` (`ParcelInstructionModel` — 36 references)
- `banner_type` (`VideoContentModel` — 1 references)
- `banner_video` (`VideoContentModel` — 1 references)
- `banner_image_full_url` (`VideoContentModel` — 1 references)
- `banner_video_content_full_url` (`VideoContentModel` — 1 references)
- `id` (`VideoContentModel` — 185 references)
- `module_id` (`VideoContentModel` — 45 references)
- `key` (`VideoContentModel` — 427 references)
- *...and 21 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `section_title` (`VideoContentModel.sectionTitle`)
- `why_choose_url` (`WhyChooseModel.whyChooseUrl`)
- `why_choose_s3_url` (`WhyChooseModel.whyChooses3Url`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 3 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 3/64 fields (4.7%). Exact byte reduction requires live response measurement.

---

## basicMedicineUri

**API Name:** `basicMedicineUri`
**Endpoint:** `/api/v1/items/basic`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 126 fields).

### 1. REQUIRED FIELDS – KEEP
- `total_size` (`BasicMedicineModel` — 33 references)
- `limit` (`BasicMedicineModel` — 13 references)
- `offset` (`BasicMedicineModel` — 48 references)
- `id` (`BasicMedicineModel` — 185 references)
- `position` (`BasicMedicineModel` — 36 references)
- `name` (`BasicMedicineModel` — 124 references)
- `unit` (`BasicMedicineModel` — 16 references)
- `created_at` (`BasicMedicineModel` — 48 references)
- `updated_at` (`BasicMedicineModel` — 38 references)
- `module_name` (`BasicMedicineModel` — 12 references)
- `module_type` (`BasicMedicineModel` — 57 references)
- `thumbnail` (`BasicMedicineModel` — 4 references)
- `status` (`BasicMedicineModel` — 42 references)
- `stores_count` (`BasicMedicineModel` — 5 references)
- `icon` (`BasicMedicineModel` — 31 references)
- `theme_id` (`BasicMedicineModel` — 5 references)
- `description` (`BasicMedicineModel` — 35 references)
- `all_zone_service` (`BasicMedicineModel` — 3 references)
- `image` (`BasicMedicineModel` — 20 references)
- `parent_id` (`BasicMedicineModel` — 1 references)
- `priority` (`BasicMedicineModel` — 1 references)
- `module_id` (`BasicMedicineModel` — 45 references)
- `slug` (`BasicMedicineModel` — 6 references)
- `featured` (`BasicMedicineModel` — 6 references)
- `id` (`CommonConditionModel` — 185 references)
- `name` (`CommonConditionModel` — 124 references)
- `slug` (`CommonConditionModel` — 6 references)
- `status` (`CommonConditionModel` — 42 references)
- `created_at` (`CommonConditionModel` — 48 references)
- `updated_at` (`CommonConditionModel` — 38 references)
- `items_count` (`CommonConditionModel` — 1 references)
- `translationable_type` (`CommonConditionModel` — 10 references)
- `translationable_id` (`CommonConditionModel` — 10 references)
- `locale` (`CommonConditionModel` — 35 references)
- `key` (`CommonConditionModel` — 427 references)
- `value` (`CommonConditionModel` — 36 references)
- `total_size` (`Item` — 33 references)
- `limit` (`Item` — 13 references)
- `id` (`Item` — 185 references)
- `name` (`Item` — 124 references)
- *...and 84 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `products_count` (`BasicMedicineModel.productsCount`)
- `childes_count` (`BasicMedicineModel.childesCount`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 2 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 2/126 fields (1.6%). Exact byte reduction requires live response measurement.

---

## commonConditionUri

**API Name:** `commonConditionUri`
**Endpoint:** `/api/v1/common-condition`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 126 fields).

### 1. REQUIRED FIELDS – KEEP
- `total_size` (`BasicMedicineModel` — 33 references)
- `limit` (`BasicMedicineModel` — 13 references)
- `offset` (`BasicMedicineModel` — 48 references)
- `id` (`BasicMedicineModel` — 185 references)
- `position` (`BasicMedicineModel` — 36 references)
- `name` (`BasicMedicineModel` — 124 references)
- `unit` (`BasicMedicineModel` — 16 references)
- `created_at` (`BasicMedicineModel` — 48 references)
- `updated_at` (`BasicMedicineModel` — 38 references)
- `module_name` (`BasicMedicineModel` — 12 references)
- `module_type` (`BasicMedicineModel` — 57 references)
- `thumbnail` (`BasicMedicineModel` — 4 references)
- `status` (`BasicMedicineModel` — 42 references)
- `stores_count` (`BasicMedicineModel` — 5 references)
- `icon` (`BasicMedicineModel` — 31 references)
- `theme_id` (`BasicMedicineModel` — 5 references)
- `description` (`BasicMedicineModel` — 35 references)
- `all_zone_service` (`BasicMedicineModel` — 3 references)
- `image` (`BasicMedicineModel` — 20 references)
- `parent_id` (`BasicMedicineModel` — 1 references)
- `priority` (`BasicMedicineModel` — 1 references)
- `module_id` (`BasicMedicineModel` — 45 references)
- `slug` (`BasicMedicineModel` — 6 references)
- `featured` (`BasicMedicineModel` — 6 references)
- `id` (`CommonConditionModel` — 185 references)
- `name` (`CommonConditionModel` — 124 references)
- `slug` (`CommonConditionModel` — 6 references)
- `status` (`CommonConditionModel` — 42 references)
- `created_at` (`CommonConditionModel` — 48 references)
- `updated_at` (`CommonConditionModel` — 38 references)
- `items_count` (`CommonConditionModel` — 1 references)
- `translationable_type` (`CommonConditionModel` — 10 references)
- `translationable_id` (`CommonConditionModel` — 10 references)
- `locale` (`CommonConditionModel` — 35 references)
- `key` (`CommonConditionModel` — 427 references)
- `value` (`CommonConditionModel` — 36 references)
- `total_size` (`Item` — 33 references)
- `limit` (`Item` — 13 references)
- `id` (`Item` — 185 references)
- `name` (`Item` — 124 references)
- *...and 84 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `products_count` (`BasicMedicineModel.productsCount`)
- `childes_count` (`BasicMedicineModel.childesCount`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 2 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 2/126 fields (1.6%). Exact byte reduction requires live response measurement.

---

## conditionWiseItemUri

**API Name:** `conditionWiseItemUri`
**Endpoint:** `/api/v1/common-condition/items/`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 126 fields).

### 1. REQUIRED FIELDS – KEEP
- `total_size` (`BasicMedicineModel` — 33 references)
- `limit` (`BasicMedicineModel` — 13 references)
- `offset` (`BasicMedicineModel` — 48 references)
- `id` (`BasicMedicineModel` — 185 references)
- `position` (`BasicMedicineModel` — 36 references)
- `name` (`BasicMedicineModel` — 124 references)
- `unit` (`BasicMedicineModel` — 16 references)
- `created_at` (`BasicMedicineModel` — 48 references)
- `updated_at` (`BasicMedicineModel` — 38 references)
- `module_name` (`BasicMedicineModel` — 12 references)
- `module_type` (`BasicMedicineModel` — 57 references)
- `thumbnail` (`BasicMedicineModel` — 4 references)
- `status` (`BasicMedicineModel` — 42 references)
- `stores_count` (`BasicMedicineModel` — 5 references)
- `icon` (`BasicMedicineModel` — 31 references)
- `theme_id` (`BasicMedicineModel` — 5 references)
- `description` (`BasicMedicineModel` — 35 references)
- `all_zone_service` (`BasicMedicineModel` — 3 references)
- `image` (`BasicMedicineModel` — 20 references)
- `parent_id` (`BasicMedicineModel` — 1 references)
- `priority` (`BasicMedicineModel` — 1 references)
- `module_id` (`BasicMedicineModel` — 45 references)
- `slug` (`BasicMedicineModel` — 6 references)
- `featured` (`BasicMedicineModel` — 6 references)
- `id` (`CommonConditionModel` — 185 references)
- `name` (`CommonConditionModel` — 124 references)
- `slug` (`CommonConditionModel` — 6 references)
- `status` (`CommonConditionModel` — 42 references)
- `created_at` (`CommonConditionModel` — 48 references)
- `updated_at` (`CommonConditionModel` — 38 references)
- `items_count` (`CommonConditionModel` — 1 references)
- `translationable_type` (`CommonConditionModel` — 10 references)
- `translationable_id` (`CommonConditionModel` — 10 references)
- `locale` (`CommonConditionModel` — 35 references)
- `key` (`CommonConditionModel` — 427 references)
- `value` (`CommonConditionModel` — 36 references)
- `total_size` (`Item` — 33 references)
- `limit` (`Item` — 13 references)
- `id` (`Item` — 185 references)
- `name` (`Item` — 124 references)
- *...and 84 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `products_count` (`BasicMedicineModel.productsCount`)
- `childes_count` (`BasicMedicineModel.childesCount`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 2 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 2/126 fields (1.6%). Exact byte reduction requires live response measurement.

---

## flashSaleUri

**API Name:** `flashSaleUri`
**Endpoint:** `/api/v1/flash-sales`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 64 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`FlashSaleModel` — 185 references)
- `module_id` (`FlashSaleModel` — 45 references)
- `title` (`FlashSaleModel` — 72 references)
- `start_date` (`FlashSaleModel` — 7 references)
- `end_date` (`FlashSaleModel` — 9 references)
- `created_at` (`FlashSaleModel` — 48 references)
- `updated_at` (`FlashSaleModel` — 38 references)
- `flash_sale_id` (`FlashSaleModel` — 2 references)
- `item_id` (`FlashSaleModel` — 4 references)
- `stock` (`FlashSaleModel` — 19 references)
- `sold` (`FlashSaleModel` — 4 references)
- `available_stock` (`FlashSaleModel` — 1 references)
- `discount_type` (`FlashSaleModel` — 40 references)
- `discount` (`FlashSaleModel` — 44 references)
- `discount_amount` (`FlashSaleModel` — 3 references)
- `price` (`FlashSaleModel` — 31 references)
- `status` (`FlashSaleModel` — 42 references)
- `item` (`FlashSaleModel` — 42 references)
- `position` (`FlashSaleModel` — 36 references)
- `name` (`FlashSaleModel` — 124 references)
- `translationable_type` (`FlashSaleModel` — 10 references)
- `translationable_id` (`FlashSaleModel` — 10 references)
- `locale` (`FlashSaleModel` — 35 references)
- `key` (`FlashSaleModel` — 427 references)
- `value` (`FlashSaleModel` — 36 references)
- `module_name` (`FlashSaleModel` — 12 references)
- `module_type` (`FlashSaleModel` — 57 references)
- `thumbnail` (`FlashSaleModel` — 4 references)
- `stores_count` (`FlashSaleModel` — 5 references)
- `icon` (`FlashSaleModel` — 31 references)
- `theme_id` (`FlashSaleModel` — 5 references)
- `description` (`FlashSaleModel` — 35 references)
- `all_zone_service` (`FlashSaleModel` — 3 references)
- `unit` (`FlashSaleModel` — 16 references)
- `total_size` (`ProductFlashSale` — 33 references)
- `flash_sale` (`ProductFlashSale` — 3 references)
- `id` (`ProductFlashSale` — 185 references)
- `flash_sale_id` (`ProductFlashSale` — 2 references)
- `item_id` (`ProductFlashSale` — 4 references)
- `stock` (`ProductFlashSale` — 19 references)
- *...and 21 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `is_publish` (`FlashSaleModel.isPublish`)
- `admin_discount_percentage` (`FlashSaleModel.adminDiscountPercentage`)
- `vendor_discount_percentage` (`FlashSaleModel.vendorDiscountPercentage`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 3 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 3/64 fields (4.7%). Exact byte reduction requires live response measurement.

---

## flashSaleProductsUri

**API Name:** `flashSaleProductsUri`
**Endpoint:** `/api/v1/flash-sales/items`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 64 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`FlashSaleModel` — 185 references)
- `module_id` (`FlashSaleModel` — 45 references)
- `title` (`FlashSaleModel` — 72 references)
- `start_date` (`FlashSaleModel` — 7 references)
- `end_date` (`FlashSaleModel` — 9 references)
- `created_at` (`FlashSaleModel` — 48 references)
- `updated_at` (`FlashSaleModel` — 38 references)
- `flash_sale_id` (`FlashSaleModel` — 2 references)
- `item_id` (`FlashSaleModel` — 4 references)
- `stock` (`FlashSaleModel` — 19 references)
- `sold` (`FlashSaleModel` — 4 references)
- `available_stock` (`FlashSaleModel` — 1 references)
- `discount_type` (`FlashSaleModel` — 40 references)
- `discount` (`FlashSaleModel` — 44 references)
- `discount_amount` (`FlashSaleModel` — 3 references)
- `price` (`FlashSaleModel` — 31 references)
- `status` (`FlashSaleModel` — 42 references)
- `item` (`FlashSaleModel` — 42 references)
- `position` (`FlashSaleModel` — 36 references)
- `name` (`FlashSaleModel` — 124 references)
- `translationable_type` (`FlashSaleModel` — 10 references)
- `translationable_id` (`FlashSaleModel` — 10 references)
- `locale` (`FlashSaleModel` — 35 references)
- `key` (`FlashSaleModel` — 427 references)
- `value` (`FlashSaleModel` — 36 references)
- `module_name` (`FlashSaleModel` — 12 references)
- `module_type` (`FlashSaleModel` — 57 references)
- `thumbnail` (`FlashSaleModel` — 4 references)
- `stores_count` (`FlashSaleModel` — 5 references)
- `icon` (`FlashSaleModel` — 31 references)
- `theme_id` (`FlashSaleModel` — 5 references)
- `description` (`FlashSaleModel` — 35 references)
- `all_zone_service` (`FlashSaleModel` — 3 references)
- `unit` (`FlashSaleModel` — 16 references)
- `total_size` (`ProductFlashSale` — 33 references)
- `flash_sale` (`ProductFlashSale` — 3 references)
- `id` (`ProductFlashSale` — 185 references)
- `flash_sale_id` (`ProductFlashSale` — 2 references)
- `item_id` (`ProductFlashSale` — 4 references)
- `stock` (`ProductFlashSale` — 19 references)
- *...and 21 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `is_publish` (`FlashSaleModel.isPublish`)
- `admin_discount_percentage` (`FlashSaleModel.adminDiscountPercentage`)
- `vendor_discount_percentage` (`FlashSaleModel.vendorDiscountPercentage`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 3 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 3/64 fields (4.7%). Exact byte reduction requires live response measurement.

---

## featuredCategoriesItemsUri

**API Name:** `featuredCategoriesItemsUri`
**Endpoint:** `/api/v1/categories/featured/items`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 126 fields).

### 1. REQUIRED FIELDS – KEEP
- `total_size` (`BasicMedicineModel` — 33 references)
- `limit` (`BasicMedicineModel` — 13 references)
- `offset` (`BasicMedicineModel` — 48 references)
- `id` (`BasicMedicineModel` — 185 references)
- `position` (`BasicMedicineModel` — 36 references)
- `name` (`BasicMedicineModel` — 124 references)
- `unit` (`BasicMedicineModel` — 16 references)
- `created_at` (`BasicMedicineModel` — 48 references)
- `updated_at` (`BasicMedicineModel` — 38 references)
- `module_name` (`BasicMedicineModel` — 12 references)
- `module_type` (`BasicMedicineModel` — 57 references)
- `thumbnail` (`BasicMedicineModel` — 4 references)
- `status` (`BasicMedicineModel` — 42 references)
- `stores_count` (`BasicMedicineModel` — 5 references)
- `icon` (`BasicMedicineModel` — 31 references)
- `theme_id` (`BasicMedicineModel` — 5 references)
- `description` (`BasicMedicineModel` — 35 references)
- `all_zone_service` (`BasicMedicineModel` — 3 references)
- `image` (`BasicMedicineModel` — 20 references)
- `parent_id` (`BasicMedicineModel` — 1 references)
- `priority` (`BasicMedicineModel` — 1 references)
- `module_id` (`BasicMedicineModel` — 45 references)
- `slug` (`BasicMedicineModel` — 6 references)
- `featured` (`BasicMedicineModel` — 6 references)
- `id` (`CommonConditionModel` — 185 references)
- `name` (`CommonConditionModel` — 124 references)
- `slug` (`CommonConditionModel` — 6 references)
- `status` (`CommonConditionModel` — 42 references)
- `created_at` (`CommonConditionModel` — 48 references)
- `updated_at` (`CommonConditionModel` — 38 references)
- `items_count` (`CommonConditionModel` — 1 references)
- `translationable_type` (`CommonConditionModel` — 10 references)
- `translationable_id` (`CommonConditionModel` — 10 references)
- `locale` (`CommonConditionModel` — 35 references)
- `key` (`CommonConditionModel` — 427 references)
- `value` (`CommonConditionModel` — 36 references)
- `total_size` (`Item` — 33 references)
- `limit` (`Item` — 13 references)
- `id` (`Item` — 185 references)
- `name` (`Item` — 124 references)
- *...and 84 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `products_count` (`BasicMedicineModel.productsCount`)
- `childes_count` (`BasicMedicineModel.childesCount`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 2 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 2/126 fields (1.6%). Exact byte reduction requires live response measurement.

---

## recommendedStoreUri

**API Name:** `recommendedStoreUri`
**Endpoint:** `/api/v1/stores/recommended`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 211 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`AddressModel` — 185 references)
- `address_type` (`AddressModel` — 16 references)
- `contact_person_number` (`AddressModel` — 16 references)
- `address` (`AddressModel` — 44 references)
- `additional_address` (`AddressModel` — 3 references)
- `latitude` (`AddressModel` — 47 references)
- `longitude` (`AddressModel` — 47 references)
- `zone_ids` (`AddressModel` — 30 references)
- `_method` (`AddressModel` — 5 references)
- `contact_person_name` (`AddressModel` — 14 references)
- `road` (`AddressModel` — 9 references)
- `house` (`AddressModel` — 11 references)
- `floor` (`AddressModel` — 15 references)
- `area_ids` (`AddressModel` — 6 references)
- `contact_person_email` (`AddressModel` — 33 references)
- `total_size` (`CartSuggestItemModel` — 33 references)
- `limit` (`CartSuggestItemModel` — 13 references)
- `offset` (`CartSuggestItemModel` — 48 references)
- `total_size` (`ItemModel` — 33 references)
- `limit` (`ItemModel` — 13 references)
- `id` (`ItemModel` — 185 references)
- `name` (`ItemModel` — 124 references)
- `description` (`ItemModel` — 35 references)
- `image_full_url` (`ItemModel` — 80 references)
- `category_id` (`ItemModel` — 4 references)
- `price` (`ItemModel` — 31 references)
- `tax` (`ItemModel` — 7 references)
- `discount` (`ItemModel` — 44 references)
- `discount_type` (`ItemModel` — 40 references)
- `available_time_starts` (`ItemModel` — 10 references)
- `available_time_ends` (`ItemModel` — 9 references)
- `store_id` (`ItemModel` — 39 references)
- `store_name` (`ItemModel` — 17 references)
- `zone_id` (`ItemModel` — 35 references)
- `store_discount` (`ItemModel` — 20 references)
- `schedule_order` (`ItemModel` — 8 references)
- `avg_rating` (`ItemModel` — 32 references)
- `rating_count` (`ItemModel` — 28 references)
- `module_id` (`ItemModel` — 45 references)
- `module_type` (`ItemModel` — 57 references)
- *...and 161 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `created_by` (`StoreBannerModel.createdBy`)
- `pos_system` (`StoreModel.posSystem`)
- `attributes` (`StoreModel.attributes`)
- `tax_type` (`StoreModel.taxType`)
- `unit_id` (`StoreModel.unitId`)
- `recommended` (`StoreModel.recommended`)
- `maximum_cart_quantity` (`StoreModel.maximumCartQuantity`)
- `is_approved` (`StoreModel.isApproved`)
- `expiry_date` (`StoreModel.expiryDate`)
- `total_package_renewed` (`StoreModel.totalPackageRenewed`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 10 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 10/211 fields (4.7%). Exact byte reduction requires live response measurement.

---

## parcelInstructionUri

**API Name:** `parcelInstructionUri`
**Endpoint:** `/api/v1/customer/order/parcel-instructions`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 64 fields).

### 1. REQUIRED FIELDS – KEEP
- `total_size` (`Data` — 33 references)
- `limit` (`Data` — 13 references)
- `offset` (`Data` — 48 references)
- `id` (`Data` — 185 references)
- `message` (`Data` — 48 references)
- `translationable_type` (`Data` — 10 references)
- `translationable_id` (`Data` — 10 references)
- `locale` (`Data` — 35 references)
- `key` (`Data` — 427 references)
- `value` (`Data` — 36 references)
- `created_at` (`Data` — 48 references)
- `updated_at` (`Data` — 38 references)
- `id` (`ParcelCategoryModel` — 185 references)
- `image_full_url` (`ParcelCategoryModel` — 80 references)
- `name` (`ParcelCategoryModel` — 124 references)
- `description` (`ParcelCategoryModel` — 35 references)
- `created_at` (`ParcelCategoryModel` — 48 references)
- `updated_at` (`ParcelCategoryModel` — 38 references)
- `parcel_per_km_shipping_charge` (`ParcelCategoryModel` — 2 references)
- `parcel_minimum_shipping_charge` (`ParcelCategoryModel` — 2 references)
- `total_size` (`ParcelInstructionModel` — 33 references)
- `limit` (`ParcelInstructionModel` — 13 references)
- `offset` (`ParcelInstructionModel` — 48 references)
- `id` (`ParcelInstructionModel` — 185 references)
- `instruction` (`ParcelInstructionModel` — 2 references)
- `status` (`ParcelInstructionModel` — 42 references)
- `created_at` (`ParcelInstructionModel` — 48 references)
- `updated_at` (`ParcelInstructionModel` — 38 references)
- `translationable_type` (`ParcelInstructionModel` — 10 references)
- `translationable_id` (`ParcelInstructionModel` — 10 references)
- `locale` (`ParcelInstructionModel` — 35 references)
- `key` (`ParcelInstructionModel` — 427 references)
- `value` (`ParcelInstructionModel` — 36 references)
- `banner_type` (`VideoContentModel` — 1 references)
- `banner_video` (`VideoContentModel` — 1 references)
- `banner_image_full_url` (`VideoContentModel` — 1 references)
- `banner_video_content_full_url` (`VideoContentModel` — 1 references)
- `id` (`VideoContentModel` — 185 references)
- `module_id` (`VideoContentModel` — 45 references)
- `key` (`VideoContentModel` — 427 references)
- *...and 21 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `section_title` (`VideoContentModel.sectionTitle`)
- `why_choose_url` (`WhyChooseModel.whyChooseUrl`)
- `why_choose_s3_url` (`WhyChooseModel.whyChooses3Url`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 3 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 3/64 fields (4.7%). Exact byte reduction requires live response measurement.

---

## brandListUri

**API Name:** `brandListUri`
**Endpoint:** `/api/v1/brand`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 57 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`BrandModel` — 185 references)
- `name` (`BrandModel` — 124 references)
- `slug` (`BrandModel` — 6 references)
- `image_full_url` (`BrandModel` — 80 references)
- `status` (`BrandModel` — 42 references)
- `created_at` (`BrandModel` — 48 references)
- `updated_at` (`BrandModel` — 38 references)
- `items_count` (`BrandModel` — 1 references)
- `translationable_type` (`BrandModel` — 10 references)
- `translationable_id` (`BrandModel` — 10 references)
- `locale` (`BrandModel` — 35 references)
- `key` (`BrandModel` — 427 references)
- `value` (`BrandModel` — 36 references)
- `total_size` (`ItemModel` — 33 references)
- `limit` (`ItemModel` — 13 references)
- `id` (`ItemModel` — 185 references)
- `name` (`ItemModel` — 124 references)
- `description` (`ItemModel` — 35 references)
- `image_full_url` (`ItemModel` — 80 references)
- `category_id` (`ItemModel` — 4 references)
- `price` (`ItemModel` — 31 references)
- `tax` (`ItemModel` — 7 references)
- `discount` (`ItemModel` — 44 references)
- `discount_type` (`ItemModel` — 40 references)
- `available_time_starts` (`ItemModel` — 10 references)
- `available_time_ends` (`ItemModel` — 9 references)
- `store_id` (`ItemModel` — 39 references)
- `store_name` (`ItemModel` — 17 references)
- `zone_id` (`ItemModel` — 35 references)
- `store_discount` (`ItemModel` — 20 references)
- `schedule_order` (`ItemModel` — 8 references)
- `avg_rating` (`ItemModel` — 32 references)
- `rating_count` (`ItemModel` — 28 references)
- `module_id` (`ItemModel` — 45 references)
- `module_type` (`ItemModel` — 57 references)
- `veg` (`ItemModel` — 11 references)
- `stock` (`ItemModel` — 19 references)
- `unit_type` (`ItemModel` — 16 references)
- `available_date_starts` (`ItemModel` — 6 references)
- `organic` (`ItemModel` — 3 references)
- *...and 17 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## brandItemUri

**API Name:** `brandItemUri`
**Endpoint:** `/api/v1/brand/items`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 57 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`BrandModel` — 185 references)
- `name` (`BrandModel` — 124 references)
- `slug` (`BrandModel` — 6 references)
- `image_full_url` (`BrandModel` — 80 references)
- `status` (`BrandModel` — 42 references)
- `created_at` (`BrandModel` — 48 references)
- `updated_at` (`BrandModel` — 38 references)
- `items_count` (`BrandModel` — 1 references)
- `translationable_type` (`BrandModel` — 10 references)
- `translationable_id` (`BrandModel` — 10 references)
- `locale` (`BrandModel` — 35 references)
- `key` (`BrandModel` — 427 references)
- `value` (`BrandModel` — 36 references)
- `total_size` (`ItemModel` — 33 references)
- `limit` (`ItemModel` — 13 references)
- `id` (`ItemModel` — 185 references)
- `name` (`ItemModel` — 124 references)
- `description` (`ItemModel` — 35 references)
- `image_full_url` (`ItemModel` — 80 references)
- `category_id` (`ItemModel` — 4 references)
- `price` (`ItemModel` — 31 references)
- `tax` (`ItemModel` — 7 references)
- `discount` (`ItemModel` — 44 references)
- `discount_type` (`ItemModel` — 40 references)
- `available_time_starts` (`ItemModel` — 10 references)
- `available_time_ends` (`ItemModel` — 9 references)
- `store_id` (`ItemModel` — 39 references)
- `store_name` (`ItemModel` — 17 references)
- `zone_id` (`ItemModel` — 35 references)
- `store_discount` (`ItemModel` — 20 references)
- `schedule_order` (`ItemModel` — 8 references)
- `avg_rating` (`ItemModel` — 32 references)
- `rating_count` (`ItemModel` — 28 references)
- `module_id` (`ItemModel` — 45 references)
- `module_type` (`ItemModel` — 57 references)
- `veg` (`ItemModel` — 11 references)
- `stock` (`ItemModel` — 19 references)
- `unit_type` (`ItemModel` — 16 references)
- `available_date_starts` (`ItemModel` — 6 references)
- `organic` (`ItemModel` — 3 references)
- *...and 17 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## searchSuggestionsUri

**API Name:** `searchSuggestionsUri`
**Endpoint:** `/api/v1/items/item-or-store-search`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 65 fields).

### 1. REQUIRED FIELDS – KEEP
- `total_size` (`Item` — 33 references)
- `limit` (`Item` — 13 references)
- `id` (`Item` — 185 references)
- `name` (`Item` — 124 references)
- `description` (`Item` — 35 references)
- `image_full_url` (`Item` — 80 references)
- `category_id` (`Item` — 4 references)
- `price` (`Item` — 31 references)
- `tax` (`Item` — 7 references)
- `discount` (`Item` — 44 references)
- `discount_type` (`Item` — 40 references)
- `available_time_starts` (`Item` — 10 references)
- `available_time_ends` (`Item` — 9 references)
- `store_id` (`Item` — 39 references)
- `store_name` (`Item` — 17 references)
- `zone_id` (`Item` — 35 references)
- `store_discount` (`Item` — 20 references)
- `schedule_order` (`Item` — 8 references)
- `avg_rating` (`Item` — 32 references)
- `rating_count` (`Item` — 28 references)
- `module_id` (`Item` — 45 references)
- `module_type` (`Item` — 57 references)
- `veg` (`Item` — 11 references)
- `stock` (`Item` — 19 references)
- `unit_type` (`Item` — 16 references)
- `available_date_starts` (`Item` — 6 references)
- `organic` (`Item` — 3 references)
- `maximum_cart_quantity` (`Item` — 7 references)
- `flash_sale` (`Item` — 3 references)
- `halal_tag_status` (`Item` — 9 references)
- `is_halal` (`Item` — 9 references)
- `is_prescription_required` (`Item` — 6 references)
- `nutritions_name` (`Item` — 3 references)
- `allergies_name` (`Item` — 3 references)
- `generic_name` (`Item` — 7 references)
- `delivery_time` (`Item` — 5 references)
- `store_open` (`Item` — 7 references)
- `store_active` (`Item` — 7 references)
- `type` (`Item` — 43 references)
- `title` (`Item` — 72 references)
- *...and 25 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## searchPopularCategoriesUri

**API Name:** `searchPopularCategoriesUri`
**Endpoint:** `/api/v1/categories/popular`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 65 fields).

### 1. REQUIRED FIELDS – KEEP
- `total_size` (`Item` — 33 references)
- `limit` (`Item` — 13 references)
- `id` (`Item` — 185 references)
- `name` (`Item` — 124 references)
- `description` (`Item` — 35 references)
- `image_full_url` (`Item` — 80 references)
- `category_id` (`Item` — 4 references)
- `price` (`Item` — 31 references)
- `tax` (`Item` — 7 references)
- `discount` (`Item` — 44 references)
- `discount_type` (`Item` — 40 references)
- `available_time_starts` (`Item` — 10 references)
- `available_time_ends` (`Item` — 9 references)
- `store_id` (`Item` — 39 references)
- `store_name` (`Item` — 17 references)
- `zone_id` (`Item` — 35 references)
- `store_discount` (`Item` — 20 references)
- `schedule_order` (`Item` — 8 references)
- `avg_rating` (`Item` — 32 references)
- `rating_count` (`Item` — 28 references)
- `module_id` (`Item` — 45 references)
- `module_type` (`Item` — 57 references)
- `veg` (`Item` — 11 references)
- `stock` (`Item` — 19 references)
- `unit_type` (`Item` — 16 references)
- `available_date_starts` (`Item` — 6 references)
- `organic` (`Item` — 3 references)
- `maximum_cart_quantity` (`Item` — 7 references)
- `flash_sale` (`Item` — 3 references)
- `halal_tag_status` (`Item` — 9 references)
- `is_halal` (`Item` — 9 references)
- `is_prescription_required` (`Item` — 6 references)
- `nutritions_name` (`Item` — 3 references)
- `allergies_name` (`Item` — 3 references)
- `generic_name` (`Item` — 7 references)
- `delivery_time` (`Item` — 5 references)
- `store_open` (`Item` — 7 references)
- `store_active` (`Item` — 7 references)
- `type` (`Item` — 43 references)
- `title` (`Item` — 72 references)
- *...and 25 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## personalInformationUri

**API Name:** `personalInformationUri`
**Endpoint:** `/api/v1/auth/update-info`
**HTTP Method:** `POST`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 35 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`AddressModel` — 185 references)
- `address_type` (`AddressModel` — 16 references)
- `contact_person_number` (`AddressModel` — 16 references)
- `address` (`AddressModel` — 44 references)
- `additional_address` (`AddressModel` — 3 references)
- `latitude` (`AddressModel` — 47 references)
- `longitude` (`AddressModel` — 47 references)
- `zone_ids` (`AddressModel` — 30 references)
- `_method` (`AddressModel` — 5 references)
- `contact_person_name` (`AddressModel` — 14 references)
- `road` (`AddressModel` — 9 references)
- `house` (`AddressModel` — 11 references)
- `floor` (`AddressModel` — 15 references)
- `area_ids` (`AddressModel` — 6 references)
- `contact_person_email` (`AddressModel` — 33 references)
- `f_name` (`SignUpBodyModel` — 23 references)
- `l_name` (`SignUpBodyModel` — 23 references)
- `phone` (`SignUpBodyModel` — 45 references)
- `email` (`SignUpBodyModel` — 35 references)
- `password` (`SignUpBodyModel` — 6 references)
- `ref_code` (`SignUpBodyModel` — 2 references)
- `cm_firebase_token` (`SignUpBodyModel` — 1 references)
- `guest_id` (`SignUpBodyModel` — 10 references)
- `name` (`SignUpBodyModel` — 124 references)
- `email` (`SocialLogInBody` — 35 references)
- `token` (`SocialLogInBody` — 17 references)
- `medium` (`SocialLogInBody` — 2 references)
- `phone` (`SocialLogInBody` — 45 references)
- `cm_firebase_token` (`SocialLogInBody` — 1 references)
- `access_token` (`SocialLogInBody` — 1 references)
- `login_type` (`SocialLogInBody` — 6 references)
- `verified` (`SocialLogInBody` — 1 references)
- `guest_id` (`SocialLogInBody` — 10 references)
- `platform` (`SocialLogInBody` — 1 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `unique_id` (`SocialLogInBody.uniqueId`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 1 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 1/35 fields (2.9%). Exact byte reduction requires live response measurement.

---

## removeCustomerByPhoneUri

**API Name:** `removeCustomerByPhoneUri`
**Endpoint:** `/api/v1/remove-customer-by-phone`
**HTTP Method:** `POST`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 35 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`AddressModel` — 185 references)
- `address_type` (`AddressModel` — 16 references)
- `contact_person_number` (`AddressModel` — 16 references)
- `address` (`AddressModel` — 44 references)
- `additional_address` (`AddressModel` — 3 references)
- `latitude` (`AddressModel` — 47 references)
- `longitude` (`AddressModel` — 47 references)
- `zone_ids` (`AddressModel` — 30 references)
- `_method` (`AddressModel` — 5 references)
- `contact_person_name` (`AddressModel` — 14 references)
- `road` (`AddressModel` — 9 references)
- `house` (`AddressModel` — 11 references)
- `floor` (`AddressModel` — 15 references)
- `area_ids` (`AddressModel` — 6 references)
- `contact_person_email` (`AddressModel` — 33 references)
- `f_name` (`SignUpBodyModel` — 23 references)
- `l_name` (`SignUpBodyModel` — 23 references)
- `phone` (`SignUpBodyModel` — 45 references)
- `email` (`SignUpBodyModel` — 35 references)
- `password` (`SignUpBodyModel` — 6 references)
- `ref_code` (`SignUpBodyModel` — 2 references)
- `cm_firebase_token` (`SignUpBodyModel` — 1 references)
- `guest_id` (`SignUpBodyModel` — 10 references)
- `name` (`SignUpBodyModel` — 124 references)
- `email` (`SocialLogInBody` — 35 references)
- `token` (`SocialLogInBody` — 17 references)
- `medium` (`SocialLogInBody` — 2 references)
- `phone` (`SocialLogInBody` — 45 references)
- `cm_firebase_token` (`SocialLogInBody` — 1 references)
- `access_token` (`SocialLogInBody` — 1 references)
- `login_type` (`SocialLogInBody` — 6 references)
- `verified` (`SocialLogInBody` — 1 references)
- `guest_id` (`SocialLogInBody` — 10 references)
- `platform` (`SocialLogInBody` — 1 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `unique_id` (`SocialLogInBody.uniqueId`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 1 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 1/35 fields (2.9%). Exact byte reduction requires live response measurement.

---

## storePackagesUri

**API Name:** `storePackagesUri`
**Endpoint:** `/api/v1/vendor/package-view`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 64 fields).

### 1. REQUIRED FIELDS – KEEP
- `business_plan` (`BusinessPlanBody` — 1 references)
- `store_id` (`BusinessPlanBody` — 39 references)
- `package_id` (`BusinessPlanBody` — 4 references)
- `payment` (`BusinessPlanBody` — 1 references)
- `callback` (`BusinessPlanBody` — 2 references)
- `type` (`BusinessPlanBody` — 43 references)
- `id` (`PackageModel` — 185 references)
- `package_name` (`PackageModel` — 1 references)
- `price` (`PackageModel` — 31 references)
- `validity` (`PackageModel` — 3 references)
- `max_order` (`PackageModel` — 2 references)
- `max_product` (`PackageModel` — 2 references)
- `pos` (`PackageModel` — 2 references)
- `mobile_app` (`PackageModel` — 2 references)
- `chat` (`PackageModel` — 7 references)
- `review` (`PackageModel` — 4 references)
- `self_delivery` (`PackageModel` — 2 references)
- `status` (`PackageModel` — 42 references)
- `created_at` (`PackageModel` — 48 references)
- `updated_at` (`PackageModel` — 38 references)
- `colour` (`PackageModel` — 131 references)
- `tax` (`StoreBodyModel` — 7 references)
- `lat` (`StoreBodyModel` — 14 references)
- `lng` (`StoreBodyModel` — 14 references)
- `f_name` (`StoreBodyModel` — 23 references)
- `l_name` (`StoreBodyModel` — 23 references)
- `phone` (`StoreBodyModel` — 45 references)
- `email` (`StoreBodyModel` — 35 references)
- `password` (`StoreBodyModel` — 6 references)
- `zone_id` (`StoreBodyModel` — 35 references)
- `module_id` (`StoreBodyModel` — 45 references)
- `business_plan` (`StoreBodyModel` — 1 references)
- `package_id` (`StoreBodyModel` — 4 references)
- `type` (`StoreBodyModel` — 43 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `payment_gateway` (`BusinessPlanBody.paymentGateway`)
- `payment_platform` (`BusinessPlanBody.paymentPlatform`)
- `default` (`PackageModel.def`)
- `translation` (`StoreBodyModel.translation`)
- `min_delivery_time` (`StoreBodyModel.minDeliveryTime`)
- `max_delivery_time` (`StoreBodyModel.maxDeliveryTime`)
- `iban` (`StoreBodyModel.iban`)
- `delivery_time_type` (`StoreBodyModel.deliveryTimeType`)
- `pickup_zone_id` (`StoreBodyModel.pickUpZoneIds`)
- `national_address` (`StoreBodyModel.nationalAddress`)
- `cr_number` (`StoreBodyModel.crNumber`)
- `organisation_id_number` (`StoreBodyModel.organisationId`)
- `vat_included` (`StoreBodyModel.isVatIncluded`)
- `management_contact_no` (`StoreBodyModel.mgmtContact`)
- `management_email` (`StoreBodyModel.mgmtEmail`)
- `management_contact_no_marketing` (`StoreBodyModel.mgmtContactMarketing`)
- `management_email_marketing` (`StoreBodyModel.mgmtEmailMarketing`)
- `number_of_branches` (`StoreBodyModel.numberOfBranches`)
- `branch_name` (`StoreBodyModel.branchName`)
- `branch_google_map_location` (`StoreBodyModel.branchLocation`)
- `branch_coordinates` (`StoreBodyModel.branchCoordinates`)
- `branch_contact` (`StoreBodyModel.branchContact`)
- `bank_name` (`StoreBodyModel.bankName`)
- `beneficiary_name` (`StoreBodyModel.beneficiaryName`)
- `accounting_finance_email` (`StoreBodyModel.accountingEmail`)
- `owner_contact_email` (`StoreBodyModel.ownerContactEmail`)
- `manager_name` (`StoreBodyModel.managerName`)
- `manager_contact_no` (`StoreBodyModel.managerContact`)
- `manager_contact_email` (`StoreBodyModel.managerEmail`)
- `account_vat` (`StoreBodyModel.vatNumber`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 30 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 30/64 fields (46.9%). Exact byte reduction requires live response measurement.

---

## getCartListUri

**API Name:** `getCartListUri`
**Endpoint:** `/api/v1/customer/cart/list`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 67 fields).

### 1. REQUIRED FIELDS – KEEP
- `cart_id` (`CartModel` — 183 references)
- `price` (`CartModel` — 32 references)
- `discounted_price` (`CartModel` — 1 references)
- `discount_amount` (`CartModel` — 4 references)
- `quantity` (`CartModel` — 16 references)
- `stock` (`CartModel` — 20 references)
- `is_campaign` (`CartModel` — 11 references)
- `is_loading` (`CartModel` — 49 references)
- `id` (`CartModel` — 185 references)
- `order_type` (`OnlineCart` — 19 references)
- `payment_method` (`OnlineCart` — 8 references)
- `order_note` (`OnlineCart` — 2 references)
- `coupon_code` (`OnlineCart` — 1 references)
- `store_id` (`OnlineCart` — 40 references)
- `schedule_at` (`OnlineCart` — 4 references)
- `address` (`OnlineCart` — 45 references)
- `receiver_details` (`OnlineCart` — 6 references)
- `latitude` (`OnlineCart` — 48 references)
- `longitude` (`OnlineCart` — 48 references)
- `contact_person_name` (`OnlineCart` — 15 references)
- `contact_person_number` (`OnlineCart` — 17 references)
- `address_type` (`OnlineCart` — 17 references)
- `charge_payer` (`OnlineCart` — 2 references)
- `road` (`OnlineCart` — 10 references)
- `apartment` (`OnlineCart` — 12 references)
- `floor` (`OnlineCart` — 16 references)
- `dm_tips` (`OnlineCart` — 3 references)
- `unavailable_item_note` (`OnlineCart` — 2 references)
- `delivery_instruction` (`OnlineCart` — 2 references)
- `cutlery` (`OnlineCart` — 4 references)
- `guest_id` (`OnlineCart` — 11 references)
- `extra_packaging_amount` (`OnlineCart` — 7 references)
- `password` (`OnlineCart` — 7 references)
- `item_id` (`OnlineCart` — 5 references)
- `item_campaign_id` (`OnlineCart` — 3 references)
- `price` (`OnlineCart` — 32 references)
- `variant` (`OnlineCart` — 1 references)
- `quantity` (`OnlineCart` — 17 references)
- `add_on_ids` (`OnlineCart` — 5 references)
- `add_on_qtys` (`OnlineCart` — 2 references)
- *...and 20 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `sender_zone_id` (`OnlineCart.senderZoneId`)
- `parcel_category_id` (`OnlineCart.parcelCategoryId`)
- `partial_payment` (`OnlineCart.partialPayment`)
- `contact_person_email` (`OnlineCart.guestEmail`)
- `create_new_user` (`OnlineCart.createNewUser`)
- `cart_id` (`OnlineCart.cartId`)
- `item_type` (`OnlineCartModel.itemType`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 7 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 7/67 fields (10.4%). Exact byte reduction requires live response measurement.

---

## removeAllCartUri

**API Name:** `removeAllCartUri`
**Endpoint:** `/api/v1/customer/cart/remove`
**HTTP Method:** `DELETE`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 67 fields).

### 1. REQUIRED FIELDS – KEEP
- `cart_id` (`CartModel` — 183 references)
- `price` (`CartModel` — 32 references)
- `discounted_price` (`CartModel` — 1 references)
- `discount_amount` (`CartModel` — 4 references)
- `quantity` (`CartModel` — 16 references)
- `stock` (`CartModel` — 20 references)
- `is_campaign` (`CartModel` — 11 references)
- `is_loading` (`CartModel` — 49 references)
- `id` (`CartModel` — 185 references)
- `order_type` (`OnlineCart` — 19 references)
- `payment_method` (`OnlineCart` — 8 references)
- `order_note` (`OnlineCart` — 2 references)
- `coupon_code` (`OnlineCart` — 1 references)
- `store_id` (`OnlineCart` — 40 references)
- `schedule_at` (`OnlineCart` — 4 references)
- `address` (`OnlineCart` — 45 references)
- `receiver_details` (`OnlineCart` — 6 references)
- `latitude` (`OnlineCart` — 48 references)
- `longitude` (`OnlineCart` — 48 references)
- `contact_person_name` (`OnlineCart` — 15 references)
- `contact_person_number` (`OnlineCart` — 17 references)
- `address_type` (`OnlineCart` — 17 references)
- `charge_payer` (`OnlineCart` — 2 references)
- `road` (`OnlineCart` — 10 references)
- `apartment` (`OnlineCart` — 12 references)
- `floor` (`OnlineCart` — 16 references)
- `dm_tips` (`OnlineCart` — 3 references)
- `unavailable_item_note` (`OnlineCart` — 2 references)
- `delivery_instruction` (`OnlineCart` — 2 references)
- `cutlery` (`OnlineCart` — 4 references)
- `guest_id` (`OnlineCart` — 11 references)
- `extra_packaging_amount` (`OnlineCart` — 7 references)
- `password` (`OnlineCart` — 7 references)
- `item_id` (`OnlineCart` — 5 references)
- `item_campaign_id` (`OnlineCart` — 3 references)
- `price` (`OnlineCart` — 32 references)
- `variant` (`OnlineCart` — 1 references)
- `quantity` (`OnlineCart` — 17 references)
- `add_on_ids` (`OnlineCart` — 5 references)
- `add_on_qtys` (`OnlineCart` — 2 references)
- *...and 20 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `sender_zone_id` (`OnlineCart.senderZoneId`)
- `parcel_category_id` (`OnlineCart.parcelCategoryId`)
- `partial_payment` (`OnlineCart.partialPayment`)
- `contact_person_email` (`OnlineCart.guestEmail`)
- `create_new_user` (`OnlineCart.createNewUser`)
- `cart_id` (`OnlineCart.cartId`)
- `item_type` (`OnlineCartModel.itemType`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 7 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 7/67 fields (10.4%). Exact byte reduction requires live response measurement.

---

## removeItemCartUri

**API Name:** `removeItemCartUri`
**Endpoint:** `/api/v1/customer/cart/remove-item`
**HTTP Method:** `DELETE`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 67 fields).

### 1. REQUIRED FIELDS – KEEP
- `cart_id` (`CartModel` — 183 references)
- `price` (`CartModel` — 32 references)
- `discounted_price` (`CartModel` — 1 references)
- `discount_amount` (`CartModel` — 4 references)
- `quantity` (`CartModel` — 16 references)
- `stock` (`CartModel` — 20 references)
- `is_campaign` (`CartModel` — 11 references)
- `is_loading` (`CartModel` — 49 references)
- `id` (`CartModel` — 185 references)
- `order_type` (`OnlineCart` — 19 references)
- `payment_method` (`OnlineCart` — 8 references)
- `order_note` (`OnlineCart` — 2 references)
- `coupon_code` (`OnlineCart` — 1 references)
- `store_id` (`OnlineCart` — 40 references)
- `schedule_at` (`OnlineCart` — 4 references)
- `address` (`OnlineCart` — 45 references)
- `receiver_details` (`OnlineCart` — 6 references)
- `latitude` (`OnlineCart` — 48 references)
- `longitude` (`OnlineCart` — 48 references)
- `contact_person_name` (`OnlineCart` — 15 references)
- `contact_person_number` (`OnlineCart` — 17 references)
- `address_type` (`OnlineCart` — 17 references)
- `charge_payer` (`OnlineCart` — 2 references)
- `road` (`OnlineCart` — 10 references)
- `apartment` (`OnlineCart` — 12 references)
- `floor` (`OnlineCart` — 16 references)
- `dm_tips` (`OnlineCart` — 3 references)
- `unavailable_item_note` (`OnlineCart` — 2 references)
- `delivery_instruction` (`OnlineCart` — 2 references)
- `cutlery` (`OnlineCart` — 4 references)
- `guest_id` (`OnlineCart` — 11 references)
- `extra_packaging_amount` (`OnlineCart` — 7 references)
- `password` (`OnlineCart` — 7 references)
- `item_id` (`OnlineCart` — 5 references)
- `item_campaign_id` (`OnlineCart` — 3 references)
- `price` (`OnlineCart` — 32 references)
- `variant` (`OnlineCart` — 1 references)
- `quantity` (`OnlineCart` — 17 references)
- `add_on_ids` (`OnlineCart` — 5 references)
- `add_on_qtys` (`OnlineCart` — 2 references)
- *...and 20 more required fields (see `api_backend_optimization_report/BACKEND_DO_NOT_REMOVE.md`)*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `sender_zone_id` (`OnlineCart.senderZoneId`)
- `parcel_category_id` (`OnlineCart.parcelCategoryId`)
- `partial_payment` (`OnlineCart.partialPayment`)
- `contact_person_email` (`OnlineCart.guestEmail`)
- `create_new_user` (`OnlineCart.createNewUser`)
- `cart_id` (`OnlineCart.cartId`)
- `item_type` (`OnlineCartModel.itemType`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 7 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 7/67 fields (10.4%). Exact byte reduction requires live response measurement.

---

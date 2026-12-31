# Store & Item APIs Trim Guide (High Loading)

> [!IMPORTANT]
> **100% Flutter App Safety Confirmation:**
> Niche diye gaye **UNUSED (REMOVE)** fields ka pure Flutter User App me zero usage hai. Backend se inhe hatane par app me koi crash ya issue nahi aayega.

---

## 1. Store APIs
- **APIs:** `storeUri` (`/api/v1/stores/get-stores`), `popularStoreUri` (`/api/v1/stores/popular`), `latestStoreUri` (`/api/v1/stores/latest`), `storeDetailsUri` (`/api/v1/stores/details/`), `storeItemUri` (`/api/v1/items/latest`)

### UNUSED (BACKEND CAN REMOVE — 9 fields)
- `created_by`
- `pos_system`
- `attributes`
- `tax_type`
- `unit_id`
- `recommended`
- `is_approved`
- `expiry_date`
- `total_package_renewed`

### REQUIRED (KEEP — 138 fields)
- `id`, `address_type`, `contact_person_number`, `address`, `additional_address`, `latitude`, `longitude`, `zone_ids`, `_method`, `contact_person_name`, `road`, `house`, `floor`, `area_ids`, `contact_person_email` *(and remaining active Store/Item model fields listed in `00_COMPLETE_PRIORITY_TRIM_GUIDE.md`)*

---

## 2. Category Store & Item APIs
- **APIs:** `categoryItemUri` (`/api/v1/categories/items/`), `categoryStoreUri` (`/api/v1/categories/stores/`)

### UNUSED (BACKEND CAN REMOVE — 8 fields)
- `pos_system`
- `attributes`
- `tax_type`
- `unit_id`
- `recommended`
- `is_approved`
- `expiry_date`
- `total_package_renewed`

### REQUIRED (KEEP — 114 fields)
- `id`, `name`, `parent_id`, `position`, `created_at`, `updated_at`, `image_full_url`, `total_size`, `limit`, `description`, `category_id`, `price`, `tax`, `discount`, `discount_type` *(and remaining active Category/Item fields listed in `00_COMPLETE_PRIORITY_TRIM_GUIDE.md`)*

---

## 3. Item APIs
- **APIs:** `popularItemUri` (`/api/v1/items/popular`), `reviewedItemUri` (`/api/v1/items/most-reviewed`), `itemDetailsUri` (`/api/v1/items/details/`), `discountedItemsUri` (`/api/v1/items/discounted`), `recommendedItemsUri` (`/api/v1/items/recommended?filter=`)

### UNUSED (BACKEND CAN REMOVE — 2 fields)
- `products_count`
- `childes_count`

### REQUIRED (KEEP — 67 fields)
- `total_size`, `limit`, `offset`, `id`, `position`, `name`, `unit`, `created_at`, `updated_at`, `module_name`, `module_type`, `thumbnail`, `status`, `stores_count`, `icon` *(and remaining active Item fields listed in `00_COMPLETE_PRIORITY_TRIM_GUIDE.md`)*

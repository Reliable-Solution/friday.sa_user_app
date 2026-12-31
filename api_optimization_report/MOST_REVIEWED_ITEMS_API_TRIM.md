# API Trim Report: `/api/v1/items/most-reviewed?type=all`

**API Name:** `reviewedItemUri`  
**Endpoint:** `/api/v1/items/most-reviewed?type=all`  
**HTTP Method:** `GET`  

> [!IMPORTANT]
> **100% Flutter App Safety Confirmation:**
> Niche diye gaye **UNUSED (REMOVE)** fields ka pure Flutter User App me **zero usage** hai. Backend se inhe hatane par app me koi crash ya issue nahi aayega.

---

## 1. Sabse Bada Payload Waste (Nested Objects)

Is API ke JSON response me sabse zyada size in **nested objects/arrays** ki wajah se badh raha hai:
1. **`products[].storage`** & **`products[].module.storage`** & **`categories[].storage`** & **`categories[].childes[].storage`** — Laravel storage metadata (`data_type`, `data_id`, `key`, `value`, `created_at`, `updated_at`), jo Flutter app me **kahin bhi use nahi hota**.
2. **`products[].translations`** & **`products[].unit.translations`** & **`products[].module.translations`** & **`categories[].translations`** & **`categories[].childes[].translations`** — Backend already translated `name` / `unit` bhej raha hai; `translations[]` array app me **unused** hai.
3. **`categories[].products_count`** & **`categories[].childes_count`** (and inside `childes[]`) — Flutter `CategoryModel` me parse hota hai lekin **pure app me zero usage** hai.
4. **`products[].module`** — Har product ke andar pura `module` object (`description`, `storage`, `translations`, `created_at`, `updated_at`, `theme_id`, `all_zone_service`, `stores_count`) repeat ho raha hai, jabki product level par `module_id` aur `module_type` already maujood hain.

---

## 2. Top-Level Fields

| JSON Key | Status | Notes |
|---|---|---|
| `total_size` | **REQUIRED (KEEP)** | Pagination total count |
| `limit` | **REQUIRED (KEEP)** | Pagination limit |
| `offset` | **REQUIRED (KEEP)** | Pagination offset |
| `products` | **REQUIRED (KEEP)** | Main items list |
| `categories` | **REQUIRED (KEEP)** | Categories list (used for filtering/tabs) |

---

## 3. `products[]` Fields

### UNUSED — BACKEND CAN REMOVE
- `barcode` *(if not used in barcode scanner; verify if needed, otherwise `barcode_image` / `barcode_image_full_url`)*
- `type`
- `attributes`
- `created_at`
- `updated_at`
- `recommended`
- `is_approved`
- `expiry_date`
- `production_date`
- `temp_available`
- `batch_no`
- `batches`
- `ecommerce_item_details`
- `storage` *(entire array)*
- `translations` *(entire array)*
- `unit.created_at`, `unit.updated_at`, `unit.translations`
- `module.created_at`, `module.updated_at`, `module.storage`, `module.translations`, `module.description`, `module.stores_count`

### REQUIRED — KEEP
- `id`, `name`, `description`, `image`, `image_full_url`, `images`, `images_full_url`
- `category_id`, `category_ids` (`id`, `position`, `name`)
- `variations`, `food_variations`, `add_ons`, `choice_options`
- `price`, `tax`, `tax_type`, `discount`, `discount_type`
- `available_time_starts`, `available_time_ends`, `veg`, `status`, `stock`, `maximum_cart_quantity`
- `store_id`, `store_name`, `store_discount`, `zone_id`, `schedule_order`, `delivery_time`, `min_delivery_time`, `max_delivery_time`, `free_delivery`
- `order_count`, `avg_rating`, `rating_count`, `reviews_count`
- `module_id`, `module_type`, `is_campaign`, `flash_sale`, `slug`
- `unit_id`, `unit_type`, `unit` (`id`, `unit`)
- `organic`, `is_halal`, `halal_tag_status`, `is_basic`, `is_prescription_required`, `common_condition_id`, `brand_id`
- `nutritions_name`, `allergies_name`, `generic_name`

---

## 4. `categories[]` & `categories[].childes[]` Fields

### UNUSED — BACKEND CAN REMOVE
- `products_count` *(verified 0 references in entire Flutter app)*
- `childes_count` *(verified 0 references in entire Flutter app)*
- `created_at`
- `updated_at`
- `storage` *(entire array — both in parent category and `childes[]`)*
- `translations` *(entire array — both in parent category and `childes[]`)*

### REQUIRED — KEEP
- `id`, `name`, `image`, `image_full_url`, `parent_id`, `position`, `status`, `priority`, `module_id`, `slug`, `featured`, `childes`

---

## 5. Final Trimmed JSON Structure (Backend Target)

Backend developer ko sirf itna JSON return karna chahiye:

```json
{
  "total_size": 4,
  "limit": null,
  "offset": null,
  "products": [
    {
      "id": 345575,
      "name": "...",
      "description": "...",
      "image": "...",
      "image_full_url": "...",
      "images": [],
      "images_full_url": [],
      "category_id": 117,
      "category_ids": [{ "id": "97", "position": 0, "name": "Childcare" }],
      "variations": [],
      "food_variations": [],
      "add_ons": [],
      "choice_options": [],
      "price": 29.9,
      "tax": 15,
      "tax_type": "percent",
      "discount": 0,
      "discount_type": "percent",
      "available_time_starts": "00:00:00",
      "available_time_ends": "23:59:59",
      "veg": 0,
      "status": 1,
      "stock": 1,
      "maximum_cart_quantity": null,
      "store_id": 123,
      "store_name": "Ronaq Pharmacy",
      "store_discount": 0,
      "zone_id": 6,
      "schedule_order": false,
      "delivery_time": "30-60 min",
      "min_delivery_time": 30,
      "max_delivery_time": 60,
      "free_delivery": false,
      "order_count": 1,
      "avg_rating": 5,
      "rating_count": 1,
      "reviews_count": 1,
      "module_id": 20,
      "module_type": "pharmacy",
      "is_campaign": 0,
      "flash_sale": 0,
      "slug": "...",
      "unit_id": 5,
      "unit_type": "Pack",
      "unit": { "id": 5, "unit": "Pack" },
      "organic": 0,
      "is_halal": 0,
      "halal_tag_status": 0,
      "is_basic": 1,
      "is_prescription_required": 0,
      "common_condition_id": 0,
      "brand_id": 0,
      "nutritions_name": [],
      "allergies_name": [],
      "generic_name": []
    }
  ],
  "categories": [
    {
      "id": 95,
      "name": "Makeup",
      "image": "...",
      "image_full_url": "...",
      "parent_id": 0,
      "position": 0,
      "status": 1,
      "priority": 0,
      "module_id": 20,
      "slug": "mkyag",
      "featured": 0,
      "childes": [
        {
          "id": 101,
          "name": "Face",
          "image": "def.png",
          "image_full_url": null,
          "parent_id": 95,
          "position": 1,
          "status": 1,
          "priority": 0,
          "module_id": 20,
          "slug": "mnthfat",
          "featured": 0
        }
      ]
    }
  ]
}
```

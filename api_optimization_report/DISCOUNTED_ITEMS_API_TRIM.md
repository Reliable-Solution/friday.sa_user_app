# API Trim Report: `/api/v1/items/discounted?type=all&offset=1&limit=50`

**API Name:** `discountedItemsUri`  
**Endpoint:** `/api/v1/items/discounted?type=all&offset=1&limit=50`  
**HTTP Method:** `GET`  

> [!IMPORTANT]
> **100% Flutter App Safety Confirmation:**
> Niche diye gaye **UNUSED (REMOVE)** fields ka pure Flutter User App me **zero usage** hai. Backend se inhe hatane par app me koi crash ya issue nahi aayega.

---

## 1. Sabse Bada Payload Waste (Nested Objects)

Is API ke JSON response me sabse zyada size in **unused nested objects/arrays** ki wajah se badh raha hai:
1. **`products[].storage[]`**, **`products[].module.storage[]`**, **`products[].category.storage[]`** — Laravel storage metadata (`data_type`, `data_id`, `key`, `value`, `created_at`, `updated_at`), jo Flutter app me **kahin bhi use nahi hota**.
2. **`products[].translations[]`**, **`products[].unit.translations[]`**, **`products[].module.translations[]`**, **`products[].category.translations[]`** — Backend already translated `name` / `unit` bhej raha hai; `translations[]` array app me **unused** hai.
3. **`products[].module.description`** — Har product ke andar HTML description repeat ho raha hai; **unused** hai.
4. **`products[].category`** — Product ke andar pura nested `category` object (`storage`, `translations`, `created_at`, `updated_at`, `slug`, `featured`, `priority`, `status`) aa raha hai, jabki `category_id` aur `category_ids` already maujood hain.

---

## 2. Top-Level Fields

| JSON Key | Status | Notes |
|---|---|---|
| `total_size` | **REQUIRED (KEEP)** | Pagination total count |
| `limit` | **REQUIRED (KEEP)** | Pagination limit |
| `offset` | **REQUIRED (KEEP)** | Pagination offset |
| `products` | **REQUIRED (KEEP)** | Main discounted items list |
| `categories` | **REQUIRED (KEEP)** | Categories list (empty `[]` if none) |

---

## 3. `products[]` Fields

### UNUSED — BACKEND CAN REMOVE
- `type`
- `attributes`
- `created_at`
- `updated_at`
- `recommended`
- `is_approved`
- `expiry_date`
- `production_date`
- `batch_no`
- `batches`
- `ecommerce_item_details`
- `storage` *(entire array)*
- `translations` *(entire array)*
- `unit.created_at`, `unit.updated_at`, `unit.translations`
- `module.created_at`, `module.updated_at`, `module.storage`, `module.translations`, `module.description`, `module.stores_count`
- `category.created_at`, `category.updated_at`, `category.storage`, `category.translations`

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

## 4. Final Trimmed JSON Structure (Backend Target)

```json
{
  "total_size": 2,
  "limit": "50",
  "offset": "1",
  "products": [
    {
      "id": 15626,
      "name": "Freshly Buffalo Wings Sauce Smokey 354ml",
      "description": "Freshly Buffalo Wings Sauce Smokey 354ml",
      "image": "381640_main.jpg",
      "image_full_url": null,
      "images": [],
      "images_full_url": [],
      "category_id": 403,
      "category_ids": [
        { "id": "390", "position": 0, "name": "demo test..." },
        { "id": "403", "position": 1, "name": "demo" }
      ],
      "variations": [],
      "food_variations": [],
      "add_ons": [],
      "choice_options": [],
      "price": 15.95,
      "tax": 0,
      "tax_type": "percent",
      "discount": 2,
      "discount_type": "amount",
      "available_time_starts": "00:00:00",
      "available_time_ends": "23:59:59",
      "veg": 0,
      "status": 1,
      "stock": 100,
      "maximum_cart_quantity": null,
      "store_id": 11,
      "store_name": "Al-Khair Supermarket - (Saud Team Test)",
      "store_discount": 0,
      "zone_id": 6,
      "schedule_order": true,
      "delivery_time": "15-40 min",
      "min_delivery_time": 15,
      "max_delivery_time": 40,
      "free_delivery": false,
      "order_count": 2,
      "avg_rating": 0,
      "rating_count": 0,
      "reviews_count": 0,
      "module_id": 1,
      "module_type": "grocery",
      "is_campaign": 0,
      "flash_sale": 0,
      "slug": "freshly-buffalo-wings-sauce-smokey-354ml",
      "unit_id": 2,
      "unit_type": "kg",
      "unit": { "id": 2, "unit": "kg" },
      "organic": 0,
      "is_halal": 0,
      "halal_tag_status": 0,
      "is_basic": 0,
      "is_prescription_required": 0,
      "common_condition_id": 0,
      "brand_id": 0,
      "nutritions_name": [],
      "allergies_name": [],
      "generic_name": []
    }
  ],
  "categories": []
}
```

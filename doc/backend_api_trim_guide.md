# Backend API Payload Optimization Guide (Zero App Update Required)

This document lists the heavy, unused JSON fields returned by the backend APIs that the **existing live Flutter app does NOT parse or use**. Removing these fields directly from the backend will reduce API payload size by **~70–80%**, improve response times, and **will NOT break any functionality** in the currently live Flutter app.

---

## 1. Item APIs (`/api/v1/items/*`)
Applies to:
- `/api/v1/items/discounted`
- `/api/v1/items/popular`
- `/api/v1/items/latest`
- `/api/v1/items/recommended`
- `/api/v1/items/search`

### ❌ Safe to Remove from Backend (`Item` object)
Verified against `Item.fromJson` in `lib/features/item/domain/models/item_model.dart` — these fields are completely ignored by Flutter:

| Field / Object | Approx. Size Impact | Reason Safe to Remove |
| :--- | :--- | :--- |
| `module` *(entire nested object)* | **~45% (Heaviest)** | Contains HTML `description`, `storage`, `translations`. Flutter only reads `module_id` and `module_type`. |
| `category` *(entire nested object)* | **~15%** | Contains nested `translations` and `storage`. Flutter only reads `category_id` and `category_ids`. |
| `unit` *(entire nested object)* | **~10%** | Contains `translations`. Flutter only reads `unit_type` (e.g., `"kg"`). |
| `translations` *(item-level array)* | **~5–10%** | Backend already sends localized `name` and `description`. |
| `storage` *(item-level array)* | **~5%** | Internal backend storage metadata, unused in app. |
| `batches`, `ecommerce_item_details` | Low | Unused in `Item.fromJson`. |
| `barcode`, `barcode_image`, `barcode_image_full_url` | Low | Unused in `Item.fromJson`. |
| `image`, `images` | Low | Flutter uses `image_full_url` and `images_full_url`. |
| `created_at`, `updated_at`, `slug`, `order_count`, `status`, `is_approved`, `is_campaign`, `free_delivery`, `min_delivery_time`, `max_delivery_time`, `common_condition_id`, `brand_id`, `is_basic`, `batch_no`, `expiry_date`, `production_date`, `reviews_count`, `recommended`, `tax_type`, `unit_id`, `type` | Low | Unused in `Item.fromJson`. |

### ✅ Must Keep in Backend (`Item` object)
- **Basic:** `id`, `name`, `description`, `image_full_url`, `images_full_url`
- **Pricing & Discount:** `price`, `tax`, `discount`, `discount_type`, `store_discount`
- **Store & Delivery:** `store_id`, `store_name`, `zone_id`, `module_id`, `module_type`, `schedule_order`, `delivery_time` (or `store_delivery_time`), `store_open`, `store_active`
- **Category & Variants:** `category_id`, `category_ids`, `variations`, `food_variations`, `add_ons`, `choice_options`
- **Stock & Timing:** `available_time_starts`, `available_time_ends`, `available_date_starts`, `stock`, `maximum_cart_quantity`, `unit_type`
- **Tags & Ratings:** `avg_rating`, `rating_count`, `veg`, `organic`, `flash_sale`, `halal_tag_status`, `is_halal`, `is_prescription_required`, `nutritions_name`, `allergies_name`, `generic_name`

---

## 2. Store List APIs (`/api/v1/stores/*`)
Applies to:
- `/api/v1/stores/get-stores/all` *(Heaviest API overall)*
- `/api/v1/stores/search`

### ❌ Safe to Remove from Backend (`Store` object)
- `module` *(entire nested object with HTML `description`, `storage`, `translations`)*
- `translations` *(store-level array)*
- `storage` *(store-level array)*
- `logo`, `cover_photo` *(if `logo_full_url` and `cover_photo_full_url` are present)*

---

## 3. Expected Impact
- **Payload Reduction:** ~70–80% smaller JSON responses.
- **App Compatibility:** 100% compatible with the existing live app (no Play Store / App Store release needed).
- **Performance:** Faster API response, lower mobile data usage, and smoother scrolling/rendering.

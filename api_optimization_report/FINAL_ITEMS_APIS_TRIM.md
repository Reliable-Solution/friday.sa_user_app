# Backend API Optimization Guide (Most Reviewed & Discounted Items)

> **100% Flutter App Safety Guarantee:**
> Niche diye gaye sabhi **UNUSED** fields ka pure Flutter User App me **0 usage** hai. Backend se inhe hatane par app me **koi bhi crash ya UI issue nahi aayega**.

---

## API 1: `GET /api/v1/items/most-reviewed?type=all`

### UNUSED Fields (Backend Se Hata Dein)

#### High Priority (Sabse Zyada Size Kam Hoga)
- `products[].storage`
- `products[].translations`
- `products[].module.storage`
- `products[].module.translations`
- `products[].module.description`
- `products[].unit.translations`
- `categories[].storage`
- `categories[].translations`
- `categories[].childes[].storage`
- `categories[].childes[].translations`

#### Medium Priority
- `categories[].products_count`
- `categories[].childes_count`
- `categories[].childes[].products_count`
- `categories[].childes[].childes_count`
- `products[].module.stores_count`, `products[].module.created_at`, `products[].module.updated_at`
- `products[].unit.created_at`, `products[].unit.updated_at`
- `categories[].created_at`, `categories[].updated_at`
- `categories[].childes[].created_at`, `categories[].childes[].updated_at`

#### Low Priority
- `products[].type`
- `products[].attributes`
- `products[].created_at`
- `products[].updated_at`
- `products[].recommended`
- `products[].is_approved`
- `products[].expiry_date`
- `products[].production_date`
- `products[].temp_available`
- `products[].batch_no`
- `products[].batches`
- `products[].ecommerce_item_details`

### USED Fields (Backend Me Rakhna Hai — DO NOT REMOVE)
- **Top-level:** `total_size`, `limit`, `offset`, `products`, `categories`
- **Inside `products[]`:** `id`, `name`, `description`, `image`, `image_full_url`, `images`, `images_full_url`, `category_id`, `category_ids`, `variations`, `food_variations`, `add_ons`, `choice_options`, `price`, `tax`, `tax_type`, `discount`, `discount_type`, `available_time_starts`, `available_time_ends`, `veg`, `status`, `stock`, `maximum_cart_quantity`, `store_id`, `store_name`, `store_discount`, `zone_id`, `schedule_order`, `delivery_time`, `min_delivery_time`, `max_delivery_time`, `free_delivery`, `order_count`, `avg_rating`, `rating_count`, `reviews_count`, `module_id`, `module_type`, `is_campaign`, `flash_sale`, `slug`, `unit_id`, `unit_type`, `unit` (`id`, `unit`), `organic`, `is_halal`, `halal_tag_status`, `is_basic`, `is_prescription_required`, `common_condition_id`, `brand_id`, `nutritions_name`, `allergies_name`, `generic_name`
- **Inside `categories[]` & `childes[]`:** `id`, `name`, `image`, `image_full_url`, `parent_id`, `position`, `status`, `priority`, `module_id`, `slug`, `featured`, `childes`

---

## API 2: `GET /api/v1/items/discounted?type=all&offset=1&limit=50`

### UNUSED Fields (Backend Se Hata Dein)

#### High Priority (Sabse Zyada Size Kam Hoga)
- `products[].storage`
- `products[].translations`
- `products[].module.storage`
- `products[].module.translations`
- `products[].module.description`
- `products[].unit.translations`
- `products[].category.storage`
- `products[].category.translations`

#### Medium Priority
- `products[].module.stores_count`, `products[].module.created_at`, `products[].module.updated_at`
- `products[].unit.created_at`, `products[].unit.updated_at`
- `products[].category.created_at`, `products[].category.updated_at`

#### Low Priority
- `products[].type`
- `products[].attributes`
- `products[].created_at`
- `products[].updated_at`
- `products[].recommended`
- `products[].is_approved`
- `products[].expiry_date`
- `products[].production_date`
- `products[].batch_no`
- `products[].batches`
- `products[].ecommerce_item_details`

### USED Fields (Backend Me Rakhna Hai — DO NOT REMOVE)
- **Top-level:** `total_size`, `limit`, `offset`, `products`, `categories`
- **Inside `products[]`:** `id`, `name`, `description`, `image`, `image_full_url`, `images`, `images_full_url`, `category_id`, `category_ids`, `variations`, `food_variations`, `add_ons`, `choice_options`, `price`, `tax`, `tax_type`, `discount`, `discount_type`, `available_time_starts`, `available_time_ends`, `veg`, `status`, `stock`, `maximum_cart_quantity`, `store_id`, `store_name`, `store_discount`, `zone_id`, `schedule_order`, `delivery_time`, `min_delivery_time`, `max_delivery_time`, `free_delivery`, `order_count`, `avg_rating`, `rating_count`, `reviews_count`, `module_id`, `module_type`, `is_campaign`, `flash_sale`, `slug`, `unit_id`, `unit_type`, `unit` (`id`, `unit`), `organic`, `is_halal`, `halal_tag_status`, `is_basic`, `is_prescription_required`, `common_condition_id`, `brand_id`, `nutritions_name`, `allergies_name`, `generic_name`

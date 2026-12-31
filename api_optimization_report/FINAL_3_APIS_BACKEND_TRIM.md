# Final Backend Trim Guide (3 Heavy APIs)

> **100% Flutter App Working Flow Safety Guarantee:**
> Teeno APIs (`most-reviewed`, `discounted`, `get-stores/all`) me niche diye gaye sabhi **UNUSED** fields ka pure Flutter User App (screens, controllers, widgets, services, models) me **0 usage** hai.
> Dart `fromJson` me sabhi fields nullable (`?`) hain. Backend se in fields ko hatane par existing working flow me **100% koi bhi crash, break, ya UI issue nahi aayega**.

---

## 1. `GET /api/v1/items/most-reviewed?type=all`

### UNUSED (Backend Se Hata Dein)
- **High Priority:** `products[].storage`, `products[].translations`, `products[].module.storage`, `products[].module.translations`, `products[].module.description`, `products[].unit.translations`, `categories[].storage`, `categories[].translations`, `categories[].childes[].storage`, `categories[].childes[].translations`
- **Medium Priority:** `categories[].products_count`, `categories[].childes_count`, `categories[].childes[].products_count`, `categories[].childes[].childes_count`, `products[].module.stores_count`, `products[].module.created_at`, `products[].module.updated_at`, `products[].unit.created_at`, `products[].unit.updated_at`, `categories[].created_at`, `categories[].updated_at`, `categories[].childes[].created_at`, `categories[].childes[].updated_at`
- **Low Priority:** `products[].type`, `products[].attributes`, `products[].created_at`, `products[].updated_at`, `products[].recommended`, `products[].is_approved`, `products[].expiry_date`, `products[].production_date`, `products[].temp_available`, `products[].batch_no`, `products[].batches`, `products[].ecommerce_item_details`

### USED (Backend Me Rakhna Hai — DO NOT REMOVE)
- `total_size`, `limit`, `offset`, `products[]` (core item, price, discount, tax, store, delivery, rating, module_id/type, unit, variation fields), `categories[]` (`id`, `name`, `image`, `image_full_url`, `parent_id`, `position`, `status`, `priority`, `module_id`, `slug`, `featured`, `childes`)

---

## 2. `GET /api/v1/items/discounted?type=all&offset=1&limit=50`

### UNUSED (Backend Se Hata Dein)
- **High Priority:** `products[].storage`, `products[].translations`, `products[].module.storage`, `products[].module.translations`, `products[].module.description`, `products[].unit.translations`, `products[].category.storage`, `products[].category.translations`
- **Medium Priority:** `products[].module.stores_count`, `products[].module.created_at`, `products[].module.updated_at`, `products[].unit.created_at`, `products[].unit.updated_at`, `products[].category.created_at`, `products[].category.updated_at`
- **Low Priority:** `products[].type`, `products[].attributes`, `products[].created_at`, `products[].updated_at`, `products[].recommended`, `products[].is_approved`, `products[].expiry_date`, `products[].production_date`, `products[].batch_no`, `products[].batches`, `products[].ecommerce_item_details`

### USED (Backend Me Rakhna Hai — DO NOT REMOVE)
- `total_size`, `limit`, `offset`, `products[]` (core item, price, discount, tax, store, delivery, rating, module_id/type, unit, variation fields), `categories[]`

---

## 3. `GET /api/v1/stores/get-stores/all?store_type=all&offset=1&limit=12`

### UNUSED (Backend Se Hata Dein)
- **High Priority:** `stores[].storage`, `stores[].translations`, `stores[].module.storage`, `stores[].module.translations`, `stores[].module.description`, `stores[].store_sub_update_application`, `stores[].store_sub`, `stores[].subscription`
- **Medium Priority:** `stores[].module.stores_count`, `stores[].module.created_at`, `stores[].module.updated_at`, `stores[].schedules[].created_at`, `stores[].schedules[].updated_at`, `stores[].created_at`, `stores[].updated_at`, `stores[].is_online`, `stores[].last_online_at`, `stores[].is_web_online`, `stores[].last_web_online_at`, `stores[].iban`, `stores[].comission`, `stores[].footer_text`, `stores[].comment`
- **Low Priority:** `stores[].pos_system`, `stores[].pos_permission`, `stores[].chat_permission`, `stores[].review_permission`, `stores[].mobile_app_permission`, `stores[].expiry_barcode_permission`, `stores[].cash_payment_permission`, `stores[].digital_payment_permission`, `stores[].alert_day_before`, `stores[].item_expiry_alert`, `stores[].meta_title`, `stores[].meta_description`, `stores[].meta_image`, `stores[].meta_image_full_url`, `stores[].pickup_zone_id`, `stores[].total_campaigns`

### USED (Backend Me Rakhna Hai — DO NOT REMOVE)
- `total_size`, `limit`, `offset`, `stores[]` (`id`, `name`, `phone`, `email`, `logo`, `logo_full_url`, `cover_photo`, `cover_photo_full_url`, `latitude`, `longitude`, `address`, `minimum_order`, `schedule_order`, `status`, `vendor_id`, `free_delivery`, `delivery`, `take_away`, `item_section`, `tax`, `zone_id`, `reviews_section`, `active`, `off_day`, `self_delivery_system`, `delivery_partner_system`, `minimum_shipping_charge`, `delivery_time`, `pickup_time`, `veg`, `non_veg`, `order_count`, `total_order`, `module_id`, `order_place_to_schedule_interval`, `featured`, `per_km_shipping_charge`, `prescription_order`, `slug`, `maximum_shipping_charge`, `cutlery`, `announcement`, `announcement_message`, `store_business_model`, `package_id`, `deliverycharges`, `maximum_cod_order_amount`, `showdeliverycharges`, `open`, `distance`, `min_delivery_time`, `category_ids`, `discount_status`, `ratings`, `avg_rating`, `rating_count`, `positive_rating`, `total_items`, `is_recommended`, `halal_tag_status`, `extra_packaging_status`, `extra_packaging_amount`, `current_opening_time`, `gst_status`, `gst_code`, `discount`, `schedules` (`id`, `store_id`, `day`, `opening_time`, `closing_time`), `module` (`id`, `module_name`, `module_type`, `thumbnail`, `icon`, `status`, `theme_id`, `all_zone_service`, `icon_full_url`, `thumbnail_full_url`))

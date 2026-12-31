# Backend API Optimization Guide: `GET /api/v1/stores/get-stores/all`

**Endpoint:** `/api/v1/stores/get-stores/all?store_type=all&offset=1&limit=12`  
**HTTP Method:** `GET`  

> **100% Flutter App Safety Guarantee:**
> Niche diye gaye sabhi **UNUSED** fields ka pure Flutter User App me **0 usage** hai. Backend se inhe hatane par app me **koi bhi crash ya UI issue nahi aayega**.

---

## UNUSED Fields (Backend Se Hata Dein)

### High Priority (Sabse Zyada Size Kam Hoga)
- `stores[].storage`
- `stores[].translations`
- `stores[].module.storage`
- `stores[].module.translations`
- `stores[].module.description`
- `stores[].store_sub_update_application` *(duplicate of `subscription`)*
- `stores[].store_sub` *(duplicate of `subscription`)*
- `stores[].subscription` *(vendor/admin subscription object — user app me unused)*

### Medium Priority
- `stores[].module.stores_count`, `stores[].module.created_at`, `stores[].module.updated_at`
- `stores[].schedules[].created_at`, `stores[].schedules[].updated_at`
- `stores[].created_at`, `stores[].updated_at`
- `stores[].is_online`, `stores[].last_online_at`, `stores[].is_web_online`, `stores[].last_web_online_at`
- `stores[].iban`, `stores[].comission`, `stores[].footer_text`, `stores[].comment`

### Low Priority
- `stores[].pos_system`
- `stores[].pos_permission`
- `stores[].chat_permission`
- `stores[].review_permission`
- `stores[].mobile_app_permission`
- `stores[].expiry_barcode_permission`
- `stores[].cash_payment_permission`
- `stores[].digital_payment_permission`
- `stores[].alert_day_before`
- `stores[].item_expiry_alert`
- `stores[].meta_title`, `stores[].meta_description`, `stores[].meta_image`, `stores[].meta_image_full_url`
- `stores[].pickup_zone_id`, `stores[].total_campaigns`

---

## USED Fields (Backend Me Rakhna Hai — DO NOT REMOVE)
- **Top-level:** `total_size`, `limit`, `offset`, `stores`
- **Inside `stores[]`:** `id`, `name`, `phone`, `email`, `logo`, `logo_full_url`, `cover_photo`, `cover_photo_full_url`, `latitude`, `longitude`, `address`, `minimum_order`, `schedule_order`, `status`, `vendor_id`, `free_delivery`, `delivery`, `take_away`, `item_section`, `tax`, `zone_id`, `reviews_section`, `active`, `off_day`, `self_delivery_system`, `delivery_partner_system`, `minimum_shipping_charge`, `delivery_time`, `pickup_time`, `veg`, `non_veg`, `order_count`, `total_order`, `module_id`, `order_place_to_schedule_interval`, `featured`, `per_km_shipping_charge`, `prescription_order`, `slug`, `maximum_shipping_charge`, `cutlery`, `announcement`, `announcement_message`, `store_business_model`, `package_id`, `deliverycharges`, `maximum_cod_order_amount`, `showdeliverycharges`, `open`, `distance`, `min_delivery_time`, `category_ids`, `discount_status`, `ratings`, `avg_rating`, `rating_count`, `positive_rating`, `total_items`, `is_recommended`, `halal_tag_status`, `extra_packaging_status`, `extra_packaging_amount`, `current_opening_time`, `gst_status`, `gst_code`, `discount`, `schedules` (`id`, `store_id`, `day`, `opening_time`, `closing_time`), `module` (`id`, `module_name`, `module_type`, `thumbnail`, `icon`, `status`, `theme_id`, `all_zone_service`, `icon_full_url`, `thumbnail_full_url`)

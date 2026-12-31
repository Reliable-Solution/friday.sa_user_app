# Backend Required Fields (DO NOT REMOVE)

This report lists all JSON fields that the Flutter application actively depends on. Removing any of these fields will break UI rendering, business logic, navigation, or serialization.

## categoryUri (`/api/v1/categories` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `CategoryModel` | 186 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `CategoryModel` | 125 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `parent_id` | `CategoryModel` | 2 files | `lib/features/item/domain/models/basic_medicine_model.dart`, `lib/features/search/domain/models/popular_categories_model.dart` |
| `position` | `CategoryModel` | 37 files | `lib/helper/scroll_helper.dart`, `lib/common/widgets/paginated_list_view.dart` |
| `created_at` | `CategoryModel` | 49 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `CategoryModel` | 39 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `image_full_url` | `CategoryModel` | 81 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `total_size` | `ItemModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `ItemModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `id` | `ItemModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `ItemModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `description` | `ItemModel` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `image_full_url` | `ItemModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `category_id` | `ItemModel` | 4 files | `lib/features/home/widgets/web/web_featured_categories_view_widget.dart`, `lib/features/home/widgets/views/featured_categories_view.dart` |
| `price` | `ItemModel` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `tax` | `ItemModel` | 7 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `discount` | `ItemModel` | 44 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `discount_type` | `ItemModel` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_starts` | `ItemModel` | 10 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_ends` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `store_id` | `ItemModel` | 39 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `store_name` | `ItemModel` | 17 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `zone_id` | `ItemModel` | 35 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `store_discount` | `ItemModel` | 20 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `schedule_order` | `ItemModel` | 8 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/card_design/store_card_with_distance.dart` |
| `avg_rating` | `ItemModel` | 32 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `rating_count` | `ItemModel` | 28 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `module_id` | `ItemModel` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `module_type` | `ItemModel` | 57 files | `lib/helper/taxi_helper.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `veg` | `ItemModel` | 11 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `stock` | `ItemModel` | 19 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `unit_type` | `ItemModel` | 16 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `available_date_starts` | `ItemModel` | 6 files | `lib/features/store/screens/campaign_screen.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `organic` | `ItemModel` | 3 files | `lib/common/widgets/organic_tag.dart`, `lib/features/home/widgets/views/special_offer_view.dart` |
| `maximum_cart_quantity` | `ItemModel` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/cart_count_view.dart` |
| `flash_sale` | `ItemModel` | 3 files | `lib/features/checkout/screens/checkout_screen.dart`, `lib/features/flash_sale/controllers/flash_sale_controller.dart` |
| `halal_tag_status` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `is_halal` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `is_prescription_required` | `ItemModel` | 6 files | `lib/features/cart/widgets/cart_item_widget.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `nutritions_name` | `ItemModel` | 3 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `allergies_name` | `ItemModel` | 3 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `generic_name` | `ItemModel` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `delivery_time` | `ItemModel` | 5 files | `lib/common/widgets/card_design/store_card_with_distance.dart`, `lib/features/favourite/widgets/fav_store_card_widget.dart` |
| `store_open` | `ItemModel` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `store_active` | `ItemModel` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `type` | `ItemModel` | 43 files | `lib/api/api_client.dart`, `lib/helper/notification_helper.dart` |
| `title` | `ItemModel` | 72 files | `lib/helper/notification_helper.dart`, `lib/common/widgets/custom_app_bar.dart` |
| `options` | `ItemModel` | 7 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `required` | `ItemModel` | 4 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_text_field.dart` |
| `label` | `ItemModel` | 4 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/features/cart/widgets/cart_item_widget.dart` |
| ... | ... | ... | *93 more required fields* |

## storeCategoryUri (`/api/v1/categories/for-stores` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `CategoryModel` | 186 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `CategoryModel` | 125 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `parent_id` | `CategoryModel` | 2 files | `lib/features/item/domain/models/basic_medicine_model.dart`, `lib/features/search/domain/models/popular_categories_model.dart` |
| `position` | `CategoryModel` | 37 files | `lib/helper/scroll_helper.dart`, `lib/common/widgets/paginated_list_view.dart` |
| `created_at` | `CategoryModel` | 49 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `CategoryModel` | 39 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `image_full_url` | `CategoryModel` | 81 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `total_size` | `ItemModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `ItemModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `id` | `ItemModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `ItemModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `description` | `ItemModel` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `image_full_url` | `ItemModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `category_id` | `ItemModel` | 4 files | `lib/features/home/widgets/web/web_featured_categories_view_widget.dart`, `lib/features/home/widgets/views/featured_categories_view.dart` |
| `price` | `ItemModel` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `tax` | `ItemModel` | 7 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `discount` | `ItemModel` | 44 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `discount_type` | `ItemModel` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_starts` | `ItemModel` | 10 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_ends` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `store_id` | `ItemModel` | 39 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `store_name` | `ItemModel` | 17 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `zone_id` | `ItemModel` | 35 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `store_discount` | `ItemModel` | 20 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `schedule_order` | `ItemModel` | 8 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/card_design/store_card_with_distance.dart` |
| `avg_rating` | `ItemModel` | 32 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `rating_count` | `ItemModel` | 28 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `module_id` | `ItemModel` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `module_type` | `ItemModel` | 57 files | `lib/helper/taxi_helper.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `veg` | `ItemModel` | 11 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `stock` | `ItemModel` | 19 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `unit_type` | `ItemModel` | 16 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `available_date_starts` | `ItemModel` | 6 files | `lib/features/store/screens/campaign_screen.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `organic` | `ItemModel` | 3 files | `lib/common/widgets/organic_tag.dart`, `lib/features/home/widgets/views/special_offer_view.dart` |
| `maximum_cart_quantity` | `ItemModel` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/cart_count_view.dart` |
| `flash_sale` | `ItemModel` | 3 files | `lib/features/checkout/screens/checkout_screen.dart`, `lib/features/flash_sale/controllers/flash_sale_controller.dart` |
| `halal_tag_status` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `is_halal` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `is_prescription_required` | `ItemModel` | 6 files | `lib/features/cart/widgets/cart_item_widget.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `nutritions_name` | `ItemModel` | 3 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `allergies_name` | `ItemModel` | 3 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `generic_name` | `ItemModel` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `delivery_time` | `ItemModel` | 5 files | `lib/common/widgets/card_design/store_card_with_distance.dart`, `lib/features/favourite/widgets/fav_store_card_widget.dart` |
| `store_open` | `ItemModel` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `store_active` | `ItemModel` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `type` | `ItemModel` | 43 files | `lib/api/api_client.dart`, `lib/helper/notification_helper.dart` |
| `title` | `ItemModel` | 72 files | `lib/helper/notification_helper.dart`, `lib/common/widgets/custom_app_bar.dart` |
| `options` | `ItemModel` | 7 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `required` | `ItemModel` | 4 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_text_field.dart` |
| `label` | `ItemModel` | 4 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/features/cart/widgets/cart_item_widget.dart` |
| ... | ... | ... | *93 more required fields* |

## bannerUri (`/api/v1/banners` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `BannerModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `title` | `BannerModel` | 72 files | `lib/helper/notification_helper.dart`, `lib/common/widgets/custom_app_bar.dart` |
| `type` | `BannerModel` | 43 files | `lib/api/api_client.dart`, `lib/helper/notification_helper.dart` |
| `image_full_url` | `BannerModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `link` | `BannerModel` | 3 files | `lib/common/widgets/footer_view.dart`, `lib/features/banner/controllers/banner_controller.dart` |
| `store` | `BannerModel` | 47 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `item` | `BannerModel` | 42 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `id` | `ParcelOtherBannerModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `module_id` | `ParcelOtherBannerModel` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `key` | `ParcelOtherBannerModel` | 427 files | `lib/main.dart`, `lib/main_dev.dart` |
| `value_full_url` | `ParcelOtherBannerModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `type` | `ParcelOtherBannerModel` | 43 files | `lib/api/api_client.dart`, `lib/helper/notification_helper.dart` |
| `status` | `ParcelOtherBannerModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `ParcelOtherBannerModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `ParcelOtherBannerModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `bottom_section_banner_full_url` | `PromotionalBanner` | 2 files | `lib/features/home/widgets/web/web_promotional_banner_view_widget.dart`, `lib/features/home/widgets/views/promotional_banner_view.dart` |

## storeItemUri (`/api/v1/items/latest` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `AddressModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `address_type` | `AddressModel` | 16 files | `lib/common/widgets/address_widget.dart`, `lib/common/widgets/web_menu_bar.dart` |
| `contact_person_number` | `AddressModel` | 16 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/order_successful_screen.dart` |
| `address` | `AddressModel` | 44 files | `lib/common/widgets/no_data_screen.dart`, `lib/common/widgets/footer_view.dart` |
| `additional_address` | `AddressModel` | 3 files | `lib/features/parcel/screens/parcel_location_screen.dart`, `lib/features/parcel/widgets/receiver_details_botton_sheet_widget.dart` |
| `latitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `longitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `zone_ids` | `AddressModel` | 30 files | `lib/main.dart`, `lib/main_dev.dart` |
| `_method` | `AddressModel` | 5 files | `lib/api/curl_logger_interceptor.dart`, `lib/features/payment/controllers/dhamen_controller.dart` |
| `contact_person_name` | `AddressModel` | 14 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `road` | `AddressModel` | 9 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `house` | `AddressModel` | 11 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `floor` | `AddressModel` | 15 files | `lib/helper/price_converter.dart`, `lib/helper/date_converter.dart` |
| `area_ids` | `AddressModel` | 6 files | `lib/api/api_client.dart`, `lib/features/store/domain/repositories/store_repository.dart` |
| `contact_person_email` | `AddressModel` | 33 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `total_size` | `CartSuggestItemModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `CartSuggestItemModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/recommended_product_model.dart` |
| `offset` | `CartSuggestItemModel` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `total_size` | `ItemModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `ItemModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `id` | `ItemModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `ItemModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `description` | `ItemModel` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `image_full_url` | `ItemModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `category_id` | `ItemModel` | 4 files | `lib/features/home/widgets/web/web_featured_categories_view_widget.dart`, `lib/features/home/widgets/views/featured_categories_view.dart` |
| `price` | `ItemModel` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `tax` | `ItemModel` | 7 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `discount` | `ItemModel` | 44 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `discount_type` | `ItemModel` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_starts` | `ItemModel` | 10 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_ends` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `store_id` | `ItemModel` | 39 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `store_name` | `ItemModel` | 17 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `zone_id` | `ItemModel` | 35 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `store_discount` | `ItemModel` | 20 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `schedule_order` | `ItemModel` | 8 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/card_design/store_card_with_distance.dart` |
| `avg_rating` | `ItemModel` | 32 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `rating_count` | `ItemModel` | 28 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `module_id` | `ItemModel` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `module_type` | `ItemModel` | 57 files | `lib/helper/taxi_helper.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `veg` | `ItemModel` | 11 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `stock` | `ItemModel` | 19 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `unit_type` | `ItemModel` | 16 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `available_date_starts` | `ItemModel` | 6 files | `lib/features/store/screens/campaign_screen.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `organic` | `ItemModel` | 3 files | `lib/common/widgets/organic_tag.dart`, `lib/features/home/widgets/views/special_offer_view.dart` |
| `maximum_cart_quantity` | `ItemModel` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/cart_count_view.dart` |
| `flash_sale` | `ItemModel` | 3 files | `lib/features/checkout/screens/checkout_screen.dart`, `lib/features/flash_sale/controllers/flash_sale_controller.dart` |
| `halal_tag_status` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `is_halal` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `is_prescription_required` | `ItemModel` | 6 files | `lib/features/cart/widgets/cart_item_widget.dart`, `lib/features/item/screens/item_details_screen.dart` |
| ... | ... | ... | *151 more required fields* |

## popularItemUri (`/api/v1/items/popular` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `total_size` | `BasicMedicineModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `BasicMedicineModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `offset` | `BasicMedicineModel` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `id` | `BasicMedicineModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `position` | `BasicMedicineModel` | 36 files | `lib/helper/scroll_helper.dart`, `lib/common/widgets/paginated_list_view.dart` |
| `name` | `BasicMedicineModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `unit` | `BasicMedicineModel` | 16 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `created_at` | `BasicMedicineModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `BasicMedicineModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `module_name` | `BasicMedicineModel` | 12 files | `lib/common/widgets/custom_navigation_drawer.dart`, `lib/common/widgets/card_design/store_card_with_distance.dart` |
| `module_type` | `BasicMedicineModel` | 57 files | `lib/helper/taxi_helper.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `thumbnail` | `BasicMedicineModel` | 4 files | `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart`, `lib/features/flash_sale/domain/models/product_flash_sale.dart` |
| `status` | `BasicMedicineModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `stores_count` | `BasicMedicineModel` | 5 files | `lib/features/home/widgets/banner_view.dart`, `lib/common/models/module_model.dart` |
| `icon` | `BasicMedicineModel` | 31 files | `lib/common/widgets/cancellation_dialog.dart`, `lib/common/widgets/menu_drawer.dart` |
| `theme_id` | `BasicMedicineModel` | 5 files | `lib/features/home/widgets/banner_view.dart`, `lib/common/models/module_model.dart` |
| `description` | `BasicMedicineModel` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `all_zone_service` | `BasicMedicineModel` | 3 files | `lib/features/flash_sale/domain/models/product_flash_sale.dart`, `lib/features/flash_sale/domain/models/flash_sale_model.dart` |
| `image` | `BasicMedicineModel` | 20 files | `lib/helper/notification_helper.dart`, `lib/helper/marker_helper.dart` |
| `parent_id` | `BasicMedicineModel` | 1 files | `lib/features/search/domain/models/popular_categories_model.dart` |
| `priority` | `BasicMedicineModel` | 1 files | `lib/features/search/domain/models/popular_categories_model.dart` |
| `module_id` | `BasicMedicineModel` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `slug` | `BasicMedicineModel` | 6 files | `lib/features/store/screens/store_screen.dart`, `lib/features/store/controllers/store_controller.dart` |
| `featured` | `BasicMedicineModel` | 6 files | `lib/common/widgets/card_design/store_card_with_distance.dart`, `lib/features/store/widgets/store_description_view_widget.dart` |
| `id` | `CommonConditionModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `CommonConditionModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `slug` | `CommonConditionModel` | 6 files | `lib/features/store/screens/store_screen.dart`, `lib/features/store/controllers/store_controller.dart` |
| `status` | `CommonConditionModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `CommonConditionModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `CommonConditionModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `items_count` | `CommonConditionModel` | 1 files | `lib/features/brands/domain/models/brands_model.dart` |
| `translationable_type` | `CommonConditionModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart` |
| `translationable_id` | `CommonConditionModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart` |
| `locale` | `CommonConditionModel` | 35 files | `lib/main.dart`, `lib/main_dev.dart` |
| `key` | `CommonConditionModel` | 427 files | `lib/main.dart`, `lib/main_dev.dart` |
| `value` | `CommonConditionModel` | 36 files | `lib/local/cache_response.g.dart`, `lib/api/curl_logger_interceptor.dart` |
| `total_size` | `Item` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `Item` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `id` | `Item` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `Item` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `description` | `Item` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `image_full_url` | `Item` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `category_id` | `Item` | 4 files | `lib/features/home/widgets/web/web_featured_categories_view_widget.dart`, `lib/features/home/widgets/views/featured_categories_view.dart` |
| `price` | `Item` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `tax` | `Item` | 7 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `discount` | `Item` | 44 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `discount_type` | `Item` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_starts` | `Item` | 10 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_ends` | `Item` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `store_id` | `Item` | 39 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| ... | ... | ... | *74 more required fields* |

## reviewedItemUri (`/api/v1/items/most-reviewed` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `total_size` | `BasicMedicineModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `BasicMedicineModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `offset` | `BasicMedicineModel` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `id` | `BasicMedicineModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `position` | `BasicMedicineModel` | 36 files | `lib/helper/scroll_helper.dart`, `lib/common/widgets/paginated_list_view.dart` |
| `name` | `BasicMedicineModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `unit` | `BasicMedicineModel` | 16 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `created_at` | `BasicMedicineModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `BasicMedicineModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `module_name` | `BasicMedicineModel` | 12 files | `lib/common/widgets/custom_navigation_drawer.dart`, `lib/common/widgets/card_design/store_card_with_distance.dart` |
| `module_type` | `BasicMedicineModel` | 57 files | `lib/helper/taxi_helper.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `thumbnail` | `BasicMedicineModel` | 4 files | `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart`, `lib/features/flash_sale/domain/models/product_flash_sale.dart` |
| `status` | `BasicMedicineModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `stores_count` | `BasicMedicineModel` | 5 files | `lib/features/home/widgets/banner_view.dart`, `lib/common/models/module_model.dart` |
| `icon` | `BasicMedicineModel` | 31 files | `lib/common/widgets/cancellation_dialog.dart`, `lib/common/widgets/menu_drawer.dart` |
| `theme_id` | `BasicMedicineModel` | 5 files | `lib/features/home/widgets/banner_view.dart`, `lib/common/models/module_model.dart` |
| `description` | `BasicMedicineModel` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `all_zone_service` | `BasicMedicineModel` | 3 files | `lib/features/flash_sale/domain/models/product_flash_sale.dart`, `lib/features/flash_sale/domain/models/flash_sale_model.dart` |
| `image` | `BasicMedicineModel` | 20 files | `lib/helper/notification_helper.dart`, `lib/helper/marker_helper.dart` |
| `parent_id` | `BasicMedicineModel` | 1 files | `lib/features/search/domain/models/popular_categories_model.dart` |
| `priority` | `BasicMedicineModel` | 1 files | `lib/features/search/domain/models/popular_categories_model.dart` |
| `module_id` | `BasicMedicineModel` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `slug` | `BasicMedicineModel` | 6 files | `lib/features/store/screens/store_screen.dart`, `lib/features/store/controllers/store_controller.dart` |
| `featured` | `BasicMedicineModel` | 6 files | `lib/common/widgets/card_design/store_card_with_distance.dart`, `lib/features/store/widgets/store_description_view_widget.dart` |
| `id` | `CommonConditionModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `CommonConditionModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `slug` | `CommonConditionModel` | 6 files | `lib/features/store/screens/store_screen.dart`, `lib/features/store/controllers/store_controller.dart` |
| `status` | `CommonConditionModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `CommonConditionModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `CommonConditionModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `items_count` | `CommonConditionModel` | 1 files | `lib/features/brands/domain/models/brands_model.dart` |
| `translationable_type` | `CommonConditionModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart` |
| `translationable_id` | `CommonConditionModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart` |
| `locale` | `CommonConditionModel` | 35 files | `lib/main.dart`, `lib/main_dev.dart` |
| `key` | `CommonConditionModel` | 427 files | `lib/main.dart`, `lib/main_dev.dart` |
| `value` | `CommonConditionModel` | 36 files | `lib/local/cache_response.g.dart`, `lib/api/curl_logger_interceptor.dart` |
| `total_size` | `Item` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `Item` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `id` | `Item` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `Item` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `description` | `Item` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `image_full_url` | `Item` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `category_id` | `Item` | 4 files | `lib/features/home/widgets/web/web_featured_categories_view_widget.dart`, `lib/features/home/widgets/views/featured_categories_view.dart` |
| `price` | `Item` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `tax` | `Item` | 7 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `discount` | `Item` | 44 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `discount_type` | `Item` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_starts` | `Item` | 10 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_ends` | `Item` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `store_id` | `Item` | 39 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| ... | ... | ... | *74 more required fields* |

## categoryItemUri (`/api/v1/categories/items/` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `CategoryModel` | 186 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `CategoryModel` | 125 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `parent_id` | `CategoryModel` | 2 files | `lib/features/item/domain/models/basic_medicine_model.dart`, `lib/features/search/domain/models/popular_categories_model.dart` |
| `position` | `CategoryModel` | 37 files | `lib/helper/scroll_helper.dart`, `lib/common/widgets/paginated_list_view.dart` |
| `created_at` | `CategoryModel` | 49 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `CategoryModel` | 39 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `image_full_url` | `CategoryModel` | 81 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `total_size` | `ItemModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `ItemModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `id` | `ItemModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `ItemModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `description` | `ItemModel` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `image_full_url` | `ItemModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `category_id` | `ItemModel` | 4 files | `lib/features/home/widgets/web/web_featured_categories_view_widget.dart`, `lib/features/home/widgets/views/featured_categories_view.dart` |
| `price` | `ItemModel` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `tax` | `ItemModel` | 7 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `discount` | `ItemModel` | 44 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `discount_type` | `ItemModel` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_starts` | `ItemModel` | 10 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_ends` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `store_id` | `ItemModel` | 39 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `store_name` | `ItemModel` | 17 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `zone_id` | `ItemModel` | 35 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `store_discount` | `ItemModel` | 20 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `schedule_order` | `ItemModel` | 8 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/card_design/store_card_with_distance.dart` |
| `avg_rating` | `ItemModel` | 32 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `rating_count` | `ItemModel` | 28 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `module_id` | `ItemModel` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `module_type` | `ItemModel` | 57 files | `lib/helper/taxi_helper.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `veg` | `ItemModel` | 11 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `stock` | `ItemModel` | 19 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `unit_type` | `ItemModel` | 16 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `available_date_starts` | `ItemModel` | 6 files | `lib/features/store/screens/campaign_screen.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `organic` | `ItemModel` | 3 files | `lib/common/widgets/organic_tag.dart`, `lib/features/home/widgets/views/special_offer_view.dart` |
| `maximum_cart_quantity` | `ItemModel` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/cart_count_view.dart` |
| `flash_sale` | `ItemModel` | 3 files | `lib/features/checkout/screens/checkout_screen.dart`, `lib/features/flash_sale/controllers/flash_sale_controller.dart` |
| `halal_tag_status` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `is_halal` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `is_prescription_required` | `ItemModel` | 6 files | `lib/features/cart/widgets/cart_item_widget.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `nutritions_name` | `ItemModel` | 3 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `allergies_name` | `ItemModel` | 3 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `generic_name` | `ItemModel` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `delivery_time` | `ItemModel` | 5 files | `lib/common/widgets/card_design/store_card_with_distance.dart`, `lib/features/favourite/widgets/fav_store_card_widget.dart` |
| `store_open` | `ItemModel` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `store_active` | `ItemModel` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `type` | `ItemModel` | 43 files | `lib/api/api_client.dart`, `lib/helper/notification_helper.dart` |
| `title` | `ItemModel` | 72 files | `lib/helper/notification_helper.dart`, `lib/common/widgets/custom_app_bar.dart` |
| `options` | `ItemModel` | 7 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `required` | `ItemModel` | 4 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_text_field.dart` |
| `label` | `ItemModel` | 4 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/features/cart/widgets/cart_item_widget.dart` |
| ... | ... | ... | *93 more required fields* |

## categoryStoreUri (`/api/v1/categories/stores/` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `CategoryModel` | 186 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `CategoryModel` | 125 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `parent_id` | `CategoryModel` | 2 files | `lib/features/item/domain/models/basic_medicine_model.dart`, `lib/features/search/domain/models/popular_categories_model.dart` |
| `position` | `CategoryModel` | 37 files | `lib/helper/scroll_helper.dart`, `lib/common/widgets/paginated_list_view.dart` |
| `created_at` | `CategoryModel` | 49 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `CategoryModel` | 39 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `image_full_url` | `CategoryModel` | 81 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `total_size` | `ItemModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `ItemModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `id` | `ItemModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `ItemModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `description` | `ItemModel` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `image_full_url` | `ItemModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `category_id` | `ItemModel` | 4 files | `lib/features/home/widgets/web/web_featured_categories_view_widget.dart`, `lib/features/home/widgets/views/featured_categories_view.dart` |
| `price` | `ItemModel` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `tax` | `ItemModel` | 7 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `discount` | `ItemModel` | 44 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `discount_type` | `ItemModel` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_starts` | `ItemModel` | 10 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_ends` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `store_id` | `ItemModel` | 39 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `store_name` | `ItemModel` | 17 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `zone_id` | `ItemModel` | 35 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `store_discount` | `ItemModel` | 20 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `schedule_order` | `ItemModel` | 8 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/card_design/store_card_with_distance.dart` |
| `avg_rating` | `ItemModel` | 32 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `rating_count` | `ItemModel` | 28 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `module_id` | `ItemModel` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `module_type` | `ItemModel` | 57 files | `lib/helper/taxi_helper.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `veg` | `ItemModel` | 11 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `stock` | `ItemModel` | 19 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `unit_type` | `ItemModel` | 16 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `available_date_starts` | `ItemModel` | 6 files | `lib/features/store/screens/campaign_screen.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `organic` | `ItemModel` | 3 files | `lib/common/widgets/organic_tag.dart`, `lib/features/home/widgets/views/special_offer_view.dart` |
| `maximum_cart_quantity` | `ItemModel` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/cart_count_view.dart` |
| `flash_sale` | `ItemModel` | 3 files | `lib/features/checkout/screens/checkout_screen.dart`, `lib/features/flash_sale/controllers/flash_sale_controller.dart` |
| `halal_tag_status` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `is_halal` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `is_prescription_required` | `ItemModel` | 6 files | `lib/features/cart/widgets/cart_item_widget.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `nutritions_name` | `ItemModel` | 3 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `allergies_name` | `ItemModel` | 3 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `generic_name` | `ItemModel` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `delivery_time` | `ItemModel` | 5 files | `lib/common/widgets/card_design/store_card_with_distance.dart`, `lib/features/favourite/widgets/fav_store_card_widget.dart` |
| `store_open` | `ItemModel` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `store_active` | `ItemModel` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `type` | `ItemModel` | 43 files | `lib/api/api_client.dart`, `lib/helper/notification_helper.dart` |
| `title` | `ItemModel` | 72 files | `lib/helper/notification_helper.dart`, `lib/common/widgets/custom_app_bar.dart` |
| `options` | `ItemModel` | 7 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `required` | `ItemModel` | 4 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_text_field.dart` |
| `label` | `ItemModel` | 4 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/features/cart/widgets/cart_item_widget.dart` |
| ... | ... | ... | *93 more required fields* |

## configUri (`/api/v1/config` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `AddressModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `address_type` | `AddressModel` | 16 files | `lib/common/widgets/address_widget.dart`, `lib/common/widgets/web_menu_bar.dart` |
| `contact_person_number` | `AddressModel` | 16 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/order_successful_screen.dart` |
| `address` | `AddressModel` | 44 files | `lib/common/widgets/no_data_screen.dart`, `lib/common/widgets/footer_view.dart` |
| `additional_address` | `AddressModel` | 3 files | `lib/features/parcel/screens/parcel_location_screen.dart`, `lib/features/parcel/widgets/receiver_details_botton_sheet_widget.dart` |
| `latitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `longitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `zone_ids` | `AddressModel` | 30 files | `lib/main.dart`, `lib/main_dev.dart` |
| `_method` | `AddressModel` | 5 files | `lib/api/curl_logger_interceptor.dart`, `lib/features/payment/controllers/dhamen_controller.dart` |
| `contact_person_name` | `AddressModel` | 14 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `road` | `AddressModel` | 9 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `house` | `AddressModel` | 11 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `floor` | `AddressModel` | 15 files | `lib/helper/price_converter.dart`, `lib/helper/date_converter.dart` |
| `area_ids` | `AddressModel` | 6 files | `lib/api/api_client.dart`, `lib/features/store/domain/repositories/store_repository.dart` |
| `contact_person_email` | `AddressModel` | 33 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `fixed_header_title` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `fixed_header_sub_title` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `fixed_header_image_full_url` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `fixed_module_title` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `fixed_module_sub_title` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `fixed_location_title` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `join_seller_title` | `LandingModel` | 1 files | `lib/features/location/widgets/registration_card_widget.dart` |
| `join_seller_sub_title` | `LandingModel` | 1 files | `lib/features/location/widgets/registration_card_widget.dart` |
| `join_seller_button_name` | `LandingModel` | 1 files | `lib/features/location/widgets/registration_card_widget.dart` |
| `join_delivery_man_title` | `LandingModel` | 1 files | `lib/features/location/widgets/registration_card_widget.dart` |
| `join_delivery_man_sub_title` | `LandingModel` | 1 files | `lib/features/location/widgets/registration_card_widget.dart` |
| `join_delivery_man_button_name` | `LandingModel` | 1 files | `lib/features/location/widgets/registration_card_widget.dart` |
| `download_user_app_title` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `download_user_app_sub_title` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `download_user_app_image_full_url` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `download_user_app_links` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `available_zone_status` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `available_zone_title` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `available_zone_short_description` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `available_zone_image_full_url` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `join_seller_status` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `join_delivery_man_status` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `id` | `LandingModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `title` | `LandingModel` | 72 files | `lib/helper/notification_helper.dart`, `lib/common/widgets/custom_app_bar.dart` |
| `image_full_url` | `LandingModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `status` | `LandingModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `LandingModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `LandingModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `translationable_type` | `LandingModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/item/domain/models/common_condition_model.dart` |
| `translationable_id` | `LandingModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/item/domain/models/common_condition_model.dart` |
| `locale` | `LandingModel` | 35 files | `lib/main.dart`, `lib/main_dev.dart` |
| `key` | `LandingModel` | 427 files | `lib/main.dart`, `lib/main_dev.dart` |
| `value` | `LandingModel` | 36 files | `lib/local/cache_response.g.dart`, `lib/api/curl_logger_interceptor.dart` |
| `playstore_url_status` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `playstore_url` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| ... | ... | ... | *19 more required fields* |

## trackUri (`/api/v1/customer/order/track?order_id=` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `total_size` | `CancellationData` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `CancellationData` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `offset` | `CancellationData` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `id` | `CancellationData` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `reason` | `CancellationData` | 5 files | `lib/features/chat/screens/chat_screen.dart`, `lib/features/order/widgets/cancellation_dialogue_widget.dart` |
| `user_type` | `CancellationData` | 2 files | `lib/features/chat/widgets/message_bubble_widget.dart`, `lib/features/controller_screen/models/controller_model.dart` |
| `status` | `CancellationData` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `CancellationData` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `CancellationData` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `total_size` | `OrderCancellationBody` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `OrderCancellationBody` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `offset` | `OrderCancellationBody` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `id` | `OrderCancellationBody` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `reason` | `OrderCancellationBody` | 5 files | `lib/features/chat/screens/chat_screen.dart`, `lib/features/order/widgets/cancellation_dialogue_widget.dart` |
| `user_type` | `OrderCancellationBody` | 2 files | `lib/features/chat/widgets/message_bubble_widget.dart`, `lib/features/controller_screen/models/controller_model.dart` |
| `status` | `OrderCancellationBody` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `OrderCancellationBody` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `OrderCancellationBody` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `id` | `OrderDetailsModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `item_id` | `OrderDetailsModel` | 4 files | `lib/features/cart/controllers/cart_controller.dart`, `lib/features/cart/domain/models/online_cart_model.dart` |
| `order_id` | `OrderDetailsModel` | 22 files | `lib/helper/notification_helper.dart`, `lib/helper/splash_route_helper.dart` |
| `price` | `OrderDetailsModel` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `item_details` | `OrderDetailsModel` | 4 files | `lib/features/review/widgets/item_review_widget.dart`, `lib/features/order/screens/order_details_screen.dart` |
| `discount_type` | `OrderDetailsModel` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `quantity` | `OrderDetailsModel` | 16 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/cart_count_view.dart` |
| `created_at` | `OrderDetailsModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `OrderDetailsModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `item_campaign_id` | `OrderDetailsModel` | 2 files | `lib/features/order/screens/order_details_screen.dart`, `lib/features/order/widgets/order_info_widget.dart` |
| `image_full_url` | `OrderDetailsModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `is_guest` | `OrderDetailsModel` | 3 files | `lib/features/order/screens/order_details_screen.dart`, `lib/features/cart/domain/models/online_cart_model.dart` |
| `name` | `OrderDetailsModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `total_size` | `PaginatedOrderModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `PaginatedOrderModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `id` | `PaginatedOrderModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `user_id` | `PaginatedOrderModel` | 8 files | `lib/features/payment/screens/payment_webview_screen.dart`, `lib/features/payment/screens/payment_screen.dart` |
| `order_amount` | `PaginatedOrderModel` | 9 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/payment_failed_dialog.dart` |
| `coupon_discount_amount` | `PaginatedOrderModel` | 1 files | `lib/features/order/screens/order_details_screen.dart` |
| `payment_status` | `PaginatedOrderModel` | 6 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/order_successfull_dialog.dart` |
| `order_status` | `PaginatedOrderModel` | 12 files | `lib/features/dashboard/widgets/running_order_view_widget.dart`, `lib/features/checkout/screens/order_successful_screen.dart` |
| `total_tax_amount` | `PaginatedOrderModel` | 1 files | `lib/features/order/screens/order_details_screen.dart` |
| `payment_method` | `PaginatedOrderModel` | 7 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/order_successfull_dialog.dart` |
| `order_note` | `PaginatedOrderModel` | 1 files | `lib/features/order/widgets/order_info_widget.dart` |
| `order_type` | `PaginatedOrderModel` | 18 files | `lib/features/cart/widgets/delivery_option_button_widget.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `created_at` | `PaginatedOrderModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `PaginatedOrderModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `delivery_charge` | `PaginatedOrderModel` | 5 files | `lib/features/checkout/widgets/top_section.dart`, `lib/features/checkout/widgets/coupon_section.dart` |
| `schedule_at` | `PaginatedOrderModel` | 3 files | `lib/features/order/screens/guest_track_order_screen.dart`, `lib/features/order/widgets/order_banner_view_widget.dart` |
| `otp` | `PaginatedOrderModel` | 13 files | `lib/helper/notification_helper.dart`, `lib/helper/centralize_login_helper.dart` |
| `pending` | `PaginatedOrderModel` | 2 files | `lib/features/dashboard/widgets/running_order_view_widget.dart`, `lib/features/order/screens/guest_track_order_screen.dart` |
| `accepted` | `PaginatedOrderModel` | 3 files | `lib/features/dashboard/widgets/running_order_view_widget.dart`, `lib/features/order/screens/guest_track_order_screen.dart` |
| ... | ... | ... | *70 more required fields* |

## verifyTokenUri (`/api/v1/auth/verify-token` - `POST`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `token` | `AuthResponseModel` | 17 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `is_phone_verified` | `AuthResponseModel` | 7 files | `lib/features/profile/screens/update_profile_screen.dart`, `lib/features/auth/controllers/auth_controller.dart` |
| `is_email_verified` | `AuthResponseModel` | 6 files | `lib/features/profile/screens/update_profile_screen.dart`, `lib/features/auth/controllers/auth_controller.dart` |
| `is_personal_info` | `AuthResponseModel` | 8 files | `lib/features/verification/screens/verification_screen.dart`, `lib/features/verification/controllers/verification_controller.dart` |
| `is_exist_user` | `AuthResponseModel` | 6 files | `lib/features/verification/screens/verification_screen.dart`, `lib/features/verification/controllers/verification_controller.dart` |
| `login_type` | `AuthResponseModel` | 6 files | `lib/features/verification/screens/verification_screen.dart`, `lib/features/auth/screens/new_user_setup_screen.dart` |
| `email` | `AuthResponseModel` | 35 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `id` | `AuthResponseModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `AuthResponseModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `image` | `AuthResponseModel` | 20 files | `lib/helper/notification_helper.dart`, `lib/helper/marker_helper.dart` |
| `phone` | `VerificationDataModel` | 45 files | `lib/helper/custom_validator.dart`, `lib/common/widgets/my_text_field.dart` |
| `email` | `VerificationDataModel` | 35 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `otp` | `VerificationDataModel` | 13 files | `lib/helper/notification_helper.dart`, `lib/helper/centralize_login_helper.dart` |
| `login_type` | `VerificationDataModel` | 6 files | `lib/features/verification/screens/verification_screen.dart`, `lib/features/auth/screens/new_user_setup_screen.dart` |
| `guest_id` | `VerificationDataModel` | 10 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/payment_failed_dialog.dart` |

## verifyPhoneUri (`/api/v1/auth/verify-phone` - `POST`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `token` | `AuthResponseModel` | 17 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `is_phone_verified` | `AuthResponseModel` | 7 files | `lib/features/profile/screens/update_profile_screen.dart`, `lib/features/auth/controllers/auth_controller.dart` |
| `is_email_verified` | `AuthResponseModel` | 6 files | `lib/features/profile/screens/update_profile_screen.dart`, `lib/features/auth/controllers/auth_controller.dart` |
| `is_personal_info` | `AuthResponseModel` | 8 files | `lib/features/verification/screens/verification_screen.dart`, `lib/features/verification/controllers/verification_controller.dart` |
| `is_exist_user` | `AuthResponseModel` | 6 files | `lib/features/verification/screens/verification_screen.dart`, `lib/features/verification/controllers/verification_controller.dart` |
| `login_type` | `AuthResponseModel` | 6 files | `lib/features/verification/screens/verification_screen.dart`, `lib/features/auth/screens/new_user_setup_screen.dart` |
| `email` | `AuthResponseModel` | 35 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `id` | `AuthResponseModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `AuthResponseModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `image` | `AuthResponseModel` | 20 files | `lib/helper/notification_helper.dart`, `lib/helper/marker_helper.dart` |
| `phone` | `VerificationDataModel` | 45 files | `lib/helper/custom_validator.dart`, `lib/common/widgets/my_text_field.dart` |
| `email` | `VerificationDataModel` | 35 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `otp` | `VerificationDataModel` | 13 files | `lib/helper/notification_helper.dart`, `lib/helper/centralize_login_helper.dart` |
| `login_type` | `VerificationDataModel` | 6 files | `lib/features/verification/screens/verification_screen.dart`, `lib/features/auth/screens/new_user_setup_screen.dart` |
| `guest_id` | `VerificationDataModel` | 10 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/payment_failed_dialog.dart` |

## registerUri (`/api/v1/auth/sign-up` - `POST`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `AddressModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `address_type` | `AddressModel` | 16 files | `lib/common/widgets/address_widget.dart`, `lib/common/widgets/web_menu_bar.dart` |
| `contact_person_number` | `AddressModel` | 16 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/order_successful_screen.dart` |
| `address` | `AddressModel` | 44 files | `lib/common/widgets/no_data_screen.dart`, `lib/common/widgets/footer_view.dart` |
| `additional_address` | `AddressModel` | 3 files | `lib/features/parcel/screens/parcel_location_screen.dart`, `lib/features/parcel/widgets/receiver_details_botton_sheet_widget.dart` |
| `latitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `longitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `zone_ids` | `AddressModel` | 30 files | `lib/main.dart`, `lib/main_dev.dart` |
| `_method` | `AddressModel` | 5 files | `lib/api/curl_logger_interceptor.dart`, `lib/features/payment/controllers/dhamen_controller.dart` |
| `contact_person_name` | `AddressModel` | 14 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `road` | `AddressModel` | 9 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `house` | `AddressModel` | 11 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `floor` | `AddressModel` | 15 files | `lib/helper/price_converter.dart`, `lib/helper/date_converter.dart` |
| `area_ids` | `AddressModel` | 6 files | `lib/api/api_client.dart`, `lib/features/store/domain/repositories/store_repository.dart` |
| `contact_person_email` | `AddressModel` | 33 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `f_name` | `SignUpBodyModel` | 23 files | `lib/features/menu/screens/menu_screen.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `l_name` | `SignUpBodyModel` | 23 files | `lib/features/menu/screens/menu_screen.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `phone` | `SignUpBodyModel` | 45 files | `lib/helper/custom_validator.dart`, `lib/common/widgets/my_text_field.dart` |
| `email` | `SignUpBodyModel` | 35 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `password` | `SignUpBodyModel` | 6 files | `lib/features/profile/domain/repositories/profile_repository.dart`, `lib/features/verification/screens/new_pass_screen.dart` |
| `ref_code` | `SignUpBodyModel` | 2 files | `lib/features/refer_and_earn/screens/refer_and_earn_screen.dart`, `lib/features/profile/domain/models/userinfo_model.dart` |
| `cm_firebase_token` | `SignUpBodyModel` | 1 files | `lib/features/auth/domain/models/social_log_in_body.dart` |
| `guest_id` | `SignUpBodyModel` | 10 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/payment_failed_dialog.dart` |
| `name` | `SignUpBodyModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `email` | `SocialLogInBody` | 35 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `token` | `SocialLogInBody` | 17 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `medium` | `SocialLogInBody` | 2 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/checkout/controllers/checkout_controller.dart` |
| `phone` | `SocialLogInBody` | 45 files | `lib/helper/custom_validator.dart`, `lib/common/widgets/my_text_field.dart` |
| `cm_firebase_token` | `SocialLogInBody` | 1 files | `lib/features/auth/domain/models/signup_body_model.dart` |
| `access_token` | `SocialLogInBody` | 1 files | `lib/features/auth/widgets/social_login_widget.dart` |
| `login_type` | `SocialLogInBody` | 6 files | `lib/features/verification/screens/verification_screen.dart`, `lib/features/auth/screens/new_user_setup_screen.dart` |
| `verified` | `SocialLogInBody` | 1 files | `lib/features/auth/widgets/sign_in/existing_user_bottom_sheet.dart` |
| `guest_id` | `SocialLogInBody` | 10 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/payment_failed_dialog.dart` |
| `platform` | `SocialLogInBody` | 1 files | `lib/features/upload_doc/controller/upload_doc_controller.dart` |

## loginUri (`/api/v1/auth/login` - `POST`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `AddressModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `address_type` | `AddressModel` | 16 files | `lib/common/widgets/address_widget.dart`, `lib/common/widgets/web_menu_bar.dart` |
| `contact_person_number` | `AddressModel` | 16 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/order_successful_screen.dart` |
| `address` | `AddressModel` | 44 files | `lib/common/widgets/no_data_screen.dart`, `lib/common/widgets/footer_view.dart` |
| `additional_address` | `AddressModel` | 3 files | `lib/features/parcel/screens/parcel_location_screen.dart`, `lib/features/parcel/widgets/receiver_details_botton_sheet_widget.dart` |
| `latitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `longitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `zone_ids` | `AddressModel` | 30 files | `lib/main.dart`, `lib/main_dev.dart` |
| `_method` | `AddressModel` | 5 files | `lib/api/curl_logger_interceptor.dart`, `lib/features/payment/controllers/dhamen_controller.dart` |
| `contact_person_name` | `AddressModel` | 14 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `road` | `AddressModel` | 9 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `house` | `AddressModel` | 11 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `floor` | `AddressModel` | 15 files | `lib/helper/price_converter.dart`, `lib/helper/date_converter.dart` |
| `area_ids` | `AddressModel` | 6 files | `lib/api/api_client.dart`, `lib/features/store/domain/repositories/store_repository.dart` |
| `contact_person_email` | `AddressModel` | 33 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `f_name` | `SignUpBodyModel` | 23 files | `lib/features/menu/screens/menu_screen.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `l_name` | `SignUpBodyModel` | 23 files | `lib/features/menu/screens/menu_screen.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `phone` | `SignUpBodyModel` | 45 files | `lib/helper/custom_validator.dart`, `lib/common/widgets/my_text_field.dart` |
| `email` | `SignUpBodyModel` | 35 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `password` | `SignUpBodyModel` | 6 files | `lib/features/profile/domain/repositories/profile_repository.dart`, `lib/features/verification/screens/new_pass_screen.dart` |
| `ref_code` | `SignUpBodyModel` | 2 files | `lib/features/refer_and_earn/screens/refer_and_earn_screen.dart`, `lib/features/profile/domain/models/userinfo_model.dart` |
| `cm_firebase_token` | `SignUpBodyModel` | 1 files | `lib/features/auth/domain/models/social_log_in_body.dart` |
| `guest_id` | `SignUpBodyModel` | 10 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/payment_failed_dialog.dart` |
| `name` | `SignUpBodyModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `email` | `SocialLogInBody` | 35 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `token` | `SocialLogInBody` | 17 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `medium` | `SocialLogInBody` | 2 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/checkout/controllers/checkout_controller.dart` |
| `phone` | `SocialLogInBody` | 45 files | `lib/helper/custom_validator.dart`, `lib/common/widgets/my_text_field.dart` |
| `cm_firebase_token` | `SocialLogInBody` | 1 files | `lib/features/auth/domain/models/signup_body_model.dart` |
| `access_token` | `SocialLogInBody` | 1 files | `lib/features/auth/widgets/social_login_widget.dart` |
| `login_type` | `SocialLogInBody` | 6 files | `lib/features/verification/screens/verification_screen.dart`, `lib/features/auth/screens/new_user_setup_screen.dart` |
| `verified` | `SocialLogInBody` | 1 files | `lib/features/auth/widgets/sign_in/existing_user_bottom_sheet.dart` |
| `guest_id` | `SocialLogInBody` | 10 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/payment_failed_dialog.dart` |
| `platform` | `SocialLogInBody` | 1 files | `lib/features/upload_doc/controller/upload_doc_controller.dart` |

## tokenUri (`/api/v1/customer/cm-firebase-token` - `POST`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `AddressModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `address_type` | `AddressModel` | 16 files | `lib/common/widgets/address_widget.dart`, `lib/common/widgets/web_menu_bar.dart` |
| `contact_person_number` | `AddressModel` | 16 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/order_successful_screen.dart` |
| `address` | `AddressModel` | 44 files | `lib/common/widgets/no_data_screen.dart`, `lib/common/widgets/footer_view.dart` |
| `additional_address` | `AddressModel` | 3 files | `lib/features/parcel/screens/parcel_location_screen.dart`, `lib/features/parcel/widgets/receiver_details_botton_sheet_widget.dart` |
| `latitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `longitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `zone_ids` | `AddressModel` | 30 files | `lib/main.dart`, `lib/main_dev.dart` |
| `_method` | `AddressModel` | 5 files | `lib/api/curl_logger_interceptor.dart`, `lib/features/payment/controllers/dhamen_controller.dart` |
| `contact_person_name` | `AddressModel` | 14 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `road` | `AddressModel` | 9 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `house` | `AddressModel` | 11 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `floor` | `AddressModel` | 15 files | `lib/helper/price_converter.dart`, `lib/helper/date_converter.dart` |
| `area_ids` | `AddressModel` | 6 files | `lib/api/api_client.dart`, `lib/features/store/domain/repositories/store_repository.dart` |
| `contact_person_email` | `AddressModel` | 33 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `f_name` | `SignUpBodyModel` | 23 files | `lib/features/menu/screens/menu_screen.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `l_name` | `SignUpBodyModel` | 23 files | `lib/features/menu/screens/menu_screen.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `phone` | `SignUpBodyModel` | 45 files | `lib/helper/custom_validator.dart`, `lib/common/widgets/my_text_field.dart` |
| `email` | `SignUpBodyModel` | 35 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `password` | `SignUpBodyModel` | 6 files | `lib/features/profile/domain/repositories/profile_repository.dart`, `lib/features/verification/screens/new_pass_screen.dart` |
| `ref_code` | `SignUpBodyModel` | 2 files | `lib/features/refer_and_earn/screens/refer_and_earn_screen.dart`, `lib/features/profile/domain/models/userinfo_model.dart` |
| `cm_firebase_token` | `SignUpBodyModel` | 1 files | `lib/features/auth/domain/models/social_log_in_body.dart` |
| `guest_id` | `SignUpBodyModel` | 10 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/payment_failed_dialog.dart` |
| `name` | `SignUpBodyModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `email` | `SocialLogInBody` | 35 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `token` | `SocialLogInBody` | 17 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `medium` | `SocialLogInBody` | 2 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/checkout/controllers/checkout_controller.dart` |
| `phone` | `SocialLogInBody` | 45 files | `lib/helper/custom_validator.dart`, `lib/common/widgets/my_text_field.dart` |
| `cm_firebase_token` | `SocialLogInBody` | 1 files | `lib/features/auth/domain/models/signup_body_model.dart` |
| `access_token` | `SocialLogInBody` | 1 files | `lib/features/auth/widgets/social_login_widget.dart` |
| `login_type` | `SocialLogInBody` | 6 files | `lib/features/verification/screens/verification_screen.dart`, `lib/features/auth/screens/new_user_setup_screen.dart` |
| `verified` | `SocialLogInBody` | 1 files | `lib/features/auth/widgets/sign_in/existing_user_bottom_sheet.dart` |
| `guest_id` | `SocialLogInBody` | 10 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/payment_failed_dialog.dart` |
| `platform` | `SocialLogInBody` | 1 files | `lib/features/upload_doc/controller/upload_doc_controller.dart` |

## placeOrderUri (`/api/v1/customer/order/place` - `POST (Multipart)`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `OfflineMethodModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `method_name` | `OfflineMethodModel` | 3 files | `lib/features/checkout/widgets/payment_section.dart`, `lib/features/payment/widgets/offline_payment_button.dart` |
| `status` | `OfflineMethodModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `OfflineMethodModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `OfflineMethodModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `input_name` | `OfflineMethodModel` | 3 files | `lib/features/payment/screens/offline_payment_screen.dart`, `lib/features/order/widgets/order_info_widget.dart` |
| `input_data` | `OfflineMethodModel` | 3 files | `lib/features/payment/screens/offline_payment_screen.dart`, `lib/features/order/widgets/order_info_widget.dart` |
| `customer_input` | `OfflineMethodModel` | 1 files | `lib/features/payment/screens/offline_payment_screen.dart` |
| `customer_placeholder` | `OfflineMethodModel` | 1 files | `lib/features/payment/screens/offline_payment_screen.dart` |
| `is_required` | `OfflineMethodModel` | 1 files | `lib/features/payment/screens/offline_payment_screen.dart` |
| `order_type` | `PlaceOrderBodyModel` | 19 files | `lib/features/cart/widgets/delivery_option_button_widget.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `payment_method` | `PlaceOrderBodyModel` | 8 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/order_successfull_dialog.dart` |
| `order_note` | `PlaceOrderBodyModel` | 2 files | `lib/features/order/widgets/order_info_widget.dart`, `lib/features/order/domain/models/order_model.dart` |
| `coupon_code` | `PlaceOrderBodyModel` | 1 files | `lib/features/order/domain/models/order_model.dart` |
| `store_id` | `PlaceOrderBodyModel` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `schedule_at` | `PlaceOrderBodyModel` | 4 files | `lib/features/order/screens/guest_track_order_screen.dart`, `lib/features/order/widgets/order_banner_view_widget.dart` |
| `address` | `PlaceOrderBodyModel` | 45 files | `lib/common/widgets/no_data_screen.dart`, `lib/common/widgets/footer_view.dart` |
| `receiver_details` | `PlaceOrderBodyModel` | 6 files | `lib/features/order/screens/order_tracking_screen.dart`, `lib/features/order/widgets/traking_map_widget.dart` |
| `latitude` | `PlaceOrderBodyModel` | 48 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `longitude` | `PlaceOrderBodyModel` | 48 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `contact_person_name` | `PlaceOrderBodyModel` | 15 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `contact_person_number` | `PlaceOrderBodyModel` | 17 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/order_successful_screen.dart` |
| `address_type` | `PlaceOrderBodyModel` | 17 files | `lib/common/widgets/address_widget.dart`, `lib/common/widgets/web_menu_bar.dart` |
| `charge_payer` | `PlaceOrderBodyModel` | 2 files | `lib/features/order/widgets/order_info_widget.dart`, `lib/features/order/domain/models/order_model.dart` |
| `road` | `PlaceOrderBodyModel` | 10 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `apartment` | `PlaceOrderBodyModel` | 12 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `floor` | `PlaceOrderBodyModel` | 16 files | `lib/helper/price_converter.dart`, `lib/helper/date_converter.dart` |
| `dm_tips` | `PlaceOrderBodyModel` | 3 files | `lib/features/order/screens/order_details_screen.dart`, `lib/features/order/widgets/order_calcuation_widget.dart` |
| `unavailable_item_note` | `PlaceOrderBodyModel` | 2 files | `lib/features/order/widgets/order_info_widget.dart`, `lib/features/order/domain/models/order_model.dart` |
| `delivery_instruction` | `PlaceOrderBodyModel` | 2 files | `lib/features/order/widgets/order_info_widget.dart`, `lib/features/order/domain/models/order_model.dart` |
| `cutlery` | `PlaceOrderBodyModel` | 4 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/order/widgets/order_info_widget.dart` |
| `guest_id` | `PlaceOrderBodyModel` | 11 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/payment_failed_dialog.dart` |
| `extra_packaging_amount` | `PlaceOrderBodyModel` | 7 files | `lib/features/cart/widgets/extra_packaging_widget.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `password` | `PlaceOrderBodyModel` | 7 files | `lib/features/profile/domain/repositories/profile_repository.dart`, `lib/features/verification/screens/new_pass_screen.dart` |
| `item_id` | `PlaceOrderBodyModel` | 5 files | `lib/features/cart/controllers/cart_controller.dart`, `lib/features/cart/domain/models/online_cart_model.dart` |
| `item_campaign_id` | `PlaceOrderBodyModel` | 3 files | `lib/features/order/screens/order_details_screen.dart`, `lib/features/order/widgets/order_info_widget.dart` |
| `price` | `PlaceOrderBodyModel` | 32 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `variant` | `PlaceOrderBodyModel` | 1 files | `lib/features/order/domain/models/order_details_model.dart` |
| `quantity` | `PlaceOrderBodyModel` | 17 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/cart_count_view.dart` |
| `add_on_ids` | `PlaceOrderBodyModel` | 5 files | `lib/features/cart/widgets/cart_item_widget.dart`, `lib/features/cart/domain/services/cart_service.dart` |
| `add_on_qtys` | `PlaceOrderBodyModel` | 2 files | `lib/features/cart/domain/services/cart_service.dart`, `lib/features/cart/domain/models/online_cart_model.dart` |
| `model` | `PlaceOrderBodyModel` | 1 files | `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart` |
| `item_type` | `PlaceOrderBodyModel` | 1 files | `lib/features/cart/domain/models/online_cart_model.dart` |
| `name` | `PlaceOrderBodyModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `values` | `PlaceOrderBodyModel` | 4 files | `lib/flavour.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `label` | `PlaceOrderBodyModel` | 6 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/features/favourite/widgets/fav_store_card_widget.dart` |

## placePrescriptionOrderUri (`/api/v1/customer/order/prescription/place` - `POST (Multipart)`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `OfflineMethodModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `method_name` | `OfflineMethodModel` | 3 files | `lib/features/checkout/widgets/payment_section.dart`, `lib/features/payment/widgets/offline_payment_button.dart` |
| `status` | `OfflineMethodModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `OfflineMethodModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `OfflineMethodModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `input_name` | `OfflineMethodModel` | 3 files | `lib/features/payment/screens/offline_payment_screen.dart`, `lib/features/order/widgets/order_info_widget.dart` |
| `input_data` | `OfflineMethodModel` | 3 files | `lib/features/payment/screens/offline_payment_screen.dart`, `lib/features/order/widgets/order_info_widget.dart` |
| `customer_input` | `OfflineMethodModel` | 1 files | `lib/features/payment/screens/offline_payment_screen.dart` |
| `customer_placeholder` | `OfflineMethodModel` | 1 files | `lib/features/payment/screens/offline_payment_screen.dart` |
| `is_required` | `OfflineMethodModel` | 1 files | `lib/features/payment/screens/offline_payment_screen.dart` |
| `order_type` | `PlaceOrderBodyModel` | 19 files | `lib/features/cart/widgets/delivery_option_button_widget.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `payment_method` | `PlaceOrderBodyModel` | 8 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/order_successfull_dialog.dart` |
| `order_note` | `PlaceOrderBodyModel` | 2 files | `lib/features/order/widgets/order_info_widget.dart`, `lib/features/order/domain/models/order_model.dart` |
| `coupon_code` | `PlaceOrderBodyModel` | 1 files | `lib/features/order/domain/models/order_model.dart` |
| `store_id` | `PlaceOrderBodyModel` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `schedule_at` | `PlaceOrderBodyModel` | 4 files | `lib/features/order/screens/guest_track_order_screen.dart`, `lib/features/order/widgets/order_banner_view_widget.dart` |
| `address` | `PlaceOrderBodyModel` | 45 files | `lib/common/widgets/no_data_screen.dart`, `lib/common/widgets/footer_view.dart` |
| `receiver_details` | `PlaceOrderBodyModel` | 6 files | `lib/features/order/screens/order_tracking_screen.dart`, `lib/features/order/widgets/traking_map_widget.dart` |
| `latitude` | `PlaceOrderBodyModel` | 48 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `longitude` | `PlaceOrderBodyModel` | 48 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `contact_person_name` | `PlaceOrderBodyModel` | 15 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `contact_person_number` | `PlaceOrderBodyModel` | 17 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/order_successful_screen.dart` |
| `address_type` | `PlaceOrderBodyModel` | 17 files | `lib/common/widgets/address_widget.dart`, `lib/common/widgets/web_menu_bar.dart` |
| `charge_payer` | `PlaceOrderBodyModel` | 2 files | `lib/features/order/widgets/order_info_widget.dart`, `lib/features/order/domain/models/order_model.dart` |
| `road` | `PlaceOrderBodyModel` | 10 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `apartment` | `PlaceOrderBodyModel` | 12 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `floor` | `PlaceOrderBodyModel` | 16 files | `lib/helper/price_converter.dart`, `lib/helper/date_converter.dart` |
| `dm_tips` | `PlaceOrderBodyModel` | 3 files | `lib/features/order/screens/order_details_screen.dart`, `lib/features/order/widgets/order_calcuation_widget.dart` |
| `unavailable_item_note` | `PlaceOrderBodyModel` | 2 files | `lib/features/order/widgets/order_info_widget.dart`, `lib/features/order/domain/models/order_model.dart` |
| `delivery_instruction` | `PlaceOrderBodyModel` | 2 files | `lib/features/order/widgets/order_info_widget.dart`, `lib/features/order/domain/models/order_model.dart` |
| `cutlery` | `PlaceOrderBodyModel` | 4 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/order/widgets/order_info_widget.dart` |
| `guest_id` | `PlaceOrderBodyModel` | 11 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/payment_failed_dialog.dart` |
| `extra_packaging_amount` | `PlaceOrderBodyModel` | 7 files | `lib/features/cart/widgets/extra_packaging_widget.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `password` | `PlaceOrderBodyModel` | 7 files | `lib/features/profile/domain/repositories/profile_repository.dart`, `lib/features/verification/screens/new_pass_screen.dart` |
| `item_id` | `PlaceOrderBodyModel` | 5 files | `lib/features/cart/controllers/cart_controller.dart`, `lib/features/cart/domain/models/online_cart_model.dart` |
| `item_campaign_id` | `PlaceOrderBodyModel` | 3 files | `lib/features/order/screens/order_details_screen.dart`, `lib/features/order/widgets/order_info_widget.dart` |
| `price` | `PlaceOrderBodyModel` | 32 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `variant` | `PlaceOrderBodyModel` | 1 files | `lib/features/order/domain/models/order_details_model.dart` |
| `quantity` | `PlaceOrderBodyModel` | 17 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/cart_count_view.dart` |
| `add_on_ids` | `PlaceOrderBodyModel` | 5 files | `lib/features/cart/widgets/cart_item_widget.dart`, `lib/features/cart/domain/services/cart_service.dart` |
| `add_on_qtys` | `PlaceOrderBodyModel` | 2 files | `lib/features/cart/domain/services/cart_service.dart`, `lib/features/cart/domain/models/online_cart_model.dart` |
| `model` | `PlaceOrderBodyModel` | 1 files | `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart` |
| `item_type` | `PlaceOrderBodyModel` | 1 files | `lib/features/cart/domain/models/online_cart_model.dart` |
| `name` | `PlaceOrderBodyModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `values` | `PlaceOrderBodyModel` | 4 files | `lib/flavour.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `label` | `PlaceOrderBodyModel` | 6 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/features/favourite/widgets/fav_store_card_widget.dart` |

## addressListUri (`/api/v1/customer/address/list` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `AddressModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `address_type` | `AddressModel` | 16 files | `lib/common/widgets/address_widget.dart`, `lib/common/widgets/web_menu_bar.dart` |
| `contact_person_number` | `AddressModel` | 16 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/order_successful_screen.dart` |
| `address` | `AddressModel` | 44 files | `lib/common/widgets/no_data_screen.dart`, `lib/common/widgets/footer_view.dart` |
| `additional_address` | `AddressModel` | 3 files | `lib/features/parcel/screens/parcel_location_screen.dart`, `lib/features/parcel/widgets/receiver_details_botton_sheet_widget.dart` |
| `latitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `longitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `zone_ids` | `AddressModel` | 30 files | `lib/main.dart`, `lib/main_dev.dart` |
| `_method` | `AddressModel` | 5 files | `lib/api/curl_logger_interceptor.dart`, `lib/features/payment/controllers/dhamen_controller.dart` |
| `contact_person_name` | `AddressModel` | 14 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `road` | `AddressModel` | 9 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `house` | `AddressModel` | 11 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `floor` | `AddressModel` | 15 files | `lib/helper/price_converter.dart`, `lib/helper/date_converter.dart` |
| `area_ids` | `AddressModel` | 6 files | `lib/api/api_client.dart`, `lib/features/store/domain/repositories/store_repository.dart` |
| `contact_person_email` | `AddressModel` | 33 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |

## zoneUri (`/api/v1/config/get-zone-id` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `result` | `Location` | 1 files | `lib/features/parcel/controllers/parcel_controller.dart` |
| `status` | `Location` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `formatted_address` | `Location` | 1 files | `lib/features/location/domain/repositories/location_repository.dart` |
| `geometry` | `Location` | 1 files | `lib/features/parcel/controllers/parcel_controller.dart` |
| `icon` | `Location` | 31 files | `lib/common/widgets/cancellation_dialog.dart`, `lib/common/widgets/menu_drawer.dart` |
| `name` | `Location` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `place_id` | `Location` | 3 files | `lib/features/location/screens/web_landing_page.dart`, `lib/features/location/widgets/location_search_dialog_widget.dart` |
| `reference` | `Location` | 3 files | `lib/common/widgets/history_item_widget.dart`, `lib/common/models/transaction_model.dart` |
| `types` | `Location` | 1 files | `lib/features/location/domain/models/prediction_model.dart` |
| `url` | `Location` | 7 files | `lib/common/widgets/footer_view.dart`, `lib/features/upload_doc/upload_doc_screen.dart` |
| `location` | `Location` | 11 files | `lib/common/widgets/menu_drawer.dart`, `lib/features/wallet/domain/repositories/wallet_repository.dart` |
| `lat` | `Location` | 14 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/location/screens/pick_map_screen.dart` |
| `lng` | `Location` | 14 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/location/screens/pick_map_screen.dart` |
| `northeast` | `Location` | 3 files | `lib/features/location/screens/map_screen.dart`, `lib/features/order/screens/order_tracking_screen.dart` |
| `southwest` | `Location` | 3 files | `lib/features/location/screens/map_screen.dart`, `lib/features/order/screens/order_tracking_screen.dart` |
| `height` | `Location` | 65 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/no_data_screen.dart` |
| `width` | `Location` | 112 files | `lib/util/dimensions.dart`, `lib/helper/responsive_helper.dart` |
| `id` | `ZoneData` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `status` | `ZoneData` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `cash_on_delivery` | `ZoneData` | 8 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `digital_payment` | `ZoneData` | 8 files | `lib/features/wallet/widgets/wallet_card_widget.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `offline_payment` | `ZoneData` | 7 files | `lib/features/checkout/screens/checkout_screen.dart`, `lib/features/checkout/widgets/offline_success_dialog.dart` |
| `increased_delivery_fee` | `ZoneData` | 4 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `increased_delivery_fee_status` | `ZoneData` | 5 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `increase_delivery_charge_message` | `ZoneData` | 1 files | `lib/features/home/widgets/bad_weather_widget.dart` |
| `module_name` | `ZoneData` | 12 files | `lib/common/widgets/custom_navigation_drawer.dart`, `lib/common/widgets/card_design/store_card_with_distance.dart` |
| `module_type` | `ZoneData` | 57 files | `lib/helper/taxi_helper.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `thumbnail` | `ZoneData` | 4 files | `lib/features/item/domain/models/basic_medicine_model.dart`, `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart` |
| `stores_count` | `ZoneData` | 5 files | `lib/features/home/widgets/banner_view.dart`, `lib/common/models/module_model.dart` |
| `created_at` | `ZoneData` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `ZoneData` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `icon` | `ZoneData` | 31 files | `lib/common/widgets/cancellation_dialog.dart`, `lib/common/widgets/menu_drawer.dart` |
| `theme_id` | `ZoneData` | 5 files | `lib/features/home/widgets/banner_view.dart`, `lib/common/models/module_model.dart` |
| `description` | `ZoneData` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `all_zone_service` | `ZoneData` | 3 files | `lib/features/item/domain/models/basic_medicine_model.dart`, `lib/features/flash_sale/domain/models/product_flash_sale.dart` |
| `pivot` | `ZoneData` | 10 files | `lib/helper/free_delivery_helper.dart`, `lib/features/store/controllers/store_controller.dart` |
| `zone_id` | `ZoneData` | 35 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `module_id` | `ZoneData` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `per_km_shipping_charge` | `ZoneData` | 8 files | `lib/helper/free_delivery_helper.dart`, `lib/features/store/screens/store_screen.dart` |
| `minimum_shipping_charge` | `ZoneData` | 8 files | `lib/helper/free_delivery_helper.dart`, `lib/features/store/screens/store_screen.dart` |
| `maximum_cod_order_amount` | `ZoneData` | 7 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `id` | `ZoneResponseModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `status` | `ZoneResponseModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `cash_on_delivery` | `ZoneResponseModel` | 8 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `digital_payment` | `ZoneResponseModel` | 8 files | `lib/features/wallet/widgets/wallet_card_widget.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `offline_payment` | `ZoneResponseModel` | 7 files | `lib/features/checkout/screens/checkout_screen.dart`, `lib/features/checkout/widgets/offline_success_dialog.dart` |
| `increased_delivery_fee` | `ZoneResponseModel` | 4 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `increased_delivery_fee_status` | `ZoneResponseModel` | 5 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `increase_delivery_charge_message` | `ZoneResponseModel` | 1 files | `lib/features/home/widgets/bad_weather_widget.dart` |
| `module_name` | `ZoneResponseModel` | 12 files | `lib/common/widgets/custom_navigation_drawer.dart`, `lib/common/widgets/card_design/store_card_with_distance.dart` |
| ... | ... | ... | *15 more required fields* |

## checkZoneUri (`/api/v1/zone/check` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `PackageModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `package_name` | `PackageModel` | 1 files | `lib/features/business/widgets/package_card_widget.dart` |
| `price` | `PackageModel` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `validity` | `PackageModel` | 3 files | `lib/features/business/widgets/package_card_widget.dart`, `lib/features/home/widgets/refer_bottom_sheet_widget.dart` |
| `max_order` | `PackageModel` | 2 files | `lib/features/business/widgets/package_card_widget.dart`, `lib/features/store/domain/models/store_model.dart` |
| `max_product` | `PackageModel` | 2 files | `lib/features/business/widgets/package_card_widget.dart`, `lib/features/store/domain/models/store_model.dart` |
| `pos` | `PackageModel` | 2 files | `lib/features/business/widgets/package_card_widget.dart`, `lib/features/store/domain/models/store_model.dart` |
| `mobile_app` | `PackageModel` | 2 files | `lib/features/business/widgets/package_card_widget.dart`, `lib/features/store/domain/models/store_model.dart` |
| `chat` | `PackageModel` | 7 files | `lib/common/widgets/menu_drawer.dart`, `lib/features/business/widgets/package_card_widget.dart` |
| `review` | `PackageModel` | 4 files | `lib/features/review/widgets/review_dialog_widget.dart`, `lib/features/review/widgets/review_widget.dart` |
| `self_delivery` | `PackageModel` | 2 files | `lib/features/business/widgets/package_card_widget.dart`, `lib/features/store/domain/models/store_model.dart` |
| `status` | `PackageModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `PackageModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `PackageModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `colour` | `PackageModel` | 131 files | `lib/common/widgets/custom_app_bar.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `tax` | `StoreBodyModel` | 7 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `lat` | `StoreBodyModel` | 14 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/location/screens/pick_map_screen.dart` |
| `lng` | `StoreBodyModel` | 14 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/location/screens/pick_map_screen.dart` |
| `f_name` | `StoreBodyModel` | 23 files | `lib/features/menu/screens/menu_screen.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `l_name` | `StoreBodyModel` | 23 files | `lib/features/menu/screens/menu_screen.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `phone` | `StoreBodyModel` | 45 files | `lib/helper/custom_validator.dart`, `lib/common/widgets/my_text_field.dart` |
| `email` | `StoreBodyModel` | 35 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `password` | `StoreBodyModel` | 6 files | `lib/features/profile/domain/repositories/profile_repository.dart`, `lib/features/verification/screens/new_pass_screen.dart` |
| `zone_id` | `StoreBodyModel` | 35 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `module_id` | `StoreBodyModel` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `business_plan` | `StoreBodyModel` | 1 files | `lib/features/business/domain/models/business_plan_body.dart` |
| `package_id` | `StoreBodyModel` | 4 files | `lib/features/business/screens/subscription_payment_screen.dart`, `lib/features/store/domain/models/store_model.dart` |
| `type` | `StoreBodyModel` | 43 files | `lib/api/api_client.dart`, `lib/helper/notification_helper.dart` |

## removeAddressUri (`/api/v1/customer/address/delete?address_id=` - `POST`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `AddressModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `address_type` | `AddressModel` | 16 files | `lib/common/widgets/address_widget.dart`, `lib/common/widgets/web_menu_bar.dart` |
| `contact_person_number` | `AddressModel` | 16 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/order_successful_screen.dart` |
| `address` | `AddressModel` | 44 files | `lib/common/widgets/no_data_screen.dart`, `lib/common/widgets/footer_view.dart` |
| `additional_address` | `AddressModel` | 3 files | `lib/features/parcel/screens/parcel_location_screen.dart`, `lib/features/parcel/widgets/receiver_details_botton_sheet_widget.dart` |
| `latitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `longitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `zone_ids` | `AddressModel` | 30 files | `lib/main.dart`, `lib/main_dev.dart` |
| `_method` | `AddressModel` | 5 files | `lib/api/curl_logger_interceptor.dart`, `lib/features/payment/controllers/dhamen_controller.dart` |
| `contact_person_name` | `AddressModel` | 14 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `road` | `AddressModel` | 9 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `house` | `AddressModel` | 11 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `floor` | `AddressModel` | 15 files | `lib/helper/price_converter.dart`, `lib/helper/date_converter.dart` |
| `area_ids` | `AddressModel` | 6 files | `lib/api/api_client.dart`, `lib/features/store/domain/repositories/store_repository.dart` |
| `contact_person_email` | `AddressModel` | 33 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |

## addAddressUri (`/api/v1/customer/address/add` - `POST`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `AddressModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `address_type` | `AddressModel` | 16 files | `lib/common/widgets/address_widget.dart`, `lib/common/widgets/web_menu_bar.dart` |
| `contact_person_number` | `AddressModel` | 16 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/order_successful_screen.dart` |
| `address` | `AddressModel` | 44 files | `lib/common/widgets/no_data_screen.dart`, `lib/common/widgets/footer_view.dart` |
| `additional_address` | `AddressModel` | 3 files | `lib/features/parcel/screens/parcel_location_screen.dart`, `lib/features/parcel/widgets/receiver_details_botton_sheet_widget.dart` |
| `latitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `longitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `zone_ids` | `AddressModel` | 30 files | `lib/main.dart`, `lib/main_dev.dart` |
| `_method` | `AddressModel` | 5 files | `lib/api/curl_logger_interceptor.dart`, `lib/features/payment/controllers/dhamen_controller.dart` |
| `contact_person_name` | `AddressModel` | 14 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `road` | `AddressModel` | 9 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `house` | `AddressModel` | 11 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `floor` | `AddressModel` | 15 files | `lib/helper/price_converter.dart`, `lib/helper/date_converter.dart` |
| `area_ids` | `AddressModel` | 6 files | `lib/api/api_client.dart`, `lib/features/store/domain/repositories/store_repository.dart` |
| `contact_person_email` | `AddressModel` | 33 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |

## updateAddressUri (`/api/v1/customer/address/update/` - `PUT`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `AddressModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `address_type` | `AddressModel` | 16 files | `lib/common/widgets/address_widget.dart`, `lib/common/widgets/web_menu_bar.dart` |
| `contact_person_number` | `AddressModel` | 16 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/order_successful_screen.dart` |
| `address` | `AddressModel` | 44 files | `lib/common/widgets/no_data_screen.dart`, `lib/common/widgets/footer_view.dart` |
| `additional_address` | `AddressModel` | 3 files | `lib/features/parcel/screens/parcel_location_screen.dart`, `lib/features/parcel/widgets/receiver_details_botton_sheet_widget.dart` |
| `latitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `longitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `zone_ids` | `AddressModel` | 30 files | `lib/main.dart`, `lib/main_dev.dart` |
| `_method` | `AddressModel` | 5 files | `lib/api/curl_logger_interceptor.dart`, `lib/features/payment/controllers/dhamen_controller.dart` |
| `contact_person_name` | `AddressModel` | 14 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `road` | `AddressModel` | 9 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `house` | `AddressModel` | 11 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `floor` | `AddressModel` | 15 files | `lib/helper/price_converter.dart`, `lib/helper/date_converter.dart` |
| `area_ids` | `AddressModel` | 6 files | `lib/api/api_client.dart`, `lib/features/store/domain/repositories/store_repository.dart` |
| `contact_person_email` | `AddressModel` | 33 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |

## customerInfoUri (`/api/v1/customer/info` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `verification_on` | `UpdateProfileResponseModel` | 3 files | `lib/features/profile/controllers/profile_controller.dart`, `lib/features/profile/domain/models/update_user_model.dart` |
| `verification_medium` | `UpdateProfileResponseModel` | 2 files | `lib/features/profile/controllers/profile_controller.dart`, `lib/features/profile/domain/models/update_user_model.dart` |
| `message` | `UpdateProfileResponseModel` | 48 files | `lib/api/curl_logger_interceptor.dart`, `lib/api/api_client.dart` |
| `name` | `UpdateUserModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `email` | `UpdateUserModel` | 35 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `phone` | `UpdateUserModel` | 45 files | `lib/helper/custom_validator.dart`, `lib/common/widgets/my_text_field.dart` |
| `otp` | `UpdateUserModel` | 13 files | `lib/helper/notification_helper.dart`, `lib/helper/centralize_login_helper.dart` |
| `session_info` | `UpdateUserModel` | 1 files | `lib/features/auth/controllers/auth_controller.dart` |
| `verification_on` | `UpdateUserModel` | 3 files | `lib/features/profile/controllers/profile_controller.dart`, `lib/features/profile/domain/models/update_profile_response_model.dart` |
| `verification_medium` | `UpdateUserModel` | 2 files | `lib/features/profile/controllers/profile_controller.dart`, `lib/features/profile/domain/models/update_profile_response_model.dart` |
| `id` | `UserInfoModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `f_name` | `UserInfoModel` | 23 files | `lib/features/menu/screens/menu_screen.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `l_name` | `UserInfoModel` | 23 files | `lib/features/menu/screens/menu_screen.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `email` | `UserInfoModel` | 35 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `image_full_url` | `UserInfoModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `phone` | `UserInfoModel` | 45 files | `lib/helper/custom_validator.dart`, `lib/common/widgets/my_text_field.dart` |
| `created_at` | `UserInfoModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `password` | `UserInfoModel` | 6 files | `lib/features/profile/domain/repositories/profile_repository.dart`, `lib/features/verification/screens/new_pass_screen.dart` |
| `order_count` | `UserInfoModel` | 3 files | `lib/features/profile/screens/profile_screen.dart`, `lib/features/profile/widgets/web_profile_widget.dart` |
| `wallet_balance` | `UserInfoModel` | 11 files | `lib/features/wallet/widgets/wallet_card_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `loyalty_point` | `UserInfoModel` | 6 files | `lib/features/menu/screens/menu_screen.dart`, `lib/features/profile/screens/profile_screen.dart` |
| `ref_code` | `UserInfoModel` | 2 files | `lib/features/refer_and_earn/screens/refer_and_earn_screen.dart`, `lib/features/auth/domain/models/signup_body_model.dart` |
| `userinfo` | `UserInfoModel` | 7 files | `lib/features/profile/controllers/profile_controller.dart`, `lib/features/chat/screens/chat_screen.dart` |
| `is_valid_for_discount` | `UserInfoModel` | 4 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `discount_amount` | `UserInfoModel` | 3 files | `lib/features/checkout/screens/checkout_screen.dart`, `lib/features/flash_sale/domain/models/product_flash_sale.dart` |
| `discount_amount_type` | `UserInfoModel` | 1 files | `lib/features/checkout/screens/checkout_screen.dart` |
| `validity` | `UserInfoModel` | 3 files | `lib/features/business/widgets/package_card_widget.dart`, `lib/features/home/widgets/refer_bottom_sheet_widget.dart` |
| `is_phone_verified` | `UserInfoModel` | 7 files | `lib/features/profile/screens/update_profile_screen.dart`, `lib/features/auth/controllers/auth_controller.dart` |
| `is_email_verified` | `UserInfoModel` | 6 files | `lib/features/profile/screens/update_profile_screen.dart`, `lib/features/auth/controllers/auth_controller.dart` |

## couponUri (`/api/v1/coupon/list` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `CouponModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `title` | `CouponModel` | 72 files | `lib/helper/notification_helper.dart`, `lib/common/widgets/custom_app_bar.dart` |
| `code` | `CouponModel` | 17 files | `lib/common/widgets/code_picker_widget.dart`, `lib/features/verification/screens/forget_pass_screen.dart` |
| `start_date` | `CouponModel` | 7 files | `lib/features/coupon/widgets/coupon_card_widget.dart`, `lib/features/store/domain/models/store_model.dart` |
| `expire_date` | `CouponModel` | 1 files | `lib/features/coupon/widgets/coupon_card_widget.dart` |
| `min_purchase` | `CouponModel` | 10 files | `lib/features/store/screens/store_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `max_discount` | `CouponModel` | 5 files | `lib/features/checkout/screens/checkout_screen.dart`, `lib/features/coupon/controllers/coupon_controller.dart` |
| `discount` | `CouponModel` | 44 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `discount_type` | `CouponModel` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `coupon_type` | `CouponModel` | 6 files | `lib/features/checkout/widgets/coupon_bottom_sheet.dart`, `lib/features/checkout/widgets/bottom_section.dart` |
| `limit` | `CouponModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `data` | `CouponModel` | 34 files | `lib/main.dart`, `lib/main_dev.dart` |
| `store_id` | `CouponModel` | 39 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `created_at` | `CouponModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `CouponModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `name` | `CouponModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `logo` | `CouponModel` | 11 files | `lib/common/widgets/footer_view.dart`, `lib/common/widgets/web_menu_bar.dart` |
| `logo_full_url` | `CouponModel` | 25 files | `lib/common/widgets/web_item_widget.dart`, `lib/common/widgets/item_widget.dart` |

## couponApplyUri (`/api/v1/coupon/apply?code=` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `CouponModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `title` | `CouponModel` | 72 files | `lib/helper/notification_helper.dart`, `lib/common/widgets/custom_app_bar.dart` |
| `code` | `CouponModel` | 17 files | `lib/common/widgets/code_picker_widget.dart`, `lib/features/verification/screens/forget_pass_screen.dart` |
| `start_date` | `CouponModel` | 7 files | `lib/features/coupon/widgets/coupon_card_widget.dart`, `lib/features/store/domain/models/store_model.dart` |
| `expire_date` | `CouponModel` | 1 files | `lib/features/coupon/widgets/coupon_card_widget.dart` |
| `min_purchase` | `CouponModel` | 10 files | `lib/features/store/screens/store_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `max_discount` | `CouponModel` | 5 files | `lib/features/checkout/screens/checkout_screen.dart`, `lib/features/coupon/controllers/coupon_controller.dart` |
| `discount` | `CouponModel` | 44 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `discount_type` | `CouponModel` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `coupon_type` | `CouponModel` | 6 files | `lib/features/checkout/widgets/coupon_bottom_sheet.dart`, `lib/features/checkout/widgets/bottom_section.dart` |
| `limit` | `CouponModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `data` | `CouponModel` | 34 files | `lib/main.dart`, `lib/main_dev.dart` |
| `store_id` | `CouponModel` | 39 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `created_at` | `CouponModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `CouponModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `name` | `CouponModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `logo` | `CouponModel` | 11 files | `lib/common/widgets/footer_view.dart`, `lib/common/widgets/web_menu_bar.dart` |
| `logo_full_url` | `CouponModel` | 25 files | `lib/common/widgets/web_item_widget.dart`, `lib/common/widgets/item_widget.dart` |

## runningOrderListUri (`/api/v1/customer/order/running-orders` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `total_size` | `CancellationData` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `CancellationData` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `offset` | `CancellationData` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `id` | `CancellationData` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `reason` | `CancellationData` | 5 files | `lib/features/chat/screens/chat_screen.dart`, `lib/features/order/widgets/cancellation_dialogue_widget.dart` |
| `user_type` | `CancellationData` | 2 files | `lib/features/chat/widgets/message_bubble_widget.dart`, `lib/features/controller_screen/models/controller_model.dart` |
| `status` | `CancellationData` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `CancellationData` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `CancellationData` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `total_size` | `OrderCancellationBody` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `OrderCancellationBody` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `offset` | `OrderCancellationBody` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `id` | `OrderCancellationBody` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `reason` | `OrderCancellationBody` | 5 files | `lib/features/chat/screens/chat_screen.dart`, `lib/features/order/widgets/cancellation_dialogue_widget.dart` |
| `user_type` | `OrderCancellationBody` | 2 files | `lib/features/chat/widgets/message_bubble_widget.dart`, `lib/features/controller_screen/models/controller_model.dart` |
| `status` | `OrderCancellationBody` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `OrderCancellationBody` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `OrderCancellationBody` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `id` | `OrderDetailsModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `item_id` | `OrderDetailsModel` | 4 files | `lib/features/cart/controllers/cart_controller.dart`, `lib/features/cart/domain/models/online_cart_model.dart` |
| `order_id` | `OrderDetailsModel` | 22 files | `lib/helper/notification_helper.dart`, `lib/helper/splash_route_helper.dart` |
| `price` | `OrderDetailsModel` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `item_details` | `OrderDetailsModel` | 4 files | `lib/features/review/widgets/item_review_widget.dart`, `lib/features/order/screens/order_details_screen.dart` |
| `discount_type` | `OrderDetailsModel` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `quantity` | `OrderDetailsModel` | 16 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/cart_count_view.dart` |
| `created_at` | `OrderDetailsModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `OrderDetailsModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `item_campaign_id` | `OrderDetailsModel` | 2 files | `lib/features/order/screens/order_details_screen.dart`, `lib/features/order/widgets/order_info_widget.dart` |
| `image_full_url` | `OrderDetailsModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `is_guest` | `OrderDetailsModel` | 3 files | `lib/features/order/screens/order_details_screen.dart`, `lib/features/cart/domain/models/online_cart_model.dart` |
| `name` | `OrderDetailsModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `total_size` | `PaginatedOrderModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `PaginatedOrderModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `id` | `PaginatedOrderModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `user_id` | `PaginatedOrderModel` | 8 files | `lib/features/payment/screens/payment_webview_screen.dart`, `lib/features/payment/screens/payment_screen.dart` |
| `order_amount` | `PaginatedOrderModel` | 9 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/payment_failed_dialog.dart` |
| `coupon_discount_amount` | `PaginatedOrderModel` | 1 files | `lib/features/order/screens/order_details_screen.dart` |
| `payment_status` | `PaginatedOrderModel` | 6 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/order_successfull_dialog.dart` |
| `order_status` | `PaginatedOrderModel` | 12 files | `lib/features/dashboard/widgets/running_order_view_widget.dart`, `lib/features/checkout/screens/order_successful_screen.dart` |
| `total_tax_amount` | `PaginatedOrderModel` | 1 files | `lib/features/order/screens/order_details_screen.dart` |
| `payment_method` | `PaginatedOrderModel` | 7 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/order_successfull_dialog.dart` |
| `order_note` | `PaginatedOrderModel` | 1 files | `lib/features/order/widgets/order_info_widget.dart` |
| `order_type` | `PaginatedOrderModel` | 18 files | `lib/features/cart/widgets/delivery_option_button_widget.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `created_at` | `PaginatedOrderModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `PaginatedOrderModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `delivery_charge` | `PaginatedOrderModel` | 5 files | `lib/features/checkout/widgets/top_section.dart`, `lib/features/checkout/widgets/coupon_section.dart` |
| `schedule_at` | `PaginatedOrderModel` | 3 files | `lib/features/order/screens/guest_track_order_screen.dart`, `lib/features/order/widgets/order_banner_view_widget.dart` |
| `otp` | `PaginatedOrderModel` | 13 files | `lib/helper/notification_helper.dart`, `lib/helper/centralize_login_helper.dart` |
| `pending` | `PaginatedOrderModel` | 2 files | `lib/features/dashboard/widgets/running_order_view_widget.dart`, `lib/features/order/screens/guest_track_order_screen.dart` |
| `accepted` | `PaginatedOrderModel` | 3 files | `lib/features/dashboard/widgets/running_order_view_widget.dart`, `lib/features/order/screens/guest_track_order_screen.dart` |
| ... | ... | ... | *70 more required fields* |

## historyOrderListUri (`/api/v1/customer/order/list` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `total_size` | `CancellationData` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `CancellationData` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `offset` | `CancellationData` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `id` | `CancellationData` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `reason` | `CancellationData` | 5 files | `lib/features/chat/screens/chat_screen.dart`, `lib/features/order/widgets/cancellation_dialogue_widget.dart` |
| `user_type` | `CancellationData` | 2 files | `lib/features/chat/widgets/message_bubble_widget.dart`, `lib/features/controller_screen/models/controller_model.dart` |
| `status` | `CancellationData` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `CancellationData` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `CancellationData` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `total_size` | `OrderCancellationBody` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `OrderCancellationBody` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `offset` | `OrderCancellationBody` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `id` | `OrderCancellationBody` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `reason` | `OrderCancellationBody` | 5 files | `lib/features/chat/screens/chat_screen.dart`, `lib/features/order/widgets/cancellation_dialogue_widget.dart` |
| `user_type` | `OrderCancellationBody` | 2 files | `lib/features/chat/widgets/message_bubble_widget.dart`, `lib/features/controller_screen/models/controller_model.dart` |
| `status` | `OrderCancellationBody` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `OrderCancellationBody` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `OrderCancellationBody` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `id` | `OrderDetailsModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `item_id` | `OrderDetailsModel` | 4 files | `lib/features/cart/controllers/cart_controller.dart`, `lib/features/cart/domain/models/online_cart_model.dart` |
| `order_id` | `OrderDetailsModel` | 22 files | `lib/helper/notification_helper.dart`, `lib/helper/splash_route_helper.dart` |
| `price` | `OrderDetailsModel` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `item_details` | `OrderDetailsModel` | 4 files | `lib/features/review/widgets/item_review_widget.dart`, `lib/features/order/screens/order_details_screen.dart` |
| `discount_type` | `OrderDetailsModel` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `quantity` | `OrderDetailsModel` | 16 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/cart_count_view.dart` |
| `created_at` | `OrderDetailsModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `OrderDetailsModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `item_campaign_id` | `OrderDetailsModel` | 2 files | `lib/features/order/screens/order_details_screen.dart`, `lib/features/order/widgets/order_info_widget.dart` |
| `image_full_url` | `OrderDetailsModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `is_guest` | `OrderDetailsModel` | 3 files | `lib/features/order/screens/order_details_screen.dart`, `lib/features/cart/domain/models/online_cart_model.dart` |
| `name` | `OrderDetailsModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `total_size` | `PaginatedOrderModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `PaginatedOrderModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `id` | `PaginatedOrderModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `user_id` | `PaginatedOrderModel` | 8 files | `lib/features/payment/screens/payment_webview_screen.dart`, `lib/features/payment/screens/payment_screen.dart` |
| `order_amount` | `PaginatedOrderModel` | 9 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/payment_failed_dialog.dart` |
| `coupon_discount_amount` | `PaginatedOrderModel` | 1 files | `lib/features/order/screens/order_details_screen.dart` |
| `payment_status` | `PaginatedOrderModel` | 6 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/order_successfull_dialog.dart` |
| `order_status` | `PaginatedOrderModel` | 12 files | `lib/features/dashboard/widgets/running_order_view_widget.dart`, `lib/features/checkout/screens/order_successful_screen.dart` |
| `total_tax_amount` | `PaginatedOrderModel` | 1 files | `lib/features/order/screens/order_details_screen.dart` |
| `payment_method` | `PaginatedOrderModel` | 7 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/order_successfull_dialog.dart` |
| `order_note` | `PaginatedOrderModel` | 1 files | `lib/features/order/widgets/order_info_widget.dart` |
| `order_type` | `PaginatedOrderModel` | 18 files | `lib/features/cart/widgets/delivery_option_button_widget.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `created_at` | `PaginatedOrderModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `PaginatedOrderModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `delivery_charge` | `PaginatedOrderModel` | 5 files | `lib/features/checkout/widgets/top_section.dart`, `lib/features/checkout/widgets/coupon_section.dart` |
| `schedule_at` | `PaginatedOrderModel` | 3 files | `lib/features/order/screens/guest_track_order_screen.dart`, `lib/features/order/widgets/order_banner_view_widget.dart` |
| `otp` | `PaginatedOrderModel` | 13 files | `lib/helper/notification_helper.dart`, `lib/helper/centralize_login_helper.dart` |
| `pending` | `PaginatedOrderModel` | 2 files | `lib/features/dashboard/widgets/running_order_view_widget.dart`, `lib/features/order/screens/guest_track_order_screen.dart` |
| `accepted` | `PaginatedOrderModel` | 3 files | `lib/features/dashboard/widgets/running_order_view_widget.dart`, `lib/features/order/screens/guest_track_order_screen.dart` |
| ... | ... | ... | *70 more required fields* |

## orderCancelUri (`/api/v1/customer/order/cancel` - `POST`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `total_size` | `CancellationData` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `CancellationData` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `offset` | `CancellationData` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `id` | `CancellationData` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `reason` | `CancellationData` | 5 files | `lib/features/chat/screens/chat_screen.dart`, `lib/features/order/widgets/cancellation_dialogue_widget.dart` |
| `user_type` | `CancellationData` | 2 files | `lib/features/chat/widgets/message_bubble_widget.dart`, `lib/features/controller_screen/models/controller_model.dart` |
| `status` | `CancellationData` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `CancellationData` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `CancellationData` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `total_size` | `OrderCancellationBody` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `OrderCancellationBody` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `offset` | `OrderCancellationBody` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `id` | `OrderCancellationBody` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `reason` | `OrderCancellationBody` | 5 files | `lib/features/chat/screens/chat_screen.dart`, `lib/features/order/widgets/cancellation_dialogue_widget.dart` |
| `user_type` | `OrderCancellationBody` | 2 files | `lib/features/chat/widgets/message_bubble_widget.dart`, `lib/features/controller_screen/models/controller_model.dart` |
| `status` | `OrderCancellationBody` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `OrderCancellationBody` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `OrderCancellationBody` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `id` | `OrderDetailsModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `item_id` | `OrderDetailsModel` | 4 files | `lib/features/cart/controllers/cart_controller.dart`, `lib/features/cart/domain/models/online_cart_model.dart` |
| `order_id` | `OrderDetailsModel` | 22 files | `lib/helper/notification_helper.dart`, `lib/helper/splash_route_helper.dart` |
| `price` | `OrderDetailsModel` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `item_details` | `OrderDetailsModel` | 4 files | `lib/features/review/widgets/item_review_widget.dart`, `lib/features/order/screens/order_details_screen.dart` |
| `discount_type` | `OrderDetailsModel` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `quantity` | `OrderDetailsModel` | 16 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/cart_count_view.dart` |
| `created_at` | `OrderDetailsModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `OrderDetailsModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `item_campaign_id` | `OrderDetailsModel` | 2 files | `lib/features/order/screens/order_details_screen.dart`, `lib/features/order/widgets/order_info_widget.dart` |
| `image_full_url` | `OrderDetailsModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `is_guest` | `OrderDetailsModel` | 3 files | `lib/features/order/screens/order_details_screen.dart`, `lib/features/cart/domain/models/online_cart_model.dart` |
| `name` | `OrderDetailsModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `total_size` | `PaginatedOrderModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `PaginatedOrderModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `id` | `PaginatedOrderModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `user_id` | `PaginatedOrderModel` | 8 files | `lib/features/payment/screens/payment_webview_screen.dart`, `lib/features/payment/screens/payment_screen.dart` |
| `order_amount` | `PaginatedOrderModel` | 9 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/payment_failed_dialog.dart` |
| `coupon_discount_amount` | `PaginatedOrderModel` | 1 files | `lib/features/order/screens/order_details_screen.dart` |
| `payment_status` | `PaginatedOrderModel` | 6 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/order_successfull_dialog.dart` |
| `order_status` | `PaginatedOrderModel` | 12 files | `lib/features/dashboard/widgets/running_order_view_widget.dart`, `lib/features/checkout/screens/order_successful_screen.dart` |
| `total_tax_amount` | `PaginatedOrderModel` | 1 files | `lib/features/order/screens/order_details_screen.dart` |
| `payment_method` | `PaginatedOrderModel` | 7 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/order_successfull_dialog.dart` |
| `order_note` | `PaginatedOrderModel` | 1 files | `lib/features/order/widgets/order_info_widget.dart` |
| `order_type` | `PaginatedOrderModel` | 18 files | `lib/features/cart/widgets/delivery_option_button_widget.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `created_at` | `PaginatedOrderModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `PaginatedOrderModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `delivery_charge` | `PaginatedOrderModel` | 5 files | `lib/features/checkout/widgets/top_section.dart`, `lib/features/checkout/widgets/coupon_section.dart` |
| `schedule_at` | `PaginatedOrderModel` | 3 files | `lib/features/order/screens/guest_track_order_screen.dart`, `lib/features/order/widgets/order_banner_view_widget.dart` |
| `otp` | `PaginatedOrderModel` | 13 files | `lib/helper/notification_helper.dart`, `lib/helper/centralize_login_helper.dart` |
| `pending` | `PaginatedOrderModel` | 2 files | `lib/features/dashboard/widgets/running_order_view_widget.dart`, `lib/features/order/screens/guest_track_order_screen.dart` |
| `accepted` | `PaginatedOrderModel` | 3 files | `lib/features/dashboard/widgets/running_order_view_widget.dart`, `lib/features/order/screens/guest_track_order_screen.dart` |
| ... | ... | ... | *70 more required fields* |

## codSwitchUri (`/api/v1/customer/order/payment-method` - `POST`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `total_size` | `CancellationData` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `CancellationData` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `offset` | `CancellationData` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `id` | `CancellationData` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `reason` | `CancellationData` | 5 files | `lib/features/chat/screens/chat_screen.dart`, `lib/features/order/widgets/cancellation_dialogue_widget.dart` |
| `user_type` | `CancellationData` | 2 files | `lib/features/chat/widgets/message_bubble_widget.dart`, `lib/features/controller_screen/models/controller_model.dart` |
| `status` | `CancellationData` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `CancellationData` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `CancellationData` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `total_size` | `OrderCancellationBody` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `OrderCancellationBody` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `offset` | `OrderCancellationBody` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `id` | `OrderCancellationBody` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `reason` | `OrderCancellationBody` | 5 files | `lib/features/chat/screens/chat_screen.dart`, `lib/features/order/widgets/cancellation_dialogue_widget.dart` |
| `user_type` | `OrderCancellationBody` | 2 files | `lib/features/chat/widgets/message_bubble_widget.dart`, `lib/features/controller_screen/models/controller_model.dart` |
| `status` | `OrderCancellationBody` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `OrderCancellationBody` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `OrderCancellationBody` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `id` | `OrderDetailsModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `item_id` | `OrderDetailsModel` | 4 files | `lib/features/cart/controllers/cart_controller.dart`, `lib/features/cart/domain/models/online_cart_model.dart` |
| `order_id` | `OrderDetailsModel` | 22 files | `lib/helper/notification_helper.dart`, `lib/helper/splash_route_helper.dart` |
| `price` | `OrderDetailsModel` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `item_details` | `OrderDetailsModel` | 4 files | `lib/features/review/widgets/item_review_widget.dart`, `lib/features/order/screens/order_details_screen.dart` |
| `discount_type` | `OrderDetailsModel` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `quantity` | `OrderDetailsModel` | 16 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/cart_count_view.dart` |
| `created_at` | `OrderDetailsModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `OrderDetailsModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `item_campaign_id` | `OrderDetailsModel` | 2 files | `lib/features/order/screens/order_details_screen.dart`, `lib/features/order/widgets/order_info_widget.dart` |
| `image_full_url` | `OrderDetailsModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `is_guest` | `OrderDetailsModel` | 3 files | `lib/features/order/screens/order_details_screen.dart`, `lib/features/cart/domain/models/online_cart_model.dart` |
| `name` | `OrderDetailsModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `total_size` | `PaginatedOrderModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `PaginatedOrderModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `id` | `PaginatedOrderModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `user_id` | `PaginatedOrderModel` | 8 files | `lib/features/payment/screens/payment_webview_screen.dart`, `lib/features/payment/screens/payment_screen.dart` |
| `order_amount` | `PaginatedOrderModel` | 9 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/payment_failed_dialog.dart` |
| `coupon_discount_amount` | `PaginatedOrderModel` | 1 files | `lib/features/order/screens/order_details_screen.dart` |
| `payment_status` | `PaginatedOrderModel` | 6 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/order_successfull_dialog.dart` |
| `order_status` | `PaginatedOrderModel` | 12 files | `lib/features/dashboard/widgets/running_order_view_widget.dart`, `lib/features/checkout/screens/order_successful_screen.dart` |
| `total_tax_amount` | `PaginatedOrderModel` | 1 files | `lib/features/order/screens/order_details_screen.dart` |
| `payment_method` | `PaginatedOrderModel` | 7 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/order_successfull_dialog.dart` |
| `order_note` | `PaginatedOrderModel` | 1 files | `lib/features/order/widgets/order_info_widget.dart` |
| `order_type` | `PaginatedOrderModel` | 18 files | `lib/features/cart/widgets/delivery_option_button_widget.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `created_at` | `PaginatedOrderModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `PaginatedOrderModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `delivery_charge` | `PaginatedOrderModel` | 5 files | `lib/features/checkout/widgets/top_section.dart`, `lib/features/checkout/widgets/coupon_section.dart` |
| `schedule_at` | `PaginatedOrderModel` | 3 files | `lib/features/order/screens/guest_track_order_screen.dart`, `lib/features/order/widgets/order_banner_view_widget.dart` |
| `otp` | `PaginatedOrderModel` | 13 files | `lib/helper/notification_helper.dart`, `lib/helper/centralize_login_helper.dart` |
| `pending` | `PaginatedOrderModel` | 2 files | `lib/features/dashboard/widgets/running_order_view_widget.dart`, `lib/features/order/screens/guest_track_order_screen.dart` |
| `accepted` | `PaginatedOrderModel` | 3 files | `lib/features/dashboard/widgets/running_order_view_widget.dart`, `lib/features/order/screens/guest_track_order_screen.dart` |
| ... | ... | ... | *70 more required fields* |

## orderDetailsUri (`/api/v1/customer/order/details?order_id=` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `total_size` | `CancellationData` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `CancellationData` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `offset` | `CancellationData` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `id` | `CancellationData` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `reason` | `CancellationData` | 5 files | `lib/features/chat/screens/chat_screen.dart`, `lib/features/order/widgets/cancellation_dialogue_widget.dart` |
| `user_type` | `CancellationData` | 2 files | `lib/features/chat/widgets/message_bubble_widget.dart`, `lib/features/controller_screen/models/controller_model.dart` |
| `status` | `CancellationData` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `CancellationData` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `CancellationData` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `total_size` | `OrderCancellationBody` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `OrderCancellationBody` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `offset` | `OrderCancellationBody` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `id` | `OrderCancellationBody` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `reason` | `OrderCancellationBody` | 5 files | `lib/features/chat/screens/chat_screen.dart`, `lib/features/order/widgets/cancellation_dialogue_widget.dart` |
| `user_type` | `OrderCancellationBody` | 2 files | `lib/features/chat/widgets/message_bubble_widget.dart`, `lib/features/controller_screen/models/controller_model.dart` |
| `status` | `OrderCancellationBody` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `OrderCancellationBody` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `OrderCancellationBody` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `id` | `OrderDetailsModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `item_id` | `OrderDetailsModel` | 4 files | `lib/features/cart/controllers/cart_controller.dart`, `lib/features/cart/domain/models/online_cart_model.dart` |
| `order_id` | `OrderDetailsModel` | 22 files | `lib/helper/notification_helper.dart`, `lib/helper/splash_route_helper.dart` |
| `price` | `OrderDetailsModel` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `item_details` | `OrderDetailsModel` | 4 files | `lib/features/review/widgets/item_review_widget.dart`, `lib/features/order/screens/order_details_screen.dart` |
| `discount_type` | `OrderDetailsModel` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `quantity` | `OrderDetailsModel` | 16 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/cart_count_view.dart` |
| `created_at` | `OrderDetailsModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `OrderDetailsModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `item_campaign_id` | `OrderDetailsModel` | 2 files | `lib/features/order/screens/order_details_screen.dart`, `lib/features/order/widgets/order_info_widget.dart` |
| `image_full_url` | `OrderDetailsModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `is_guest` | `OrderDetailsModel` | 3 files | `lib/features/order/screens/order_details_screen.dart`, `lib/features/cart/domain/models/online_cart_model.dart` |
| `name` | `OrderDetailsModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `total_size` | `PaginatedOrderModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `PaginatedOrderModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `id` | `PaginatedOrderModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `user_id` | `PaginatedOrderModel` | 8 files | `lib/features/payment/screens/payment_webview_screen.dart`, `lib/features/payment/screens/payment_screen.dart` |
| `order_amount` | `PaginatedOrderModel` | 9 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/payment_failed_dialog.dart` |
| `coupon_discount_amount` | `PaginatedOrderModel` | 1 files | `lib/features/order/screens/order_details_screen.dart` |
| `payment_status` | `PaginatedOrderModel` | 6 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/order_successfull_dialog.dart` |
| `order_status` | `PaginatedOrderModel` | 12 files | `lib/features/dashboard/widgets/running_order_view_widget.dart`, `lib/features/checkout/screens/order_successful_screen.dart` |
| `total_tax_amount` | `PaginatedOrderModel` | 1 files | `lib/features/order/screens/order_details_screen.dart` |
| `payment_method` | `PaginatedOrderModel` | 7 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/order_successfull_dialog.dart` |
| `order_note` | `PaginatedOrderModel` | 1 files | `lib/features/order/widgets/order_info_widget.dart` |
| `order_type` | `PaginatedOrderModel` | 18 files | `lib/features/cart/widgets/delivery_option_button_widget.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `created_at` | `PaginatedOrderModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `PaginatedOrderModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `delivery_charge` | `PaginatedOrderModel` | 5 files | `lib/features/checkout/widgets/top_section.dart`, `lib/features/checkout/widgets/coupon_section.dart` |
| `schedule_at` | `PaginatedOrderModel` | 3 files | `lib/features/order/screens/guest_track_order_screen.dart`, `lib/features/order/widgets/order_banner_view_widget.dart` |
| `otp` | `PaginatedOrderModel` | 13 files | `lib/helper/notification_helper.dart`, `lib/helper/centralize_login_helper.dart` |
| `pending` | `PaginatedOrderModel` | 2 files | `lib/features/dashboard/widgets/running_order_view_widget.dart`, `lib/features/order/screens/guest_track_order_screen.dart` |
| `accepted` | `PaginatedOrderModel` | 3 files | `lib/features/dashboard/widgets/running_order_view_widget.dart`, `lib/features/order/screens/guest_track_order_screen.dart` |
| ... | ... | ... | *70 more required fields* |

## notificationUri (`/api/v1/customer/notifications` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `NotificationModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `data` | `NotificationModel` | 34 files | `lib/main.dart`, `lib/main_dev.dart` |
| `created_at` | `NotificationModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `NotificationModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `image_full_url` | `NotificationModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `title` | `NotificationModel` | 72 files | `lib/helper/notification_helper.dart`, `lib/common/widgets/custom_app_bar.dart` |
| `description` | `NotificationModel` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `type` | `NotificationModel` | 43 files | `lib/api/api_client.dart`, `lib/helper/notification_helper.dart` |

## updateProfileUri (`/api/v1/customer/update-profile` - `POST, POST (Multipart)`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `verification_on` | `UpdateProfileResponseModel` | 3 files | `lib/features/profile/controllers/profile_controller.dart`, `lib/features/profile/domain/models/update_user_model.dart` |
| `verification_medium` | `UpdateProfileResponseModel` | 2 files | `lib/features/profile/controllers/profile_controller.dart`, `lib/features/profile/domain/models/update_user_model.dart` |
| `message` | `UpdateProfileResponseModel` | 48 files | `lib/api/curl_logger_interceptor.dart`, `lib/api/api_client.dart` |
| `name` | `UpdateUserModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `email` | `UpdateUserModel` | 35 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `phone` | `UpdateUserModel` | 45 files | `lib/helper/custom_validator.dart`, `lib/common/widgets/my_text_field.dart` |
| `otp` | `UpdateUserModel` | 13 files | `lib/helper/notification_helper.dart`, `lib/helper/centralize_login_helper.dart` |
| `session_info` | `UpdateUserModel` | 1 files | `lib/features/auth/controllers/auth_controller.dart` |
| `verification_on` | `UpdateUserModel` | 3 files | `lib/features/profile/controllers/profile_controller.dart`, `lib/features/profile/domain/models/update_profile_response_model.dart` |
| `verification_medium` | `UpdateUserModel` | 2 files | `lib/features/profile/controllers/profile_controller.dart`, `lib/features/profile/domain/models/update_profile_response_model.dart` |
| `id` | `UserInfoModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `f_name` | `UserInfoModel` | 23 files | `lib/features/menu/screens/menu_screen.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `l_name` | `UserInfoModel` | 23 files | `lib/features/menu/screens/menu_screen.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `email` | `UserInfoModel` | 35 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `image_full_url` | `UserInfoModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `phone` | `UserInfoModel` | 45 files | `lib/helper/custom_validator.dart`, `lib/common/widgets/my_text_field.dart` |
| `created_at` | `UserInfoModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `password` | `UserInfoModel` | 6 files | `lib/features/profile/domain/repositories/profile_repository.dart`, `lib/features/verification/screens/new_pass_screen.dart` |
| `order_count` | `UserInfoModel` | 3 files | `lib/features/profile/screens/profile_screen.dart`, `lib/features/profile/widgets/web_profile_widget.dart` |
| `wallet_balance` | `UserInfoModel` | 11 files | `lib/features/wallet/widgets/wallet_card_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `loyalty_point` | `UserInfoModel` | 6 files | `lib/features/menu/screens/menu_screen.dart`, `lib/features/profile/screens/profile_screen.dart` |
| `ref_code` | `UserInfoModel` | 2 files | `lib/features/refer_and_earn/screens/refer_and_earn_screen.dart`, `lib/features/auth/domain/models/signup_body_model.dart` |
| `userinfo` | `UserInfoModel` | 7 files | `lib/features/profile/controllers/profile_controller.dart`, `lib/features/chat/screens/chat_screen.dart` |
| `is_valid_for_discount` | `UserInfoModel` | 4 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `discount_amount` | `UserInfoModel` | 3 files | `lib/features/checkout/screens/checkout_screen.dart`, `lib/features/flash_sale/domain/models/product_flash_sale.dart` |
| `discount_amount_type` | `UserInfoModel` | 1 files | `lib/features/checkout/screens/checkout_screen.dart` |
| `validity` | `UserInfoModel` | 3 files | `lib/features/business/widgets/package_card_widget.dart`, `lib/features/home/widgets/refer_bottom_sheet_widget.dart` |
| `is_phone_verified` | `UserInfoModel` | 7 files | `lib/features/profile/screens/update_profile_screen.dart`, `lib/features/auth/controllers/auth_controller.dart` |
| `is_email_verified` | `UserInfoModel` | 6 files | `lib/features/profile/screens/update_profile_screen.dart`, `lib/features/auth/controllers/auth_controller.dart` |

## searchUri (`/api/v1/` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `AddressModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `address_type` | `AddressModel` | 16 files | `lib/common/widgets/address_widget.dart`, `lib/common/widgets/web_menu_bar.dart` |
| `contact_person_number` | `AddressModel` | 16 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/order_successful_screen.dart` |
| `address` | `AddressModel` | 44 files | `lib/common/widgets/no_data_screen.dart`, `lib/common/widgets/footer_view.dart` |
| `additional_address` | `AddressModel` | 3 files | `lib/features/parcel/screens/parcel_location_screen.dart`, `lib/features/parcel/widgets/receiver_details_botton_sheet_widget.dart` |
| `latitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `longitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `zone_ids` | `AddressModel` | 30 files | `lib/main.dart`, `lib/main_dev.dart` |
| `_method` | `AddressModel` | 5 files | `lib/api/curl_logger_interceptor.dart`, `lib/features/payment/controllers/dhamen_controller.dart` |
| `contact_person_name` | `AddressModel` | 14 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `road` | `AddressModel` | 9 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `house` | `AddressModel` | 11 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `floor` | `AddressModel` | 15 files | `lib/helper/price_converter.dart`, `lib/helper/date_converter.dart` |
| `area_ids` | `AddressModel` | 6 files | `lib/api/api_client.dart`, `lib/features/store/domain/repositories/store_repository.dart` |
| `contact_person_email` | `AddressModel` | 33 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `total_size` | `CartSuggestItemModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `CartSuggestItemModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/recommended_product_model.dart` |
| `offset` | `CartSuggestItemModel` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `id` | `CategoryModel` | 186 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `CategoryModel` | 125 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `parent_id` | `CategoryModel` | 2 files | `lib/features/item/domain/models/basic_medicine_model.dart`, `lib/features/search/domain/models/popular_categories_model.dart` |
| `position` | `CategoryModel` | 37 files | `lib/helper/scroll_helper.dart`, `lib/common/widgets/paginated_list_view.dart` |
| `created_at` | `CategoryModel` | 49 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `CategoryModel` | 39 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `image_full_url` | `CategoryModel` | 81 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `total_size` | `Item` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `Item` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `id` | `Item` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `Item` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `description` | `Item` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `image_full_url` | `Item` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `category_id` | `Item` | 4 files | `lib/features/home/widgets/web/web_featured_categories_view_widget.dart`, `lib/features/home/widgets/views/featured_categories_view.dart` |
| `price` | `Item` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `tax` | `Item` | 7 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `discount` | `Item` | 44 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `discount_type` | `Item` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_starts` | `Item` | 10 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_ends` | `Item` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `store_id` | `Item` | 39 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `store_name` | `Item` | 17 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `zone_id` | `Item` | 35 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `store_discount` | `Item` | 20 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `schedule_order` | `Item` | 8 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/card_design/store_card_with_distance.dart` |
| `avg_rating` | `Item` | 32 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `rating_count` | `Item` | 28 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `module_id` | `Item` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `module_type` | `Item` | 57 files | `lib/helper/taxi_helper.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `veg` | `Item` | 11 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `stock` | `Item` | 19 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `unit_type` | `Item` | 16 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| ... | ... | ... | *223 more required fields* |

## reviewUri (`/api/v1/items/reviews/submit` - `POST`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `comment` | `ReviewBodyModel` | 3 files | `lib/features/review/widgets/review_dialog_widget.dart`, `lib/features/review/widgets/review_widget.dart` |
| `order_id` | `ReviewBodyModel` | 23 files | `lib/helper/notification_helper.dart`, `lib/helper/splash_route_helper.dart` |
| `rating` | `ReviewBodyModel` | 6 files | `lib/common/widgets/rating_bar.dart`, `lib/features/review/widgets/review_dialog_widget.dart` |
| `id` | `ReviewModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `comment` | `ReviewModel` | 2 files | `lib/features/review/widgets/review_dialog_widget.dart`, `lib/features/review/widgets/review_widget.dart` |
| `rating` | `ReviewModel` | 5 files | `lib/common/widgets/rating_bar.dart`, `lib/features/review/widgets/review_dialog_widget.dart` |
| `item_name` | `ReviewModel` | 3 files | `lib/features/review/widgets/review_dialog_widget.dart`, `lib/features/review/widgets/review_widget.dart` |
| `item_image_full_url` | `ReviewModel` | 2 files | `lib/features/review/widgets/review_dialog_widget.dart`, `lib/features/review/widgets/review_widget.dart` |
| `customer_name` | `ReviewModel` | 2 files | `lib/features/review/widgets/review_dialog_widget.dart`, `lib/features/review/widgets/review_widget.dart` |
| `created_at` | `ReviewModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `ReviewModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `reply` | `ReviewModel` | 1 files | `lib/features/review/widgets/review_widget.dart` |
| `item` | `ReviewModel` | 42 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |

## itemDetailsUri (`/api/v1/items/details/` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `total_size` | `BasicMedicineModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `BasicMedicineModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `offset` | `BasicMedicineModel` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `id` | `BasicMedicineModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `position` | `BasicMedicineModel` | 36 files | `lib/helper/scroll_helper.dart`, `lib/common/widgets/paginated_list_view.dart` |
| `name` | `BasicMedicineModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `unit` | `BasicMedicineModel` | 16 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `created_at` | `BasicMedicineModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `BasicMedicineModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `module_name` | `BasicMedicineModel` | 12 files | `lib/common/widgets/custom_navigation_drawer.dart`, `lib/common/widgets/card_design/store_card_with_distance.dart` |
| `module_type` | `BasicMedicineModel` | 57 files | `lib/helper/taxi_helper.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `thumbnail` | `BasicMedicineModel` | 4 files | `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart`, `lib/features/flash_sale/domain/models/product_flash_sale.dart` |
| `status` | `BasicMedicineModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `stores_count` | `BasicMedicineModel` | 5 files | `lib/features/home/widgets/banner_view.dart`, `lib/common/models/module_model.dart` |
| `icon` | `BasicMedicineModel` | 31 files | `lib/common/widgets/cancellation_dialog.dart`, `lib/common/widgets/menu_drawer.dart` |
| `theme_id` | `BasicMedicineModel` | 5 files | `lib/features/home/widgets/banner_view.dart`, `lib/common/models/module_model.dart` |
| `description` | `BasicMedicineModel` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `all_zone_service` | `BasicMedicineModel` | 3 files | `lib/features/flash_sale/domain/models/product_flash_sale.dart`, `lib/features/flash_sale/domain/models/flash_sale_model.dart` |
| `image` | `BasicMedicineModel` | 20 files | `lib/helper/notification_helper.dart`, `lib/helper/marker_helper.dart` |
| `parent_id` | `BasicMedicineModel` | 1 files | `lib/features/search/domain/models/popular_categories_model.dart` |
| `priority` | `BasicMedicineModel` | 1 files | `lib/features/search/domain/models/popular_categories_model.dart` |
| `module_id` | `BasicMedicineModel` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `slug` | `BasicMedicineModel` | 6 files | `lib/features/store/screens/store_screen.dart`, `lib/features/store/controllers/store_controller.dart` |
| `featured` | `BasicMedicineModel` | 6 files | `lib/common/widgets/card_design/store_card_with_distance.dart`, `lib/features/store/widgets/store_description_view_widget.dart` |
| `id` | `CommonConditionModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `CommonConditionModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `slug` | `CommonConditionModel` | 6 files | `lib/features/store/screens/store_screen.dart`, `lib/features/store/controllers/store_controller.dart` |
| `status` | `CommonConditionModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `CommonConditionModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `CommonConditionModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `items_count` | `CommonConditionModel` | 1 files | `lib/features/brands/domain/models/brands_model.dart` |
| `translationable_type` | `CommonConditionModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart` |
| `translationable_id` | `CommonConditionModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart` |
| `locale` | `CommonConditionModel` | 35 files | `lib/main.dart`, `lib/main_dev.dart` |
| `key` | `CommonConditionModel` | 427 files | `lib/main.dart`, `lib/main_dev.dart` |
| `value` | `CommonConditionModel` | 36 files | `lib/local/cache_response.g.dart`, `lib/api/curl_logger_interceptor.dart` |
| `total_size` | `Item` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `Item` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `id` | `Item` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `Item` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `description` | `Item` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `image_full_url` | `Item` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `category_id` | `Item` | 4 files | `lib/features/home/widgets/web/web_featured_categories_view_widget.dart`, `lib/features/home/widgets/views/featured_categories_view.dart` |
| `price` | `Item` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `tax` | `Item` | 7 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `discount` | `Item` | 44 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `discount_type` | `Item` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_starts` | `Item` | 10 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_ends` | `Item` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `store_id` | `Item` | 39 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| ... | ... | ... | *74 more required fields* |

## deliveryManReviewUri (`/api/v1/delivery-man/reviews/submit` - `POST`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `comment` | `ReviewBodyModel` | 3 files | `lib/features/review/widgets/review_dialog_widget.dart`, `lib/features/review/widgets/review_widget.dart` |
| `order_id` | `ReviewBodyModel` | 23 files | `lib/helper/notification_helper.dart`, `lib/helper/splash_route_helper.dart` |
| `rating` | `ReviewBodyModel` | 6 files | `lib/common/widgets/rating_bar.dart`, `lib/features/review/widgets/review_dialog_widget.dart` |
| `id` | `ReviewModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `comment` | `ReviewModel` | 2 files | `lib/features/review/widgets/review_dialog_widget.dart`, `lib/features/review/widgets/review_widget.dart` |
| `rating` | `ReviewModel` | 5 files | `lib/common/widgets/rating_bar.dart`, `lib/features/review/widgets/review_dialog_widget.dart` |
| `item_name` | `ReviewModel` | 3 files | `lib/features/review/widgets/review_dialog_widget.dart`, `lib/features/review/widgets/review_widget.dart` |
| `item_image_full_url` | `ReviewModel` | 2 files | `lib/features/review/widgets/review_dialog_widget.dart`, `lib/features/review/widgets/review_widget.dart` |
| `customer_name` | `ReviewModel` | 2 files | `lib/features/review/widgets/review_dialog_widget.dart`, `lib/features/review/widgets/review_widget.dart` |
| `created_at` | `ReviewModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `ReviewModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `reply` | `ReviewModel` | 1 files | `lib/features/review/widgets/review_widget.dart` |
| `item` | `ReviewModel` | 42 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |

## storeUri (`/api/v1/stores/get-stores` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `AddressModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `address_type` | `AddressModel` | 16 files | `lib/common/widgets/address_widget.dart`, `lib/common/widgets/web_menu_bar.dart` |
| `contact_person_number` | `AddressModel` | 16 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/order_successful_screen.dart` |
| `address` | `AddressModel` | 44 files | `lib/common/widgets/no_data_screen.dart`, `lib/common/widgets/footer_view.dart` |
| `additional_address` | `AddressModel` | 3 files | `lib/features/parcel/screens/parcel_location_screen.dart`, `lib/features/parcel/widgets/receiver_details_botton_sheet_widget.dart` |
| `latitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `longitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `zone_ids` | `AddressModel` | 30 files | `lib/main.dart`, `lib/main_dev.dart` |
| `_method` | `AddressModel` | 5 files | `lib/api/curl_logger_interceptor.dart`, `lib/features/payment/controllers/dhamen_controller.dart` |
| `contact_person_name` | `AddressModel` | 14 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `road` | `AddressModel` | 9 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `house` | `AddressModel` | 11 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `floor` | `AddressModel` | 15 files | `lib/helper/price_converter.dart`, `lib/helper/date_converter.dart` |
| `area_ids` | `AddressModel` | 6 files | `lib/api/api_client.dart`, `lib/features/store/domain/repositories/store_repository.dart` |
| `contact_person_email` | `AddressModel` | 33 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `total_size` | `CartSuggestItemModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `CartSuggestItemModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/recommended_product_model.dart` |
| `offset` | `CartSuggestItemModel` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `total_size` | `ItemModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `ItemModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `id` | `ItemModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `ItemModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `description` | `ItemModel` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `image_full_url` | `ItemModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `category_id` | `ItemModel` | 4 files | `lib/features/home/widgets/web/web_featured_categories_view_widget.dart`, `lib/features/home/widgets/views/featured_categories_view.dart` |
| `price` | `ItemModel` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `tax` | `ItemModel` | 7 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `discount` | `ItemModel` | 44 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `discount_type` | `ItemModel` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_starts` | `ItemModel` | 10 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_ends` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `store_id` | `ItemModel` | 39 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `store_name` | `ItemModel` | 17 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `zone_id` | `ItemModel` | 35 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `store_discount` | `ItemModel` | 20 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `schedule_order` | `ItemModel` | 8 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/card_design/store_card_with_distance.dart` |
| `avg_rating` | `ItemModel` | 32 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `rating_count` | `ItemModel` | 28 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `module_id` | `ItemModel` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `module_type` | `ItemModel` | 57 files | `lib/helper/taxi_helper.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `veg` | `ItemModel` | 11 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `stock` | `ItemModel` | 19 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `unit_type` | `ItemModel` | 16 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `available_date_starts` | `ItemModel` | 6 files | `lib/features/store/screens/campaign_screen.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `organic` | `ItemModel` | 3 files | `lib/common/widgets/organic_tag.dart`, `lib/features/home/widgets/views/special_offer_view.dart` |
| `maximum_cart_quantity` | `ItemModel` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/cart_count_view.dart` |
| `flash_sale` | `ItemModel` | 3 files | `lib/features/checkout/screens/checkout_screen.dart`, `lib/features/flash_sale/controllers/flash_sale_controller.dart` |
| `halal_tag_status` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `is_halal` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `is_prescription_required` | `ItemModel` | 6 files | `lib/features/cart/widgets/cart_item_widget.dart`, `lib/features/item/screens/item_details_screen.dart` |
| ... | ... | ... | *151 more required fields* |

## popularStoreUri (`/api/v1/stores/popular` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `AddressModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `address_type` | `AddressModel` | 16 files | `lib/common/widgets/address_widget.dart`, `lib/common/widgets/web_menu_bar.dart` |
| `contact_person_number` | `AddressModel` | 16 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/order_successful_screen.dart` |
| `address` | `AddressModel` | 44 files | `lib/common/widgets/no_data_screen.dart`, `lib/common/widgets/footer_view.dart` |
| `additional_address` | `AddressModel` | 3 files | `lib/features/parcel/screens/parcel_location_screen.dart`, `lib/features/parcel/widgets/receiver_details_botton_sheet_widget.dart` |
| `latitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `longitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `zone_ids` | `AddressModel` | 30 files | `lib/main.dart`, `lib/main_dev.dart` |
| `_method` | `AddressModel` | 5 files | `lib/api/curl_logger_interceptor.dart`, `lib/features/payment/controllers/dhamen_controller.dart` |
| `contact_person_name` | `AddressModel` | 14 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `road` | `AddressModel` | 9 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `house` | `AddressModel` | 11 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `floor` | `AddressModel` | 15 files | `lib/helper/price_converter.dart`, `lib/helper/date_converter.dart` |
| `area_ids` | `AddressModel` | 6 files | `lib/api/api_client.dart`, `lib/features/store/domain/repositories/store_repository.dart` |
| `contact_person_email` | `AddressModel` | 33 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `total_size` | `CartSuggestItemModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `CartSuggestItemModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/recommended_product_model.dart` |
| `offset` | `CartSuggestItemModel` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `total_size` | `ItemModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `ItemModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `id` | `ItemModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `ItemModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `description` | `ItemModel` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `image_full_url` | `ItemModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `category_id` | `ItemModel` | 4 files | `lib/features/home/widgets/web/web_featured_categories_view_widget.dart`, `lib/features/home/widgets/views/featured_categories_view.dart` |
| `price` | `ItemModel` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `tax` | `ItemModel` | 7 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `discount` | `ItemModel` | 44 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `discount_type` | `ItemModel` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_starts` | `ItemModel` | 10 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_ends` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `store_id` | `ItemModel` | 39 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `store_name` | `ItemModel` | 17 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `zone_id` | `ItemModel` | 35 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `store_discount` | `ItemModel` | 20 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `schedule_order` | `ItemModel` | 8 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/card_design/store_card_with_distance.dart` |
| `avg_rating` | `ItemModel` | 32 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `rating_count` | `ItemModel` | 28 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `module_id` | `ItemModel` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `module_type` | `ItemModel` | 57 files | `lib/helper/taxi_helper.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `veg` | `ItemModel` | 11 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `stock` | `ItemModel` | 19 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `unit_type` | `ItemModel` | 16 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `available_date_starts` | `ItemModel` | 6 files | `lib/features/store/screens/campaign_screen.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `organic` | `ItemModel` | 3 files | `lib/common/widgets/organic_tag.dart`, `lib/features/home/widgets/views/special_offer_view.dart` |
| `maximum_cart_quantity` | `ItemModel` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/cart_count_view.dart` |
| `flash_sale` | `ItemModel` | 3 files | `lib/features/checkout/screens/checkout_screen.dart`, `lib/features/flash_sale/controllers/flash_sale_controller.dart` |
| `halal_tag_status` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `is_halal` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `is_prescription_required` | `ItemModel` | 6 files | `lib/features/cart/widgets/cart_item_widget.dart`, `lib/features/item/screens/item_details_screen.dart` |
| ... | ... | ... | *151 more required fields* |

## latestStoreUri (`/api/v1/stores/latest` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `AddressModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `address_type` | `AddressModel` | 16 files | `lib/common/widgets/address_widget.dart`, `lib/common/widgets/web_menu_bar.dart` |
| `contact_person_number` | `AddressModel` | 16 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/order_successful_screen.dart` |
| `address` | `AddressModel` | 44 files | `lib/common/widgets/no_data_screen.dart`, `lib/common/widgets/footer_view.dart` |
| `additional_address` | `AddressModel` | 3 files | `lib/features/parcel/screens/parcel_location_screen.dart`, `lib/features/parcel/widgets/receiver_details_botton_sheet_widget.dart` |
| `latitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `longitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `zone_ids` | `AddressModel` | 30 files | `lib/main.dart`, `lib/main_dev.dart` |
| `_method` | `AddressModel` | 5 files | `lib/api/curl_logger_interceptor.dart`, `lib/features/payment/controllers/dhamen_controller.dart` |
| `contact_person_name` | `AddressModel` | 14 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `road` | `AddressModel` | 9 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `house` | `AddressModel` | 11 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `floor` | `AddressModel` | 15 files | `lib/helper/price_converter.dart`, `lib/helper/date_converter.dart` |
| `area_ids` | `AddressModel` | 6 files | `lib/api/api_client.dart`, `lib/features/store/domain/repositories/store_repository.dart` |
| `contact_person_email` | `AddressModel` | 33 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `total_size` | `CartSuggestItemModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `CartSuggestItemModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/recommended_product_model.dart` |
| `offset` | `CartSuggestItemModel` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `total_size` | `ItemModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `ItemModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `id` | `ItemModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `ItemModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `description` | `ItemModel` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `image_full_url` | `ItemModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `category_id` | `ItemModel` | 4 files | `lib/features/home/widgets/web/web_featured_categories_view_widget.dart`, `lib/features/home/widgets/views/featured_categories_view.dart` |
| `price` | `ItemModel` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `tax` | `ItemModel` | 7 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `discount` | `ItemModel` | 44 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `discount_type` | `ItemModel` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_starts` | `ItemModel` | 10 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_ends` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `store_id` | `ItemModel` | 39 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `store_name` | `ItemModel` | 17 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `zone_id` | `ItemModel` | 35 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `store_discount` | `ItemModel` | 20 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `schedule_order` | `ItemModel` | 8 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/card_design/store_card_with_distance.dart` |
| `avg_rating` | `ItemModel` | 32 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `rating_count` | `ItemModel` | 28 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `module_id` | `ItemModel` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `module_type` | `ItemModel` | 57 files | `lib/helper/taxi_helper.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `veg` | `ItemModel` | 11 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `stock` | `ItemModel` | 19 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `unit_type` | `ItemModel` | 16 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `available_date_starts` | `ItemModel` | 6 files | `lib/features/store/screens/campaign_screen.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `organic` | `ItemModel` | 3 files | `lib/common/widgets/organic_tag.dart`, `lib/features/home/widgets/views/special_offer_view.dart` |
| `maximum_cart_quantity` | `ItemModel` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/cart_count_view.dart` |
| `flash_sale` | `ItemModel` | 3 files | `lib/features/checkout/screens/checkout_screen.dart`, `lib/features/flash_sale/controllers/flash_sale_controller.dart` |
| `halal_tag_status` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `is_halal` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `is_prescription_required` | `ItemModel` | 6 files | `lib/features/cart/widgets/cart_item_widget.dart`, `lib/features/item/screens/item_details_screen.dart` |
| ... | ... | ... | *151 more required fields* |

## topOfferStoreUri (`/api/v1/stores/top-offer-near-me` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `AddressModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `address_type` | `AddressModel` | 16 files | `lib/common/widgets/address_widget.dart`, `lib/common/widgets/web_menu_bar.dart` |
| `contact_person_number` | `AddressModel` | 16 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/order_successful_screen.dart` |
| `address` | `AddressModel` | 44 files | `lib/common/widgets/no_data_screen.dart`, `lib/common/widgets/footer_view.dart` |
| `additional_address` | `AddressModel` | 3 files | `lib/features/parcel/screens/parcel_location_screen.dart`, `lib/features/parcel/widgets/receiver_details_botton_sheet_widget.dart` |
| `latitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `longitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `zone_ids` | `AddressModel` | 30 files | `lib/main.dart`, `lib/main_dev.dart` |
| `_method` | `AddressModel` | 5 files | `lib/api/curl_logger_interceptor.dart`, `lib/features/payment/controllers/dhamen_controller.dart` |
| `contact_person_name` | `AddressModel` | 14 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `road` | `AddressModel` | 9 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `house` | `AddressModel` | 11 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `floor` | `AddressModel` | 15 files | `lib/helper/price_converter.dart`, `lib/helper/date_converter.dart` |
| `area_ids` | `AddressModel` | 6 files | `lib/api/api_client.dart`, `lib/features/store/domain/repositories/store_repository.dart` |
| `contact_person_email` | `AddressModel` | 33 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `total_size` | `CartSuggestItemModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `CartSuggestItemModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/recommended_product_model.dart` |
| `offset` | `CartSuggestItemModel` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `total_size` | `ItemModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `ItemModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `id` | `ItemModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `ItemModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `description` | `ItemModel` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `image_full_url` | `ItemModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `category_id` | `ItemModel` | 4 files | `lib/features/home/widgets/web/web_featured_categories_view_widget.dart`, `lib/features/home/widgets/views/featured_categories_view.dart` |
| `price` | `ItemModel` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `tax` | `ItemModel` | 7 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `discount` | `ItemModel` | 44 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `discount_type` | `ItemModel` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_starts` | `ItemModel` | 10 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_ends` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `store_id` | `ItemModel` | 39 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `store_name` | `ItemModel` | 17 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `zone_id` | `ItemModel` | 35 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `store_discount` | `ItemModel` | 20 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `schedule_order` | `ItemModel` | 8 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/card_design/store_card_with_distance.dart` |
| `avg_rating` | `ItemModel` | 32 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `rating_count` | `ItemModel` | 28 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `module_id` | `ItemModel` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `module_type` | `ItemModel` | 57 files | `lib/helper/taxi_helper.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `veg` | `ItemModel` | 11 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `stock` | `ItemModel` | 19 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `unit_type` | `ItemModel` | 16 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `available_date_starts` | `ItemModel` | 6 files | `lib/features/store/screens/campaign_screen.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `organic` | `ItemModel` | 3 files | `lib/common/widgets/organic_tag.dart`, `lib/features/home/widgets/views/special_offer_view.dart` |
| `maximum_cart_quantity` | `ItemModel` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/cart_count_view.dart` |
| `flash_sale` | `ItemModel` | 3 files | `lib/features/checkout/screens/checkout_screen.dart`, `lib/features/flash_sale/controllers/flash_sale_controller.dart` |
| `halal_tag_status` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `is_halal` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `is_prescription_required` | `ItemModel` | 6 files | `lib/features/cart/widgets/cart_item_widget.dart`, `lib/features/item/screens/item_details_screen.dart` |
| ... | ... | ... | *151 more required fields* |

## storeDetailsUri (`/api/v1/stores/details/` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `AddressModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `address_type` | `AddressModel` | 16 files | `lib/common/widgets/address_widget.dart`, `lib/common/widgets/web_menu_bar.dart` |
| `contact_person_number` | `AddressModel` | 16 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/order_successful_screen.dart` |
| `address` | `AddressModel` | 44 files | `lib/common/widgets/no_data_screen.dart`, `lib/common/widgets/footer_view.dart` |
| `additional_address` | `AddressModel` | 3 files | `lib/features/parcel/screens/parcel_location_screen.dart`, `lib/features/parcel/widgets/receiver_details_botton_sheet_widget.dart` |
| `latitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `longitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `zone_ids` | `AddressModel` | 30 files | `lib/main.dart`, `lib/main_dev.dart` |
| `_method` | `AddressModel` | 5 files | `lib/api/curl_logger_interceptor.dart`, `lib/features/payment/controllers/dhamen_controller.dart` |
| `contact_person_name` | `AddressModel` | 14 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `road` | `AddressModel` | 9 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `house` | `AddressModel` | 11 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `floor` | `AddressModel` | 15 files | `lib/helper/price_converter.dart`, `lib/helper/date_converter.dart` |
| `area_ids` | `AddressModel` | 6 files | `lib/api/api_client.dart`, `lib/features/store/domain/repositories/store_repository.dart` |
| `contact_person_email` | `AddressModel` | 33 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `total_size` | `CartSuggestItemModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `CartSuggestItemModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/recommended_product_model.dart` |
| `offset` | `CartSuggestItemModel` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `total_size` | `ItemModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `ItemModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `id` | `ItemModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `ItemModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `description` | `ItemModel` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `image_full_url` | `ItemModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `category_id` | `ItemModel` | 4 files | `lib/features/home/widgets/web/web_featured_categories_view_widget.dart`, `lib/features/home/widgets/views/featured_categories_view.dart` |
| `price` | `ItemModel` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `tax` | `ItemModel` | 7 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `discount` | `ItemModel` | 44 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `discount_type` | `ItemModel` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_starts` | `ItemModel` | 10 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_ends` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `store_id` | `ItemModel` | 39 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `store_name` | `ItemModel` | 17 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `zone_id` | `ItemModel` | 35 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `store_discount` | `ItemModel` | 20 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `schedule_order` | `ItemModel` | 8 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/card_design/store_card_with_distance.dart` |
| `avg_rating` | `ItemModel` | 32 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `rating_count` | `ItemModel` | 28 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `module_id` | `ItemModel` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `module_type` | `ItemModel` | 57 files | `lib/helper/taxi_helper.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `veg` | `ItemModel` | 11 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `stock` | `ItemModel` | 19 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `unit_type` | `ItemModel` | 16 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `available_date_starts` | `ItemModel` | 6 files | `lib/features/store/screens/campaign_screen.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `organic` | `ItemModel` | 3 files | `lib/common/widgets/organic_tag.dart`, `lib/features/home/widgets/views/special_offer_view.dart` |
| `maximum_cart_quantity` | `ItemModel` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/cart_count_view.dart` |
| `flash_sale` | `ItemModel` | 3 files | `lib/features/checkout/screens/checkout_screen.dart`, `lib/features/flash_sale/controllers/flash_sale_controller.dart` |
| `halal_tag_status` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `is_halal` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `is_prescription_required` | `ItemModel` | 6 files | `lib/features/cart/widgets/cart_item_widget.dart`, `lib/features/item/screens/item_details_screen.dart` |
| ... | ... | ... | *151 more required fields* |

## basicCampaignUri (`/api/v1/campaigns/basic` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `BasicCampaignModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `title` | `BasicCampaignModel` | 72 files | `lib/helper/notification_helper.dart`, `lib/common/widgets/custom_app_bar.dart` |
| `image_full_url` | `BasicCampaignModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `description` | `BasicCampaignModel` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `available_date_starts` | `BasicCampaignModel` | 5 files | `lib/features/store/screens/campaign_screen.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `available_date_ends` | `BasicCampaignModel` | 1 files | `lib/features/store/screens/campaign_screen.dart` |
| `start_time` | `BasicCampaignModel` | 8 files | `lib/features/store/screens/campaign_screen.dart`, `lib/features/store/screens/store_screen.dart` |
| `end_time` | `BasicCampaignModel` | 9 files | `lib/features/store/screens/campaign_screen.dart`, `lib/features/store/screens/store_screen.dart` |
| `total_size` | `Item` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `Item` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `id` | `Item` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `Item` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `description` | `Item` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `image_full_url` | `Item` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `category_id` | `Item` | 4 files | `lib/features/home/widgets/web/web_featured_categories_view_widget.dart`, `lib/features/home/widgets/views/featured_categories_view.dart` |
| `price` | `Item` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `tax` | `Item` | 7 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `discount` | `Item` | 44 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `discount_type` | `Item` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_starts` | `Item` | 10 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_ends` | `Item` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `store_id` | `Item` | 39 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `store_name` | `Item` | 17 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `zone_id` | `Item` | 35 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `store_discount` | `Item` | 20 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `schedule_order` | `Item` | 8 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/card_design/store_card_with_distance.dart` |
| `avg_rating` | `Item` | 32 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `rating_count` | `Item` | 28 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `module_id` | `Item` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `module_type` | `Item` | 57 files | `lib/helper/taxi_helper.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `veg` | `Item` | 11 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `stock` | `Item` | 19 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `unit_type` | `Item` | 16 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `available_date_starts` | `Item` | 6 files | `lib/features/store/screens/campaign_screen.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `organic` | `Item` | 3 files | `lib/common/widgets/organic_tag.dart`, `lib/features/home/widgets/views/special_offer_view.dart` |
| `maximum_cart_quantity` | `Item` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/cart_count_view.dart` |
| `flash_sale` | `Item` | 3 files | `lib/features/checkout/screens/checkout_screen.dart`, `lib/features/flash_sale/controllers/flash_sale_controller.dart` |
| `halal_tag_status` | `Item` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `is_halal` | `Item` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `is_prescription_required` | `Item` | 6 files | `lib/features/cart/widgets/cart_item_widget.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `nutritions_name` | `Item` | 3 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `allergies_name` | `Item` | 3 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `generic_name` | `Item` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `delivery_time` | `Item` | 5 files | `lib/common/widgets/card_design/store_card_with_distance.dart`, `lib/features/favourite/widgets/fav_store_card_widget.dart` |
| `store_open` | `Item` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `store_active` | `Item` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `type` | `Item` | 43 files | `lib/api/api_client.dart`, `lib/helper/notification_helper.dart` |
| `title` | `Item` | 72 files | `lib/helper/notification_helper.dart`, `lib/common/widgets/custom_app_bar.dart` |
| `options` | `Item` | 7 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `required` | `Item` | 4 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_text_field.dart` |
| ... | ... | ... | *2 more required fields* |

## itemCampaignUri (`/api/v1/campaigns/item` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `BasicCampaignModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `title` | `BasicCampaignModel` | 72 files | `lib/helper/notification_helper.dart`, `lib/common/widgets/custom_app_bar.dart` |
| `image_full_url` | `BasicCampaignModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `description` | `BasicCampaignModel` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `available_date_starts` | `BasicCampaignModel` | 5 files | `lib/features/store/screens/campaign_screen.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `available_date_ends` | `BasicCampaignModel` | 1 files | `lib/features/store/screens/campaign_screen.dart` |
| `start_time` | `BasicCampaignModel` | 8 files | `lib/features/store/screens/campaign_screen.dart`, `lib/features/store/screens/store_screen.dart` |
| `end_time` | `BasicCampaignModel` | 9 files | `lib/features/store/screens/campaign_screen.dart`, `lib/features/store/screens/store_screen.dart` |
| `total_size` | `Item` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `Item` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `id` | `Item` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `Item` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `description` | `Item` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `image_full_url` | `Item` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `category_id` | `Item` | 4 files | `lib/features/home/widgets/web/web_featured_categories_view_widget.dart`, `lib/features/home/widgets/views/featured_categories_view.dart` |
| `price` | `Item` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `tax` | `Item` | 7 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `discount` | `Item` | 44 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `discount_type` | `Item` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_starts` | `Item` | 10 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_ends` | `Item` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `store_id` | `Item` | 39 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `store_name` | `Item` | 17 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `zone_id` | `Item` | 35 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `store_discount` | `Item` | 20 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `schedule_order` | `Item` | 8 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/card_design/store_card_with_distance.dart` |
| `avg_rating` | `Item` | 32 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `rating_count` | `Item` | 28 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `module_id` | `Item` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `module_type` | `Item` | 57 files | `lib/helper/taxi_helper.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `veg` | `Item` | 11 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `stock` | `Item` | 19 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `unit_type` | `Item` | 16 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `available_date_starts` | `Item` | 6 files | `lib/features/store/screens/campaign_screen.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `organic` | `Item` | 3 files | `lib/common/widgets/organic_tag.dart`, `lib/features/home/widgets/views/special_offer_view.dart` |
| `maximum_cart_quantity` | `Item` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/cart_count_view.dart` |
| `flash_sale` | `Item` | 3 files | `lib/features/checkout/screens/checkout_screen.dart`, `lib/features/flash_sale/controllers/flash_sale_controller.dart` |
| `halal_tag_status` | `Item` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `is_halal` | `Item` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `is_prescription_required` | `Item` | 6 files | `lib/features/cart/widgets/cart_item_widget.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `nutritions_name` | `Item` | 3 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `allergies_name` | `Item` | 3 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `generic_name` | `Item` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `delivery_time` | `Item` | 5 files | `lib/common/widgets/card_design/store_card_with_distance.dart`, `lib/features/favourite/widgets/fav_store_card_widget.dart` |
| `store_open` | `Item` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `store_active` | `Item` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `type` | `Item` | 43 files | `lib/api/api_client.dart`, `lib/helper/notification_helper.dart` |
| `title` | `Item` | 72 files | `lib/helper/notification_helper.dart`, `lib/common/widgets/custom_app_bar.dart` |
| `options` | `Item` | 7 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `required` | `Item` | 4 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_text_field.dart` |
| ... | ... | ... | *2 more required fields* |

## basicCampaignDetailsUri (`/api/v1/campaigns/basic-campaign-details?basic_campaign_id=` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `BasicCampaignModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `title` | `BasicCampaignModel` | 72 files | `lib/helper/notification_helper.dart`, `lib/common/widgets/custom_app_bar.dart` |
| `image_full_url` | `BasicCampaignModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `description` | `BasicCampaignModel` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `available_date_starts` | `BasicCampaignModel` | 5 files | `lib/features/store/screens/campaign_screen.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `available_date_ends` | `BasicCampaignModel` | 1 files | `lib/features/store/screens/campaign_screen.dart` |
| `start_time` | `BasicCampaignModel` | 8 files | `lib/features/store/screens/campaign_screen.dart`, `lib/features/store/screens/store_screen.dart` |
| `end_time` | `BasicCampaignModel` | 9 files | `lib/features/store/screens/campaign_screen.dart`, `lib/features/store/screens/store_screen.dart` |
| `total_size` | `Item` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `Item` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `id` | `Item` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `Item` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `description` | `Item` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `image_full_url` | `Item` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `category_id` | `Item` | 4 files | `lib/features/home/widgets/web/web_featured_categories_view_widget.dart`, `lib/features/home/widgets/views/featured_categories_view.dart` |
| `price` | `Item` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `tax` | `Item` | 7 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `discount` | `Item` | 44 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `discount_type` | `Item` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_starts` | `Item` | 10 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_ends` | `Item` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `store_id` | `Item` | 39 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `store_name` | `Item` | 17 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `zone_id` | `Item` | 35 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `store_discount` | `Item` | 20 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `schedule_order` | `Item` | 8 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/card_design/store_card_with_distance.dart` |
| `avg_rating` | `Item` | 32 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `rating_count` | `Item` | 28 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `module_id` | `Item` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `module_type` | `Item` | 57 files | `lib/helper/taxi_helper.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `veg` | `Item` | 11 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `stock` | `Item` | 19 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `unit_type` | `Item` | 16 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `available_date_starts` | `Item` | 6 files | `lib/features/store/screens/campaign_screen.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `organic` | `Item` | 3 files | `lib/common/widgets/organic_tag.dart`, `lib/features/home/widgets/views/special_offer_view.dart` |
| `maximum_cart_quantity` | `Item` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/cart_count_view.dart` |
| `flash_sale` | `Item` | 3 files | `lib/features/checkout/screens/checkout_screen.dart`, `lib/features/flash_sale/controllers/flash_sale_controller.dart` |
| `halal_tag_status` | `Item` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `is_halal` | `Item` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `is_prescription_required` | `Item` | 6 files | `lib/features/cart/widgets/cart_item_widget.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `nutritions_name` | `Item` | 3 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `allergies_name` | `Item` | 3 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `generic_name` | `Item` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `delivery_time` | `Item` | 5 files | `lib/common/widgets/card_design/store_card_with_distance.dart`, `lib/features/favourite/widgets/fav_store_card_widget.dart` |
| `store_open` | `Item` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `store_active` | `Item` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `type` | `Item` | 43 files | `lib/api/api_client.dart`, `lib/helper/notification_helper.dart` |
| `title` | `Item` | 72 files | `lib/helper/notification_helper.dart`, `lib/common/widgets/custom_app_bar.dart` |
| `options` | `Item` | 7 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `required` | `Item` | 4 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_text_field.dart` |
| ... | ... | ... | *2 more required fields* |

## interestUri (`/api/v1/customer/update-interest` - `POST`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `CategoryModel` | 186 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `CategoryModel` | 125 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `parent_id` | `CategoryModel` | 2 files | `lib/features/item/domain/models/basic_medicine_model.dart`, `lib/features/search/domain/models/popular_categories_model.dart` |
| `position` | `CategoryModel` | 37 files | `lib/helper/scroll_helper.dart`, `lib/common/widgets/paginated_list_view.dart` |
| `created_at` | `CategoryModel` | 49 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `CategoryModel` | 39 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `image_full_url` | `CategoryModel` | 81 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `total_size` | `ItemModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `ItemModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `id` | `ItemModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `ItemModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `description` | `ItemModel` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `image_full_url` | `ItemModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `category_id` | `ItemModel` | 4 files | `lib/features/home/widgets/web/web_featured_categories_view_widget.dart`, `lib/features/home/widgets/views/featured_categories_view.dart` |
| `price` | `ItemModel` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `tax` | `ItemModel` | 7 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `discount` | `ItemModel` | 44 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `discount_type` | `ItemModel` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_starts` | `ItemModel` | 10 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_ends` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `store_id` | `ItemModel` | 39 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `store_name` | `ItemModel` | 17 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `zone_id` | `ItemModel` | 35 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `store_discount` | `ItemModel` | 20 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `schedule_order` | `ItemModel` | 8 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/card_design/store_card_with_distance.dart` |
| `avg_rating` | `ItemModel` | 32 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `rating_count` | `ItemModel` | 28 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `module_id` | `ItemModel` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `module_type` | `ItemModel` | 57 files | `lib/helper/taxi_helper.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `veg` | `ItemModel` | 11 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `stock` | `ItemModel` | 19 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `unit_type` | `ItemModel` | 16 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `available_date_starts` | `ItemModel` | 6 files | `lib/features/store/screens/campaign_screen.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `organic` | `ItemModel` | 3 files | `lib/common/widgets/organic_tag.dart`, `lib/features/home/widgets/views/special_offer_view.dart` |
| `maximum_cart_quantity` | `ItemModel` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/cart_count_view.dart` |
| `flash_sale` | `ItemModel` | 3 files | `lib/features/checkout/screens/checkout_screen.dart`, `lib/features/flash_sale/controllers/flash_sale_controller.dart` |
| `halal_tag_status` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `is_halal` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `is_prescription_required` | `ItemModel` | 6 files | `lib/features/cart/widgets/cart_item_widget.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `nutritions_name` | `ItemModel` | 3 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `allergies_name` | `ItemModel` | 3 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `generic_name` | `ItemModel` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `delivery_time` | `ItemModel` | 5 files | `lib/common/widgets/card_design/store_card_with_distance.dart`, `lib/features/favourite/widgets/fav_store_card_widget.dart` |
| `store_open` | `ItemModel` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `store_active` | `ItemModel` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `type` | `ItemModel` | 43 files | `lib/api/api_client.dart`, `lib/helper/notification_helper.dart` |
| `title` | `ItemModel` | 72 files | `lib/helper/notification_helper.dart`, `lib/common/widgets/custom_app_bar.dart` |
| `options` | `ItemModel` | 7 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `required` | `ItemModel` | 4 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_text_field.dart` |
| `label` | `ItemModel` | 4 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/features/cart/widgets/cart_item_widget.dart` |
| ... | ... | ... | *93 more required fields* |

## suggestedItemUri (`/api/v1/customer/suggested-items` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `total_size` | `Item` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `Item` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `id` | `Item` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `Item` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `description` | `Item` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `image_full_url` | `Item` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `category_id` | `Item` | 4 files | `lib/features/home/widgets/web/web_featured_categories_view_widget.dart`, `lib/features/home/widgets/views/featured_categories_view.dart` |
| `price` | `Item` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `tax` | `Item` | 7 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `discount` | `Item` | 44 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `discount_type` | `Item` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_starts` | `Item` | 10 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_ends` | `Item` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `store_id` | `Item` | 39 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `store_name` | `Item` | 17 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `zone_id` | `Item` | 35 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `store_discount` | `Item` | 20 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `schedule_order` | `Item` | 8 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/card_design/store_card_with_distance.dart` |
| `avg_rating` | `Item` | 32 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `rating_count` | `Item` | 28 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `module_id` | `Item` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `module_type` | `Item` | 57 files | `lib/helper/taxi_helper.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `veg` | `Item` | 11 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `stock` | `Item` | 19 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `unit_type` | `Item` | 16 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `available_date_starts` | `Item` | 6 files | `lib/features/store/screens/campaign_screen.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `organic` | `Item` | 3 files | `lib/common/widgets/organic_tag.dart`, `lib/features/home/widgets/views/special_offer_view.dart` |
| `maximum_cart_quantity` | `Item` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/cart_count_view.dart` |
| `flash_sale` | `Item` | 3 files | `lib/features/checkout/screens/checkout_screen.dart`, `lib/features/flash_sale/controllers/flash_sale_controller.dart` |
| `halal_tag_status` | `Item` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `is_halal` | `Item` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `is_prescription_required` | `Item` | 6 files | `lib/features/cart/widgets/cart_item_widget.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `nutritions_name` | `Item` | 3 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `allergies_name` | `Item` | 3 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `generic_name` | `Item` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `delivery_time` | `Item` | 5 files | `lib/common/widgets/card_design/store_card_with_distance.dart`, `lib/features/favourite/widgets/fav_store_card_widget.dart` |
| `store_open` | `Item` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `store_active` | `Item` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `type` | `Item` | 43 files | `lib/api/api_client.dart`, `lib/helper/notification_helper.dart` |
| `title` | `Item` | 72 files | `lib/helper/notification_helper.dart`, `lib/common/widgets/custom_app_bar.dart` |
| `options` | `Item` | 7 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `required` | `Item` | 4 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_text_field.dart` |
| `label` | `Item` | 4 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/features/cart/widgets/cart_item_widget.dart` |
| `isSelected` | `Item` | 12 files | `lib/common/widgets/custom_navigation_drawer.dart`, `lib/common/widgets/address_widget.dart` |
| `id` | `PopularCategoryModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `PopularCategoryModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `image` | `PopularCategoryModel` | 20 files | `lib/helper/notification_helper.dart`, `lib/helper/marker_helper.dart` |
| `parent_id` | `PopularCategoryModel` | 1 files | `lib/features/item/domain/models/basic_medicine_model.dart` |
| `position` | `PopularCategoryModel` | 36 files | `lib/helper/scroll_helper.dart`, `lib/common/widgets/paginated_list_view.dart` |
| `status` | `PopularCategoryModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| ... | ... | ... | *15 more required fields* |

## storeReviewUri (`/api/v1/stores/reviews` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `comment` | `ReviewBodyModel` | 3 files | `lib/features/review/widgets/review_dialog_widget.dart`, `lib/features/review/widgets/review_widget.dart` |
| `order_id` | `ReviewBodyModel` | 23 files | `lib/helper/notification_helper.dart`, `lib/helper/splash_route_helper.dart` |
| `rating` | `ReviewBodyModel` | 6 files | `lib/common/widgets/rating_bar.dart`, `lib/features/review/widgets/review_dialog_widget.dart` |
| `id` | `ReviewModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `comment` | `ReviewModel` | 2 files | `lib/features/review/widgets/review_dialog_widget.dart`, `lib/features/review/widgets/review_widget.dart` |
| `rating` | `ReviewModel` | 5 files | `lib/common/widgets/rating_bar.dart`, `lib/features/review/widgets/review_dialog_widget.dart` |
| `item_name` | `ReviewModel` | 3 files | `lib/features/review/widgets/review_dialog_widget.dart`, `lib/features/review/widgets/review_widget.dart` |
| `item_image_full_url` | `ReviewModel` | 2 files | `lib/features/review/widgets/review_dialog_widget.dart`, `lib/features/review/widgets/review_widget.dart` |
| `customer_name` | `ReviewModel` | 2 files | `lib/features/review/widgets/review_dialog_widget.dart`, `lib/features/review/widgets/review_widget.dart` |
| `created_at` | `ReviewModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `ReviewModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `reply` | `ReviewModel` | 1 files | `lib/features/review/widgets/review_widget.dart` |
| `item` | `ReviewModel` | 42 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |

## distanceMatrixUri (`/api/v1/config/distance-api` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `OfflineMethodModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `method_name` | `OfflineMethodModel` | 3 files | `lib/features/checkout/widgets/payment_section.dart`, `lib/features/payment/widgets/offline_payment_button.dart` |
| `status` | `OfflineMethodModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `OfflineMethodModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `OfflineMethodModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `input_name` | `OfflineMethodModel` | 3 files | `lib/features/payment/screens/offline_payment_screen.dart`, `lib/features/order/widgets/order_info_widget.dart` |
| `input_data` | `OfflineMethodModel` | 3 files | `lib/features/payment/screens/offline_payment_screen.dart`, `lib/features/order/widgets/order_info_widget.dart` |
| `customer_input` | `OfflineMethodModel` | 1 files | `lib/features/payment/screens/offline_payment_screen.dart` |
| `customer_placeholder` | `OfflineMethodModel` | 1 files | `lib/features/payment/screens/offline_payment_screen.dart` |
| `is_required` | `OfflineMethodModel` | 1 files | `lib/features/payment/screens/offline_payment_screen.dart` |
| `order_type` | `PlaceOrderBodyModel` | 19 files | `lib/features/cart/widgets/delivery_option_button_widget.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `payment_method` | `PlaceOrderBodyModel` | 8 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/order_successfull_dialog.dart` |
| `order_note` | `PlaceOrderBodyModel` | 2 files | `lib/features/order/widgets/order_info_widget.dart`, `lib/features/order/domain/models/order_model.dart` |
| `coupon_code` | `PlaceOrderBodyModel` | 1 files | `lib/features/order/domain/models/order_model.dart` |
| `store_id` | `PlaceOrderBodyModel` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `schedule_at` | `PlaceOrderBodyModel` | 4 files | `lib/features/order/screens/guest_track_order_screen.dart`, `lib/features/order/widgets/order_banner_view_widget.dart` |
| `address` | `PlaceOrderBodyModel` | 45 files | `lib/common/widgets/no_data_screen.dart`, `lib/common/widgets/footer_view.dart` |
| `receiver_details` | `PlaceOrderBodyModel` | 6 files | `lib/features/order/screens/order_tracking_screen.dart`, `lib/features/order/widgets/traking_map_widget.dart` |
| `latitude` | `PlaceOrderBodyModel` | 48 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `longitude` | `PlaceOrderBodyModel` | 48 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `contact_person_name` | `PlaceOrderBodyModel` | 15 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `contact_person_number` | `PlaceOrderBodyModel` | 17 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/order_successful_screen.dart` |
| `address_type` | `PlaceOrderBodyModel` | 17 files | `lib/common/widgets/address_widget.dart`, `lib/common/widgets/web_menu_bar.dart` |
| `charge_payer` | `PlaceOrderBodyModel` | 2 files | `lib/features/order/widgets/order_info_widget.dart`, `lib/features/order/domain/models/order_model.dart` |
| `road` | `PlaceOrderBodyModel` | 10 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `apartment` | `PlaceOrderBodyModel` | 12 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `floor` | `PlaceOrderBodyModel` | 16 files | `lib/helper/price_converter.dart`, `lib/helper/date_converter.dart` |
| `dm_tips` | `PlaceOrderBodyModel` | 3 files | `lib/features/order/screens/order_details_screen.dart`, `lib/features/order/widgets/order_calcuation_widget.dart` |
| `unavailable_item_note` | `PlaceOrderBodyModel` | 2 files | `lib/features/order/widgets/order_info_widget.dart`, `lib/features/order/domain/models/order_model.dart` |
| `delivery_instruction` | `PlaceOrderBodyModel` | 2 files | `lib/features/order/widgets/order_info_widget.dart`, `lib/features/order/domain/models/order_model.dart` |
| `cutlery` | `PlaceOrderBodyModel` | 4 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/order/widgets/order_info_widget.dart` |
| `guest_id` | `PlaceOrderBodyModel` | 11 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/payment_failed_dialog.dart` |
| `extra_packaging_amount` | `PlaceOrderBodyModel` | 7 files | `lib/features/cart/widgets/extra_packaging_widget.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `password` | `PlaceOrderBodyModel` | 7 files | `lib/features/profile/domain/repositories/profile_repository.dart`, `lib/features/verification/screens/new_pass_screen.dart` |
| `item_id` | `PlaceOrderBodyModel` | 5 files | `lib/features/cart/controllers/cart_controller.dart`, `lib/features/cart/domain/models/online_cart_model.dart` |
| `item_campaign_id` | `PlaceOrderBodyModel` | 3 files | `lib/features/order/screens/order_details_screen.dart`, `lib/features/order/widgets/order_info_widget.dart` |
| `price` | `PlaceOrderBodyModel` | 32 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `variant` | `PlaceOrderBodyModel` | 1 files | `lib/features/order/domain/models/order_details_model.dart` |
| `quantity` | `PlaceOrderBodyModel` | 17 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/cart_count_view.dart` |
| `add_on_ids` | `PlaceOrderBodyModel` | 5 files | `lib/features/cart/widgets/cart_item_widget.dart`, `lib/features/cart/domain/services/cart_service.dart` |
| `add_on_qtys` | `PlaceOrderBodyModel` | 2 files | `lib/features/cart/domain/services/cart_service.dart`, `lib/features/cart/domain/models/online_cart_model.dart` |
| `model` | `PlaceOrderBodyModel` | 1 files | `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart` |
| `item_type` | `PlaceOrderBodyModel` | 1 files | `lib/features/cart/domain/models/online_cart_model.dart` |
| `name` | `PlaceOrderBodyModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `values` | `PlaceOrderBodyModel` | 4 files | `lib/flavour.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `label` | `PlaceOrderBodyModel` | 6 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/features/favourite/widgets/fav_store_card_widget.dart` |

## searchLocationUri (`/api/v1/config/place-api-autocomplete` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `result` | `Location` | 1 files | `lib/features/parcel/controllers/parcel_controller.dart` |
| `status` | `Location` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `formatted_address` | `Location` | 1 files | `lib/features/location/domain/repositories/location_repository.dart` |
| `geometry` | `Location` | 1 files | `lib/features/parcel/controllers/parcel_controller.dart` |
| `icon` | `Location` | 31 files | `lib/common/widgets/cancellation_dialog.dart`, `lib/common/widgets/menu_drawer.dart` |
| `name` | `Location` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `place_id` | `Location` | 3 files | `lib/features/location/screens/web_landing_page.dart`, `lib/features/location/widgets/location_search_dialog_widget.dart` |
| `reference` | `Location` | 3 files | `lib/common/widgets/history_item_widget.dart`, `lib/common/models/transaction_model.dart` |
| `types` | `Location` | 1 files | `lib/features/location/domain/models/prediction_model.dart` |
| `url` | `Location` | 7 files | `lib/common/widgets/footer_view.dart`, `lib/features/upload_doc/upload_doc_screen.dart` |
| `location` | `Location` | 11 files | `lib/common/widgets/menu_drawer.dart`, `lib/features/wallet/domain/repositories/wallet_repository.dart` |
| `lat` | `Location` | 14 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/location/screens/pick_map_screen.dart` |
| `lng` | `Location` | 14 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/location/screens/pick_map_screen.dart` |
| `northeast` | `Location` | 3 files | `lib/features/location/screens/map_screen.dart`, `lib/features/order/screens/order_tracking_screen.dart` |
| `southwest` | `Location` | 3 files | `lib/features/location/screens/map_screen.dart`, `lib/features/order/screens/order_tracking_screen.dart` |
| `height` | `Location` | 65 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/no_data_screen.dart` |
| `width` | `Location` | 112 files | `lib/util/dimensions.dart`, `lib/helper/responsive_helper.dart` |
| `id` | `ZoneData` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `status` | `ZoneData` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `cash_on_delivery` | `ZoneData` | 8 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `digital_payment` | `ZoneData` | 8 files | `lib/features/wallet/widgets/wallet_card_widget.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `offline_payment` | `ZoneData` | 7 files | `lib/features/checkout/screens/checkout_screen.dart`, `lib/features/checkout/widgets/offline_success_dialog.dart` |
| `increased_delivery_fee` | `ZoneData` | 4 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `increased_delivery_fee_status` | `ZoneData` | 5 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `increase_delivery_charge_message` | `ZoneData` | 1 files | `lib/features/home/widgets/bad_weather_widget.dart` |
| `module_name` | `ZoneData` | 12 files | `lib/common/widgets/custom_navigation_drawer.dart`, `lib/common/widgets/card_design/store_card_with_distance.dart` |
| `module_type` | `ZoneData` | 57 files | `lib/helper/taxi_helper.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `thumbnail` | `ZoneData` | 4 files | `lib/features/item/domain/models/basic_medicine_model.dart`, `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart` |
| `stores_count` | `ZoneData` | 5 files | `lib/features/home/widgets/banner_view.dart`, `lib/common/models/module_model.dart` |
| `created_at` | `ZoneData` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `ZoneData` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `icon` | `ZoneData` | 31 files | `lib/common/widgets/cancellation_dialog.dart`, `lib/common/widgets/menu_drawer.dart` |
| `theme_id` | `ZoneData` | 5 files | `lib/features/home/widgets/banner_view.dart`, `lib/common/models/module_model.dart` |
| `description` | `ZoneData` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `all_zone_service` | `ZoneData` | 3 files | `lib/features/item/domain/models/basic_medicine_model.dart`, `lib/features/flash_sale/domain/models/product_flash_sale.dart` |
| `pivot` | `ZoneData` | 10 files | `lib/helper/free_delivery_helper.dart`, `lib/features/store/controllers/store_controller.dart` |
| `zone_id` | `ZoneData` | 35 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `module_id` | `ZoneData` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `per_km_shipping_charge` | `ZoneData` | 8 files | `lib/helper/free_delivery_helper.dart`, `lib/features/store/screens/store_screen.dart` |
| `minimum_shipping_charge` | `ZoneData` | 8 files | `lib/helper/free_delivery_helper.dart`, `lib/features/store/screens/store_screen.dart` |
| `maximum_cod_order_amount` | `ZoneData` | 7 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `id` | `ZoneResponseModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `status` | `ZoneResponseModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `cash_on_delivery` | `ZoneResponseModel` | 8 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `digital_payment` | `ZoneResponseModel` | 8 files | `lib/features/wallet/widgets/wallet_card_widget.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `offline_payment` | `ZoneResponseModel` | 7 files | `lib/features/checkout/screens/checkout_screen.dart`, `lib/features/checkout/widgets/offline_success_dialog.dart` |
| `increased_delivery_fee` | `ZoneResponseModel` | 4 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `increased_delivery_fee_status` | `ZoneResponseModel` | 5 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `increase_delivery_charge_message` | `ZoneResponseModel` | 1 files | `lib/features/home/widgets/bad_weather_widget.dart` |
| `module_name` | `ZoneResponseModel` | 12 files | `lib/common/widgets/custom_navigation_drawer.dart`, `lib/common/widgets/card_design/store_card_with_distance.dart` |
| ... | ... | ... | *15 more required fields* |

## placeDetailsUri (`/api/v1/config/place-api-details` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `total_size` | `Data` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `Data` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `offset` | `Data` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `id` | `Data` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `message` | `Data` | 48 files | `lib/api/curl_logger_interceptor.dart`, `lib/api/api_client.dart` |
| `translationable_type` | `Data` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/item/domain/models/common_condition_model.dart` |
| `translationable_id` | `Data` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/item/domain/models/common_condition_model.dart` |
| `locale` | `Data` | 35 files | `lib/main.dart`, `lib/main_dev.dart` |
| `key` | `Data` | 427 files | `lib/main.dart`, `lib/main_dev.dart` |
| `value` | `Data` | 36 files | `lib/local/cache_response.g.dart`, `lib/api/curl_logger_interceptor.dart` |
| `created_at` | `Data` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `Data` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `result` | `Location` | 1 files | `lib/features/parcel/controllers/parcel_controller.dart` |
| `status` | `Location` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `formatted_address` | `Location` | 1 files | `lib/features/location/domain/repositories/location_repository.dart` |
| `geometry` | `Location` | 1 files | `lib/features/parcel/controllers/parcel_controller.dart` |
| `icon` | `Location` | 31 files | `lib/common/widgets/cancellation_dialog.dart`, `lib/common/widgets/menu_drawer.dart` |
| `name` | `Location` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `place_id` | `Location` | 3 files | `lib/features/location/screens/web_landing_page.dart`, `lib/features/location/widgets/location_search_dialog_widget.dart` |
| `reference` | `Location` | 3 files | `lib/common/widgets/history_item_widget.dart`, `lib/common/models/transaction_model.dart` |
| `types` | `Location` | 1 files | `lib/features/location/domain/models/prediction_model.dart` |
| `url` | `Location` | 7 files | `lib/common/widgets/footer_view.dart`, `lib/features/upload_doc/upload_doc_screen.dart` |
| `location` | `Location` | 11 files | `lib/common/widgets/menu_drawer.dart`, `lib/features/wallet/domain/repositories/wallet_repository.dart` |
| `lat` | `Location` | 14 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/location/screens/pick_map_screen.dart` |
| `lng` | `Location` | 14 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/location/screens/pick_map_screen.dart` |
| `northeast` | `Location` | 3 files | `lib/features/location/screens/map_screen.dart`, `lib/features/order/screens/order_tracking_screen.dart` |
| `southwest` | `Location` | 3 files | `lib/features/location/screens/map_screen.dart`, `lib/features/order/screens/order_tracking_screen.dart` |
| `height` | `Location` | 65 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/no_data_screen.dart` |
| `width` | `Location` | 112 files | `lib/util/dimensions.dart`, `lib/helper/responsive_helper.dart` |
| `id` | `ParcelCategoryModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `image_full_url` | `ParcelCategoryModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `name` | `ParcelCategoryModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `description` | `ParcelCategoryModel` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `created_at` | `ParcelCategoryModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `ParcelCategoryModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `parcel_per_km_shipping_charge` | `ParcelCategoryModel` | 2 files | `lib/features/parcel/screens/parcel_request_screen.dart`, `lib/common/models/config_model.dart` |
| `parcel_minimum_shipping_charge` | `ParcelCategoryModel` | 2 files | `lib/features/parcel/screens/parcel_request_screen.dart`, `lib/common/models/config_model.dart` |
| `total_size` | `ParcelInstructionModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `ParcelInstructionModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `offset` | `ParcelInstructionModel` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `id` | `ParcelInstructionModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `instruction` | `ParcelInstructionModel` | 2 files | `lib/features/parcel/screens/parcel_request_screen.dart`, `lib/features/parcel/widgets/delivery_instruction_bottom_sheet_widget.dart` |
| `status` | `ParcelInstructionModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `ParcelInstructionModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `ParcelInstructionModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `translationable_type` | `ParcelInstructionModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/item/domain/models/common_condition_model.dart` |
| `translationable_id` | `ParcelInstructionModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/item/domain/models/common_condition_model.dart` |
| `locale` | `ParcelInstructionModel` | 35 files | `lib/main.dart`, `lib/main_dev.dart` |
| `key` | `ParcelInstructionModel` | 427 files | `lib/main.dart`, `lib/main_dev.dart` |
| `value` | `ParcelInstructionModel` | 36 files | `lib/local/cache_response.g.dart`, `lib/api/curl_logger_interceptor.dart` |
| ... | ... | ... | *76 more required fields* |

## geocodeUri (`/api/v1/config/geocode-api` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `result` | `Location` | 1 files | `lib/features/parcel/controllers/parcel_controller.dart` |
| `status` | `Location` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `formatted_address` | `Location` | 1 files | `lib/features/location/domain/repositories/location_repository.dart` |
| `geometry` | `Location` | 1 files | `lib/features/parcel/controllers/parcel_controller.dart` |
| `icon` | `Location` | 31 files | `lib/common/widgets/cancellation_dialog.dart`, `lib/common/widgets/menu_drawer.dart` |
| `name` | `Location` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `place_id` | `Location` | 3 files | `lib/features/location/screens/web_landing_page.dart`, `lib/features/location/widgets/location_search_dialog_widget.dart` |
| `reference` | `Location` | 3 files | `lib/common/widgets/history_item_widget.dart`, `lib/common/models/transaction_model.dart` |
| `types` | `Location` | 1 files | `lib/features/location/domain/models/prediction_model.dart` |
| `url` | `Location` | 7 files | `lib/common/widgets/footer_view.dart`, `lib/features/upload_doc/upload_doc_screen.dart` |
| `location` | `Location` | 11 files | `lib/common/widgets/menu_drawer.dart`, `lib/features/wallet/domain/repositories/wallet_repository.dart` |
| `lat` | `Location` | 14 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/location/screens/pick_map_screen.dart` |
| `lng` | `Location` | 14 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/location/screens/pick_map_screen.dart` |
| `northeast` | `Location` | 3 files | `lib/features/location/screens/map_screen.dart`, `lib/features/order/screens/order_tracking_screen.dart` |
| `southwest` | `Location` | 3 files | `lib/features/location/screens/map_screen.dart`, `lib/features/order/screens/order_tracking_screen.dart` |
| `height` | `Location` | 65 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/no_data_screen.dart` |
| `width` | `Location` | 112 files | `lib/util/dimensions.dart`, `lib/helper/responsive_helper.dart` |
| `id` | `ZoneData` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `status` | `ZoneData` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `cash_on_delivery` | `ZoneData` | 8 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `digital_payment` | `ZoneData` | 8 files | `lib/features/wallet/widgets/wallet_card_widget.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `offline_payment` | `ZoneData` | 7 files | `lib/features/checkout/screens/checkout_screen.dart`, `lib/features/checkout/widgets/offline_success_dialog.dart` |
| `increased_delivery_fee` | `ZoneData` | 4 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `increased_delivery_fee_status` | `ZoneData` | 5 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `increase_delivery_charge_message` | `ZoneData` | 1 files | `lib/features/home/widgets/bad_weather_widget.dart` |
| `module_name` | `ZoneData` | 12 files | `lib/common/widgets/custom_navigation_drawer.dart`, `lib/common/widgets/card_design/store_card_with_distance.dart` |
| `module_type` | `ZoneData` | 57 files | `lib/helper/taxi_helper.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `thumbnail` | `ZoneData` | 4 files | `lib/features/item/domain/models/basic_medicine_model.dart`, `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart` |
| `stores_count` | `ZoneData` | 5 files | `lib/features/home/widgets/banner_view.dart`, `lib/common/models/module_model.dart` |
| `created_at` | `ZoneData` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `ZoneData` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `icon` | `ZoneData` | 31 files | `lib/common/widgets/cancellation_dialog.dart`, `lib/common/widgets/menu_drawer.dart` |
| `theme_id` | `ZoneData` | 5 files | `lib/features/home/widgets/banner_view.dart`, `lib/common/models/module_model.dart` |
| `description` | `ZoneData` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `all_zone_service` | `ZoneData` | 3 files | `lib/features/item/domain/models/basic_medicine_model.dart`, `lib/features/flash_sale/domain/models/product_flash_sale.dart` |
| `pivot` | `ZoneData` | 10 files | `lib/helper/free_delivery_helper.dart`, `lib/features/store/controllers/store_controller.dart` |
| `zone_id` | `ZoneData` | 35 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `module_id` | `ZoneData` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `per_km_shipping_charge` | `ZoneData` | 8 files | `lib/helper/free_delivery_helper.dart`, `lib/features/store/screens/store_screen.dart` |
| `minimum_shipping_charge` | `ZoneData` | 8 files | `lib/helper/free_delivery_helper.dart`, `lib/features/store/screens/store_screen.dart` |
| `maximum_cod_order_amount` | `ZoneData` | 7 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `id` | `ZoneResponseModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `status` | `ZoneResponseModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `cash_on_delivery` | `ZoneResponseModel` | 8 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `digital_payment` | `ZoneResponseModel` | 8 files | `lib/features/wallet/widgets/wallet_card_widget.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `offline_payment` | `ZoneResponseModel` | 7 files | `lib/features/checkout/screens/checkout_screen.dart`, `lib/features/checkout/widgets/offline_success_dialog.dart` |
| `increased_delivery_fee` | `ZoneResponseModel` | 4 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `increased_delivery_fee_status` | `ZoneResponseModel` | 5 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `increase_delivery_charge_message` | `ZoneResponseModel` | 1 files | `lib/features/home/widgets/bad_weather_widget.dart` |
| `module_name` | `ZoneResponseModel` | 12 files | `lib/common/widgets/custom_navigation_drawer.dart`, `lib/common/widgets/card_design/store_card_with_distance.dart` |
| ... | ... | ... | *15 more required fields* |

## socialLoginUri (`/api/v1/auth/social-login` - `POST`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `AddressModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `address_type` | `AddressModel` | 16 files | `lib/common/widgets/address_widget.dart`, `lib/common/widgets/web_menu_bar.dart` |
| `contact_person_number` | `AddressModel` | 16 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/order_successful_screen.dart` |
| `address` | `AddressModel` | 44 files | `lib/common/widgets/no_data_screen.dart`, `lib/common/widgets/footer_view.dart` |
| `additional_address` | `AddressModel` | 3 files | `lib/features/parcel/screens/parcel_location_screen.dart`, `lib/features/parcel/widgets/receiver_details_botton_sheet_widget.dart` |
| `latitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `longitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `zone_ids` | `AddressModel` | 30 files | `lib/main.dart`, `lib/main_dev.dart` |
| `_method` | `AddressModel` | 5 files | `lib/api/curl_logger_interceptor.dart`, `lib/features/payment/controllers/dhamen_controller.dart` |
| `contact_person_name` | `AddressModel` | 14 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `road` | `AddressModel` | 9 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `house` | `AddressModel` | 11 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `floor` | `AddressModel` | 15 files | `lib/helper/price_converter.dart`, `lib/helper/date_converter.dart` |
| `area_ids` | `AddressModel` | 6 files | `lib/api/api_client.dart`, `lib/features/store/domain/repositories/store_repository.dart` |
| `contact_person_email` | `AddressModel` | 33 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `f_name` | `SignUpBodyModel` | 23 files | `lib/features/menu/screens/menu_screen.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `l_name` | `SignUpBodyModel` | 23 files | `lib/features/menu/screens/menu_screen.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `phone` | `SignUpBodyModel` | 45 files | `lib/helper/custom_validator.dart`, `lib/common/widgets/my_text_field.dart` |
| `email` | `SignUpBodyModel` | 35 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `password` | `SignUpBodyModel` | 6 files | `lib/features/profile/domain/repositories/profile_repository.dart`, `lib/features/verification/screens/new_pass_screen.dart` |
| `ref_code` | `SignUpBodyModel` | 2 files | `lib/features/refer_and_earn/screens/refer_and_earn_screen.dart`, `lib/features/profile/domain/models/userinfo_model.dart` |
| `cm_firebase_token` | `SignUpBodyModel` | 1 files | `lib/features/auth/domain/models/social_log_in_body.dart` |
| `guest_id` | `SignUpBodyModel` | 10 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/payment_failed_dialog.dart` |
| `name` | `SignUpBodyModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `email` | `SocialLogInBody` | 35 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `token` | `SocialLogInBody` | 17 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `medium` | `SocialLogInBody` | 2 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/checkout/controllers/checkout_controller.dart` |
| `phone` | `SocialLogInBody` | 45 files | `lib/helper/custom_validator.dart`, `lib/common/widgets/my_text_field.dart` |
| `cm_firebase_token` | `SocialLogInBody` | 1 files | `lib/features/auth/domain/models/signup_body_model.dart` |
| `access_token` | `SocialLogInBody` | 1 files | `lib/features/auth/widgets/social_login_widget.dart` |
| `login_type` | `SocialLogInBody` | 6 files | `lib/features/verification/screens/verification_screen.dart`, `lib/features/auth/screens/new_user_setup_screen.dart` |
| `verified` | `SocialLogInBody` | 1 files | `lib/features/auth/widgets/sign_in/existing_user_bottom_sheet.dart` |
| `guest_id` | `SocialLogInBody` | 10 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/payment_failed_dialog.dart` |
| `platform` | `SocialLogInBody` | 1 files | `lib/features/upload_doc/controller/upload_doc_controller.dart` |

## updateZoneUri (`/api/v1/customer/update-zone` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `AddressModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `address_type` | `AddressModel` | 16 files | `lib/common/widgets/address_widget.dart`, `lib/common/widgets/web_menu_bar.dart` |
| `contact_person_number` | `AddressModel` | 16 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/order_successful_screen.dart` |
| `address` | `AddressModel` | 44 files | `lib/common/widgets/no_data_screen.dart`, `lib/common/widgets/footer_view.dart` |
| `additional_address` | `AddressModel` | 3 files | `lib/features/parcel/screens/parcel_location_screen.dart`, `lib/features/parcel/widgets/receiver_details_botton_sheet_widget.dart` |
| `latitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `longitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `zone_ids` | `AddressModel` | 30 files | `lib/main.dart`, `lib/main_dev.dart` |
| `_method` | `AddressModel` | 5 files | `lib/api/curl_logger_interceptor.dart`, `lib/features/payment/controllers/dhamen_controller.dart` |
| `contact_person_name` | `AddressModel` | 14 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `road` | `AddressModel` | 9 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `house` | `AddressModel` | 11 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `floor` | `AddressModel` | 15 files | `lib/helper/price_converter.dart`, `lib/helper/date_converter.dart` |
| `area_ids` | `AddressModel` | 6 files | `lib/api/api_client.dart`, `lib/features/store/domain/repositories/store_repository.dart` |
| `contact_person_email` | `AddressModel` | 33 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `f_name` | `SignUpBodyModel` | 23 files | `lib/features/menu/screens/menu_screen.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `l_name` | `SignUpBodyModel` | 23 files | `lib/features/menu/screens/menu_screen.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `phone` | `SignUpBodyModel` | 45 files | `lib/helper/custom_validator.dart`, `lib/common/widgets/my_text_field.dart` |
| `email` | `SignUpBodyModel` | 35 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `password` | `SignUpBodyModel` | 6 files | `lib/features/profile/domain/repositories/profile_repository.dart`, `lib/features/verification/screens/new_pass_screen.dart` |
| `ref_code` | `SignUpBodyModel` | 2 files | `lib/features/refer_and_earn/screens/refer_and_earn_screen.dart`, `lib/features/profile/domain/models/userinfo_model.dart` |
| `cm_firebase_token` | `SignUpBodyModel` | 1 files | `lib/features/auth/domain/models/social_log_in_body.dart` |
| `guest_id` | `SignUpBodyModel` | 10 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/payment_failed_dialog.dart` |
| `name` | `SignUpBodyModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `email` | `SocialLogInBody` | 35 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `token` | `SocialLogInBody` | 17 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `medium` | `SocialLogInBody` | 2 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/checkout/controllers/checkout_controller.dart` |
| `phone` | `SocialLogInBody` | 45 files | `lib/helper/custom_validator.dart`, `lib/common/widgets/my_text_field.dart` |
| `cm_firebase_token` | `SocialLogInBody` | 1 files | `lib/features/auth/domain/models/signup_body_model.dart` |
| `access_token` | `SocialLogInBody` | 1 files | `lib/features/auth/widgets/social_login_widget.dart` |
| `login_type` | `SocialLogInBody` | 6 files | `lib/features/verification/screens/verification_screen.dart`, `lib/features/auth/screens/new_user_setup_screen.dart` |
| `verified` | `SocialLogInBody` | 1 files | `lib/features/auth/widgets/sign_in/existing_user_bottom_sheet.dart` |
| `guest_id` | `SocialLogInBody` | 10 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/payment_failed_dialog.dart` |
| `platform` | `SocialLogInBody` | 1 files | `lib/features/upload_doc/controller/upload_doc_controller.dart` |

## moduleUri (`/api/v1/module` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `AddressModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `address_type` | `AddressModel` | 16 files | `lib/common/widgets/address_widget.dart`, `lib/common/widgets/web_menu_bar.dart` |
| `contact_person_number` | `AddressModel` | 16 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/order_successful_screen.dart` |
| `address` | `AddressModel` | 44 files | `lib/common/widgets/no_data_screen.dart`, `lib/common/widgets/footer_view.dart` |
| `additional_address` | `AddressModel` | 3 files | `lib/features/parcel/screens/parcel_location_screen.dart`, `lib/features/parcel/widgets/receiver_details_botton_sheet_widget.dart` |
| `latitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `longitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `zone_ids` | `AddressModel` | 30 files | `lib/main.dart`, `lib/main_dev.dart` |
| `_method` | `AddressModel` | 5 files | `lib/api/curl_logger_interceptor.dart`, `lib/features/payment/controllers/dhamen_controller.dart` |
| `contact_person_name` | `AddressModel` | 14 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `road` | `AddressModel` | 9 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `house` | `AddressModel` | 11 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `floor` | `AddressModel` | 15 files | `lib/helper/price_converter.dart`, `lib/helper/date_converter.dart` |
| `area_ids` | `AddressModel` | 6 files | `lib/api/api_client.dart`, `lib/features/store/domain/repositories/store_repository.dart` |
| `contact_person_email` | `AddressModel` | 33 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `f_name` | `DeliveryManBody` | 23 files | `lib/features/menu/screens/menu_screen.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `l_name` | `DeliveryManBody` | 23 files | `lib/features/menu/screens/menu_screen.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `phone` | `DeliveryManBody` | 45 files | `lib/helper/custom_validator.dart`, `lib/common/widgets/my_text_field.dart` |
| `email` | `DeliveryManBody` | 35 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `password` | `DeliveryManBody` | 6 files | `lib/features/profile/domain/repositories/profile_repository.dart`, `lib/features/verification/screens/new_pass_screen.dart` |
| `zone_id` | `DeliveryManBody` | 35 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `vehicle_id` | `DeliveryManBody` | 1 files | `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart` |
| `id` | `DeliveryManVehicleModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `type` | `DeliveryManVehicleModel` | 43 files | `lib/api/api_client.dart`, `lib/helper/notification_helper.dart` |
| `fixed_header_title` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `fixed_header_sub_title` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `fixed_header_image_full_url` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `fixed_module_title` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `fixed_module_sub_title` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `fixed_location_title` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `join_seller_title` | `LandingModel` | 1 files | `lib/features/location/widgets/registration_card_widget.dart` |
| `join_seller_sub_title` | `LandingModel` | 1 files | `lib/features/location/widgets/registration_card_widget.dart` |
| `join_seller_button_name` | `LandingModel` | 1 files | `lib/features/location/widgets/registration_card_widget.dart` |
| `join_delivery_man_title` | `LandingModel` | 1 files | `lib/features/location/widgets/registration_card_widget.dart` |
| `join_delivery_man_sub_title` | `LandingModel` | 1 files | `lib/features/location/widgets/registration_card_widget.dart` |
| `join_delivery_man_button_name` | `LandingModel` | 1 files | `lib/features/location/widgets/registration_card_widget.dart` |
| `download_user_app_title` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `download_user_app_sub_title` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `download_user_app_image_full_url` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `download_user_app_links` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `available_zone_status` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `available_zone_title` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `available_zone_short_description` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `available_zone_image_full_url` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `join_seller_status` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `join_delivery_man_status` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `id` | `LandingModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `title` | `LandingModel` | 72 files | `lib/helper/notification_helper.dart`, `lib/common/widgets/custom_app_bar.dart` |
| `image_full_url` | `LandingModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `status` | `LandingModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| ... | ... | ... | *38 more required fields* |

## parcelCategoryUri (`/api/v1/parcel-category` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `total_size` | `Data` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `Data` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `offset` | `Data` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `id` | `Data` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `message` | `Data` | 48 files | `lib/api/curl_logger_interceptor.dart`, `lib/api/api_client.dart` |
| `translationable_type` | `Data` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/item/domain/models/common_condition_model.dart` |
| `translationable_id` | `Data` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/item/domain/models/common_condition_model.dart` |
| `locale` | `Data` | 35 files | `lib/main.dart`, `lib/main_dev.dart` |
| `key` | `Data` | 427 files | `lib/main.dart`, `lib/main_dev.dart` |
| `value` | `Data` | 36 files | `lib/local/cache_response.g.dart`, `lib/api/curl_logger_interceptor.dart` |
| `created_at` | `Data` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `Data` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `id` | `ParcelCategoryModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `image_full_url` | `ParcelCategoryModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `name` | `ParcelCategoryModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `description` | `ParcelCategoryModel` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `created_at` | `ParcelCategoryModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `ParcelCategoryModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `parcel_per_km_shipping_charge` | `ParcelCategoryModel` | 2 files | `lib/features/parcel/screens/parcel_request_screen.dart`, `lib/common/models/config_model.dart` |
| `parcel_minimum_shipping_charge` | `ParcelCategoryModel` | 2 files | `lib/features/parcel/screens/parcel_request_screen.dart`, `lib/common/models/config_model.dart` |
| `total_size` | `ParcelInstructionModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `ParcelInstructionModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `offset` | `ParcelInstructionModel` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `id` | `ParcelInstructionModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `instruction` | `ParcelInstructionModel` | 2 files | `lib/features/parcel/screens/parcel_request_screen.dart`, `lib/features/parcel/widgets/delivery_instruction_bottom_sheet_widget.dart` |
| `status` | `ParcelInstructionModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `ParcelInstructionModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `ParcelInstructionModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `translationable_type` | `ParcelInstructionModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/item/domain/models/common_condition_model.dart` |
| `translationable_id` | `ParcelInstructionModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/item/domain/models/common_condition_model.dart` |
| `locale` | `ParcelInstructionModel` | 35 files | `lib/main.dart`, `lib/main_dev.dart` |
| `key` | `ParcelInstructionModel` | 427 files | `lib/main.dart`, `lib/main_dev.dart` |
| `value` | `ParcelInstructionModel` | 36 files | `lib/local/cache_response.g.dart`, `lib/api/curl_logger_interceptor.dart` |
| `banner_type` | `VideoContentModel` | 1 files | `lib/features/parcel/screens/parcel_category_screen.dart` |
| `banner_video` | `VideoContentModel` | 1 files | `lib/features/parcel/screens/parcel_category_screen.dart` |
| `banner_image_full_url` | `VideoContentModel` | 1 files | `lib/features/parcel/screens/parcel_category_screen.dart` |
| `banner_video_content_full_url` | `VideoContentModel` | 1 files | `lib/features/parcel/screens/parcel_category_screen.dart` |
| `id` | `VideoContentModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `module_id` | `VideoContentModel` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `key` | `VideoContentModel` | 427 files | `lib/main.dart`, `lib/main_dev.dart` |
| `value` | `VideoContentModel` | 36 files | `lib/local/cache_response.g.dart`, `lib/api/curl_logger_interceptor.dart` |
| `type` | `VideoContentModel` | 43 files | `lib/api/api_client.dart`, `lib/helper/notification_helper.dart` |
| `status` | `VideoContentModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `VideoContentModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `VideoContentModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `translationable_type` | `VideoContentModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/item/domain/models/common_condition_model.dart` |
| `translationable_id` | `VideoContentModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/item/domain/models/common_condition_model.dart` |
| `locale` | `VideoContentModel` | 35 files | `lib/main.dart`, `lib/main_dev.dart` |
| `id` | `WhyChooseModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `module_id` | `WhyChooseModel` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| ... | ... | ... | *11 more required fields* |

## subscriptionUri (`/api/v1/newsletter/subscribe` - `POST`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `AddressModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `address_type` | `AddressModel` | 16 files | `lib/common/widgets/address_widget.dart`, `lib/common/widgets/web_menu_bar.dart` |
| `contact_person_number` | `AddressModel` | 16 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/order_successful_screen.dart` |
| `address` | `AddressModel` | 44 files | `lib/common/widgets/no_data_screen.dart`, `lib/common/widgets/footer_view.dart` |
| `additional_address` | `AddressModel` | 3 files | `lib/features/parcel/screens/parcel_location_screen.dart`, `lib/features/parcel/widgets/receiver_details_botton_sheet_widget.dart` |
| `latitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `longitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `zone_ids` | `AddressModel` | 30 files | `lib/main.dart`, `lib/main_dev.dart` |
| `_method` | `AddressModel` | 5 files | `lib/api/curl_logger_interceptor.dart`, `lib/features/payment/controllers/dhamen_controller.dart` |
| `contact_person_name` | `AddressModel` | 14 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `road` | `AddressModel` | 9 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `house` | `AddressModel` | 11 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `floor` | `AddressModel` | 15 files | `lib/helper/price_converter.dart`, `lib/helper/date_converter.dart` |
| `area_ids` | `AddressModel` | 6 files | `lib/api/api_client.dart`, `lib/features/store/domain/repositories/store_repository.dart` |
| `contact_person_email` | `AddressModel` | 33 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `fixed_header_title` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `fixed_header_sub_title` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `fixed_header_image_full_url` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `fixed_module_title` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `fixed_module_sub_title` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `fixed_location_title` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `join_seller_title` | `LandingModel` | 1 files | `lib/features/location/widgets/registration_card_widget.dart` |
| `join_seller_sub_title` | `LandingModel` | 1 files | `lib/features/location/widgets/registration_card_widget.dart` |
| `join_seller_button_name` | `LandingModel` | 1 files | `lib/features/location/widgets/registration_card_widget.dart` |
| `join_delivery_man_title` | `LandingModel` | 1 files | `lib/features/location/widgets/registration_card_widget.dart` |
| `join_delivery_man_sub_title` | `LandingModel` | 1 files | `lib/features/location/widgets/registration_card_widget.dart` |
| `join_delivery_man_button_name` | `LandingModel` | 1 files | `lib/features/location/widgets/registration_card_widget.dart` |
| `download_user_app_title` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `download_user_app_sub_title` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `download_user_app_image_full_url` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `download_user_app_links` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `available_zone_status` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `available_zone_title` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `available_zone_short_description` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `available_zone_image_full_url` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `join_seller_status` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `join_delivery_man_status` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `id` | `LandingModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `title` | `LandingModel` | 72 files | `lib/helper/notification_helper.dart`, `lib/common/widgets/custom_app_bar.dart` |
| `image_full_url` | `LandingModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `status` | `LandingModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `LandingModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `LandingModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `translationable_type` | `LandingModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/item/domain/models/common_condition_model.dart` |
| `translationable_id` | `LandingModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/item/domain/models/common_condition_model.dart` |
| `locale` | `LandingModel` | 35 files | `lib/main.dart`, `lib/main_dev.dart` |
| `key` | `LandingModel` | 427 files | `lib/main.dart`, `lib/main_dev.dart` |
| `value` | `LandingModel` | 36 files | `lib/local/cache_response.g.dart`, `lib/api/curl_logger_interceptor.dart` |
| `playstore_url_status` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `playstore_url` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| ... | ... | ... | *19 more required fields* |

## customerRemoveUri (`/api/v1/customer/remove-account` - `DELETE, POST`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `verification_on` | `UpdateProfileResponseModel` | 3 files | `lib/features/profile/controllers/profile_controller.dart`, `lib/features/profile/domain/models/update_user_model.dart` |
| `verification_medium` | `UpdateProfileResponseModel` | 2 files | `lib/features/profile/controllers/profile_controller.dart`, `lib/features/profile/domain/models/update_user_model.dart` |
| `message` | `UpdateProfileResponseModel` | 48 files | `lib/api/curl_logger_interceptor.dart`, `lib/api/api_client.dart` |
| `name` | `UpdateUserModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `email` | `UpdateUserModel` | 35 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `phone` | `UpdateUserModel` | 45 files | `lib/helper/custom_validator.dart`, `lib/common/widgets/my_text_field.dart` |
| `otp` | `UpdateUserModel` | 13 files | `lib/helper/notification_helper.dart`, `lib/helper/centralize_login_helper.dart` |
| `session_info` | `UpdateUserModel` | 1 files | `lib/features/auth/controllers/auth_controller.dart` |
| `verification_on` | `UpdateUserModel` | 3 files | `lib/features/profile/controllers/profile_controller.dart`, `lib/features/profile/domain/models/update_profile_response_model.dart` |
| `verification_medium` | `UpdateUserModel` | 2 files | `lib/features/profile/controllers/profile_controller.dart`, `lib/features/profile/domain/models/update_profile_response_model.dart` |
| `id` | `UserInfoModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `f_name` | `UserInfoModel` | 23 files | `lib/features/menu/screens/menu_screen.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `l_name` | `UserInfoModel` | 23 files | `lib/features/menu/screens/menu_screen.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `email` | `UserInfoModel` | 35 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `image_full_url` | `UserInfoModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `phone` | `UserInfoModel` | 45 files | `lib/helper/custom_validator.dart`, `lib/common/widgets/my_text_field.dart` |
| `created_at` | `UserInfoModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `password` | `UserInfoModel` | 6 files | `lib/features/profile/domain/repositories/profile_repository.dart`, `lib/features/verification/screens/new_pass_screen.dart` |
| `order_count` | `UserInfoModel` | 3 files | `lib/features/profile/screens/profile_screen.dart`, `lib/features/profile/widgets/web_profile_widget.dart` |
| `wallet_balance` | `UserInfoModel` | 11 files | `lib/features/wallet/widgets/wallet_card_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `loyalty_point` | `UserInfoModel` | 6 files | `lib/features/menu/screens/menu_screen.dart`, `lib/features/profile/screens/profile_screen.dart` |
| `ref_code` | `UserInfoModel` | 2 files | `lib/features/refer_and_earn/screens/refer_and_earn_screen.dart`, `lib/features/auth/domain/models/signup_body_model.dart` |
| `userinfo` | `UserInfoModel` | 7 files | `lib/features/profile/controllers/profile_controller.dart`, `lib/features/chat/screens/chat_screen.dart` |
| `is_valid_for_discount` | `UserInfoModel` | 4 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `discount_amount` | `UserInfoModel` | 3 files | `lib/features/checkout/screens/checkout_screen.dart`, `lib/features/flash_sale/domain/models/product_flash_sale.dart` |
| `discount_amount_type` | `UserInfoModel` | 1 files | `lib/features/checkout/screens/checkout_screen.dart` |
| `validity` | `UserInfoModel` | 3 files | `lib/features/business/widgets/package_card_widget.dart`, `lib/features/home/widgets/refer_bottom_sheet_widget.dart` |
| `is_phone_verified` | `UserInfoModel` | 7 files | `lib/features/profile/screens/update_profile_screen.dart`, `lib/features/auth/controllers/auth_controller.dart` |
| `is_email_verified` | `UserInfoModel` | 6 files | `lib/features/profile/screens/update_profile_screen.dart`, `lib/features/auth/controllers/auth_controller.dart` |

## walletTransactionUri (`/api/v1/customer/wallet/transactions` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `FundBonusModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `title` | `FundBonusModel` | 72 files | `lib/helper/notification_helper.dart`, `lib/common/widgets/custom_app_bar.dart` |
| `description` | `FundBonusModel` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `bonus_type` | `FundBonusModel` | 2 files | `lib/features/wallet/widgets/web_bonus_banner_widget.dart`, `lib/features/wallet/widgets/bonus_banner_widget.dart` |
| `bonus_amount` | `FundBonusModel` | 2 files | `lib/features/wallet/widgets/web_bonus_banner_widget.dart`, `lib/features/wallet/widgets/bonus_banner_widget.dart` |
| `minimum_add_amount` | `FundBonusModel` | 2 files | `lib/features/wallet/widgets/web_bonus_banner_widget.dart`, `lib/features/wallet/widgets/bonus_banner_widget.dart` |
| `start_date` | `FundBonusModel` | 7 files | `lib/features/coupon/widgets/coupon_card_widget.dart`, `lib/features/store/domain/models/store_model.dart` |
| `end_date` | `FundBonusModel` | 9 files | `lib/features/wallet/widgets/web_bonus_banner_widget.dart`, `lib/features/wallet/widgets/bonus_banner_widget.dart` |
| `status` | `FundBonusModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `FundBonusModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `FundBonusModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `translationable_type` | `FundBonusModel` | 10 files | `lib/features/item/domain/models/common_condition_model.dart`, `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart` |
| `translationable_id` | `FundBonusModel` | 10 files | `lib/features/item/domain/models/common_condition_model.dart`, `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart` |
| `locale` | `FundBonusModel` | 35 files | `lib/main.dart`, `lib/main_dev.dart` |
| `key` | `FundBonusModel` | 427 files | `lib/main.dart`, `lib/main_dev.dart` |
| `value` | `FundBonusModel` | 36 files | `lib/local/cache_response.g.dart`, `lib/api/curl_logger_interceptor.dart` |
| `total_size` | `TransactionModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `TransactionModel` | 13 files | `lib/features/store/domain/models/cart_suggested_item_model.dart`, `lib/features/store/domain/models/recommended_product_model.dart` |
| `offset` | `TransactionModel` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `user_id` | `TransactionModel` | 8 files | `lib/features/payment/screens/payment_webview_screen.dart`, `lib/features/payment/screens/payment_screen.dart` |
| `credit` | `TransactionModel` | 1 files | `lib/common/widgets/history_item_widget.dart` |
| `debit` | `TransactionModel` | 1 files | `lib/common/widgets/history_item_widget.dart` |
| `admin_bonus` | `TransactionModel` | 1 files | `lib/common/widgets/history_item_widget.dart` |
| `transaction_type` | `TransactionModel` | 1 files | `lib/common/widgets/history_item_widget.dart` |
| `reference` | `TransactionModel` | 3 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/location/domain/models/prediction_model.dart` |

## loyaltyTransactionUri (`/api/v1/customer/loyalty-point/transactions` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `total_size` | `TransactionModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `TransactionModel` | 13 files | `lib/features/store/domain/models/cart_suggested_item_model.dart`, `lib/features/store/domain/models/recommended_product_model.dart` |
| `offset` | `TransactionModel` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `user_id` | `TransactionModel` | 8 files | `lib/features/payment/screens/payment_webview_screen.dart`, `lib/features/payment/screens/payment_screen.dart` |
| `credit` | `TransactionModel` | 1 files | `lib/common/widgets/history_item_widget.dart` |
| `debit` | `TransactionModel` | 1 files | `lib/common/widgets/history_item_widget.dart` |
| `admin_bonus` | `TransactionModel` | 1 files | `lib/common/widgets/history_item_widget.dart` |
| `transaction_type` | `TransactionModel` | 1 files | `lib/common/widgets/history_item_widget.dart` |
| `reference` | `TransactionModel` | 3 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/location/domain/models/prediction_model.dart` |

## loyaltyPointTransferUri (`/api/v1/customer/loyalty-point/point-transfer` - `POST`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `total_size` | `TransactionModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `TransactionModel` | 13 files | `lib/features/store/domain/models/cart_suggested_item_model.dart`, `lib/features/store/domain/models/recommended_product_model.dart` |
| `offset` | `TransactionModel` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `user_id` | `TransactionModel` | 8 files | `lib/features/payment/screens/payment_webview_screen.dart`, `lib/features/payment/screens/payment_screen.dart` |
| `credit` | `TransactionModel` | 1 files | `lib/common/widgets/history_item_widget.dart` |
| `debit` | `TransactionModel` | 1 files | `lib/common/widgets/history_item_widget.dart` |
| `admin_bonus` | `TransactionModel` | 1 files | `lib/common/widgets/history_item_widget.dart` |
| `transaction_type` | `TransactionModel` | 1 files | `lib/common/widgets/history_item_widget.dart` |
| `reference` | `TransactionModel` | 3 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/location/domain/models/prediction_model.dart` |

## zoneListUri (`/api/v1/zone/list` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `f_name` | `DeliveryManBody` | 23 files | `lib/features/menu/screens/menu_screen.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `l_name` | `DeliveryManBody` | 23 files | `lib/features/menu/screens/menu_screen.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `phone` | `DeliveryManBody` | 45 files | `lib/helper/custom_validator.dart`, `lib/common/widgets/my_text_field.dart` |
| `email` | `DeliveryManBody` | 35 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `password` | `DeliveryManBody` | 6 files | `lib/features/profile/domain/repositories/profile_repository.dart`, `lib/features/verification/screens/new_pass_screen.dart` |
| `zone_id` | `DeliveryManBody` | 35 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `vehicle_id` | `DeliveryManBody` | 1 files | `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart` |
| `id` | `DeliveryManVehicleModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `type` | `DeliveryManVehicleModel` | 43 files | `lib/api/api_client.dart`, `lib/helper/notification_helper.dart` |
| `id` | `ModuleModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `module_name` | `ModuleModel` | 12 files | `lib/common/widgets/custom_navigation_drawer.dart`, `lib/common/widgets/card_design/store_card_with_distance.dart` |
| `module_type` | `ModuleModel` | 57 files | `lib/helper/taxi_helper.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `thumbnail_full_url` | `ModuleModel` | 2 files | `lib/features/location/screens/web_landing_page.dart`, `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart` |
| `icon_full_url` | `ModuleModel` | 6 files | `lib/common/widgets/custom_navigation_drawer.dart`, `lib/features/location/screens/web_landing_page.dart` |
| `theme_id` | `ModuleModel` | 5 files | `lib/features/home/widgets/banner_view.dart`, `lib/features/item/domain/models/basic_medicine_model.dart` |
| `description` | `ModuleModel` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `stores_count` | `ModuleModel` | 5 files | `lib/features/home/widgets/banner_view.dart`, `lib/features/item/domain/models/basic_medicine_model.dart` |
| `created_at` | `ModuleModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `ModuleModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `name` | `ModuleModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `status` | `ModuleModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `cash_on_delivery` | `ModuleModel` | 8 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `digital_payment` | `ModuleModel` | 8 files | `lib/features/wallet/widgets/wallet_card_widget.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `id` | `ZoneDataModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `ZoneDataModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `status` | `ZoneDataModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `ZoneDataModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `ZoneDataModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `minimum_shipping_charge` | `ZoneDataModel` | 8 files | `lib/helper/free_delivery_helper.dart`, `lib/features/store/screens/store_screen.dart` |
| `per_km_shipping_charge` | `ZoneDataModel` | 8 files | `lib/helper/free_delivery_helper.dart`, `lib/features/store/screens/store_screen.dart` |
| `type` | `ZoneDataModel` | 43 files | `lib/api/api_client.dart`, `lib/helper/notification_helper.dart` |
| `lat` | `ZoneDataModel` | 14 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/location/screens/pick_map_screen.dart` |
| `lng` | `ZoneDataModel` | 14 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/location/screens/pick_map_screen.dart` |

## storeRegisterUri (`/api/v1/auth/vendor/register` - `POST (Multipart)`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `PackageModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `package_name` | `PackageModel` | 1 files | `lib/features/business/widgets/package_card_widget.dart` |
| `price` | `PackageModel` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `validity` | `PackageModel` | 3 files | `lib/features/business/widgets/package_card_widget.dart`, `lib/features/home/widgets/refer_bottom_sheet_widget.dart` |
| `max_order` | `PackageModel` | 2 files | `lib/features/business/widgets/package_card_widget.dart`, `lib/features/store/domain/models/store_model.dart` |
| `max_product` | `PackageModel` | 2 files | `lib/features/business/widgets/package_card_widget.dart`, `lib/features/store/domain/models/store_model.dart` |
| `pos` | `PackageModel` | 2 files | `lib/features/business/widgets/package_card_widget.dart`, `lib/features/store/domain/models/store_model.dart` |
| `mobile_app` | `PackageModel` | 2 files | `lib/features/business/widgets/package_card_widget.dart`, `lib/features/store/domain/models/store_model.dart` |
| `chat` | `PackageModel` | 7 files | `lib/common/widgets/menu_drawer.dart`, `lib/features/business/widgets/package_card_widget.dart` |
| `review` | `PackageModel` | 4 files | `lib/features/review/widgets/review_dialog_widget.dart`, `lib/features/review/widgets/review_widget.dart` |
| `self_delivery` | `PackageModel` | 2 files | `lib/features/business/widgets/package_card_widget.dart`, `lib/features/store/domain/models/store_model.dart` |
| `status` | `PackageModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `PackageModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `PackageModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `colour` | `PackageModel` | 131 files | `lib/common/widgets/custom_app_bar.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `tax` | `StoreBodyModel` | 7 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `lat` | `StoreBodyModel` | 14 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/location/screens/pick_map_screen.dart` |
| `lng` | `StoreBodyModel` | 14 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/location/screens/pick_map_screen.dart` |
| `f_name` | `StoreBodyModel` | 23 files | `lib/features/menu/screens/menu_screen.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `l_name` | `StoreBodyModel` | 23 files | `lib/features/menu/screens/menu_screen.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `phone` | `StoreBodyModel` | 45 files | `lib/helper/custom_validator.dart`, `lib/common/widgets/my_text_field.dart` |
| `email` | `StoreBodyModel` | 35 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `password` | `StoreBodyModel` | 6 files | `lib/features/profile/domain/repositories/profile_repository.dart`, `lib/features/verification/screens/new_pass_screen.dart` |
| `zone_id` | `StoreBodyModel` | 35 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `module_id` | `StoreBodyModel` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `business_plan` | `StoreBodyModel` | 1 files | `lib/features/business/domain/models/business_plan_body.dart` |
| `package_id` | `StoreBodyModel` | 4 files | `lib/features/business/screens/subscription_payment_screen.dart`, `lib/features/store/domain/models/store_model.dart` |
| `type` | `StoreBodyModel` | 43 files | `lib/api/api_client.dart`, `lib/helper/notification_helper.dart` |

## dmRegisterUri (`/api/v1/auth/delivery-man/store` - `POST (Multipart)`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `f_name` | `DeliveryManBody` | 23 files | `lib/features/menu/screens/menu_screen.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `l_name` | `DeliveryManBody` | 23 files | `lib/features/menu/screens/menu_screen.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `phone` | `DeliveryManBody` | 45 files | `lib/helper/custom_validator.dart`, `lib/common/widgets/my_text_field.dart` |
| `email` | `DeliveryManBody` | 35 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `password` | `DeliveryManBody` | 6 files | `lib/features/profile/domain/repositories/profile_repository.dart`, `lib/features/verification/screens/new_pass_screen.dart` |
| `zone_id` | `DeliveryManBody` | 35 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `vehicle_id` | `DeliveryManBody` | 1 files | `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart` |
| `id` | `DeliveryManVehicleModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `type` | `DeliveryManVehicleModel` | 43 files | `lib/api/api_client.dart`, `lib/helper/notification_helper.dart` |
| `id` | `ModuleModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `module_name` | `ModuleModel` | 12 files | `lib/common/widgets/custom_navigation_drawer.dart`, `lib/common/widgets/card_design/store_card_with_distance.dart` |
| `module_type` | `ModuleModel` | 57 files | `lib/helper/taxi_helper.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `thumbnail_full_url` | `ModuleModel` | 2 files | `lib/features/location/screens/web_landing_page.dart`, `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart` |
| `icon_full_url` | `ModuleModel` | 6 files | `lib/common/widgets/custom_navigation_drawer.dart`, `lib/features/location/screens/web_landing_page.dart` |
| `theme_id` | `ModuleModel` | 5 files | `lib/features/home/widgets/banner_view.dart`, `lib/features/item/domain/models/basic_medicine_model.dart` |
| `description` | `ModuleModel` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `stores_count` | `ModuleModel` | 5 files | `lib/features/home/widgets/banner_view.dart`, `lib/features/item/domain/models/basic_medicine_model.dart` |
| `created_at` | `ModuleModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `ModuleModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `name` | `ModuleModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `status` | `ModuleModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `cash_on_delivery` | `ModuleModel` | 8 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `digital_payment` | `ModuleModel` | 8 files | `lib/features/wallet/widgets/wallet_card_widget.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `id` | `ZoneDataModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `ZoneDataModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `status` | `ZoneDataModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `ZoneDataModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `ZoneDataModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `minimum_shipping_charge` | `ZoneDataModel` | 8 files | `lib/helper/free_delivery_helper.dart`, `lib/features/store/screens/store_screen.dart` |
| `per_km_shipping_charge` | `ZoneDataModel` | 8 files | `lib/helper/free_delivery_helper.dart`, `lib/features/store/screens/store_screen.dart` |
| `type` | `ZoneDataModel` | 43 files | `lib/api/api_client.dart`, `lib/helper/notification_helper.dart` |
| `lat` | `ZoneDataModel` | 14 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/location/screens/pick_map_screen.dart` |
| `lng` | `ZoneDataModel` | 14 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/location/screens/pick_map_screen.dart` |

## refundReasonUri (`/api/v1/customer/order/refund-reasons` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `total_size` | `CancellationData` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `CancellationData` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `offset` | `CancellationData` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `id` | `CancellationData` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `reason` | `CancellationData` | 5 files | `lib/features/chat/screens/chat_screen.dart`, `lib/features/order/widgets/cancellation_dialogue_widget.dart` |
| `user_type` | `CancellationData` | 2 files | `lib/features/chat/widgets/message_bubble_widget.dart`, `lib/features/controller_screen/models/controller_model.dart` |
| `status` | `CancellationData` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `CancellationData` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `CancellationData` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `total_size` | `OrderCancellationBody` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `OrderCancellationBody` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `offset` | `OrderCancellationBody` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `id` | `OrderCancellationBody` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `reason` | `OrderCancellationBody` | 5 files | `lib/features/chat/screens/chat_screen.dart`, `lib/features/order/widgets/cancellation_dialogue_widget.dart` |
| `user_type` | `OrderCancellationBody` | 2 files | `lib/features/chat/widgets/message_bubble_widget.dart`, `lib/features/controller_screen/models/controller_model.dart` |
| `status` | `OrderCancellationBody` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `OrderCancellationBody` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `OrderCancellationBody` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `id` | `OrderDetailsModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `item_id` | `OrderDetailsModel` | 4 files | `lib/features/cart/controllers/cart_controller.dart`, `lib/features/cart/domain/models/online_cart_model.dart` |
| `order_id` | `OrderDetailsModel` | 22 files | `lib/helper/notification_helper.dart`, `lib/helper/splash_route_helper.dart` |
| `price` | `OrderDetailsModel` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `item_details` | `OrderDetailsModel` | 4 files | `lib/features/review/widgets/item_review_widget.dart`, `lib/features/order/screens/order_details_screen.dart` |
| `discount_type` | `OrderDetailsModel` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `quantity` | `OrderDetailsModel` | 16 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/cart_count_view.dart` |
| `created_at` | `OrderDetailsModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `OrderDetailsModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `item_campaign_id` | `OrderDetailsModel` | 2 files | `lib/features/order/screens/order_details_screen.dart`, `lib/features/order/widgets/order_info_widget.dart` |
| `image_full_url` | `OrderDetailsModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `is_guest` | `OrderDetailsModel` | 3 files | `lib/features/order/screens/order_details_screen.dart`, `lib/features/cart/domain/models/online_cart_model.dart` |
| `name` | `OrderDetailsModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `total_size` | `PaginatedOrderModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `PaginatedOrderModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `id` | `PaginatedOrderModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `user_id` | `PaginatedOrderModel` | 8 files | `lib/features/payment/screens/payment_webview_screen.dart`, `lib/features/payment/screens/payment_screen.dart` |
| `order_amount` | `PaginatedOrderModel` | 9 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/payment_failed_dialog.dart` |
| `coupon_discount_amount` | `PaginatedOrderModel` | 1 files | `lib/features/order/screens/order_details_screen.dart` |
| `payment_status` | `PaginatedOrderModel` | 6 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/order_successfull_dialog.dart` |
| `order_status` | `PaginatedOrderModel` | 12 files | `lib/features/dashboard/widgets/running_order_view_widget.dart`, `lib/features/checkout/screens/order_successful_screen.dart` |
| `total_tax_amount` | `PaginatedOrderModel` | 1 files | `lib/features/order/screens/order_details_screen.dart` |
| `payment_method` | `PaginatedOrderModel` | 7 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/order_successfull_dialog.dart` |
| `order_note` | `PaginatedOrderModel` | 1 files | `lib/features/order/widgets/order_info_widget.dart` |
| `order_type` | `PaginatedOrderModel` | 18 files | `lib/features/cart/widgets/delivery_option_button_widget.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `created_at` | `PaginatedOrderModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `PaginatedOrderModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `delivery_charge` | `PaginatedOrderModel` | 5 files | `lib/features/checkout/widgets/top_section.dart`, `lib/features/checkout/widgets/coupon_section.dart` |
| `schedule_at` | `PaginatedOrderModel` | 3 files | `lib/features/order/screens/guest_track_order_screen.dart`, `lib/features/order/widgets/order_banner_view_widget.dart` |
| `otp` | `PaginatedOrderModel` | 13 files | `lib/helper/notification_helper.dart`, `lib/helper/centralize_login_helper.dart` |
| `pending` | `PaginatedOrderModel` | 2 files | `lib/features/dashboard/widgets/running_order_view_widget.dart`, `lib/features/order/screens/guest_track_order_screen.dart` |
| `accepted` | `PaginatedOrderModel` | 3 files | `lib/features/dashboard/widgets/running_order_view_widget.dart`, `lib/features/order/screens/guest_track_order_screen.dart` |
| ... | ... | ... | *70 more required fields* |

## supportReasonUri (`/api/v1/customer/automated-message` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `total_size` | `CancellationData` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `CancellationData` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `offset` | `CancellationData` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `id` | `CancellationData` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `reason` | `CancellationData` | 5 files | `lib/features/chat/screens/chat_screen.dart`, `lib/features/order/widgets/cancellation_dialogue_widget.dart` |
| `user_type` | `CancellationData` | 2 files | `lib/features/chat/widgets/message_bubble_widget.dart`, `lib/features/controller_screen/models/controller_model.dart` |
| `status` | `CancellationData` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `CancellationData` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `CancellationData` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `total_size` | `OrderCancellationBody` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `OrderCancellationBody` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `offset` | `OrderCancellationBody` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `id` | `OrderCancellationBody` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `reason` | `OrderCancellationBody` | 5 files | `lib/features/chat/screens/chat_screen.dart`, `lib/features/order/widgets/cancellation_dialogue_widget.dart` |
| `user_type` | `OrderCancellationBody` | 2 files | `lib/features/chat/widgets/message_bubble_widget.dart`, `lib/features/controller_screen/models/controller_model.dart` |
| `status` | `OrderCancellationBody` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `OrderCancellationBody` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `OrderCancellationBody` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `id` | `OrderDetailsModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `item_id` | `OrderDetailsModel` | 4 files | `lib/features/cart/controllers/cart_controller.dart`, `lib/features/cart/domain/models/online_cart_model.dart` |
| `order_id` | `OrderDetailsModel` | 22 files | `lib/helper/notification_helper.dart`, `lib/helper/splash_route_helper.dart` |
| `price` | `OrderDetailsModel` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `item_details` | `OrderDetailsModel` | 4 files | `lib/features/review/widgets/item_review_widget.dart`, `lib/features/order/screens/order_details_screen.dart` |
| `discount_type` | `OrderDetailsModel` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `quantity` | `OrderDetailsModel` | 16 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/cart_count_view.dart` |
| `created_at` | `OrderDetailsModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `OrderDetailsModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `item_campaign_id` | `OrderDetailsModel` | 2 files | `lib/features/order/screens/order_details_screen.dart`, `lib/features/order/widgets/order_info_widget.dart` |
| `image_full_url` | `OrderDetailsModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `is_guest` | `OrderDetailsModel` | 3 files | `lib/features/order/screens/order_details_screen.dart`, `lib/features/cart/domain/models/online_cart_model.dart` |
| `name` | `OrderDetailsModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `total_size` | `PaginatedOrderModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `PaginatedOrderModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `id` | `PaginatedOrderModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `user_id` | `PaginatedOrderModel` | 8 files | `lib/features/payment/screens/payment_webview_screen.dart`, `lib/features/payment/screens/payment_screen.dart` |
| `order_amount` | `PaginatedOrderModel` | 9 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/payment_failed_dialog.dart` |
| `coupon_discount_amount` | `PaginatedOrderModel` | 1 files | `lib/features/order/screens/order_details_screen.dart` |
| `payment_status` | `PaginatedOrderModel` | 6 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/order_successfull_dialog.dart` |
| `order_status` | `PaginatedOrderModel` | 12 files | `lib/features/dashboard/widgets/running_order_view_widget.dart`, `lib/features/checkout/screens/order_successful_screen.dart` |
| `total_tax_amount` | `PaginatedOrderModel` | 1 files | `lib/features/order/screens/order_details_screen.dart` |
| `payment_method` | `PaginatedOrderModel` | 7 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/order_successfull_dialog.dart` |
| `order_note` | `PaginatedOrderModel` | 1 files | `lib/features/order/widgets/order_info_widget.dart` |
| `order_type` | `PaginatedOrderModel` | 18 files | `lib/features/cart/widgets/delivery_option_button_widget.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `created_at` | `PaginatedOrderModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `PaginatedOrderModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `delivery_charge` | `PaginatedOrderModel` | 5 files | `lib/features/checkout/widgets/top_section.dart`, `lib/features/checkout/widgets/coupon_section.dart` |
| `schedule_at` | `PaginatedOrderModel` | 3 files | `lib/features/order/screens/guest_track_order_screen.dart`, `lib/features/order/widgets/order_banner_view_widget.dart` |
| `otp` | `PaginatedOrderModel` | 13 files | `lib/helper/notification_helper.dart`, `lib/helper/centralize_login_helper.dart` |
| `pending` | `PaginatedOrderModel` | 2 files | `lib/features/dashboard/widgets/running_order_view_widget.dart`, `lib/features/order/screens/guest_track_order_screen.dart` |
| `accepted` | `PaginatedOrderModel` | 3 files | `lib/features/dashboard/widgets/running_order_view_widget.dart`, `lib/features/order/screens/guest_track_order_screen.dart` |
| ... | ... | ... | *70 more required fields* |

## refundRequestUri (`/api/v1/customer/order/refund-request` - `POST (Multipart)`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `total_size` | `CancellationData` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `CancellationData` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `offset` | `CancellationData` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `id` | `CancellationData` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `reason` | `CancellationData` | 5 files | `lib/features/chat/screens/chat_screen.dart`, `lib/features/order/widgets/cancellation_dialogue_widget.dart` |
| `user_type` | `CancellationData` | 2 files | `lib/features/chat/widgets/message_bubble_widget.dart`, `lib/features/controller_screen/models/controller_model.dart` |
| `status` | `CancellationData` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `CancellationData` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `CancellationData` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `total_size` | `OrderCancellationBody` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `OrderCancellationBody` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `offset` | `OrderCancellationBody` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `id` | `OrderCancellationBody` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `reason` | `OrderCancellationBody` | 5 files | `lib/features/chat/screens/chat_screen.dart`, `lib/features/order/widgets/cancellation_dialogue_widget.dart` |
| `user_type` | `OrderCancellationBody` | 2 files | `lib/features/chat/widgets/message_bubble_widget.dart`, `lib/features/controller_screen/models/controller_model.dart` |
| `status` | `OrderCancellationBody` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `OrderCancellationBody` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `OrderCancellationBody` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `id` | `OrderDetailsModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `item_id` | `OrderDetailsModel` | 4 files | `lib/features/cart/controllers/cart_controller.dart`, `lib/features/cart/domain/models/online_cart_model.dart` |
| `order_id` | `OrderDetailsModel` | 22 files | `lib/helper/notification_helper.dart`, `lib/helper/splash_route_helper.dart` |
| `price` | `OrderDetailsModel` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `item_details` | `OrderDetailsModel` | 4 files | `lib/features/review/widgets/item_review_widget.dart`, `lib/features/order/screens/order_details_screen.dart` |
| `discount_type` | `OrderDetailsModel` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `quantity` | `OrderDetailsModel` | 16 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/cart_count_view.dart` |
| `created_at` | `OrderDetailsModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `OrderDetailsModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `item_campaign_id` | `OrderDetailsModel` | 2 files | `lib/features/order/screens/order_details_screen.dart`, `lib/features/order/widgets/order_info_widget.dart` |
| `image_full_url` | `OrderDetailsModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `is_guest` | `OrderDetailsModel` | 3 files | `lib/features/order/screens/order_details_screen.dart`, `lib/features/cart/domain/models/online_cart_model.dart` |
| `name` | `OrderDetailsModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `total_size` | `PaginatedOrderModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `PaginatedOrderModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `id` | `PaginatedOrderModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `user_id` | `PaginatedOrderModel` | 8 files | `lib/features/payment/screens/payment_webview_screen.dart`, `lib/features/payment/screens/payment_screen.dart` |
| `order_amount` | `PaginatedOrderModel` | 9 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/payment_failed_dialog.dart` |
| `coupon_discount_amount` | `PaginatedOrderModel` | 1 files | `lib/features/order/screens/order_details_screen.dart` |
| `payment_status` | `PaginatedOrderModel` | 6 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/order_successfull_dialog.dart` |
| `order_status` | `PaginatedOrderModel` | 12 files | `lib/features/dashboard/widgets/running_order_view_widget.dart`, `lib/features/checkout/screens/order_successful_screen.dart` |
| `total_tax_amount` | `PaginatedOrderModel` | 1 files | `lib/features/order/screens/order_details_screen.dart` |
| `payment_method` | `PaginatedOrderModel` | 7 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/order_successfull_dialog.dart` |
| `order_note` | `PaginatedOrderModel` | 1 files | `lib/features/order/widgets/order_info_widget.dart` |
| `order_type` | `PaginatedOrderModel` | 18 files | `lib/features/cart/widgets/delivery_option_button_widget.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `created_at` | `PaginatedOrderModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `PaginatedOrderModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `delivery_charge` | `PaginatedOrderModel` | 5 files | `lib/features/checkout/widgets/top_section.dart`, `lib/features/checkout/widgets/coupon_section.dart` |
| `schedule_at` | `PaginatedOrderModel` | 3 files | `lib/features/order/screens/guest_track_order_screen.dart`, `lib/features/order/widgets/order_banner_view_widget.dart` |
| `otp` | `PaginatedOrderModel` | 13 files | `lib/helper/notification_helper.dart`, `lib/helper/centralize_login_helper.dart` |
| `pending` | `PaginatedOrderModel` | 2 files | `lib/features/dashboard/widgets/running_order_view_widget.dart`, `lib/features/order/screens/guest_track_order_screen.dart` |
| `accepted` | `PaginatedOrderModel` | 3 files | `lib/features/dashboard/widgets/running_order_view_widget.dart`, `lib/features/order/screens/guest_track_order_screen.dart` |
| ... | ... | ... | *70 more required fields* |

## taxiCouponUri (`/api/v1/coupon/list/taxi` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `CouponModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `title` | `CouponModel` | 72 files | `lib/helper/notification_helper.dart`, `lib/common/widgets/custom_app_bar.dart` |
| `code` | `CouponModel` | 17 files | `lib/common/widgets/code_picker_widget.dart`, `lib/features/verification/screens/forget_pass_screen.dart` |
| `start_date` | `CouponModel` | 7 files | `lib/features/coupon/widgets/coupon_card_widget.dart`, `lib/features/store/domain/models/store_model.dart` |
| `expire_date` | `CouponModel` | 1 files | `lib/features/coupon/widgets/coupon_card_widget.dart` |
| `min_purchase` | `CouponModel` | 10 files | `lib/features/store/screens/store_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `max_discount` | `CouponModel` | 5 files | `lib/features/checkout/screens/checkout_screen.dart`, `lib/features/coupon/controllers/coupon_controller.dart` |
| `discount` | `CouponModel` | 44 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `discount_type` | `CouponModel` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `coupon_type` | `CouponModel` | 6 files | `lib/features/checkout/widgets/coupon_bottom_sheet.dart`, `lib/features/checkout/widgets/bottom_section.dart` |
| `limit` | `CouponModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `data` | `CouponModel` | 34 files | `lib/main.dart`, `lib/main_dev.dart` |
| `store_id` | `CouponModel` | 39 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `created_at` | `CouponModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `CouponModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `name` | `CouponModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `logo` | `CouponModel` | 11 files | `lib/common/widgets/footer_view.dart`, `lib/common/widgets/web_menu_bar.dart` |
| `logo_full_url` | `CouponModel` | 25 files | `lib/common/widgets/web_item_widget.dart`, `lib/common/widgets/item_widget.dart` |

## taxiBannerUri (`/api/v1/banners/taxi` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `BannerModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `title` | `BannerModel` | 72 files | `lib/helper/notification_helper.dart`, `lib/common/widgets/custom_app_bar.dart` |
| `type` | `BannerModel` | 43 files | `lib/api/api_client.dart`, `lib/helper/notification_helper.dart` |
| `image_full_url` | `BannerModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `link` | `BannerModel` | 3 files | `lib/common/widgets/footer_view.dart`, `lib/features/banner/controllers/banner_controller.dart` |
| `store` | `BannerModel` | 47 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `item` | `BannerModel` | 42 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `id` | `ParcelOtherBannerModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `module_id` | `ParcelOtherBannerModel` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `key` | `ParcelOtherBannerModel` | 427 files | `lib/main.dart`, `lib/main_dev.dart` |
| `value_full_url` | `ParcelOtherBannerModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `type` | `ParcelOtherBannerModel` | 43 files | `lib/api/api_client.dart`, `lib/helper/notification_helper.dart` |
| `status` | `ParcelOtherBannerModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `ParcelOtherBannerModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `ParcelOtherBannerModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `bottom_section_banner_full_url` | `PromotionalBanner` | 2 files | `lib/features/home/widgets/web/web_promotional_banner_view_widget.dart`, `lib/features/home/widgets/views/promotional_banner_view.dart` |

## taxiCouponApplyUri (`/api/v1/rental/coupon/apply` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `CouponModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `title` | `CouponModel` | 72 files | `lib/helper/notification_helper.dart`, `lib/common/widgets/custom_app_bar.dart` |
| `code` | `CouponModel` | 17 files | `lib/common/widgets/code_picker_widget.dart`, `lib/features/verification/screens/forget_pass_screen.dart` |
| `start_date` | `CouponModel` | 7 files | `lib/features/coupon/widgets/coupon_card_widget.dart`, `lib/features/store/domain/models/store_model.dart` |
| `expire_date` | `CouponModel` | 1 files | `lib/features/coupon/widgets/coupon_card_widget.dart` |
| `min_purchase` | `CouponModel` | 10 files | `lib/features/store/screens/store_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `max_discount` | `CouponModel` | 5 files | `lib/features/checkout/screens/checkout_screen.dart`, `lib/features/coupon/controllers/coupon_controller.dart` |
| `discount` | `CouponModel` | 44 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `discount_type` | `CouponModel` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `coupon_type` | `CouponModel` | 6 files | `lib/features/checkout/widgets/coupon_bottom_sheet.dart`, `lib/features/checkout/widgets/bottom_section.dart` |
| `limit` | `CouponModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `data` | `CouponModel` | 34 files | `lib/main.dart`, `lib/main_dev.dart` |
| `store_id` | `CouponModel` | 39 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `created_at` | `CouponModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `CouponModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `name` | `CouponModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `logo` | `CouponModel` | 11 files | `lib/common/widgets/footer_view.dart`, `lib/common/widgets/web_menu_bar.dart` |
| `logo_full_url` | `CouponModel` | 25 files | `lib/common/widgets/web_item_widget.dart`, `lib/common/widgets/item_widget.dart` |

## vehicleChargeUri (`/api/v1/vehicle/extra_charge` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `OfflineMethodModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `method_name` | `OfflineMethodModel` | 3 files | `lib/features/checkout/widgets/payment_section.dart`, `lib/features/payment/widgets/offline_payment_button.dart` |
| `status` | `OfflineMethodModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `OfflineMethodModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `OfflineMethodModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `input_name` | `OfflineMethodModel` | 3 files | `lib/features/payment/screens/offline_payment_screen.dart`, `lib/features/order/widgets/order_info_widget.dart` |
| `input_data` | `OfflineMethodModel` | 3 files | `lib/features/payment/screens/offline_payment_screen.dart`, `lib/features/order/widgets/order_info_widget.dart` |
| `customer_input` | `OfflineMethodModel` | 1 files | `lib/features/payment/screens/offline_payment_screen.dart` |
| `customer_placeholder` | `OfflineMethodModel` | 1 files | `lib/features/payment/screens/offline_payment_screen.dart` |
| `is_required` | `OfflineMethodModel` | 1 files | `lib/features/payment/screens/offline_payment_screen.dart` |
| `order_type` | `PlaceOrderBodyModel` | 19 files | `lib/features/cart/widgets/delivery_option_button_widget.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `payment_method` | `PlaceOrderBodyModel` | 8 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/order_successfull_dialog.dart` |
| `order_note` | `PlaceOrderBodyModel` | 2 files | `lib/features/order/widgets/order_info_widget.dart`, `lib/features/order/domain/models/order_model.dart` |
| `coupon_code` | `PlaceOrderBodyModel` | 1 files | `lib/features/order/domain/models/order_model.dart` |
| `store_id` | `PlaceOrderBodyModel` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `schedule_at` | `PlaceOrderBodyModel` | 4 files | `lib/features/order/screens/guest_track_order_screen.dart`, `lib/features/order/widgets/order_banner_view_widget.dart` |
| `address` | `PlaceOrderBodyModel` | 45 files | `lib/common/widgets/no_data_screen.dart`, `lib/common/widgets/footer_view.dart` |
| `receiver_details` | `PlaceOrderBodyModel` | 6 files | `lib/features/order/screens/order_tracking_screen.dart`, `lib/features/order/widgets/traking_map_widget.dart` |
| `latitude` | `PlaceOrderBodyModel` | 48 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `longitude` | `PlaceOrderBodyModel` | 48 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `contact_person_name` | `PlaceOrderBodyModel` | 15 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `contact_person_number` | `PlaceOrderBodyModel` | 17 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/order_successful_screen.dart` |
| `address_type` | `PlaceOrderBodyModel` | 17 files | `lib/common/widgets/address_widget.dart`, `lib/common/widgets/web_menu_bar.dart` |
| `charge_payer` | `PlaceOrderBodyModel` | 2 files | `lib/features/order/widgets/order_info_widget.dart`, `lib/features/order/domain/models/order_model.dart` |
| `road` | `PlaceOrderBodyModel` | 10 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `apartment` | `PlaceOrderBodyModel` | 12 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `floor` | `PlaceOrderBodyModel` | 16 files | `lib/helper/price_converter.dart`, `lib/helper/date_converter.dart` |
| `dm_tips` | `PlaceOrderBodyModel` | 3 files | `lib/features/order/screens/order_details_screen.dart`, `lib/features/order/widgets/order_calcuation_widget.dart` |
| `unavailable_item_note` | `PlaceOrderBodyModel` | 2 files | `lib/features/order/widgets/order_info_widget.dart`, `lib/features/order/domain/models/order_model.dart` |
| `delivery_instruction` | `PlaceOrderBodyModel` | 2 files | `lib/features/order/widgets/order_info_widget.dart`, `lib/features/order/domain/models/order_model.dart` |
| `cutlery` | `PlaceOrderBodyModel` | 4 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/order/widgets/order_info_widget.dart` |
| `guest_id` | `PlaceOrderBodyModel` | 11 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/payment_failed_dialog.dart` |
| `extra_packaging_amount` | `PlaceOrderBodyModel` | 7 files | `lib/features/cart/widgets/extra_packaging_widget.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `password` | `PlaceOrderBodyModel` | 7 files | `lib/features/profile/domain/repositories/profile_repository.dart`, `lib/features/verification/screens/new_pass_screen.dart` |
| `item_id` | `PlaceOrderBodyModel` | 5 files | `lib/features/cart/controllers/cart_controller.dart`, `lib/features/cart/domain/models/online_cart_model.dart` |
| `item_campaign_id` | `PlaceOrderBodyModel` | 3 files | `lib/features/order/screens/order_details_screen.dart`, `lib/features/order/widgets/order_info_widget.dart` |
| `price` | `PlaceOrderBodyModel` | 32 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `variant` | `PlaceOrderBodyModel` | 1 files | `lib/features/order/domain/models/order_details_model.dart` |
| `quantity` | `PlaceOrderBodyModel` | 17 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/cart_count_view.dart` |
| `add_on_ids` | `PlaceOrderBodyModel` | 5 files | `lib/features/cart/widgets/cart_item_widget.dart`, `lib/features/cart/domain/services/cart_service.dart` |
| `add_on_qtys` | `PlaceOrderBodyModel` | 2 files | `lib/features/cart/domain/services/cart_service.dart`, `lib/features/cart/domain/models/online_cart_model.dart` |
| `model` | `PlaceOrderBodyModel` | 1 files | `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart` |
| `item_type` | `PlaceOrderBodyModel` | 1 files | `lib/features/cart/domain/models/online_cart_model.dart` |
| `name` | `PlaceOrderBodyModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `values` | `PlaceOrderBodyModel` | 4 files | `lib/flavour.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `label` | `PlaceOrderBodyModel` | 6 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/features/favourite/widgets/fav_store_card_widget.dart` |

## vehiclesUri (`/api/v1/get-vehicles` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `f_name` | `DeliveryManBody` | 23 files | `lib/features/menu/screens/menu_screen.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `l_name` | `DeliveryManBody` | 23 files | `lib/features/menu/screens/menu_screen.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `phone` | `DeliveryManBody` | 45 files | `lib/helper/custom_validator.dart`, `lib/common/widgets/my_text_field.dart` |
| `email` | `DeliveryManBody` | 35 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `password` | `DeliveryManBody` | 6 files | `lib/features/profile/domain/repositories/profile_repository.dart`, `lib/features/verification/screens/new_pass_screen.dart` |
| `zone_id` | `DeliveryManBody` | 35 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `vehicle_id` | `DeliveryManBody` | 1 files | `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart` |
| `id` | `DeliveryManVehicleModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `type` | `DeliveryManVehicleModel` | 43 files | `lib/api/api_client.dart`, `lib/helper/notification_helper.dart` |
| `id` | `ModuleModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `module_name` | `ModuleModel` | 12 files | `lib/common/widgets/custom_navigation_drawer.dart`, `lib/common/widgets/card_design/store_card_with_distance.dart` |
| `module_type` | `ModuleModel` | 57 files | `lib/helper/taxi_helper.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `thumbnail_full_url` | `ModuleModel` | 2 files | `lib/features/location/screens/web_landing_page.dart`, `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart` |
| `icon_full_url` | `ModuleModel` | 6 files | `lib/common/widgets/custom_navigation_drawer.dart`, `lib/features/location/screens/web_landing_page.dart` |
| `theme_id` | `ModuleModel` | 5 files | `lib/features/home/widgets/banner_view.dart`, `lib/features/item/domain/models/basic_medicine_model.dart` |
| `description` | `ModuleModel` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `stores_count` | `ModuleModel` | 5 files | `lib/features/home/widgets/banner_view.dart`, `lib/features/item/domain/models/basic_medicine_model.dart` |
| `created_at` | `ModuleModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `ModuleModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `name` | `ModuleModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `status` | `ModuleModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `cash_on_delivery` | `ModuleModel` | 8 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `digital_payment` | `ModuleModel` | 8 files | `lib/features/wallet/widgets/wallet_card_widget.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `id` | `ZoneDataModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `ZoneDataModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `status` | `ZoneDataModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `ZoneDataModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `ZoneDataModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `minimum_shipping_charge` | `ZoneDataModel` | 8 files | `lib/helper/free_delivery_helper.dart`, `lib/features/store/screens/store_screen.dart` |
| `per_km_shipping_charge` | `ZoneDataModel` | 8 files | `lib/helper/free_delivery_helper.dart`, `lib/features/store/screens/store_screen.dart` |
| `type` | `ZoneDataModel` | 43 files | `lib/api/api_client.dart`, `lib/helper/notification_helper.dart` |
| `lat` | `ZoneDataModel` | 14 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/location/screens/pick_map_screen.dart` |
| `lng` | `ZoneDataModel` | 14 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/location/screens/pick_map_screen.dart` |

## storeRecommendedItemUri (`/api/v1/items/recommended` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `AddressModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `address_type` | `AddressModel` | 16 files | `lib/common/widgets/address_widget.dart`, `lib/common/widgets/web_menu_bar.dart` |
| `contact_person_number` | `AddressModel` | 16 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/order_successful_screen.dart` |
| `address` | `AddressModel` | 44 files | `lib/common/widgets/no_data_screen.dart`, `lib/common/widgets/footer_view.dart` |
| `additional_address` | `AddressModel` | 3 files | `lib/features/parcel/screens/parcel_location_screen.dart`, `lib/features/parcel/widgets/receiver_details_botton_sheet_widget.dart` |
| `latitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `longitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `zone_ids` | `AddressModel` | 30 files | `lib/main.dart`, `lib/main_dev.dart` |
| `_method` | `AddressModel` | 5 files | `lib/api/curl_logger_interceptor.dart`, `lib/features/payment/controllers/dhamen_controller.dart` |
| `contact_person_name` | `AddressModel` | 14 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `road` | `AddressModel` | 9 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `house` | `AddressModel` | 11 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `floor` | `AddressModel` | 15 files | `lib/helper/price_converter.dart`, `lib/helper/date_converter.dart` |
| `area_ids` | `AddressModel` | 6 files | `lib/api/api_client.dart`, `lib/features/store/domain/repositories/store_repository.dart` |
| `contact_person_email` | `AddressModel` | 33 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `total_size` | `CartSuggestItemModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `CartSuggestItemModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/recommended_product_model.dart` |
| `offset` | `CartSuggestItemModel` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `total_size` | `ItemModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `ItemModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `id` | `ItemModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `ItemModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `description` | `ItemModel` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `image_full_url` | `ItemModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `category_id` | `ItemModel` | 4 files | `lib/features/home/widgets/web/web_featured_categories_view_widget.dart`, `lib/features/home/widgets/views/featured_categories_view.dart` |
| `price` | `ItemModel` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `tax` | `ItemModel` | 7 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `discount` | `ItemModel` | 44 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `discount_type` | `ItemModel` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_starts` | `ItemModel` | 10 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_ends` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `store_id` | `ItemModel` | 39 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `store_name` | `ItemModel` | 17 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `zone_id` | `ItemModel` | 35 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `store_discount` | `ItemModel` | 20 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `schedule_order` | `ItemModel` | 8 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/card_design/store_card_with_distance.dart` |
| `avg_rating` | `ItemModel` | 32 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `rating_count` | `ItemModel` | 28 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `module_id` | `ItemModel` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `module_type` | `ItemModel` | 57 files | `lib/helper/taxi_helper.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `veg` | `ItemModel` | 11 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `stock` | `ItemModel` | 19 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `unit_type` | `ItemModel` | 16 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `available_date_starts` | `ItemModel` | 6 files | `lib/features/store/screens/campaign_screen.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `organic` | `ItemModel` | 3 files | `lib/common/widgets/organic_tag.dart`, `lib/features/home/widgets/views/special_offer_view.dart` |
| `maximum_cart_quantity` | `ItemModel` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/cart_count_view.dart` |
| `flash_sale` | `ItemModel` | 3 files | `lib/features/checkout/screens/checkout_screen.dart`, `lib/features/flash_sale/controllers/flash_sale_controller.dart` |
| `halal_tag_status` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `is_halal` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `is_prescription_required` | `ItemModel` | 6 files | `lib/features/cart/widgets/cart_item_widget.dart`, `lib/features/item/screens/item_details_screen.dart` |
| ... | ... | ... | *151 more required fields* |

## orderCancellationUri (`/api/v1/customer/order/cancellation-reasons` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `total_size` | `CancellationData` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `CancellationData` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `offset` | `CancellationData` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `id` | `CancellationData` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `reason` | `CancellationData` | 5 files | `lib/features/chat/screens/chat_screen.dart`, `lib/features/order/widgets/cancellation_dialogue_widget.dart` |
| `user_type` | `CancellationData` | 2 files | `lib/features/chat/widgets/message_bubble_widget.dart`, `lib/features/controller_screen/models/controller_model.dart` |
| `status` | `CancellationData` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `CancellationData` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `CancellationData` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `total_size` | `OrderCancellationBody` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `OrderCancellationBody` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `offset` | `OrderCancellationBody` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `id` | `OrderCancellationBody` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `reason` | `OrderCancellationBody` | 5 files | `lib/features/chat/screens/chat_screen.dart`, `lib/features/order/widgets/cancellation_dialogue_widget.dart` |
| `user_type` | `OrderCancellationBody` | 2 files | `lib/features/chat/widgets/message_bubble_widget.dart`, `lib/features/controller_screen/models/controller_model.dart` |
| `status` | `OrderCancellationBody` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `OrderCancellationBody` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `OrderCancellationBody` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `id` | `OrderDetailsModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `item_id` | `OrderDetailsModel` | 4 files | `lib/features/cart/controllers/cart_controller.dart`, `lib/features/cart/domain/models/online_cart_model.dart` |
| `order_id` | `OrderDetailsModel` | 22 files | `lib/helper/notification_helper.dart`, `lib/helper/splash_route_helper.dart` |
| `price` | `OrderDetailsModel` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `item_details` | `OrderDetailsModel` | 4 files | `lib/features/review/widgets/item_review_widget.dart`, `lib/features/order/screens/order_details_screen.dart` |
| `discount_type` | `OrderDetailsModel` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `quantity` | `OrderDetailsModel` | 16 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/cart_count_view.dart` |
| `created_at` | `OrderDetailsModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `OrderDetailsModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `item_campaign_id` | `OrderDetailsModel` | 2 files | `lib/features/order/screens/order_details_screen.dart`, `lib/features/order/widgets/order_info_widget.dart` |
| `image_full_url` | `OrderDetailsModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `is_guest` | `OrderDetailsModel` | 3 files | `lib/features/order/screens/order_details_screen.dart`, `lib/features/cart/domain/models/online_cart_model.dart` |
| `name` | `OrderDetailsModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `total_size` | `PaginatedOrderModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `PaginatedOrderModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `id` | `PaginatedOrderModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `user_id` | `PaginatedOrderModel` | 8 files | `lib/features/payment/screens/payment_webview_screen.dart`, `lib/features/payment/screens/payment_screen.dart` |
| `order_amount` | `PaginatedOrderModel` | 9 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/payment_failed_dialog.dart` |
| `coupon_discount_amount` | `PaginatedOrderModel` | 1 files | `lib/features/order/screens/order_details_screen.dart` |
| `payment_status` | `PaginatedOrderModel` | 6 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/order_successfull_dialog.dart` |
| `order_status` | `PaginatedOrderModel` | 12 files | `lib/features/dashboard/widgets/running_order_view_widget.dart`, `lib/features/checkout/screens/order_successful_screen.dart` |
| `total_tax_amount` | `PaginatedOrderModel` | 1 files | `lib/features/order/screens/order_details_screen.dart` |
| `payment_method` | `PaginatedOrderModel` | 7 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/order_successfull_dialog.dart` |
| `order_note` | `PaginatedOrderModel` | 1 files | `lib/features/order/widgets/order_info_widget.dart` |
| `order_type` | `PaginatedOrderModel` | 18 files | `lib/features/cart/widgets/delivery_option_button_widget.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `created_at` | `PaginatedOrderModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `PaginatedOrderModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `delivery_charge` | `PaginatedOrderModel` | 5 files | `lib/features/checkout/widgets/top_section.dart`, `lib/features/checkout/widgets/coupon_section.dart` |
| `schedule_at` | `PaginatedOrderModel` | 3 files | `lib/features/order/screens/guest_track_order_screen.dart`, `lib/features/order/widgets/order_banner_view_widget.dart` |
| `otp` | `PaginatedOrderModel` | 13 files | `lib/helper/notification_helper.dart`, `lib/helper/centralize_login_helper.dart` |
| `pending` | `PaginatedOrderModel` | 2 files | `lib/features/dashboard/widgets/running_order_view_widget.dart`, `lib/features/order/screens/guest_track_order_screen.dart` |
| `accepted` | `PaginatedOrderModel` | 3 files | `lib/features/dashboard/widgets/running_order_view_widget.dart`, `lib/features/order/screens/guest_track_order_screen.dart` |
| ... | ... | ... | *70 more required fields* |

## cartStoreSuggestedItemsUri (`/api/v1/items/suggested` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `AddressModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `address_type` | `AddressModel` | 16 files | `lib/common/widgets/address_widget.dart`, `lib/common/widgets/web_menu_bar.dart` |
| `contact_person_number` | `AddressModel` | 16 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/order_successful_screen.dart` |
| `address` | `AddressModel` | 44 files | `lib/common/widgets/no_data_screen.dart`, `lib/common/widgets/footer_view.dart` |
| `additional_address` | `AddressModel` | 3 files | `lib/features/parcel/screens/parcel_location_screen.dart`, `lib/features/parcel/widgets/receiver_details_botton_sheet_widget.dart` |
| `latitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `longitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `zone_ids` | `AddressModel` | 30 files | `lib/main.dart`, `lib/main_dev.dart` |
| `_method` | `AddressModel` | 5 files | `lib/api/curl_logger_interceptor.dart`, `lib/features/payment/controllers/dhamen_controller.dart` |
| `contact_person_name` | `AddressModel` | 14 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `road` | `AddressModel` | 9 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `house` | `AddressModel` | 11 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `floor` | `AddressModel` | 15 files | `lib/helper/price_converter.dart`, `lib/helper/date_converter.dart` |
| `area_ids` | `AddressModel` | 6 files | `lib/api/api_client.dart`, `lib/features/store/domain/repositories/store_repository.dart` |
| `contact_person_email` | `AddressModel` | 33 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `total_size` | `CartSuggestItemModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `CartSuggestItemModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/recommended_product_model.dart` |
| `offset` | `CartSuggestItemModel` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `total_size` | `ItemModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `ItemModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `id` | `ItemModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `ItemModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `description` | `ItemModel` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `image_full_url` | `ItemModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `category_id` | `ItemModel` | 4 files | `lib/features/home/widgets/web/web_featured_categories_view_widget.dart`, `lib/features/home/widgets/views/featured_categories_view.dart` |
| `price` | `ItemModel` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `tax` | `ItemModel` | 7 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `discount` | `ItemModel` | 44 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `discount_type` | `ItemModel` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_starts` | `ItemModel` | 10 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_ends` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `store_id` | `ItemModel` | 39 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `store_name` | `ItemModel` | 17 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `zone_id` | `ItemModel` | 35 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `store_discount` | `ItemModel` | 20 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `schedule_order` | `ItemModel` | 8 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/card_design/store_card_with_distance.dart` |
| `avg_rating` | `ItemModel` | 32 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `rating_count` | `ItemModel` | 28 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `module_id` | `ItemModel` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `module_type` | `ItemModel` | 57 files | `lib/helper/taxi_helper.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `veg` | `ItemModel` | 11 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `stock` | `ItemModel` | 19 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `unit_type` | `ItemModel` | 16 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `available_date_starts` | `ItemModel` | 6 files | `lib/features/store/screens/campaign_screen.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `organic` | `ItemModel` | 3 files | `lib/common/widgets/organic_tag.dart`, `lib/features/home/widgets/views/special_offer_view.dart` |
| `maximum_cart_quantity` | `ItemModel` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/cart_count_view.dart` |
| `flash_sale` | `ItemModel` | 3 files | `lib/features/checkout/screens/checkout_screen.dart`, `lib/features/flash_sale/controllers/flash_sale_controller.dart` |
| `halal_tag_status` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `is_halal` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `is_prescription_required` | `ItemModel` | 6 files | `lib/features/cart/widgets/cart_item_widget.dart`, `lib/features/item/screens/item_details_screen.dart` |
| ... | ... | ... | *151 more required fields* |

## landingPageUri (`/api/v1/flutter-landing-page` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `AddressModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `address_type` | `AddressModel` | 16 files | `lib/common/widgets/address_widget.dart`, `lib/common/widgets/web_menu_bar.dart` |
| `contact_person_number` | `AddressModel` | 16 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/order_successful_screen.dart` |
| `address` | `AddressModel` | 44 files | `lib/common/widgets/no_data_screen.dart`, `lib/common/widgets/footer_view.dart` |
| `additional_address` | `AddressModel` | 3 files | `lib/features/parcel/screens/parcel_location_screen.dart`, `lib/features/parcel/widgets/receiver_details_botton_sheet_widget.dart` |
| `latitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `longitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `zone_ids` | `AddressModel` | 30 files | `lib/main.dart`, `lib/main_dev.dart` |
| `_method` | `AddressModel` | 5 files | `lib/api/curl_logger_interceptor.dart`, `lib/features/payment/controllers/dhamen_controller.dart` |
| `contact_person_name` | `AddressModel` | 14 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `road` | `AddressModel` | 9 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `house` | `AddressModel` | 11 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `floor` | `AddressModel` | 15 files | `lib/helper/price_converter.dart`, `lib/helper/date_converter.dart` |
| `area_ids` | `AddressModel` | 6 files | `lib/api/api_client.dart`, `lib/features/store/domain/repositories/store_repository.dart` |
| `contact_person_email` | `AddressModel` | 33 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `fixed_header_title` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `fixed_header_sub_title` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `fixed_header_image_full_url` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `fixed_module_title` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `fixed_module_sub_title` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `fixed_location_title` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `join_seller_title` | `LandingModel` | 1 files | `lib/features/location/widgets/registration_card_widget.dart` |
| `join_seller_sub_title` | `LandingModel` | 1 files | `lib/features/location/widgets/registration_card_widget.dart` |
| `join_seller_button_name` | `LandingModel` | 1 files | `lib/features/location/widgets/registration_card_widget.dart` |
| `join_delivery_man_title` | `LandingModel` | 1 files | `lib/features/location/widgets/registration_card_widget.dart` |
| `join_delivery_man_sub_title` | `LandingModel` | 1 files | `lib/features/location/widgets/registration_card_widget.dart` |
| `join_delivery_man_button_name` | `LandingModel` | 1 files | `lib/features/location/widgets/registration_card_widget.dart` |
| `download_user_app_title` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `download_user_app_sub_title` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `download_user_app_image_full_url` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `download_user_app_links` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `available_zone_status` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `available_zone_title` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `available_zone_short_description` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `available_zone_image_full_url` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `join_seller_status` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `join_delivery_man_status` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `id` | `LandingModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `title` | `LandingModel` | 72 files | `lib/helper/notification_helper.dart`, `lib/common/widgets/custom_app_bar.dart` |
| `image_full_url` | `LandingModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `status` | `LandingModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `LandingModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `LandingModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `translationable_type` | `LandingModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/item/domain/models/common_condition_model.dart` |
| `translationable_id` | `LandingModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/item/domain/models/common_condition_model.dart` |
| `locale` | `LandingModel` | 35 files | `lib/main.dart`, `lib/main_dev.dart` |
| `key` | `LandingModel` | 427 files | `lib/main.dart`, `lib/main_dev.dart` |
| `value` | `LandingModel` | 36 files | `lib/local/cache_response.g.dart`, `lib/api/curl_logger_interceptor.dart` |
| `playstore_url_status` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| `playstore_url` | `LandingModel` | 1 files | `lib/features/location/screens/web_landing_page.dart` |
| ... | ... | ... | *19 more required fields* |

## mostTipsUri (`/api/v1/most-tips` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `OfflineMethodModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `method_name` | `OfflineMethodModel` | 3 files | `lib/features/checkout/widgets/payment_section.dart`, `lib/features/payment/widgets/offline_payment_button.dart` |
| `status` | `OfflineMethodModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `OfflineMethodModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `OfflineMethodModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `input_name` | `OfflineMethodModel` | 3 files | `lib/features/payment/screens/offline_payment_screen.dart`, `lib/features/order/widgets/order_info_widget.dart` |
| `input_data` | `OfflineMethodModel` | 3 files | `lib/features/payment/screens/offline_payment_screen.dart`, `lib/features/order/widgets/order_info_widget.dart` |
| `customer_input` | `OfflineMethodModel` | 1 files | `lib/features/payment/screens/offline_payment_screen.dart` |
| `customer_placeholder` | `OfflineMethodModel` | 1 files | `lib/features/payment/screens/offline_payment_screen.dart` |
| `is_required` | `OfflineMethodModel` | 1 files | `lib/features/payment/screens/offline_payment_screen.dart` |
| `order_type` | `PlaceOrderBodyModel` | 19 files | `lib/features/cart/widgets/delivery_option_button_widget.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `payment_method` | `PlaceOrderBodyModel` | 8 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/order_successfull_dialog.dart` |
| `order_note` | `PlaceOrderBodyModel` | 2 files | `lib/features/order/widgets/order_info_widget.dart`, `lib/features/order/domain/models/order_model.dart` |
| `coupon_code` | `PlaceOrderBodyModel` | 1 files | `lib/features/order/domain/models/order_model.dart` |
| `store_id` | `PlaceOrderBodyModel` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `schedule_at` | `PlaceOrderBodyModel` | 4 files | `lib/features/order/screens/guest_track_order_screen.dart`, `lib/features/order/widgets/order_banner_view_widget.dart` |
| `address` | `PlaceOrderBodyModel` | 45 files | `lib/common/widgets/no_data_screen.dart`, `lib/common/widgets/footer_view.dart` |
| `receiver_details` | `PlaceOrderBodyModel` | 6 files | `lib/features/order/screens/order_tracking_screen.dart`, `lib/features/order/widgets/traking_map_widget.dart` |
| `latitude` | `PlaceOrderBodyModel` | 48 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `longitude` | `PlaceOrderBodyModel` | 48 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `contact_person_name` | `PlaceOrderBodyModel` | 15 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `contact_person_number` | `PlaceOrderBodyModel` | 17 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/order_successful_screen.dart` |
| `address_type` | `PlaceOrderBodyModel` | 17 files | `lib/common/widgets/address_widget.dart`, `lib/common/widgets/web_menu_bar.dart` |
| `charge_payer` | `PlaceOrderBodyModel` | 2 files | `lib/features/order/widgets/order_info_widget.dart`, `lib/features/order/domain/models/order_model.dart` |
| `road` | `PlaceOrderBodyModel` | 10 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `apartment` | `PlaceOrderBodyModel` | 12 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `floor` | `PlaceOrderBodyModel` | 16 files | `lib/helper/price_converter.dart`, `lib/helper/date_converter.dart` |
| `dm_tips` | `PlaceOrderBodyModel` | 3 files | `lib/features/order/screens/order_details_screen.dart`, `lib/features/order/widgets/order_calcuation_widget.dart` |
| `unavailable_item_note` | `PlaceOrderBodyModel` | 2 files | `lib/features/order/widgets/order_info_widget.dart`, `lib/features/order/domain/models/order_model.dart` |
| `delivery_instruction` | `PlaceOrderBodyModel` | 2 files | `lib/features/order/widgets/order_info_widget.dart`, `lib/features/order/domain/models/order_model.dart` |
| `cutlery` | `PlaceOrderBodyModel` | 4 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/order/widgets/order_info_widget.dart` |
| `guest_id` | `PlaceOrderBodyModel` | 11 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/payment_failed_dialog.dart` |
| `extra_packaging_amount` | `PlaceOrderBodyModel` | 7 files | `lib/features/cart/widgets/extra_packaging_widget.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `password` | `PlaceOrderBodyModel` | 7 files | `lib/features/profile/domain/repositories/profile_repository.dart`, `lib/features/verification/screens/new_pass_screen.dart` |
| `item_id` | `PlaceOrderBodyModel` | 5 files | `lib/features/cart/controllers/cart_controller.dart`, `lib/features/cart/domain/models/online_cart_model.dart` |
| `item_campaign_id` | `PlaceOrderBodyModel` | 3 files | `lib/features/order/screens/order_details_screen.dart`, `lib/features/order/widgets/order_info_widget.dart` |
| `price` | `PlaceOrderBodyModel` | 32 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `variant` | `PlaceOrderBodyModel` | 1 files | `lib/features/order/domain/models/order_details_model.dart` |
| `quantity` | `PlaceOrderBodyModel` | 17 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/cart_count_view.dart` |
| `add_on_ids` | `PlaceOrderBodyModel` | 5 files | `lib/features/cart/widgets/cart_item_widget.dart`, `lib/features/cart/domain/services/cart_service.dart` |
| `add_on_qtys` | `PlaceOrderBodyModel` | 2 files | `lib/features/cart/domain/services/cart_service.dart`, `lib/features/cart/domain/models/online_cart_model.dart` |
| `model` | `PlaceOrderBodyModel` | 1 files | `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart` |
| `item_type` | `PlaceOrderBodyModel` | 1 files | `lib/features/cart/domain/models/online_cart_model.dart` |
| `name` | `PlaceOrderBodyModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `values` | `PlaceOrderBodyModel` | 4 files | `lib/flavour.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `label` | `PlaceOrderBodyModel` | 6 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/features/favourite/widgets/fav_store_card_widget.dart` |

## addFundUri (`/api/v1/customer/wallet/add-fund` - `POST`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `FundBonusModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `title` | `FundBonusModel` | 72 files | `lib/helper/notification_helper.dart`, `lib/common/widgets/custom_app_bar.dart` |
| `description` | `FundBonusModel` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `bonus_type` | `FundBonusModel` | 2 files | `lib/features/wallet/widgets/web_bonus_banner_widget.dart`, `lib/features/wallet/widgets/bonus_banner_widget.dart` |
| `bonus_amount` | `FundBonusModel` | 2 files | `lib/features/wallet/widgets/web_bonus_banner_widget.dart`, `lib/features/wallet/widgets/bonus_banner_widget.dart` |
| `minimum_add_amount` | `FundBonusModel` | 2 files | `lib/features/wallet/widgets/web_bonus_banner_widget.dart`, `lib/features/wallet/widgets/bonus_banner_widget.dart` |
| `start_date` | `FundBonusModel` | 7 files | `lib/features/coupon/widgets/coupon_card_widget.dart`, `lib/features/store/domain/models/store_model.dart` |
| `end_date` | `FundBonusModel` | 9 files | `lib/features/wallet/widgets/web_bonus_banner_widget.dart`, `lib/features/wallet/widgets/bonus_banner_widget.dart` |
| `status` | `FundBonusModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `FundBonusModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `FundBonusModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `translationable_type` | `FundBonusModel` | 10 files | `lib/features/item/domain/models/common_condition_model.dart`, `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart` |
| `translationable_id` | `FundBonusModel` | 10 files | `lib/features/item/domain/models/common_condition_model.dart`, `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart` |
| `locale` | `FundBonusModel` | 35 files | `lib/main.dart`, `lib/main_dev.dart` |
| `key` | `FundBonusModel` | 427 files | `lib/main.dart`, `lib/main_dev.dart` |
| `value` | `FundBonusModel` | 36 files | `lib/local/cache_response.g.dart`, `lib/api/curl_logger_interceptor.dart` |
| `total_size` | `TransactionModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `TransactionModel` | 13 files | `lib/features/store/domain/models/cart_suggested_item_model.dart`, `lib/features/store/domain/models/recommended_product_model.dart` |
| `offset` | `TransactionModel` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `user_id` | `TransactionModel` | 8 files | `lib/features/payment/screens/payment_webview_screen.dart`, `lib/features/payment/screens/payment_screen.dart` |
| `credit` | `TransactionModel` | 1 files | `lib/common/widgets/history_item_widget.dart` |
| `debit` | `TransactionModel` | 1 files | `lib/common/widgets/history_item_widget.dart` |
| `admin_bonus` | `TransactionModel` | 1 files | `lib/common/widgets/history_item_widget.dart` |
| `transaction_type` | `TransactionModel` | 1 files | `lib/common/widgets/history_item_widget.dart` |
| `reference` | `TransactionModel` | 3 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/location/domain/models/prediction_model.dart` |

## walletBonusUri (`/api/v1/customer/wallet/bonuses` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `FundBonusModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `title` | `FundBonusModel` | 72 files | `lib/helper/notification_helper.dart`, `lib/common/widgets/custom_app_bar.dart` |
| `description` | `FundBonusModel` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `bonus_type` | `FundBonusModel` | 2 files | `lib/features/wallet/widgets/web_bonus_banner_widget.dart`, `lib/features/wallet/widgets/bonus_banner_widget.dart` |
| `bonus_amount` | `FundBonusModel` | 2 files | `lib/features/wallet/widgets/web_bonus_banner_widget.dart`, `lib/features/wallet/widgets/bonus_banner_widget.dart` |
| `minimum_add_amount` | `FundBonusModel` | 2 files | `lib/features/wallet/widgets/web_bonus_banner_widget.dart`, `lib/features/wallet/widgets/bonus_banner_widget.dart` |
| `start_date` | `FundBonusModel` | 7 files | `lib/features/coupon/widgets/coupon_card_widget.dart`, `lib/features/store/domain/models/store_model.dart` |
| `end_date` | `FundBonusModel` | 9 files | `lib/features/wallet/widgets/web_bonus_banner_widget.dart`, `lib/features/wallet/widgets/bonus_banner_widget.dart` |
| `status` | `FundBonusModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `FundBonusModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `FundBonusModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `translationable_type` | `FundBonusModel` | 10 files | `lib/features/item/domain/models/common_condition_model.dart`, `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart` |
| `translationable_id` | `FundBonusModel` | 10 files | `lib/features/item/domain/models/common_condition_model.dart`, `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart` |
| `locale` | `FundBonusModel` | 35 files | `lib/main.dart`, `lib/main_dev.dart` |
| `key` | `FundBonusModel` | 427 files | `lib/main.dart`, `lib/main_dev.dart` |
| `value` | `FundBonusModel` | 36 files | `lib/local/cache_response.g.dart`, `lib/api/curl_logger_interceptor.dart` |
| `total_size` | `TransactionModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `TransactionModel` | 13 files | `lib/features/store/domain/models/cart_suggested_item_model.dart`, `lib/features/store/domain/models/recommended_product_model.dart` |
| `offset` | `TransactionModel` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `user_id` | `TransactionModel` | 8 files | `lib/features/payment/screens/payment_webview_screen.dart`, `lib/features/payment/screens/payment_screen.dart` |
| `credit` | `TransactionModel` | 1 files | `lib/common/widgets/history_item_widget.dart` |
| `debit` | `TransactionModel` | 1 files | `lib/common/widgets/history_item_widget.dart` |
| `admin_bonus` | `TransactionModel` | 1 files | `lib/common/widgets/history_item_widget.dart` |
| `transaction_type` | `TransactionModel` | 1 files | `lib/common/widgets/history_item_widget.dart` |
| `reference` | `TransactionModel` | 3 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/location/domain/models/prediction_model.dart` |

## guestLoginUri (`/api/v1/auth/guest/request` - `POST`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `AddressModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `address_type` | `AddressModel` | 16 files | `lib/common/widgets/address_widget.dart`, `lib/common/widgets/web_menu_bar.dart` |
| `contact_person_number` | `AddressModel` | 16 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/order_successful_screen.dart` |
| `address` | `AddressModel` | 44 files | `lib/common/widgets/no_data_screen.dart`, `lib/common/widgets/footer_view.dart` |
| `additional_address` | `AddressModel` | 3 files | `lib/features/parcel/screens/parcel_location_screen.dart`, `lib/features/parcel/widgets/receiver_details_botton_sheet_widget.dart` |
| `latitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `longitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `zone_ids` | `AddressModel` | 30 files | `lib/main.dart`, `lib/main_dev.dart` |
| `_method` | `AddressModel` | 5 files | `lib/api/curl_logger_interceptor.dart`, `lib/features/payment/controllers/dhamen_controller.dart` |
| `contact_person_name` | `AddressModel` | 14 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `road` | `AddressModel` | 9 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `house` | `AddressModel` | 11 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `floor` | `AddressModel` | 15 files | `lib/helper/price_converter.dart`, `lib/helper/date_converter.dart` |
| `area_ids` | `AddressModel` | 6 files | `lib/api/api_client.dart`, `lib/features/store/domain/repositories/store_repository.dart` |
| `contact_person_email` | `AddressModel` | 33 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `f_name` | `SignUpBodyModel` | 23 files | `lib/features/menu/screens/menu_screen.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `l_name` | `SignUpBodyModel` | 23 files | `lib/features/menu/screens/menu_screen.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `phone` | `SignUpBodyModel` | 45 files | `lib/helper/custom_validator.dart`, `lib/common/widgets/my_text_field.dart` |
| `email` | `SignUpBodyModel` | 35 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `password` | `SignUpBodyModel` | 6 files | `lib/features/profile/domain/repositories/profile_repository.dart`, `lib/features/verification/screens/new_pass_screen.dart` |
| `ref_code` | `SignUpBodyModel` | 2 files | `lib/features/refer_and_earn/screens/refer_and_earn_screen.dart`, `lib/features/profile/domain/models/userinfo_model.dart` |
| `cm_firebase_token` | `SignUpBodyModel` | 1 files | `lib/features/auth/domain/models/social_log_in_body.dart` |
| `guest_id` | `SignUpBodyModel` | 10 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/payment_failed_dialog.dart` |
| `name` | `SignUpBodyModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `email` | `SocialLogInBody` | 35 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `token` | `SocialLogInBody` | 17 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `medium` | `SocialLogInBody` | 2 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/checkout/controllers/checkout_controller.dart` |
| `phone` | `SocialLogInBody` | 45 files | `lib/helper/custom_validator.dart`, `lib/common/widgets/my_text_field.dart` |
| `cm_firebase_token` | `SocialLogInBody` | 1 files | `lib/features/auth/domain/models/signup_body_model.dart` |
| `access_token` | `SocialLogInBody` | 1 files | `lib/features/auth/widgets/social_login_widget.dart` |
| `login_type` | `SocialLogInBody` | 6 files | `lib/features/verification/screens/verification_screen.dart`, `lib/features/auth/screens/new_user_setup_screen.dart` |
| `verified` | `SocialLogInBody` | 1 files | `lib/features/auth/widgets/sign_in/existing_user_bottom_sheet.dart` |
| `guest_id` | `SocialLogInBody` | 10 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/payment_failed_dialog.dart` |
| `platform` | `SocialLogInBody` | 1 files | `lib/features/upload_doc/controller/upload_doc_controller.dart` |

## offlineMethodListUri (`/api/v1/offline_payment_method_list` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `OfflineMethodModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `method_name` | `OfflineMethodModel` | 3 files | `lib/features/checkout/widgets/payment_section.dart`, `lib/features/payment/widgets/offline_payment_button.dart` |
| `status` | `OfflineMethodModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `OfflineMethodModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `OfflineMethodModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `input_name` | `OfflineMethodModel` | 3 files | `lib/features/payment/screens/offline_payment_screen.dart`, `lib/features/order/widgets/order_info_widget.dart` |
| `input_data` | `OfflineMethodModel` | 3 files | `lib/features/payment/screens/offline_payment_screen.dart`, `lib/features/order/widgets/order_info_widget.dart` |
| `customer_input` | `OfflineMethodModel` | 1 files | `lib/features/payment/screens/offline_payment_screen.dart` |
| `customer_placeholder` | `OfflineMethodModel` | 1 files | `lib/features/payment/screens/offline_payment_screen.dart` |
| `is_required` | `OfflineMethodModel` | 1 files | `lib/features/payment/screens/offline_payment_screen.dart` |
| `order_type` | `PlaceOrderBodyModel` | 19 files | `lib/features/cart/widgets/delivery_option_button_widget.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `payment_method` | `PlaceOrderBodyModel` | 8 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/order_successfull_dialog.dart` |
| `order_note` | `PlaceOrderBodyModel` | 2 files | `lib/features/order/widgets/order_info_widget.dart`, `lib/features/order/domain/models/order_model.dart` |
| `coupon_code` | `PlaceOrderBodyModel` | 1 files | `lib/features/order/domain/models/order_model.dart` |
| `store_id` | `PlaceOrderBodyModel` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `schedule_at` | `PlaceOrderBodyModel` | 4 files | `lib/features/order/screens/guest_track_order_screen.dart`, `lib/features/order/widgets/order_banner_view_widget.dart` |
| `address` | `PlaceOrderBodyModel` | 45 files | `lib/common/widgets/no_data_screen.dart`, `lib/common/widgets/footer_view.dart` |
| `receiver_details` | `PlaceOrderBodyModel` | 6 files | `lib/features/order/screens/order_tracking_screen.dart`, `lib/features/order/widgets/traking_map_widget.dart` |
| `latitude` | `PlaceOrderBodyModel` | 48 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `longitude` | `PlaceOrderBodyModel` | 48 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `contact_person_name` | `PlaceOrderBodyModel` | 15 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `contact_person_number` | `PlaceOrderBodyModel` | 17 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/order_successful_screen.dart` |
| `address_type` | `PlaceOrderBodyModel` | 17 files | `lib/common/widgets/address_widget.dart`, `lib/common/widgets/web_menu_bar.dart` |
| `charge_payer` | `PlaceOrderBodyModel` | 2 files | `lib/features/order/widgets/order_info_widget.dart`, `lib/features/order/domain/models/order_model.dart` |
| `road` | `PlaceOrderBodyModel` | 10 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `apartment` | `PlaceOrderBodyModel` | 12 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `floor` | `PlaceOrderBodyModel` | 16 files | `lib/helper/price_converter.dart`, `lib/helper/date_converter.dart` |
| `dm_tips` | `PlaceOrderBodyModel` | 3 files | `lib/features/order/screens/order_details_screen.dart`, `lib/features/order/widgets/order_calcuation_widget.dart` |
| `unavailable_item_note` | `PlaceOrderBodyModel` | 2 files | `lib/features/order/widgets/order_info_widget.dart`, `lib/features/order/domain/models/order_model.dart` |
| `delivery_instruction` | `PlaceOrderBodyModel` | 2 files | `lib/features/order/widgets/order_info_widget.dart`, `lib/features/order/domain/models/order_model.dart` |
| `cutlery` | `PlaceOrderBodyModel` | 4 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/order/widgets/order_info_widget.dart` |
| `guest_id` | `PlaceOrderBodyModel` | 11 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/payment_failed_dialog.dart` |
| `extra_packaging_amount` | `PlaceOrderBodyModel` | 7 files | `lib/features/cart/widgets/extra_packaging_widget.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `password` | `PlaceOrderBodyModel` | 7 files | `lib/features/profile/domain/repositories/profile_repository.dart`, `lib/features/verification/screens/new_pass_screen.dart` |
| `item_id` | `PlaceOrderBodyModel` | 5 files | `lib/features/cart/controllers/cart_controller.dart`, `lib/features/cart/domain/models/online_cart_model.dart` |
| `item_campaign_id` | `PlaceOrderBodyModel` | 3 files | `lib/features/order/screens/order_details_screen.dart`, `lib/features/order/widgets/order_info_widget.dart` |
| `price` | `PlaceOrderBodyModel` | 32 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `variant` | `PlaceOrderBodyModel` | 1 files | `lib/features/order/domain/models/order_details_model.dart` |
| `quantity` | `PlaceOrderBodyModel` | 17 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/cart_count_view.dart` |
| `add_on_ids` | `PlaceOrderBodyModel` | 5 files | `lib/features/cart/widgets/cart_item_widget.dart`, `lib/features/cart/domain/services/cart_service.dart` |
| `add_on_qtys` | `PlaceOrderBodyModel` | 2 files | `lib/features/cart/domain/services/cart_service.dart`, `lib/features/cart/domain/models/online_cart_model.dart` |
| `model` | `PlaceOrderBodyModel` | 1 files | `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart` |
| `item_type` | `PlaceOrderBodyModel` | 1 files | `lib/features/cart/domain/models/online_cart_model.dart` |
| `name` | `PlaceOrderBodyModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `values` | `PlaceOrderBodyModel` | 4 files | `lib/flavour.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `label` | `PlaceOrderBodyModel` | 6 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/features/favourite/widgets/fav_store_card_widget.dart` |

## offlinePaymentSaveInfoUri (`/api/v1/customer/order/offline-payment` - `POST`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `OfflineMethodModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `method_name` | `OfflineMethodModel` | 3 files | `lib/features/checkout/widgets/payment_section.dart`, `lib/features/payment/widgets/offline_payment_button.dart` |
| `status` | `OfflineMethodModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `OfflineMethodModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `OfflineMethodModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `input_name` | `OfflineMethodModel` | 3 files | `lib/features/payment/screens/offline_payment_screen.dart`, `lib/features/order/widgets/order_info_widget.dart` |
| `input_data` | `OfflineMethodModel` | 3 files | `lib/features/payment/screens/offline_payment_screen.dart`, `lib/features/order/widgets/order_info_widget.dart` |
| `customer_input` | `OfflineMethodModel` | 1 files | `lib/features/payment/screens/offline_payment_screen.dart` |
| `customer_placeholder` | `OfflineMethodModel` | 1 files | `lib/features/payment/screens/offline_payment_screen.dart` |
| `is_required` | `OfflineMethodModel` | 1 files | `lib/features/payment/screens/offline_payment_screen.dart` |

## offlinePaymentUpdateInfoUri (`/api/v1/customer/order/offline-payment-update` - `POST`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `OfflineMethodModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `method_name` | `OfflineMethodModel` | 3 files | `lib/features/checkout/widgets/payment_section.dart`, `lib/features/payment/widgets/offline_payment_button.dart` |
| `status` | `OfflineMethodModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `OfflineMethodModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `OfflineMethodModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `input_name` | `OfflineMethodModel` | 3 files | `lib/features/payment/screens/offline_payment_screen.dart`, `lib/features/order/widgets/order_info_widget.dart` |
| `input_data` | `OfflineMethodModel` | 3 files | `lib/features/payment/screens/offline_payment_screen.dart`, `lib/features/order/widgets/order_info_widget.dart` |
| `customer_input` | `OfflineMethodModel` | 1 files | `lib/features/payment/screens/offline_payment_screen.dart` |
| `customer_placeholder` | `OfflineMethodModel` | 1 files | `lib/features/payment/screens/offline_payment_screen.dart` |
| `is_required` | `OfflineMethodModel` | 1 files | `lib/features/payment/screens/offline_payment_screen.dart` |

## storeBannersUri (`/api/v1/banners/` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `AddressModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `address_type` | `AddressModel` | 16 files | `lib/common/widgets/address_widget.dart`, `lib/common/widgets/web_menu_bar.dart` |
| `contact_person_number` | `AddressModel` | 16 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/order_successful_screen.dart` |
| `address` | `AddressModel` | 44 files | `lib/common/widgets/no_data_screen.dart`, `lib/common/widgets/footer_view.dart` |
| `additional_address` | `AddressModel` | 3 files | `lib/features/parcel/screens/parcel_location_screen.dart`, `lib/features/parcel/widgets/receiver_details_botton_sheet_widget.dart` |
| `latitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `longitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `zone_ids` | `AddressModel` | 30 files | `lib/main.dart`, `lib/main_dev.dart` |
| `_method` | `AddressModel` | 5 files | `lib/api/curl_logger_interceptor.dart`, `lib/features/payment/controllers/dhamen_controller.dart` |
| `contact_person_name` | `AddressModel` | 14 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `road` | `AddressModel` | 9 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `house` | `AddressModel` | 11 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `floor` | `AddressModel` | 15 files | `lib/helper/price_converter.dart`, `lib/helper/date_converter.dart` |
| `area_ids` | `AddressModel` | 6 files | `lib/api/api_client.dart`, `lib/features/store/domain/repositories/store_repository.dart` |
| `contact_person_email` | `AddressModel` | 33 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `total_size` | `CartSuggestItemModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `CartSuggestItemModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/recommended_product_model.dart` |
| `offset` | `CartSuggestItemModel` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `total_size` | `ItemModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `ItemModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `id` | `ItemModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `ItemModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `description` | `ItemModel` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `image_full_url` | `ItemModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `category_id` | `ItemModel` | 4 files | `lib/features/home/widgets/web/web_featured_categories_view_widget.dart`, `lib/features/home/widgets/views/featured_categories_view.dart` |
| `price` | `ItemModel` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `tax` | `ItemModel` | 7 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `discount` | `ItemModel` | 44 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `discount_type` | `ItemModel` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_starts` | `ItemModel` | 10 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_ends` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `store_id` | `ItemModel` | 39 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `store_name` | `ItemModel` | 17 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `zone_id` | `ItemModel` | 35 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `store_discount` | `ItemModel` | 20 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `schedule_order` | `ItemModel` | 8 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/card_design/store_card_with_distance.dart` |
| `avg_rating` | `ItemModel` | 32 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `rating_count` | `ItemModel` | 28 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `module_id` | `ItemModel` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `module_type` | `ItemModel` | 57 files | `lib/helper/taxi_helper.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `veg` | `ItemModel` | 11 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `stock` | `ItemModel` | 19 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `unit_type` | `ItemModel` | 16 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `available_date_starts` | `ItemModel` | 6 files | `lib/features/store/screens/campaign_screen.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `organic` | `ItemModel` | 3 files | `lib/common/widgets/organic_tag.dart`, `lib/features/home/widgets/views/special_offer_view.dart` |
| `maximum_cart_quantity` | `ItemModel` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/cart_count_view.dart` |
| `flash_sale` | `ItemModel` | 3 files | `lib/features/checkout/screens/checkout_screen.dart`, `lib/features/flash_sale/controllers/flash_sale_controller.dart` |
| `halal_tag_status` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `is_halal` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `is_prescription_required` | `ItemModel` | 6 files | `lib/features/cart/widgets/cart_item_widget.dart`, `lib/features/item/screens/item_details_screen.dart` |
| ... | ... | ... | *151 more required fields* |

## recommendedItemsUri (`/api/v1/items/recommended?filter=` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `total_size` | `BasicMedicineModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `BasicMedicineModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `offset` | `BasicMedicineModel` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `id` | `BasicMedicineModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `position` | `BasicMedicineModel` | 36 files | `lib/helper/scroll_helper.dart`, `lib/common/widgets/paginated_list_view.dart` |
| `name` | `BasicMedicineModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `unit` | `BasicMedicineModel` | 16 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `created_at` | `BasicMedicineModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `BasicMedicineModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `module_name` | `BasicMedicineModel` | 12 files | `lib/common/widgets/custom_navigation_drawer.dart`, `lib/common/widgets/card_design/store_card_with_distance.dart` |
| `module_type` | `BasicMedicineModel` | 57 files | `lib/helper/taxi_helper.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `thumbnail` | `BasicMedicineModel` | 4 files | `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart`, `lib/features/flash_sale/domain/models/product_flash_sale.dart` |
| `status` | `BasicMedicineModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `stores_count` | `BasicMedicineModel` | 5 files | `lib/features/home/widgets/banner_view.dart`, `lib/common/models/module_model.dart` |
| `icon` | `BasicMedicineModel` | 31 files | `lib/common/widgets/cancellation_dialog.dart`, `lib/common/widgets/menu_drawer.dart` |
| `theme_id` | `BasicMedicineModel` | 5 files | `lib/features/home/widgets/banner_view.dart`, `lib/common/models/module_model.dart` |
| `description` | `BasicMedicineModel` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `all_zone_service` | `BasicMedicineModel` | 3 files | `lib/features/flash_sale/domain/models/product_flash_sale.dart`, `lib/features/flash_sale/domain/models/flash_sale_model.dart` |
| `image` | `BasicMedicineModel` | 20 files | `lib/helper/notification_helper.dart`, `lib/helper/marker_helper.dart` |
| `parent_id` | `BasicMedicineModel` | 1 files | `lib/features/search/domain/models/popular_categories_model.dart` |
| `priority` | `BasicMedicineModel` | 1 files | `lib/features/search/domain/models/popular_categories_model.dart` |
| `module_id` | `BasicMedicineModel` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `slug` | `BasicMedicineModel` | 6 files | `lib/features/store/screens/store_screen.dart`, `lib/features/store/controllers/store_controller.dart` |
| `featured` | `BasicMedicineModel` | 6 files | `lib/common/widgets/card_design/store_card_with_distance.dart`, `lib/features/store/widgets/store_description_view_widget.dart` |
| `id` | `CommonConditionModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `CommonConditionModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `slug` | `CommonConditionModel` | 6 files | `lib/features/store/screens/store_screen.dart`, `lib/features/store/controllers/store_controller.dart` |
| `status` | `CommonConditionModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `CommonConditionModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `CommonConditionModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `items_count` | `CommonConditionModel` | 1 files | `lib/features/brands/domain/models/brands_model.dart` |
| `translationable_type` | `CommonConditionModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart` |
| `translationable_id` | `CommonConditionModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart` |
| `locale` | `CommonConditionModel` | 35 files | `lib/main.dart`, `lib/main_dev.dart` |
| `key` | `CommonConditionModel` | 427 files | `lib/main.dart`, `lib/main_dev.dart` |
| `value` | `CommonConditionModel` | 36 files | `lib/local/cache_response.g.dart`, `lib/api/curl_logger_interceptor.dart` |
| `total_size` | `Item` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `Item` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `id` | `Item` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `Item` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `description` | `Item` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `image_full_url` | `Item` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `category_id` | `Item` | 4 files | `lib/features/home/widgets/web/web_featured_categories_view_widget.dart`, `lib/features/home/widgets/views/featured_categories_view.dart` |
| `price` | `Item` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `tax` | `Item` | 7 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `discount` | `Item` | 44 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `discount_type` | `Item` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_starts` | `Item` | 10 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_ends` | `Item` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `store_id` | `Item` | 39 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| ... | ... | ... | *74 more required fields* |

## visitAgainStoreUri (`/api/v1/customer/visit-again` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `AddressModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `address_type` | `AddressModel` | 16 files | `lib/common/widgets/address_widget.dart`, `lib/common/widgets/web_menu_bar.dart` |
| `contact_person_number` | `AddressModel` | 16 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/order_successful_screen.dart` |
| `address` | `AddressModel` | 44 files | `lib/common/widgets/no_data_screen.dart`, `lib/common/widgets/footer_view.dart` |
| `additional_address` | `AddressModel` | 3 files | `lib/features/parcel/screens/parcel_location_screen.dart`, `lib/features/parcel/widgets/receiver_details_botton_sheet_widget.dart` |
| `latitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `longitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `zone_ids` | `AddressModel` | 30 files | `lib/main.dart`, `lib/main_dev.dart` |
| `_method` | `AddressModel` | 5 files | `lib/api/curl_logger_interceptor.dart`, `lib/features/payment/controllers/dhamen_controller.dart` |
| `contact_person_name` | `AddressModel` | 14 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `road` | `AddressModel` | 9 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `house` | `AddressModel` | 11 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `floor` | `AddressModel` | 15 files | `lib/helper/price_converter.dart`, `lib/helper/date_converter.dart` |
| `area_ids` | `AddressModel` | 6 files | `lib/api/api_client.dart`, `lib/features/store/domain/repositories/store_repository.dart` |
| `contact_person_email` | `AddressModel` | 33 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `total_size` | `CartSuggestItemModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `CartSuggestItemModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/recommended_product_model.dart` |
| `offset` | `CartSuggestItemModel` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `total_size` | `ItemModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `ItemModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `id` | `ItemModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `ItemModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `description` | `ItemModel` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `image_full_url` | `ItemModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `category_id` | `ItemModel` | 4 files | `lib/features/home/widgets/web/web_featured_categories_view_widget.dart`, `lib/features/home/widgets/views/featured_categories_view.dart` |
| `price` | `ItemModel` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `tax` | `ItemModel` | 7 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `discount` | `ItemModel` | 44 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `discount_type` | `ItemModel` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_starts` | `ItemModel` | 10 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_ends` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `store_id` | `ItemModel` | 39 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `store_name` | `ItemModel` | 17 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `zone_id` | `ItemModel` | 35 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `store_discount` | `ItemModel` | 20 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `schedule_order` | `ItemModel` | 8 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/card_design/store_card_with_distance.dart` |
| `avg_rating` | `ItemModel` | 32 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `rating_count` | `ItemModel` | 28 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `module_id` | `ItemModel` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `module_type` | `ItemModel` | 57 files | `lib/helper/taxi_helper.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `veg` | `ItemModel` | 11 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `stock` | `ItemModel` | 19 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `unit_type` | `ItemModel` | 16 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `available_date_starts` | `ItemModel` | 6 files | `lib/features/store/screens/campaign_screen.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `organic` | `ItemModel` | 3 files | `lib/common/widgets/organic_tag.dart`, `lib/features/home/widgets/views/special_offer_view.dart` |
| `maximum_cart_quantity` | `ItemModel` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/cart_count_view.dart` |
| `flash_sale` | `ItemModel` | 3 files | `lib/features/checkout/screens/checkout_screen.dart`, `lib/features/flash_sale/controllers/flash_sale_controller.dart` |
| `halal_tag_status` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `is_halal` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `is_prescription_required` | `ItemModel` | 6 files | `lib/features/cart/widgets/cart_item_widget.dart`, `lib/features/item/screens/item_details_screen.dart` |
| ... | ... | ... | *151 more required fields* |

## discountedItemsUri (`/api/v1/items/discounted` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `total_size` | `BasicMedicineModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `BasicMedicineModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `offset` | `BasicMedicineModel` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `id` | `BasicMedicineModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `position` | `BasicMedicineModel` | 36 files | `lib/helper/scroll_helper.dart`, `lib/common/widgets/paginated_list_view.dart` |
| `name` | `BasicMedicineModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `unit` | `BasicMedicineModel` | 16 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `created_at` | `BasicMedicineModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `BasicMedicineModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `module_name` | `BasicMedicineModel` | 12 files | `lib/common/widgets/custom_navigation_drawer.dart`, `lib/common/widgets/card_design/store_card_with_distance.dart` |
| `module_type` | `BasicMedicineModel` | 57 files | `lib/helper/taxi_helper.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `thumbnail` | `BasicMedicineModel` | 4 files | `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart`, `lib/features/flash_sale/domain/models/product_flash_sale.dart` |
| `status` | `BasicMedicineModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `stores_count` | `BasicMedicineModel` | 5 files | `lib/features/home/widgets/banner_view.dart`, `lib/common/models/module_model.dart` |
| `icon` | `BasicMedicineModel` | 31 files | `lib/common/widgets/cancellation_dialog.dart`, `lib/common/widgets/menu_drawer.dart` |
| `theme_id` | `BasicMedicineModel` | 5 files | `lib/features/home/widgets/banner_view.dart`, `lib/common/models/module_model.dart` |
| `description` | `BasicMedicineModel` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `all_zone_service` | `BasicMedicineModel` | 3 files | `lib/features/flash_sale/domain/models/product_flash_sale.dart`, `lib/features/flash_sale/domain/models/flash_sale_model.dart` |
| `image` | `BasicMedicineModel` | 20 files | `lib/helper/notification_helper.dart`, `lib/helper/marker_helper.dart` |
| `parent_id` | `BasicMedicineModel` | 1 files | `lib/features/search/domain/models/popular_categories_model.dart` |
| `priority` | `BasicMedicineModel` | 1 files | `lib/features/search/domain/models/popular_categories_model.dart` |
| `module_id` | `BasicMedicineModel` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `slug` | `BasicMedicineModel` | 6 files | `lib/features/store/screens/store_screen.dart`, `lib/features/store/controllers/store_controller.dart` |
| `featured` | `BasicMedicineModel` | 6 files | `lib/common/widgets/card_design/store_card_with_distance.dart`, `lib/features/store/widgets/store_description_view_widget.dart` |
| `id` | `CommonConditionModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `CommonConditionModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `slug` | `CommonConditionModel` | 6 files | `lib/features/store/screens/store_screen.dart`, `lib/features/store/controllers/store_controller.dart` |
| `status` | `CommonConditionModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `CommonConditionModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `CommonConditionModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `items_count` | `CommonConditionModel` | 1 files | `lib/features/brands/domain/models/brands_model.dart` |
| `translationable_type` | `CommonConditionModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart` |
| `translationable_id` | `CommonConditionModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart` |
| `locale` | `CommonConditionModel` | 35 files | `lib/main.dart`, `lib/main_dev.dart` |
| `key` | `CommonConditionModel` | 427 files | `lib/main.dart`, `lib/main_dev.dart` |
| `value` | `CommonConditionModel` | 36 files | `lib/local/cache_response.g.dart`, `lib/api/curl_logger_interceptor.dart` |
| `total_size` | `Item` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `Item` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `id` | `Item` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `Item` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `description` | `Item` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `image_full_url` | `Item` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `category_id` | `Item` | 4 files | `lib/features/home/widgets/web/web_featured_categories_view_widget.dart`, `lib/features/home/widgets/views/featured_categories_view.dart` |
| `price` | `Item` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `tax` | `Item` | 7 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `discount` | `Item` | 44 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `discount_type` | `Item` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_starts` | `Item` | 10 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_ends` | `Item` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `store_id` | `Item` | 39 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| ... | ... | ... | *74 more required fields* |

## parcelOtherBannerUri (`/api/v1/other-banners` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `BannerModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `title` | `BannerModel` | 72 files | `lib/helper/notification_helper.dart`, `lib/common/widgets/custom_app_bar.dart` |
| `type` | `BannerModel` | 43 files | `lib/api/api_client.dart`, `lib/helper/notification_helper.dart` |
| `image_full_url` | `BannerModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `link` | `BannerModel` | 3 files | `lib/common/widgets/footer_view.dart`, `lib/features/banner/controllers/banner_controller.dart` |
| `store` | `BannerModel` | 47 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `item` | `BannerModel` | 42 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `id` | `ParcelOtherBannerModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `module_id` | `ParcelOtherBannerModel` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `key` | `ParcelOtherBannerModel` | 427 files | `lib/main.dart`, `lib/main_dev.dart` |
| `value_full_url` | `ParcelOtherBannerModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `type` | `ParcelOtherBannerModel` | 43 files | `lib/api/api_client.dart`, `lib/helper/notification_helper.dart` |
| `status` | `ParcelOtherBannerModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `ParcelOtherBannerModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `ParcelOtherBannerModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `bottom_section_banner_full_url` | `PromotionalBanner` | 2 files | `lib/features/home/widgets/web/web_promotional_banner_view_widget.dart`, `lib/features/home/widgets/views/promotional_banner_view.dart` |

## whyChooseUri (`/api/v1/other-banners/why-choose` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `total_size` | `Data` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `Data` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `offset` | `Data` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `id` | `Data` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `message` | `Data` | 48 files | `lib/api/curl_logger_interceptor.dart`, `lib/api/api_client.dart` |
| `translationable_type` | `Data` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/item/domain/models/common_condition_model.dart` |
| `translationable_id` | `Data` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/item/domain/models/common_condition_model.dart` |
| `locale` | `Data` | 35 files | `lib/main.dart`, `lib/main_dev.dart` |
| `key` | `Data` | 427 files | `lib/main.dart`, `lib/main_dev.dart` |
| `value` | `Data` | 36 files | `lib/local/cache_response.g.dart`, `lib/api/curl_logger_interceptor.dart` |
| `created_at` | `Data` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `Data` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `id` | `ParcelCategoryModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `image_full_url` | `ParcelCategoryModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `name` | `ParcelCategoryModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `description` | `ParcelCategoryModel` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `created_at` | `ParcelCategoryModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `ParcelCategoryModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `parcel_per_km_shipping_charge` | `ParcelCategoryModel` | 2 files | `lib/features/parcel/screens/parcel_request_screen.dart`, `lib/common/models/config_model.dart` |
| `parcel_minimum_shipping_charge` | `ParcelCategoryModel` | 2 files | `lib/features/parcel/screens/parcel_request_screen.dart`, `lib/common/models/config_model.dart` |
| `total_size` | `ParcelInstructionModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `ParcelInstructionModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `offset` | `ParcelInstructionModel` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `id` | `ParcelInstructionModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `instruction` | `ParcelInstructionModel` | 2 files | `lib/features/parcel/screens/parcel_request_screen.dart`, `lib/features/parcel/widgets/delivery_instruction_bottom_sheet_widget.dart` |
| `status` | `ParcelInstructionModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `ParcelInstructionModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `ParcelInstructionModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `translationable_type` | `ParcelInstructionModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/item/domain/models/common_condition_model.dart` |
| `translationable_id` | `ParcelInstructionModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/item/domain/models/common_condition_model.dart` |
| `locale` | `ParcelInstructionModel` | 35 files | `lib/main.dart`, `lib/main_dev.dart` |
| `key` | `ParcelInstructionModel` | 427 files | `lib/main.dart`, `lib/main_dev.dart` |
| `value` | `ParcelInstructionModel` | 36 files | `lib/local/cache_response.g.dart`, `lib/api/curl_logger_interceptor.dart` |
| `banner_type` | `VideoContentModel` | 1 files | `lib/features/parcel/screens/parcel_category_screen.dart` |
| `banner_video` | `VideoContentModel` | 1 files | `lib/features/parcel/screens/parcel_category_screen.dart` |
| `banner_image_full_url` | `VideoContentModel` | 1 files | `lib/features/parcel/screens/parcel_category_screen.dart` |
| `banner_video_content_full_url` | `VideoContentModel` | 1 files | `lib/features/parcel/screens/parcel_category_screen.dart` |
| `id` | `VideoContentModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `module_id` | `VideoContentModel` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `key` | `VideoContentModel` | 427 files | `lib/main.dart`, `lib/main_dev.dart` |
| `value` | `VideoContentModel` | 36 files | `lib/local/cache_response.g.dart`, `lib/api/curl_logger_interceptor.dart` |
| `type` | `VideoContentModel` | 43 files | `lib/api/api_client.dart`, `lib/helper/notification_helper.dart` |
| `status` | `VideoContentModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `VideoContentModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `VideoContentModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `translationable_type` | `VideoContentModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/item/domain/models/common_condition_model.dart` |
| `translationable_id` | `VideoContentModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/item/domain/models/common_condition_model.dart` |
| `locale` | `VideoContentModel` | 35 files | `lib/main.dart`, `lib/main_dev.dart` |
| `id` | `WhyChooseModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `module_id` | `WhyChooseModel` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| ... | ... | ... | *11 more required fields* |

## videoContentUri (`/api/v1/other-banners/video-content` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `total_size` | `Data` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `Data` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `offset` | `Data` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `id` | `Data` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `message` | `Data` | 48 files | `lib/api/curl_logger_interceptor.dart`, `lib/api/api_client.dart` |
| `translationable_type` | `Data` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/item/domain/models/common_condition_model.dart` |
| `translationable_id` | `Data` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/item/domain/models/common_condition_model.dart` |
| `locale` | `Data` | 35 files | `lib/main.dart`, `lib/main_dev.dart` |
| `key` | `Data` | 427 files | `lib/main.dart`, `lib/main_dev.dart` |
| `value` | `Data` | 36 files | `lib/local/cache_response.g.dart`, `lib/api/curl_logger_interceptor.dart` |
| `created_at` | `Data` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `Data` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `id` | `ParcelCategoryModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `image_full_url` | `ParcelCategoryModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `name` | `ParcelCategoryModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `description` | `ParcelCategoryModel` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `created_at` | `ParcelCategoryModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `ParcelCategoryModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `parcel_per_km_shipping_charge` | `ParcelCategoryModel` | 2 files | `lib/features/parcel/screens/parcel_request_screen.dart`, `lib/common/models/config_model.dart` |
| `parcel_minimum_shipping_charge` | `ParcelCategoryModel` | 2 files | `lib/features/parcel/screens/parcel_request_screen.dart`, `lib/common/models/config_model.dart` |
| `total_size` | `ParcelInstructionModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `ParcelInstructionModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `offset` | `ParcelInstructionModel` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `id` | `ParcelInstructionModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `instruction` | `ParcelInstructionModel` | 2 files | `lib/features/parcel/screens/parcel_request_screen.dart`, `lib/features/parcel/widgets/delivery_instruction_bottom_sheet_widget.dart` |
| `status` | `ParcelInstructionModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `ParcelInstructionModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `ParcelInstructionModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `translationable_type` | `ParcelInstructionModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/item/domain/models/common_condition_model.dart` |
| `translationable_id` | `ParcelInstructionModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/item/domain/models/common_condition_model.dart` |
| `locale` | `ParcelInstructionModel` | 35 files | `lib/main.dart`, `lib/main_dev.dart` |
| `key` | `ParcelInstructionModel` | 427 files | `lib/main.dart`, `lib/main_dev.dart` |
| `value` | `ParcelInstructionModel` | 36 files | `lib/local/cache_response.g.dart`, `lib/api/curl_logger_interceptor.dart` |
| `banner_type` | `VideoContentModel` | 1 files | `lib/features/parcel/screens/parcel_category_screen.dart` |
| `banner_video` | `VideoContentModel` | 1 files | `lib/features/parcel/screens/parcel_category_screen.dart` |
| `banner_image_full_url` | `VideoContentModel` | 1 files | `lib/features/parcel/screens/parcel_category_screen.dart` |
| `banner_video_content_full_url` | `VideoContentModel` | 1 files | `lib/features/parcel/screens/parcel_category_screen.dart` |
| `id` | `VideoContentModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `module_id` | `VideoContentModel` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `key` | `VideoContentModel` | 427 files | `lib/main.dart`, `lib/main_dev.dart` |
| `value` | `VideoContentModel` | 36 files | `lib/local/cache_response.g.dart`, `lib/api/curl_logger_interceptor.dart` |
| `type` | `VideoContentModel` | 43 files | `lib/api/api_client.dart`, `lib/helper/notification_helper.dart` |
| `status` | `VideoContentModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `VideoContentModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `VideoContentModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `translationable_type` | `VideoContentModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/item/domain/models/common_condition_model.dart` |
| `translationable_id` | `VideoContentModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/item/domain/models/common_condition_model.dart` |
| `locale` | `VideoContentModel` | 35 files | `lib/main.dart`, `lib/main_dev.dart` |
| `id` | `WhyChooseModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `module_id` | `WhyChooseModel` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| ... | ... | ... | *11 more required fields* |

## promotionalBannerUri (`/api/v1/other-banners` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `BannerModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `title` | `BannerModel` | 72 files | `lib/helper/notification_helper.dart`, `lib/common/widgets/custom_app_bar.dart` |
| `type` | `BannerModel` | 43 files | `lib/api/api_client.dart`, `lib/helper/notification_helper.dart` |
| `image_full_url` | `BannerModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `link` | `BannerModel` | 3 files | `lib/common/widgets/footer_view.dart`, `lib/features/banner/controllers/banner_controller.dart` |
| `store` | `BannerModel` | 47 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `item` | `BannerModel` | 42 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `id` | `ParcelOtherBannerModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `module_id` | `ParcelOtherBannerModel` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `key` | `ParcelOtherBannerModel` | 427 files | `lib/main.dart`, `lib/main_dev.dart` |
| `value_full_url` | `ParcelOtherBannerModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `type` | `ParcelOtherBannerModel` | 43 files | `lib/api/api_client.dart`, `lib/helper/notification_helper.dart` |
| `status` | `ParcelOtherBannerModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `ParcelOtherBannerModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `ParcelOtherBannerModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `bottom_section_banner_full_url` | `PromotionalBanner` | 2 files | `lib/features/home/widgets/web/web_promotional_banner_view_widget.dart`, `lib/features/home/widgets/views/promotional_banner_view.dart` |

## basicMedicineUri (`/api/v1/items/basic` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `total_size` | `BasicMedicineModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `BasicMedicineModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `offset` | `BasicMedicineModel` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `id` | `BasicMedicineModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `position` | `BasicMedicineModel` | 36 files | `lib/helper/scroll_helper.dart`, `lib/common/widgets/paginated_list_view.dart` |
| `name` | `BasicMedicineModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `unit` | `BasicMedicineModel` | 16 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `created_at` | `BasicMedicineModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `BasicMedicineModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `module_name` | `BasicMedicineModel` | 12 files | `lib/common/widgets/custom_navigation_drawer.dart`, `lib/common/widgets/card_design/store_card_with_distance.dart` |
| `module_type` | `BasicMedicineModel` | 57 files | `lib/helper/taxi_helper.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `thumbnail` | `BasicMedicineModel` | 4 files | `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart`, `lib/features/flash_sale/domain/models/product_flash_sale.dart` |
| `status` | `BasicMedicineModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `stores_count` | `BasicMedicineModel` | 5 files | `lib/features/home/widgets/banner_view.dart`, `lib/common/models/module_model.dart` |
| `icon` | `BasicMedicineModel` | 31 files | `lib/common/widgets/cancellation_dialog.dart`, `lib/common/widgets/menu_drawer.dart` |
| `theme_id` | `BasicMedicineModel` | 5 files | `lib/features/home/widgets/banner_view.dart`, `lib/common/models/module_model.dart` |
| `description` | `BasicMedicineModel` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `all_zone_service` | `BasicMedicineModel` | 3 files | `lib/features/flash_sale/domain/models/product_flash_sale.dart`, `lib/features/flash_sale/domain/models/flash_sale_model.dart` |
| `image` | `BasicMedicineModel` | 20 files | `lib/helper/notification_helper.dart`, `lib/helper/marker_helper.dart` |
| `parent_id` | `BasicMedicineModel` | 1 files | `lib/features/search/domain/models/popular_categories_model.dart` |
| `priority` | `BasicMedicineModel` | 1 files | `lib/features/search/domain/models/popular_categories_model.dart` |
| `module_id` | `BasicMedicineModel` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `slug` | `BasicMedicineModel` | 6 files | `lib/features/store/screens/store_screen.dart`, `lib/features/store/controllers/store_controller.dart` |
| `featured` | `BasicMedicineModel` | 6 files | `lib/common/widgets/card_design/store_card_with_distance.dart`, `lib/features/store/widgets/store_description_view_widget.dart` |
| `id` | `CommonConditionModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `CommonConditionModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `slug` | `CommonConditionModel` | 6 files | `lib/features/store/screens/store_screen.dart`, `lib/features/store/controllers/store_controller.dart` |
| `status` | `CommonConditionModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `CommonConditionModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `CommonConditionModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `items_count` | `CommonConditionModel` | 1 files | `lib/features/brands/domain/models/brands_model.dart` |
| `translationable_type` | `CommonConditionModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart` |
| `translationable_id` | `CommonConditionModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart` |
| `locale` | `CommonConditionModel` | 35 files | `lib/main.dart`, `lib/main_dev.dart` |
| `key` | `CommonConditionModel` | 427 files | `lib/main.dart`, `lib/main_dev.dart` |
| `value` | `CommonConditionModel` | 36 files | `lib/local/cache_response.g.dart`, `lib/api/curl_logger_interceptor.dart` |
| `total_size` | `Item` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `Item` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `id` | `Item` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `Item` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `description` | `Item` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `image_full_url` | `Item` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `category_id` | `Item` | 4 files | `lib/features/home/widgets/web/web_featured_categories_view_widget.dart`, `lib/features/home/widgets/views/featured_categories_view.dart` |
| `price` | `Item` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `tax` | `Item` | 7 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `discount` | `Item` | 44 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `discount_type` | `Item` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_starts` | `Item` | 10 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_ends` | `Item` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `store_id` | `Item` | 39 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| ... | ... | ... | *74 more required fields* |

## commonConditionUri (`/api/v1/common-condition` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `total_size` | `BasicMedicineModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `BasicMedicineModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `offset` | `BasicMedicineModel` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `id` | `BasicMedicineModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `position` | `BasicMedicineModel` | 36 files | `lib/helper/scroll_helper.dart`, `lib/common/widgets/paginated_list_view.dart` |
| `name` | `BasicMedicineModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `unit` | `BasicMedicineModel` | 16 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `created_at` | `BasicMedicineModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `BasicMedicineModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `module_name` | `BasicMedicineModel` | 12 files | `lib/common/widgets/custom_navigation_drawer.dart`, `lib/common/widgets/card_design/store_card_with_distance.dart` |
| `module_type` | `BasicMedicineModel` | 57 files | `lib/helper/taxi_helper.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `thumbnail` | `BasicMedicineModel` | 4 files | `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart`, `lib/features/flash_sale/domain/models/product_flash_sale.dart` |
| `status` | `BasicMedicineModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `stores_count` | `BasicMedicineModel` | 5 files | `lib/features/home/widgets/banner_view.dart`, `lib/common/models/module_model.dart` |
| `icon` | `BasicMedicineModel` | 31 files | `lib/common/widgets/cancellation_dialog.dart`, `lib/common/widgets/menu_drawer.dart` |
| `theme_id` | `BasicMedicineModel` | 5 files | `lib/features/home/widgets/banner_view.dart`, `lib/common/models/module_model.dart` |
| `description` | `BasicMedicineModel` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `all_zone_service` | `BasicMedicineModel` | 3 files | `lib/features/flash_sale/domain/models/product_flash_sale.dart`, `lib/features/flash_sale/domain/models/flash_sale_model.dart` |
| `image` | `BasicMedicineModel` | 20 files | `lib/helper/notification_helper.dart`, `lib/helper/marker_helper.dart` |
| `parent_id` | `BasicMedicineModel` | 1 files | `lib/features/search/domain/models/popular_categories_model.dart` |
| `priority` | `BasicMedicineModel` | 1 files | `lib/features/search/domain/models/popular_categories_model.dart` |
| `module_id` | `BasicMedicineModel` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `slug` | `BasicMedicineModel` | 6 files | `lib/features/store/screens/store_screen.dart`, `lib/features/store/controllers/store_controller.dart` |
| `featured` | `BasicMedicineModel` | 6 files | `lib/common/widgets/card_design/store_card_with_distance.dart`, `lib/features/store/widgets/store_description_view_widget.dart` |
| `id` | `CommonConditionModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `CommonConditionModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `slug` | `CommonConditionModel` | 6 files | `lib/features/store/screens/store_screen.dart`, `lib/features/store/controllers/store_controller.dart` |
| `status` | `CommonConditionModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `CommonConditionModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `CommonConditionModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `items_count` | `CommonConditionModel` | 1 files | `lib/features/brands/domain/models/brands_model.dart` |
| `translationable_type` | `CommonConditionModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart` |
| `translationable_id` | `CommonConditionModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart` |
| `locale` | `CommonConditionModel` | 35 files | `lib/main.dart`, `lib/main_dev.dart` |
| `key` | `CommonConditionModel` | 427 files | `lib/main.dart`, `lib/main_dev.dart` |
| `value` | `CommonConditionModel` | 36 files | `lib/local/cache_response.g.dart`, `lib/api/curl_logger_interceptor.dart` |
| `total_size` | `Item` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `Item` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `id` | `Item` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `Item` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `description` | `Item` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `image_full_url` | `Item` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `category_id` | `Item` | 4 files | `lib/features/home/widgets/web/web_featured_categories_view_widget.dart`, `lib/features/home/widgets/views/featured_categories_view.dart` |
| `price` | `Item` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `tax` | `Item` | 7 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `discount` | `Item` | 44 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `discount_type` | `Item` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_starts` | `Item` | 10 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_ends` | `Item` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `store_id` | `Item` | 39 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| ... | ... | ... | *74 more required fields* |

## conditionWiseItemUri (`/api/v1/common-condition/items/` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `total_size` | `BasicMedicineModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `BasicMedicineModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `offset` | `BasicMedicineModel` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `id` | `BasicMedicineModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `position` | `BasicMedicineModel` | 36 files | `lib/helper/scroll_helper.dart`, `lib/common/widgets/paginated_list_view.dart` |
| `name` | `BasicMedicineModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `unit` | `BasicMedicineModel` | 16 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `created_at` | `BasicMedicineModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `BasicMedicineModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `module_name` | `BasicMedicineModel` | 12 files | `lib/common/widgets/custom_navigation_drawer.dart`, `lib/common/widgets/card_design/store_card_with_distance.dart` |
| `module_type` | `BasicMedicineModel` | 57 files | `lib/helper/taxi_helper.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `thumbnail` | `BasicMedicineModel` | 4 files | `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart`, `lib/features/flash_sale/domain/models/product_flash_sale.dart` |
| `status` | `BasicMedicineModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `stores_count` | `BasicMedicineModel` | 5 files | `lib/features/home/widgets/banner_view.dart`, `lib/common/models/module_model.dart` |
| `icon` | `BasicMedicineModel` | 31 files | `lib/common/widgets/cancellation_dialog.dart`, `lib/common/widgets/menu_drawer.dart` |
| `theme_id` | `BasicMedicineModel` | 5 files | `lib/features/home/widgets/banner_view.dart`, `lib/common/models/module_model.dart` |
| `description` | `BasicMedicineModel` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `all_zone_service` | `BasicMedicineModel` | 3 files | `lib/features/flash_sale/domain/models/product_flash_sale.dart`, `lib/features/flash_sale/domain/models/flash_sale_model.dart` |
| `image` | `BasicMedicineModel` | 20 files | `lib/helper/notification_helper.dart`, `lib/helper/marker_helper.dart` |
| `parent_id` | `BasicMedicineModel` | 1 files | `lib/features/search/domain/models/popular_categories_model.dart` |
| `priority` | `BasicMedicineModel` | 1 files | `lib/features/search/domain/models/popular_categories_model.dart` |
| `module_id` | `BasicMedicineModel` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `slug` | `BasicMedicineModel` | 6 files | `lib/features/store/screens/store_screen.dart`, `lib/features/store/controllers/store_controller.dart` |
| `featured` | `BasicMedicineModel` | 6 files | `lib/common/widgets/card_design/store_card_with_distance.dart`, `lib/features/store/widgets/store_description_view_widget.dart` |
| `id` | `CommonConditionModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `CommonConditionModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `slug` | `CommonConditionModel` | 6 files | `lib/features/store/screens/store_screen.dart`, `lib/features/store/controllers/store_controller.dart` |
| `status` | `CommonConditionModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `CommonConditionModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `CommonConditionModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `items_count` | `CommonConditionModel` | 1 files | `lib/features/brands/domain/models/brands_model.dart` |
| `translationable_type` | `CommonConditionModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart` |
| `translationable_id` | `CommonConditionModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart` |
| `locale` | `CommonConditionModel` | 35 files | `lib/main.dart`, `lib/main_dev.dart` |
| `key` | `CommonConditionModel` | 427 files | `lib/main.dart`, `lib/main_dev.dart` |
| `value` | `CommonConditionModel` | 36 files | `lib/local/cache_response.g.dart`, `lib/api/curl_logger_interceptor.dart` |
| `total_size` | `Item` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `Item` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `id` | `Item` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `Item` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `description` | `Item` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `image_full_url` | `Item` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `category_id` | `Item` | 4 files | `lib/features/home/widgets/web/web_featured_categories_view_widget.dart`, `lib/features/home/widgets/views/featured_categories_view.dart` |
| `price` | `Item` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `tax` | `Item` | 7 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `discount` | `Item` | 44 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `discount_type` | `Item` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_starts` | `Item` | 10 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_ends` | `Item` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `store_id` | `Item` | 39 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| ... | ... | ... | *74 more required fields* |

## flashSaleUri (`/api/v1/flash-sales` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `FlashSaleModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `module_id` | `FlashSaleModel` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `title` | `FlashSaleModel` | 72 files | `lib/helper/notification_helper.dart`, `lib/common/widgets/custom_app_bar.dart` |
| `start_date` | `FlashSaleModel` | 7 files | `lib/features/coupon/widgets/coupon_card_widget.dart`, `lib/features/store/domain/models/store_model.dart` |
| `end_date` | `FlashSaleModel` | 9 files | `lib/features/wallet/widgets/web_bonus_banner_widget.dart`, `lib/features/wallet/widgets/bonus_banner_widget.dart` |
| `created_at` | `FlashSaleModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `FlashSaleModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `flash_sale_id` | `FlashSaleModel` | 2 files | `lib/features/flash_sale/widgets/flash_sale_view_widget.dart`, `lib/features/flash_sale/domain/models/product_flash_sale.dart` |
| `item_id` | `FlashSaleModel` | 4 files | `lib/features/cart/controllers/cart_controller.dart`, `lib/features/cart/domain/models/online_cart_model.dart` |
| `stock` | `FlashSaleModel` | 19 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `sold` | `FlashSaleModel` | 4 files | `lib/features/flash_sale/widgets/flash_product_card_widget.dart`, `lib/features/flash_sale/widgets/flash_sale_view_widget.dart` |
| `available_stock` | `FlashSaleModel` | 1 files | `lib/features/flash_sale/domain/models/product_flash_sale.dart` |
| `discount_type` | `FlashSaleModel` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `discount` | `FlashSaleModel` | 44 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `discount_amount` | `FlashSaleModel` | 3 files | `lib/features/checkout/screens/checkout_screen.dart`, `lib/features/profile/domain/models/userinfo_model.dart` |
| `price` | `FlashSaleModel` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `status` | `FlashSaleModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `item` | `FlashSaleModel` | 42 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `position` | `FlashSaleModel` | 36 files | `lib/helper/scroll_helper.dart`, `lib/common/widgets/paginated_list_view.dart` |
| `name` | `FlashSaleModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `translationable_type` | `FlashSaleModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/item/domain/models/common_condition_model.dart` |
| `translationable_id` | `FlashSaleModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/item/domain/models/common_condition_model.dart` |
| `locale` | `FlashSaleModel` | 35 files | `lib/main.dart`, `lib/main_dev.dart` |
| `key` | `FlashSaleModel` | 427 files | `lib/main.dart`, `lib/main_dev.dart` |
| `value` | `FlashSaleModel` | 36 files | `lib/local/cache_response.g.dart`, `lib/api/curl_logger_interceptor.dart` |
| `module_name` | `FlashSaleModel` | 12 files | `lib/common/widgets/custom_navigation_drawer.dart`, `lib/common/widgets/card_design/store_card_with_distance.dart` |
| `module_type` | `FlashSaleModel` | 57 files | `lib/helper/taxi_helper.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `thumbnail` | `FlashSaleModel` | 4 files | `lib/features/item/domain/models/basic_medicine_model.dart`, `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart` |
| `stores_count` | `FlashSaleModel` | 5 files | `lib/features/home/widgets/banner_view.dart`, `lib/common/models/module_model.dart` |
| `icon` | `FlashSaleModel` | 31 files | `lib/common/widgets/cancellation_dialog.dart`, `lib/common/widgets/menu_drawer.dart` |
| `theme_id` | `FlashSaleModel` | 5 files | `lib/features/home/widgets/banner_view.dart`, `lib/common/models/module_model.dart` |
| `description` | `FlashSaleModel` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `all_zone_service` | `FlashSaleModel` | 3 files | `lib/features/item/domain/models/basic_medicine_model.dart`, `lib/features/flash_sale/domain/models/product_flash_sale.dart` |
| `unit` | `FlashSaleModel` | 16 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `total_size` | `ProductFlashSale` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `flash_sale` | `ProductFlashSale` | 3 files | `lib/features/checkout/screens/checkout_screen.dart`, `lib/features/flash_sale/controllers/flash_sale_controller.dart` |
| `id` | `ProductFlashSale` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `flash_sale_id` | `ProductFlashSale` | 2 files | `lib/features/flash_sale/widgets/flash_sale_view_widget.dart`, `lib/features/flash_sale/domain/models/flash_sale_model.dart` |
| `item_id` | `ProductFlashSale` | 4 files | `lib/features/cart/controllers/cart_controller.dart`, `lib/features/cart/domain/models/online_cart_model.dart` |
| `stock` | `ProductFlashSale` | 19 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `sold` | `ProductFlashSale` | 4 files | `lib/features/flash_sale/widgets/flash_product_card_widget.dart`, `lib/features/flash_sale/widgets/flash_sale_view_widget.dart` |
| `available_stock` | `ProductFlashSale` | 1 files | `lib/features/flash_sale/domain/models/flash_sale_model.dart` |
| `discount_type` | `ProductFlashSale` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `discount` | `ProductFlashSale` | 44 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `discount_amount` | `ProductFlashSale` | 3 files | `lib/features/checkout/screens/checkout_screen.dart`, `lib/features/profile/domain/models/userinfo_model.dart` |
| `price` | `ProductFlashSale` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `status` | `ProductFlashSale` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `ProductFlashSale` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `ProductFlashSale` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `item` | `ProductFlashSale` | 42 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| ... | ... | ... | *11 more required fields* |

## flashSaleProductsUri (`/api/v1/flash-sales/items` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `FlashSaleModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `module_id` | `FlashSaleModel` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `title` | `FlashSaleModel` | 72 files | `lib/helper/notification_helper.dart`, `lib/common/widgets/custom_app_bar.dart` |
| `start_date` | `FlashSaleModel` | 7 files | `lib/features/coupon/widgets/coupon_card_widget.dart`, `lib/features/store/domain/models/store_model.dart` |
| `end_date` | `FlashSaleModel` | 9 files | `lib/features/wallet/widgets/web_bonus_banner_widget.dart`, `lib/features/wallet/widgets/bonus_banner_widget.dart` |
| `created_at` | `FlashSaleModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `FlashSaleModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `flash_sale_id` | `FlashSaleModel` | 2 files | `lib/features/flash_sale/widgets/flash_sale_view_widget.dart`, `lib/features/flash_sale/domain/models/product_flash_sale.dart` |
| `item_id` | `FlashSaleModel` | 4 files | `lib/features/cart/controllers/cart_controller.dart`, `lib/features/cart/domain/models/online_cart_model.dart` |
| `stock` | `FlashSaleModel` | 19 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `sold` | `FlashSaleModel` | 4 files | `lib/features/flash_sale/widgets/flash_product_card_widget.dart`, `lib/features/flash_sale/widgets/flash_sale_view_widget.dart` |
| `available_stock` | `FlashSaleModel` | 1 files | `lib/features/flash_sale/domain/models/product_flash_sale.dart` |
| `discount_type` | `FlashSaleModel` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `discount` | `FlashSaleModel` | 44 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `discount_amount` | `FlashSaleModel` | 3 files | `lib/features/checkout/screens/checkout_screen.dart`, `lib/features/profile/domain/models/userinfo_model.dart` |
| `price` | `FlashSaleModel` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `status` | `FlashSaleModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `item` | `FlashSaleModel` | 42 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `position` | `FlashSaleModel` | 36 files | `lib/helper/scroll_helper.dart`, `lib/common/widgets/paginated_list_view.dart` |
| `name` | `FlashSaleModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `translationable_type` | `FlashSaleModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/item/domain/models/common_condition_model.dart` |
| `translationable_id` | `FlashSaleModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/item/domain/models/common_condition_model.dart` |
| `locale` | `FlashSaleModel` | 35 files | `lib/main.dart`, `lib/main_dev.dart` |
| `key` | `FlashSaleModel` | 427 files | `lib/main.dart`, `lib/main_dev.dart` |
| `value` | `FlashSaleModel` | 36 files | `lib/local/cache_response.g.dart`, `lib/api/curl_logger_interceptor.dart` |
| `module_name` | `FlashSaleModel` | 12 files | `lib/common/widgets/custom_navigation_drawer.dart`, `lib/common/widgets/card_design/store_card_with_distance.dart` |
| `module_type` | `FlashSaleModel` | 57 files | `lib/helper/taxi_helper.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `thumbnail` | `FlashSaleModel` | 4 files | `lib/features/item/domain/models/basic_medicine_model.dart`, `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart` |
| `stores_count` | `FlashSaleModel` | 5 files | `lib/features/home/widgets/banner_view.dart`, `lib/common/models/module_model.dart` |
| `icon` | `FlashSaleModel` | 31 files | `lib/common/widgets/cancellation_dialog.dart`, `lib/common/widgets/menu_drawer.dart` |
| `theme_id` | `FlashSaleModel` | 5 files | `lib/features/home/widgets/banner_view.dart`, `lib/common/models/module_model.dart` |
| `description` | `FlashSaleModel` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `all_zone_service` | `FlashSaleModel` | 3 files | `lib/features/item/domain/models/basic_medicine_model.dart`, `lib/features/flash_sale/domain/models/product_flash_sale.dart` |
| `unit` | `FlashSaleModel` | 16 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `total_size` | `ProductFlashSale` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `flash_sale` | `ProductFlashSale` | 3 files | `lib/features/checkout/screens/checkout_screen.dart`, `lib/features/flash_sale/controllers/flash_sale_controller.dart` |
| `id` | `ProductFlashSale` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `flash_sale_id` | `ProductFlashSale` | 2 files | `lib/features/flash_sale/widgets/flash_sale_view_widget.dart`, `lib/features/flash_sale/domain/models/flash_sale_model.dart` |
| `item_id` | `ProductFlashSale` | 4 files | `lib/features/cart/controllers/cart_controller.dart`, `lib/features/cart/domain/models/online_cart_model.dart` |
| `stock` | `ProductFlashSale` | 19 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `sold` | `ProductFlashSale` | 4 files | `lib/features/flash_sale/widgets/flash_product_card_widget.dart`, `lib/features/flash_sale/widgets/flash_sale_view_widget.dart` |
| `available_stock` | `ProductFlashSale` | 1 files | `lib/features/flash_sale/domain/models/flash_sale_model.dart` |
| `discount_type` | `ProductFlashSale` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `discount` | `ProductFlashSale` | 44 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `discount_amount` | `ProductFlashSale` | 3 files | `lib/features/checkout/screens/checkout_screen.dart`, `lib/features/profile/domain/models/userinfo_model.dart` |
| `price` | `ProductFlashSale` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `status` | `ProductFlashSale` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `ProductFlashSale` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `ProductFlashSale` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `item` | `ProductFlashSale` | 42 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| ... | ... | ... | *11 more required fields* |

## featuredCategoriesItemsUri (`/api/v1/categories/featured/items` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `total_size` | `BasicMedicineModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `BasicMedicineModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `offset` | `BasicMedicineModel` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `id` | `BasicMedicineModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `position` | `BasicMedicineModel` | 36 files | `lib/helper/scroll_helper.dart`, `lib/common/widgets/paginated_list_view.dart` |
| `name` | `BasicMedicineModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `unit` | `BasicMedicineModel` | 16 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `created_at` | `BasicMedicineModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `BasicMedicineModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `module_name` | `BasicMedicineModel` | 12 files | `lib/common/widgets/custom_navigation_drawer.dart`, `lib/common/widgets/card_design/store_card_with_distance.dart` |
| `module_type` | `BasicMedicineModel` | 57 files | `lib/helper/taxi_helper.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `thumbnail` | `BasicMedicineModel` | 4 files | `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart`, `lib/features/flash_sale/domain/models/product_flash_sale.dart` |
| `status` | `BasicMedicineModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `stores_count` | `BasicMedicineModel` | 5 files | `lib/features/home/widgets/banner_view.dart`, `lib/common/models/module_model.dart` |
| `icon` | `BasicMedicineModel` | 31 files | `lib/common/widgets/cancellation_dialog.dart`, `lib/common/widgets/menu_drawer.dart` |
| `theme_id` | `BasicMedicineModel` | 5 files | `lib/features/home/widgets/banner_view.dart`, `lib/common/models/module_model.dart` |
| `description` | `BasicMedicineModel` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `all_zone_service` | `BasicMedicineModel` | 3 files | `lib/features/flash_sale/domain/models/product_flash_sale.dart`, `lib/features/flash_sale/domain/models/flash_sale_model.dart` |
| `image` | `BasicMedicineModel` | 20 files | `lib/helper/notification_helper.dart`, `lib/helper/marker_helper.dart` |
| `parent_id` | `BasicMedicineModel` | 1 files | `lib/features/search/domain/models/popular_categories_model.dart` |
| `priority` | `BasicMedicineModel` | 1 files | `lib/features/search/domain/models/popular_categories_model.dart` |
| `module_id` | `BasicMedicineModel` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `slug` | `BasicMedicineModel` | 6 files | `lib/features/store/screens/store_screen.dart`, `lib/features/store/controllers/store_controller.dart` |
| `featured` | `BasicMedicineModel` | 6 files | `lib/common/widgets/card_design/store_card_with_distance.dart`, `lib/features/store/widgets/store_description_view_widget.dart` |
| `id` | `CommonConditionModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `CommonConditionModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `slug` | `CommonConditionModel` | 6 files | `lib/features/store/screens/store_screen.dart`, `lib/features/store/controllers/store_controller.dart` |
| `status` | `CommonConditionModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `CommonConditionModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `CommonConditionModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `items_count` | `CommonConditionModel` | 1 files | `lib/features/brands/domain/models/brands_model.dart` |
| `translationable_type` | `CommonConditionModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart` |
| `translationable_id` | `CommonConditionModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart` |
| `locale` | `CommonConditionModel` | 35 files | `lib/main.dart`, `lib/main_dev.dart` |
| `key` | `CommonConditionModel` | 427 files | `lib/main.dart`, `lib/main_dev.dart` |
| `value` | `CommonConditionModel` | 36 files | `lib/local/cache_response.g.dart`, `lib/api/curl_logger_interceptor.dart` |
| `total_size` | `Item` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `Item` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `id` | `Item` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `Item` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `description` | `Item` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `image_full_url` | `Item` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `category_id` | `Item` | 4 files | `lib/features/home/widgets/web/web_featured_categories_view_widget.dart`, `lib/features/home/widgets/views/featured_categories_view.dart` |
| `price` | `Item` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `tax` | `Item` | 7 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `discount` | `Item` | 44 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `discount_type` | `Item` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_starts` | `Item` | 10 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_ends` | `Item` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `store_id` | `Item` | 39 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| ... | ... | ... | *74 more required fields* |

## recommendedStoreUri (`/api/v1/stores/recommended` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `AddressModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `address_type` | `AddressModel` | 16 files | `lib/common/widgets/address_widget.dart`, `lib/common/widgets/web_menu_bar.dart` |
| `contact_person_number` | `AddressModel` | 16 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/order_successful_screen.dart` |
| `address` | `AddressModel` | 44 files | `lib/common/widgets/no_data_screen.dart`, `lib/common/widgets/footer_view.dart` |
| `additional_address` | `AddressModel` | 3 files | `lib/features/parcel/screens/parcel_location_screen.dart`, `lib/features/parcel/widgets/receiver_details_botton_sheet_widget.dart` |
| `latitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `longitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `zone_ids` | `AddressModel` | 30 files | `lib/main.dart`, `lib/main_dev.dart` |
| `_method` | `AddressModel` | 5 files | `lib/api/curl_logger_interceptor.dart`, `lib/features/payment/controllers/dhamen_controller.dart` |
| `contact_person_name` | `AddressModel` | 14 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `road` | `AddressModel` | 9 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `house` | `AddressModel` | 11 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `floor` | `AddressModel` | 15 files | `lib/helper/price_converter.dart`, `lib/helper/date_converter.dart` |
| `area_ids` | `AddressModel` | 6 files | `lib/api/api_client.dart`, `lib/features/store/domain/repositories/store_repository.dart` |
| `contact_person_email` | `AddressModel` | 33 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `total_size` | `CartSuggestItemModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `CartSuggestItemModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/recommended_product_model.dart` |
| `offset` | `CartSuggestItemModel` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `total_size` | `ItemModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `ItemModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `id` | `ItemModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `ItemModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `description` | `ItemModel` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `image_full_url` | `ItemModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `category_id` | `ItemModel` | 4 files | `lib/features/home/widgets/web/web_featured_categories_view_widget.dart`, `lib/features/home/widgets/views/featured_categories_view.dart` |
| `price` | `ItemModel` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `tax` | `ItemModel` | 7 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `discount` | `ItemModel` | 44 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `discount_type` | `ItemModel` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_starts` | `ItemModel` | 10 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_ends` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `store_id` | `ItemModel` | 39 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `store_name` | `ItemModel` | 17 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `zone_id` | `ItemModel` | 35 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `store_discount` | `ItemModel` | 20 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `schedule_order` | `ItemModel` | 8 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/card_design/store_card_with_distance.dart` |
| `avg_rating` | `ItemModel` | 32 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `rating_count` | `ItemModel` | 28 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `module_id` | `ItemModel` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `module_type` | `ItemModel` | 57 files | `lib/helper/taxi_helper.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `veg` | `ItemModel` | 11 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `stock` | `ItemModel` | 19 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `unit_type` | `ItemModel` | 16 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `available_date_starts` | `ItemModel` | 6 files | `lib/features/store/screens/campaign_screen.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `organic` | `ItemModel` | 3 files | `lib/common/widgets/organic_tag.dart`, `lib/features/home/widgets/views/special_offer_view.dart` |
| `maximum_cart_quantity` | `ItemModel` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/cart_count_view.dart` |
| `flash_sale` | `ItemModel` | 3 files | `lib/features/checkout/screens/checkout_screen.dart`, `lib/features/flash_sale/controllers/flash_sale_controller.dart` |
| `halal_tag_status` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `is_halal` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `is_prescription_required` | `ItemModel` | 6 files | `lib/features/cart/widgets/cart_item_widget.dart`, `lib/features/item/screens/item_details_screen.dart` |
| ... | ... | ... | *151 more required fields* |

## parcelInstructionUri (`/api/v1/customer/order/parcel-instructions` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `total_size` | `Data` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `Data` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `offset` | `Data` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `id` | `Data` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `message` | `Data` | 48 files | `lib/api/curl_logger_interceptor.dart`, `lib/api/api_client.dart` |
| `translationable_type` | `Data` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/item/domain/models/common_condition_model.dart` |
| `translationable_id` | `Data` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/item/domain/models/common_condition_model.dart` |
| `locale` | `Data` | 35 files | `lib/main.dart`, `lib/main_dev.dart` |
| `key` | `Data` | 427 files | `lib/main.dart`, `lib/main_dev.dart` |
| `value` | `Data` | 36 files | `lib/local/cache_response.g.dart`, `lib/api/curl_logger_interceptor.dart` |
| `created_at` | `Data` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `Data` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `id` | `ParcelCategoryModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `image_full_url` | `ParcelCategoryModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `name` | `ParcelCategoryModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `description` | `ParcelCategoryModel` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `created_at` | `ParcelCategoryModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `ParcelCategoryModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `parcel_per_km_shipping_charge` | `ParcelCategoryModel` | 2 files | `lib/features/parcel/screens/parcel_request_screen.dart`, `lib/common/models/config_model.dart` |
| `parcel_minimum_shipping_charge` | `ParcelCategoryModel` | 2 files | `lib/features/parcel/screens/parcel_request_screen.dart`, `lib/common/models/config_model.dart` |
| `total_size` | `ParcelInstructionModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `ParcelInstructionModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `offset` | `ParcelInstructionModel` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `id` | `ParcelInstructionModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `instruction` | `ParcelInstructionModel` | 2 files | `lib/features/parcel/screens/parcel_request_screen.dart`, `lib/features/parcel/widgets/delivery_instruction_bottom_sheet_widget.dart` |
| `status` | `ParcelInstructionModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `ParcelInstructionModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `ParcelInstructionModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `translationable_type` | `ParcelInstructionModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/item/domain/models/common_condition_model.dart` |
| `translationable_id` | `ParcelInstructionModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/item/domain/models/common_condition_model.dart` |
| `locale` | `ParcelInstructionModel` | 35 files | `lib/main.dart`, `lib/main_dev.dart` |
| `key` | `ParcelInstructionModel` | 427 files | `lib/main.dart`, `lib/main_dev.dart` |
| `value` | `ParcelInstructionModel` | 36 files | `lib/local/cache_response.g.dart`, `lib/api/curl_logger_interceptor.dart` |
| `banner_type` | `VideoContentModel` | 1 files | `lib/features/parcel/screens/parcel_category_screen.dart` |
| `banner_video` | `VideoContentModel` | 1 files | `lib/features/parcel/screens/parcel_category_screen.dart` |
| `banner_image_full_url` | `VideoContentModel` | 1 files | `lib/features/parcel/screens/parcel_category_screen.dart` |
| `banner_video_content_full_url` | `VideoContentModel` | 1 files | `lib/features/parcel/screens/parcel_category_screen.dart` |
| `id` | `VideoContentModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `module_id` | `VideoContentModel` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `key` | `VideoContentModel` | 427 files | `lib/main.dart`, `lib/main_dev.dart` |
| `value` | `VideoContentModel` | 36 files | `lib/local/cache_response.g.dart`, `lib/api/curl_logger_interceptor.dart` |
| `type` | `VideoContentModel` | 43 files | `lib/api/api_client.dart`, `lib/helper/notification_helper.dart` |
| `status` | `VideoContentModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `VideoContentModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `VideoContentModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `translationable_type` | `VideoContentModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/item/domain/models/common_condition_model.dart` |
| `translationable_id` | `VideoContentModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/item/domain/models/common_condition_model.dart` |
| `locale` | `VideoContentModel` | 35 files | `lib/main.dart`, `lib/main_dev.dart` |
| `id` | `WhyChooseModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `module_id` | `WhyChooseModel` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| ... | ... | ... | *11 more required fields* |

## cashBackOfferListUri (`/api/v1/cashback/list` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `CashBackModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `title` | `CashBackModel` | 72 files | `lib/helper/notification_helper.dart`, `lib/common/widgets/custom_app_bar.dart` |
| `customer_id` | `CashBackModel` | 1 files | `lib/features/payment/controllers/dhamen_controller.dart` |
| `cashback_type` | `CashBackModel` | 1 files | `lib/features/checkout/screens/checkout_screen.dart` |
| `cashback_amount` | `CashBackModel` | 2 files | `lib/features/checkout/screens/checkout_screen.dart`, `lib/features/home/domain/repositories/home_repository.dart` |
| `min_purchase` | `CashBackModel` | 10 files | `lib/features/store/screens/store_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `max_discount` | `CashBackModel` | 5 files | `lib/features/checkout/screens/checkout_screen.dart`, `lib/features/coupon/controllers/coupon_controller.dart` |
| `start_date` | `CashBackModel` | 7 files | `lib/features/coupon/widgets/coupon_card_widget.dart`, `lib/features/store/domain/models/store_model.dart` |
| `end_date` | `CashBackModel` | 9 files | `lib/features/wallet/widgets/web_bonus_banner_widget.dart`, `lib/features/wallet/widgets/bonus_banner_widget.dart` |
| `status` | `CashBackModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `CashBackModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `CashBackModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `translationable_type` | `CashBackModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/item/domain/models/common_condition_model.dart` |
| `translationable_id` | `CashBackModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/item/domain/models/common_condition_model.dart` |
| `locale` | `CashBackModel` | 35 files | `lib/main.dart`, `lib/main_dev.dart` |
| `key` | `CashBackModel` | 427 files | `lib/main.dart`, `lib/main_dev.dart` |
| `value` | `CashBackModel` | 36 files | `lib/local/cache_response.g.dart`, `lib/api/curl_logger_interceptor.dart` |

## getCashBackAmountUri (`/api/v1/cashback/getCashback` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `CashBackModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `title` | `CashBackModel` | 72 files | `lib/helper/notification_helper.dart`, `lib/common/widgets/custom_app_bar.dart` |
| `customer_id` | `CashBackModel` | 1 files | `lib/features/payment/controllers/dhamen_controller.dart` |
| `cashback_type` | `CashBackModel` | 1 files | `lib/features/checkout/screens/checkout_screen.dart` |
| `cashback_amount` | `CashBackModel` | 2 files | `lib/features/checkout/screens/checkout_screen.dart`, `lib/features/home/domain/repositories/home_repository.dart` |
| `min_purchase` | `CashBackModel` | 10 files | `lib/features/store/screens/store_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `max_discount` | `CashBackModel` | 5 files | `lib/features/checkout/screens/checkout_screen.dart`, `lib/features/coupon/controllers/coupon_controller.dart` |
| `start_date` | `CashBackModel` | 7 files | `lib/features/coupon/widgets/coupon_card_widget.dart`, `lib/features/store/domain/models/store_model.dart` |
| `end_date` | `CashBackModel` | 9 files | `lib/features/wallet/widgets/web_bonus_banner_widget.dart`, `lib/features/wallet/widgets/bonus_banner_widget.dart` |
| `status` | `CashBackModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `CashBackModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `CashBackModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `translationable_type` | `CashBackModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/item/domain/models/common_condition_model.dart` |
| `translationable_id` | `CashBackModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/item/domain/models/common_condition_model.dart` |
| `locale` | `CashBackModel` | 35 files | `lib/main.dart`, `lib/main_dev.dart` |
| `key` | `CashBackModel` | 427 files | `lib/main.dart`, `lib/main_dev.dart` |
| `value` | `CashBackModel` | 36 files | `lib/local/cache_response.g.dart`, `lib/api/curl_logger_interceptor.dart` |

## brandListUri (`/api/v1/brand` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `BrandModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `BrandModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `slug` | `BrandModel` | 6 files | `lib/features/store/screens/store_screen.dart`, `lib/features/store/controllers/store_controller.dart` |
| `image_full_url` | `BrandModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `status` | `BrandModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `BrandModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `BrandModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `items_count` | `BrandModel` | 1 files | `lib/features/item/domain/models/common_condition_model.dart` |
| `translationable_type` | `BrandModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/item/domain/models/common_condition_model.dart` |
| `translationable_id` | `BrandModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/item/domain/models/common_condition_model.dart` |
| `locale` | `BrandModel` | 35 files | `lib/main.dart`, `lib/main_dev.dart` |
| `key` | `BrandModel` | 427 files | `lib/main.dart`, `lib/main_dev.dart` |
| `value` | `BrandModel` | 36 files | `lib/local/cache_response.g.dart`, `lib/api/curl_logger_interceptor.dart` |
| `total_size` | `ItemModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `ItemModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `id` | `ItemModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `ItemModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `description` | `ItemModel` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `image_full_url` | `ItemModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `category_id` | `ItemModel` | 4 files | `lib/features/home/widgets/web/web_featured_categories_view_widget.dart`, `lib/features/home/widgets/views/featured_categories_view.dart` |
| `price` | `ItemModel` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `tax` | `ItemModel` | 7 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `discount` | `ItemModel` | 44 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `discount_type` | `ItemModel` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_starts` | `ItemModel` | 10 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_ends` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `store_id` | `ItemModel` | 39 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `store_name` | `ItemModel` | 17 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `zone_id` | `ItemModel` | 35 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `store_discount` | `ItemModel` | 20 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `schedule_order` | `ItemModel` | 8 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/card_design/store_card_with_distance.dart` |
| `avg_rating` | `ItemModel` | 32 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `rating_count` | `ItemModel` | 28 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `module_id` | `ItemModel` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `module_type` | `ItemModel` | 57 files | `lib/helper/taxi_helper.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `veg` | `ItemModel` | 11 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `stock` | `ItemModel` | 19 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `unit_type` | `ItemModel` | 16 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `available_date_starts` | `ItemModel` | 6 files | `lib/features/store/screens/campaign_screen.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `organic` | `ItemModel` | 3 files | `lib/common/widgets/organic_tag.dart`, `lib/features/home/widgets/views/special_offer_view.dart` |
| `maximum_cart_quantity` | `ItemModel` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/cart_count_view.dart` |
| `flash_sale` | `ItemModel` | 3 files | `lib/features/checkout/screens/checkout_screen.dart`, `lib/features/flash_sale/controllers/flash_sale_controller.dart` |
| `halal_tag_status` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `is_halal` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `is_prescription_required` | `ItemModel` | 6 files | `lib/features/cart/widgets/cart_item_widget.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `nutritions_name` | `ItemModel` | 3 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `allergies_name` | `ItemModel` | 3 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `generic_name` | `ItemModel` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `delivery_time` | `ItemModel` | 5 files | `lib/common/widgets/card_design/store_card_with_distance.dart`, `lib/features/favourite/widgets/fav_store_card_widget.dart` |
| `store_open` | `ItemModel` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| ... | ... | ... | *7 more required fields* |

## brandItemUri (`/api/v1/brand/items` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `BrandModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `BrandModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `slug` | `BrandModel` | 6 files | `lib/features/store/screens/store_screen.dart`, `lib/features/store/controllers/store_controller.dart` |
| `image_full_url` | `BrandModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `status` | `BrandModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `BrandModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `BrandModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `items_count` | `BrandModel` | 1 files | `lib/features/item/domain/models/common_condition_model.dart` |
| `translationable_type` | `BrandModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/item/domain/models/common_condition_model.dart` |
| `translationable_id` | `BrandModel` | 10 files | `lib/features/wallet/domain/models/fund_bonus_model.dart`, `lib/features/item/domain/models/common_condition_model.dart` |
| `locale` | `BrandModel` | 35 files | `lib/main.dart`, `lib/main_dev.dart` |
| `key` | `BrandModel` | 427 files | `lib/main.dart`, `lib/main_dev.dart` |
| `value` | `BrandModel` | 36 files | `lib/local/cache_response.g.dart`, `lib/api/curl_logger_interceptor.dart` |
| `total_size` | `ItemModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `ItemModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `id` | `ItemModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `ItemModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `description` | `ItemModel` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `image_full_url` | `ItemModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `category_id` | `ItemModel` | 4 files | `lib/features/home/widgets/web/web_featured_categories_view_widget.dart`, `lib/features/home/widgets/views/featured_categories_view.dart` |
| `price` | `ItemModel` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `tax` | `ItemModel` | 7 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `discount` | `ItemModel` | 44 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `discount_type` | `ItemModel` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_starts` | `ItemModel` | 10 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_ends` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `store_id` | `ItemModel` | 39 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `store_name` | `ItemModel` | 17 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `zone_id` | `ItemModel` | 35 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `store_discount` | `ItemModel` | 20 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `schedule_order` | `ItemModel` | 8 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/card_design/store_card_with_distance.dart` |
| `avg_rating` | `ItemModel` | 32 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `rating_count` | `ItemModel` | 28 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `module_id` | `ItemModel` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `module_type` | `ItemModel` | 57 files | `lib/helper/taxi_helper.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `veg` | `ItemModel` | 11 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `stock` | `ItemModel` | 19 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `unit_type` | `ItemModel` | 16 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `available_date_starts` | `ItemModel` | 6 files | `lib/features/store/screens/campaign_screen.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `organic` | `ItemModel` | 3 files | `lib/common/widgets/organic_tag.dart`, `lib/features/home/widgets/views/special_offer_view.dart` |
| `maximum_cart_quantity` | `ItemModel` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/cart_count_view.dart` |
| `flash_sale` | `ItemModel` | 3 files | `lib/features/checkout/screens/checkout_screen.dart`, `lib/features/flash_sale/controllers/flash_sale_controller.dart` |
| `halal_tag_status` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `is_halal` | `ItemModel` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `is_prescription_required` | `ItemModel` | 6 files | `lib/features/cart/widgets/cart_item_widget.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `nutritions_name` | `ItemModel` | 3 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `allergies_name` | `ItemModel` | 3 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `generic_name` | `ItemModel` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `delivery_time` | `ItemModel` | 5 files | `lib/common/widgets/card_design/store_card_with_distance.dart`, `lib/features/favourite/widgets/fav_store_card_widget.dart` |
| `store_open` | `ItemModel` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| ... | ... | ... | *7 more required fields* |

## advertisementListUri (`/api/v1/advertisement/list` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `AdvertisementModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `store_id` | `AdvertisementModel` | 39 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `add_type` | `AdvertisementModel` | 2 files | `lib/features/home/widgets/highlight_widget.dart`, `lib/features/home/widgets/web/web_highlight_widget.dart` |
| `title` | `AdvertisementModel` | 72 files | `lib/helper/notification_helper.dart`, `lib/common/widgets/custom_app_bar.dart` |
| `description` | `AdvertisementModel` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `start_date` | `AdvertisementModel` | 7 files | `lib/features/coupon/widgets/coupon_card_widget.dart`, `lib/features/store/domain/models/store_model.dart` |
| `end_date` | `AdvertisementModel` | 9 files | `lib/features/wallet/widgets/web_bonus_banner_widget.dart`, `lib/features/wallet/widgets/bonus_banner_widget.dart` |
| `priority` | `AdvertisementModel` | 2 files | `lib/features/item/domain/models/basic_medicine_model.dart`, `lib/features/search/domain/models/popular_categories_model.dart` |
| `is_rating_active` | `AdvertisementModel` | 1 files | `lib/features/home/widgets/highlight_widget.dart` |
| `is_review_active` | `AdvertisementModel` | 1 files | `lib/features/home/widgets/highlight_widget.dart` |
| `is_paid` | `AdvertisementModel` | 1 files | `lib/features/checkout/controllers/checkout_controller.dart` |
| `status` | `AdvertisementModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `AdvertisementModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `AdvertisementModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `cover_image_full_url` | `AdvertisementModel` | 1 files | `lib/features/home/widgets/highlight_widget.dart` |
| `profile_image_full_url` | `AdvertisementModel` | 1 files | `lib/features/home/widgets/highlight_widget.dart` |
| `video_attachment_full_url` | `AdvertisementModel` | 1 files | `lib/features/home/widgets/highlight_widget.dart` |
| `average_rating` | `AdvertisementModel` | 2 files | `lib/features/review/widgets/rating_widget.dart`, `lib/features/home/widgets/highlight_widget.dart` |
| `reviews_comments_count` | `AdvertisementModel` | 3 files | `lib/features/review/screens/review_screen.dart`, `lib/features/home/widgets/highlight_widget.dart` |

## searchSuggestionsUri (`/api/v1/items/item-or-store-search` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `total_size` | `Item` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `Item` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `id` | `Item` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `Item` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `description` | `Item` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `image_full_url` | `Item` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `category_id` | `Item` | 4 files | `lib/features/home/widgets/web/web_featured_categories_view_widget.dart`, `lib/features/home/widgets/views/featured_categories_view.dart` |
| `price` | `Item` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `tax` | `Item` | 7 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `discount` | `Item` | 44 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `discount_type` | `Item` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_starts` | `Item` | 10 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_ends` | `Item` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `store_id` | `Item` | 39 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `store_name` | `Item` | 17 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `zone_id` | `Item` | 35 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `store_discount` | `Item` | 20 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `schedule_order` | `Item` | 8 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/card_design/store_card_with_distance.dart` |
| `avg_rating` | `Item` | 32 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `rating_count` | `Item` | 28 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `module_id` | `Item` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `module_type` | `Item` | 57 files | `lib/helper/taxi_helper.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `veg` | `Item` | 11 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `stock` | `Item` | 19 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `unit_type` | `Item` | 16 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `available_date_starts` | `Item` | 6 files | `lib/features/store/screens/campaign_screen.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `organic` | `Item` | 3 files | `lib/common/widgets/organic_tag.dart`, `lib/features/home/widgets/views/special_offer_view.dart` |
| `maximum_cart_quantity` | `Item` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/cart_count_view.dart` |
| `flash_sale` | `Item` | 3 files | `lib/features/checkout/screens/checkout_screen.dart`, `lib/features/flash_sale/controllers/flash_sale_controller.dart` |
| `halal_tag_status` | `Item` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `is_halal` | `Item` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `is_prescription_required` | `Item` | 6 files | `lib/features/cart/widgets/cart_item_widget.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `nutritions_name` | `Item` | 3 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `allergies_name` | `Item` | 3 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `generic_name` | `Item` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `delivery_time` | `Item` | 5 files | `lib/common/widgets/card_design/store_card_with_distance.dart`, `lib/features/favourite/widgets/fav_store_card_widget.dart` |
| `store_open` | `Item` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `store_active` | `Item` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `type` | `Item` | 43 files | `lib/api/api_client.dart`, `lib/helper/notification_helper.dart` |
| `title` | `Item` | 72 files | `lib/helper/notification_helper.dart`, `lib/common/widgets/custom_app_bar.dart` |
| `options` | `Item` | 7 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `required` | `Item` | 4 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_text_field.dart` |
| `label` | `Item` | 4 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/features/cart/widgets/cart_item_widget.dart` |
| `isSelected` | `Item` | 12 files | `lib/common/widgets/custom_navigation_drawer.dart`, `lib/common/widgets/address_widget.dart` |
| `id` | `PopularCategoryModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `PopularCategoryModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `image` | `PopularCategoryModel` | 20 files | `lib/helper/notification_helper.dart`, `lib/helper/marker_helper.dart` |
| `parent_id` | `PopularCategoryModel` | 1 files | `lib/features/item/domain/models/basic_medicine_model.dart` |
| `position` | `PopularCategoryModel` | 36 files | `lib/helper/scroll_helper.dart`, `lib/common/widgets/paginated_list_view.dart` |
| `status` | `PopularCategoryModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| ... | ... | ... | *15 more required fields* |

## searchPopularCategoriesUri (`/api/v1/categories/popular` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `total_size` | `Item` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `Item` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `id` | `Item` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `Item` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `description` | `Item` | 35 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/payment_complete_dialog.dart` |
| `image_full_url` | `Item` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `category_id` | `Item` | 4 files | `lib/features/home/widgets/web/web_featured_categories_view_widget.dart`, `lib/features/home/widgets/views/featured_categories_view.dart` |
| `price` | `Item` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `tax` | `Item` | 7 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `discount` | `Item` | 44 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `discount_type` | `Item` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_starts` | `Item` | 10 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `available_time_ends` | `Item` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `store_id` | `Item` | 39 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `store_name` | `Item` | 17 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `zone_id` | `Item` | 35 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `store_discount` | `Item` | 20 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `schedule_order` | `Item` | 8 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/card_design/store_card_with_distance.dart` |
| `avg_rating` | `Item` | 32 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `rating_count` | `Item` | 28 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `module_id` | `Item` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `module_type` | `Item` | 57 files | `lib/helper/taxi_helper.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `veg` | `Item` | 11 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `stock` | `Item` | 19 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `unit_type` | `Item` | 16 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `available_date_starts` | `Item` | 6 files | `lib/features/store/screens/campaign_screen.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `organic` | `Item` | 3 files | `lib/common/widgets/organic_tag.dart`, `lib/features/home/widgets/views/special_offer_view.dart` |
| `maximum_cart_quantity` | `Item` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/cart_count_view.dart` |
| `flash_sale` | `Item` | 3 files | `lib/features/checkout/screens/checkout_screen.dart`, `lib/features/flash_sale/controllers/flash_sale_controller.dart` |
| `halal_tag_status` | `Item` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `is_halal` | `Item` | 9 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/item_widget.dart` |
| `is_prescription_required` | `Item` | 6 files | `lib/features/cart/widgets/cart_item_widget.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `nutritions_name` | `Item` | 3 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `allergies_name` | `Item` | 3 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/features/item/screens/item_details_screen.dart` |
| `generic_name` | `Item` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `delivery_time` | `Item` | 5 files | `lib/common/widgets/card_design/store_card_with_distance.dart`, `lib/features/favourite/widgets/fav_store_card_widget.dart` |
| `store_open` | `Item` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `store_active` | `Item` | 7 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `type` | `Item` | 43 files | `lib/api/api_client.dart`, `lib/helper/notification_helper.dart` |
| `title` | `Item` | 72 files | `lib/helper/notification_helper.dart`, `lib/common/widgets/custom_app_bar.dart` |
| `options` | `Item` | 7 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `required` | `Item` | 4 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_text_field.dart` |
| `label` | `Item` | 4 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/features/cart/widgets/cart_item_widget.dart` |
| `isSelected` | `Item` | 12 files | `lib/common/widgets/custom_navigation_drawer.dart`, `lib/common/widgets/address_widget.dart` |
| `id` | `PopularCategoryModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `name` | `PopularCategoryModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `image` | `PopularCategoryModel` | 20 files | `lib/helper/notification_helper.dart`, `lib/helper/marker_helper.dart` |
| `parent_id` | `PopularCategoryModel` | 1 files | `lib/features/item/domain/models/basic_medicine_model.dart` |
| `position` | `PopularCategoryModel` | 36 files | `lib/helper/scroll_helper.dart`, `lib/common/widgets/paginated_list_view.dart` |
| `status` | `PopularCategoryModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| ... | ... | ... | *15 more required fields* |

## personalInformationUri (`/api/v1/auth/update-info` - `POST`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `AddressModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `address_type` | `AddressModel` | 16 files | `lib/common/widgets/address_widget.dart`, `lib/common/widgets/web_menu_bar.dart` |
| `contact_person_number` | `AddressModel` | 16 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/order_successful_screen.dart` |
| `address` | `AddressModel` | 44 files | `lib/common/widgets/no_data_screen.dart`, `lib/common/widgets/footer_view.dart` |
| `additional_address` | `AddressModel` | 3 files | `lib/features/parcel/screens/parcel_location_screen.dart`, `lib/features/parcel/widgets/receiver_details_botton_sheet_widget.dart` |
| `latitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `longitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `zone_ids` | `AddressModel` | 30 files | `lib/main.dart`, `lib/main_dev.dart` |
| `_method` | `AddressModel` | 5 files | `lib/api/curl_logger_interceptor.dart`, `lib/features/payment/controllers/dhamen_controller.dart` |
| `contact_person_name` | `AddressModel` | 14 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `road` | `AddressModel` | 9 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `house` | `AddressModel` | 11 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `floor` | `AddressModel` | 15 files | `lib/helper/price_converter.dart`, `lib/helper/date_converter.dart` |
| `area_ids` | `AddressModel` | 6 files | `lib/api/api_client.dart`, `lib/features/store/domain/repositories/store_repository.dart` |
| `contact_person_email` | `AddressModel` | 33 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `f_name` | `SignUpBodyModel` | 23 files | `lib/features/menu/screens/menu_screen.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `l_name` | `SignUpBodyModel` | 23 files | `lib/features/menu/screens/menu_screen.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `phone` | `SignUpBodyModel` | 45 files | `lib/helper/custom_validator.dart`, `lib/common/widgets/my_text_field.dart` |
| `email` | `SignUpBodyModel` | 35 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `password` | `SignUpBodyModel` | 6 files | `lib/features/profile/domain/repositories/profile_repository.dart`, `lib/features/verification/screens/new_pass_screen.dart` |
| `ref_code` | `SignUpBodyModel` | 2 files | `lib/features/refer_and_earn/screens/refer_and_earn_screen.dart`, `lib/features/profile/domain/models/userinfo_model.dart` |
| `cm_firebase_token` | `SignUpBodyModel` | 1 files | `lib/features/auth/domain/models/social_log_in_body.dart` |
| `guest_id` | `SignUpBodyModel` | 10 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/payment_failed_dialog.dart` |
| `name` | `SignUpBodyModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `email` | `SocialLogInBody` | 35 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `token` | `SocialLogInBody` | 17 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `medium` | `SocialLogInBody` | 2 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/checkout/controllers/checkout_controller.dart` |
| `phone` | `SocialLogInBody` | 45 files | `lib/helper/custom_validator.dart`, `lib/common/widgets/my_text_field.dart` |
| `cm_firebase_token` | `SocialLogInBody` | 1 files | `lib/features/auth/domain/models/signup_body_model.dart` |
| `access_token` | `SocialLogInBody` | 1 files | `lib/features/auth/widgets/social_login_widget.dart` |
| `login_type` | `SocialLogInBody` | 6 files | `lib/features/verification/screens/verification_screen.dart`, `lib/features/auth/screens/new_user_setup_screen.dart` |
| `verified` | `SocialLogInBody` | 1 files | `lib/features/auth/widgets/sign_in/existing_user_bottom_sheet.dart` |
| `guest_id` | `SocialLogInBody` | 10 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/payment_failed_dialog.dart` |
| `platform` | `SocialLogInBody` | 1 files | `lib/features/upload_doc/controller/upload_doc_controller.dart` |

## removeCustomerByPhoneUri (`/api/v1/remove-customer-by-phone` - `POST`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `id` | `AddressModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `address_type` | `AddressModel` | 16 files | `lib/common/widgets/address_widget.dart`, `lib/common/widgets/web_menu_bar.dart` |
| `contact_person_number` | `AddressModel` | 16 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/order_successful_screen.dart` |
| `address` | `AddressModel` | 44 files | `lib/common/widgets/no_data_screen.dart`, `lib/common/widgets/footer_view.dart` |
| `additional_address` | `AddressModel` | 3 files | `lib/features/parcel/screens/parcel_location_screen.dart`, `lib/features/parcel/widgets/receiver_details_botton_sheet_widget.dart` |
| `latitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `longitude` | `AddressModel` | 47 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `zone_ids` | `AddressModel` | 30 files | `lib/main.dart`, `lib/main_dev.dart` |
| `_method` | `AddressModel` | 5 files | `lib/api/curl_logger_interceptor.dart`, `lib/features/payment/controllers/dhamen_controller.dart` |
| `contact_person_name` | `AddressModel` | 14 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `road` | `AddressModel` | 9 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `house` | `AddressModel` | 11 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `floor` | `AddressModel` | 15 files | `lib/helper/price_converter.dart`, `lib/helper/date_converter.dart` |
| `area_ids` | `AddressModel` | 6 files | `lib/api/api_client.dart`, `lib/features/store/domain/repositories/store_repository.dart` |
| `contact_person_email` | `AddressModel` | 33 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `f_name` | `SignUpBodyModel` | 23 files | `lib/features/menu/screens/menu_screen.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `l_name` | `SignUpBodyModel` | 23 files | `lib/features/menu/screens/menu_screen.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `phone` | `SignUpBodyModel` | 45 files | `lib/helper/custom_validator.dart`, `lib/common/widgets/my_text_field.dart` |
| `email` | `SignUpBodyModel` | 35 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `password` | `SignUpBodyModel` | 6 files | `lib/features/profile/domain/repositories/profile_repository.dart`, `lib/features/verification/screens/new_pass_screen.dart` |
| `ref_code` | `SignUpBodyModel` | 2 files | `lib/features/refer_and_earn/screens/refer_and_earn_screen.dart`, `lib/features/profile/domain/models/userinfo_model.dart` |
| `cm_firebase_token` | `SignUpBodyModel` | 1 files | `lib/features/auth/domain/models/social_log_in_body.dart` |
| `guest_id` | `SignUpBodyModel` | 10 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/payment_failed_dialog.dart` |
| `name` | `SignUpBodyModel` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `email` | `SocialLogInBody` | 35 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `token` | `SocialLogInBody` | 17 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `medium` | `SocialLogInBody` | 2 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/checkout/controllers/checkout_controller.dart` |
| `phone` | `SocialLogInBody` | 45 files | `lib/helper/custom_validator.dart`, `lib/common/widgets/my_text_field.dart` |
| `cm_firebase_token` | `SocialLogInBody` | 1 files | `lib/features/auth/domain/models/signup_body_model.dart` |
| `access_token` | `SocialLogInBody` | 1 files | `lib/features/auth/widgets/social_login_widget.dart` |
| `login_type` | `SocialLogInBody` | 6 files | `lib/features/verification/screens/verification_screen.dart`, `lib/features/auth/screens/new_user_setup_screen.dart` |
| `verified` | `SocialLogInBody` | 1 files | `lib/features/auth/widgets/sign_in/existing_user_bottom_sheet.dart` |
| `guest_id` | `SocialLogInBody` | 10 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/payment_failed_dialog.dart` |
| `platform` | `SocialLogInBody` | 1 files | `lib/features/upload_doc/controller/upload_doc_controller.dart` |

## businessPlanUri (`/api/v1/vendor/business_plan` - `POST`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `business_plan` | `BusinessPlanBody` | 1 files | `lib/features/auth/domain/models/store_body_model.dart` |
| `store_id` | `BusinessPlanBody` | 39 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `package_id` | `BusinessPlanBody` | 4 files | `lib/features/business/screens/subscription_payment_screen.dart`, `lib/features/store/domain/models/store_model.dart` |
| `payment` | `BusinessPlanBody` | 1 files | `lib/features/order/domain/services/order_service.dart` |
| `callback` | `BusinessPlanBody` | 2 files | `lib/common/widgets/not_logged_in_screen.dart`, `lib/features/auth/widgets/zone_selection_widget.dart` |
| `type` | `BusinessPlanBody` | 43 files | `lib/api/api_client.dart`, `lib/helper/notification_helper.dart` |
| `id` | `PackageModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `package_name` | `PackageModel` | 1 files | `lib/features/business/widgets/package_card_widget.dart` |
| `price` | `PackageModel` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `validity` | `PackageModel` | 3 files | `lib/features/business/widgets/package_card_widget.dart`, `lib/features/home/widgets/refer_bottom_sheet_widget.dart` |
| `max_order` | `PackageModel` | 2 files | `lib/features/business/widgets/package_card_widget.dart`, `lib/features/store/domain/models/store_model.dart` |
| `max_product` | `PackageModel` | 2 files | `lib/features/business/widgets/package_card_widget.dart`, `lib/features/store/domain/models/store_model.dart` |
| `pos` | `PackageModel` | 2 files | `lib/features/business/widgets/package_card_widget.dart`, `lib/features/store/domain/models/store_model.dart` |
| `mobile_app` | `PackageModel` | 2 files | `lib/features/business/widgets/package_card_widget.dart`, `lib/features/store/domain/models/store_model.dart` |
| `chat` | `PackageModel` | 7 files | `lib/common/widgets/menu_drawer.dart`, `lib/features/business/widgets/package_card_widget.dart` |
| `review` | `PackageModel` | 4 files | `lib/features/review/widgets/review_dialog_widget.dart`, `lib/features/review/widgets/review_widget.dart` |
| `self_delivery` | `PackageModel` | 2 files | `lib/features/business/widgets/package_card_widget.dart`, `lib/features/store/domain/models/store_model.dart` |
| `status` | `PackageModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `PackageModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `PackageModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `colour` | `PackageModel` | 131 files | `lib/common/widgets/custom_app_bar.dart`, `lib/common/widgets/item_bottom_sheet.dart` |

## businessPlanPaymentUri (`/api/v1/vendor/subscription/payment/api` - `POST`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `business_plan` | `BusinessPlanBody` | 1 files | `lib/features/auth/domain/models/store_body_model.dart` |
| `store_id` | `BusinessPlanBody` | 39 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `package_id` | `BusinessPlanBody` | 4 files | `lib/features/business/screens/subscription_payment_screen.dart`, `lib/features/store/domain/models/store_model.dart` |
| `payment` | `BusinessPlanBody` | 1 files | `lib/features/order/domain/services/order_service.dart` |
| `callback` | `BusinessPlanBody` | 2 files | `lib/common/widgets/not_logged_in_screen.dart`, `lib/features/auth/widgets/zone_selection_widget.dart` |
| `type` | `BusinessPlanBody` | 43 files | `lib/api/api_client.dart`, `lib/helper/notification_helper.dart` |
| `id` | `PackageModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `package_name` | `PackageModel` | 1 files | `lib/features/business/widgets/package_card_widget.dart` |
| `price` | `PackageModel` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `validity` | `PackageModel` | 3 files | `lib/features/business/widgets/package_card_widget.dart`, `lib/features/home/widgets/refer_bottom_sheet_widget.dart` |
| `max_order` | `PackageModel` | 2 files | `lib/features/business/widgets/package_card_widget.dart`, `lib/features/store/domain/models/store_model.dart` |
| `max_product` | `PackageModel` | 2 files | `lib/features/business/widgets/package_card_widget.dart`, `lib/features/store/domain/models/store_model.dart` |
| `pos` | `PackageModel` | 2 files | `lib/features/business/widgets/package_card_widget.dart`, `lib/features/store/domain/models/store_model.dart` |
| `mobile_app` | `PackageModel` | 2 files | `lib/features/business/widgets/package_card_widget.dart`, `lib/features/store/domain/models/store_model.dart` |
| `chat` | `PackageModel` | 7 files | `lib/common/widgets/menu_drawer.dart`, `lib/features/business/widgets/package_card_widget.dart` |
| `review` | `PackageModel` | 4 files | `lib/features/review/widgets/review_dialog_widget.dart`, `lib/features/review/widgets/review_widget.dart` |
| `self_delivery` | `PackageModel` | 2 files | `lib/features/business/widgets/package_card_widget.dart`, `lib/features/store/domain/models/store_model.dart` |
| `status` | `PackageModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `PackageModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `PackageModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `colour` | `PackageModel` | 131 files | `lib/common/widgets/custom_app_bar.dart`, `lib/common/widgets/item_bottom_sheet.dart` |

## storePackagesUri (`/api/v1/vendor/package-view` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `business_plan` | `BusinessPlanBody` | 1 files | `lib/features/auth/domain/models/store_body_model.dart` |
| `store_id` | `BusinessPlanBody` | 39 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `package_id` | `BusinessPlanBody` | 4 files | `lib/features/business/screens/subscription_payment_screen.dart`, `lib/features/store/domain/models/store_model.dart` |
| `payment` | `BusinessPlanBody` | 1 files | `lib/features/order/domain/services/order_service.dart` |
| `callback` | `BusinessPlanBody` | 2 files | `lib/common/widgets/not_logged_in_screen.dart`, `lib/features/auth/widgets/zone_selection_widget.dart` |
| `type` | `BusinessPlanBody` | 43 files | `lib/api/api_client.dart`, `lib/helper/notification_helper.dart` |
| `id` | `PackageModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `package_name` | `PackageModel` | 1 files | `lib/features/business/widgets/package_card_widget.dart` |
| `price` | `PackageModel` | 31 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `validity` | `PackageModel` | 3 files | `lib/features/business/widgets/package_card_widget.dart`, `lib/features/home/widgets/refer_bottom_sheet_widget.dart` |
| `max_order` | `PackageModel` | 2 files | `lib/features/business/widgets/package_card_widget.dart`, `lib/features/store/domain/models/store_model.dart` |
| `max_product` | `PackageModel` | 2 files | `lib/features/business/widgets/package_card_widget.dart`, `lib/features/store/domain/models/store_model.dart` |
| `pos` | `PackageModel` | 2 files | `lib/features/business/widgets/package_card_widget.dart`, `lib/features/store/domain/models/store_model.dart` |
| `mobile_app` | `PackageModel` | 2 files | `lib/features/business/widgets/package_card_widget.dart`, `lib/features/store/domain/models/store_model.dart` |
| `chat` | `PackageModel` | 7 files | `lib/common/widgets/menu_drawer.dart`, `lib/features/business/widgets/package_card_widget.dart` |
| `review` | `PackageModel` | 4 files | `lib/features/review/widgets/review_dialog_widget.dart`, `lib/features/review/widgets/review_widget.dart` |
| `self_delivery` | `PackageModel` | 2 files | `lib/features/business/widgets/package_card_widget.dart`, `lib/features/store/domain/models/store_model.dart` |
| `status` | `PackageModel` | 42 files | `lib/helper/free_delivery_helper.dart`, `lib/features/cart/screens/cart_screen.dart` |
| `created_at` | `PackageModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `PackageModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `colour` | `PackageModel` | 131 files | `lib/common/widgets/custom_app_bar.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `tax` | `StoreBodyModel` | 7 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `lat` | `StoreBodyModel` | 14 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/location/screens/pick_map_screen.dart` |
| `lng` | `StoreBodyModel` | 14 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/location/screens/pick_map_screen.dart` |
| `f_name` | `StoreBodyModel` | 23 files | `lib/features/menu/screens/menu_screen.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `l_name` | `StoreBodyModel` | 23 files | `lib/features/menu/screens/menu_screen.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `phone` | `StoreBodyModel` | 45 files | `lib/helper/custom_validator.dart`, `lib/common/widgets/my_text_field.dart` |
| `email` | `StoreBodyModel` | 35 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `password` | `StoreBodyModel` | 6 files | `lib/features/profile/domain/repositories/profile_repository.dart`, `lib/features/verification/screens/new_pass_screen.dart` |
| `zone_id` | `StoreBodyModel` | 35 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `module_id` | `StoreBodyModel` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `business_plan` | `StoreBodyModel` | 1 files | `lib/features/business/domain/models/business_plan_body.dart` |
| `package_id` | `StoreBodyModel` | 4 files | `lib/features/business/screens/subscription_payment_screen.dart`, `lib/features/store/domain/models/store_model.dart` |
| `type` | `StoreBodyModel` | 43 files | `lib/api/api_client.dart`, `lib/helper/notification_helper.dart` |

## conversationListUri (`/api/v1/customer/message/list` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `total_size` | `ConversationsModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `ConversationsModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `offset` | `ConversationsModel` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `id` | `ConversationsModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `sender_id` | `ConversationsModel` | 4 files | `lib/features/chat/screens/conversation_screen.dart`, `lib/features/chat/widgets/web_conversation_list_view_widget.dart` |
| `sender_type` | `ConversationsModel` | 4 files | `lib/features/chat/screens/conversation_screen.dart`, `lib/features/chat/controllers/chat_controller.dart` |
| `receiver_type` | `ConversationsModel` | 6 files | `lib/features/chat/screens/conversation_screen.dart`, `lib/features/chat/controllers/chat_controller.dart` |
| `unread_message_count` | `ConversationsModel` | 3 files | `lib/features/chat/screens/conversation_screen.dart`, `lib/features/chat/controllers/chat_controller.dart` |
| `last_message_time` | `ConversationsModel` | 3 files | `lib/features/chat/screens/conversation_screen.dart`, `lib/features/chat/controllers/chat_controller.dart` |
| `created_at` | `ConversationsModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `ConversationsModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `sender` | `ConversationsModel` | 3 files | `lib/features/chat/screens/conversation_screen.dart`, `lib/features/chat/controllers/chat_controller.dart` |
| `receiver` | `ConversationsModel` | 5 files | `lib/features/chat/screens/chat_screen.dart`, `lib/features/chat/screens/conversation_screen.dart` |
| `last_message` | `ConversationsModel` | 2 files | `lib/features/chat/screens/conversation_screen.dart`, `lib/features/chat/widgets/web_conversation_list_view_widget.dart` |
| `f_name` | `ConversationsModel` | 23 files | `lib/features/menu/screens/menu_screen.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `l_name` | `ConversationsModel` | 23 files | `lib/features/menu/screens/menu_screen.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `phone` | `ConversationsModel` | 45 files | `lib/helper/custom_validator.dart`, `lib/common/widgets/my_text_field.dart` |
| `email` | `ConversationsModel` | 35 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `image_full_url` | `ConversationsModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |

## searchConversationListUri (`/api/v1/customer/message/search-list` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `total_size` | `ConversationsModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `ConversationsModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `offset` | `ConversationsModel` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `id` | `ConversationsModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `sender_id` | `ConversationsModel` | 4 files | `lib/features/chat/screens/conversation_screen.dart`, `lib/features/chat/widgets/web_conversation_list_view_widget.dart` |
| `sender_type` | `ConversationsModel` | 4 files | `lib/features/chat/screens/conversation_screen.dart`, `lib/features/chat/controllers/chat_controller.dart` |
| `receiver_type` | `ConversationsModel` | 6 files | `lib/features/chat/screens/conversation_screen.dart`, `lib/features/chat/controllers/chat_controller.dart` |
| `unread_message_count` | `ConversationsModel` | 3 files | `lib/features/chat/screens/conversation_screen.dart`, `lib/features/chat/controllers/chat_controller.dart` |
| `last_message_time` | `ConversationsModel` | 3 files | `lib/features/chat/screens/conversation_screen.dart`, `lib/features/chat/controllers/chat_controller.dart` |
| `created_at` | `ConversationsModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `ConversationsModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `sender` | `ConversationsModel` | 3 files | `lib/features/chat/screens/conversation_screen.dart`, `lib/features/chat/controllers/chat_controller.dart` |
| `receiver` | `ConversationsModel` | 5 files | `lib/features/chat/screens/chat_screen.dart`, `lib/features/chat/screens/conversation_screen.dart` |
| `last_message` | `ConversationsModel` | 2 files | `lib/features/chat/screens/conversation_screen.dart`, `lib/features/chat/widgets/web_conversation_list_view_widget.dart` |
| `f_name` | `ConversationsModel` | 23 files | `lib/features/menu/screens/menu_screen.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `l_name` | `ConversationsModel` | 23 files | `lib/features/menu/screens/menu_screen.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `phone` | `ConversationsModel` | 45 files | `lib/helper/custom_validator.dart`, `lib/common/widgets/my_text_field.dart` |
| `email` | `ConversationsModel` | 35 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `image_full_url` | `ConversationsModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |

## messageListUri (`/api/v1/customer/message/details` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `total_size` | `ConversationsModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `ConversationsModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `offset` | `ConversationsModel` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `id` | `ConversationsModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `sender_id` | `ConversationsModel` | 4 files | `lib/features/chat/screens/conversation_screen.dart`, `lib/features/chat/widgets/web_conversation_list_view_widget.dart` |
| `sender_type` | `ConversationsModel` | 4 files | `lib/features/chat/screens/conversation_screen.dart`, `lib/features/chat/controllers/chat_controller.dart` |
| `receiver_type` | `ConversationsModel` | 6 files | `lib/features/chat/screens/conversation_screen.dart`, `lib/features/chat/controllers/chat_controller.dart` |
| `unread_message_count` | `ConversationsModel` | 3 files | `lib/features/chat/screens/conversation_screen.dart`, `lib/features/chat/controllers/chat_controller.dart` |
| `last_message_time` | `ConversationsModel` | 3 files | `lib/features/chat/screens/conversation_screen.dart`, `lib/features/chat/controllers/chat_controller.dart` |
| `created_at` | `ConversationsModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `ConversationsModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `sender` | `ConversationsModel` | 3 files | `lib/features/chat/screens/conversation_screen.dart`, `lib/features/chat/controllers/chat_controller.dart` |
| `receiver` | `ConversationsModel` | 5 files | `lib/features/chat/screens/chat_screen.dart`, `lib/features/chat/screens/conversation_screen.dart` |
| `last_message` | `ConversationsModel` | 2 files | `lib/features/chat/screens/conversation_screen.dart`, `lib/features/chat/widgets/web_conversation_list_view_widget.dart` |
| `f_name` | `ConversationsModel` | 23 files | `lib/features/menu/screens/menu_screen.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `l_name` | `ConversationsModel` | 23 files | `lib/features/menu/screens/menu_screen.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `phone` | `ConversationsModel` | 45 files | `lib/helper/custom_validator.dart`, `lib/common/widgets/my_text_field.dart` |
| `email` | `ConversationsModel` | 35 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `image_full_url` | `ConversationsModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |

## sendMessageUri (`/api/v1/customer/message/send` - `POST (Multipart)`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `total_size` | `ConversationsModel` | 33 files | `lib/common/widgets/paginated_list_view.dart`, `lib/features/store/screens/store_screen.dart` |
| `limit` | `ConversationsModel` | 13 files | `lib/common/models/transaction_model.dart`, `lib/features/store/domain/models/cart_suggested_item_model.dart` |
| `offset` | `ConversationsModel` | 48 files | `lib/common/widgets/paginated_list_view.dart`, `lib/common/widgets/custom_dropdown.dart` |
| `id` | `ConversationsModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `sender_id` | `ConversationsModel` | 4 files | `lib/features/chat/screens/conversation_screen.dart`, `lib/features/chat/widgets/web_conversation_list_view_widget.dart` |
| `sender_type` | `ConversationsModel` | 4 files | `lib/features/chat/screens/conversation_screen.dart`, `lib/features/chat/controllers/chat_controller.dart` |
| `receiver_type` | `ConversationsModel` | 6 files | `lib/features/chat/screens/conversation_screen.dart`, `lib/features/chat/controllers/chat_controller.dart` |
| `unread_message_count` | `ConversationsModel` | 3 files | `lib/features/chat/screens/conversation_screen.dart`, `lib/features/chat/controllers/chat_controller.dart` |
| `last_message_time` | `ConversationsModel` | 3 files | `lib/features/chat/screens/conversation_screen.dart`, `lib/features/chat/controllers/chat_controller.dart` |
| `created_at` | `ConversationsModel` | 48 files | `lib/common/widgets/history_item_widget.dart`, `lib/features/menu/screens/menu_screen.dart` |
| `updated_at` | `ConversationsModel` | 38 files | `lib/features/review/widgets/review_widget.dart`, `lib/features/notification/controllers/notification_controller.dart` |
| `sender` | `ConversationsModel` | 3 files | `lib/features/chat/screens/conversation_screen.dart`, `lib/features/chat/controllers/chat_controller.dart` |
| `receiver` | `ConversationsModel` | 5 files | `lib/features/chat/screens/chat_screen.dart`, `lib/features/chat/screens/conversation_screen.dart` |
| `last_message` | `ConversationsModel` | 2 files | `lib/features/chat/screens/conversation_screen.dart`, `lib/features/chat/widgets/web_conversation_list_view_widget.dart` |
| `f_name` | `ConversationsModel` | 23 files | `lib/features/menu/screens/menu_screen.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `l_name` | `ConversationsModel` | 23 files | `lib/features/menu/screens/menu_screen.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `phone` | `ConversationsModel` | 45 files | `lib/helper/custom_validator.dart`, `lib/common/widgets/my_text_field.dart` |
| `email` | `ConversationsModel` | 35 files | `lib/common/widgets/footer_view.dart`, `lib/features/address/screens/add_address_screen.dart` |
| `image_full_url` | `ConversationsModel` | 80 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |

## getCartListUri (`/api/v1/customer/cart/list` - `GET`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `cart_id` | `CartModel` | 183 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `price` | `CartModel` | 32 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `discounted_price` | `CartModel` | 1 files | `lib/features/checkout/screens/checkout_screen.dart` |
| `discount_amount` | `CartModel` | 4 files | `lib/features/checkout/screens/checkout_screen.dart`, `lib/features/profile/domain/models/userinfo_model.dart` |
| `quantity` | `CartModel` | 16 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/cart_count_view.dart` |
| `stock` | `CartModel` | 20 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `is_campaign` | `CartModel` | 11 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `is_loading` | `CartModel` | 49 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/cancellation_dialog.dart` |
| `id` | `CartModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `order_type` | `OnlineCart` | 19 files | `lib/features/cart/widgets/delivery_option_button_widget.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `payment_method` | `OnlineCart` | 8 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/order_successfull_dialog.dart` |
| `order_note` | `OnlineCart` | 2 files | `lib/features/order/widgets/order_info_widget.dart`, `lib/features/order/domain/models/order_model.dart` |
| `coupon_code` | `OnlineCart` | 1 files | `lib/features/order/domain/models/order_model.dart` |
| `store_id` | `OnlineCart` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `schedule_at` | `OnlineCart` | 4 files | `lib/features/order/screens/guest_track_order_screen.dart`, `lib/features/order/widgets/order_banner_view_widget.dart` |
| `address` | `OnlineCart` | 45 files | `lib/common/widgets/no_data_screen.dart`, `lib/common/widgets/footer_view.dart` |
| `receiver_details` | `OnlineCart` | 6 files | `lib/features/order/screens/order_tracking_screen.dart`, `lib/features/order/widgets/traking_map_widget.dart` |
| `latitude` | `OnlineCart` | 48 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `longitude` | `OnlineCart` | 48 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `contact_person_name` | `OnlineCart` | 15 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `contact_person_number` | `OnlineCart` | 17 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/order_successful_screen.dart` |
| `address_type` | `OnlineCart` | 17 files | `lib/common/widgets/address_widget.dart`, `lib/common/widgets/web_menu_bar.dart` |
| `charge_payer` | `OnlineCart` | 2 files | `lib/features/order/widgets/order_info_widget.dart`, `lib/features/order/domain/models/order_model.dart` |
| `road` | `OnlineCart` | 10 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `apartment` | `OnlineCart` | 12 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `floor` | `OnlineCart` | 16 files | `lib/helper/price_converter.dart`, `lib/helper/date_converter.dart` |
| `dm_tips` | `OnlineCart` | 3 files | `lib/features/order/screens/order_details_screen.dart`, `lib/features/order/widgets/order_calcuation_widget.dart` |
| `unavailable_item_note` | `OnlineCart` | 2 files | `lib/features/order/widgets/order_info_widget.dart`, `lib/features/order/domain/models/order_model.dart` |
| `delivery_instruction` | `OnlineCart` | 2 files | `lib/features/order/widgets/order_info_widget.dart`, `lib/features/order/domain/models/order_model.dart` |
| `cutlery` | `OnlineCart` | 4 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/order/widgets/order_info_widget.dart` |
| `guest_id` | `OnlineCart` | 11 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/payment_failed_dialog.dart` |
| `extra_packaging_amount` | `OnlineCart` | 7 files | `lib/features/cart/widgets/extra_packaging_widget.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `password` | `OnlineCart` | 7 files | `lib/features/profile/domain/repositories/profile_repository.dart`, `lib/features/verification/screens/new_pass_screen.dart` |
| `item_id` | `OnlineCart` | 5 files | `lib/features/cart/controllers/cart_controller.dart`, `lib/features/cart/domain/models/online_cart_model.dart` |
| `item_campaign_id` | `OnlineCart` | 3 files | `lib/features/order/screens/order_details_screen.dart`, `lib/features/order/widgets/order_info_widget.dart` |
| `price` | `OnlineCart` | 32 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `variant` | `OnlineCart` | 1 files | `lib/features/order/domain/models/order_details_model.dart` |
| `quantity` | `OnlineCart` | 17 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/cart_count_view.dart` |
| `add_on_ids` | `OnlineCart` | 5 files | `lib/features/cart/widgets/cart_item_widget.dart`, `lib/features/cart/domain/services/cart_service.dart` |
| `add_on_qtys` | `OnlineCart` | 2 files | `lib/features/cart/domain/services/cart_service.dart`, `lib/features/cart/domain/models/online_cart_model.dart` |
| `model` | `OnlineCart` | 1 files | `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart` |
| `item_type` | `OnlineCart` | 1 files | `lib/features/cart/domain/models/online_cart_model.dart` |
| `name` | `OnlineCart` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `values` | `OnlineCart` | 4 files | `lib/flavour.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `label` | `OnlineCart` | 6 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/features/favourite/widgets/fav_store_card_widget.dart` |
| `id` | `OnlineCartModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `user_id` | `OnlineCartModel` | 8 files | `lib/features/payment/screens/payment_webview_screen.dart`, `lib/features/payment/screens/payment_screen.dart` |
| `module_id` | `OnlineCartModel` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `item_id` | `OnlineCartModel` | 4 files | `lib/features/cart/controllers/cart_controller.dart`, `lib/features/flash_sale/domain/models/product_flash_sale.dart` |
| `is_guest` | `OnlineCartModel` | 3 files | `lib/features/order/screens/order_details_screen.dart`, `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart` |
| ... | ... | ... | *10 more required fields* |

## removeAllCartUri (`/api/v1/customer/cart/remove` - `DELETE`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `cart_id` | `CartModel` | 183 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `price` | `CartModel` | 32 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `discounted_price` | `CartModel` | 1 files | `lib/features/checkout/screens/checkout_screen.dart` |
| `discount_amount` | `CartModel` | 4 files | `lib/features/checkout/screens/checkout_screen.dart`, `lib/features/profile/domain/models/userinfo_model.dart` |
| `quantity` | `CartModel` | 16 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/cart_count_view.dart` |
| `stock` | `CartModel` | 20 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `is_campaign` | `CartModel` | 11 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `is_loading` | `CartModel` | 49 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/cancellation_dialog.dart` |
| `id` | `CartModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `order_type` | `OnlineCart` | 19 files | `lib/features/cart/widgets/delivery_option_button_widget.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `payment_method` | `OnlineCart` | 8 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/order_successfull_dialog.dart` |
| `order_note` | `OnlineCart` | 2 files | `lib/features/order/widgets/order_info_widget.dart`, `lib/features/order/domain/models/order_model.dart` |
| `coupon_code` | `OnlineCart` | 1 files | `lib/features/order/domain/models/order_model.dart` |
| `store_id` | `OnlineCart` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `schedule_at` | `OnlineCart` | 4 files | `lib/features/order/screens/guest_track_order_screen.dart`, `lib/features/order/widgets/order_banner_view_widget.dart` |
| `address` | `OnlineCart` | 45 files | `lib/common/widgets/no_data_screen.dart`, `lib/common/widgets/footer_view.dart` |
| `receiver_details` | `OnlineCart` | 6 files | `lib/features/order/screens/order_tracking_screen.dart`, `lib/features/order/widgets/traking_map_widget.dart` |
| `latitude` | `OnlineCart` | 48 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `longitude` | `OnlineCart` | 48 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `contact_person_name` | `OnlineCart` | 15 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `contact_person_number` | `OnlineCart` | 17 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/order_successful_screen.dart` |
| `address_type` | `OnlineCart` | 17 files | `lib/common/widgets/address_widget.dart`, `lib/common/widgets/web_menu_bar.dart` |
| `charge_payer` | `OnlineCart` | 2 files | `lib/features/order/widgets/order_info_widget.dart`, `lib/features/order/domain/models/order_model.dart` |
| `road` | `OnlineCart` | 10 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `apartment` | `OnlineCart` | 12 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `floor` | `OnlineCart` | 16 files | `lib/helper/price_converter.dart`, `lib/helper/date_converter.dart` |
| `dm_tips` | `OnlineCart` | 3 files | `lib/features/order/screens/order_details_screen.dart`, `lib/features/order/widgets/order_calcuation_widget.dart` |
| `unavailable_item_note` | `OnlineCart` | 2 files | `lib/features/order/widgets/order_info_widget.dart`, `lib/features/order/domain/models/order_model.dart` |
| `delivery_instruction` | `OnlineCart` | 2 files | `lib/features/order/widgets/order_info_widget.dart`, `lib/features/order/domain/models/order_model.dart` |
| `cutlery` | `OnlineCart` | 4 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/order/widgets/order_info_widget.dart` |
| `guest_id` | `OnlineCart` | 11 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/payment_failed_dialog.dart` |
| `extra_packaging_amount` | `OnlineCart` | 7 files | `lib/features/cart/widgets/extra_packaging_widget.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `password` | `OnlineCart` | 7 files | `lib/features/profile/domain/repositories/profile_repository.dart`, `lib/features/verification/screens/new_pass_screen.dart` |
| `item_id` | `OnlineCart` | 5 files | `lib/features/cart/controllers/cart_controller.dart`, `lib/features/cart/domain/models/online_cart_model.dart` |
| `item_campaign_id` | `OnlineCart` | 3 files | `lib/features/order/screens/order_details_screen.dart`, `lib/features/order/widgets/order_info_widget.dart` |
| `price` | `OnlineCart` | 32 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `variant` | `OnlineCart` | 1 files | `lib/features/order/domain/models/order_details_model.dart` |
| `quantity` | `OnlineCart` | 17 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/cart_count_view.dart` |
| `add_on_ids` | `OnlineCart` | 5 files | `lib/features/cart/widgets/cart_item_widget.dart`, `lib/features/cart/domain/services/cart_service.dart` |
| `add_on_qtys` | `OnlineCart` | 2 files | `lib/features/cart/domain/services/cart_service.dart`, `lib/features/cart/domain/models/online_cart_model.dart` |
| `model` | `OnlineCart` | 1 files | `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart` |
| `item_type` | `OnlineCart` | 1 files | `lib/features/cart/domain/models/online_cart_model.dart` |
| `name` | `OnlineCart` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `values` | `OnlineCart` | 4 files | `lib/flavour.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `label` | `OnlineCart` | 6 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/features/favourite/widgets/fav_store_card_widget.dart` |
| `id` | `OnlineCartModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `user_id` | `OnlineCartModel` | 8 files | `lib/features/payment/screens/payment_webview_screen.dart`, `lib/features/payment/screens/payment_screen.dart` |
| `module_id` | `OnlineCartModel` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `item_id` | `OnlineCartModel` | 4 files | `lib/features/cart/controllers/cart_controller.dart`, `lib/features/flash_sale/domain/models/product_flash_sale.dart` |
| `is_guest` | `OnlineCartModel` | 3 files | `lib/features/order/screens/order_details_screen.dart`, `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart` |
| ... | ... | ... | *10 more required fields* |

## removeItemCartUri (`/api/v1/customer/cart/remove-item` - `DELETE`)

| JSON Field Key | Dart Model | References | Sample Usage |
|---|---|---|---|
| `cart_id` | `CartModel` | 183 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `price` | `CartModel` | 32 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `discounted_price` | `CartModel` | 1 files | `lib/features/checkout/screens/checkout_screen.dart` |
| `discount_amount` | `CartModel` | 4 files | `lib/features/checkout/screens/checkout_screen.dart`, `lib/features/profile/domain/models/userinfo_model.dart` |
| `quantity` | `CartModel` | 16 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/cart_count_view.dart` |
| `stock` | `CartModel` | 20 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `is_campaign` | `CartModel` | 11 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `is_loading` | `CartModel` | 49 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/cancellation_dialog.dart` |
| `id` | `CartModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `order_type` | `OnlineCart` | 19 files | `lib/features/cart/widgets/delivery_option_button_widget.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `payment_method` | `OnlineCart` | 8 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/order_successfull_dialog.dart` |
| `order_note` | `OnlineCart` | 2 files | `lib/features/order/widgets/order_info_widget.dart`, `lib/features/order/domain/models/order_model.dart` |
| `coupon_code` | `OnlineCart` | 1 files | `lib/features/order/domain/models/order_model.dart` |
| `store_id` | `OnlineCart` | 40 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/custom_favourite_widget.dart` |
| `schedule_at` | `OnlineCart` | 4 files | `lib/features/order/screens/guest_track_order_screen.dart`, `lib/features/order/widgets/order_banner_view_widget.dart` |
| `address` | `OnlineCart` | 45 files | `lib/common/widgets/no_data_screen.dart`, `lib/common/widgets/footer_view.dart` |
| `receiver_details` | `OnlineCart` | 6 files | `lib/features/order/screens/order_tracking_screen.dart`, `lib/features/order/widgets/traking_map_widget.dart` |
| `latitude` | `OnlineCart` | 48 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `longitude` | `OnlineCart` | 48 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `contact_person_name` | `OnlineCart` | 15 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `contact_person_number` | `OnlineCart` | 17 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/order_successful_screen.dart` |
| `address_type` | `OnlineCart` | 17 files | `lib/common/widgets/address_widget.dart`, `lib/common/widgets/web_menu_bar.dart` |
| `charge_payer` | `OnlineCart` | 2 files | `lib/features/order/widgets/order_info_widget.dart`, `lib/features/order/domain/models/order_model.dart` |
| `road` | `OnlineCart` | 10 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `apartment` | `OnlineCart` | 12 files | `lib/features/address/screens/add_address_screen.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `floor` | `OnlineCart` | 16 files | `lib/helper/price_converter.dart`, `lib/helper/date_converter.dart` |
| `dm_tips` | `OnlineCart` | 3 files | `lib/features/order/screens/order_details_screen.dart`, `lib/features/order/widgets/order_calcuation_widget.dart` |
| `unavailable_item_note` | `OnlineCart` | 2 files | `lib/features/order/widgets/order_info_widget.dart`, `lib/features/order/domain/models/order_model.dart` |
| `delivery_instruction` | `OnlineCart` | 2 files | `lib/features/order/widgets/order_info_widget.dart`, `lib/features/order/domain/models/order_model.dart` |
| `cutlery` | `OnlineCart` | 4 files | `lib/features/cart/screens/cart_screen.dart`, `lib/features/order/widgets/order_info_widget.dart` |
| `guest_id` | `OnlineCart` | 11 files | `lib/features/checkout/screens/order_successful_screen.dart`, `lib/features/checkout/widgets/payment_failed_dialog.dart` |
| `extra_packaging_amount` | `OnlineCart` | 7 files | `lib/features/cart/widgets/extra_packaging_widget.dart`, `lib/features/checkout/screens/checkout_screen.dart` |
| `password` | `OnlineCart` | 7 files | `lib/features/profile/domain/repositories/profile_repository.dart`, `lib/features/verification/screens/new_pass_screen.dart` |
| `item_id` | `OnlineCart` | 5 files | `lib/features/cart/controllers/cart_controller.dart`, `lib/features/cart/domain/models/online_cart_model.dart` |
| `item_campaign_id` | `OnlineCart` | 3 files | `lib/features/order/screens/order_details_screen.dart`, `lib/features/order/widgets/order_info_widget.dart` |
| `price` | `OnlineCart` | 32 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/web_item_widget.dart` |
| `variant` | `OnlineCart` | 1 files | `lib/features/order/domain/models/order_details_model.dart` |
| `quantity` | `OnlineCart` | 17 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/common/widgets/cart_count_view.dart` |
| `add_on_ids` | `OnlineCart` | 5 files | `lib/features/cart/widgets/cart_item_widget.dart`, `lib/features/cart/domain/services/cart_service.dart` |
| `add_on_qtys` | `OnlineCart` | 2 files | `lib/features/cart/domain/services/cart_service.dart`, `lib/features/cart/domain/models/online_cart_model.dart` |
| `model` | `OnlineCart` | 1 files | `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart` |
| `item_type` | `OnlineCart` | 1 files | `lib/features/cart/domain/models/online_cart_model.dart` |
| `name` | `OnlineCart` | 124 files | `lib/flavour.dart`, `lib/api/api_client.dart` |
| `values` | `OnlineCart` | 4 files | `lib/flavour.dart`, `lib/common/widgets/item_bottom_sheet.dart` |
| `label` | `OnlineCart` | 6 files | `lib/common/widgets/item_bottom_sheet.dart`, `lib/features/favourite/widgets/fav_store_card_widget.dart` |
| `id` | `OnlineCartModel` | 185 files | `lib/local/cache_response.g.dart`, `lib/local/cache_response.dart` |
| `user_id` | `OnlineCartModel` | 8 files | `lib/features/payment/screens/payment_webview_screen.dart`, `lib/features/payment/screens/payment_screen.dart` |
| `module_id` | `OnlineCartModel` | 45 files | `lib/api/dio_client.dart`, `lib/api/api_client.dart` |
| `item_id` | `OnlineCartModel` | 4 files | `lib/features/cart/controllers/cart_controller.dart`, `lib/features/flash_sale/domain/models/product_flash_sale.dart` |
| `is_guest` | `OnlineCartModel` | 3 files | `lib/features/order/screens/order_details_screen.dart`, `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart` |
| ... | ... | ... | *10 more required fields* |

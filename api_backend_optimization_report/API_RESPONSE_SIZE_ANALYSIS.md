# API Response Size Analysis

> [!NOTE]
> **Measured vs. Estimated:** No live API response JSON dumps were executed during this static read-only audit. Therefore, exact byte sizes (KB/MB) cannot be measured statically. Below is the static field-count reduction potential per model.

| Model File | Classes | Total Fields | Required Fields | Safe to Remove | Field Reduction % |
|---|---|---|---|---|---|
| `lib/common/models/config_model.dart` | `ConfigModel, BaseUrls` | 148 | 113 | 35 | 23.6% |
| `lib/features/auth/domain/models/store_body_model.dart` | `StoreBodyModel` | 40 | 13 | 27 | 67.5% |
| `lib/features/rental_module/rental_cart_screen/domain/models/car_cart_model.dart` | `CarCartModel, Carts` | 63 | 40 | 23 | 36.5% |
| `lib/features/parcel/domain/models/place_details_model.dart` | `PlaceDetailsModel, Result` | 27 | 17 | 10 | 37.0% |
| `lib/features/order/domain/models/order_model.dart` | `PaginatedOrderModel, OrderModel` | 82 | 72 | 10 | 12.2% |
| `lib/features/store/domain/models/store_model.dart` | `StoreModel, Store` | 101 | 92 | 9 | 8.9% |
| `lib/features/home/domain/models/advertisement_model.dart` | `AdvertisementModel` | 27 | 19 | 8 | 29.6% |
| `lib/features/checkout/domain/models/place_order_body_model.dart` | `PlaceOrderBodyModel, OnlineCart` | 42 | 36 | 6 | 14.3% |
| `lib/features/location/domain/models/prediction_model.dart` | `PredictionModel, TextModel` | 11 | 6 | 5 | 45.5% |
| `lib/features/location/domain/models/zone_data_model.dart` | `ZoneDataModel, Coordinates` | 14 | 10 | 4 | 28.6% |
| `lib/features/order/domain/models/order_details_model.dart` | `OrderDetailsModel, AddOn` | 17 | 13 | 4 | 23.5% |
| `lib/features/review/domain/models/review_body_model.dart` | `ReviewBodyModel` | 6 | 3 | 3 | 50.0% |
| `lib/features/flash_sale/domain/models/flash_sale_model.dart` | `FlashSaleModel, ActiveProducts` | 37 | 34 | 3 | 8.1% |
| `lib/features/auth/domain/models/delivery_man_body.dart` | `DeliveryManBody` | 10 | 7 | 3 | 30.0% |
| `lib/features/splash/domain/models/landing_model.dart` | `LandingModel, SpecialCriterias` | 43 | 40 | 3 | 7.0% |
| `lib/common/models/transaction_model.dart` | `TransactionModel, Transaction` | 11 | 9 | 2 | 18.2% |
| `lib/features/banner/domain/models/others_banner_model.dart` | `ParcelOtherBannerModel, Banners` | 10 | 8 | 2 | 20.0% |
| `lib/features/item/domain/models/basic_medicine_model.dart` | `BasicMedicineModel, CategoryIds` | 26 | 24 | 2 | 7.7% |
| `lib/features/profile/domain/models/userinfo_model.dart` | `UserInfoModel` | 21 | 19 | 2 | 9.5% |
| `lib/features/checkout/domain/models/distance_model.dart` | `DistanceModel, Rows` | 7 | 5 | 2 | 28.6% |
| `lib/features/business/domain/models/business_plan_body.dart` | `BusinessPlanBody` | 8 | 6 | 2 | 25.0% |
| `lib/features/parcel/domain/models/why_choose_model.dart` | `WhyChooseModel, Banners` | 15 | 13 | 2 | 13.3% |
| `lib/features/chat/domain/models/conversation_model.dart` | `ConversationsModel, Conversation` | 21 | 19 | 2 | 9.5% |
| `lib/features/home/domain/models/cashback_model.dart` | `CashBackModel, Translations` | 19 | 17 | 2 | 10.5% |
| `lib/features/store/domain/models/store_banner_model.dart` | `StoreBannerModel` | 13 | 12 | 1 | 7.7% |
| `lib/features/banner/domain/models/promotional_banner_model.dart` | `PromotionalBanner` | 2 | 1 | 1 | 50.0% |
| `lib/features/cart/domain/models/online_cart_model.dart` | `OnlineCartModel, Variation` | 16 | 15 | 1 | 6.2% |
| `lib/features/wallet/domain/models/fund_bonus_model.dart` | `FundBonusModel, Translations` | 17 | 16 | 1 | 5.9% |
| `lib/features/profile/domain/models/update_user_model.dart` | `UpdateUserModel` | 8 | 7 | 1 | 12.5% |
| `lib/features/verification/domain/models/verification_data_model.dart` | `VerificationDataModel` | 6 | 5 | 1 | 16.7% |
| `lib/features/business/domain/models/package_model.dart` | `PackageModel, Packages` | 16 | 15 | 1 | 6.2% |
| `lib/features/parcel/domain/models/video_content_model.dart` | `VideoContentModel, BannerContents` | 16 | 15 | 1 | 6.2% |
| `lib/features/auth/domain/models/social_log_in_body.dart` | `SocialLogInBody` | 11 | 10 | 1 | 9.1% |
| `lib/features/chat/domain/models/chat_model.dart` | `ChatModel, Message` | 28 | 27 | 1 | 3.6% |
| `lib/common/models/module_model.dart` | `ModuleModel, ModuleZoneData` | 14 | 14 | 0 | 0.0% |
| `lib/common/models/error_response.dart` | `ErrorResponse, Errors` | 2 | 2 | 0 | 0.0% |
| `lib/common/models/translation.dart` | `Translation` | 4 | 4 | 0 | 0.0% |
| `lib/features/store/domain/models/cart_suggested_item_model.dart` | `CartSuggestItemModel` | 3 | 3 | 0 | 0.0% |
| `lib/features/store/domain/models/recommended_product_model.dart` | `RecommendedItemModel` | 3 | 3 | 0 | 0.0% |
| `lib/features/banner/domain/models/banner_model.dart` | `BannerModel, Banner` | 7 | 7 | 0 | 0.0% |
| `lib/features/cart/domain/models/cart_model.dart` | `CartModel, AddOn` | 10 | 10 | 0 | 0.0% |
| `lib/features/wallet/domain/models/wallet_filter_body_model.dart` | `WalletFilterBodyModel` | 2 | 2 | 0 | 0.0% |
| `lib/features/address/domain/models/address_model.dart` | `AddressModel` | 15 | 15 | 0 | 0.0% |
| `lib/features/review/domain/models/review_model.dart` | `ReviewModel` | 10 | 10 | 0 | 0.0% |
| `lib/features/item/domain/models/basic_campaign_model.dart` | `BasicCampaignModel` | 8 | 8 | 0 | 0.0% |
| `lib/features/item/domain/models/item_model.dart` | `ItemModel, Item` | 45 | 45 | 0 | 0.0% |
| `lib/features/item/domain/models/common_condition_model.dart` | `CommonConditionModel, Translations` | 12 | 12 | 0 | 0.0% |
| `lib/features/profile/domain/models/update_profile_response_model.dart` | `UpdateProfileResponseModel` | 3 | 3 | 0 | 0.0% |
| `lib/features/search/domain/models/popular_categories_model.dart` | `PopularCategoryModel` | 12 | 12 | 0 | 0.0% |
| `lib/features/search/domain/models/search_suggestion_model.dart` | `SearchSuggestionModel, Items` | 9 | 9 | 0 | 0.0% |
| `lib/features/checkout/domain/models/timeslote_model.dart` | `TimeSlotModel` | 3 | 3 | 0 | 0.0% |
| `lib/features/coupon/domain/models/coupon_model.dart` | `CouponModel, Store` | 18 | 18 | 0 | 0.0% |
| `lib/features/flash_sale/domain/models/product_flash_sale.dart` | `ProductFlashSale, Products` | 27 | 27 | 0 | 0.0% |
| `lib/features/payment/domain/models/offline_method_model.dart` | `OfflineMethodModel, MethodFields` | 10 | 10 | 0 | 0.0% |
| `lib/features/location/domain/models/zone_response_model.dart` | `ZoneResponseModel, ZoneData` | 24 | 24 | 0 | 0.0% |
| `lib/features/brands/domain/models/brands_model.dart` | `BrandModel, Translations` | 13 | 13 | 0 | 0.0% |
| `lib/features/parcel/domain/models/parcel_instruction_model.dart` | `ParcelInstructionModel, Data` | 13 | 13 | 0 | 0.0% |
| `lib/features/parcel/domain/models/parcel_category_model.dart` | `ParcelCategoryModel` | 8 | 8 | 0 | 0.0% |
| `lib/features/controller_screen/models/homeModel.dart` | `HomeModel` | 8 | 8 | 0 | 0.0% |
| `lib/features/notification/domain/models/notification_model.dart` | `NotificationModel, Data` | 8 | 8 | 0 | 0.0% |
| `lib/features/notification/domain/models/notification_body_model.dart` | `NotificationBodyModel` | 10 | 10 | 0 | 0.0% |
| `lib/features/auth/domain/models/delivery_man_vehicles_model.dart` | `DeliveryManVehicleModel` | 2 | 2 | 0 | 0.0% |
| `lib/features/auth/domain/models/signup_body_model.dart` | `SignUpBodyModel` | 9 | 9 | 0 | 0.0% |
| `lib/features/auth/domain/models/auth_response_model.dart` | `AuthResponseModel, IsExistUser` | 10 | 10 | 0 | 0.0% |
| `lib/features/chat/domain/models/order_chat_model.dart` | `OrderChatModel` | 3 | 3 | 0 | 0.0% |
| `lib/features/category/domain/models/category_model.dart` | `CategoryModel` | 7 | 7 | 0 | 0.0% |
| `lib/features/splash/domain/models/deep_link_body.dart` | `DeepLinkBody` | 2 | 2 | 0 | 0.0% |
| `lib/features/order/domain/models/refund_model.dart` | `RefundModel, RefundReasons` | 5 | 5 | 0 | 0.0% |
| `lib/features/order/domain/models/support_model.dart` | `SupportModel, Data` | 12 | 12 | 0 | 0.0% |
| `lib/features/order/domain/models/order_cancellation_body.dart` | `OrderCancellationBody, CancellationData` | 9 | 9 | 0 | 0.0% |
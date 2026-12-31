# API Usage Dependency Mapping

Maps each API endpoint to its repository file(s) and Dart response model(s).

| API Endpoint | Method | Repository File(s) | Response Model(s) |
|---|---|---|---|
| `/api/v1/categories` | `GET` | `lib/features/category/domain/reposotories/category_repository.dart` | `CategoryModel`, `ItemModel`, `StoreModel` |
| `/api/v1/categories/for-stores` | `GET` | `lib/features/category/domain/reposotories/category_repository.dart` | `CategoryModel`, `ItemModel`, `StoreModel` |
| `/api/v1/banners` | `GET` | `lib/features/banner/domain/repositories/banner_repository.dart` | `BannerModel`, `ParcelOtherBannerModel`, `PromotionalBanner` |
| `/api/v1/items/latest` | `GET` | `lib/features/store/domain/repositories/store_repository.dart` | `AddressModel`, `CartSuggestItemModel`, `ItemModel`, `ModuleModel`, `RecommendedItemModel`, `Store`, `StoreBannerModel`, `StoreModel` |
| `/api/v1/items/popular` | `GET` | `lib/features/item/domain/repositories/item_repository.dart` | `BasicMedicineModel`, `CommonConditionModel`, `Item`, `ItemModel` |
| `/api/v1/items/most-reviewed` | `GET` | `lib/features/item/domain/repositories/item_repository.dart` | `BasicMedicineModel`, `CommonConditionModel`, `Item`, `ItemModel` |
| `/api/v1/items/details/` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/categories/childes/` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/categories/items/` | `GET` | `lib/features/category/domain/reposotories/category_repository.dart` | `CategoryModel`, `ItemModel`, `StoreModel` |
| `/api/v1/categories/stores/` | `GET` | `lib/features/category/domain/reposotories/category_repository.dart` | `CategoryModel`, `ItemModel`, `StoreModel` |
| `/api/v1/config` | `GET` | `lib/features/splash/domain/repositories/splash_repository.dart` | `AddressModel`, `CountryResModel`, `LandingModel`, `ModuleModel`, `ResponseModel` |
| `/api/v1/customer/order/track?order_id=` | `GET` | `lib/features/order/domain/repositories/order_repository.dart` | `CancellationData`, `OrderCancellationBody`, `OrderDetailsModel`, `PaginatedOrderModel`, `RefundModel`, `SupportModel` |
| `/api/v1/customer/message/get` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/auth/forgot-password` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/auth/verify-token` | `POST` | `lib/features/verification/domain/repositories/verification_repository.dart` | `AuthResponseModel`, `ResponseModel`, `VerificationDataModel` |
| `/api/v1/auth/reset-password` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/auth/verify-phone` | `POST` | `lib/features/verification/domain/repositories/verification_repository.dart` | `AuthResponseModel`, `ResponseModel`, `VerificationDataModel` |
| `/api/v1/auth/check-email` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/auth/verify-email` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/auth/sign-up` | `POST` | `lib/features/auth/domain/reposotories/auth_repository.dart` | `AddressModel`, `ResponseModel`, `SignUpBodyModel`, `SocialLogInBody` |
| `/api/v1/auth/login` | `POST` | `lib/features/auth/domain/reposotories/auth_repository.dart` | `AddressModel`, `ResponseModel`, `SignUpBodyModel`, `SocialLogInBody` |
| `/api/v1/customer/cm-firebase-token` | `POST` | `lib/features/auth/domain/reposotories/auth_repository.dart` | `AddressModel`, `ResponseModel`, `SignUpBodyModel`, `SocialLogInBody` |
| `/api/v1/customer/order/place` | `POST (Multipart)` | `lib/features/checkout/domain/repositories/checkout_repository.dart` | `OfflineMethodModel`, `PlaceOrderBodyModel` |
| `/api/v1/customer/order/prescription/place` | `POST (Multipart)` | `lib/features/checkout/domain/repositories/checkout_repository.dart` | `OfflineMethodModel`, `PlaceOrderBodyModel` |
| `/api/v1/customer/address/list` | `GET` | `lib/features/address/domain/repositories/address_repository.dart` | `AddressModel`, `ResponseModel` |
| `/api/v1/config/get-zone-id` | `GET` | `lib/features/location/domain/repositories/location_repository.dart` | `Location`, `ZoneData`, `ZoneModel`, `ZoneResponseModel` |
| `/api/v1/zone/check` | `GET` | `lib/features/auth/domain/reposotories/store_registration_repository.dart` | `PackageModel`, `StoreBodyModel` |
| `/api/v1/customer/address/delete?address_id=` | `POST` | `lib/features/address/domain/repositories/address_repository.dart` | `AddressModel`, `ResponseModel` |
| `/api/v1/customer/address/add` | `POST` | `lib/features/address/domain/repositories/address_repository.dart` | `AddressModel`, `ResponseModel` |
| `/api/v1/customer/address/update/` | `PUT` | `lib/features/address/domain/repositories/address_repository.dart` | `AddressModel`, `ResponseModel` |
| `/api/v1/items/set-menu` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/customer/info` | `GET` | `lib/features/profile/domain/repositories/profile_repository.dart` | `ResponseModel`, `UpdateProfileResponseModel`, `UpdateUserModel`, `UserInfoModel` |
| `/api/v1/coupon/list` | `GET` | `lib/features/coupon/domain/repositories/coupon_repository.dart` | `CouponModel` |
| `/api/v1/coupon/apply?code=` | `GET` | `lib/features/coupon/domain/repositories/coupon_repository.dart` | `CouponModel` |
| `/api/v1/customer/order/running-orders` | `GET` | `lib/features/order/domain/repositories/order_repository.dart` | `CancellationData`, `OrderCancellationBody`, `OrderDetailsModel`, `PaginatedOrderModel`, `RefundModel`, `SupportModel` |
| `/api/v1/customer/order/list` | `GET` | `lib/features/order/domain/repositories/order_repository.dart` | `CancellationData`, `OrderCancellationBody`, `OrderDetailsModel`, `PaginatedOrderModel`, `RefundModel`, `SupportModel` |
| `/api/v1/customer/order/cancel` | `POST` | `lib/features/order/domain/repositories/order_repository.dart` | `CancellationData`, `OrderCancellationBody`, `OrderDetailsModel`, `PaginatedOrderModel`, `RefundModel`, `SupportModel` |
| `/api/v1/customer/order/payment-method` | `POST` | `lib/features/order/domain/repositories/order_repository.dart` | `CancellationData`, `OrderCancellationBody`, `OrderDetailsModel`, `PaginatedOrderModel`, `RefundModel`, `SupportModel` |
| `/api/v1/customer/order/details?order_id=` | `GET` | `lib/features/order/domain/repositories/order_repository.dart` | `CancellationData`, `OrderCancellationBody`, `OrderDetailsModel`, `PaginatedOrderModel`, `RefundModel`, `SupportModel` |
| `/api/v1/customer/wish-list` | `GET` | `lib/features/favourite/domain/repositories/favourite_repository.dart` | `ResponseModel` |
| `/api/v1/customer/wish-list/add?` | `POST` | `lib/features/favourite/domain/repositories/favourite_repository.dart` | `ResponseModel` |
| `/api/v1/customer/wish-list/remove?` | `DELETE` | `lib/features/favourite/domain/repositories/favourite_repository.dart` | `ResponseModel` |
| `/api/v1/customer/notifications` | `GET` | `lib/features/notification/domain/repository/notification_repository.dart` | `NotificationModel` |
| `/api/v1/customer/update-profile` | `POST, POST (Multipart)` | `lib/features/profile/domain/repositories/profile_repository.dart` | `ResponseModel`, `UpdateProfileResponseModel`, `UpdateUserModel`, `UserInfoModel` |
| `/api/v1/` | `GET` | `lib/features/category/domain/reposotories/category_repository.dart`, `lib/features/search/domain/repositories/search_repository.dart`, `lib/features/store/domain/repositories/store_repository.dart` | `AddressModel`, `CartSuggestItemModel`, `CategoryModel`, `Item`, `ItemModel`, `ModuleModel`, `PopularCategoryModel`, `RecommendedItemModel`, `SearchSuggestionModel`, `Store`, `StoreBannerModel`, `StoreModel` |
| `/api/v1/items/reviews/submit` | `POST` | `lib/features/review/domain/repositories/review_repository.dart` | `ResponseModel`, `ReviewBodyModel`, `ReviewModel` |
| `/api/v1/items/details/` | `GET` | `lib/features/item/domain/repositories/item_repository.dart` | `BasicMedicineModel`, `CommonConditionModel`, `Item`, `ItemModel` |
| `/api/v1/delivery-man/last-location?order_id=` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/delivery-man/reviews/submit` | `POST` | `lib/features/review/domain/repositories/review_repository.dart` | `ResponseModel`, `ReviewBodyModel`, `ReviewModel` |
| `/api/v1/stores/get-stores` | `GET` | `lib/features/store/domain/repositories/store_repository.dart` | `AddressModel`, `CartSuggestItemModel`, `ItemModel`, `ModuleModel`, `RecommendedItemModel`, `Store`, `StoreBannerModel`, `StoreModel` |
| `/api/v1/stores/popular` | `GET` | `lib/features/store/domain/repositories/store_repository.dart` | `AddressModel`, `CartSuggestItemModel`, `ItemModel`, `ModuleModel`, `RecommendedItemModel`, `Store`, `StoreBannerModel`, `StoreModel` |
| `/api/v1/stores/latest` | `GET` | `lib/features/store/domain/repositories/store_repository.dart` | `AddressModel`, `CartSuggestItemModel`, `ItemModel`, `ModuleModel`, `RecommendedItemModel`, `Store`, `StoreBannerModel`, `StoreModel` |
| `/api/v1/stores/top-offer-near-me` | `GET` | `lib/features/store/domain/repositories/store_repository.dart` | `AddressModel`, `CartSuggestItemModel`, `ItemModel`, `ModuleModel`, `RecommendedItemModel`, `Store`, `StoreBannerModel`, `StoreModel` |
| `/api/v1/stores/details/` | `GET` | `lib/features/store/domain/repositories/store_repository.dart` | `AddressModel`, `CartSuggestItemModel`, `ItemModel`, `ModuleModel`, `RecommendedItemModel`, `Store`, `StoreBannerModel`, `StoreModel` |
| `/api/v1/campaigns/basic` | `GET` | `lib/features/item/domain/repositories/campaign_repository.dart` | `BasicCampaignModel`, `Item` |
| `/api/v1/campaigns/item` | `GET` | `lib/features/item/domain/repositories/campaign_repository.dart` | `BasicCampaignModel`, `Item` |
| `/api/v1/campaigns/basic-campaign-details?basic_campaign_id=` | `GET` | `lib/features/item/domain/repositories/campaign_repository.dart` | `BasicCampaignModel`, `Item` |
| `/api/v1/customer/update-interest` | `POST` | `lib/features/category/domain/reposotories/category_repository.dart` | `CategoryModel`, `ItemModel`, `StoreModel` |
| `/api/v1/customer/suggested-items` | `GET` | `lib/features/search/domain/repositories/search_repository.dart` | `Item`, `PopularCategoryModel`, `SearchSuggestionModel` |
| `/api/v1/stores/reviews` | `GET` | `lib/features/review/domain/repositories/review_repository.dart` | `ResponseModel`, `ReviewBodyModel`, `ReviewModel` |
| `/api/v1/config/distance-api` | `GET` | `lib/features/checkout/domain/repositories/checkout_repository.dart` | `OfflineMethodModel`, `PlaceOrderBodyModel` |
| `/api/v1/config/place-api-autocomplete` | `GET` | `lib/features/location/domain/repositories/location_repository.dart` | `Location`, `ZoneData`, `ZoneModel`, `ZoneResponseModel` |
| `/api/v1/config/place-api-details` | `GET` | `lib/features/location/domain/repositories/location_repository.dart`, `lib/features/parcel/domain/repositories/parcel_repository.dart` | `Data`, `Location`, `ParcelCategoryModel`, `ParcelInstructionModel`, `VideoContentModel`, `WhyChooseModel`, `ZoneData`, `ZoneModel`, `ZoneResponseModel` |
| `/api/v1/config/geocode-api` | `GET` | `lib/features/location/domain/repositories/location_repository.dart` | `Location`, `ZoneData`, `ZoneModel`, `ZoneResponseModel` |
| `/api/v1/auth/social-login` | `POST` | `lib/features/auth/domain/reposotories/auth_repository.dart` | `AddressModel`, `ResponseModel`, `SignUpBodyModel`, `SocialLogInBody` |
| `/api/v1/auth/social-register` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/customer/update-zone` | `GET` | `lib/features/auth/domain/reposotories/auth_repository.dart` | `AddressModel`, `ResponseModel`, `SignUpBodyModel`, `SocialLogInBody` |
| `/api/v1/module` | `GET` | `lib/features/auth/domain/reposotories/deliveryman_registration_repository.dart`, `lib/features/splash/domain/repositories/splash_repository.dart` | `AddressModel`, `CountryResModel`, `DeliveryManBody`, `DeliveryManVehicleModel`, `LandingModel`, `ModuleModel`, `ResponseModel`, `ZoneDataModel` |
| `/api/v1/parcel-category` | `GET` | `lib/features/parcel/domain/repositories/parcel_repository.dart` | `Data`, `ParcelCategoryModel`, `ParcelInstructionModel`, `VideoContentModel`, `WhyChooseModel` |
| `/api/v1/about-us` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/privacy-policy` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/terms-and-conditions` | `GET` | `lib/features/html/domain/repositories/html_repository.dart` | - |
| `/api/v1/cancelation` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/refund-policy` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/shipping-policy` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/newsletter/subscribe` | `POST` | `lib/features/splash/domain/repositories/splash_repository.dart` | `AddressModel`, `CountryResModel`, `LandingModel`, `ModuleModel`, `ResponseModel` |
| `/api/v1/customer/remove-account` | `DELETE, POST` | `lib/features/profile/domain/repositories/profile_repository.dart` | `ResponseModel`, `UpdateProfileResponseModel`, `UpdateUserModel`, `UserInfoModel` |
| `/api/v1/customer/wallet/transactions` | `GET` | `lib/features/wallet/domain/repositories/wallet_repository.dart` | `FundBonusModel`, `TransactionModel` |
| `/api/v1/customer/loyalty-point/transactions` | `GET` | `lib/features/loyalty/domain/repositories/loyalty_repository.dart` | `TransactionModel` |
| `/api/v1/customer/loyalty-point/point-transfer` | `POST` | `lib/features/loyalty/domain/repositories/loyalty_repository.dart` | `TransactionModel` |
| `/api/v1/zone/list` | `GET` | `lib/features/auth/domain/reposotories/deliveryman_registration_repository.dart` | `DeliveryManBody`, `DeliveryManVehicleModel`, `ModuleModel`, `ZoneDataModel` |
| `/api/v1/auth/vendor/register` | `POST (Multipart)` | `lib/features/auth/domain/reposotories/store_registration_repository.dart` | `PackageModel`, `StoreBodyModel` |
| `/api/v1/auth/delivery-man/store` | `POST (Multipart)` | `lib/features/auth/domain/reposotories/deliveryman_registration_repository.dart` | `DeliveryManBody`, `DeliveryManVehicleModel`, `ModuleModel`, `ZoneDataModel` |
| `/api/v1/customer/order/refund-reasons` | `GET` | `lib/features/order/domain/repositories/order_repository.dart` | `CancellationData`, `OrderCancellationBody`, `OrderDetailsModel`, `PaginatedOrderModel`, `RefundModel`, `SupportModel` |
| `/api/v1/customer/automated-message` | `GET` | `lib/features/order/domain/repositories/order_repository.dart` | `CancellationData`, `OrderCancellationBody`, `OrderDetailsModel`, `PaginatedOrderModel`, `RefundModel`, `SupportModel` |
| `/api/v1/customer/order/refund-request` | `POST (Multipart)` | `lib/features/order/domain/repositories/order_repository.dart` | `CancellationData`, `OrderCancellationBody`, `OrderDetailsModel`, `PaginatedOrderModel`, `RefundModel`, `SupportModel` |
| `/api/v1/config/direction-api` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/vehicles/list` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/coupon/list/taxi` | `GET` | `lib/features/coupon/domain/repositories/coupon_repository.dart` | `CouponModel` |
| `/api/v1/banners/taxi` | `GET` | `lib/features/banner/domain/repositories/banner_repository.dart` | `BannerModel`, `ParcelOtherBannerModel`, `PromotionalBanner` |
| `/api/v1/vehicles/top-rated/list` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/vehicles/brand/list` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/rental/coupon/apply` | `GET` | `lib/features/coupon/domain/repositories/coupon_repository.dart` | `CouponModel` |
| `/api/v1/trip/place` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/trip/list` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/vehicle/extra_charge` | `GET` | `lib/features/checkout/domain/repositories/checkout_repository.dart` | `OfflineMethodModel`, `PlaceOrderBodyModel` |
| `/api/v1/get-vehicles` | `GET` | `lib/features/auth/domain/reposotories/deliveryman_registration_repository.dart` | `DeliveryManBody`, `DeliveryManVehicleModel`, `ModuleModel`, `ZoneDataModel` |
| `/api/v1/items/recommended` | `GET` | `lib/features/store/domain/repositories/store_repository.dart` | `AddressModel`, `CartSuggestItemModel`, `ItemModel`, `ModuleModel`, `RecommendedItemModel`, `Store`, `StoreBannerModel`, `StoreModel` |
| `/api/v1/customer/order/cancellation-reasons` | `GET` | `lib/features/order/domain/repositories/order_repository.dart` | `CancellationData`, `OrderCancellationBody`, `OrderDetailsModel`, `PaginatedOrderModel`, `RefundModel`, `SupportModel` |
| `/api/v1/items/suggested` | `GET` | `lib/features/store/domain/repositories/store_repository.dart` | `AddressModel`, `CartSuggestItemModel`, `ItemModel`, `ModuleModel`, `RecommendedItemModel`, `Store`, `StoreBannerModel`, `StoreModel` |
| `/api/v1/flutter-landing-page` | `GET` | `lib/features/splash/domain/repositories/splash_repository.dart` | `AddressModel`, `CountryResModel`, `LandingModel`, `ModuleModel`, `ResponseModel` |
| `/api/v1/most-tips` | `GET` | `lib/features/checkout/domain/repositories/checkout_repository.dart` | `OfflineMethodModel`, `PlaceOrderBodyModel` |
| `/api/v1/customer/wallet/add-fund` | `POST` | `lib/features/wallet/domain/repositories/wallet_repository.dart` | `FundBonusModel`, `TransactionModel` |
| `/api/v1/customer/wallet/bonuses` | `GET` | `lib/features/wallet/domain/repositories/wallet_repository.dart` | `FundBonusModel`, `TransactionModel` |
| `/api/v1/auth/guest/request` | `POST` | `lib/features/auth/domain/reposotories/auth_repository.dart` | `AddressModel`, `ResponseModel`, `SignUpBodyModel`, `SocialLogInBody` |
| `/api/v1/offline_payment_method_list` | `GET` | `lib/features/checkout/domain/repositories/checkout_repository.dart`, `lib/features/payment/domain/repositories/payement_repository.dart` | `OfflineMethodModel`, `PlaceOrderBodyModel` |
| `/api/v1/customer/order/offline-payment` | `POST` | `lib/features/payment/domain/repositories/payement_repository.dart` | `OfflineMethodModel` |
| `/api/v1/customer/order/offline-payment-update` | `POST` | `lib/features/payment/domain/repositories/payement_repository.dart` | `OfflineMethodModel` |
| `/api/v1/banners/` | `GET` | `lib/features/store/domain/repositories/store_repository.dart` | `AddressModel`, `CartSuggestItemModel`, `ItemModel`, `ModuleModel`, `RecommendedItemModel`, `Store`, `StoreBannerModel`, `StoreModel` |
| `/api/v1/items/recommended?filter=` | `GET` | `lib/features/item/domain/repositories/item_repository.dart` | `BasicMedicineModel`, `CommonConditionModel`, `Item`, `ItemModel` |
| `/api/v1/customer/visit-again` | `GET` | `lib/features/store/domain/repositories/store_repository.dart` | `AddressModel`, `CartSuggestItemModel`, `ItemModel`, `ModuleModel`, `RecommendedItemModel`, `Store`, `StoreBannerModel`, `StoreModel` |
| `/api/v1/items/discounted` | `GET` | `lib/features/item/domain/repositories/item_repository.dart` | `BasicMedicineModel`, `CommonConditionModel`, `Item`, `ItemModel` |
| `/api/v1/other-banners` | `GET` | `lib/features/banner/domain/repositories/banner_repository.dart` | `BannerModel`, `ParcelOtherBannerModel`, `PromotionalBanner` |
| `/api/v1/other-banners/why-choose` | `GET` | `lib/features/parcel/domain/repositories/parcel_repository.dart` | `Data`, `ParcelCategoryModel`, `ParcelInstructionModel`, `VideoContentModel`, `WhyChooseModel` |
| `/api/v1/other-banners/video-content` | `GET` | `lib/features/parcel/domain/repositories/parcel_repository.dart` | `Data`, `ParcelCategoryModel`, `ParcelInstructionModel`, `VideoContentModel`, `WhyChooseModel` |
| `/api/v1/other-banners` | `GET` | `lib/features/banner/domain/repositories/banner_repository.dart` | `BannerModel`, `ParcelOtherBannerModel`, `PromotionalBanner` |
| `/api/v1/items/basic` | `GET` | `lib/features/item/domain/repositories/item_repository.dart` | `BasicMedicineModel`, `CommonConditionModel`, `Item`, `ItemModel` |
| `/api/v1/common-condition` | `GET` | `lib/features/item/domain/repositories/item_repository.dart` | `BasicMedicineModel`, `CommonConditionModel`, `Item`, `ItemModel` |
| `/api/v1/common-condition/items/` | `GET` | `lib/features/item/domain/repositories/item_repository.dart` | `BasicMedicineModel`, `CommonConditionModel`, `Item`, `ItemModel` |
| `/api/v1/flash-sales` | `GET` | `lib/features/flash_sale/domain/repositories/flash_sale_repository.dart` | `FlashSaleModel`, `ProductFlashSale` |
| `/api/v1/flash-sales/items` | `GET` | `lib/features/flash_sale/domain/repositories/flash_sale_repository.dart` | `FlashSaleModel`, `ProductFlashSale` |
| `/api/v1/categories/featured/items` | `GET` | `lib/features/item/domain/repositories/item_repository.dart` | `BasicMedicineModel`, `CommonConditionModel`, `Item`, `ItemModel` |
| `/api/v1/stores/recommended` | `GET` | `lib/features/store/domain/repositories/store_repository.dart` | `AddressModel`, `CartSuggestItemModel`, `ItemModel`, `ModuleModel`, `RecommendedItemModel`, `Store`, `StoreBannerModel`, `StoreModel` |
| `/api/v1/customer/order/parcel-instructions` | `GET` | `lib/features/parcel/domain/repositories/parcel_repository.dart` | `Data`, `ParcelCategoryModel`, `ParcelInstructionModel`, `VideoContentModel`, `WhyChooseModel` |
| `/api/v1/cashback/list` | `GET` | `lib/features/home/domain/repositories/home_repository.dart` | `CashBackModel` |
| `/api/v1/cashback/getCashback` | `GET` | `lib/features/home/domain/repositories/home_repository.dart` | `CashBackModel` |
| `/api/v1/brand` | `GET` | `lib/features/brands/domain/repositories/brands_repository.dart` | `BrandModel`, `ItemModel` |
| `/api/v1/brand/items` | `GET` | `lib/features/brands/domain/repositories/brands_repository.dart` | `BrandModel`, `ItemModel` |
| `/api/v1/advertisement/list` | `GET` | `lib/features/home/domain/repositories/advertisement_repository.dart` | `AdvertisementModel` |
| `/api/v1/items/item-or-store-search` | `GET` | `lib/features/search/domain/repositories/search_repository.dart` | `Item`, `PopularCategoryModel`, `SearchSuggestionModel` |
| `/api/v1/categories/popular` | `GET` | `lib/features/search/domain/repositories/search_repository.dart` | `Item`, `PopularCategoryModel`, `SearchSuggestionModel` |
| `/api/v1/auth/update-info` | `POST` | `lib/features/auth/domain/reposotories/auth_repository.dart` | `AddressModel`, `ResponseModel`, `SignUpBodyModel`, `SocialLogInBody` |
| `/api/v1/remove-customer-by-phone` | `POST` | `lib/features/auth/domain/reposotories/auth_repository.dart` | `AddressModel`, `ResponseModel`, `SignUpBodyModel`, `SocialLogInBody` |
| `/api/v1/vendor/business_plan` | `POST` | `lib/features/business/domain/repositories/business_repo.dart` | `BusinessPlanBody`, `PackageModel` |
| `/api/v1/vendor/subscription/payment/api` | `POST` | `lib/features/business/domain/repositories/business_repo.dart` | `BusinessPlanBody`, `PackageModel` |
| `/api/v1/vendor/package-view` | `GET` | `lib/features/auth/domain/reposotories/store_registration_repository.dart`, `lib/features/business/domain/repositories/business_repo.dart` | `BusinessPlanBody`, `PackageModel`, `StoreBodyModel` |
| `/api/v1/customer/message/list` | `GET` | `lib/features/chat/domain/repositories/chat_repository.dart` | `ConversationsModel` |
| `/api/v1/customer/message/search-list` | `GET` | `lib/features/chat/domain/repositories/chat_repository.dart` | `ConversationsModel` |
| `/api/v1/customer/message/details` | `GET` | `lib/features/chat/domain/repositories/chat_repository.dart` | `ConversationsModel` |
| `/api/v1/customer/message/send` | `POST (Multipart)` | `lib/features/chat/domain/repositories/chat_repository.dart` | `ConversationsModel` |
| `/api/v1/customer/cart/list` | `GET` | `lib/features/cart/domain/repositories/cart_repository.dart` | `CartModel`, `OnlineCart`, `OnlineCartModel` |
| `/api/v1/customer/cart/add` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/customer/cart/update` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/customer/cart/remove` | `DELETE` | `lib/features/cart/domain/repositories/cart_repository.dart` | `CartModel`, `OnlineCart`, `OnlineCartModel` |
| `/api/v1/customer/cart/remove-item` | `DELETE` | `lib/features/cart/domain/repositories/cart_repository.dart` | `CartModel`, `OnlineCart`, `OnlineCartModel` |
| `/api/v1/rental/vehicle/top-rated` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/rental/banners` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/rental/coupon/list` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/rental/vehicle/get-vehicle-details` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/rental/vehicle/category-list` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/rental/vehicle/search/` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/rental/vehicle/search/suggestion` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/rental/user/cart/add-to-cart` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/rental/user/cart/update-cart` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/rental/user/cart/remove-vehicle` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/rental/user/cart/get-cart` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/rental/user/trip/trip-booking` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/rental/user/cart/update-user-data` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/rental/user/cart/remove-cart` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/rental/user/cart/remove-multiple-cart` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/rental/user/trip/get-trip-list` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/rental/user/trip/get-trip-details` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/rental/user/trip/cancel-trip` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/rental/provider/get-provider-details` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/rental/vehicle/get-provider-vehicles` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/rental/vehicle/category-list` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/rental/user/trip/payment` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/rental/user/wish-list/add` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/rental/user/wish-list/remove` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/rental/user/wish-list` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/rental/vehicle/brand-list` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/rental/provider/get-provider-reviews` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/rental/user/review/add` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/rental/vehicle/popular-suggestion/` | `UNKNOWN / UNUSED IN REPOS` | - | - |
| `/api/v1/rental/banners` | `UNKNOWN / UNUSED IN REPOS` | - | - |
# API-Wise JSON Field Analysis

Complete inventory of all **175** API endpoints defined in `lib/util/app_constants.dart`.

| # | URI Constant | Endpoint | Method | Linked Models | Total Fields | Required | Safe to Remove |
|---|---|---|---|---|---|---|---|
| 1 | `categoryUri` | `/api/v1/categories` | `GET` | `CategoryModel`, `ItemModel`, `StoreModel` | 152 | 143 | 9 |
| 2 | `storeCategoryUri` | `/api/v1/categories/for-stores` | `GET` | `CategoryModel`, `ItemModel`, `StoreModel` | 152 | 143 | 9 |
| 3 | `bannerUri` | `/api/v1/banners` | `GET` | `BannerModel`, `ParcelOtherBannerModel`, `PromotionalBanner` | 19 | 16 | 3 |
| 4 | `storeItemUri` | `/api/v1/items/latest` | `GET` | `AddressModel`, `CartSuggestItemModel`, `ItemModel`, `ModuleModel`, `RecommendedItemModel`, `Store`, `StoreBannerModel`, `StoreModel` | 211 | 201 | 10 |
| 5 | `popularItemUri` | `/api/v1/items/popular` | `GET` | `BasicMedicineModel`, `CommonConditionModel`, `Item`, `ItemModel` | 126 | 124 | 2 |
| 6 | `reviewedItemUri` | `/api/v1/items/most-reviewed` | `GET` | `BasicMedicineModel`, `CommonConditionModel`, `Item`, `ItemModel` | 126 | 124 | 2 |
| 7 | `searchItemUri` | `/api/v1/items/details/` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 8 | `subCategoryUri` | `/api/v1/categories/childes/` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 9 | `categoryItemUri` | `/api/v1/categories/items/` | `GET` | `CategoryModel`, `ItemModel`, `StoreModel` | 152 | 143 | 9 |
| 10 | `categoryStoreUri` | `/api/v1/categories/stores/` | `GET` | `CategoryModel`, `ItemModel`, `StoreModel` | 152 | 143 | 9 |
| 11 | `configUri` | `/api/v1/config` | `GET` | `AddressModel`, `CountryResModel`, `LandingModel`, `ModuleModel`, `ResponseModel` | 72 | 69 | 3 |
| 12 | `trackUri` | `/api/v1/customer/order/track?order_id=` | `GET` | `CancellationData`, `OrderCancellationBody`, `OrderDetailsModel`, `PaginatedOrderModel`, `RefundModel`, `SupportModel` | 134 | 120 | 14 |
| 13 | `messageUri` | `/api/v1/customer/message/get` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 14 | `forgetPasswordUri` | `/api/v1/auth/forgot-password` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 15 | `verifyTokenUri` | `/api/v1/auth/verify-token` | `POST` | `AuthResponseModel`, `ResponseModel`, `VerificationDataModel` | 16 | 15 | 1 |
| 16 | `resetPasswordUri` | `/api/v1/auth/reset-password` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 17 | `verifyPhoneUri` | `/api/v1/auth/verify-phone` | `POST` | `AuthResponseModel`, `ResponseModel`, `VerificationDataModel` | 16 | 15 | 1 |
| 18 | `checkEmailUri` | `/api/v1/auth/check-email` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 19 | `verifyEmailUri` | `/api/v1/auth/verify-email` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 20 | `registerUri` | `/api/v1/auth/sign-up` | `POST` | `AddressModel`, `ResponseModel`, `SignUpBodyModel`, `SocialLogInBody` | 35 | 34 | 1 |
| 21 | `loginUri` | `/api/v1/auth/login` | `POST` | `AddressModel`, `ResponseModel`, `SignUpBodyModel`, `SocialLogInBody` | 35 | 34 | 1 |
| 22 | `tokenUri` | `/api/v1/customer/cm-firebase-token` | `POST` | `AddressModel`, `ResponseModel`, `SignUpBodyModel`, `SocialLogInBody` | 35 | 34 | 1 |
| 23 | `placeOrderUri` | `/api/v1/customer/order/place` | `POST (Multipart)` | `OfflineMethodModel`, `PlaceOrderBodyModel` | 52 | 46 | 6 |
| 24 | `placePrescriptionOrderUri` | `/api/v1/customer/order/prescription/place` | `POST (Multipart)` | `OfflineMethodModel`, `PlaceOrderBodyModel` | 52 | 46 | 6 |
| 25 | `addressListUri` | `/api/v1/customer/address/list` | `GET` | `AddressModel`, `ResponseModel` | 15 | 15 | 0 |
| 26 | `zoneUri` | `/api/v1/config/get-zone-id` | `GET` | `Location`, `ZoneData`, `ZoneModel`, `ZoneResponseModel` | 75 | 65 | 10 |
| 27 | `checkZoneUri` | `/api/v1/zone/check` | `GET` | `PackageModel`, `StoreBodyModel` | 56 | 28 | 28 |
| 28 | `removeAddressUri` | `/api/v1/customer/address/delete?address_id=` | `POST` | `AddressModel`, `ResponseModel` | 15 | 15 | 0 |
| 29 | `addAddressUri` | `/api/v1/customer/address/add` | `POST` | `AddressModel`, `ResponseModel` | 15 | 15 | 0 |
| 30 | `updateAddressUri` | `/api/v1/customer/address/update/` | `PUT` | `AddressModel`, `ResponseModel` | 15 | 15 | 0 |
| 31 | `setMenuUri` | `/api/v1/items/set-menu` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 32 | `customerInfoUri` | `/api/v1/customer/info` | `GET` | `ResponseModel`, `UpdateProfileResponseModel`, `UpdateUserModel`, `UserInfoModel` | 32 | 29 | 3 |
| 33 | `couponUri` | `/api/v1/coupon/list` | `GET` | `CouponModel` | 18 | 18 | 0 |
| 34 | `couponApplyUri` | `/api/v1/coupon/apply?code=` | `GET` | `CouponModel` | 18 | 18 | 0 |
| 35 | `runningOrderListUri` | `/api/v1/customer/order/running-orders` | `GET` | `CancellationData`, `OrderCancellationBody`, `OrderDetailsModel`, `PaginatedOrderModel`, `RefundModel`, `SupportModel` | 134 | 120 | 14 |
| 36 | `historyOrderListUri` | `/api/v1/customer/order/list` | `GET` | `CancellationData`, `OrderCancellationBody`, `OrderDetailsModel`, `PaginatedOrderModel`, `RefundModel`, `SupportModel` | 134 | 120 | 14 |
| 37 | `orderCancelUri` | `/api/v1/customer/order/cancel` | `POST` | `CancellationData`, `OrderCancellationBody`, `OrderDetailsModel`, `PaginatedOrderModel`, `RefundModel`, `SupportModel` | 134 | 120 | 14 |
| 38 | `codSwitchUri` | `/api/v1/customer/order/payment-method` | `POST` | `CancellationData`, `OrderCancellationBody`, `OrderDetailsModel`, `PaginatedOrderModel`, `RefundModel`, `SupportModel` | 134 | 120 | 14 |
| 39 | `orderDetailsUri` | `/api/v1/customer/order/details?order_id=` | `GET` | `CancellationData`, `OrderCancellationBody`, `OrderDetailsModel`, `PaginatedOrderModel`, `RefundModel`, `SupportModel` | 134 | 120 | 14 |
| 40 | `wishListGetUri` | `/api/v1/customer/wish-list` | `GET` | `ResponseModel` | 0 | 0 | 0 |
| 41 | `addWishListUri` | `/api/v1/customer/wish-list/add?` | `POST` | `ResponseModel` | 0 | 0 | 0 |
| 42 | `removeWishListUri` | `/api/v1/customer/wish-list/remove?` | `DELETE` | `ResponseModel` | 0 | 0 | 0 |
| 43 | `notificationUri` | `/api/v1/customer/notifications` | `GET` | `NotificationModel` | 8 | 8 | 0 |
| 44 | `updateProfileUri` | `/api/v1/customer/update-profile` | `POST, POST (Multipart)` | `ResponseModel`, `UpdateProfileResponseModel`, `UpdateUserModel`, `UserInfoModel` | 32 | 29 | 3 |
| 45 | `searchUri` | `/api/v1/` | `GET` | `AddressModel`, `CartSuggestItemModel`, `CategoryModel`, `Item`, `ItemModel`, `ModuleModel`, `PopularCategoryModel`, `RecommendedItemModel`, `SearchSuggestionModel`, `Store`, `StoreBannerModel`, `StoreModel` | 283 | 273 | 10 |
| 46 | `reviewUri` | `/api/v1/items/reviews/submit` | `POST` | `ResponseModel`, `ReviewBodyModel`, `ReviewModel` | 16 | 13 | 3 |
| 47 | `itemDetailsUri` | `/api/v1/items/details/` | `GET` | `BasicMedicineModel`, `CommonConditionModel`, `Item`, `ItemModel` | 126 | 124 | 2 |
| 48 | `lastLocationUri` | `/api/v1/delivery-man/last-location?order_id=` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 49 | `deliveryManReviewUri` | `/api/v1/delivery-man/reviews/submit` | `POST` | `ResponseModel`, `ReviewBodyModel`, `ReviewModel` | 16 | 13 | 3 |
| 50 | `storeUri` | `/api/v1/stores/get-stores` | `GET` | `AddressModel`, `CartSuggestItemModel`, `ItemModel`, `ModuleModel`, `RecommendedItemModel`, `Store`, `StoreBannerModel`, `StoreModel` | 211 | 201 | 10 |
| 51 | `popularStoreUri` | `/api/v1/stores/popular` | `GET` | `AddressModel`, `CartSuggestItemModel`, `ItemModel`, `ModuleModel`, `RecommendedItemModel`, `Store`, `StoreBannerModel`, `StoreModel` | 211 | 201 | 10 |
| 52 | `latestStoreUri` | `/api/v1/stores/latest` | `GET` | `AddressModel`, `CartSuggestItemModel`, `ItemModel`, `ModuleModel`, `RecommendedItemModel`, `Store`, `StoreBannerModel`, `StoreModel` | 211 | 201 | 10 |
| 53 | `topOfferStoreUri` | `/api/v1/stores/top-offer-near-me` | `GET` | `AddressModel`, `CartSuggestItemModel`, `ItemModel`, `ModuleModel`, `RecommendedItemModel`, `Store`, `StoreBannerModel`, `StoreModel` | 211 | 201 | 10 |
| 54 | `storeDetailsUri` | `/api/v1/stores/details/` | `GET` | `AddressModel`, `CartSuggestItemModel`, `ItemModel`, `ModuleModel`, `RecommendedItemModel`, `Store`, `StoreBannerModel`, `StoreModel` | 211 | 201 | 10 |
| 55 | `basicCampaignUri` | `/api/v1/campaigns/basic` | `GET` | `BasicCampaignModel`, `Item` | 52 | 52 | 0 |
| 56 | `itemCampaignUri` | `/api/v1/campaigns/item` | `GET` | `BasicCampaignModel`, `Item` | 52 | 52 | 0 |
| 57 | `basicCampaignDetailsUri` | `/api/v1/campaigns/basic-campaign-details?basic_campaign_id=` | `GET` | `BasicCampaignModel`, `Item` | 52 | 52 | 0 |
| 58 | `interestUri` | `/api/v1/customer/update-interest` | `POST` | `CategoryModel`, `ItemModel`, `StoreModel` | 152 | 143 | 9 |
| 59 | `suggestedItemUri` | `/api/v1/customer/suggested-items` | `GET` | `Item`, `PopularCategoryModel`, `SearchSuggestionModel` | 65 | 65 | 0 |
| 60 | `storeReviewUri` | `/api/v1/stores/reviews` | `GET` | `ResponseModel`, `ReviewBodyModel`, `ReviewModel` | 16 | 13 | 3 |
| 61 | `distanceMatrixUri` | `/api/v1/config/distance-api` | `GET` | `OfflineMethodModel`, `PlaceOrderBodyModel` | 52 | 46 | 6 |
| 62 | `searchLocationUri` | `/api/v1/config/place-api-autocomplete` | `GET` | `Location`, `ZoneData`, `ZoneModel`, `ZoneResponseModel` | 75 | 65 | 10 |
| 63 | `placeDetailsUri` | `/api/v1/config/place-api-details` | `GET` | `Data`, `Location`, `ParcelCategoryModel`, `ParcelInstructionModel`, `VideoContentModel`, `WhyChooseModel`, `ZoneData`, `ZoneModel`, `ZoneResponseModel` | 139 | 126 | 13 |
| 64 | `geocodeUri` | `/api/v1/config/geocode-api` | `GET` | `Location`, `ZoneData`, `ZoneModel`, `ZoneResponseModel` | 75 | 65 | 10 |
| 65 | `socialLoginUri` | `/api/v1/auth/social-login` | `POST` | `AddressModel`, `ResponseModel`, `SignUpBodyModel`, `SocialLogInBody` | 35 | 34 | 1 |
| 66 | `socialRegisterUri` | `/api/v1/auth/social-register` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 67 | `updateZoneUri` | `/api/v1/customer/update-zone` | `GET` | `AddressModel`, `ResponseModel`, `SignUpBodyModel`, `SocialLogInBody` | 35 | 34 | 1 |
| 68 | `moduleUri` | `/api/v1/module` | `GET` | `AddressModel`, `CountryResModel`, `DeliveryManBody`, `DeliveryManVehicleModel`, `LandingModel`, `ModuleModel`, `ResponseModel`, `ZoneDataModel` | 98 | 88 | 10 |
| 69 | `parcelCategoryUri` | `/api/v1/parcel-category` | `GET` | `Data`, `ParcelCategoryModel`, `ParcelInstructionModel`, `VideoContentModel`, `WhyChooseModel` | 64 | 61 | 3 |
| 70 | `aboutUsUri` | `/api/v1/about-us` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 71 | `privacyPolicyUri` | `/api/v1/privacy-policy` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 72 | `termsAndConditionUri` | `/api/v1/terms-and-conditions` | `GET` | - | 0 | 0 | 0 |
| 73 | `cancellationUri` | `/api/v1/cancelation` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 74 | `refundUri` | `/api/v1/refund-policy` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 75 | `shippingPolicyUri` | `/api/v1/shipping-policy` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 76 | `subscriptionUri` | `/api/v1/newsletter/subscribe` | `POST` | `AddressModel`, `CountryResModel`, `LandingModel`, `ModuleModel`, `ResponseModel` | 72 | 69 | 3 |
| 77 | `customerRemoveUri` | `/api/v1/customer/remove-account` | `DELETE, POST` | `ResponseModel`, `UpdateProfileResponseModel`, `UpdateUserModel`, `UserInfoModel` | 32 | 29 | 3 |
| 78 | `walletTransactionUri` | `/api/v1/customer/wallet/transactions` | `GET` | `FundBonusModel`, `TransactionModel` | 28 | 25 | 3 |
| 79 | `loyaltyTransactionUri` | `/api/v1/customer/loyalty-point/transactions` | `GET` | `TransactionModel` | 11 | 9 | 2 |
| 80 | `loyaltyPointTransferUri` | `/api/v1/customer/loyalty-point/point-transfer` | `POST` | `TransactionModel` | 11 | 9 | 2 |
| 81 | `zoneListUri` | `/api/v1/zone/list` | `GET` | `DeliveryManBody`, `DeliveryManVehicleModel`, `ModuleModel`, `ZoneDataModel` | 40 | 33 | 7 |
| 82 | `storeRegisterUri` | `/api/v1/auth/vendor/register` | `POST (Multipart)` | `PackageModel`, `StoreBodyModel` | 56 | 28 | 28 |
| 83 | `dmRegisterUri` | `/api/v1/auth/delivery-man/store` | `POST (Multipart)` | `DeliveryManBody`, `DeliveryManVehicleModel`, `ModuleModel`, `ZoneDataModel` | 40 | 33 | 7 |
| 84 | `refundReasonUri` | `/api/v1/customer/order/refund-reasons` | `GET` | `CancellationData`, `OrderCancellationBody`, `OrderDetailsModel`, `PaginatedOrderModel`, `RefundModel`, `SupportModel` | 134 | 120 | 14 |
| 85 | `supportReasonUri` | `/api/v1/customer/automated-message` | `GET` | `CancellationData`, `OrderCancellationBody`, `OrderDetailsModel`, `PaginatedOrderModel`, `RefundModel`, `SupportModel` | 134 | 120 | 14 |
| 86 | `refundRequestUri` | `/api/v1/customer/order/refund-request` | `POST (Multipart)` | `CancellationData`, `OrderCancellationBody`, `OrderDetailsModel`, `PaginatedOrderModel`, `RefundModel`, `SupportModel` | 134 | 120 | 14 |
| 87 | `directionUri` | `/api/v1/config/direction-api` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 88 | `vehicleListUri` | `/api/v1/vehicles/list` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 89 | `taxiCouponUri` | `/api/v1/coupon/list/taxi` | `GET` | `CouponModel` | 18 | 18 | 0 |
| 90 | `taxiBannerUri` | `/api/v1/banners/taxi` | `GET` | `BannerModel`, `ParcelOtherBannerModel`, `PromotionalBanner` | 19 | 16 | 3 |
| 91 | `topRatedVehiclesListUri` | `/api/v1/vehicles/top-rated/list` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 92 | `bandListUri` | `/api/v1/vehicles/brand/list` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 93 | `taxiCouponApplyUri` | `/api/v1/rental/coupon/apply` | `GET` | `CouponModel` | 18 | 18 | 0 |
| 94 | `tripPlaceUri` | `/api/v1/trip/place` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 95 | `runningTripUri` | `/api/v1/trip/list` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 96 | `vehicleChargeUri` | `/api/v1/vehicle/extra_charge` | `GET` | `OfflineMethodModel`, `PlaceOrderBodyModel` | 52 | 46 | 6 |
| 97 | `vehiclesUri` | `/api/v1/get-vehicles` | `GET` | `DeliveryManBody`, `DeliveryManVehicleModel`, `ModuleModel`, `ZoneDataModel` | 40 | 33 | 7 |
| 98 | `storeRecommendedItemUri` | `/api/v1/items/recommended` | `GET` | `AddressModel`, `CartSuggestItemModel`, `ItemModel`, `ModuleModel`, `RecommendedItemModel`, `Store`, `StoreBannerModel`, `StoreModel` | 211 | 201 | 10 |
| 99 | `orderCancellationUri` | `/api/v1/customer/order/cancellation-reasons` | `GET` | `CancellationData`, `OrderCancellationBody`, `OrderDetailsModel`, `PaginatedOrderModel`, `RefundModel`, `SupportModel` | 134 | 120 | 14 |
| 100 | `cartStoreSuggestedItemsUri` | `/api/v1/items/suggested` | `GET` | `AddressModel`, `CartSuggestItemModel`, `ItemModel`, `ModuleModel`, `RecommendedItemModel`, `Store`, `StoreBannerModel`, `StoreModel` | 211 | 201 | 10 |
| 101 | `landingPageUri` | `/api/v1/flutter-landing-page` | `GET` | `AddressModel`, `CountryResModel`, `LandingModel`, `ModuleModel`, `ResponseModel` | 72 | 69 | 3 |
| 102 | `mostTipsUri` | `/api/v1/most-tips` | `GET` | `OfflineMethodModel`, `PlaceOrderBodyModel` | 52 | 46 | 6 |
| 103 | `addFundUri` | `/api/v1/customer/wallet/add-fund` | `POST` | `FundBonusModel`, `TransactionModel` | 28 | 25 | 3 |
| 104 | `walletBonusUri` | `/api/v1/customer/wallet/bonuses` | `GET` | `FundBonusModel`, `TransactionModel` | 28 | 25 | 3 |
| 105 | `guestLoginUri` | `/api/v1/auth/guest/request` | `POST` | `AddressModel`, `ResponseModel`, `SignUpBodyModel`, `SocialLogInBody` | 35 | 34 | 1 |
| 106 | `offlineMethodListUri` | `/api/v1/offline_payment_method_list` | `GET` | `OfflineMethodModel`, `PlaceOrderBodyModel` | 52 | 46 | 6 |
| 107 | `offlinePaymentSaveInfoUri` | `/api/v1/customer/order/offline-payment` | `POST` | `OfflineMethodModel` | 10 | 10 | 0 |
| 108 | `offlinePaymentUpdateInfoUri` | `/api/v1/customer/order/offline-payment-update` | `POST` | `OfflineMethodModel` | 10 | 10 | 0 |
| 109 | `storeBannersUri` | `/api/v1/banners/` | `GET` | `AddressModel`, `CartSuggestItemModel`, `ItemModel`, `ModuleModel`, `RecommendedItemModel`, `Store`, `StoreBannerModel`, `StoreModel` | 211 | 201 | 10 |
| 110 | `recommendedItemsUri` | `/api/v1/items/recommended?filter=` | `GET` | `BasicMedicineModel`, `CommonConditionModel`, `Item`, `ItemModel` | 126 | 124 | 2 |
| 111 | `visitAgainStoreUri` | `/api/v1/customer/visit-again` | `GET` | `AddressModel`, `CartSuggestItemModel`, `ItemModel`, `ModuleModel`, `RecommendedItemModel`, `Store`, `StoreBannerModel`, `StoreModel` | 211 | 201 | 10 |
| 112 | `discountedItemsUri` | `/api/v1/items/discounted` | `GET` | `BasicMedicineModel`, `CommonConditionModel`, `Item`, `ItemModel` | 126 | 124 | 2 |
| 113 | `parcelOtherBannerUri` | `/api/v1/other-banners` | `GET` | `BannerModel`, `ParcelOtherBannerModel`, `PromotionalBanner` | 19 | 16 | 3 |
| 114 | `whyChooseUri` | `/api/v1/other-banners/why-choose` | `GET` | `Data`, `ParcelCategoryModel`, `ParcelInstructionModel`, `VideoContentModel`, `WhyChooseModel` | 64 | 61 | 3 |
| 115 | `videoContentUri` | `/api/v1/other-banners/video-content` | `GET` | `Data`, `ParcelCategoryModel`, `ParcelInstructionModel`, `VideoContentModel`, `WhyChooseModel` | 64 | 61 | 3 |
| 116 | `promotionalBannerUri` | `/api/v1/other-banners` | `GET` | `BannerModel`, `ParcelOtherBannerModel`, `PromotionalBanner` | 19 | 16 | 3 |
| 117 | `basicMedicineUri` | `/api/v1/items/basic` | `GET` | `BasicMedicineModel`, `CommonConditionModel`, `Item`, `ItemModel` | 126 | 124 | 2 |
| 118 | `commonConditionUri` | `/api/v1/common-condition` | `GET` | `BasicMedicineModel`, `CommonConditionModel`, `Item`, `ItemModel` | 126 | 124 | 2 |
| 119 | `conditionWiseItemUri` | `/api/v1/common-condition/items/` | `GET` | `BasicMedicineModel`, `CommonConditionModel`, `Item`, `ItemModel` | 126 | 124 | 2 |
| 120 | `flashSaleUri` | `/api/v1/flash-sales` | `GET` | `FlashSaleModel`, `ProductFlashSale` | 64 | 61 | 3 |
| 121 | `flashSaleProductsUri` | `/api/v1/flash-sales/items` | `GET` | `FlashSaleModel`, `ProductFlashSale` | 64 | 61 | 3 |
| 122 | `featuredCategoriesItemsUri` | `/api/v1/categories/featured/items` | `GET` | `BasicMedicineModel`, `CommonConditionModel`, `Item`, `ItemModel` | 126 | 124 | 2 |
| 123 | `recommendedStoreUri` | `/api/v1/stores/recommended` | `GET` | `AddressModel`, `CartSuggestItemModel`, `ItemModel`, `ModuleModel`, `RecommendedItemModel`, `Store`, `StoreBannerModel`, `StoreModel` | 211 | 201 | 10 |
| 124 | `parcelInstructionUri` | `/api/v1/customer/order/parcel-instructions` | `GET` | `Data`, `ParcelCategoryModel`, `ParcelInstructionModel`, `VideoContentModel`, `WhyChooseModel` | 64 | 61 | 3 |
| 125 | `cashBackOfferListUri` | `/api/v1/cashback/list` | `GET` | `CashBackModel` | 19 | 17 | 2 |
| 126 | `getCashBackAmountUri` | `/api/v1/cashback/getCashback` | `GET` | `CashBackModel` | 19 | 17 | 2 |
| 127 | `brandListUri` | `/api/v1/brand` | `GET` | `BrandModel`, `ItemModel` | 57 | 57 | 0 |
| 128 | `brandItemUri` | `/api/v1/brand/items` | `GET` | `BrandModel`, `ItemModel` | 57 | 57 | 0 |
| 129 | `advertisementListUri` | `/api/v1/advertisement/list` | `GET` | `AdvertisementModel` | 27 | 19 | 8 |
| 130 | `searchSuggestionsUri` | `/api/v1/items/item-or-store-search` | `GET` | `Item`, `PopularCategoryModel`, `SearchSuggestionModel` | 65 | 65 | 0 |
| 131 | `searchPopularCategoriesUri` | `/api/v1/categories/popular` | `GET` | `Item`, `PopularCategoryModel`, `SearchSuggestionModel` | 65 | 65 | 0 |
| 132 | `personalInformationUri` | `/api/v1/auth/update-info` | `POST` | `AddressModel`, `ResponseModel`, `SignUpBodyModel`, `SocialLogInBody` | 35 | 34 | 1 |
| 133 | `removeCustomerByPhoneUri` | `/api/v1/remove-customer-by-phone` | `POST` | `AddressModel`, `ResponseModel`, `SignUpBodyModel`, `SocialLogInBody` | 35 | 34 | 1 |
| 134 | `businessPlanUri` | `/api/v1/vendor/business_plan` | `POST` | `BusinessPlanBody`, `PackageModel` | 24 | 21 | 3 |
| 135 | `businessPlanPaymentUri` | `/api/v1/vendor/subscription/payment/api` | `POST` | `BusinessPlanBody`, `PackageModel` | 24 | 21 | 3 |
| 136 | `storePackagesUri` | `/api/v1/vendor/package-view` | `GET` | `BusinessPlanBody`, `PackageModel`, `StoreBodyModel` | 64 | 34 | 30 |
| 137 | `conversationListUri` | `/api/v1/customer/message/list` | `GET` | `ConversationsModel` | 21 | 19 | 2 |
| 138 | `searchConversationListUri` | `/api/v1/customer/message/search-list` | `GET` | `ConversationsModel` | 21 | 19 | 2 |
| 139 | `messageListUri` | `/api/v1/customer/message/details` | `GET` | `ConversationsModel` | 21 | 19 | 2 |
| 140 | `sendMessageUri` | `/api/v1/customer/message/send` | `POST (Multipart)` | `ConversationsModel` | 21 | 19 | 2 |
| 141 | `getCartListUri` | `/api/v1/customer/cart/list` | `GET` | `CartModel`, `OnlineCart`, `OnlineCartModel` | 67 | 60 | 7 |
| 142 | `addCartUri` | `/api/v1/customer/cart/add` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 143 | `updateCartUri` | `/api/v1/customer/cart/update` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 144 | `removeAllCartUri` | `/api/v1/customer/cart/remove` | `DELETE` | `CartModel`, `OnlineCart`, `OnlineCartModel` | 67 | 60 | 7 |
| 145 | `removeItemCartUri` | `/api/v1/customer/cart/remove-item` | `DELETE` | `CartModel`, `OnlineCart`, `OnlineCartModel` | 67 | 60 | 7 |
| 146 | `getTopRatedCarsUri` | `/api/v1/rental/vehicle/top-rated` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 147 | `getTaxiBannerUri` | `/api/v1/rental/banners` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 148 | `getTaxiCouponUri` | `/api/v1/rental/coupon/list` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 149 | `getVehicleDetailsUri` | `/api/v1/rental/vehicle/get-vehicle-details` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 150 | `getVehicleCategoriesUri` | `/api/v1/rental/vehicle/category-list` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 151 | `getSelectVehiclesUri` | `/api/v1/rental/vehicle/search/` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 152 | `getSearchVehicleSuggestionUri` | `/api/v1/rental/vehicle/search/suggestion` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 153 | `addToCarCartUri` | `/api/v1/rental/user/cart/add-to-cart` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 154 | `updateCarCartUri` | `/api/v1/rental/user/cart/update-cart` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 155 | `removeCarCartUri` | `/api/v1/rental/user/cart/remove-vehicle` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 156 | `getCarCartListUri` | `/api/v1/rental/user/cart/get-cart` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 157 | `tripBookingUri` | `/api/v1/rental/user/trip/trip-booking` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 158 | `tripUpdateUserDataUri` | `/api/v1/rental/user/cart/update-user-data` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 159 | `removeAllCarCartUri` | `/api/v1/rental/user/cart/remove-cart` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 160 | `removeMultipleCarCartUri` | `/api/v1/rental/user/cart/remove-multiple-cart` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 161 | `tripListUri` | `/api/v1/rental/user/trip/get-trip-list` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 162 | `tripDetailsUri` | `/api/v1/rental/user/trip/get-trip-details` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 163 | `tripCancelUri` | `/api/v1/rental/user/trip/cancel-trip` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 164 | `getProviderDetailsUri` | `/api/v1/rental/provider/get-provider-details` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 165 | `getProviderVehicleListUri` | `/api/v1/rental/vehicle/get-provider-vehicles` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 166 | `getProviderVehicleCategoryListUri` | `/api/v1/rental/vehicle/category-list` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 167 | `tripPaymentUri` | `/api/v1/rental/user/trip/payment` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 168 | `addTaxiWishListUri` | `/api/v1/rental/user/wish-list/add` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 169 | `removeTaxiWishListUri` | `/api/v1/rental/user/wish-list/remove` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 170 | `getTaxiWishListUri` | `/api/v1/rental/user/wish-list` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 171 | `getTaxiBrandListUri` | `/api/v1/rental/vehicle/brand-list` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 172 | `getTaxiProviderReviewUri` | `/api/v1/rental/provider/get-provider-reviews` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 173 | `addTaxiReviewUri` | `/api/v1/rental/user/review/add` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 174 | `getPopularTaxiSuggestionUri` | `/api/v1/rental/vehicle/popular-suggestion/` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
| 175 | `getProviderBannerUri` | `/api/v1/rental/banners` | `UNKNOWN / UNUSED IN REPOS` | - | 0 | 0 | 0 |
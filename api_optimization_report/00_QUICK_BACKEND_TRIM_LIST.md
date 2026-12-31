# 00. Quick Backend Trim List (100% App-Safe)

> [!IMPORTANT]
> **100% Flutter App Safety Confirmation:**
> Every field listed below has **0 references** across all 686 non-model Dart files (screens, controllers, widgets, services, helpers) and cross-model references.
> In Dart `fromJson`, missing JSON keys evaluate to `null` (or default values) without throwing exceptions. Therefore, removing these fields from the backend response will **NOT** break or crash the Flutter app.

## Part 1: API Names Only (99 APIs)

1. **categoryUri** — `/api/v1/categories` (9 unused fields)
2. **storeCategoryUri** — `/api/v1/categories/for-stores` (9 unused fields)
3. **bannerUri** — `/api/v1/banners` (3 unused fields)
4. **storeItemUri** — `/api/v1/items/latest` (10 unused fields)
5. **popularItemUri** — `/api/v1/items/popular` (2 unused fields)
6. **reviewedItemUri** — `/api/v1/items/most-reviewed` (2 unused fields)
7. **categoryItemUri** — `/api/v1/categories/items/` (9 unused fields)
8. **categoryStoreUri** — `/api/v1/categories/stores/` (9 unused fields)
9. **configUri** — `/api/v1/config` (3 unused fields)
10. **trackUri** — `/api/v1/customer/order/track?order_id=` (14 unused fields)
11. **verifyTokenUri** — `/api/v1/auth/verify-token` (1 unused fields)
12. **verifyPhoneUri** — `/api/v1/auth/verify-phone` (1 unused fields)
13. **registerUri** — `/api/v1/auth/sign-up` (1 unused fields)
14. **loginUri** — `/api/v1/auth/login` (1 unused fields)
15. **tokenUri** — `/api/v1/customer/cm-firebase-token` (1 unused fields)
16. **placeOrderUri** — `/api/v1/customer/order/place` (6 unused fields)
17. **placePrescriptionOrderUri** — `/api/v1/customer/order/prescription/place` (6 unused fields)
18. **zoneUri** — `/api/v1/config/get-zone-id` (10 unused fields)
19. **checkZoneUri** — `/api/v1/zone/check` (28 unused fields)
20. **customerInfoUri** — `/api/v1/customer/info` (3 unused fields)
21. **runningOrderListUri** — `/api/v1/customer/order/running-orders` (14 unused fields)
22. **historyOrderListUri** — `/api/v1/customer/order/list` (14 unused fields)
23. **orderCancelUri** — `/api/v1/customer/order/cancel` (14 unused fields)
24. **codSwitchUri** — `/api/v1/customer/order/payment-method` (14 unused fields)
25. **orderDetailsUri** — `/api/v1/customer/order/details?order_id=` (14 unused fields)
26. **updateProfileUri** — `/api/v1/customer/update-profile` (3 unused fields)
27. **searchUri** — `/api/v1/` (10 unused fields)
28. **reviewUri** — `/api/v1/items/reviews/submit` (3 unused fields)
29. **itemDetailsUri** — `/api/v1/items/details/` (2 unused fields)
30. **deliveryManReviewUri** — `/api/v1/delivery-man/reviews/submit` (3 unused fields)
31. **storeUri** — `/api/v1/stores/get-stores` (10 unused fields)
32. **popularStoreUri** — `/api/v1/stores/popular` (10 unused fields)
33. **latestStoreUri** — `/api/v1/stores/latest` (10 unused fields)
34. **topOfferStoreUri** — `/api/v1/stores/top-offer-near-me` (10 unused fields)
35. **storeDetailsUri** — `/api/v1/stores/details/` (10 unused fields)
36. **interestUri** — `/api/v1/customer/update-interest` (9 unused fields)
37. **storeReviewUri** — `/api/v1/stores/reviews` (3 unused fields)
38. **distanceMatrixUri** — `/api/v1/config/distance-api` (6 unused fields)
39. **searchLocationUri** — `/api/v1/config/place-api-autocomplete` (10 unused fields)
40. **placeDetailsUri** — `/api/v1/config/place-api-details` (13 unused fields)
41. **geocodeUri** — `/api/v1/config/geocode-api` (10 unused fields)
42. **socialLoginUri** — `/api/v1/auth/social-login` (1 unused fields)
43. **updateZoneUri** — `/api/v1/customer/update-zone` (1 unused fields)
44. **moduleUri** — `/api/v1/module` (10 unused fields)
45. **parcelCategoryUri** — `/api/v1/parcel-category` (3 unused fields)
46. **subscriptionUri** — `/api/v1/newsletter/subscribe` (3 unused fields)
47. **customerRemoveUri** — `/api/v1/customer/remove-account` (3 unused fields)
48. **walletTransactionUri** — `/api/v1/customer/wallet/transactions` (3 unused fields)
49. **loyaltyTransactionUri** — `/api/v1/customer/loyalty-point/transactions` (2 unused fields)
50. **loyaltyPointTransferUri** — `/api/v1/customer/loyalty-point/point-transfer` (2 unused fields)
51. **zoneListUri** — `/api/v1/zone/list` (7 unused fields)
52. **storeRegisterUri** — `/api/v1/auth/vendor/register` (28 unused fields)
53. **dmRegisterUri** — `/api/v1/auth/delivery-man/store` (7 unused fields)
54. **refundReasonUri** — `/api/v1/customer/order/refund-reasons` (14 unused fields)
55. **supportReasonUri** — `/api/v1/customer/automated-message` (14 unused fields)
56. **refundRequestUri** — `/api/v1/customer/order/refund-request` (14 unused fields)
57. **taxiBannerUri** — `/api/v1/banners/taxi` (3 unused fields)
58. **vehicleChargeUri** — `/api/v1/vehicle/extra_charge` (6 unused fields)
59. **vehiclesUri** — `/api/v1/get-vehicles` (7 unused fields)
60. **storeRecommendedItemUri** — `/api/v1/items/recommended` (10 unused fields)
61. **orderCancellationUri** — `/api/v1/customer/order/cancellation-reasons` (14 unused fields)
62. **cartStoreSuggestedItemsUri** — `/api/v1/items/suggested` (10 unused fields)
63. **landingPageUri** — `/api/v1/flutter-landing-page` (3 unused fields)
64. **mostTipsUri** — `/api/v1/most-tips` (6 unused fields)
65. **addFundUri** — `/api/v1/customer/wallet/add-fund` (3 unused fields)
66. **walletBonusUri** — `/api/v1/customer/wallet/bonuses` (3 unused fields)
67. **guestLoginUri** — `/api/v1/auth/guest/request` (1 unused fields)
68. **offlineMethodListUri** — `/api/v1/offline_payment_method_list` (6 unused fields)
69. **storeBannersUri** — `/api/v1/banners/` (10 unused fields)
70. **recommendedItemsUri** — `/api/v1/items/recommended?filter=` (2 unused fields)
71. **visitAgainStoreUri** — `/api/v1/customer/visit-again` (10 unused fields)
72. **discountedItemsUri** — `/api/v1/items/discounted` (2 unused fields)
73. **parcelOtherBannerUri** — `/api/v1/other-banners` (3 unused fields)
74. **whyChooseUri** — `/api/v1/other-banners/why-choose` (3 unused fields)
75. **videoContentUri** — `/api/v1/other-banners/video-content` (3 unused fields)
76. **promotionalBannerUri** — `/api/v1/other-banners` (3 unused fields)
77. **basicMedicineUri** — `/api/v1/items/basic` (2 unused fields)
78. **commonConditionUri** — `/api/v1/common-condition` (2 unused fields)
79. **conditionWiseItemUri** — `/api/v1/common-condition/items/` (2 unused fields)
80. **flashSaleUri** — `/api/v1/flash-sales` (3 unused fields)
81. **flashSaleProductsUri** — `/api/v1/flash-sales/items` (3 unused fields)
82. **featuredCategoriesItemsUri** — `/api/v1/categories/featured/items` (2 unused fields)
83. **recommendedStoreUri** — `/api/v1/stores/recommended` (10 unused fields)
84. **parcelInstructionUri** — `/api/v1/customer/order/parcel-instructions` (3 unused fields)
85. **cashBackOfferListUri** — `/api/v1/cashback/list` (2 unused fields)
86. **getCashBackAmountUri** — `/api/v1/cashback/getCashback` (2 unused fields)
87. **advertisementListUri** — `/api/v1/advertisement/list` (8 unused fields)
88. **personalInformationUri** — `/api/v1/auth/update-info` (1 unused fields)
89. **removeCustomerByPhoneUri** — `/api/v1/remove-customer-by-phone` (1 unused fields)
90. **businessPlanUri** — `/api/v1/vendor/business_plan` (3 unused fields)
91. **businessPlanPaymentUri** — `/api/v1/vendor/subscription/payment/api` (3 unused fields)
92. **storePackagesUri** — `/api/v1/vendor/package-view` (30 unused fields)
93. **conversationListUri** — `/api/v1/customer/message/list` (2 unused fields)
94. **searchConversationListUri** — `/api/v1/customer/message/search-list` (2 unused fields)
95. **messageListUri** — `/api/v1/customer/message/details` (2 unused fields)
96. **sendMessageUri** — `/api/v1/customer/message/send` (2 unused fields)
97. **getCartListUri** — `/api/v1/customer/cart/list` (7 unused fields)
98. **removeAllCartUri** — `/api/v1/customer/cart/remove` (7 unused fields)
99. **removeItemCartUri** — `/api/v1/customer/cart/remove-item` (7 unused fields)

---

## Part 2: APIs With Unused Fields (Backend Can Remove)

### categoryUri (`/api/v1/categories`)
- `pos_system`
- `attributes`
- `tax_type`
- `unit_id`
- `recommended`
- `maximum_cart_quantity`
- `is_approved`
- `expiry_date`
- `total_package_renewed`

### storeCategoryUri (`/api/v1/categories/for-stores`)
- `pos_system`
- `attributes`
- `tax_type`
- `unit_id`
- `recommended`
- `maximum_cart_quantity`
- `is_approved`
- `expiry_date`
- `total_package_renewed`

### bannerUri (`/api/v1/banners`)
- `promotional_banner_url`
- `promotional_banner_s3_url`
- `basic_section_nearby_full_url`

### storeItemUri (`/api/v1/items/latest`)
- `created_by`
- `pos_system`
- `attributes`
- `tax_type`
- `unit_id`
- `recommended`
- `maximum_cart_quantity`
- `is_approved`
- `expiry_date`
- `total_package_renewed`

### popularItemUri (`/api/v1/items/popular`)
- `products_count`
- `childes_count`

### reviewedItemUri (`/api/v1/items/most-reviewed`)
- `products_count`
- `childes_count`

### categoryItemUri (`/api/v1/categories/items/`)
- `pos_system`
- `attributes`
- `tax_type`
- `unit_id`
- `recommended`
- `maximum_cart_quantity`
- `is_approved`
- `expiry_date`
- `total_package_renewed`

### categoryStoreUri (`/api/v1/categories/stores/`)
- `pos_system`
- `attributes`
- `tax_type`
- `unit_id`
- `recommended`
- `maximum_cart_quantity`
- `is_approved`
- `expiry_date`
- `total_package_renewed`

### configUri (`/api/v1/config`)
- `join_seller_button_url`
- `join_delivery_man_button_url`
- `available_zone_image`

### trackUri (`/api/v1/customer/order/track?order_id=`)
- `discount_on_item`
- `tax_amount`
- `variant`
- `total_add_on_price`
- `coupon_discount_title`
- `coupon_code`
- `canceled`
- `refund_requested`
- `refunded`
- `failed`
- `refund_cancellation_note`
- `refund_customer_note`
- `processing_time`
- `available`

### verifyTokenUri (`/api/v1/auth/verify-token`)
- `verification_type`

### verifyPhoneUri (`/api/v1/auth/verify-phone`)
- `verification_type`

### registerUri (`/api/v1/auth/sign-up`)
- `unique_id`

### loginUri (`/api/v1/auth/login`)
- `unique_id`

### tokenUri (`/api/v1/customer/cm-firebase-token`)
- `unique_id`

### placeOrderUri (`/api/v1/customer/order/place`)
- `sender_zone_id`
- `parcel_category_id`
- `partial_payment`
- `contact_person_email`
- `create_new_user`
- `cart_id`

### placePrescriptionOrderUri (`/api/v1/customer/order/prescription/place`)
- `sender_zone_id`
- `parcel_category_id`
- `partial_payment`
- `contact_person_email`
- `create_new_user`
- `cart_id`

### zoneUri (`/api/v1/config/get-zone-id`)
- `adr_address`
- `icon_background_color`
- `icon_mask_base_uri`
- `utc_offset`
- `website`
- `long_name`
- `short_name`
- `viewport`
- `html_attributions`
- `photo_reference`

### checkZoneUri (`/api/v1/zone/check`)
- `default`
- `translation`
- `min_delivery_time`
- `max_delivery_time`
- `iban`
- `delivery_time_type`
- `pickup_zone_id`
- `national_address`
- `cr_number`
- `organisation_id_number`
- `vat_included`
- `management_contact_no`
- `management_email`
- `management_contact_no_marketing`
- `management_email_marketing`
- `number_of_branches`
- `branch_name`
- `branch_google_map_location`
- `branch_coordinates`
- `branch_contact`
- `bank_name`
- `beneficiary_name`
- `accounting_finance_email`
- `owner_contact_email`
- `manager_name`
- `manager_contact_no`
- `manager_contact_email`
- `account_vat`

### customerInfoUri (`/api/v1/customer/info`)
- `button_type`
- `member_since_days`
- `social_id`

### runningOrderListUri (`/api/v1/customer/order/running-orders`)
- `discount_on_item`
- `tax_amount`
- `variant`
- `total_add_on_price`
- `coupon_discount_title`
- `coupon_code`
- `canceled`
- `refund_requested`
- `refunded`
- `failed`
- `refund_cancellation_note`
- `refund_customer_note`
- `processing_time`
- `available`

### historyOrderListUri (`/api/v1/customer/order/list`)
- `discount_on_item`
- `tax_amount`
- `variant`
- `total_add_on_price`
- `coupon_discount_title`
- `coupon_code`
- `canceled`
- `refund_requested`
- `refunded`
- `failed`
- `refund_cancellation_note`
- `refund_customer_note`
- `processing_time`
- `available`

### orderCancelUri (`/api/v1/customer/order/cancel`)
- `discount_on_item`
- `tax_amount`
- `variant`
- `total_add_on_price`
- `coupon_discount_title`
- `coupon_code`
- `canceled`
- `refund_requested`
- `refunded`
- `failed`
- `refund_cancellation_note`
- `refund_customer_note`
- `processing_time`
- `available`

### codSwitchUri (`/api/v1/customer/order/payment-method`)
- `discount_on_item`
- `tax_amount`
- `variant`
- `total_add_on_price`
- `coupon_discount_title`
- `coupon_code`
- `canceled`
- `refund_requested`
- `refunded`
- `failed`
- `refund_cancellation_note`
- `refund_customer_note`
- `processing_time`
- `available`

### orderDetailsUri (`/api/v1/customer/order/details?order_id=`)
- `discount_on_item`
- `tax_amount`
- `variant`
- `total_add_on_price`
- `coupon_discount_title`
- `coupon_code`
- `canceled`
- `refund_requested`
- `refunded`
- `failed`
- `refund_cancellation_note`
- `refund_customer_note`
- `processing_time`
- `available`

### updateProfileUri (`/api/v1/customer/update-profile`)
- `button_type`
- `member_since_days`
- `social_id`

### searchUri (`/api/v1/`)
- `created_by`
- `pos_system`
- `attributes`
- `tax_type`
- `unit_id`
- `recommended`
- `maximum_cart_quantity`
- `is_approved`
- `expiry_date`
- `total_package_renewed`

### reviewUri (`/api/v1/items/reviews/submit`)
- `item_id`
- `delivery_man_id`
- `attachment`

### itemDetailsUri (`/api/v1/items/details/`)
- `products_count`
- `childes_count`

### deliveryManReviewUri (`/api/v1/delivery-man/reviews/submit`)
- `item_id`
- `delivery_man_id`
- `attachment`

### storeUri (`/api/v1/stores/get-stores`)
- `created_by`
- `pos_system`
- `attributes`
- `tax_type`
- `unit_id`
- `recommended`
- `maximum_cart_quantity`
- `is_approved`
- `expiry_date`
- `total_package_renewed`

### popularStoreUri (`/api/v1/stores/popular`)
- `created_by`
- `pos_system`
- `attributes`
- `tax_type`
- `unit_id`
- `recommended`
- `maximum_cart_quantity`
- `is_approved`
- `expiry_date`
- `total_package_renewed`

### latestStoreUri (`/api/v1/stores/latest`)
- `created_by`
- `pos_system`
- `attributes`
- `tax_type`
- `unit_id`
- `recommended`
- `maximum_cart_quantity`
- `is_approved`
- `expiry_date`
- `total_package_renewed`

### topOfferStoreUri (`/api/v1/stores/top-offer-near-me`)
- `created_by`
- `pos_system`
- `attributes`
- `tax_type`
- `unit_id`
- `recommended`
- `maximum_cart_quantity`
- `is_approved`
- `expiry_date`
- `total_package_renewed`

### storeDetailsUri (`/api/v1/stores/details/`)
- `created_by`
- `pos_system`
- `attributes`
- `tax_type`
- `unit_id`
- `recommended`
- `maximum_cart_quantity`
- `is_approved`
- `expiry_date`
- `total_package_renewed`

### interestUri (`/api/v1/customer/update-interest`)
- `pos_system`
- `attributes`
- `tax_type`
- `unit_id`
- `recommended`
- `maximum_cart_quantity`
- `is_approved`
- `expiry_date`
- `total_package_renewed`

### storeReviewUri (`/api/v1/stores/reviews`)
- `item_id`
- `delivery_man_id`
- `attachment`

### distanceMatrixUri (`/api/v1/config/distance-api`)
- `sender_zone_id`
- `parcel_category_id`
- `partial_payment`
- `contact_person_email`
- `create_new_user`
- `cart_id`

### searchLocationUri (`/api/v1/config/place-api-autocomplete`)
- `adr_address`
- `icon_background_color`
- `icon_mask_base_uri`
- `utc_offset`
- `website`
- `long_name`
- `short_name`
- `viewport`
- `html_attributions`
- `photo_reference`

### placeDetailsUri (`/api/v1/config/place-api-details`)
- `adr_address`
- `icon_background_color`
- `icon_mask_base_uri`
- `utc_offset`
- `website`
- `long_name`
- `short_name`
- `viewport`
- `html_attributions`
- `photo_reference`
- `section_title`
- `why_choose_url`
- `why_choose_s3_url`

### geocodeUri (`/api/v1/config/geocode-api`)
- `adr_address`
- `icon_background_color`
- `icon_mask_base_uri`
- `utc_offset`
- `website`
- `long_name`
- `short_name`
- `viewport`
- `html_attributions`
- `photo_reference`

### socialLoginUri (`/api/v1/auth/social-login`)
- `unique_id`

### updateZoneUri (`/api/v1/customer/update-zone`)
- `unique_id`

### moduleUri (`/api/v1/module`)
- `identity_type`
- `identity_number`
- `earning`
- `join_seller_button_url`
- `join_delivery_man_button_url`
- `available_zone_image`
- `coordinates`
- `restaurant_wise_topic`
- `customer_wise_topic`
- `deliveryman_wise_topic`

### parcelCategoryUri (`/api/v1/parcel-category`)
- `section_title`
- `why_choose_url`
- `why_choose_s3_url`

### subscriptionUri (`/api/v1/newsletter/subscribe`)
- `join_seller_button_url`
- `join_delivery_man_button_url`
- `available_zone_image`

### customerRemoveUri (`/api/v1/customer/remove-account`)
- `button_type`
- `member_since_days`
- `social_id`

### walletTransactionUri (`/api/v1/customer/wallet/transactions`)
- `maximum_bonus_amount`
- `transaction_id`
- `balance`

### loyaltyTransactionUri (`/api/v1/customer/loyalty-point/transactions`)
- `transaction_id`
- `balance`

### loyaltyPointTransferUri (`/api/v1/customer/loyalty-point/point-transfer`)
- `transaction_id`
- `balance`

### zoneListUri (`/api/v1/zone/list`)
- `identity_type`
- `identity_number`
- `earning`
- `coordinates`
- `restaurant_wise_topic`
- `customer_wise_topic`
- `deliveryman_wise_topic`

### storeRegisterUri (`/api/v1/auth/vendor/register`)
- `default`
- `translation`
- `min_delivery_time`
- `max_delivery_time`
- `iban`
- `delivery_time_type`
- `pickup_zone_id`
- `national_address`
- `cr_number`
- `organisation_id_number`
- `vat_included`
- `management_contact_no`
- `management_email`
- `management_contact_no_marketing`
- `management_email_marketing`
- `number_of_branches`
- `branch_name`
- `branch_google_map_location`
- `branch_coordinates`
- `branch_contact`
- `bank_name`
- `beneficiary_name`
- `accounting_finance_email`
- `owner_contact_email`
- `manager_name`
- `manager_contact_no`
- `manager_contact_email`
- `account_vat`

### dmRegisterUri (`/api/v1/auth/delivery-man/store`)
- `identity_type`
- `identity_number`
- `earning`
- `coordinates`
- `restaurant_wise_topic`
- `customer_wise_topic`
- `deliveryman_wise_topic`

### refundReasonUri (`/api/v1/customer/order/refund-reasons`)
- `discount_on_item`
- `tax_amount`
- `variant`
- `total_add_on_price`
- `coupon_discount_title`
- `coupon_code`
- `canceled`
- `refund_requested`
- `refunded`
- `failed`
- `refund_cancellation_note`
- `refund_customer_note`
- `processing_time`
- `available`

### supportReasonUri (`/api/v1/customer/automated-message`)
- `discount_on_item`
- `tax_amount`
- `variant`
- `total_add_on_price`
- `coupon_discount_title`
- `coupon_code`
- `canceled`
- `refund_requested`
- `refunded`
- `failed`
- `refund_cancellation_note`
- `refund_customer_note`
- `processing_time`
- `available`

### refundRequestUri (`/api/v1/customer/order/refund-request`)
- `discount_on_item`
- `tax_amount`
- `variant`
- `total_add_on_price`
- `coupon_discount_title`
- `coupon_code`
- `canceled`
- `refund_requested`
- `refunded`
- `failed`
- `refund_cancellation_note`
- `refund_customer_note`
- `processing_time`
- `available`

### taxiBannerUri (`/api/v1/banners/taxi`)
- `promotional_banner_url`
- `promotional_banner_s3_url`
- `basic_section_nearby_full_url`

### vehicleChargeUri (`/api/v1/vehicle/extra_charge`)
- `sender_zone_id`
- `parcel_category_id`
- `partial_payment`
- `contact_person_email`
- `create_new_user`
- `cart_id`

### vehiclesUri (`/api/v1/get-vehicles`)
- `identity_type`
- `identity_number`
- `earning`
- `coordinates`
- `restaurant_wise_topic`
- `customer_wise_topic`
- `deliveryman_wise_topic`

### storeRecommendedItemUri (`/api/v1/items/recommended`)
- `created_by`
- `pos_system`
- `attributes`
- `tax_type`
- `unit_id`
- `recommended`
- `maximum_cart_quantity`
- `is_approved`
- `expiry_date`
- `total_package_renewed`

### orderCancellationUri (`/api/v1/customer/order/cancellation-reasons`)
- `discount_on_item`
- `tax_amount`
- `variant`
- `total_add_on_price`
- `coupon_discount_title`
- `coupon_code`
- `canceled`
- `refund_requested`
- `refunded`
- `failed`
- `refund_cancellation_note`
- `refund_customer_note`
- `processing_time`
- `available`

### cartStoreSuggestedItemsUri (`/api/v1/items/suggested`)
- `created_by`
- `pos_system`
- `attributes`
- `tax_type`
- `unit_id`
- `recommended`
- `maximum_cart_quantity`
- `is_approved`
- `expiry_date`
- `total_package_renewed`

### landingPageUri (`/api/v1/flutter-landing-page`)
- `join_seller_button_url`
- `join_delivery_man_button_url`
- `available_zone_image`

### mostTipsUri (`/api/v1/most-tips`)
- `sender_zone_id`
- `parcel_category_id`
- `partial_payment`
- `contact_person_email`
- `create_new_user`
- `cart_id`

### addFundUri (`/api/v1/customer/wallet/add-fund`)
- `maximum_bonus_amount`
- `transaction_id`
- `balance`

### walletBonusUri (`/api/v1/customer/wallet/bonuses`)
- `maximum_bonus_amount`
- `transaction_id`
- `balance`

### guestLoginUri (`/api/v1/auth/guest/request`)
- `unique_id`

### offlineMethodListUri (`/api/v1/offline_payment_method_list`)
- `sender_zone_id`
- `parcel_category_id`
- `partial_payment`
- `contact_person_email`
- `create_new_user`
- `cart_id`

### storeBannersUri (`/api/v1/banners/`)
- `created_by`
- `pos_system`
- `attributes`
- `tax_type`
- `unit_id`
- `recommended`
- `maximum_cart_quantity`
- `is_approved`
- `expiry_date`
- `total_package_renewed`

### recommendedItemsUri (`/api/v1/items/recommended?filter=`)
- `products_count`
- `childes_count`

### visitAgainStoreUri (`/api/v1/customer/visit-again`)
- `created_by`
- `pos_system`
- `attributes`
- `tax_type`
- `unit_id`
- `recommended`
- `maximum_cart_quantity`
- `is_approved`
- `expiry_date`
- `total_package_renewed`

### discountedItemsUri (`/api/v1/items/discounted`)
- `products_count`
- `childes_count`

### parcelOtherBannerUri (`/api/v1/other-banners`)
- `promotional_banner_url`
- `promotional_banner_s3_url`
- `basic_section_nearby_full_url`

### whyChooseUri (`/api/v1/other-banners/why-choose`)
- `section_title`
- `why_choose_url`
- `why_choose_s3_url`

### videoContentUri (`/api/v1/other-banners/video-content`)
- `section_title`
- `why_choose_url`
- `why_choose_s3_url`

### promotionalBannerUri (`/api/v1/other-banners`)
- `promotional_banner_url`
- `promotional_banner_s3_url`
- `basic_section_nearby_full_url`

### basicMedicineUri (`/api/v1/items/basic`)
- `products_count`
- `childes_count`

### commonConditionUri (`/api/v1/common-condition`)
- `products_count`
- `childes_count`

### conditionWiseItemUri (`/api/v1/common-condition/items/`)
- `products_count`
- `childes_count`

### flashSaleUri (`/api/v1/flash-sales`)
- `is_publish`
- `admin_discount_percentage`
- `vendor_discount_percentage`

### flashSaleProductsUri (`/api/v1/flash-sales/items`)
- `is_publish`
- `admin_discount_percentage`
- `vendor_discount_percentage`

### featuredCategoriesItemsUri (`/api/v1/categories/featured/items`)
- `products_count`
- `childes_count`

### recommendedStoreUri (`/api/v1/stores/recommended`)
- `created_by`
- `pos_system`
- `attributes`
- `tax_type`
- `unit_id`
- `recommended`
- `maximum_cart_quantity`
- `is_approved`
- `expiry_date`
- `total_package_renewed`

### parcelInstructionUri (`/api/v1/customer/order/parcel-instructions`)
- `section_title`
- `why_choose_url`
- `why_choose_s3_url`

### cashBackOfferListUri (`/api/v1/cashback/list`)
- `same_user_limit`
- `total_used`

### getCashBackAmountUri (`/api/v1/cashback/getCashback`)
- `same_user_limit`
- `total_used`

### advertisementListUri (`/api/v1/advertisement/list`)
- `pause_note`
- `cover_image`
- `profile_image`
- `video_attachment`
- `created_by_id`
- `created_by_type`
- `is_updated`
- `cancellation_note`

### personalInformationUri (`/api/v1/auth/update-info`)
- `unique_id`

### removeCustomerByPhoneUri (`/api/v1/remove-customer-by-phone`)
- `unique_id`

### businessPlanUri (`/api/v1/vendor/business_plan`)
- `payment_gateway`
- `payment_platform`
- `default`

### businessPlanPaymentUri (`/api/v1/vendor/subscription/payment/api`)
- `payment_gateway`
- `payment_platform`
- `default`

### storePackagesUri (`/api/v1/vendor/package-view`)
- `payment_gateway`
- `payment_platform`
- `default`
- `translation`
- `min_delivery_time`
- `max_delivery_time`
- `iban`
- `delivery_time_type`
- `pickup_zone_id`
- `national_address`
- `cr_number`
- `organisation_id_number`
- `vat_included`
- `management_contact_no`
- `management_email`
- `management_contact_no_marketing`
- `management_email_marketing`
- `number_of_branches`
- `branch_name`
- `branch_google_map_location`
- `branch_coordinates`
- `branch_contact`
- `bank_name`
- `beneficiary_name`
- `accounting_finance_email`
- `owner_contact_email`
- `manager_name`
- `manager_contact_no`
- `manager_contact_email`
- `account_vat`

### conversationListUri (`/api/v1/customer/message/list`)
- `receiver_id`
- `last_message_id`

### searchConversationListUri (`/api/v1/customer/message/search-list`)
- `receiver_id`
- `last_message_id`

### messageListUri (`/api/v1/customer/message/details`)
- `receiver_id`
- `last_message_id`

### sendMessageUri (`/api/v1/customer/message/send`)
- `receiver_id`
- `last_message_id`

### getCartListUri (`/api/v1/customer/cart/list`)
- `sender_zone_id`
- `parcel_category_id`
- `partial_payment`
- `contact_person_email`
- `create_new_user`
- `cart_id`
- `item_type`

### removeAllCartUri (`/api/v1/customer/cart/remove`)
- `sender_zone_id`
- `parcel_category_id`
- `partial_payment`
- `contact_person_email`
- `create_new_user`
- `cart_id`
- `item_type`

### removeItemCartUri (`/api/v1/customer/cart/remove-item`)
- `sender_zone_id`
- `parcel_category_id`
- `partial_payment`
- `contact_person_email`
- `create_new_user`
- `cart_id`
- `item_type`

# Backend Safe-to-Remove Fields Report

This report lists JSON fields parsed by the Flutter application that have **zero verified references** across all 686 non-model Dart files (controllers, screens, widgets, services, helpers) and other models.

> [!IMPORTANT]
> **Read-Only Audit:** No Flutter code was modified. Before removing any field from the backend, verify that it is not required by other clients (e.g., Web, iOS/Android native, Driver app, Vendor app) or database/logging hooks.

## categoryUri
- **Endpoint:** `/api/v1/categories`
- **Method:** `GET`
- **Models:** `CategoryModel`, `ItemModel`, `StoreModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `pos_system` | `StoreModel` | `posSystem` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `attributes` | `StoreModel` | `attributes` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `tax_type` | `StoreModel` | `taxType` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `unit_id` | `StoreModel` | `unitId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `recommended` | `StoreModel` | `recommended` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `maximum_cart_quantity` | `StoreModel` | `maximumCartQuantity` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `is_approved` | `StoreModel` | `isApproved` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `expiry_date` | `StoreModel` | `expiryDate` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `total_package_renewed` | `StoreModel` | `totalPackageRenewed` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |

## storeCategoryUri
- **Endpoint:** `/api/v1/categories/for-stores`
- **Method:** `GET`
- **Models:** `CategoryModel`, `ItemModel`, `StoreModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `pos_system` | `StoreModel` | `posSystem` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `attributes` | `StoreModel` | `attributes` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `tax_type` | `StoreModel` | `taxType` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `unit_id` | `StoreModel` | `unitId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `recommended` | `StoreModel` | `recommended` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `maximum_cart_quantity` | `StoreModel` | `maximumCartQuantity` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `is_approved` | `StoreModel` | `isApproved` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `expiry_date` | `StoreModel` | `expiryDate` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `total_package_renewed` | `StoreModel` | `totalPackageRenewed` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |

## bannerUri
- **Endpoint:** `/api/v1/banners`
- **Method:** `GET`
- **Models:** `BannerModel`, `ParcelOtherBannerModel`, `PromotionalBanner`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `promotional_banner_url` | `ParcelOtherBannerModel` | `promotionalBannerUrl` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/banner/domain/models/others_banner_model.dart` |
| `promotional_banner_s3_url` | `ParcelOtherBannerModel` | `promotionalBanners3Url` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/banner/domain/models/others_banner_model.dart` |
| `basic_section_nearby_full_url` | `PromotionalBanner` | `basicSectionNearbyFullUrl` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/banner/domain/models/promotional_banner_model.dart` |

## storeItemUri
- **Endpoint:** `/api/v1/items/latest`
- **Method:** `GET`
- **Models:** `AddressModel`, `CartSuggestItemModel`, `ItemModel`, `ModuleModel`, `RecommendedItemModel`, `Store`, `StoreBannerModel`, `StoreModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `created_by` | `StoreBannerModel` | `createdBy` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_banner_model.dart` |
| `pos_system` | `StoreModel` | `posSystem` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `attributes` | `StoreModel` | `attributes` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `tax_type` | `StoreModel` | `taxType` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `unit_id` | `StoreModel` | `unitId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `recommended` | `StoreModel` | `recommended` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `maximum_cart_quantity` | `StoreModel` | `maximumCartQuantity` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `is_approved` | `StoreModel` | `isApproved` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `expiry_date` | `StoreModel` | `expiryDate` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `total_package_renewed` | `StoreModel` | `totalPackageRenewed` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |

## popularItemUri
- **Endpoint:** `/api/v1/items/popular`
- **Method:** `GET`
- **Models:** `BasicMedicineModel`, `CommonConditionModel`, `Item`, `ItemModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `products_count` | `BasicMedicineModel` | `productsCount` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/item/domain/models/basic_medicine_model.dart` |
| `childes_count` | `BasicMedicineModel` | `childesCount` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/item/domain/models/basic_medicine_model.dart` |

## reviewedItemUri
- **Endpoint:** `/api/v1/items/most-reviewed`
- **Method:** `GET`
- **Models:** `BasicMedicineModel`, `CommonConditionModel`, `Item`, `ItemModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `products_count` | `BasicMedicineModel` | `productsCount` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/item/domain/models/basic_medicine_model.dart` |
| `childes_count` | `BasicMedicineModel` | `childesCount` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/item/domain/models/basic_medicine_model.dart` |

## categoryItemUri
- **Endpoint:** `/api/v1/categories/items/`
- **Method:** `GET`
- **Models:** `CategoryModel`, `ItemModel`, `StoreModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `pos_system` | `StoreModel` | `posSystem` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `attributes` | `StoreModel` | `attributes` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `tax_type` | `StoreModel` | `taxType` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `unit_id` | `StoreModel` | `unitId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `recommended` | `StoreModel` | `recommended` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `maximum_cart_quantity` | `StoreModel` | `maximumCartQuantity` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `is_approved` | `StoreModel` | `isApproved` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `expiry_date` | `StoreModel` | `expiryDate` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `total_package_renewed` | `StoreModel` | `totalPackageRenewed` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |

## categoryStoreUri
- **Endpoint:** `/api/v1/categories/stores/`
- **Method:** `GET`
- **Models:** `CategoryModel`, `ItemModel`, `StoreModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `pos_system` | `StoreModel` | `posSystem` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `attributes` | `StoreModel` | `attributes` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `tax_type` | `StoreModel` | `taxType` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `unit_id` | `StoreModel` | `unitId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `recommended` | `StoreModel` | `recommended` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `maximum_cart_quantity` | `StoreModel` | `maximumCartQuantity` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `is_approved` | `StoreModel` | `isApproved` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `expiry_date` | `StoreModel` | `expiryDate` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `total_package_renewed` | `StoreModel` | `totalPackageRenewed` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |

## configUri
- **Endpoint:** `/api/v1/config`
- **Method:** `GET`
- **Models:** `AddressModel`, `CountryResModel`, `LandingModel`, `ModuleModel`, `ResponseModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `join_seller_button_url` | `LandingModel` | `joinSellerButtonUrl` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/splash/domain/models/landing_model.dart` |
| `join_delivery_man_button_url` | `LandingModel` | `joinDeliveryManButtonUrl` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/splash/domain/models/landing_model.dart` |
| `available_zone_image` | `LandingModel` | `availableZoneImage` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/splash/domain/models/landing_model.dart` |

## trackUri
- **Endpoint:** `/api/v1/customer/order/track?order_id=`
- **Method:** `GET`
- **Models:** `CancellationData`, `OrderCancellationBody`, `OrderDetailsModel`, `PaginatedOrderModel`, `RefundModel`, `SupportModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `discount_on_item` | `OrderDetailsModel` | `discountOnItem` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_details_model.dart` |
| `tax_amount` | `OrderDetailsModel` | `taxAmount` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_details_model.dart` |
| `variant` | `OrderDetailsModel` | `variant` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_details_model.dart` |
| `total_add_on_price` | `OrderDetailsModel` | `totalAddOnPrice` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_details_model.dart` |
| `coupon_discount_title` | `PaginatedOrderModel` | `couponDiscountTitle` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `coupon_code` | `PaginatedOrderModel` | `couponCode` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `canceled` | `PaginatedOrderModel` | `canceled` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `refund_requested` | `PaginatedOrderModel` | `refundRequested` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `refunded` | `PaginatedOrderModel` | `refunded` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `failed` | `PaginatedOrderModel` | `failed` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `refund_cancellation_note` | `PaginatedOrderModel` | `refundCancellationNote` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `refund_customer_note` | `PaginatedOrderModel` | `refundCustomerNote` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `processing_time` | `PaginatedOrderModel` | `processingTime` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `available` | `PaginatedOrderModel` | `available` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |

## verifyTokenUri
- **Endpoint:** `/api/v1/auth/verify-token`
- **Method:** `POST`
- **Models:** `AuthResponseModel`, `ResponseModel`, `VerificationDataModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `verification_type` | `VerificationDataModel` | `verificationType` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/verification/domain/models/verification_data_model.dart` |

## verifyPhoneUri
- **Endpoint:** `/api/v1/auth/verify-phone`
- **Method:** `POST`
- **Models:** `AuthResponseModel`, `ResponseModel`, `VerificationDataModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `verification_type` | `VerificationDataModel` | `verificationType` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/verification/domain/models/verification_data_model.dart` |

## registerUri
- **Endpoint:** `/api/v1/auth/sign-up`
- **Method:** `POST`
- **Models:** `AddressModel`, `ResponseModel`, `SignUpBodyModel`, `SocialLogInBody`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `unique_id` | `SocialLogInBody` | `uniqueId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/social_log_in_body.dart` |

## loginUri
- **Endpoint:** `/api/v1/auth/login`
- **Method:** `POST`
- **Models:** `AddressModel`, `ResponseModel`, `SignUpBodyModel`, `SocialLogInBody`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `unique_id` | `SocialLogInBody` | `uniqueId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/social_log_in_body.dart` |

## tokenUri
- **Endpoint:** `/api/v1/customer/cm-firebase-token`
- **Method:** `POST`
- **Models:** `AddressModel`, `ResponseModel`, `SignUpBodyModel`, `SocialLogInBody`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `unique_id` | `SocialLogInBody` | `uniqueId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/social_log_in_body.dart` |

## placeOrderUri
- **Endpoint:** `/api/v1/customer/order/place`
- **Method:** `POST (Multipart)`
- **Models:** `OfflineMethodModel`, `PlaceOrderBodyModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `sender_zone_id` | `PlaceOrderBodyModel` | `senderZoneId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |
| `parcel_category_id` | `PlaceOrderBodyModel` | `parcelCategoryId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |
| `partial_payment` | `PlaceOrderBodyModel` | `partialPayment` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |
| `contact_person_email` | `PlaceOrderBodyModel` | `guestEmail` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |
| `create_new_user` | `PlaceOrderBodyModel` | `createNewUser` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |
| `cart_id` | `PlaceOrderBodyModel` | `cartId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |

## placePrescriptionOrderUri
- **Endpoint:** `/api/v1/customer/order/prescription/place`
- **Method:** `POST (Multipart)`
- **Models:** `OfflineMethodModel`, `PlaceOrderBodyModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `sender_zone_id` | `PlaceOrderBodyModel` | `senderZoneId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |
| `parcel_category_id` | `PlaceOrderBodyModel` | `parcelCategoryId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |
| `partial_payment` | `PlaceOrderBodyModel` | `partialPayment` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |
| `contact_person_email` | `PlaceOrderBodyModel` | `guestEmail` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |
| `create_new_user` | `PlaceOrderBodyModel` | `createNewUser` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |
| `cart_id` | `PlaceOrderBodyModel` | `cartId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |

## zoneUri
- **Endpoint:** `/api/v1/config/get-zone-id`
- **Method:** `GET`
- **Models:** `Location`, `ZoneData`, `ZoneModel`, `ZoneResponseModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `adr_address` | `Location` | `adrAddress` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/place_details_model.dart` |
| `icon_background_color` | `Location` | `iconBackgroundColor` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/place_details_model.dart` |
| `icon_mask_base_uri` | `Location` | `iconMaskBaseUri` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/place_details_model.dart` |
| `utc_offset` | `Location` | `utcOffset` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/place_details_model.dart` |
| `website` | `Location` | `website` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/place_details_model.dart` |
| `long_name` | `Location` | `longName` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/place_details_model.dart` |
| `short_name` | `Location` | `shortName` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/place_details_model.dart` |
| `viewport` | `Location` | `viewport` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/place_details_model.dart` |
| `html_attributions` | `Location` | `htmlAttributions` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/place_details_model.dart` |
| `photo_reference` | `Location` | `photoReference` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/place_details_model.dart` |

## checkZoneUri
- **Endpoint:** `/api/v1/zone/check`
- **Method:** `GET`
- **Models:** `PackageModel`, `StoreBodyModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `default` | `PackageModel` | `def` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/business/domain/models/package_model.dart` |
| `translation` | `StoreBodyModel` | `translation` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `min_delivery_time` | `StoreBodyModel` | `minDeliveryTime` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `max_delivery_time` | `StoreBodyModel` | `maxDeliveryTime` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `iban` | `StoreBodyModel` | `iban` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `delivery_time_type` | `StoreBodyModel` | `deliveryTimeType` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `pickup_zone_id` | `StoreBodyModel` | `pickUpZoneIds` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `national_address` | `StoreBodyModel` | `nationalAddress` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `cr_number` | `StoreBodyModel` | `crNumber` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `organisation_id_number` | `StoreBodyModel` | `organisationId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `vat_included` | `StoreBodyModel` | `isVatIncluded` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `management_contact_no` | `StoreBodyModel` | `mgmtContact` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `management_email` | `StoreBodyModel` | `mgmtEmail` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `management_contact_no_marketing` | `StoreBodyModel` | `mgmtContactMarketing` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `management_email_marketing` | `StoreBodyModel` | `mgmtEmailMarketing` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `number_of_branches` | `StoreBodyModel` | `numberOfBranches` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `branch_name` | `StoreBodyModel` | `branchName` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `branch_google_map_location` | `StoreBodyModel` | `branchLocation` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `branch_coordinates` | `StoreBodyModel` | `branchCoordinates` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `branch_contact` | `StoreBodyModel` | `branchContact` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `bank_name` | `StoreBodyModel` | `bankName` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `beneficiary_name` | `StoreBodyModel` | `beneficiaryName` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `accounting_finance_email` | `StoreBodyModel` | `accountingEmail` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `owner_contact_email` | `StoreBodyModel` | `ownerContactEmail` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `manager_name` | `StoreBodyModel` | `managerName` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `manager_contact_no` | `StoreBodyModel` | `managerContact` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `manager_contact_email` | `StoreBodyModel` | `managerEmail` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `account_vat` | `StoreBodyModel` | `vatNumber` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |

## customerInfoUri
- **Endpoint:** `/api/v1/customer/info`
- **Method:** `GET`
- **Models:** `ResponseModel`, `UpdateProfileResponseModel`, `UpdateUserModel`, `UserInfoModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `button_type` | `UpdateUserModel` | `buttonType` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/profile/domain/models/update_user_model.dart` |
| `member_since_days` | `UserInfoModel` | `memberSinceDays` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/profile/domain/models/userinfo_model.dart` |
| `social_id` | `UserInfoModel` | `socialId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/profile/domain/models/userinfo_model.dart` |

## runningOrderListUri
- **Endpoint:** `/api/v1/customer/order/running-orders`
- **Method:** `GET`
- **Models:** `CancellationData`, `OrderCancellationBody`, `OrderDetailsModel`, `PaginatedOrderModel`, `RefundModel`, `SupportModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `discount_on_item` | `OrderDetailsModel` | `discountOnItem` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_details_model.dart` |
| `tax_amount` | `OrderDetailsModel` | `taxAmount` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_details_model.dart` |
| `variant` | `OrderDetailsModel` | `variant` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_details_model.dart` |
| `total_add_on_price` | `OrderDetailsModel` | `totalAddOnPrice` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_details_model.dart` |
| `coupon_discount_title` | `PaginatedOrderModel` | `couponDiscountTitle` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `coupon_code` | `PaginatedOrderModel` | `couponCode` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `canceled` | `PaginatedOrderModel` | `canceled` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `refund_requested` | `PaginatedOrderModel` | `refundRequested` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `refunded` | `PaginatedOrderModel` | `refunded` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `failed` | `PaginatedOrderModel` | `failed` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `refund_cancellation_note` | `PaginatedOrderModel` | `refundCancellationNote` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `refund_customer_note` | `PaginatedOrderModel` | `refundCustomerNote` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `processing_time` | `PaginatedOrderModel` | `processingTime` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `available` | `PaginatedOrderModel` | `available` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |

## historyOrderListUri
- **Endpoint:** `/api/v1/customer/order/list`
- **Method:** `GET`
- **Models:** `CancellationData`, `OrderCancellationBody`, `OrderDetailsModel`, `PaginatedOrderModel`, `RefundModel`, `SupportModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `discount_on_item` | `OrderDetailsModel` | `discountOnItem` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_details_model.dart` |
| `tax_amount` | `OrderDetailsModel` | `taxAmount` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_details_model.dart` |
| `variant` | `OrderDetailsModel` | `variant` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_details_model.dart` |
| `total_add_on_price` | `OrderDetailsModel` | `totalAddOnPrice` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_details_model.dart` |
| `coupon_discount_title` | `PaginatedOrderModel` | `couponDiscountTitle` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `coupon_code` | `PaginatedOrderModel` | `couponCode` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `canceled` | `PaginatedOrderModel` | `canceled` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `refund_requested` | `PaginatedOrderModel` | `refundRequested` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `refunded` | `PaginatedOrderModel` | `refunded` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `failed` | `PaginatedOrderModel` | `failed` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `refund_cancellation_note` | `PaginatedOrderModel` | `refundCancellationNote` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `refund_customer_note` | `PaginatedOrderModel` | `refundCustomerNote` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `processing_time` | `PaginatedOrderModel` | `processingTime` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `available` | `PaginatedOrderModel` | `available` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |

## orderCancelUri
- **Endpoint:** `/api/v1/customer/order/cancel`
- **Method:** `POST`
- **Models:** `CancellationData`, `OrderCancellationBody`, `OrderDetailsModel`, `PaginatedOrderModel`, `RefundModel`, `SupportModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `discount_on_item` | `OrderDetailsModel` | `discountOnItem` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_details_model.dart` |
| `tax_amount` | `OrderDetailsModel` | `taxAmount` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_details_model.dart` |
| `variant` | `OrderDetailsModel` | `variant` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_details_model.dart` |
| `total_add_on_price` | `OrderDetailsModel` | `totalAddOnPrice` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_details_model.dart` |
| `coupon_discount_title` | `PaginatedOrderModel` | `couponDiscountTitle` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `coupon_code` | `PaginatedOrderModel` | `couponCode` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `canceled` | `PaginatedOrderModel` | `canceled` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `refund_requested` | `PaginatedOrderModel` | `refundRequested` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `refunded` | `PaginatedOrderModel` | `refunded` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `failed` | `PaginatedOrderModel` | `failed` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `refund_cancellation_note` | `PaginatedOrderModel` | `refundCancellationNote` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `refund_customer_note` | `PaginatedOrderModel` | `refundCustomerNote` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `processing_time` | `PaginatedOrderModel` | `processingTime` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `available` | `PaginatedOrderModel` | `available` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |

## codSwitchUri
- **Endpoint:** `/api/v1/customer/order/payment-method`
- **Method:** `POST`
- **Models:** `CancellationData`, `OrderCancellationBody`, `OrderDetailsModel`, `PaginatedOrderModel`, `RefundModel`, `SupportModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `discount_on_item` | `OrderDetailsModel` | `discountOnItem` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_details_model.dart` |
| `tax_amount` | `OrderDetailsModel` | `taxAmount` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_details_model.dart` |
| `variant` | `OrderDetailsModel` | `variant` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_details_model.dart` |
| `total_add_on_price` | `OrderDetailsModel` | `totalAddOnPrice` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_details_model.dart` |
| `coupon_discount_title` | `PaginatedOrderModel` | `couponDiscountTitle` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `coupon_code` | `PaginatedOrderModel` | `couponCode` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `canceled` | `PaginatedOrderModel` | `canceled` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `refund_requested` | `PaginatedOrderModel` | `refundRequested` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `refunded` | `PaginatedOrderModel` | `refunded` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `failed` | `PaginatedOrderModel` | `failed` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `refund_cancellation_note` | `PaginatedOrderModel` | `refundCancellationNote` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `refund_customer_note` | `PaginatedOrderModel` | `refundCustomerNote` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `processing_time` | `PaginatedOrderModel` | `processingTime` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `available` | `PaginatedOrderModel` | `available` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |

## orderDetailsUri
- **Endpoint:** `/api/v1/customer/order/details?order_id=`
- **Method:** `GET`
- **Models:** `CancellationData`, `OrderCancellationBody`, `OrderDetailsModel`, `PaginatedOrderModel`, `RefundModel`, `SupportModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `discount_on_item` | `OrderDetailsModel` | `discountOnItem` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_details_model.dart` |
| `tax_amount` | `OrderDetailsModel` | `taxAmount` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_details_model.dart` |
| `variant` | `OrderDetailsModel` | `variant` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_details_model.dart` |
| `total_add_on_price` | `OrderDetailsModel` | `totalAddOnPrice` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_details_model.dart` |
| `coupon_discount_title` | `PaginatedOrderModel` | `couponDiscountTitle` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `coupon_code` | `PaginatedOrderModel` | `couponCode` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `canceled` | `PaginatedOrderModel` | `canceled` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `refund_requested` | `PaginatedOrderModel` | `refundRequested` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `refunded` | `PaginatedOrderModel` | `refunded` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `failed` | `PaginatedOrderModel` | `failed` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `refund_cancellation_note` | `PaginatedOrderModel` | `refundCancellationNote` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `refund_customer_note` | `PaginatedOrderModel` | `refundCustomerNote` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `processing_time` | `PaginatedOrderModel` | `processingTime` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `available` | `PaginatedOrderModel` | `available` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |

## updateProfileUri
- **Endpoint:** `/api/v1/customer/update-profile`
- **Method:** `POST, POST (Multipart)`
- **Models:** `ResponseModel`, `UpdateProfileResponseModel`, `UpdateUserModel`, `UserInfoModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `button_type` | `UpdateUserModel` | `buttonType` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/profile/domain/models/update_user_model.dart` |
| `member_since_days` | `UserInfoModel` | `memberSinceDays` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/profile/domain/models/userinfo_model.dart` |
| `social_id` | `UserInfoModel` | `socialId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/profile/domain/models/userinfo_model.dart` |

## searchUri
- **Endpoint:** `/api/v1/`
- **Method:** `GET`
- **Models:** `AddressModel`, `CartSuggestItemModel`, `CategoryModel`, `Item`, `ItemModel`, `ModuleModel`, `PopularCategoryModel`, `RecommendedItemModel`, `SearchSuggestionModel`, `Store`, `StoreBannerModel`, `StoreModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `created_by` | `StoreBannerModel` | `createdBy` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_banner_model.dart` |
| `pos_system` | `StoreModel` | `posSystem` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `attributes` | `StoreModel` | `attributes` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `tax_type` | `StoreModel` | `taxType` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `unit_id` | `StoreModel` | `unitId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `recommended` | `StoreModel` | `recommended` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `maximum_cart_quantity` | `StoreModel` | `maximumCartQuantity` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `is_approved` | `StoreModel` | `isApproved` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `expiry_date` | `StoreModel` | `expiryDate` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `total_package_renewed` | `StoreModel` | `totalPackageRenewed` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |

## reviewUri
- **Endpoint:** `/api/v1/items/reviews/submit`
- **Method:** `POST`
- **Models:** `ResponseModel`, `ReviewBodyModel`, `ReviewModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `item_id` | `ReviewBodyModel` | `productId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/review/domain/models/review_body_model.dart` |
| `delivery_man_id` | `ReviewBodyModel` | `deliveryManId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/review/domain/models/review_body_model.dart` |
| `attachment` | `ReviewBodyModel` | `fileUpload` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/review/domain/models/review_body_model.dart` |

## itemDetailsUri
- **Endpoint:** `/api/v1/items/details/`
- **Method:** `GET`
- **Models:** `BasicMedicineModel`, `CommonConditionModel`, `Item`, `ItemModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `products_count` | `BasicMedicineModel` | `productsCount` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/item/domain/models/basic_medicine_model.dart` |
| `childes_count` | `BasicMedicineModel` | `childesCount` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/item/domain/models/basic_medicine_model.dart` |

## deliveryManReviewUri
- **Endpoint:** `/api/v1/delivery-man/reviews/submit`
- **Method:** `POST`
- **Models:** `ResponseModel`, `ReviewBodyModel`, `ReviewModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `item_id` | `ReviewBodyModel` | `productId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/review/domain/models/review_body_model.dart` |
| `delivery_man_id` | `ReviewBodyModel` | `deliveryManId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/review/domain/models/review_body_model.dart` |
| `attachment` | `ReviewBodyModel` | `fileUpload` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/review/domain/models/review_body_model.dart` |

## storeUri
- **Endpoint:** `/api/v1/stores/get-stores`
- **Method:** `GET`
- **Models:** `AddressModel`, `CartSuggestItemModel`, `ItemModel`, `ModuleModel`, `RecommendedItemModel`, `Store`, `StoreBannerModel`, `StoreModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `created_by` | `StoreBannerModel` | `createdBy` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_banner_model.dart` |
| `pos_system` | `StoreModel` | `posSystem` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `attributes` | `StoreModel` | `attributes` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `tax_type` | `StoreModel` | `taxType` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `unit_id` | `StoreModel` | `unitId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `recommended` | `StoreModel` | `recommended` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `maximum_cart_quantity` | `StoreModel` | `maximumCartQuantity` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `is_approved` | `StoreModel` | `isApproved` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `expiry_date` | `StoreModel` | `expiryDate` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `total_package_renewed` | `StoreModel` | `totalPackageRenewed` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |

## popularStoreUri
- **Endpoint:** `/api/v1/stores/popular`
- **Method:** `GET`
- **Models:** `AddressModel`, `CartSuggestItemModel`, `ItemModel`, `ModuleModel`, `RecommendedItemModel`, `Store`, `StoreBannerModel`, `StoreModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `created_by` | `StoreBannerModel` | `createdBy` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_banner_model.dart` |
| `pos_system` | `StoreModel` | `posSystem` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `attributes` | `StoreModel` | `attributes` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `tax_type` | `StoreModel` | `taxType` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `unit_id` | `StoreModel` | `unitId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `recommended` | `StoreModel` | `recommended` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `maximum_cart_quantity` | `StoreModel` | `maximumCartQuantity` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `is_approved` | `StoreModel` | `isApproved` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `expiry_date` | `StoreModel` | `expiryDate` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `total_package_renewed` | `StoreModel` | `totalPackageRenewed` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |

## latestStoreUri
- **Endpoint:** `/api/v1/stores/latest`
- **Method:** `GET`
- **Models:** `AddressModel`, `CartSuggestItemModel`, `ItemModel`, `ModuleModel`, `RecommendedItemModel`, `Store`, `StoreBannerModel`, `StoreModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `created_by` | `StoreBannerModel` | `createdBy` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_banner_model.dart` |
| `pos_system` | `StoreModel` | `posSystem` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `attributes` | `StoreModel` | `attributes` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `tax_type` | `StoreModel` | `taxType` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `unit_id` | `StoreModel` | `unitId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `recommended` | `StoreModel` | `recommended` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `maximum_cart_quantity` | `StoreModel` | `maximumCartQuantity` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `is_approved` | `StoreModel` | `isApproved` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `expiry_date` | `StoreModel` | `expiryDate` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `total_package_renewed` | `StoreModel` | `totalPackageRenewed` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |

## topOfferStoreUri
- **Endpoint:** `/api/v1/stores/top-offer-near-me`
- **Method:** `GET`
- **Models:** `AddressModel`, `CartSuggestItemModel`, `ItemModel`, `ModuleModel`, `RecommendedItemModel`, `Store`, `StoreBannerModel`, `StoreModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `created_by` | `StoreBannerModel` | `createdBy` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_banner_model.dart` |
| `pos_system` | `StoreModel` | `posSystem` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `attributes` | `StoreModel` | `attributes` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `tax_type` | `StoreModel` | `taxType` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `unit_id` | `StoreModel` | `unitId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `recommended` | `StoreModel` | `recommended` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `maximum_cart_quantity` | `StoreModel` | `maximumCartQuantity` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `is_approved` | `StoreModel` | `isApproved` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `expiry_date` | `StoreModel` | `expiryDate` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `total_package_renewed` | `StoreModel` | `totalPackageRenewed` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |

## storeDetailsUri
- **Endpoint:** `/api/v1/stores/details/`
- **Method:** `GET`
- **Models:** `AddressModel`, `CartSuggestItemModel`, `ItemModel`, `ModuleModel`, `RecommendedItemModel`, `Store`, `StoreBannerModel`, `StoreModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `created_by` | `StoreBannerModel` | `createdBy` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_banner_model.dart` |
| `pos_system` | `StoreModel` | `posSystem` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `attributes` | `StoreModel` | `attributes` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `tax_type` | `StoreModel` | `taxType` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `unit_id` | `StoreModel` | `unitId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `recommended` | `StoreModel` | `recommended` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `maximum_cart_quantity` | `StoreModel` | `maximumCartQuantity` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `is_approved` | `StoreModel` | `isApproved` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `expiry_date` | `StoreModel` | `expiryDate` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `total_package_renewed` | `StoreModel` | `totalPackageRenewed` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |

## interestUri
- **Endpoint:** `/api/v1/customer/update-interest`
- **Method:** `POST`
- **Models:** `CategoryModel`, `ItemModel`, `StoreModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `pos_system` | `StoreModel` | `posSystem` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `attributes` | `StoreModel` | `attributes` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `tax_type` | `StoreModel` | `taxType` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `unit_id` | `StoreModel` | `unitId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `recommended` | `StoreModel` | `recommended` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `maximum_cart_quantity` | `StoreModel` | `maximumCartQuantity` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `is_approved` | `StoreModel` | `isApproved` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `expiry_date` | `StoreModel` | `expiryDate` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `total_package_renewed` | `StoreModel` | `totalPackageRenewed` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |

## storeReviewUri
- **Endpoint:** `/api/v1/stores/reviews`
- **Method:** `GET`
- **Models:** `ResponseModel`, `ReviewBodyModel`, `ReviewModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `item_id` | `ReviewBodyModel` | `productId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/review/domain/models/review_body_model.dart` |
| `delivery_man_id` | `ReviewBodyModel` | `deliveryManId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/review/domain/models/review_body_model.dart` |
| `attachment` | `ReviewBodyModel` | `fileUpload` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/review/domain/models/review_body_model.dart` |

## distanceMatrixUri
- **Endpoint:** `/api/v1/config/distance-api`
- **Method:** `GET`
- **Models:** `OfflineMethodModel`, `PlaceOrderBodyModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `sender_zone_id` | `PlaceOrderBodyModel` | `senderZoneId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |
| `parcel_category_id` | `PlaceOrderBodyModel` | `parcelCategoryId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |
| `partial_payment` | `PlaceOrderBodyModel` | `partialPayment` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |
| `contact_person_email` | `PlaceOrderBodyModel` | `guestEmail` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |
| `create_new_user` | `PlaceOrderBodyModel` | `createNewUser` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |
| `cart_id` | `PlaceOrderBodyModel` | `cartId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |

## searchLocationUri
- **Endpoint:** `/api/v1/config/place-api-autocomplete`
- **Method:** `GET`
- **Models:** `Location`, `ZoneData`, `ZoneModel`, `ZoneResponseModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `adr_address` | `Location` | `adrAddress` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/place_details_model.dart` |
| `icon_background_color` | `Location` | `iconBackgroundColor` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/place_details_model.dart` |
| `icon_mask_base_uri` | `Location` | `iconMaskBaseUri` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/place_details_model.dart` |
| `utc_offset` | `Location` | `utcOffset` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/place_details_model.dart` |
| `website` | `Location` | `website` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/place_details_model.dart` |
| `long_name` | `Location` | `longName` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/place_details_model.dart` |
| `short_name` | `Location` | `shortName` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/place_details_model.dart` |
| `viewport` | `Location` | `viewport` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/place_details_model.dart` |
| `html_attributions` | `Location` | `htmlAttributions` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/place_details_model.dart` |
| `photo_reference` | `Location` | `photoReference` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/place_details_model.dart` |

## placeDetailsUri
- **Endpoint:** `/api/v1/config/place-api-details`
- **Method:** `GET`
- **Models:** `Data`, `Location`, `ParcelCategoryModel`, `ParcelInstructionModel`, `VideoContentModel`, `WhyChooseModel`, `ZoneData`, `ZoneModel`, `ZoneResponseModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `adr_address` | `Location` | `adrAddress` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/place_details_model.dart` |
| `icon_background_color` | `Location` | `iconBackgroundColor` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/place_details_model.dart` |
| `icon_mask_base_uri` | `Location` | `iconMaskBaseUri` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/place_details_model.dart` |
| `utc_offset` | `Location` | `utcOffset` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/place_details_model.dart` |
| `website` | `Location` | `website` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/place_details_model.dart` |
| `long_name` | `Location` | `longName` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/place_details_model.dart` |
| `short_name` | `Location` | `shortName` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/place_details_model.dart` |
| `viewport` | `Location` | `viewport` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/place_details_model.dart` |
| `html_attributions` | `Location` | `htmlAttributions` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/place_details_model.dart` |
| `photo_reference` | `Location` | `photoReference` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/place_details_model.dart` |
| `section_title` | `VideoContentModel` | `sectionTitle` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/video_content_model.dart` |
| `why_choose_url` | `WhyChooseModel` | `whyChooseUrl` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/why_choose_model.dart` |
| `why_choose_s3_url` | `WhyChooseModel` | `whyChooses3Url` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/why_choose_model.dart` |

## geocodeUri
- **Endpoint:** `/api/v1/config/geocode-api`
- **Method:** `GET`
- **Models:** `Location`, `ZoneData`, `ZoneModel`, `ZoneResponseModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `adr_address` | `Location` | `adrAddress` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/place_details_model.dart` |
| `icon_background_color` | `Location` | `iconBackgroundColor` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/place_details_model.dart` |
| `icon_mask_base_uri` | `Location` | `iconMaskBaseUri` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/place_details_model.dart` |
| `utc_offset` | `Location` | `utcOffset` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/place_details_model.dart` |
| `website` | `Location` | `website` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/place_details_model.dart` |
| `long_name` | `Location` | `longName` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/place_details_model.dart` |
| `short_name` | `Location` | `shortName` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/place_details_model.dart` |
| `viewport` | `Location` | `viewport` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/place_details_model.dart` |
| `html_attributions` | `Location` | `htmlAttributions` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/place_details_model.dart` |
| `photo_reference` | `Location` | `photoReference` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/place_details_model.dart` |

## socialLoginUri
- **Endpoint:** `/api/v1/auth/social-login`
- **Method:** `POST`
- **Models:** `AddressModel`, `ResponseModel`, `SignUpBodyModel`, `SocialLogInBody`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `unique_id` | `SocialLogInBody` | `uniqueId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/social_log_in_body.dart` |

## updateZoneUri
- **Endpoint:** `/api/v1/customer/update-zone`
- **Method:** `GET`
- **Models:** `AddressModel`, `ResponseModel`, `SignUpBodyModel`, `SocialLogInBody`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `unique_id` | `SocialLogInBody` | `uniqueId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/social_log_in_body.dart` |

## moduleUri
- **Endpoint:** `/api/v1/module`
- **Method:** `GET`
- **Models:** `AddressModel`, `CountryResModel`, `DeliveryManBody`, `DeliveryManVehicleModel`, `LandingModel`, `ModuleModel`, `ResponseModel`, `ZoneDataModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `identity_type` | `DeliveryManBody` | `identityType` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/delivery_man_body.dart` |
| `identity_number` | `DeliveryManBody` | `identityNumber` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/delivery_man_body.dart` |
| `earning` | `DeliveryManBody` | `earning` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/delivery_man_body.dart` |
| `join_seller_button_url` | `LandingModel` | `joinSellerButtonUrl` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/splash/domain/models/landing_model.dart` |
| `join_delivery_man_button_url` | `LandingModel` | `joinDeliveryManButtonUrl` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/splash/domain/models/landing_model.dart` |
| `available_zone_image` | `LandingModel` | `availableZoneImage` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/splash/domain/models/landing_model.dart` |
| `coordinates` | `ZoneDataModel` | `coordinates` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/location/domain/models/zone_data_model.dart` |
| `restaurant_wise_topic` | `ZoneDataModel` | `restaurantWiseTopic` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/location/domain/models/zone_data_model.dart` |
| `customer_wise_topic` | `ZoneDataModel` | `customerWiseTopic` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/location/domain/models/zone_data_model.dart` |
| `deliveryman_wise_topic` | `ZoneDataModel` | `deliverymanWiseTopic` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/location/domain/models/zone_data_model.dart` |

## parcelCategoryUri
- **Endpoint:** `/api/v1/parcel-category`
- **Method:** `GET`
- **Models:** `Data`, `ParcelCategoryModel`, `ParcelInstructionModel`, `VideoContentModel`, `WhyChooseModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `section_title` | `VideoContentModel` | `sectionTitle` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/video_content_model.dart` |
| `why_choose_url` | `WhyChooseModel` | `whyChooseUrl` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/why_choose_model.dart` |
| `why_choose_s3_url` | `WhyChooseModel` | `whyChooses3Url` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/why_choose_model.dart` |

## subscriptionUri
- **Endpoint:** `/api/v1/newsletter/subscribe`
- **Method:** `POST`
- **Models:** `AddressModel`, `CountryResModel`, `LandingModel`, `ModuleModel`, `ResponseModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `join_seller_button_url` | `LandingModel` | `joinSellerButtonUrl` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/splash/domain/models/landing_model.dart` |
| `join_delivery_man_button_url` | `LandingModel` | `joinDeliveryManButtonUrl` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/splash/domain/models/landing_model.dart` |
| `available_zone_image` | `LandingModel` | `availableZoneImage` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/splash/domain/models/landing_model.dart` |

## customerRemoveUri
- **Endpoint:** `/api/v1/customer/remove-account`
- **Method:** `DELETE, POST`
- **Models:** `ResponseModel`, `UpdateProfileResponseModel`, `UpdateUserModel`, `UserInfoModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `button_type` | `UpdateUserModel` | `buttonType` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/profile/domain/models/update_user_model.dart` |
| `member_since_days` | `UserInfoModel` | `memberSinceDays` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/profile/domain/models/userinfo_model.dart` |
| `social_id` | `UserInfoModel` | `socialId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/profile/domain/models/userinfo_model.dart` |

## walletTransactionUri
- **Endpoint:** `/api/v1/customer/wallet/transactions`
- **Method:** `GET`
- **Models:** `FundBonusModel`, `TransactionModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `maximum_bonus_amount` | `FundBonusModel` | `maximumBonusAmount` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/wallet/domain/models/fund_bonus_model.dart` |
| `transaction_id` | `TransactionModel` | `transactionId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/common/models/transaction_model.dart` |
| `balance` | `TransactionModel` | `balance` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/common/models/transaction_model.dart` |

## loyaltyTransactionUri
- **Endpoint:** `/api/v1/customer/loyalty-point/transactions`
- **Method:** `GET`
- **Models:** `TransactionModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `transaction_id` | `TransactionModel` | `transactionId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/common/models/transaction_model.dart` |
| `balance` | `TransactionModel` | `balance` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/common/models/transaction_model.dart` |

## loyaltyPointTransferUri
- **Endpoint:** `/api/v1/customer/loyalty-point/point-transfer`
- **Method:** `POST`
- **Models:** `TransactionModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `transaction_id` | `TransactionModel` | `transactionId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/common/models/transaction_model.dart` |
| `balance` | `TransactionModel` | `balance` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/common/models/transaction_model.dart` |

## zoneListUri
- **Endpoint:** `/api/v1/zone/list`
- **Method:** `GET`
- **Models:** `DeliveryManBody`, `DeliveryManVehicleModel`, `ModuleModel`, `ZoneDataModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `identity_type` | `DeliveryManBody` | `identityType` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/delivery_man_body.dart` |
| `identity_number` | `DeliveryManBody` | `identityNumber` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/delivery_man_body.dart` |
| `earning` | `DeliveryManBody` | `earning` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/delivery_man_body.dart` |
| `coordinates` | `ZoneDataModel` | `coordinates` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/location/domain/models/zone_data_model.dart` |
| `restaurant_wise_topic` | `ZoneDataModel` | `restaurantWiseTopic` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/location/domain/models/zone_data_model.dart` |
| `customer_wise_topic` | `ZoneDataModel` | `customerWiseTopic` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/location/domain/models/zone_data_model.dart` |
| `deliveryman_wise_topic` | `ZoneDataModel` | `deliverymanWiseTopic` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/location/domain/models/zone_data_model.dart` |

## storeRegisterUri
- **Endpoint:** `/api/v1/auth/vendor/register`
- **Method:** `POST (Multipart)`
- **Models:** `PackageModel`, `StoreBodyModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `default` | `PackageModel` | `def` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/business/domain/models/package_model.dart` |
| `translation` | `StoreBodyModel` | `translation` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `min_delivery_time` | `StoreBodyModel` | `minDeliveryTime` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `max_delivery_time` | `StoreBodyModel` | `maxDeliveryTime` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `iban` | `StoreBodyModel` | `iban` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `delivery_time_type` | `StoreBodyModel` | `deliveryTimeType` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `pickup_zone_id` | `StoreBodyModel` | `pickUpZoneIds` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `national_address` | `StoreBodyModel` | `nationalAddress` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `cr_number` | `StoreBodyModel` | `crNumber` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `organisation_id_number` | `StoreBodyModel` | `organisationId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `vat_included` | `StoreBodyModel` | `isVatIncluded` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `management_contact_no` | `StoreBodyModel` | `mgmtContact` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `management_email` | `StoreBodyModel` | `mgmtEmail` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `management_contact_no_marketing` | `StoreBodyModel` | `mgmtContactMarketing` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `management_email_marketing` | `StoreBodyModel` | `mgmtEmailMarketing` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `number_of_branches` | `StoreBodyModel` | `numberOfBranches` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `branch_name` | `StoreBodyModel` | `branchName` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `branch_google_map_location` | `StoreBodyModel` | `branchLocation` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `branch_coordinates` | `StoreBodyModel` | `branchCoordinates` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `branch_contact` | `StoreBodyModel` | `branchContact` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `bank_name` | `StoreBodyModel` | `bankName` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `beneficiary_name` | `StoreBodyModel` | `beneficiaryName` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `accounting_finance_email` | `StoreBodyModel` | `accountingEmail` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `owner_contact_email` | `StoreBodyModel` | `ownerContactEmail` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `manager_name` | `StoreBodyModel` | `managerName` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `manager_contact_no` | `StoreBodyModel` | `managerContact` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `manager_contact_email` | `StoreBodyModel` | `managerEmail` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `account_vat` | `StoreBodyModel` | `vatNumber` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |

## dmRegisterUri
- **Endpoint:** `/api/v1/auth/delivery-man/store`
- **Method:** `POST (Multipart)`
- **Models:** `DeliveryManBody`, `DeliveryManVehicleModel`, `ModuleModel`, `ZoneDataModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `identity_type` | `DeliveryManBody` | `identityType` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/delivery_man_body.dart` |
| `identity_number` | `DeliveryManBody` | `identityNumber` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/delivery_man_body.dart` |
| `earning` | `DeliveryManBody` | `earning` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/delivery_man_body.dart` |
| `coordinates` | `ZoneDataModel` | `coordinates` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/location/domain/models/zone_data_model.dart` |
| `restaurant_wise_topic` | `ZoneDataModel` | `restaurantWiseTopic` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/location/domain/models/zone_data_model.dart` |
| `customer_wise_topic` | `ZoneDataModel` | `customerWiseTopic` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/location/domain/models/zone_data_model.dart` |
| `deliveryman_wise_topic` | `ZoneDataModel` | `deliverymanWiseTopic` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/location/domain/models/zone_data_model.dart` |

## refundReasonUri
- **Endpoint:** `/api/v1/customer/order/refund-reasons`
- **Method:** `GET`
- **Models:** `CancellationData`, `OrderCancellationBody`, `OrderDetailsModel`, `PaginatedOrderModel`, `RefundModel`, `SupportModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `discount_on_item` | `OrderDetailsModel` | `discountOnItem` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_details_model.dart` |
| `tax_amount` | `OrderDetailsModel` | `taxAmount` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_details_model.dart` |
| `variant` | `OrderDetailsModel` | `variant` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_details_model.dart` |
| `total_add_on_price` | `OrderDetailsModel` | `totalAddOnPrice` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_details_model.dart` |
| `coupon_discount_title` | `PaginatedOrderModel` | `couponDiscountTitle` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `coupon_code` | `PaginatedOrderModel` | `couponCode` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `canceled` | `PaginatedOrderModel` | `canceled` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `refund_requested` | `PaginatedOrderModel` | `refundRequested` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `refunded` | `PaginatedOrderModel` | `refunded` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `failed` | `PaginatedOrderModel` | `failed` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `refund_cancellation_note` | `PaginatedOrderModel` | `refundCancellationNote` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `refund_customer_note` | `PaginatedOrderModel` | `refundCustomerNote` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `processing_time` | `PaginatedOrderModel` | `processingTime` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `available` | `PaginatedOrderModel` | `available` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |

## supportReasonUri
- **Endpoint:** `/api/v1/customer/automated-message`
- **Method:** `GET`
- **Models:** `CancellationData`, `OrderCancellationBody`, `OrderDetailsModel`, `PaginatedOrderModel`, `RefundModel`, `SupportModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `discount_on_item` | `OrderDetailsModel` | `discountOnItem` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_details_model.dart` |
| `tax_amount` | `OrderDetailsModel` | `taxAmount` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_details_model.dart` |
| `variant` | `OrderDetailsModel` | `variant` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_details_model.dart` |
| `total_add_on_price` | `OrderDetailsModel` | `totalAddOnPrice` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_details_model.dart` |
| `coupon_discount_title` | `PaginatedOrderModel` | `couponDiscountTitle` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `coupon_code` | `PaginatedOrderModel` | `couponCode` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `canceled` | `PaginatedOrderModel` | `canceled` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `refund_requested` | `PaginatedOrderModel` | `refundRequested` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `refunded` | `PaginatedOrderModel` | `refunded` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `failed` | `PaginatedOrderModel` | `failed` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `refund_cancellation_note` | `PaginatedOrderModel` | `refundCancellationNote` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `refund_customer_note` | `PaginatedOrderModel` | `refundCustomerNote` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `processing_time` | `PaginatedOrderModel` | `processingTime` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `available` | `PaginatedOrderModel` | `available` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |

## refundRequestUri
- **Endpoint:** `/api/v1/customer/order/refund-request`
- **Method:** `POST (Multipart)`
- **Models:** `CancellationData`, `OrderCancellationBody`, `OrderDetailsModel`, `PaginatedOrderModel`, `RefundModel`, `SupportModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `discount_on_item` | `OrderDetailsModel` | `discountOnItem` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_details_model.dart` |
| `tax_amount` | `OrderDetailsModel` | `taxAmount` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_details_model.dart` |
| `variant` | `OrderDetailsModel` | `variant` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_details_model.dart` |
| `total_add_on_price` | `OrderDetailsModel` | `totalAddOnPrice` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_details_model.dart` |
| `coupon_discount_title` | `PaginatedOrderModel` | `couponDiscountTitle` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `coupon_code` | `PaginatedOrderModel` | `couponCode` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `canceled` | `PaginatedOrderModel` | `canceled` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `refund_requested` | `PaginatedOrderModel` | `refundRequested` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `refunded` | `PaginatedOrderModel` | `refunded` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `failed` | `PaginatedOrderModel` | `failed` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `refund_cancellation_note` | `PaginatedOrderModel` | `refundCancellationNote` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `refund_customer_note` | `PaginatedOrderModel` | `refundCustomerNote` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `processing_time` | `PaginatedOrderModel` | `processingTime` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `available` | `PaginatedOrderModel` | `available` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |

## taxiBannerUri
- **Endpoint:** `/api/v1/banners/taxi`
- **Method:** `GET`
- **Models:** `BannerModel`, `ParcelOtherBannerModel`, `PromotionalBanner`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `promotional_banner_url` | `ParcelOtherBannerModel` | `promotionalBannerUrl` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/banner/domain/models/others_banner_model.dart` |
| `promotional_banner_s3_url` | `ParcelOtherBannerModel` | `promotionalBanners3Url` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/banner/domain/models/others_banner_model.dart` |
| `basic_section_nearby_full_url` | `PromotionalBanner` | `basicSectionNearbyFullUrl` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/banner/domain/models/promotional_banner_model.dart` |

## vehicleChargeUri
- **Endpoint:** `/api/v1/vehicle/extra_charge`
- **Method:** `GET`
- **Models:** `OfflineMethodModel`, `PlaceOrderBodyModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `sender_zone_id` | `PlaceOrderBodyModel` | `senderZoneId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |
| `parcel_category_id` | `PlaceOrderBodyModel` | `parcelCategoryId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |
| `partial_payment` | `PlaceOrderBodyModel` | `partialPayment` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |
| `contact_person_email` | `PlaceOrderBodyModel` | `guestEmail` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |
| `create_new_user` | `PlaceOrderBodyModel` | `createNewUser` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |
| `cart_id` | `PlaceOrderBodyModel` | `cartId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |

## vehiclesUri
- **Endpoint:** `/api/v1/get-vehicles`
- **Method:** `GET`
- **Models:** `DeliveryManBody`, `DeliveryManVehicleModel`, `ModuleModel`, `ZoneDataModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `identity_type` | `DeliveryManBody` | `identityType` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/delivery_man_body.dart` |
| `identity_number` | `DeliveryManBody` | `identityNumber` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/delivery_man_body.dart` |
| `earning` | `DeliveryManBody` | `earning` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/delivery_man_body.dart` |
| `coordinates` | `ZoneDataModel` | `coordinates` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/location/domain/models/zone_data_model.dart` |
| `restaurant_wise_topic` | `ZoneDataModel` | `restaurantWiseTopic` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/location/domain/models/zone_data_model.dart` |
| `customer_wise_topic` | `ZoneDataModel` | `customerWiseTopic` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/location/domain/models/zone_data_model.dart` |
| `deliveryman_wise_topic` | `ZoneDataModel` | `deliverymanWiseTopic` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/location/domain/models/zone_data_model.dart` |

## storeRecommendedItemUri
- **Endpoint:** `/api/v1/items/recommended`
- **Method:** `GET`
- **Models:** `AddressModel`, `CartSuggestItemModel`, `ItemModel`, `ModuleModel`, `RecommendedItemModel`, `Store`, `StoreBannerModel`, `StoreModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `created_by` | `StoreBannerModel` | `createdBy` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_banner_model.dart` |
| `pos_system` | `StoreModel` | `posSystem` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `attributes` | `StoreModel` | `attributes` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `tax_type` | `StoreModel` | `taxType` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `unit_id` | `StoreModel` | `unitId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `recommended` | `StoreModel` | `recommended` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `maximum_cart_quantity` | `StoreModel` | `maximumCartQuantity` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `is_approved` | `StoreModel` | `isApproved` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `expiry_date` | `StoreModel` | `expiryDate` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `total_package_renewed` | `StoreModel` | `totalPackageRenewed` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |

## orderCancellationUri
- **Endpoint:** `/api/v1/customer/order/cancellation-reasons`
- **Method:** `GET`
- **Models:** `CancellationData`, `OrderCancellationBody`, `OrderDetailsModel`, `PaginatedOrderModel`, `RefundModel`, `SupportModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `discount_on_item` | `OrderDetailsModel` | `discountOnItem` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_details_model.dart` |
| `tax_amount` | `OrderDetailsModel` | `taxAmount` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_details_model.dart` |
| `variant` | `OrderDetailsModel` | `variant` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_details_model.dart` |
| `total_add_on_price` | `OrderDetailsModel` | `totalAddOnPrice` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_details_model.dart` |
| `coupon_discount_title` | `PaginatedOrderModel` | `couponDiscountTitle` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `coupon_code` | `PaginatedOrderModel` | `couponCode` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `canceled` | `PaginatedOrderModel` | `canceled` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `refund_requested` | `PaginatedOrderModel` | `refundRequested` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `refunded` | `PaginatedOrderModel` | `refunded` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `failed` | `PaginatedOrderModel` | `failed` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `refund_cancellation_note` | `PaginatedOrderModel` | `refundCancellationNote` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `refund_customer_note` | `PaginatedOrderModel` | `refundCustomerNote` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `processing_time` | `PaginatedOrderModel` | `processingTime` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |
| `available` | `PaginatedOrderModel` | `available` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/order/domain/models/order_model.dart` |

## cartStoreSuggestedItemsUri
- **Endpoint:** `/api/v1/items/suggested`
- **Method:** `GET`
- **Models:** `AddressModel`, `CartSuggestItemModel`, `ItemModel`, `ModuleModel`, `RecommendedItemModel`, `Store`, `StoreBannerModel`, `StoreModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `created_by` | `StoreBannerModel` | `createdBy` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_banner_model.dart` |
| `pos_system` | `StoreModel` | `posSystem` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `attributes` | `StoreModel` | `attributes` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `tax_type` | `StoreModel` | `taxType` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `unit_id` | `StoreModel` | `unitId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `recommended` | `StoreModel` | `recommended` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `maximum_cart_quantity` | `StoreModel` | `maximumCartQuantity` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `is_approved` | `StoreModel` | `isApproved` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `expiry_date` | `StoreModel` | `expiryDate` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `total_package_renewed` | `StoreModel` | `totalPackageRenewed` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |

## landingPageUri
- **Endpoint:** `/api/v1/flutter-landing-page`
- **Method:** `GET`
- **Models:** `AddressModel`, `CountryResModel`, `LandingModel`, `ModuleModel`, `ResponseModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `join_seller_button_url` | `LandingModel` | `joinSellerButtonUrl` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/splash/domain/models/landing_model.dart` |
| `join_delivery_man_button_url` | `LandingModel` | `joinDeliveryManButtonUrl` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/splash/domain/models/landing_model.dart` |
| `available_zone_image` | `LandingModel` | `availableZoneImage` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/splash/domain/models/landing_model.dart` |

## mostTipsUri
- **Endpoint:** `/api/v1/most-tips`
- **Method:** `GET`
- **Models:** `OfflineMethodModel`, `PlaceOrderBodyModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `sender_zone_id` | `PlaceOrderBodyModel` | `senderZoneId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |
| `parcel_category_id` | `PlaceOrderBodyModel` | `parcelCategoryId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |
| `partial_payment` | `PlaceOrderBodyModel` | `partialPayment` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |
| `contact_person_email` | `PlaceOrderBodyModel` | `guestEmail` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |
| `create_new_user` | `PlaceOrderBodyModel` | `createNewUser` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |
| `cart_id` | `PlaceOrderBodyModel` | `cartId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |

## addFundUri
- **Endpoint:** `/api/v1/customer/wallet/add-fund`
- **Method:** `POST`
- **Models:** `FundBonusModel`, `TransactionModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `maximum_bonus_amount` | `FundBonusModel` | `maximumBonusAmount` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/wallet/domain/models/fund_bonus_model.dart` |
| `transaction_id` | `TransactionModel` | `transactionId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/common/models/transaction_model.dart` |
| `balance` | `TransactionModel` | `balance` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/common/models/transaction_model.dart` |

## walletBonusUri
- **Endpoint:** `/api/v1/customer/wallet/bonuses`
- **Method:** `GET`
- **Models:** `FundBonusModel`, `TransactionModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `maximum_bonus_amount` | `FundBonusModel` | `maximumBonusAmount` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/wallet/domain/models/fund_bonus_model.dart` |
| `transaction_id` | `TransactionModel` | `transactionId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/common/models/transaction_model.dart` |
| `balance` | `TransactionModel` | `balance` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/common/models/transaction_model.dart` |

## guestLoginUri
- **Endpoint:** `/api/v1/auth/guest/request`
- **Method:** `POST`
- **Models:** `AddressModel`, `ResponseModel`, `SignUpBodyModel`, `SocialLogInBody`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `unique_id` | `SocialLogInBody` | `uniqueId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/social_log_in_body.dart` |

## offlineMethodListUri
- **Endpoint:** `/api/v1/offline_payment_method_list`
- **Method:** `GET`
- **Models:** `OfflineMethodModel`, `PlaceOrderBodyModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `sender_zone_id` | `PlaceOrderBodyModel` | `senderZoneId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |
| `parcel_category_id` | `PlaceOrderBodyModel` | `parcelCategoryId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |
| `partial_payment` | `PlaceOrderBodyModel` | `partialPayment` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |
| `contact_person_email` | `PlaceOrderBodyModel` | `guestEmail` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |
| `create_new_user` | `PlaceOrderBodyModel` | `createNewUser` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |
| `cart_id` | `PlaceOrderBodyModel` | `cartId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |

## storeBannersUri
- **Endpoint:** `/api/v1/banners/`
- **Method:** `GET`
- **Models:** `AddressModel`, `CartSuggestItemModel`, `ItemModel`, `ModuleModel`, `RecommendedItemModel`, `Store`, `StoreBannerModel`, `StoreModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `created_by` | `StoreBannerModel` | `createdBy` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_banner_model.dart` |
| `pos_system` | `StoreModel` | `posSystem` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `attributes` | `StoreModel` | `attributes` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `tax_type` | `StoreModel` | `taxType` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `unit_id` | `StoreModel` | `unitId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `recommended` | `StoreModel` | `recommended` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `maximum_cart_quantity` | `StoreModel` | `maximumCartQuantity` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `is_approved` | `StoreModel` | `isApproved` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `expiry_date` | `StoreModel` | `expiryDate` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `total_package_renewed` | `StoreModel` | `totalPackageRenewed` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |

## recommendedItemsUri
- **Endpoint:** `/api/v1/items/recommended?filter=`
- **Method:** `GET`
- **Models:** `BasicMedicineModel`, `CommonConditionModel`, `Item`, `ItemModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `products_count` | `BasicMedicineModel` | `productsCount` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/item/domain/models/basic_medicine_model.dart` |
| `childes_count` | `BasicMedicineModel` | `childesCount` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/item/domain/models/basic_medicine_model.dart` |

## visitAgainStoreUri
- **Endpoint:** `/api/v1/customer/visit-again`
- **Method:** `GET`
- **Models:** `AddressModel`, `CartSuggestItemModel`, `ItemModel`, `ModuleModel`, `RecommendedItemModel`, `Store`, `StoreBannerModel`, `StoreModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `created_by` | `StoreBannerModel` | `createdBy` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_banner_model.dart` |
| `pos_system` | `StoreModel` | `posSystem` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `attributes` | `StoreModel` | `attributes` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `tax_type` | `StoreModel` | `taxType` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `unit_id` | `StoreModel` | `unitId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `recommended` | `StoreModel` | `recommended` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `maximum_cart_quantity` | `StoreModel` | `maximumCartQuantity` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `is_approved` | `StoreModel` | `isApproved` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `expiry_date` | `StoreModel` | `expiryDate` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `total_package_renewed` | `StoreModel` | `totalPackageRenewed` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |

## discountedItemsUri
- **Endpoint:** `/api/v1/items/discounted`
- **Method:** `GET`
- **Models:** `BasicMedicineModel`, `CommonConditionModel`, `Item`, `ItemModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `products_count` | `BasicMedicineModel` | `productsCount` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/item/domain/models/basic_medicine_model.dart` |
| `childes_count` | `BasicMedicineModel` | `childesCount` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/item/domain/models/basic_medicine_model.dart` |

## parcelOtherBannerUri
- **Endpoint:** `/api/v1/other-banners`
- **Method:** `GET`
- **Models:** `BannerModel`, `ParcelOtherBannerModel`, `PromotionalBanner`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `promotional_banner_url` | `ParcelOtherBannerModel` | `promotionalBannerUrl` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/banner/domain/models/others_banner_model.dart` |
| `promotional_banner_s3_url` | `ParcelOtherBannerModel` | `promotionalBanners3Url` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/banner/domain/models/others_banner_model.dart` |
| `basic_section_nearby_full_url` | `PromotionalBanner` | `basicSectionNearbyFullUrl` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/banner/domain/models/promotional_banner_model.dart` |

## whyChooseUri
- **Endpoint:** `/api/v1/other-banners/why-choose`
- **Method:** `GET`
- **Models:** `Data`, `ParcelCategoryModel`, `ParcelInstructionModel`, `VideoContentModel`, `WhyChooseModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `section_title` | `VideoContentModel` | `sectionTitle` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/video_content_model.dart` |
| `why_choose_url` | `WhyChooseModel` | `whyChooseUrl` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/why_choose_model.dart` |
| `why_choose_s3_url` | `WhyChooseModel` | `whyChooses3Url` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/why_choose_model.dart` |

## videoContentUri
- **Endpoint:** `/api/v1/other-banners/video-content`
- **Method:** `GET`
- **Models:** `Data`, `ParcelCategoryModel`, `ParcelInstructionModel`, `VideoContentModel`, `WhyChooseModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `section_title` | `VideoContentModel` | `sectionTitle` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/video_content_model.dart` |
| `why_choose_url` | `WhyChooseModel` | `whyChooseUrl` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/why_choose_model.dart` |
| `why_choose_s3_url` | `WhyChooseModel` | `whyChooses3Url` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/why_choose_model.dart` |

## promotionalBannerUri
- **Endpoint:** `/api/v1/other-banners`
- **Method:** `GET`
- **Models:** `BannerModel`, `ParcelOtherBannerModel`, `PromotionalBanner`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `promotional_banner_url` | `ParcelOtherBannerModel` | `promotionalBannerUrl` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/banner/domain/models/others_banner_model.dart` |
| `promotional_banner_s3_url` | `ParcelOtherBannerModel` | `promotionalBanners3Url` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/banner/domain/models/others_banner_model.dart` |
| `basic_section_nearby_full_url` | `PromotionalBanner` | `basicSectionNearbyFullUrl` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/banner/domain/models/promotional_banner_model.dart` |

## basicMedicineUri
- **Endpoint:** `/api/v1/items/basic`
- **Method:** `GET`
- **Models:** `BasicMedicineModel`, `CommonConditionModel`, `Item`, `ItemModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `products_count` | `BasicMedicineModel` | `productsCount` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/item/domain/models/basic_medicine_model.dart` |
| `childes_count` | `BasicMedicineModel` | `childesCount` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/item/domain/models/basic_medicine_model.dart` |

## commonConditionUri
- **Endpoint:** `/api/v1/common-condition`
- **Method:** `GET`
- **Models:** `BasicMedicineModel`, `CommonConditionModel`, `Item`, `ItemModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `products_count` | `BasicMedicineModel` | `productsCount` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/item/domain/models/basic_medicine_model.dart` |
| `childes_count` | `BasicMedicineModel` | `childesCount` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/item/domain/models/basic_medicine_model.dart` |

## conditionWiseItemUri
- **Endpoint:** `/api/v1/common-condition/items/`
- **Method:** `GET`
- **Models:** `BasicMedicineModel`, `CommonConditionModel`, `Item`, `ItemModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `products_count` | `BasicMedicineModel` | `productsCount` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/item/domain/models/basic_medicine_model.dart` |
| `childes_count` | `BasicMedicineModel` | `childesCount` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/item/domain/models/basic_medicine_model.dart` |

## flashSaleUri
- **Endpoint:** `/api/v1/flash-sales`
- **Method:** `GET`
- **Models:** `FlashSaleModel`, `ProductFlashSale`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `is_publish` | `FlashSaleModel` | `isPublish` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/flash_sale/domain/models/flash_sale_model.dart` |
| `admin_discount_percentage` | `FlashSaleModel` | `adminDiscountPercentage` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/flash_sale/domain/models/flash_sale_model.dart` |
| `vendor_discount_percentage` | `FlashSaleModel` | `vendorDiscountPercentage` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/flash_sale/domain/models/flash_sale_model.dart` |

## flashSaleProductsUri
- **Endpoint:** `/api/v1/flash-sales/items`
- **Method:** `GET`
- **Models:** `FlashSaleModel`, `ProductFlashSale`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `is_publish` | `FlashSaleModel` | `isPublish` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/flash_sale/domain/models/flash_sale_model.dart` |
| `admin_discount_percentage` | `FlashSaleModel` | `adminDiscountPercentage` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/flash_sale/domain/models/flash_sale_model.dart` |
| `vendor_discount_percentage` | `FlashSaleModel` | `vendorDiscountPercentage` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/flash_sale/domain/models/flash_sale_model.dart` |

## featuredCategoriesItemsUri
- **Endpoint:** `/api/v1/categories/featured/items`
- **Method:** `GET`
- **Models:** `BasicMedicineModel`, `CommonConditionModel`, `Item`, `ItemModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `products_count` | `BasicMedicineModel` | `productsCount` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/item/domain/models/basic_medicine_model.dart` |
| `childes_count` | `BasicMedicineModel` | `childesCount` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/item/domain/models/basic_medicine_model.dart` |

## recommendedStoreUri
- **Endpoint:** `/api/v1/stores/recommended`
- **Method:** `GET`
- **Models:** `AddressModel`, `CartSuggestItemModel`, `ItemModel`, `ModuleModel`, `RecommendedItemModel`, `Store`, `StoreBannerModel`, `StoreModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `created_by` | `StoreBannerModel` | `createdBy` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_banner_model.dart` |
| `pos_system` | `StoreModel` | `posSystem` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `attributes` | `StoreModel` | `attributes` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `tax_type` | `StoreModel` | `taxType` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `unit_id` | `StoreModel` | `unitId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `recommended` | `StoreModel` | `recommended` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `maximum_cart_quantity` | `StoreModel` | `maximumCartQuantity` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `is_approved` | `StoreModel` | `isApproved` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `expiry_date` | `StoreModel` | `expiryDate` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |
| `total_package_renewed` | `StoreModel` | `totalPackageRenewed` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/store/domain/models/store_model.dart` |

## parcelInstructionUri
- **Endpoint:** `/api/v1/customer/order/parcel-instructions`
- **Method:** `GET`
- **Models:** `Data`, `ParcelCategoryModel`, `ParcelInstructionModel`, `VideoContentModel`, `WhyChooseModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `section_title` | `VideoContentModel` | `sectionTitle` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/video_content_model.dart` |
| `why_choose_url` | `WhyChooseModel` | `whyChooseUrl` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/why_choose_model.dart` |
| `why_choose_s3_url` | `WhyChooseModel` | `whyChooses3Url` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/parcel/domain/models/why_choose_model.dart` |

## cashBackOfferListUri
- **Endpoint:** `/api/v1/cashback/list`
- **Method:** `GET`
- **Models:** `CashBackModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `same_user_limit` | `CashBackModel` | `sameUserLimit` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/home/domain/models/cashback_model.dart` |
| `total_used` | `CashBackModel` | `totalUsed` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/home/domain/models/cashback_model.dart` |

## getCashBackAmountUri
- **Endpoint:** `/api/v1/cashback/getCashback`
- **Method:** `GET`
- **Models:** `CashBackModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `same_user_limit` | `CashBackModel` | `sameUserLimit` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/home/domain/models/cashback_model.dart` |
| `total_used` | `CashBackModel` | `totalUsed` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/home/domain/models/cashback_model.dart` |

## advertisementListUri
- **Endpoint:** `/api/v1/advertisement/list`
- **Method:** `GET`
- **Models:** `AdvertisementModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `pause_note` | `AdvertisementModel` | `pauseNote` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/home/domain/models/advertisement_model.dart` |
| `cover_image` | `AdvertisementModel` | `coverImage` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/home/domain/models/advertisement_model.dart` |
| `profile_image` | `AdvertisementModel` | `profileImage` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/home/domain/models/advertisement_model.dart` |
| `video_attachment` | `AdvertisementModel` | `videoAttachment` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/home/domain/models/advertisement_model.dart` |
| `created_by_id` | `AdvertisementModel` | `createdById` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/home/domain/models/advertisement_model.dart` |
| `created_by_type` | `AdvertisementModel` | `createdByType` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/home/domain/models/advertisement_model.dart` |
| `is_updated` | `AdvertisementModel` | `isUpdated` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/home/domain/models/advertisement_model.dart` |
| `cancellation_note` | `AdvertisementModel` | `cancellationNote` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/home/domain/models/advertisement_model.dart` |

## personalInformationUri
- **Endpoint:** `/api/v1/auth/update-info`
- **Method:** `POST`
- **Models:** `AddressModel`, `ResponseModel`, `SignUpBodyModel`, `SocialLogInBody`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `unique_id` | `SocialLogInBody` | `uniqueId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/social_log_in_body.dart` |

## removeCustomerByPhoneUri
- **Endpoint:** `/api/v1/remove-customer-by-phone`
- **Method:** `POST`
- **Models:** `AddressModel`, `ResponseModel`, `SignUpBodyModel`, `SocialLogInBody`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `unique_id` | `SocialLogInBody` | `uniqueId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/social_log_in_body.dart` |

## businessPlanUri
- **Endpoint:** `/api/v1/vendor/business_plan`
- **Method:** `POST`
- **Models:** `BusinessPlanBody`, `PackageModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `payment_gateway` | `BusinessPlanBody` | `paymentGateway` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/business/domain/models/business_plan_body.dart` |
| `payment_platform` | `BusinessPlanBody` | `paymentPlatform` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/business/domain/models/business_plan_body.dart` |
| `default` | `PackageModel` | `def` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/business/domain/models/package_model.dart` |

## businessPlanPaymentUri
- **Endpoint:** `/api/v1/vendor/subscription/payment/api`
- **Method:** `POST`
- **Models:** `BusinessPlanBody`, `PackageModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `payment_gateway` | `BusinessPlanBody` | `paymentGateway` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/business/domain/models/business_plan_body.dart` |
| `payment_platform` | `BusinessPlanBody` | `paymentPlatform` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/business/domain/models/business_plan_body.dart` |
| `default` | `PackageModel` | `def` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/business/domain/models/package_model.dart` |

## storePackagesUri
- **Endpoint:** `/api/v1/vendor/package-view`
- **Method:** `GET`
- **Models:** `BusinessPlanBody`, `PackageModel`, `StoreBodyModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `payment_gateway` | `BusinessPlanBody` | `paymentGateway` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/business/domain/models/business_plan_body.dart` |
| `payment_platform` | `BusinessPlanBody` | `paymentPlatform` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/business/domain/models/business_plan_body.dart` |
| `default` | `PackageModel` | `def` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/business/domain/models/package_model.dart` |
| `translation` | `StoreBodyModel` | `translation` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `min_delivery_time` | `StoreBodyModel` | `minDeliveryTime` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `max_delivery_time` | `StoreBodyModel` | `maxDeliveryTime` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `iban` | `StoreBodyModel` | `iban` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `delivery_time_type` | `StoreBodyModel` | `deliveryTimeType` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `pickup_zone_id` | `StoreBodyModel` | `pickUpZoneIds` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `national_address` | `StoreBodyModel` | `nationalAddress` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `cr_number` | `StoreBodyModel` | `crNumber` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `organisation_id_number` | `StoreBodyModel` | `organisationId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `vat_included` | `StoreBodyModel` | `isVatIncluded` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `management_contact_no` | `StoreBodyModel` | `mgmtContact` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `management_email` | `StoreBodyModel` | `mgmtEmail` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `management_contact_no_marketing` | `StoreBodyModel` | `mgmtContactMarketing` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `management_email_marketing` | `StoreBodyModel` | `mgmtEmailMarketing` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `number_of_branches` | `StoreBodyModel` | `numberOfBranches` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `branch_name` | `StoreBodyModel` | `branchName` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `branch_google_map_location` | `StoreBodyModel` | `branchLocation` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `branch_coordinates` | `StoreBodyModel` | `branchCoordinates` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `branch_contact` | `StoreBodyModel` | `branchContact` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `bank_name` | `StoreBodyModel` | `bankName` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `beneficiary_name` | `StoreBodyModel` | `beneficiaryName` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `accounting_finance_email` | `StoreBodyModel` | `accountingEmail` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `owner_contact_email` | `StoreBodyModel` | `ownerContactEmail` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `manager_name` | `StoreBodyModel` | `managerName` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `manager_contact_no` | `StoreBodyModel` | `managerContact` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `manager_contact_email` | `StoreBodyModel` | `managerEmail` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |
| `account_vat` | `StoreBodyModel` | `vatNumber` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/auth/domain/models/store_body_model.dart` |

## conversationListUri
- **Endpoint:** `/api/v1/customer/message/list`
- **Method:** `GET`
- **Models:** `ConversationsModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `receiver_id` | `ConversationsModel` | `receiverId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/chat/domain/models/conversation_model.dart` |
| `last_message_id` | `ConversationsModel` | `lastMessageId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/chat/domain/models/conversation_model.dart` |

## searchConversationListUri
- **Endpoint:** `/api/v1/customer/message/search-list`
- **Method:** `GET`
- **Models:** `ConversationsModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `receiver_id` | `ConversationsModel` | `receiverId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/chat/domain/models/conversation_model.dart` |
| `last_message_id` | `ConversationsModel` | `lastMessageId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/chat/domain/models/conversation_model.dart` |

## messageListUri
- **Endpoint:** `/api/v1/customer/message/details`
- **Method:** `GET`
- **Models:** `ConversationsModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `receiver_id` | `ConversationsModel` | `receiverId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/chat/domain/models/conversation_model.dart` |
| `last_message_id` | `ConversationsModel` | `lastMessageId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/chat/domain/models/conversation_model.dart` |

## sendMessageUri
- **Endpoint:** `/api/v1/customer/message/send`
- **Method:** `POST (Multipart)`
- **Models:** `ConversationsModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `receiver_id` | `ConversationsModel` | `receiverId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/chat/domain/models/conversation_model.dart` |
| `last_message_id` | `ConversationsModel` | `lastMessageId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/chat/domain/models/conversation_model.dart` |

## getCartListUri
- **Endpoint:** `/api/v1/customer/cart/list`
- **Method:** `GET`
- **Models:** `CartModel`, `OnlineCart`, `OnlineCartModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `sender_zone_id` | `OnlineCart` | `senderZoneId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |
| `parcel_category_id` | `OnlineCart` | `parcelCategoryId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |
| `partial_payment` | `OnlineCart` | `partialPayment` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |
| `contact_person_email` | `OnlineCart` | `guestEmail` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |
| `create_new_user` | `OnlineCart` | `createNewUser` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |
| `cart_id` | `OnlineCart` | `cartId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |
| `item_type` | `OnlineCartModel` | `itemType` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/cart/domain/models/online_cart_model.dart` |

## removeAllCartUri
- **Endpoint:** `/api/v1/customer/cart/remove`
- **Method:** `DELETE`
- **Models:** `CartModel`, `OnlineCart`, `OnlineCartModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `sender_zone_id` | `OnlineCart` | `senderZoneId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |
| `parcel_category_id` | `OnlineCart` | `parcelCategoryId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |
| `partial_payment` | `OnlineCart` | `partialPayment` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |
| `contact_person_email` | `OnlineCart` | `guestEmail` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |
| `create_new_user` | `OnlineCart` | `createNewUser` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |
| `cart_id` | `OnlineCart` | `cartId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |
| `item_type` | `OnlineCartModel` | `itemType` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/cart/domain/models/online_cart_model.dart` |

## removeItemCartUri
- **Endpoint:** `/api/v1/customer/cart/remove-item`
- **Method:** `DELETE`
- **Models:** `CartModel`, `OnlineCart`, `OnlineCartModel`

| JSON Field Key | Dart Model | Dart Property | Status | Reason |
|---|---|---|---|---|
| `sender_zone_id` | `OnlineCart` | `senderZoneId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |
| `parcel_category_id` | `OnlineCart` | `parcelCategoryId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |
| `partial_payment` | `OnlineCart` | `partialPayment` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |
| `contact_person_email` | `OnlineCart` | `guestEmail` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |
| `create_new_user` | `OnlineCart` | `createNewUser` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |
| `cart_id` | `OnlineCart` | `cartId` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/checkout/domain/models/place_order_body_model.dart` |
| `item_type` | `OnlineCartModel` | `itemType` | SAFE TO REMOVE | Zero references found in `lib/` outside `lib/features/cart/domain/models/online_cart_model.dart` |

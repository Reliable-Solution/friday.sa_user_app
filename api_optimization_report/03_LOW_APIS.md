# 03. Low Priority APIs

APIs with < 10 parsed fields and < 3 verified unused fields.

## searchItemUri

**API Name:** `searchItemUri`
**Endpoint:** `/api/v1/items/details/`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/items/details/` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## subCategoryUri

**API Name:** `subCategoryUri`
**Endpoint:** `/api/v1/categories/childes/`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/categories/childes/` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## messageUri

**API Name:** `messageUri`
**Endpoint:** `/api/v1/customer/message/get`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/customer/message/get` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## forgetPasswordUri

**API Name:** `forgetPasswordUri`
**Endpoint:** `/api/v1/auth/forgot-password`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/auth/forgot-password` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## resetPasswordUri

**API Name:** `resetPasswordUri`
**Endpoint:** `/api/v1/auth/reset-password`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/auth/reset-password` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## checkEmailUri

**API Name:** `checkEmailUri`
**Endpoint:** `/api/v1/auth/check-email`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/auth/check-email` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## verifyEmailUri

**API Name:** `verifyEmailUri`
**Endpoint:** `/api/v1/auth/verify-email`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/auth/verify-email` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## setMenuUri

**API Name:** `setMenuUri`
**Endpoint:** `/api/v1/items/set-menu`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/items/set-menu` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## wishListGetUri

**API Name:** `wishListGetUri`
**Endpoint:** `/api/v1/customer/wish-list`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## addWishListUri

**API Name:** `addWishListUri`
**Endpoint:** `/api/v1/customer/wish-list/add?`
**HTTP Method:** `POST`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## removeWishListUri

**API Name:** `removeWishListUri`
**Endpoint:** `/api/v1/customer/wish-list/remove?`
**HTTP Method:** `DELETE`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## notificationUri

**API Name:** `notificationUri`
**Endpoint:** `/api/v1/customer/notifications`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 8 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`NotificationModel` — 185 references)
- `data` (`NotificationModel` — 34 references)
- `created_at` (`NotificationModel` — 48 references)
- `updated_at` (`NotificationModel` — 38 references)
- `image_full_url` (`NotificationModel` — 80 references)
- `title` (`NotificationModel` — 72 references)
- `description` (`NotificationModel` — 35 references)
- `type` (`NotificationModel` — 43 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## lastLocationUri

**API Name:** `lastLocationUri`
**Endpoint:** `/api/v1/delivery-man/last-location?order_id=`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/delivery-man/last-location?order_id=` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## socialRegisterUri

**API Name:** `socialRegisterUri`
**Endpoint:** `/api/v1/auth/social-register`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/auth/social-register` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## aboutUsUri

**API Name:** `aboutUsUri`
**Endpoint:** `/api/v1/about-us`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/about-us` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## privacyPolicyUri

**API Name:** `privacyPolicyUri`
**Endpoint:** `/api/v1/privacy-policy`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/privacy-policy` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## termsAndConditionUri

**API Name:** `termsAndConditionUri`
**Endpoint:** `/api/v1/terms-and-conditions`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## cancellationUri

**API Name:** `cancellationUri`
**Endpoint:** `/api/v1/cancelation`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/cancelation` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## refundUri

**API Name:** `refundUri`
**Endpoint:** `/api/v1/refund-policy`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/refund-policy` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## shippingPolicyUri

**API Name:** `shippingPolicyUri`
**Endpoint:** `/api/v1/shipping-policy`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/shipping-policy` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## directionUri

**API Name:** `directionUri`
**Endpoint:** `/api/v1/config/direction-api`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/config/direction-api` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## vehicleListUri

**API Name:** `vehicleListUri`
**Endpoint:** `/api/v1/vehicles/list`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/vehicles/list` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## topRatedVehiclesListUri

**API Name:** `topRatedVehiclesListUri`
**Endpoint:** `/api/v1/vehicles/top-rated/list`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/vehicles/top-rated/list` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## bandListUri

**API Name:** `bandListUri`
**Endpoint:** `/api/v1/vehicles/brand/list`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/vehicles/brand/list` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## tripPlaceUri

**API Name:** `tripPlaceUri`
**Endpoint:** `/api/v1/trip/place`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/trip/place` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## runningTripUri

**API Name:** `runningTripUri`
**Endpoint:** `/api/v1/trip/list`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/trip/list` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## addCartUri

**API Name:** `addCartUri`
**Endpoint:** `/api/v1/customer/cart/add`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/customer/cart/add` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## updateCartUri

**API Name:** `updateCartUri`
**Endpoint:** `/api/v1/customer/cart/update`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/customer/cart/update` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## getTopRatedCarsUri

**API Name:** `getTopRatedCarsUri`
**Endpoint:** `/api/v1/rental/vehicle/top-rated`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/rental/vehicle/top-rated` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## getTaxiBannerUri

**API Name:** `getTaxiBannerUri`
**Endpoint:** `/api/v1/rental/banners`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/rental/banners` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## getTaxiCouponUri

**API Name:** `getTaxiCouponUri`
**Endpoint:** `/api/v1/rental/coupon/list`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/rental/coupon/list` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## getVehicleDetailsUri

**API Name:** `getVehicleDetailsUri`
**Endpoint:** `/api/v1/rental/vehicle/get-vehicle-details`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/rental/vehicle/get-vehicle-details` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## getVehicleCategoriesUri

**API Name:** `getVehicleCategoriesUri`
**Endpoint:** `/api/v1/rental/vehicle/category-list`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/rental/vehicle/category-list` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## getSelectVehiclesUri

**API Name:** `getSelectVehiclesUri`
**Endpoint:** `/api/v1/rental/vehicle/search/`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/rental/vehicle/search/` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## getSearchVehicleSuggestionUri

**API Name:** `getSearchVehicleSuggestionUri`
**Endpoint:** `/api/v1/rental/vehicle/search/suggestion`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/rental/vehicle/search/suggestion` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## addToCarCartUri

**API Name:** `addToCarCartUri`
**Endpoint:** `/api/v1/rental/user/cart/add-to-cart`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/rental/user/cart/add-to-cart` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## updateCarCartUri

**API Name:** `updateCarCartUri`
**Endpoint:** `/api/v1/rental/user/cart/update-cart`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/rental/user/cart/update-cart` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## removeCarCartUri

**API Name:** `removeCarCartUri`
**Endpoint:** `/api/v1/rental/user/cart/remove-vehicle`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/rental/user/cart/remove-vehicle` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## getCarCartListUri

**API Name:** `getCarCartListUri`
**Endpoint:** `/api/v1/rental/user/cart/get-cart`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/rental/user/cart/get-cart` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## tripBookingUri

**API Name:** `tripBookingUri`
**Endpoint:** `/api/v1/rental/user/trip/trip-booking`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/rental/user/trip/trip-booking` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## tripUpdateUserDataUri

**API Name:** `tripUpdateUserDataUri`
**Endpoint:** `/api/v1/rental/user/cart/update-user-data`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/rental/user/cart/update-user-data` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## removeAllCarCartUri

**API Name:** `removeAllCarCartUri`
**Endpoint:** `/api/v1/rental/user/cart/remove-cart`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/rental/user/cart/remove-cart` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## removeMultipleCarCartUri

**API Name:** `removeMultipleCarCartUri`
**Endpoint:** `/api/v1/rental/user/cart/remove-multiple-cart`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/rental/user/cart/remove-multiple-cart` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## tripListUri

**API Name:** `tripListUri`
**Endpoint:** `/api/v1/rental/user/trip/get-trip-list`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/rental/user/trip/get-trip-list` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## tripDetailsUri

**API Name:** `tripDetailsUri`
**Endpoint:** `/api/v1/rental/user/trip/get-trip-details`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/rental/user/trip/get-trip-details` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## tripCancelUri

**API Name:** `tripCancelUri`
**Endpoint:** `/api/v1/rental/user/trip/cancel-trip`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/rental/user/trip/cancel-trip` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## getProviderDetailsUri

**API Name:** `getProviderDetailsUri`
**Endpoint:** `/api/v1/rental/provider/get-provider-details`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/rental/provider/get-provider-details` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## getProviderVehicleListUri

**API Name:** `getProviderVehicleListUri`
**Endpoint:** `/api/v1/rental/vehicle/get-provider-vehicles`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/rental/vehicle/get-provider-vehicles` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## getProviderVehicleCategoryListUri

**API Name:** `getProviderVehicleCategoryListUri`
**Endpoint:** `/api/v1/rental/vehicle/category-list`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/rental/vehicle/category-list` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## tripPaymentUri

**API Name:** `tripPaymentUri`
**Endpoint:** `/api/v1/rental/user/trip/payment`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/rental/user/trip/payment` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## addTaxiWishListUri

**API Name:** `addTaxiWishListUri`
**Endpoint:** `/api/v1/rental/user/wish-list/add`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/rental/user/wish-list/add` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## removeTaxiWishListUri

**API Name:** `removeTaxiWishListUri`
**Endpoint:** `/api/v1/rental/user/wish-list/remove`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/rental/user/wish-list/remove` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## getTaxiWishListUri

**API Name:** `getTaxiWishListUri`
**Endpoint:** `/api/v1/rental/user/wish-list`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/rental/user/wish-list` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## getTaxiBrandListUri

**API Name:** `getTaxiBrandListUri`
**Endpoint:** `/api/v1/rental/vehicle/brand-list`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/rental/vehicle/brand-list` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## getTaxiProviderReviewUri

**API Name:** `getTaxiProviderReviewUri`
**Endpoint:** `/api/v1/rental/provider/get-provider-reviews`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/rental/provider/get-provider-reviews` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## addTaxiReviewUri

**API Name:** `addTaxiReviewUri`
**Endpoint:** `/api/v1/rental/user/review/add`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/rental/user/review/add` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## getPopularTaxiSuggestionUri

**API Name:** `getPopularTaxiSuggestionUri`
**Endpoint:** `/api/v1/rental/vehicle/popular-suggestion/`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/rental/vehicle/popular-suggestion/` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## getProviderBannerUri

**API Name:** `getProviderBannerUri`
**Endpoint:** `/api/v1/rental/banners`
**HTTP Method:** `UNKNOWN / INDIRECT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 0 fields).

### 1. REQUIRED FIELDS – KEEP
- *None parsed via standard `fromJson` model (or action-only endpoint).*

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- Endpoint `/api/v1/rental/banners` was not directly matched in `lib/features/**/repositories/`; verify if called via services/controllers or deprecated.

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

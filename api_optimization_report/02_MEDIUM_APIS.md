# 02. Medium Priority APIs

APIs with 10–29 parsed fields or 3–9 verified unused fields.

## bannerUri

**API Name:** `bannerUri`
**Endpoint:** `/api/v1/banners`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 19 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`BannerModel` — 185 references)
- `title` (`BannerModel` — 72 references)
- `type` (`BannerModel` — 43 references)
- `image_full_url` (`BannerModel` — 80 references)
- `link` (`BannerModel` — 3 references)
- `store` (`BannerModel` — 47 references)
- `item` (`BannerModel` — 42 references)
- `id` (`ParcelOtherBannerModel` — 185 references)
- `module_id` (`ParcelOtherBannerModel` — 45 references)
- `key` (`ParcelOtherBannerModel` — 427 references)
- `value_full_url` (`ParcelOtherBannerModel` — 80 references)
- `type` (`ParcelOtherBannerModel` — 43 references)
- `status` (`ParcelOtherBannerModel` — 42 references)
- `created_at` (`ParcelOtherBannerModel` — 48 references)
- `updated_at` (`ParcelOtherBannerModel` — 38 references)
- `bottom_section_banner_full_url` (`PromotionalBanner` — 2 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `promotional_banner_url` (`ParcelOtherBannerModel.promotionalBannerUrl`)
- `promotional_banner_s3_url` (`ParcelOtherBannerModel.promotionalBanners3Url`)
- `basic_section_nearby_full_url` (`PromotionalBanner.basicSectionNearbyFullUrl`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 3 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 3/19 fields (15.8%). Exact byte reduction requires live response measurement.

---

## verifyTokenUri

**API Name:** `verifyTokenUri`
**Endpoint:** `/api/v1/auth/verify-token`
**HTTP Method:** `POST`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 16 fields).

### 1. REQUIRED FIELDS – KEEP
- `token` (`AuthResponseModel` — 17 references)
- `is_phone_verified` (`AuthResponseModel` — 7 references)
- `is_email_verified` (`AuthResponseModel` — 6 references)
- `is_personal_info` (`AuthResponseModel` — 8 references)
- `is_exist_user` (`AuthResponseModel` — 6 references)
- `login_type` (`AuthResponseModel` — 6 references)
- `email` (`AuthResponseModel` — 35 references)
- `id` (`AuthResponseModel` — 185 references)
- `name` (`AuthResponseModel` — 124 references)
- `image` (`AuthResponseModel` — 20 references)
- `phone` (`VerificationDataModel` — 45 references)
- `email` (`VerificationDataModel` — 35 references)
- `otp` (`VerificationDataModel` — 13 references)
- `login_type` (`VerificationDataModel` — 6 references)
- `guest_id` (`VerificationDataModel` — 10 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `verification_type` (`VerificationDataModel.verificationType`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 1 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 1/16 fields (6.2%). Exact byte reduction requires live response measurement.

---

## verifyPhoneUri

**API Name:** `verifyPhoneUri`
**Endpoint:** `/api/v1/auth/verify-phone`
**HTTP Method:** `POST`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 16 fields).

### 1. REQUIRED FIELDS – KEEP
- `token` (`AuthResponseModel` — 17 references)
- `is_phone_verified` (`AuthResponseModel` — 7 references)
- `is_email_verified` (`AuthResponseModel` — 6 references)
- `is_personal_info` (`AuthResponseModel` — 8 references)
- `is_exist_user` (`AuthResponseModel` — 6 references)
- `login_type` (`AuthResponseModel` — 6 references)
- `email` (`AuthResponseModel` — 35 references)
- `id` (`AuthResponseModel` — 185 references)
- `name` (`AuthResponseModel` — 124 references)
- `image` (`AuthResponseModel` — 20 references)
- `phone` (`VerificationDataModel` — 45 references)
- `email` (`VerificationDataModel` — 35 references)
- `otp` (`VerificationDataModel` — 13 references)
- `login_type` (`VerificationDataModel` — 6 references)
- `guest_id` (`VerificationDataModel` — 10 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `verification_type` (`VerificationDataModel.verificationType`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 1 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 1/16 fields (6.2%). Exact byte reduction requires live response measurement.

---

## addressListUri

**API Name:** `addressListUri`
**Endpoint:** `/api/v1/customer/address/list`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 15 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`AddressModel` — 185 references)
- `address_type` (`AddressModel` — 16 references)
- `contact_person_number` (`AddressModel` — 16 references)
- `address` (`AddressModel` — 44 references)
- `additional_address` (`AddressModel` — 3 references)
- `latitude` (`AddressModel` — 47 references)
- `longitude` (`AddressModel` — 47 references)
- `zone_ids` (`AddressModel` — 30 references)
- `_method` (`AddressModel` — 5 references)
- `contact_person_name` (`AddressModel` — 14 references)
- `road` (`AddressModel` — 9 references)
- `house` (`AddressModel` — 11 references)
- `floor` (`AddressModel` — 15 references)
- `area_ids` (`AddressModel` — 6 references)
- `contact_person_email` (`AddressModel` — 33 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## removeAddressUri

**API Name:** `removeAddressUri`
**Endpoint:** `/api/v1/customer/address/delete?address_id=`
**HTTP Method:** `POST`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 15 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`AddressModel` — 185 references)
- `address_type` (`AddressModel` — 16 references)
- `contact_person_number` (`AddressModel` — 16 references)
- `address` (`AddressModel` — 44 references)
- `additional_address` (`AddressModel` — 3 references)
- `latitude` (`AddressModel` — 47 references)
- `longitude` (`AddressModel` — 47 references)
- `zone_ids` (`AddressModel` — 30 references)
- `_method` (`AddressModel` — 5 references)
- `contact_person_name` (`AddressModel` — 14 references)
- `road` (`AddressModel` — 9 references)
- `house` (`AddressModel` — 11 references)
- `floor` (`AddressModel` — 15 references)
- `area_ids` (`AddressModel` — 6 references)
- `contact_person_email` (`AddressModel` — 33 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## addAddressUri

**API Name:** `addAddressUri`
**Endpoint:** `/api/v1/customer/address/add`
**HTTP Method:** `POST`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 15 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`AddressModel` — 185 references)
- `address_type` (`AddressModel` — 16 references)
- `contact_person_number` (`AddressModel` — 16 references)
- `address` (`AddressModel` — 44 references)
- `additional_address` (`AddressModel` — 3 references)
- `latitude` (`AddressModel` — 47 references)
- `longitude` (`AddressModel` — 47 references)
- `zone_ids` (`AddressModel` — 30 references)
- `_method` (`AddressModel` — 5 references)
- `contact_person_name` (`AddressModel` — 14 references)
- `road` (`AddressModel` — 9 references)
- `house` (`AddressModel` — 11 references)
- `floor` (`AddressModel` — 15 references)
- `area_ids` (`AddressModel` — 6 references)
- `contact_person_email` (`AddressModel` — 33 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## updateAddressUri

**API Name:** `updateAddressUri`
**Endpoint:** `/api/v1/customer/address/update/`
**HTTP Method:** `PUT`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 15 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`AddressModel` — 185 references)
- `address_type` (`AddressModel` — 16 references)
- `contact_person_number` (`AddressModel` — 16 references)
- `address` (`AddressModel` — 44 references)
- `additional_address` (`AddressModel` — 3 references)
- `latitude` (`AddressModel` — 47 references)
- `longitude` (`AddressModel` — 47 references)
- `zone_ids` (`AddressModel` — 30 references)
- `_method` (`AddressModel` — 5 references)
- `contact_person_name` (`AddressModel` — 14 references)
- `road` (`AddressModel` — 9 references)
- `house` (`AddressModel` — 11 references)
- `floor` (`AddressModel` — 15 references)
- `area_ids` (`AddressModel` — 6 references)
- `contact_person_email` (`AddressModel` — 33 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## couponUri

**API Name:** `couponUri`
**Endpoint:** `/api/v1/coupon/list`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 18 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`CouponModel` — 185 references)
- `title` (`CouponModel` — 72 references)
- `code` (`CouponModel` — 17 references)
- `start_date` (`CouponModel` — 7 references)
- `expire_date` (`CouponModel` — 1 references)
- `min_purchase` (`CouponModel` — 10 references)
- `max_discount` (`CouponModel` — 5 references)
- `discount` (`CouponModel` — 44 references)
- `discount_type` (`CouponModel` — 40 references)
- `coupon_type` (`CouponModel` — 6 references)
- `limit` (`CouponModel` — 13 references)
- `data` (`CouponModel` — 34 references)
- `store_id` (`CouponModel` — 39 references)
- `created_at` (`CouponModel` — 48 references)
- `updated_at` (`CouponModel` — 38 references)
- `name` (`CouponModel` — 124 references)
- `logo` (`CouponModel` — 11 references)
- `logo_full_url` (`CouponModel` — 25 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## couponApplyUri

**API Name:** `couponApplyUri`
**Endpoint:** `/api/v1/coupon/apply?code=`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 18 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`CouponModel` — 185 references)
- `title` (`CouponModel` — 72 references)
- `code` (`CouponModel` — 17 references)
- `start_date` (`CouponModel` — 7 references)
- `expire_date` (`CouponModel` — 1 references)
- `min_purchase` (`CouponModel` — 10 references)
- `max_discount` (`CouponModel` — 5 references)
- `discount` (`CouponModel` — 44 references)
- `discount_type` (`CouponModel` — 40 references)
- `coupon_type` (`CouponModel` — 6 references)
- `limit` (`CouponModel` — 13 references)
- `data` (`CouponModel` — 34 references)
- `store_id` (`CouponModel` — 39 references)
- `created_at` (`CouponModel` — 48 references)
- `updated_at` (`CouponModel` — 38 references)
- `name` (`CouponModel` — 124 references)
- `logo` (`CouponModel` — 11 references)
- `logo_full_url` (`CouponModel` — 25 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## reviewUri

**API Name:** `reviewUri`
**Endpoint:** `/api/v1/items/reviews/submit`
**HTTP Method:** `POST`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 16 fields).

### 1. REQUIRED FIELDS – KEEP
- `comment` (`ReviewBodyModel` — 3 references)
- `order_id` (`ReviewBodyModel` — 23 references)
- `rating` (`ReviewBodyModel` — 6 references)
- `id` (`ReviewModel` — 185 references)
- `comment` (`ReviewModel` — 2 references)
- `rating` (`ReviewModel` — 5 references)
- `item_name` (`ReviewModel` — 3 references)
- `item_image_full_url` (`ReviewModel` — 2 references)
- `customer_name` (`ReviewModel` — 2 references)
- `created_at` (`ReviewModel` — 48 references)
- `updated_at` (`ReviewModel` — 38 references)
- `reply` (`ReviewModel` — 1 references)
- `item` (`ReviewModel` — 42 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `item_id` (`ReviewBodyModel.productId`)
- `delivery_man_id` (`ReviewBodyModel.deliveryManId`)
- `attachment` (`ReviewBodyModel.fileUpload`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 3 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 3/16 fields (18.8%). Exact byte reduction requires live response measurement.

---

## deliveryManReviewUri

**API Name:** `deliveryManReviewUri`
**Endpoint:** `/api/v1/delivery-man/reviews/submit`
**HTTP Method:** `POST`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 16 fields).

### 1. REQUIRED FIELDS – KEEP
- `comment` (`ReviewBodyModel` — 3 references)
- `order_id` (`ReviewBodyModel` — 23 references)
- `rating` (`ReviewBodyModel` — 6 references)
- `id` (`ReviewModel` — 185 references)
- `comment` (`ReviewModel` — 2 references)
- `rating` (`ReviewModel` — 5 references)
- `item_name` (`ReviewModel` — 3 references)
- `item_image_full_url` (`ReviewModel` — 2 references)
- `customer_name` (`ReviewModel` — 2 references)
- `created_at` (`ReviewModel` — 48 references)
- `updated_at` (`ReviewModel` — 38 references)
- `reply` (`ReviewModel` — 1 references)
- `item` (`ReviewModel` — 42 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `item_id` (`ReviewBodyModel.productId`)
- `delivery_man_id` (`ReviewBodyModel.deliveryManId`)
- `attachment` (`ReviewBodyModel.fileUpload`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 3 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 3/16 fields (18.8%). Exact byte reduction requires live response measurement.

---

## storeReviewUri

**API Name:** `storeReviewUri`
**Endpoint:** `/api/v1/stores/reviews`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 16 fields).

### 1. REQUIRED FIELDS – KEEP
- `comment` (`ReviewBodyModel` — 3 references)
- `order_id` (`ReviewBodyModel` — 23 references)
- `rating` (`ReviewBodyModel` — 6 references)
- `id` (`ReviewModel` — 185 references)
- `comment` (`ReviewModel` — 2 references)
- `rating` (`ReviewModel` — 5 references)
- `item_name` (`ReviewModel` — 3 references)
- `item_image_full_url` (`ReviewModel` — 2 references)
- `customer_name` (`ReviewModel` — 2 references)
- `created_at` (`ReviewModel` — 48 references)
- `updated_at` (`ReviewModel` — 38 references)
- `reply` (`ReviewModel` — 1 references)
- `item` (`ReviewModel` — 42 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `item_id` (`ReviewBodyModel.productId`)
- `delivery_man_id` (`ReviewBodyModel.deliveryManId`)
- `attachment` (`ReviewBodyModel.fileUpload`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 3 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 3/16 fields (18.8%). Exact byte reduction requires live response measurement.

---

## walletTransactionUri

**API Name:** `walletTransactionUri`
**Endpoint:** `/api/v1/customer/wallet/transactions`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 28 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`FundBonusModel` — 185 references)
- `title` (`FundBonusModel` — 72 references)
- `description` (`FundBonusModel` — 35 references)
- `bonus_type` (`FundBonusModel` — 2 references)
- `bonus_amount` (`FundBonusModel` — 2 references)
- `minimum_add_amount` (`FundBonusModel` — 2 references)
- `start_date` (`FundBonusModel` — 7 references)
- `end_date` (`FundBonusModel` — 9 references)
- `status` (`FundBonusModel` — 42 references)
- `created_at` (`FundBonusModel` — 48 references)
- `updated_at` (`FundBonusModel` — 38 references)
- `translationable_type` (`FundBonusModel` — 10 references)
- `translationable_id` (`FundBonusModel` — 10 references)
- `locale` (`FundBonusModel` — 35 references)
- `key` (`FundBonusModel` — 427 references)
- `value` (`FundBonusModel` — 36 references)
- `total_size` (`TransactionModel` — 33 references)
- `limit` (`TransactionModel` — 13 references)
- `offset` (`TransactionModel` — 48 references)
- `user_id` (`TransactionModel` — 8 references)
- `credit` (`TransactionModel` — 1 references)
- `debit` (`TransactionModel` — 1 references)
- `admin_bonus` (`TransactionModel` — 1 references)
- `transaction_type` (`TransactionModel` — 1 references)
- `reference` (`TransactionModel` — 3 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `maximum_bonus_amount` (`FundBonusModel.maximumBonusAmount`)
- `transaction_id` (`TransactionModel.transactionId`)
- `balance` (`TransactionModel.balance`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 3 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 3/28 fields (10.7%). Exact byte reduction requires live response measurement.

---

## loyaltyTransactionUri

**API Name:** `loyaltyTransactionUri`
**Endpoint:** `/api/v1/customer/loyalty-point/transactions`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 11 fields).

### 1. REQUIRED FIELDS – KEEP
- `total_size` (`TransactionModel` — 33 references)
- `limit` (`TransactionModel` — 13 references)
- `offset` (`TransactionModel` — 48 references)
- `user_id` (`TransactionModel` — 8 references)
- `credit` (`TransactionModel` — 1 references)
- `debit` (`TransactionModel` — 1 references)
- `admin_bonus` (`TransactionModel` — 1 references)
- `transaction_type` (`TransactionModel` — 1 references)
- `reference` (`TransactionModel` — 3 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `transaction_id` (`TransactionModel.transactionId`)
- `balance` (`TransactionModel.balance`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 2 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 2/11 fields (18.2%). Exact byte reduction requires live response measurement.

---

## loyaltyPointTransferUri

**API Name:** `loyaltyPointTransferUri`
**Endpoint:** `/api/v1/customer/loyalty-point/point-transfer`
**HTTP Method:** `POST`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 11 fields).

### 1. REQUIRED FIELDS – KEEP
- `total_size` (`TransactionModel` — 33 references)
- `limit` (`TransactionModel` — 13 references)
- `offset` (`TransactionModel` — 48 references)
- `user_id` (`TransactionModel` — 8 references)
- `credit` (`TransactionModel` — 1 references)
- `debit` (`TransactionModel` — 1 references)
- `admin_bonus` (`TransactionModel` — 1 references)
- `transaction_type` (`TransactionModel` — 1 references)
- `reference` (`TransactionModel` — 3 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `transaction_id` (`TransactionModel.transactionId`)
- `balance` (`TransactionModel.balance`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 2 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 2/11 fields (18.2%). Exact byte reduction requires live response measurement.

---

## taxiCouponUri

**API Name:** `taxiCouponUri`
**Endpoint:** `/api/v1/coupon/list/taxi`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 18 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`CouponModel` — 185 references)
- `title` (`CouponModel` — 72 references)
- `code` (`CouponModel` — 17 references)
- `start_date` (`CouponModel` — 7 references)
- `expire_date` (`CouponModel` — 1 references)
- `min_purchase` (`CouponModel` — 10 references)
- `max_discount` (`CouponModel` — 5 references)
- `discount` (`CouponModel` — 44 references)
- `discount_type` (`CouponModel` — 40 references)
- `coupon_type` (`CouponModel` — 6 references)
- `limit` (`CouponModel` — 13 references)
- `data` (`CouponModel` — 34 references)
- `store_id` (`CouponModel` — 39 references)
- `created_at` (`CouponModel` — 48 references)
- `updated_at` (`CouponModel` — 38 references)
- `name` (`CouponModel` — 124 references)
- `logo` (`CouponModel` — 11 references)
- `logo_full_url` (`CouponModel` — 25 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## taxiBannerUri

**API Name:** `taxiBannerUri`
**Endpoint:** `/api/v1/banners/taxi`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 19 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`BannerModel` — 185 references)
- `title` (`BannerModel` — 72 references)
- `type` (`BannerModel` — 43 references)
- `image_full_url` (`BannerModel` — 80 references)
- `link` (`BannerModel` — 3 references)
- `store` (`BannerModel` — 47 references)
- `item` (`BannerModel` — 42 references)
- `id` (`ParcelOtherBannerModel` — 185 references)
- `module_id` (`ParcelOtherBannerModel` — 45 references)
- `key` (`ParcelOtherBannerModel` — 427 references)
- `value_full_url` (`ParcelOtherBannerModel` — 80 references)
- `type` (`ParcelOtherBannerModel` — 43 references)
- `status` (`ParcelOtherBannerModel` — 42 references)
- `created_at` (`ParcelOtherBannerModel` — 48 references)
- `updated_at` (`ParcelOtherBannerModel` — 38 references)
- `bottom_section_banner_full_url` (`PromotionalBanner` — 2 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `promotional_banner_url` (`ParcelOtherBannerModel.promotionalBannerUrl`)
- `promotional_banner_s3_url` (`ParcelOtherBannerModel.promotionalBanners3Url`)
- `basic_section_nearby_full_url` (`PromotionalBanner.basicSectionNearbyFullUrl`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 3 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 3/19 fields (15.8%). Exact byte reduction requires live response measurement.

---

## taxiCouponApplyUri

**API Name:** `taxiCouponApplyUri`
**Endpoint:** `/api/v1/rental/coupon/apply`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 18 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`CouponModel` — 185 references)
- `title` (`CouponModel` — 72 references)
- `code` (`CouponModel` — 17 references)
- `start_date` (`CouponModel` — 7 references)
- `expire_date` (`CouponModel` — 1 references)
- `min_purchase` (`CouponModel` — 10 references)
- `max_discount` (`CouponModel` — 5 references)
- `discount` (`CouponModel` — 44 references)
- `discount_type` (`CouponModel` — 40 references)
- `coupon_type` (`CouponModel` — 6 references)
- `limit` (`CouponModel` — 13 references)
- `data` (`CouponModel` — 34 references)
- `store_id` (`CouponModel` — 39 references)
- `created_at` (`CouponModel` — 48 references)
- `updated_at` (`CouponModel` — 38 references)
- `name` (`CouponModel` — 124 references)
- `logo` (`CouponModel` — 11 references)
- `logo_full_url` (`CouponModel` — 25 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## addFundUri

**API Name:** `addFundUri`
**Endpoint:** `/api/v1/customer/wallet/add-fund`
**HTTP Method:** `POST`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 28 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`FundBonusModel` — 185 references)
- `title` (`FundBonusModel` — 72 references)
- `description` (`FundBonusModel` — 35 references)
- `bonus_type` (`FundBonusModel` — 2 references)
- `bonus_amount` (`FundBonusModel` — 2 references)
- `minimum_add_amount` (`FundBonusModel` — 2 references)
- `start_date` (`FundBonusModel` — 7 references)
- `end_date` (`FundBonusModel` — 9 references)
- `status` (`FundBonusModel` — 42 references)
- `created_at` (`FundBonusModel` — 48 references)
- `updated_at` (`FundBonusModel` — 38 references)
- `translationable_type` (`FundBonusModel` — 10 references)
- `translationable_id` (`FundBonusModel` — 10 references)
- `locale` (`FundBonusModel` — 35 references)
- `key` (`FundBonusModel` — 427 references)
- `value` (`FundBonusModel` — 36 references)
- `total_size` (`TransactionModel` — 33 references)
- `limit` (`TransactionModel` — 13 references)
- `offset` (`TransactionModel` — 48 references)
- `user_id` (`TransactionModel` — 8 references)
- `credit` (`TransactionModel` — 1 references)
- `debit` (`TransactionModel` — 1 references)
- `admin_bonus` (`TransactionModel` — 1 references)
- `transaction_type` (`TransactionModel` — 1 references)
- `reference` (`TransactionModel` — 3 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `maximum_bonus_amount` (`FundBonusModel.maximumBonusAmount`)
- `transaction_id` (`TransactionModel.transactionId`)
- `balance` (`TransactionModel.balance`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 3 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 3/28 fields (10.7%). Exact byte reduction requires live response measurement.

---

## walletBonusUri

**API Name:** `walletBonusUri`
**Endpoint:** `/api/v1/customer/wallet/bonuses`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 28 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`FundBonusModel` — 185 references)
- `title` (`FundBonusModel` — 72 references)
- `description` (`FundBonusModel` — 35 references)
- `bonus_type` (`FundBonusModel` — 2 references)
- `bonus_amount` (`FundBonusModel` — 2 references)
- `minimum_add_amount` (`FundBonusModel` — 2 references)
- `start_date` (`FundBonusModel` — 7 references)
- `end_date` (`FundBonusModel` — 9 references)
- `status` (`FundBonusModel` — 42 references)
- `created_at` (`FundBonusModel` — 48 references)
- `updated_at` (`FundBonusModel` — 38 references)
- `translationable_type` (`FundBonusModel` — 10 references)
- `translationable_id` (`FundBonusModel` — 10 references)
- `locale` (`FundBonusModel` — 35 references)
- `key` (`FundBonusModel` — 427 references)
- `value` (`FundBonusModel` — 36 references)
- `total_size` (`TransactionModel` — 33 references)
- `limit` (`TransactionModel` — 13 references)
- `offset` (`TransactionModel` — 48 references)
- `user_id` (`TransactionModel` — 8 references)
- `credit` (`TransactionModel` — 1 references)
- `debit` (`TransactionModel` — 1 references)
- `admin_bonus` (`TransactionModel` — 1 references)
- `transaction_type` (`TransactionModel` — 1 references)
- `reference` (`TransactionModel` — 3 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `maximum_bonus_amount` (`FundBonusModel.maximumBonusAmount`)
- `transaction_id` (`TransactionModel.transactionId`)
- `balance` (`TransactionModel.balance`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 3 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 3/28 fields (10.7%). Exact byte reduction requires live response measurement.

---

## offlinePaymentSaveInfoUri

**API Name:** `offlinePaymentSaveInfoUri`
**Endpoint:** `/api/v1/customer/order/offline-payment`
**HTTP Method:** `POST`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 10 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`OfflineMethodModel` — 185 references)
- `method_name` (`OfflineMethodModel` — 3 references)
- `status` (`OfflineMethodModel` — 42 references)
- `created_at` (`OfflineMethodModel` — 48 references)
- `updated_at` (`OfflineMethodModel` — 38 references)
- `input_name` (`OfflineMethodModel` — 3 references)
- `input_data` (`OfflineMethodModel` — 3 references)
- `customer_input` (`OfflineMethodModel` — 1 references)
- `customer_placeholder` (`OfflineMethodModel` — 1 references)
- `is_required` (`OfflineMethodModel` — 1 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## offlinePaymentUpdateInfoUri

**API Name:** `offlinePaymentUpdateInfoUri`
**Endpoint:** `/api/v1/customer/order/offline-payment-update`
**HTTP Method:** `POST`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 10 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`OfflineMethodModel` — 185 references)
- `method_name` (`OfflineMethodModel` — 3 references)
- `status` (`OfflineMethodModel` — 42 references)
- `created_at` (`OfflineMethodModel` — 48 references)
- `updated_at` (`OfflineMethodModel` — 38 references)
- `input_name` (`OfflineMethodModel` — 3 references)
- `input_data` (`OfflineMethodModel` — 3 references)
- `customer_input` (`OfflineMethodModel` — 1 references)
- `customer_placeholder` (`OfflineMethodModel` — 1 references)
- `is_required` (`OfflineMethodModel` — 1 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- *None found.*

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** All parsed fields are actively referenced in the Flutter app.
**Expected Optimization:** 0 fields removable.

---

## parcelOtherBannerUri

**API Name:** `parcelOtherBannerUri`
**Endpoint:** `/api/v1/other-banners`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 19 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`BannerModel` — 185 references)
- `title` (`BannerModel` — 72 references)
- `type` (`BannerModel` — 43 references)
- `image_full_url` (`BannerModel` — 80 references)
- `link` (`BannerModel` — 3 references)
- `store` (`BannerModel` — 47 references)
- `item` (`BannerModel` — 42 references)
- `id` (`ParcelOtherBannerModel` — 185 references)
- `module_id` (`ParcelOtherBannerModel` — 45 references)
- `key` (`ParcelOtherBannerModel` — 427 references)
- `value_full_url` (`ParcelOtherBannerModel` — 80 references)
- `type` (`ParcelOtherBannerModel` — 43 references)
- `status` (`ParcelOtherBannerModel` — 42 references)
- `created_at` (`ParcelOtherBannerModel` — 48 references)
- `updated_at` (`ParcelOtherBannerModel` — 38 references)
- `bottom_section_banner_full_url` (`PromotionalBanner` — 2 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `promotional_banner_url` (`ParcelOtherBannerModel.promotionalBannerUrl`)
- `promotional_banner_s3_url` (`ParcelOtherBannerModel.promotionalBanners3Url`)
- `basic_section_nearby_full_url` (`PromotionalBanner.basicSectionNearbyFullUrl`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 3 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 3/19 fields (15.8%). Exact byte reduction requires live response measurement.

---

## promotionalBannerUri

**API Name:** `promotionalBannerUri`
**Endpoint:** `/api/v1/other-banners`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 19 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`BannerModel` — 185 references)
- `title` (`BannerModel` — 72 references)
- `type` (`BannerModel` — 43 references)
- `image_full_url` (`BannerModel` — 80 references)
- `link` (`BannerModel` — 3 references)
- `store` (`BannerModel` — 47 references)
- `item` (`BannerModel` — 42 references)
- `id` (`ParcelOtherBannerModel` — 185 references)
- `module_id` (`ParcelOtherBannerModel` — 45 references)
- `key` (`ParcelOtherBannerModel` — 427 references)
- `value_full_url` (`ParcelOtherBannerModel` — 80 references)
- `type` (`ParcelOtherBannerModel` — 43 references)
- `status` (`ParcelOtherBannerModel` — 42 references)
- `created_at` (`ParcelOtherBannerModel` — 48 references)
- `updated_at` (`ParcelOtherBannerModel` — 38 references)
- `bottom_section_banner_full_url` (`PromotionalBanner` — 2 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `promotional_banner_url` (`ParcelOtherBannerModel.promotionalBannerUrl`)
- `promotional_banner_s3_url` (`ParcelOtherBannerModel.promotionalBanners3Url`)
- `basic_section_nearby_full_url` (`PromotionalBanner.basicSectionNearbyFullUrl`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 3 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 3/19 fields (15.8%). Exact byte reduction requires live response measurement.

---

## cashBackOfferListUri

**API Name:** `cashBackOfferListUri`
**Endpoint:** `/api/v1/cashback/list`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 19 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`CashBackModel` — 185 references)
- `title` (`CashBackModel` — 72 references)
- `customer_id` (`CashBackModel` — 1 references)
- `cashback_type` (`CashBackModel` — 1 references)
- `cashback_amount` (`CashBackModel` — 2 references)
- `min_purchase` (`CashBackModel` — 10 references)
- `max_discount` (`CashBackModel` — 5 references)
- `start_date` (`CashBackModel` — 7 references)
- `end_date` (`CashBackModel` — 9 references)
- `status` (`CashBackModel` — 42 references)
- `created_at` (`CashBackModel` — 48 references)
- `updated_at` (`CashBackModel` — 38 references)
- `translationable_type` (`CashBackModel` — 10 references)
- `translationable_id` (`CashBackModel` — 10 references)
- `locale` (`CashBackModel` — 35 references)
- `key` (`CashBackModel` — 427 references)
- `value` (`CashBackModel` — 36 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `same_user_limit` (`CashBackModel.sameUserLimit`)
- `total_used` (`CashBackModel.totalUsed`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 2 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 2/19 fields (10.5%). Exact byte reduction requires live response measurement.

---

## getCashBackAmountUri

**API Name:** `getCashBackAmountUri`
**Endpoint:** `/api/v1/cashback/getCashback`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 19 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`CashBackModel` — 185 references)
- `title` (`CashBackModel` — 72 references)
- `customer_id` (`CashBackModel` — 1 references)
- `cashback_type` (`CashBackModel` — 1 references)
- `cashback_amount` (`CashBackModel` — 2 references)
- `min_purchase` (`CashBackModel` — 10 references)
- `max_discount` (`CashBackModel` — 5 references)
- `start_date` (`CashBackModel` — 7 references)
- `end_date` (`CashBackModel` — 9 references)
- `status` (`CashBackModel` — 42 references)
- `created_at` (`CashBackModel` — 48 references)
- `updated_at` (`CashBackModel` — 38 references)
- `translationable_type` (`CashBackModel` — 10 references)
- `translationable_id` (`CashBackModel` — 10 references)
- `locale` (`CashBackModel` — 35 references)
- `key` (`CashBackModel` — 427 references)
- `value` (`CashBackModel` — 36 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `same_user_limit` (`CashBackModel.sameUserLimit`)
- `total_used` (`CashBackModel.totalUsed`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 2 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 2/19 fields (10.5%). Exact byte reduction requires live response measurement.

---

## advertisementListUri

**API Name:** `advertisementListUri`
**Endpoint:** `/api/v1/advertisement/list`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 27 fields).

### 1. REQUIRED FIELDS – KEEP
- `id` (`AdvertisementModel` — 185 references)
- `store_id` (`AdvertisementModel` — 39 references)
- `add_type` (`AdvertisementModel` — 2 references)
- `title` (`AdvertisementModel` — 72 references)
- `description` (`AdvertisementModel` — 35 references)
- `start_date` (`AdvertisementModel` — 7 references)
- `end_date` (`AdvertisementModel` — 9 references)
- `priority` (`AdvertisementModel` — 2 references)
- `is_rating_active` (`AdvertisementModel` — 1 references)
- `is_review_active` (`AdvertisementModel` — 1 references)
- `is_paid` (`AdvertisementModel` — 1 references)
- `status` (`AdvertisementModel` — 42 references)
- `created_at` (`AdvertisementModel` — 48 references)
- `updated_at` (`AdvertisementModel` — 38 references)
- `cover_image_full_url` (`AdvertisementModel` — 1 references)
- `profile_image_full_url` (`AdvertisementModel` — 1 references)
- `video_attachment_full_url` (`AdvertisementModel` — 1 references)
- `average_rating` (`AdvertisementModel` — 2 references)
- `reviews_comments_count` (`AdvertisementModel` — 3 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `pause_note` (`AdvertisementModel.pauseNote`)
- `cover_image` (`AdvertisementModel.coverImage`)
- `profile_image` (`AdvertisementModel.profileImage`)
- `video_attachment` (`AdvertisementModel.videoAttachment`)
- `created_by_id` (`AdvertisementModel.createdById`)
- `created_by_type` (`AdvertisementModel.createdByType`)
- `is_updated` (`AdvertisementModel.isUpdated`)
- `cancellation_note` (`AdvertisementModel.cancellationNote`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 8 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 8/27 fields (29.6%). Exact byte reduction requires live response measurement.

---

## businessPlanUri

**API Name:** `businessPlanUri`
**Endpoint:** `/api/v1/vendor/business_plan`
**HTTP Method:** `POST`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 24 fields).

### 1. REQUIRED FIELDS – KEEP
- `business_plan` (`BusinessPlanBody` — 1 references)
- `store_id` (`BusinessPlanBody` — 39 references)
- `package_id` (`BusinessPlanBody` — 4 references)
- `payment` (`BusinessPlanBody` — 1 references)
- `callback` (`BusinessPlanBody` — 2 references)
- `type` (`BusinessPlanBody` — 43 references)
- `id` (`PackageModel` — 185 references)
- `package_name` (`PackageModel` — 1 references)
- `price` (`PackageModel` — 31 references)
- `validity` (`PackageModel` — 3 references)
- `max_order` (`PackageModel` — 2 references)
- `max_product` (`PackageModel` — 2 references)
- `pos` (`PackageModel` — 2 references)
- `mobile_app` (`PackageModel` — 2 references)
- `chat` (`PackageModel` — 7 references)
- `review` (`PackageModel` — 4 references)
- `self_delivery` (`PackageModel` — 2 references)
- `status` (`PackageModel` — 42 references)
- `created_at` (`PackageModel` — 48 references)
- `updated_at` (`PackageModel` — 38 references)
- `colour` (`PackageModel` — 131 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `payment_gateway` (`BusinessPlanBody.paymentGateway`)
- `payment_platform` (`BusinessPlanBody.paymentPlatform`)
- `default` (`PackageModel.def`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 3 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 3/24 fields (12.5%). Exact byte reduction requires live response measurement.

---

## businessPlanPaymentUri

**API Name:** `businessPlanPaymentUri`
**Endpoint:** `/api/v1/vendor/subscription/payment/api`
**HTTP Method:** `POST`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 24 fields).

### 1. REQUIRED FIELDS – KEEP
- `business_plan` (`BusinessPlanBody` — 1 references)
- `store_id` (`BusinessPlanBody` — 39 references)
- `package_id` (`BusinessPlanBody` — 4 references)
- `payment` (`BusinessPlanBody` — 1 references)
- `callback` (`BusinessPlanBody` — 2 references)
- `type` (`BusinessPlanBody` — 43 references)
- `id` (`PackageModel` — 185 references)
- `package_name` (`PackageModel` — 1 references)
- `price` (`PackageModel` — 31 references)
- `validity` (`PackageModel` — 3 references)
- `max_order` (`PackageModel` — 2 references)
- `max_product` (`PackageModel` — 2 references)
- `pos` (`PackageModel` — 2 references)
- `mobile_app` (`PackageModel` — 2 references)
- `chat` (`PackageModel` — 7 references)
- `review` (`PackageModel` — 4 references)
- `self_delivery` (`PackageModel` — 2 references)
- `status` (`PackageModel` — 42 references)
- `created_at` (`PackageModel` — 48 references)
- `updated_at` (`PackageModel` — 38 references)
- `colour` (`PackageModel` — 131 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `payment_gateway` (`BusinessPlanBody.paymentGateway`)
- `payment_platform` (`BusinessPlanBody.paymentPlatform`)
- `default` (`PackageModel.def`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 3 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 3/24 fields (12.5%). Exact byte reduction requires live response measurement.

---

## conversationListUri

**API Name:** `conversationListUri`
**Endpoint:** `/api/v1/customer/message/list`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 21 fields).

### 1. REQUIRED FIELDS – KEEP
- `total_size` (`ConversationsModel` — 33 references)
- `limit` (`ConversationsModel` — 13 references)
- `offset` (`ConversationsModel` — 48 references)
- `id` (`ConversationsModel` — 185 references)
- `sender_id` (`ConversationsModel` — 4 references)
- `sender_type` (`ConversationsModel` — 4 references)
- `receiver_type` (`ConversationsModel` — 6 references)
- `unread_message_count` (`ConversationsModel` — 3 references)
- `last_message_time` (`ConversationsModel` — 3 references)
- `created_at` (`ConversationsModel` — 48 references)
- `updated_at` (`ConversationsModel` — 38 references)
- `sender` (`ConversationsModel` — 3 references)
- `receiver` (`ConversationsModel` — 5 references)
- `last_message` (`ConversationsModel` — 2 references)
- `f_name` (`ConversationsModel` — 23 references)
- `l_name` (`ConversationsModel` — 23 references)
- `phone` (`ConversationsModel` — 45 references)
- `email` (`ConversationsModel` — 35 references)
- `image_full_url` (`ConversationsModel` — 80 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `receiver_id` (`ConversationsModel.receiverId`)
- `last_message_id` (`ConversationsModel.lastMessageId`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 2 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 2/21 fields (9.5%). Exact byte reduction requires live response measurement.

---

## searchConversationListUri

**API Name:** `searchConversationListUri`
**Endpoint:** `/api/v1/customer/message/search-list`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 21 fields).

### 1. REQUIRED FIELDS – KEEP
- `total_size` (`ConversationsModel` — 33 references)
- `limit` (`ConversationsModel` — 13 references)
- `offset` (`ConversationsModel` — 48 references)
- `id` (`ConversationsModel` — 185 references)
- `sender_id` (`ConversationsModel` — 4 references)
- `sender_type` (`ConversationsModel` — 4 references)
- `receiver_type` (`ConversationsModel` — 6 references)
- `unread_message_count` (`ConversationsModel` — 3 references)
- `last_message_time` (`ConversationsModel` — 3 references)
- `created_at` (`ConversationsModel` — 48 references)
- `updated_at` (`ConversationsModel` — 38 references)
- `sender` (`ConversationsModel` — 3 references)
- `receiver` (`ConversationsModel` — 5 references)
- `last_message` (`ConversationsModel` — 2 references)
- `f_name` (`ConversationsModel` — 23 references)
- `l_name` (`ConversationsModel` — 23 references)
- `phone` (`ConversationsModel` — 45 references)
- `email` (`ConversationsModel` — 35 references)
- `image_full_url` (`ConversationsModel` — 80 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `receiver_id` (`ConversationsModel.receiverId`)
- `last_message_id` (`ConversationsModel.lastMessageId`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 2 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 2/21 fields (9.5%). Exact byte reduction requires live response measurement.

---

## messageListUri

**API Name:** `messageListUri`
**Endpoint:** `/api/v1/customer/message/details`
**HTTP Method:** `GET`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 21 fields).

### 1. REQUIRED FIELDS – KEEP
- `total_size` (`ConversationsModel` — 33 references)
- `limit` (`ConversationsModel` — 13 references)
- `offset` (`ConversationsModel` — 48 references)
- `id` (`ConversationsModel` — 185 references)
- `sender_id` (`ConversationsModel` — 4 references)
- `sender_type` (`ConversationsModel` — 4 references)
- `receiver_type` (`ConversationsModel` — 6 references)
- `unread_message_count` (`ConversationsModel` — 3 references)
- `last_message_time` (`ConversationsModel` — 3 references)
- `created_at` (`ConversationsModel` — 48 references)
- `updated_at` (`ConversationsModel` — 38 references)
- `sender` (`ConversationsModel` — 3 references)
- `receiver` (`ConversationsModel` — 5 references)
- `last_message` (`ConversationsModel` — 2 references)
- `f_name` (`ConversationsModel` — 23 references)
- `l_name` (`ConversationsModel` — 23 references)
- `phone` (`ConversationsModel` — 45 references)
- `email` (`ConversationsModel` — 35 references)
- `image_full_url` (`ConversationsModel` — 80 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `receiver_id` (`ConversationsModel.receiverId`)
- `last_message_id` (`ConversationsModel.lastMessageId`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 2 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 2/21 fields (9.5%). Exact byte reduction requires live response measurement.

---

## sendMessageUri

**API Name:** `sendMessageUri`
**Endpoint:** `/api/v1/customer/message/send`
**HTTP Method:** `POST (Multipart)`
**Current Response Size:** Not measured statically (no live API response dumps executed; static model field count: 21 fields).

### 1. REQUIRED FIELDS – KEEP
- `total_size` (`ConversationsModel` — 33 references)
- `limit` (`ConversationsModel` — 13 references)
- `offset` (`ConversationsModel` — 48 references)
- `id` (`ConversationsModel` — 185 references)
- `sender_id` (`ConversationsModel` — 4 references)
- `sender_type` (`ConversationsModel` — 4 references)
- `receiver_type` (`ConversationsModel` — 6 references)
- `unread_message_count` (`ConversationsModel` — 3 references)
- `last_message_time` (`ConversationsModel` — 3 references)
- `created_at` (`ConversationsModel` — 48 references)
- `updated_at` (`ConversationsModel` — 38 references)
- `sender` (`ConversationsModel` — 3 references)
- `receiver` (`ConversationsModel` — 5 references)
- `last_message` (`ConversationsModel` — 2 references)
- `f_name` (`ConversationsModel` — 23 references)
- `l_name` (`ConversationsModel` — 23 references)
- `phone` (`ConversationsModel` — 45 references)
- `email` (`ConversationsModel` — 35 references)
- `image_full_url` (`ConversationsModel` — 80 references)

### 2. UNUSED FIELDS – BACKEND CAN REMOVE
- `receiver_id` (`ConversationsModel.receiverId`)
- `last_message_id` (`ConversationsModel.lastMessageId`)

### 3. MANUAL VERIFICATION – DO NOT REMOVE YET
- *None flagged for this endpoint.*

**Reason:** Zero references found for the 2 unused field(s) across all 686 non-model Dart files and cross-model references.
**Expected Optimization:** Static field-count reduction of 2/21 fields (9.5%). Exact byte reduction requires live response measurement.

---

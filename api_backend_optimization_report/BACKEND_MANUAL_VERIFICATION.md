# Backend Manual Verification Required

This report lists APIs and fields that require manual verification before any backend payload changes:
- Endpoints defined in `lib/util/app_constants.dart` that were not directly matched in `lib/features/**/repositories/` (e.g., called from services, controllers, or unused).
- Models that use `toJson()` for local storage (`SharedPreferences`) or request payloads.

## Unmatched / Indirect Endpoints in `app_constants.dart`

| URI Constant | Endpoint | Notes |
|---|---|---|
| `searchItemUri` | `/api/v1/items/details/` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `subCategoryUri` | `/api/v1/categories/childes/` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `messageUri` | `/api/v1/customer/message/get` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `forgetPasswordUri` | `/api/v1/auth/forgot-password` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `resetPasswordUri` | `/api/v1/auth/reset-password` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `checkEmailUri` | `/api/v1/auth/check-email` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `verifyEmailUri` | `/api/v1/auth/verify-email` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `setMenuUri` | `/api/v1/items/set-menu` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `lastLocationUri` | `/api/v1/delivery-man/last-location?order_id=` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `socialRegisterUri` | `/api/v1/auth/social-register` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `aboutUsUri` | `/api/v1/about-us` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `privacyPolicyUri` | `/api/v1/privacy-policy` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `cancellationUri` | `/api/v1/cancelation` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `refundUri` | `/api/v1/refund-policy` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `shippingPolicyUri` | `/api/v1/shipping-policy` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `directionUri` | `/api/v1/config/direction-api` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `vehicleListUri` | `/api/v1/vehicles/list` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `topRatedVehiclesListUri` | `/api/v1/vehicles/top-rated/list` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `bandListUri` | `/api/v1/vehicles/brand/list` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `tripPlaceUri` | `/api/v1/trip/place` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `runningTripUri` | `/api/v1/trip/list` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `addCartUri` | `/api/v1/customer/cart/add` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `updateCartUri` | `/api/v1/customer/cart/update` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `getTopRatedCarsUri` | `/api/v1/rental/vehicle/top-rated` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `getTaxiBannerUri` | `/api/v1/rental/banners` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `getTaxiCouponUri` | `/api/v1/rental/coupon/list` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `getVehicleDetailsUri` | `/api/v1/rental/vehicle/get-vehicle-details` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `getVehicleCategoriesUri` | `/api/v1/rental/vehicle/category-list` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `getSelectVehiclesUri` | `/api/v1/rental/vehicle/search/` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `getSearchVehicleSuggestionUri` | `/api/v1/rental/vehicle/search/suggestion` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `addToCarCartUri` | `/api/v1/rental/user/cart/add-to-cart` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `updateCarCartUri` | `/api/v1/rental/user/cart/update-cart` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `removeCarCartUri` | `/api/v1/rental/user/cart/remove-vehicle` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `getCarCartListUri` | `/api/v1/rental/user/cart/get-cart` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `tripBookingUri` | `/api/v1/rental/user/trip/trip-booking` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `tripUpdateUserDataUri` | `/api/v1/rental/user/cart/update-user-data` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `removeAllCarCartUri` | `/api/v1/rental/user/cart/remove-cart` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `removeMultipleCarCartUri` | `/api/v1/rental/user/cart/remove-multiple-cart` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `tripListUri` | `/api/v1/rental/user/trip/get-trip-list` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `tripDetailsUri` | `/api/v1/rental/user/trip/get-trip-details` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `tripCancelUri` | `/api/v1/rental/user/trip/cancel-trip` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `getProviderDetailsUri` | `/api/v1/rental/provider/get-provider-details` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `getProviderVehicleListUri` | `/api/v1/rental/vehicle/get-provider-vehicles` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `getProviderVehicleCategoryListUri` | `/api/v1/rental/vehicle/category-list` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `tripPaymentUri` | `/api/v1/rental/user/trip/payment` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `addTaxiWishListUri` | `/api/v1/rental/user/wish-list/add` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `removeTaxiWishListUri` | `/api/v1/rental/user/wish-list/remove` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `getTaxiWishListUri` | `/api/v1/rental/user/wish-list` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `getTaxiBrandListUri` | `/api/v1/rental/vehicle/brand-list` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `getTaxiProviderReviewUri` | `/api/v1/rental/provider/get-provider-reviews` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `addTaxiReviewUri` | `/api/v1/rental/user/review/add` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `getPopularTaxiSuggestionUri` | `/api/v1/rental/vehicle/popular-suggestion/` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
| `getProviderBannerUri` | `/api/v1/rental/banners` | Not directly matched in repository `apiClient.*` calls; verify if called in services/controllers or deprecated. |
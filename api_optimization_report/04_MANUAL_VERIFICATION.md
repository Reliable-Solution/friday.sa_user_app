# 04. Manual Verification Required

Endpoints defined in `lib/util/app_constants.dart` that were not directly matched in `lib/features/**/repositories/` (e.g., called from services, controllers, or unused).

| URI Constant | Endpoint | Reason |
|---|---|---|
| `searchItemUri` | `/api/v1/items/details/` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `subCategoryUri` | `/api/v1/categories/childes/` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `messageUri` | `/api/v1/customer/message/get` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `forgetPasswordUri` | `/api/v1/auth/forgot-password` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `resetPasswordUri` | `/api/v1/auth/reset-password` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `checkEmailUri` | `/api/v1/auth/check-email` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `verifyEmailUri` | `/api/v1/auth/verify-email` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `setMenuUri` | `/api/v1/items/set-menu` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `lastLocationUri` | `/api/v1/delivery-man/last-location?order_id=` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `socialRegisterUri` | `/api/v1/auth/social-register` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `aboutUsUri` | `/api/v1/about-us` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `privacyPolicyUri` | `/api/v1/privacy-policy` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `cancellationUri` | `/api/v1/cancelation` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `refundUri` | `/api/v1/refund-policy` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `shippingPolicyUri` | `/api/v1/shipping-policy` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `directionUri` | `/api/v1/config/direction-api` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `vehicleListUri` | `/api/v1/vehicles/list` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `topRatedVehiclesListUri` | `/api/v1/vehicles/top-rated/list` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `bandListUri` | `/api/v1/vehicles/brand/list` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `tripPlaceUri` | `/api/v1/trip/place` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `runningTripUri` | `/api/v1/trip/list` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `addCartUri` | `/api/v1/customer/cart/add` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `updateCartUri` | `/api/v1/customer/cart/update` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `getTopRatedCarsUri` | `/api/v1/rental/vehicle/top-rated` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `getTaxiBannerUri` | `/api/v1/rental/banners` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `getTaxiCouponUri` | `/api/v1/rental/coupon/list` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `getVehicleDetailsUri` | `/api/v1/rental/vehicle/get-vehicle-details` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `getVehicleCategoriesUri` | `/api/v1/rental/vehicle/category-list` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `getSelectVehiclesUri` | `/api/v1/rental/vehicle/search/` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `getSearchVehicleSuggestionUri` | `/api/v1/rental/vehicle/search/suggestion` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `addToCarCartUri` | `/api/v1/rental/user/cart/add-to-cart` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `updateCarCartUri` | `/api/v1/rental/user/cart/update-cart` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `removeCarCartUri` | `/api/v1/rental/user/cart/remove-vehicle` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `getCarCartListUri` | `/api/v1/rental/user/cart/get-cart` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `tripBookingUri` | `/api/v1/rental/user/trip/trip-booking` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `tripUpdateUserDataUri` | `/api/v1/rental/user/cart/update-user-data` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `removeAllCarCartUri` | `/api/v1/rental/user/cart/remove-cart` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `removeMultipleCarCartUri` | `/api/v1/rental/user/cart/remove-multiple-cart` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `tripListUri` | `/api/v1/rental/user/trip/get-trip-list` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `tripDetailsUri` | `/api/v1/rental/user/trip/get-trip-details` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `tripCancelUri` | `/api/v1/rental/user/trip/cancel-trip` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `getProviderDetailsUri` | `/api/v1/rental/provider/get-provider-details` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `getProviderVehicleListUri` | `/api/v1/rental/vehicle/get-provider-vehicles` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `getProviderVehicleCategoryListUri` | `/api/v1/rental/vehicle/category-list` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `tripPaymentUri` | `/api/v1/rental/user/trip/payment` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `addTaxiWishListUri` | `/api/v1/rental/user/wish-list/add` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `removeTaxiWishListUri` | `/api/v1/rental/user/wish-list/remove` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `getTaxiWishListUri` | `/api/v1/rental/user/wish-list` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `getTaxiBrandListUri` | `/api/v1/rental/vehicle/brand-list` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `getTaxiProviderReviewUri` | `/api/v1/rental/provider/get-provider-reviews` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `addTaxiReviewUri` | `/api/v1/rental/user/review/add` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `getPopularTaxiSuggestionUri` | `/api/v1/rental/vehicle/popular-suggestion/` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
| `getProviderBannerUri` | `/api/v1/rental/banners` | Not directly matched in repository `apiClient.*` calls; verify usage before any backend change. |
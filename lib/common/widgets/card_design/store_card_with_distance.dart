import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer_animation/shimmer_animation.dart';
import 'package:friday_sa/util/app_constants.dart';
import 'package:friday_sa/common/widgets/custom_ink_well.dart';
import 'package:friday_sa/features/splash/controllers/splash_controller.dart';
import 'package:friday_sa/features/store/controllers/store_controller.dart';
import 'package:friday_sa/features/favourite/controllers/favourite_controller.dart';
import 'package:friday_sa/common/models/module_model.dart';
import 'package:friday_sa/features/store/domain/models/store_model.dart';
import 'package:friday_sa/helper/auth_helper.dart';
import 'package:friday_sa/helper/route_helper.dart';
import 'package:friday_sa/util/styles.dart';
import 'package:friday_sa/common/widgets/custom_image.dart';
import 'package:friday_sa/common/widgets/custom_snackbar.dart';
import 'package:friday_sa/features/store/screens/store_screen.dart';
import 'package:friday_sa/helper/string_extension.dart';
import 'package:friday_sa/helper/free_delivery_helper.dart';

import 'package:friday_sa/helper/address_helper.dart';
import 'package:geolocator/geolocator.dart';

class StoreCardWithDistance extends StatelessWidget {
  const StoreCardWithDistance({
    super.key,
    required this.store,
    this.fromAllStore = false,
    this.isNewStore = false,
    this.fromTopOffers = false,
    this.isFeatured = false,
  });

  final Store store;
  final bool fromAllStore;
  final bool? isNewStore;
  final bool? fromTopOffers;
  final bool isFeatured;

  @override
  Widget build(BuildContext context) {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    num rawDist = (store.distance != null && store.distance! > 0)
        ? (store.distance! > 100 ? store.distance! / 1000 : store.distance!)
        : 0;
    if (rawDist == 0 && store.latitude != null && store.longitude != null) {
      try {
        final userAddress = AddressHelper.getUserAddressFromSharedPref();
        if (userAddress?.latitude != null && userAddress?.longitude != null) {
          rawDist =
              Geolocator.distanceBetween(
                double.parse(store.latitude!),
                double.parse(store.longitude!),
                double.parse(userAddress!.latitude!),
                double.parse(userAddress.longitude!),
              ) /
              1000;
        }
      } catch (_) {}
    }
    num distance = double.tryParse(rawDist.toStringAsFixed(1)) ?? rawDist;
    String currencySymbol =
        Get.find<SplashController>().configModel!.currencySymbol ?? 'SAR';

    bool isOpen = Get.find<StoreController>().isOpenNow(store);
    bool isDelivery = store.delivery ?? true;
    bool isTakeAway = store.takeAway ?? false;
    bool isScheduleOrder = store.scheduleOrder ?? false;

    return Container(
        width: fromAllStore
            ? double.infinity
            : (isFeatured
                  ? double.infinity
                  : MediaQuery.of(context).size.width * 0.94),
        margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 3.5),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isDarkMode ? Colors.white.withValues(alpha: 0.08) : Colors.grey.shade100,
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: isDarkMode ? Colors.black.withValues(alpha: 0.25) : Colors.black.withValues(alpha: 0.02),
              blurRadius: 10,
              spreadRadius: 0,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: CustomInkWell(
          onTap: () {
            if (store.open == 0 || store.active == false) {
              showCustomSnackBar('this_store_is_closed_now'.tr);
          } else {
            if (Get.find<SplashController>().moduleList != null) {
              for (ModuleModel module
                  in Get.find<SplashController>().moduleList!) {
                if (module.id == store.moduleId) {
                  Get.find<SplashController>().setModule(module);
                  break;
                }
              }
            }
            Get.toNamed(
              RouteHelper.getStoreRoute(id: store.id, page: 'store'),
              arguments: StoreScreen(store: store, fromModule: false),
            );
          }
        },
        radius: 14,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 3.5),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // --- Top & Middle Section ---
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // --- FAR LEFT: Store Logo Image (62x62) ---
                  Container(
                    width: 62,
                    height: 62,
                    decoration: BoxDecoration(
                      color: isDarkMode ? Theme.of(context).cardColor : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isDarkMode ? Colors.white.withValues(alpha: 0.1) : Colors.grey.shade200,
                        width: 1,
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(11),
                      child: CustomImage(
                        image: '${store.logoFullUrl}',
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),

                  const SizedBox(width: 8),

                  // --- MIDDLE/RIGHT SECTION: Store Name, Badges, Chips + Rating & Heart ---
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Row 1: [ Store Name (Left) ] <Spacer> [ Green Star + Wishlist Heart Icon (Right) ]
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            // Store Name (Left aligned)
                            Flexible(
                              child: Text(
                                store.name ?? '',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                textAlign: TextAlign.start,
                                style: robotoBold.copyWith(
                                  fontSize: 12.5,
                                  color: Theme.of(
                                    context,
                                  ).textTheme.bodyLarge?.color,
                                ),
                              ),
                            ),

                            // Right: Green Star + Wishlist Heart Icon
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                if (store.featured == 1) ...[
                                  Container(
                                    padding: const EdgeInsets.all(1.5),
                                    decoration: const BoxDecoration(
                                      color: Color(0xFF1B8A29),
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.star,
                                      color: Colors.white,
                                      size: 9,
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                ],

                                // Wishlist Heart Icon (Far Right)
                                GetBuilder<FavouriteController>(
                                  builder: (favouriteController) {
                                    bool isWished = favouriteController
                                        .wishStoreIdList
                                        .contains(store.id);
                                    return GestureDetector(
                                      behavior: HitTestBehavior.opaque,
                                      onTap: () {
                                        if (AuthHelper.isLoggedIn()) {
                                          isWished
                                              ? favouriteController
                                                    .removeFromFavouriteList(
                                                      store.id,
                                                      true,
                                                    )
                                              : favouriteController
                                                    .addToFavouriteList(
                                                      null,
                                                      store.id,
                                                      true,
                                                    );
                                        } else {
                                          showCustomSnackBar(
                                            'you_are_not_logged_in'.tr,
                                          );
                                        }
                                      },
                                      child: Padding(
                                        padding: const EdgeInsets.all(4.0),
                                        child: Icon(
                                          isWished
                                              ? Icons.favorite
                                              : Icons.favorite_border,
                                          size: 20,
                                          color: isWished
                                              ? Theme.of(context).primaryColor
                                              : (isDarkMode ? Colors.white60 : Colors.grey.shade700),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),

                        const SizedBox(height: 2),

                        // Badges Row: [ Same as Store Price (Green) ]
                        if (isTakeAway) ...[
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 5,
                              vertical: 1.5,
                            ),
                            decoration: BoxDecoration(
                              color: isDarkMode
                                  ? const Color(0xFF1B8A29).withValues(alpha: 0.2)
                                  : const Color(0xFFE8F5E9),
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Transform.rotate(
                                  angle: -0.5,
                                  child: Icon(
                                    Icons.local_offer_outlined,
                                    size: 9.5,
                                    color: isDarkMode ? const Color(0xFF4CAF50) : const Color(0xFF1B8A29),
                                  ),
                                ),
                                const SizedBox(width: 2.5),
                                Text(
                                  'same_store_prices'.tr,
                                  style: robotoBlack.copyWith(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 8.5,
                                    color: isDarkMode ? const Color(0xFF4CAF50) : const Color(0xFF1B8A29),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],

                        const SizedBox(height: 3),

                        // Single Line: [ 4.3 ★ (230) ] <Spacer> [ Store Pickup 🛍️ ] [ Delivery 🛵 ]
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            // Left: Rating + Total Reviews
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  (store.avgRating ?? 0).toStringAsFixed(1),
                                  style: robotoBold.copyWith(
                                    fontWeight: FontWeight.w800,
                                    fontSize: 11.0,
                                    color: isDarkMode ? Colors.white : Colors.black,
                                  ),
                                ),
                                const SizedBox(width: 2.5),
                                const Icon(
                                  Icons.star,
                                  size: 12,
                                  color: Colors.amber,
                                ),
                                const SizedBox(width: 2.5),
                                Text(
                                  '(${store.ratingCount ?? 0})',
                                  style: robotoRegular.copyWith(
                                    fontSize: 10.0,
                                    color: isDarkMode ? Colors.white60 : Colors.grey.shade600,
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(width: 4),

                            // Right: Store Pickup & Delivery Chips
                            Flexible(
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                alignment: AlignmentDirectional.centerEnd,
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    // 1. Schedule Order Chip (First Position)
                                    if (isScheduleOrder)
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 5.0,
                                          vertical: 2.5,
                                        ),
                                        decoration: BoxDecoration(
                                          color: isDarkMode
                                              ? const Color(0xFFE88900).withValues(alpha: 0.18)
                                              : const Color(0xFFFFF5E1),
                                          borderRadius: BorderRadius.circular(
                                            6,
                                          ),
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Icon(
                                                  Icons.schedule_rounded,
                                                  size: 11,
                                                  color: isDarkMode ? const Color(0xFFFFB74D) : const Color(0xFFE88900),
                                                ),
                                                const SizedBox(width: 1.5),
                                                Text(
                                                  'schedule_order'.tr,
                                                  style: robotoBold.copyWith(
                                                    fontWeight: FontWeight.w600,
                                                    fontSize: 8.0,
                                                    color: isDarkMode ? const Color(0xFFFFB74D) : const Color(0xFFE88900),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Text(
                                              'available'.tr.isNotEmpty
                                                  ? 'available'.tr
                                                  : 'active'.tr,
                                              style: robotoMedium.copyWith(
                                                fontSize: 8.5,
                                                color: isDarkMode ? Colors.white : Colors.black54,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),

                                    if (isScheduleOrder &&
                                        ((isTakeAway &&
                                                store.pickupTime != null &&
                                                store.pickupTime!
                                                    .trim()
                                                    .isNotEmpty &&
                                                store.pickupTime!.trim() !=
                                                    'null') ||
                                            isDelivery))
                                      const SizedBox(width: 3),

                                    // 2. Store Pickup Chip (Only show if pickup_time is valid/not empty/not null)
                                    if (isTakeAway &&
                                        store.pickupTime != null &&
                                        store.pickupTime!.trim().isNotEmpty &&
                                        store.pickupTime!.trim() != 'null')
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 5.0,
                                          vertical: 2.5,
                                        ),
                                        decoration: BoxDecoration(
                                          color: isDarkMode
                                              ? const Color(0xFF1976D2).withValues(alpha: 0.18)
                                              : const Color(0xFFEAF3FF),
                                          borderRadius: BorderRadius.circular(
                                            6,
                                          ),
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Icon(
                                                  Icons.shopping_bag_outlined,
                                                  size: 10.5,
                                                  color: isDarkMode ? const Color(0xFF64B5F6) : const Color(0xFF1976D2),
                                                ),
                                                const SizedBox(width: 1.5),
                                                Flexible(
                                                  child: FittedBox(
                                                    fit: BoxFit.scaleDown,
                                                    alignment: AlignmentDirectional.centerStart,
                                                    child: Text(
                                                      'store_pickup'.tr,
                                                      maxLines: 1,
                                                      style: robotoBold.copyWith(
                                                        fontWeight: FontWeight.w600,
                                                        fontSize: 8.0,
                                                        color: isDarkMode ? const Color(0xFF64B5F6) : const Color(0xFF1976D2),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Text(
                                              store.pickupTime!.deliveryTimeTr,
                                              style: robotoMedium.copyWith(
                                                fontSize: 8.5,
                                                color: isDarkMode ? Colors.white : Colors.black54,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),

                                    if (isTakeAway &&
                                        store.pickupTime != null &&
                                        store.pickupTime!.trim().isNotEmpty &&
                                        store.pickupTime!.trim() != 'null' &&
                                        isDelivery)
                                      const SizedBox(width: 3),

                                    // 3. Delivery Chip
                                    if (isDelivery)
                                      Builder(
                                        builder: (context) {
                                          final bool isFreeDeliveryOffer =
                                              FreeDeliveryHelper.isFreeDeliveryOffer(
                                                store,
                                                distance: distance,
                                              );
                                          final String deliveryTitle =
                                              isFreeDeliveryOffer
                                              ? 'free_delivery'.tr
                                              : 'delivery'.tr;

                                          return Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 5.0,
                                              vertical: 2.5,
                                            ),
                                            decoration: BoxDecoration(
                                              color: isDarkMode
                                                  ? Theme.of(context).primaryColor.withValues(alpha: 0.22)
                                                  : const Color(0xFFEAF7ED),
                                              borderRadius:
                                                  BorderRadius.circular(6),
                                            ),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    Icon(
                                                      Icons.delivery_dining,
                                                      size: 11,
                                                      color: Theme.of(context).primaryColor,
                                                    ),
                                                    const SizedBox(width: 1.5),
                                                    Flexible(
                                                      child: FittedBox(
                                                        fit: BoxFit.scaleDown,
                                                        alignment: AlignmentDirectional.centerStart,
                                                        child: Text(
                                                          deliveryTitle,
                                                          maxLines: 1,
                                                          style: robotoBold
                                                              .copyWith(
                                                                fontWeight:
                                                                    FontWeight.w600,
                                                                fontSize: 8.0,
                                                                color: Theme.of(context).primaryColor,
                                                              ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                Text(
                                                  FreeDeliveryHelper.getDeliveryFeeDisplay(
                                                    store,
                                                    distance: distance,
                                                  ),
                                                  style: robotoMedium.copyWith(
                                                    fontSize: 8.5,
                                                    color: isDarkMode ? Colors.white : Colors.black54,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 2),
              Divider(height: 1, color: isDarkMode ? Colors.white.withValues(alpha: 0.08) : Colors.black12),
              const SizedBox(height: 2),

              // --- 3. BOTTOM FOOTER: Open Now | Min Order | Delivery Time | Distance (km) ---
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // 1. Open Now / Closed Pill: "Open Now •"
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6.0,
                      vertical: 2.0,
                    ),
                    decoration: BoxDecoration(
                      color: isOpen
                          ? (isDarkMode ? const Color(0xFF1B8A29).withValues(alpha: 0.2) : const Color(0xFFF3FAF4))
                          : (isDarkMode ? Colors.red.withValues(alpha: 0.2) : const Color(0xFFFFF1F1)),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 4.5,
                          height: 4.5,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isOpen
                                ? (isDarkMode ? const Color(0xFF4CAF50) : const Color(0xFF1B8A29))
                                : (isDarkMode ? const Color(0xFFEF5350) : Colors.red),
                          ),
                        ),
                        const SizedBox(width: 3.0),
                        Text(
                          isOpen ? 'open_now'.tr : 'closed'.tr,
                          style: robotoBold.copyWith(
                            fontSize: 9.0,
                            color: isOpen
                                ? (isDarkMode ? const Color(0xFF4CAF50) : const Color(0xFF1B8A29))
                                : (isDarkMode ? const Color(0xFFEF5350) : Colors.red),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Divider after Open/Closed
                  Container(width: 1, height: 11, color: isDarkMode ? Colors.white.withValues(alpha: 0.12) : Colors.grey.shade300),

                  // 2. Min Order: "Min. order SAR 30"
                  Flexible(
                    child: Text(
                      '${'min_order'.tr} ${store.minimumOrder?.toStringAsFixed(0) ?? '0'} $currencySymbol',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: robotoRegular.copyWith(
                        fontSize: 10.0,
                        color: isDarkMode ? Colors.white70 : Colors.black87,
                      ),
                    ),
                  ),

                  // Divider after Min Order
                  Container(width: 1, height: 11, color: isDarkMode ? Colors.white.withValues(alpha: 0.12) : Colors.grey.shade300),

                  // 3. Delivery Time: "15-40 min 🕒"
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.access_time_rounded,
                        size: 11.5,
                        color: isDarkMode ? Colors.white70 : Colors.black87,
                      ),
                      const SizedBox(width: 2),
                      Text(
                        (store.deliveryTime != null &&
                                store.deliveryTime!.isNotEmpty)
                            ? store.deliveryTime!.deliveryTimeTr
                            : 'delivery'.tr,
                        style: robotoRegular.copyWith(
                          fontSize: 10.0,
                          color: isDarkMode ? Colors.white70 : Colors.black87,
                        ),
                      ),
                    ],
                  ),

                  // Divider after Delivery Time
                  Container(width: 1, height: 11, color: isDarkMode ? Colors.white.withValues(alpha: 0.12) : Colors.grey.shade300),

                  // 4. Distance: "4.3 km 📍"
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.location_on_outlined,
                        size: 11.5,
                        color: isDarkMode ? Colors.white70 : Colors.black87,
                      ),
                      const SizedBox(width: 2),
                      Text(
                        '${distance.toStringAsFixed(1)} ${'km'.tr}',
                        style: robotoRegular.copyWith(
                          fontSize: 10.0,
                          color: isDarkMode ? Colors.white70 : Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class StoreCardWithDistanceShimmer extends StatelessWidget {
  const StoreCardWithDistanceShimmer({super.key, this.fromAllStore = false});
  final bool fromAllStore;

  @override
  Widget build(BuildContext context) {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    bool isSupermarket =
        Get.find<SplashController>().module?.moduleType ==
            AppConstants.grocery ||
        (Get.find<SplashController>().module?.moduleName
                ?.toLowerCase()
                .contains('super') ??
            false);

    return Container(
      width: fromAllStore
          ? double.infinity
          : MediaQuery.of(context).size.width * 0.94,
      margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isDarkMode ? Colors.white.withValues(alpha: 0.08) : Colors.grey.shade100,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: isDarkMode ? Colors.black.withValues(alpha: 0.25) : Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            spreadRadius: 0,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Shimmer(
        duration: const Duration(seconds: 2),
        enabled: true,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 6.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Store Logo 62x62
                  Container(
                    width: 62,
                    height: 62,
                    decoration: BoxDecoration(
                      color: Theme.of(context).shadowColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  const SizedBox(width: 8),

                  // Middle details
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Row 1: Title + Heart
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              height: 11,
                              width: 140,
                              decoration: BoxDecoration(
                                color: Theme.of(context).shadowColor,
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                            Container(
                              height: 16,
                              width: 16,
                              decoration: BoxDecoration(
                                color: Theme.of(context).shadowColor,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),

                        // Row 2: Same store prices badge
                        Container(
                          height: 10,
                          width: 80,
                          decoration: BoxDecoration(
                            color: Theme.of(context).shadowColor,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                        const SizedBox(height: 5),

                        // Row 3: Rating + Pickup Badge (Supermarket) + Delivery Badge
                        Row(
                          children: [
                            Container(
                              height: 9,
                              width: 35,
                              decoration: BoxDecoration(
                                color: Theme.of(context).shadowColor,
                                borderRadius: BorderRadius.circular(3),
                              ),
                            ),
                            const Spacer(),
                            if (isSupermarket) ...[
                              Container(
                                height: 13,
                                width: 56,
                                decoration: BoxDecoration(
                                  color: Theme.of(context).shadowColor,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                              const SizedBox(width: 4),
                            ],
                            Container(
                              height: 13,
                              width: 48,
                              decoration: BoxDecoration(
                                color: Theme.of(context).shadowColor,
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),

              // Bottom Status Row (Open now | Min order | Time | Distance)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    height: 8,
                    width: 45,
                    decoration: BoxDecoration(
                      color: Theme.of(context).shadowColor,
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                  Container(
                    height: 8,
                    width: 55,
                    decoration: BoxDecoration(
                      color: Theme.of(context).shadowColor,
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                  Container(
                    height: 8,
                    width: 50,
                    decoration: BoxDecoration(
                      color: Theme.of(context).shadowColor,
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                  Container(
                    height: 8,
                    width: 40,
                    decoration: BoxDecoration(
                      color: Theme.of(context).shadowColor,
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

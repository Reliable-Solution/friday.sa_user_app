import 'package:friday_sa/features/store/controllers/store_controller.dart';
import 'package:friday_sa/features/splash/controllers/splash_controller.dart';
import 'package:friday_sa/features/favourite/controllers/favourite_controller.dart';
import 'package:friday_sa/features/address/domain/models/address_model.dart';
import 'package:friday_sa/features/store/domain/models/store_model.dart';
import 'package:friday_sa/helper/auth_helper.dart';
import 'package:friday_sa/helper/price_converter.dart';
import 'package:friday_sa/helper/responsive_helper.dart';
import 'package:friday_sa/helper/route_helper.dart';
import 'package:friday_sa/helper/date_converter.dart';
import 'package:friday_sa/util/dimensions.dart';
import 'package:friday_sa/util/styles.dart';
import 'package:friday_sa/common/widgets/custom_image.dart';
import 'package:friday_sa/common/widgets/custom_snackbar.dart';
import 'package:friday_sa/helper/free_delivery_helper.dart';
import 'package:friday_sa/helper/address_helper.dart';
import 'package:geolocator/geolocator.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:friday_sa/helper/string_extension.dart';

class StoreDescriptionViewWidget extends StatelessWidget {
  const StoreDescriptionViewWidget({super.key, required this.store});
  final Store? store;

  @override
  Widget build(BuildContext context) {
    bool isAvailable = Get.find<StoreController>().isStoreOpenNow(
      store!.active!,
      store!.schedules,
    );
    Color? textColor = ResponsiveHelper.isDesktop(context)
        ? Colors.white
        : null;

    if (ResponsiveHelper.isDesktop(context)) {
      return Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
            child: Stack(
              children: [
                CustomImage(
                  image: '${store!.logoFullUrl}',
                  height: 140,
                  width: 140,
                  fit: BoxFit.cover,
                ),
                if (!isAvailable)
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      height: 30,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.vertical(
                          bottom: Radius.circular(Dimensions.radiusSmall),
                        ),
                        color: Colors.black.withValues(alpha: 0.6),
                      ),
                      child: Text(
                        'closed_now'.tr,
                        textAlign: TextAlign.center,
                        style: robotoRegular.copyWith(
                          color: Colors.white,
                          fontSize: Dimensions.fontSizeSmall,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: Dimensions.paddingSizeDefault),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          Flexible(
                            child: Text(
                              store!.name!,
                              style: robotoBold.copyWith(
                                fontSize: Dimensions.fontSizeExtraLarge,
                                color: textColor,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          if (store!.featured == 1) ...[
                            const SizedBox(width: 6),
                            Icon(
                              Icons.stars,
                              color: Theme.of(context).primaryColor,
                              size: 20,
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(width: Dimensions.paddingSizeSmall),
                    GetBuilder<FavouriteController>(
                      builder: (favouriteController) {
                        bool isWished = favouriteController.wishStoreIdList
                            .contains(store!.id);
                        return InkWell(
                          onTap: () {
                            if (AuthHelper.isLoggedIn()) {
                              isWished
                                  ? favouriteController.removeFromFavouriteList(
                                      store!.id,
                                      true,
                                    )
                                  : favouriteController.addToFavouriteList(
                                      null,
                                      store?.id,
                                      true,
                                    );
                            } else {
                              showCustomSnackBar('you_are_not_logged_in'.tr);
                            }
                          },
                          child: Container(
                            padding: const EdgeInsets.all(
                              Dimensions.paddingSizeExtraSmall,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(
                                Dimensions.radiusSmall,
                              ),
                              border: Border.all(color: Colors.white),
                            ),
                            child: Center(
                              child: Row(
                                children: [
                                  Icon(
                                    isWished
                                        ? Icons.favorite
                                        : Icons.favorite_border,
                                    color: Colors.white,
                                    size: 14,
                                  ),
                                  const SizedBox(
                                    width: Dimensions.paddingSizeExtraSmall,
                                  ),
                                  Text(
                                    'wish_list'.tr,
                                    style: robotoRegular.copyWith(
                                      fontWeight: FontWeight.w200,
                                      color: Colors.white,
                                      fontSize: Dimensions.fontSizeSmall,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
                const SizedBox(height: Dimensions.paddingSizeDefault),
                Text(
                  store!.address ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: robotoRegular.copyWith(
                    fontSize: Dimensions.fontSizeSmall,
                    color: Theme.of(context).disabledColor,
                  ),
                ),
                const SizedBox(height: Dimensions.paddingSizeSmall),
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  alignment: WrapAlignment.start,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    if (store!.delivery ?? false)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.green.shade100,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.delivery_dining_outlined,
                              color: Colors.green.shade900,
                              size: 12,
                            ),
                            const SizedBox(width: 3),
                            Text(
                              'home_delivery'.tr,
                              style: robotoBold.copyWith(
                                fontSize: 11,
                                color: Colors.green.shade900,
                              ),
                            ),
                          ],
                        ),
                      ),
                    if (store!.takeAway ?? false)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.yellow.shade100,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.shopping_bag_outlined,
                              color: Colors.green.shade900,
                              size: 12,
                            ),
                            const SizedBox(width: 3),
                            Text(
                              'pickup'.tr,
                              style: robotoBold.copyWith(
                                fontSize: 11,
                                color: Colors.green.shade900,
                              ),
                            ),
                          ],
                        ),
                      ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.blue.shade200,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.local_offer_outlined,
                            color: Colors.green.shade900,
                            size: 12,
                          ),
                          const SizedBox(width: 3),
                          Text(
                            'in_store_price'.tr,
                            style: robotoBold.copyWith(
                              fontSize: 11,
                              color: Colors.green.shade900,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: Dimensions.paddingSizeSmall),
                Row(
                  children: [
                    Text(
                      'minimum_order_amount'.tr,
                      style: robotoRegular.copyWith(
                        fontSize: Dimensions.fontSizeExtraSmall,
                        color: Theme.of(context).disabledColor,
                      ),
                    ),
                    const SizedBox(width: Dimensions.paddingSizeExtraSmall),
                    Text(
                      PriceConverter.convertPrice(store!.minimumOrder),
                      style: robotoMedium.copyWith(
                        fontSize: Dimensions.fontSizeExtraSmall,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      );
    }

    // Mobile View - Modern Store Header Card Design
    num rawDist = (store!.distance != null && store!.distance! > 0)
        ? (store!.distance! > 100 ? store!.distance! / 1000 : store!.distance!)
        : 0;
    if (rawDist == 0 && store!.latitude != null && store!.longitude != null) {
      try {
        final userAddress = AddressHelper.getUserAddressFromSharedPref();
        if (userAddress?.latitude != null && userAddress?.longitude != null) {
          rawDist =
              Geolocator.distanceBetween(
                double.parse(store!.latitude!),
                double.parse(store!.longitude!),
                double.parse(userAddress!.latitude!),
                double.parse(userAddress.longitude!),
              ) /
              1000;
        }
      } catch (_) {}
    }
    num distance = double.tryParse(rawDist.toStringAsFixed(1)) ?? rawDist;

    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.topCenter,
      children: [
        // Content Card
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(8, 28, 8, 2),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: const BorderRadius.vertical(
              bottom: Radius.circular(20),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Store Title
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Flexible(
                    child: Text(
                      store!.name ?? '',
                      style: robotoBold.copyWith(fontSize: 13),
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (store!.featured == 1) ...[
                    const SizedBox(width: 4),
                    Icon(
                      Icons.stars,
                      color: Theme.of(context).primaryColor,
                      size: 14,
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 2),

              // Rating Row
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    store!.avgRating != null
                        ? store!.avgRating!.toStringAsFixed(1)
                        : '0.0',
                    style: robotoBold.copyWith(
                      fontSize: 12,
                      color: Theme.of(context).brightness == Brightness.dark ? Colors.white : Colors.black87,
                    ),
                  ),
                  const SizedBox(width: 3),
                  const Icon(
                    Icons.star_rounded,
                    color: Color(0xFF0F8A42),
                    size: 15,
                  ),
                  Text(
                    ' (${store!.ratingCount ?? 0})',
                    style: robotoMedium.copyWith(
                      fontSize: 11,
                      color: Theme.of(context).brightness == Brightness.dark ? Colors.white70 : Colors.black87,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 2),

              // Badges Row: [ Same store prices (Blue) ]
              Builder(
                builder: (context) {
                  final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
                  final bool isTakeAway = store?.takeAway ?? false;

                  if (!isTakeAway) {
                    return const SizedBox();
                  }

                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // 1. Same store prices Tag
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 1.5,
                            ),
                            decoration: BoxDecoration(
                              color: isDarkMode
                                  ? const Color(0xFF2563EB).withValues(alpha: 0.18)
                                  : const Color(0xFFEEF4FF),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'same_store_prices'.tr,
                                  style: robotoMedium.copyWith(
                                    color: isDarkMode
                                        ? const Color(0xFF60A5FA)
                                        : const Color(0xFF2563EB),
                                    fontSize: 9.5,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                SameStorePriceTagIcon(
                                  color: isDarkMode
                                      ? const Color(0xFF60A5FA)
                                      : const Color(0xFF2563EB),
                                  size: 10,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 2),
                    ],
                  );
                },
              ),

              // Option Cards (Left: Schedule Order, Middle: Store Pickup, Right: Delivery)
              Builder(
                builder: (context) {
                  final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
                  final bool isScheduleOrder = store?.scheduleOrder ?? false;
                  final bool isTakeAway =
                      (store?.takeAway ?? false) &&
                      store?.pickupTime != null &&
                      store!.pickupTime!.trim().isNotEmpty &&
                      store!.pickupTime!.trim() != 'null';
                  final bool isDelivery = store?.delivery ?? true;

                  return Row(
                    children: [
                      // 1. Schedule Order Card (Left)
                      if (isScheduleOrder)
                        Expanded(
                          child: Container(
                            height: 44,
                            padding: const EdgeInsets.symmetric(
                              vertical: 1.5,
                              horizontal: 2,
                            ),
                            decoration: BoxDecoration(
                              color: isDarkMode
                                  ? const Color(0xFFE88900).withValues(alpha: 0.18)
                                  : const Color(0xFFFFF5E1),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: isDarkMode
                                    ? Colors.white.withValues(alpha: 0.08)
                                    : const Color(0xFFFFF5E1),
                                width: 1,
                              ),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Flexible(
                                      child: Text(
                                        'schedule_order'.tr,
                                        style: robotoBold.copyWith(
                                          fontSize: 10,
                                          color: isDarkMode
                                              ? const Color(0xFFFFB74D)
                                              : const Color(0xFFE88900),
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    const SizedBox(width: 2),
                                    Icon(
                                      Icons.schedule_rounded,
                                      color: isDarkMode
                                          ? const Color(0xFFFFB74D)
                                          : const Color(0xFFE88900),
                                      size: 12,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 1),
                                Text(
                                  'available'.tr.isNotEmpty
                                      ? 'available'.tr
                                      : 'active'.tr,
                                  style: robotoMedium.copyWith(
                                    fontSize: 8.5,
                                    color: isDarkMode
                                        ? Colors.white70
                                        : const Color(0xFF374151),
                                    height: 1.0,
                                  ),
                                  textAlign: TextAlign.center,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        ),

                      // 2. Store Pickup Card (Middle)
                      if (isTakeAway) ...[
                        if (isScheduleOrder) const SizedBox(width: 4),
                        Expanded(
                          child: Container(
                            height: 44,
                            padding: const EdgeInsets.symmetric(
                              vertical: 1.5,
                              horizontal: 2,
                            ),
                            decoration: BoxDecoration(
                              color: isDarkMode
                                  ? const Color(0xFF1976D2).withValues(alpha: 0.18)
                                  : const Color(0xFFEAF3FF),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: isDarkMode
                                    ? Colors.white.withValues(alpha: 0.08)
                                    : const Color(0xFFFEE6D0),
                                width: 1,
                              ),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Flexible(
                                      child: Text(
                                        'store_pickup'.tr,
                                        style: robotoBold.copyWith(
                                          fontSize: 10,
                                          color: isDarkMode
                                              ? const Color(0xFF64B5F6)
                                              : const Color(0xFF1976D2),
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    const SizedBox(width: 2),
                                    Icon(
                                      Icons.shopping_bag_outlined,
                                      color: isDarkMode
                                          ? const Color(0xFF64B5F6)
                                          : const Color(0xFF1976D2),
                                      size: 12,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 1),
                                Text(
                                  '${'ready_in'.tr} ${store!.pickupTime!.deliveryTimeTr}',
                                  style: robotoMedium.copyWith(
                                    fontSize: 8.5,
                                    color: isDarkMode
                                        ? Colors.white70
                                        : const Color(0xFF374151),
                                    height: 1.0,
                                  ),
                                  textAlign: TextAlign.center,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],

                      // 3. Delivery Card (Right)
                      if (isDelivery) ...[
                        if (isScheduleOrder || isTakeAway)
                          const SizedBox(width: 4),
                        Expanded(
                          child: Container(
                            height: 44,
                            padding: const EdgeInsets.symmetric(
                              vertical: 1.5,
                              horizontal: 2,
                            ),
                            decoration: BoxDecoration(
                              color: isDarkMode
                                  ? Theme.of(context).primaryColor.withValues(alpha: 0.22)
                                  : const Color(0xFFEAF7ED),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: isDarkMode
                                    ? Colors.white.withValues(alpha: 0.08)
                                    : const Color(0xFFEAF7ED),
                                width: 1,
                              ),
                            ),
                            child: Builder(
                              builder: (context) {
                                final bool isFreeDeliveryOffer =
                                    FreeDeliveryHelper.isFreeDeliveryOffer(
                                      store,
                                      distance: distance,
                                    );
                                final String deliveryTitle = isFreeDeliveryOffer
                                    ? 'free_delivery'.tr
                                    : 'delivery'.tr;

                                return Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Flexible(
                                          child: Text(
                                            deliveryTitle,
                                            style: robotoBold.copyWith(
                                              fontSize: 10,
                                              color: Theme.of(context).primaryColor,
                                            ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            textAlign: TextAlign.center,
                                          ),
                                        ),
                                        const SizedBox(width: 2),
                                        Icon(
                                          Icons.delivery_dining,
                                          color: Theme.of(context).primaryColor,
                                          size: 13,
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 1),
                                    Text(
                                      FreeDeliveryHelper.getDeliveryFeeDisplay(
                                        store,
                                        distance: distance,
                                      ),
                                      style: robotoMedium.copyWith(
                                        fontSize: 8.5,
                                        color: isDarkMode
                                            ? Colors.white70
                                            : const Color(0xFF374151),
                                        height: 1.0,
                                      ),
                                      textAlign: TextAlign.center,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                );
                              },
                            ),
                          ),
                        ),
                      ],
                    ],
                  );
                },
              ),
              const SizedBox(height: 2),

              // Secondary Meta Info Card Box
              Builder(
                builder: (context) {
                  final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
                  return Container(
                    padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 6),
                    decoration: BoxDecoration(
                      color: isDarkMode ? Theme.of(context).cardColor : const Color(0xFFFAFAFA),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isDarkMode ? Colors.white.withValues(alpha: 0.08) : const Color(0xFFECECEC),
                        width: 1,
                      ),
                      boxShadow: isDarkMode
                          ? [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.2),
                                blurRadius: 6,
                                offset: const Offset(0, 2),
                              ),
                            ]
                          : null,
                    ),
                    child: IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          // 1. Open status & Dynamic Closing Time (flex: 10)
                          Expanded(
                            flex: 10,
                            child: Builder(
                              builder: (context) {
                                String timeStatus = '';
                                if (store!.schedules != null &&
                                    store!.schedules!.isNotEmpty) {
                                  int weekday = DateTime.now().weekday;
                                  if (weekday == 7) weekday = 0;
                                  for (var s in store!.schedules!) {
                                    if (s.day == weekday) {
                                      if (isAvailable && s.closingTime != null) {
                                        String formattedClose =
                                            DateConverter.convertTimeToTime(
                                              s.closingTime!,
                                            );
                                        timeStatus =
                                            '${'until'.tr} $formattedClose';
                                      } else if (!isAvailable &&
                                          s.openingTime != null) {
                                        String formattedOpen =
                                            DateConverter.convertTimeToTime(
                                              s.openingTime!,
                                            );
                                        timeStatus =
                                            '${'opens_at'.tr} $formattedOpen';
                                      }
                                      break;
                                    }
                                  }
                                }
                                if (timeStatus.isEmpty) {
                                  timeStatus = isAvailable
                                      ? '${'until'.tr} 12:00 AM'
                                      : 'opens_tomorrow'.tr;
                                }

                                return Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.access_time_rounded,
                                      color: isAvailable
                                          ? (isDarkMode ? const Color(0xFF4CAF50) : const Color(0xFF1B8A29))
                                          : (isDarkMode ? const Color(0xFFEF5350) : Colors.red),
                                      size: 20,
                                    ),
                                    const SizedBox(width: 5),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            isAvailable
                                                ? 'open_now'.tr
                                                : 'closed_now'.tr,
                                            style: robotoBold.copyWith(
                                              fontSize: 11,
                                              color: isAvailable
                                                  ? (isDarkMode ? const Color(0xFF4CAF50) : const Color(0xFF1B8A29))
                                                  : (isDarkMode ? const Color(0xFFEF5350) : Colors.red),
                                            ),
                                            maxLines: 2,
                                          ),
                                          const SizedBox(height: 1),
                                          Text(
                                            timeStatus,
                                            style: robotoRegular.copyWith(
                                              fontSize: 9.5,
                                              color: isDarkMode
                                                  ? Colors.white60
                                                  : const Color(0xFF4B5563),
                                            ),
                                            maxLines: 2,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                          ),
                          Container(
                            width: 1,
                            margin: const EdgeInsets.symmetric(
                              horizontal: 4,
                              vertical: 2,
                            ),
                            color: isDarkMode
                                ? Colors.white.withValues(alpha: 0.1)
                                : const Color(0xFFE5E7EB),
                          ),

                          // 2. Location / Address & Distance (km) (flex: 11)
                          Expanded(
                            flex: 11,
                            child: InkWell(
                              onTap: () {
                                if (store!.latitude != null &&
                                    store!.longitude != null) {
                                  Get.toNamed(
                                    RouteHelper.getMapRoute(
                                      AddressModel(
                                        id: store!.id,
                                        address: store!.address,
                                        latitude: store!.latitude,
                                        longitude: store!.longitude,
                                        contactPersonNumber: '',
                                        contactPersonName: '',
                                        addressType: '',
                                      ),
                                      'store',
                                      Get.find<SplashController>()
                                          .getModuleConfig(
                                            Get.find<SplashController>()
                                                .module!
                                                .moduleType,
                                          )
                                          .newVariation!,
                                      storeName: store!.name,
                                    ),
                                  );
                                }
                              },
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.location_on_outlined,
                                    color: isDarkMode
                                        ? Colors.white70
                                        : Colors.black87,
                                    size: 20,
                                  ),
                                  const SizedBox(width: 5),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          _formatCityCountry(
                                            store!.address,
                                            store!.name,
                                          ),
                                          style: robotoBold.copyWith(
                                            fontSize: 11,
                                            color: isDarkMode
                                                ? Colors.white
                                                : const Color(0xFF1F2937),
                                          ),
                                          maxLines: 2,
                                        ),
                                        const SizedBox(height: 1),
                                        Text(
                                          '${distance.toStringAsFixed(1)} ${'km'.tr}',
                                          style: robotoRegular.copyWith(
                                            fontSize: 9.5,
                                            color: isDarkMode
                                                ? Colors.white60
                                                : const Color(0xFF4B5563),
                                          ),
                                          maxLines: 2,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Container(
                            width: 1,
                            margin: const EdgeInsets.symmetric(
                              horizontal: 4,
                              vertical: 2,
                            ),
                            color: isDarkMode
                                ? Colors.white.withValues(alpha: 0.1)
                                : const Color(0xFFE5E7EB),
                          ),

                          // 3. Minimum Order (flex: 9)
                          Expanded(
                            flex: 9,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                MinimumOrderWalletIcon(
                                  color: isDarkMode
                                      ? Colors.white70
                                      : Colors.black87,
                                  size: 20,
                                ),
                                const SizedBox(width: 5),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        'min_order'.tr,
                                        style: robotoRegular.copyWith(
                                          fontSize: 9.5,
                                          color: isDarkMode
                                              ? Colors.white60
                                              : const Color(0xFF4B5563),
                                        ),
                                        maxLines: 2,
                                      ),
                                      const SizedBox(height: 1),
                                      Text(
                                        PriceConverter.convertPrice(
                                          store!.minimumOrder,
                                        ),
                                        style: robotoBold.copyWith(
                                          fontSize: 11,
                                          color: isDarkMode
                                              ? Colors.white
                                              : const Color(0xFF1F2937),
                                        ),
                                        maxLines: 2,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),

        // Floating Store Logo Avatar
        Positioned(
          top: -34,
          child: Container(
            height: 60,
            width: 60,
            padding: const EdgeInsets.all(2.5),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  blurRadius: 8,
                  spreadRadius: 1.5,
                ),
              ],
            ),
            child: ClipOval(
              child: Container(
                color: Theme.of(context).cardColor,
                padding: const EdgeInsets.all(2),
                child: CustomImage(
                  image: '${store!.logoFullUrl}',
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class SameStorePriceTagIcon extends StatelessWidget {
  final Color color;
  final double size;
  const SameStorePriceTagIcon({super.key, required this.color, this.size = 14});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: ExactPriceTagPainter(color: color),
    );
  }
}

class ExactPriceTagPainter extends CustomPainter {
  final Color color;
  ExactPriceTagPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final strokePaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.13
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path = Path();
    path.moveTo(w * 0.52, h * 0.06);
    path.lineTo(w * 0.88, h * 0.06);
    path.quadraticBezierTo(w * 0.96, h * 0.06, w * 0.96, h * 0.14);
    path.lineTo(w * 0.96, h * 0.50);
    path.quadraticBezierTo(w * 0.96, h * 0.56, w * 0.91, h * 0.61);
    path.lineTo(w * 0.50, h * 0.94);
    path.quadraticBezierTo(w * 0.44, h * 0.98, w * 0.38, h * 0.94);
    path.lineTo(w * 0.06, h * 0.58);
    path.quadraticBezierTo(w * 0.02, h * 0.52, w * 0.06, h * 0.46);
    path.close();

    canvas.drawPath(path, strokePaint);

    final holePaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.11;

    canvas.drawCircle(Offset(w * 0.72, h * 0.28), w * 0.09, holePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class MinimumOrderWalletIcon extends StatelessWidget {
  final Color color;
  final double size;
  const MinimumOrderWalletIcon({
    super.key,
    required this.color,
    this.size = 20,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: _MinimumOrderWalletPainter(color: color),
    );
  }
}

class _MinimumOrderWalletPainter extends CustomPainter {
  final Color color;
  _MinimumOrderWalletPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final strokePaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.08
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    // Outer wallet pouch body
    final bodyPath = Path();
    bodyPath.moveTo(w * 0.16, h * 0.38);
    bodyPath.lineTo(w * 0.16, h * 0.76);
    bodyPath.quadraticBezierTo(w * 0.16, h * 0.90, w * 0.30, h * 0.90);
    bodyPath.lineTo(w * 0.70, h * 0.90);
    bodyPath.quadraticBezierTo(w * 0.84, h * 0.90, w * 0.84, h * 0.76);
    bodyPath.lineTo(w * 0.84, h * 0.38);
    bodyPath.quadraticBezierTo(w * 0.84, h * 0.28, w * 0.70, h * 0.28);
    bodyPath.lineTo(w * 0.30, h * 0.28);
    bodyPath.quadraticBezierTo(w * 0.16, h * 0.28, w * 0.16, h * 0.38);
    canvas.drawPath(bodyPath, strokePaint);

    // Top cap/lid flap
    final flapPath = Path();
    flapPath.moveTo(w * 0.28, h * 0.28);
    flapPath.lineTo(w * 0.34, h * 0.14);
    flapPath.quadraticBezierTo(w * 0.50, h * 0.09, w * 0.66, h * 0.14);
    flapPath.lineTo(w * 0.72, h * 0.28);
    canvas.drawPath(flapPath, strokePaint);

    // Left & Right side clips
    final fillPaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.07
      ..strokeCap = StrokeCap.round;

    final leftClip = Path();
    leftClip.moveTo(w * 0.16, h * 0.46);
    leftClip.quadraticBezierTo(w * 0.28, h * 0.46, w * 0.28, h * 0.55);
    leftClip.quadraticBezierTo(w * 0.28, h * 0.64, w * 0.16, h * 0.64);
    canvas.drawPath(leftClip, fillPaint);

    final rightClip = Path();
    rightClip.moveTo(w * 0.84, h * 0.46);
    rightClip.quadraticBezierTo(w * 0.72, h * 0.46, w * 0.72, h * 0.55);
    rightClip.quadraticBezierTo(w * 0.72, h * 0.64, w * 0.84, h * 0.64);
    canvas.drawPath(rightClip, fillPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

String _formatCityCountry(String? address, [String? storeName]) {
  if (address == null || address.trim().isEmpty) {
    return 'location'.tr;
  }

  String cleanAddress = address.trim();

  // If address starts with or contains store name, strip it
  if (storeName != null && storeName.trim().isNotEmpty) {
    String name = storeName.trim();
    if (cleanAddress.toLowerCase().startsWith(name.toLowerCase())) {
      cleanAddress = cleanAddress.substring(name.length).trim();
      cleanAddress = cleanAddress.replaceFirst(RegExp(r'^[,:\-\s]+'), '');
    }
  }

  // Split by comma or hyphen
  List<String> parts = cleanAddress
      .split(RegExp(r'[,،]'))
      .map((p) => p.trim())
      .where((p) => p.isNotEmpty)
      .toList();

  if (parts.isEmpty) {
    return cleanAddress.isNotEmpty
        ? cleanAddress
        : (storeName ?? 'location'.tr);
  }

  // Filter out parts that equal store name
  if (storeName != null && storeName.isNotEmpty) {
    parts = parts
        .where((p) => !p.toLowerCase().contains(storeName.toLowerCase()))
        .toList();
  }

  if (parts.isEmpty) {
    return cleanAddress;
  }

  if (parts.length >= 2) {
    return '${parts[parts.length - 2]}, ${parts.last}';
  }

  return parts.last;
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer_animation/shimmer_animation.dart';
import 'package:friday_sa/common/widgets/cart_count_view.dart';
import 'package:friday_sa/common/widgets/custom_asset_image_widget.dart';
import 'package:friday_sa/common/widgets/custom_favourite_widget.dart';
import 'package:friday_sa/features/item/controllers/item_controller.dart';
import 'package:friday_sa/features/language/controllers/language_controller.dart';
import 'package:friday_sa/features/splash/controllers/splash_controller.dart';
import 'package:friday_sa/features/favourite/controllers/favourite_controller.dart';
import 'package:friday_sa/features/item/domain/models/item_model.dart';
import 'package:friday_sa/common/models/module_model.dart';
import 'package:friday_sa/helper/date_converter.dart';
import 'package:friday_sa/helper/price_converter.dart';
import 'package:friday_sa/helper/string_extension.dart';
import 'package:friday_sa/util/images.dart';
import 'package:friday_sa/util/styles.dart';
import 'package:friday_sa/common/widgets/custom_image.dart';
import 'package:friday_sa/common/widgets/not_available_widget.dart';
import 'package:friday_sa/common/widgets/organic_tag.dart';
import 'package:friday_sa/common/widgets/custom_snackbar.dart';

class FavItemCardWidget extends StatelessWidget {
  final Item item;
  final int index;
  final int? length;
  final bool isCampaign;
  final bool isFeatured;
  final bool inStore;
  final bool isCompact;

  const FavItemCardWidget({
    super.key,
    required this.item,
    required this.index,
    this.length,
    this.isCampaign = false,
    this.isFeatured = false,
    this.inStore = false,
    this.isCompact = false,
  });

  @override
  Widget build(BuildContext context) {
    final bool ltr = Get.find<LocalizationController>().isLtr;
    final double radius = isCompact ? 14 : 18;

    num discount = (item.storeDiscount == 0 || isCampaign)
        ? item.discount ?? 0
        : item.storeDiscount ?? 0;
    String discountType = (item.storeDiscount == 0 || isCampaign)
        ? item.discountType ?? 'percent'
        : 'percent';

    bool isAvailable = DateConverter.isAvailable(
      item.availableTimeStarts,
      item.availableTimeEnds,
    );

    bool isFoodModule =
        Get.find<SplashController>().module != null &&
        Get.find<SplashController>().module!.moduleType == 'food';
    if (isFoodModule) {
      isAvailable = true;
    }

    final bool isStockConfigured =
        Get.find<SplashController>().configModel?.moduleConfig?.module?.stock ??
        false;
    final bool isOutOfStock =
        isStockConfigured && (item.stock != null && item.stock! <= 0);

    String genericName = '';
    if (item.genericName != null && item.genericName!.isNotEmpty) {
      for (String name in item.genericName!) {
        genericName += name;
      }
    }

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        color: Get.isDarkMode ? const Color(0xFF1E1E1E) : Colors.white,
        border: Border.all(
          color: Get.isDarkMode
              ? Colors.white.withValues(alpha: 0.06)
              : Colors.black.withValues(alpha: 0.03),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: Get.isDarkMode ? 0.35 : 0.04),
            blurRadius: isCompact ? 8 : 12,
            spreadRadius: 1,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(radius),
            onTap: () {
              if (item.storeOpen == 0 || item.storeActive == false) {
                showCustomSnackBar('this_store_is_closed_now'.tr);
              } else {
                if (isFeatured &&
                    Get.find<SplashController>().moduleList != null) {
                  for (ModuleModel module
                      in Get.find<SplashController>().moduleList!) {
                    if (module.id == item.moduleId) {
                      Get.find<SplashController>().setModule(module);
                      break;
                    }
                  }
                }
                Get.find<ItemController>().navigateToItemPage(
                  item,
                  context,
                  inStore: inStore,
                  isCampaign: isCampaign,
                );
              }
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1. Top Section - Full Width Image Cover
                Expanded(
                  flex: isCompact ? 10 : 12,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(radius),
                          ),
                          child: CustomImage(
                            image: item.imageFullUrl ?? '',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),

                      // Bottom gradient sheet overlay over image
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.black.withValues(alpha: 0.15),
                                Colors.transparent,
                                Colors.black.withValues(alpha: 0.05),
                              ],
                            ),
                          ),
                        ),
                      ),

                      // Floating Organic / Generic Tag
                      OrganicTag(item: item, placeInImage: true),

                      // Unavailability or Out of Stock overlay
                      if (!isAvailable || isOutOfStock)
                        Positioned.fill(
                          child: NotAvailableWidget(
                            isStore: false,
                            radius: radius,
                            isOutOfStock: isOutOfStock,
                          ),
                        ),

                      // Elegant Floating Favorite heart button
                      Positioned(
                        top: isCompact ? 6 : 8,
                        right: ltr ? (isCompact ? 6 : 8) : null,
                        left: ltr ? null : (isCompact ? 6 : 8),
                        child: Container(
                          width: isCompact ? 24 : 28,
                          height: isCompact ? 24 : 28,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withValues(alpha: 0.9),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.15),
                                blurRadius: 4,
                                spreadRadius: 0,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: GetBuilder<FavouriteController>(
                            builder: (favouriteController) {
                              bool isWished = favouriteController.wishItemIdList
                                  .contains(item.id);
                              return Center(
                                child: CustomFavouriteWidget(
                                  isWished: isWished,
                                  isStore: false,
                                  store: null,
                                  item: item,
                                  size: isCompact ? 14 : 18,
                                ),
                              );
                            },
                          ),
                        ),
                      ),

                      // Discount tag floating bottom-left
                      if (discount > 0)
                        Positioned(
                          bottom: isCompact ? 6 : 8,
                          left: ltr ? (isCompact ? 6 : 8) : null,
                          right: ltr ? null : (isCompact ? 6 : 8),
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: isCompact ? 6 : 8,
                              vertical: isCompact ? 2 : 3,
                            ),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFFEF4444), Color(0xFFDC2626)],
                              ),
                              borderRadius: BorderRadius.circular(
                                isCompact ? 6 : 8,
                              ),
                            ),
                            child: Text(
                              discountType == 'percent'
                                  ? '-$discount%'
                                  : '-$discount ${Get.find<SplashController>().configModel!.currencySymbol}',
                              style: robotoBold.copyWith(
                                fontSize: isCompact ? 9 : 10,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),

                // 2. Bottom Section - Details Container
                Expanded(
                  flex: isCompact ? 10 : 11,
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: isCompact ? 8 : 10,
                      vertical: isCompact ? 4 : 6,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Category / Generic subtitle with Store/Location Icon
                        Row(
                          children: [
                            Icon(
                              Icons.store_mall_directory_rounded,
                              size: isCompact ? 10 : 11,
                              color: Theme.of(context).disabledColor,
                            ),
                            const SizedBox(width: 3),
                            Expanded(
                              child: Text(
                                genericName.isNotEmpty
                                    ? genericName
                                    : (item.storeName ?? ''),
                                style: robotoMedium.copyWith(
                                  fontSize: isCompact ? 9.5 : 10,
                                  color: Theme.of(context).disabledColor,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 2),

                        // Bold title
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Flexible(
                              child: Text(
                                item.name ?? '',
                                style: robotoBold.copyWith(
                                  fontSize: isCompact ? 11.5 : 12.5,
                                  color: Theme.of(
                                    context,
                                  ).textTheme.bodyLarge!.color,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            if (Get.find<SplashController>()
                                    .configModel!
                                    .moduleConfig!
                                    .module!
                                    .vegNonVeg! &&
                                Get.find<SplashController>()
                                    .configModel!
                                    .toggleVegNonVeg!) ...[
                              const SizedBox(width: 4),
                              Image.asset(
                                item.veg == 0
                                    ? Images.nonVegImage
                                    : Images.vegImage,
                                height: isCompact ? 9 : 10,
                                width: isCompact ? 9 : 10,
                                fit: BoxFit.contain,
                              ),
                            ],
                          ],
                        ),

                        SizedBox(height: isCompact ? 1 : 3),

                        // Rating, Delivery Time & Halal Tags Row
                        Row(
                          children: [
                            if (item.avgRating! > 0) ...[
                              Icon(
                                Icons.star_rounded,
                                size: isCompact ? 12 : 14,
                                color: Colors.amber.shade700,
                              ),
                              const SizedBox(width: 2),
                              Text(
                                item.avgRating!.toStringAsFixed(1),
                                style: robotoBold.copyWith(
                                  fontSize: isCompact ? 9.5 : 10,
                                ),
                              ),
                              const SizedBox(width: 5),
                            ],

                            // Dynamic Delivery Time
                            if (item.deliveryTime != null &&
                                item.deliveryTime!.isNotEmpty) ...[
                              Icon(
                                Icons.access_time_filled_rounded,
                                size: isCompact ? 10 : 12,
                                color: Theme.of(context).disabledColor,
                              ),
                              const SizedBox(width: 2),
                              Text(
                                item.deliveryTime!.deliveryTimeTr,
                                style: robotoMedium.copyWith(
                                  fontSize: isCompact ? 9.5 : 10,
                                  color: Theme.of(context).disabledColor,
                                ),
                              ),
                              const SizedBox(width: 5),
                            ],

                            if (item.isStoreHalalActive! && item.isHalalItem!)
                              CustomAssetImageWidget(
                                Images.halalTag,
                                height: isCompact ? 10 : 11,
                                width: isCompact ? 10 : 11,
                              ),
                          ],
                        ),

                        const Spacer(),

                        // Price & Add to Cart Row
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    PriceConverter.convertPrice(
                                      item.price,
                                      discount: discount,
                                      discountType: discountType,
                                    ),
                                    style: robotoBold.copyWith(
                                      fontSize: isCompact ? 12 : 13,
                                      color: Theme.of(context).primaryColor,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  if (discount > 0)
                                    Text(
                                      PriceConverter.convertPrice(item.price),
                                      style: robotoRegular.copyWith(
                                        fontSize: isCompact ? 9 : 10,
                                        color: Theme.of(context).disabledColor,
                                        decoration: TextDecoration.lineThrough,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 4),
                            CartCountView(
                              item: item,
                              index: index,
                              isCompact: true,
                              isOutOfStock: isOutOfStock,
                              child: Container(
                                height: isCompact ? 22 : 26,
                                width: isCompact ? 22 : 26,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: isOutOfStock
                                      ? (Get.isDarkMode
                                            ? Colors.white12
                                            : Colors.grey.shade300)
                                      : Theme.of(context).primaryColor,
                                  boxShadow: isOutOfStock
                                      ? null
                                      : [
                                          BoxShadow(
                                            color: Theme.of(context)
                                                .primaryColor
                                                .withValues(alpha: 0.3),
                                            blurRadius: 4,
                                            offset: const Offset(0, 2),
                                          ),
                                        ],
                                ),
                                child: Icon(
                                  Icons.add,
                                  size: isCompact ? 14 : 17,
                                  color: isOutOfStock
                                      ? (Get.isDarkMode
                                            ? Colors.white38
                                            : Colors.grey.shade600)
                                      : Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class FavItemCardShimmer extends StatelessWidget {
  final bool isCompact;
  const FavItemCardShimmer({super.key, this.isCompact = true});

  @override
  Widget build(BuildContext context) {
    final double radius = isCompact ? 13 : 16;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        color: Get.isDarkMode ? const Color(0xFF1E1E1E) : Colors.white,
        border: Border.all(
          color: Get.isDarkMode
              ? Colors.white.withValues(alpha: 0.06)
              : Colors.black.withValues(alpha: 0.03),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: Get.isDarkMode ? 0.35 : 0.04),
            blurRadius: isCompact ? 5 : 8,
            spreadRadius: 1,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: Shimmer(
          duration: const Duration(seconds: 2),
          enabled: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Top Section - Clean Image Cover Shimmer
              Expanded(
                flex: isCompact ? 10 : 11,
                child: Stack(
                  children: [
                    Container(
                      width: double.infinity,
                      height: double.infinity,
                      color: Theme.of(context).shadowColor,
                    ),
                    // Floating Heart Placeholder
                    Positioned(
                      top: isCompact ? 5 : 7,
                      right: isCompact ? 5 : 7,
                      child: Container(
                        width: isCompact ? 20 : 24,
                        height: isCompact ? 20 : 24,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Theme.of(
                            context,
                          ).cardColor.withValues(alpha: 0.9),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // 2. Bottom Section - Details Shimmer
              Expanded(
                flex: isCompact ? 9 : 10,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: isCompact ? 7 : 9,
                    vertical: isCompact ? 3 : 4,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Store Name row
                      Row(
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: Theme.of(context).shadowColor,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                          const SizedBox(width: 3),
                          Container(
                            height: 7,
                            width: 55,
                            decoration: BoxDecoration(
                              color: Theme.of(context).shadowColor,
                              borderRadius: BorderRadius.circular(3),
                            ),
                          ),
                        ],
                      ),

                      // Item Title
                      Container(
                        height: 9,
                        width: double.infinity,
                        margin: const EdgeInsets.only(right: 14),
                        decoration: BoxDecoration(
                          color: Theme.of(context).shadowColor,
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),

                      // Delivery time row
                      Row(
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: Theme.of(context).shadowColor,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 3),
                          Container(
                            height: 6,
                            width: 35,
                            decoration: BoxDecoration(
                              color: Theme.of(context).shadowColor,
                              borderRadius: BorderRadius.circular(3),
                            ),
                          ),
                        ],
                      ),

                      // Price & Plus Button
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            height: 10,
                            width: 34,
                            decoration: BoxDecoration(
                              color: Theme.of(context).shadowColor,
                              borderRadius: BorderRadius.circular(3),
                            ),
                          ),
                          Container(
                            width: isCompact ? 18 : 22,
                            height: isCompact ? 18 : 22,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Theme.of(context).shadowColor,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

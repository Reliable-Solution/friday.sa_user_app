import 'package:friday_sa/common/widgets/cart_count_view.dart';
import 'package:friday_sa/common/widgets/corner_banner/banner.dart';
import 'package:friday_sa/common/widgets/corner_banner/corner_discount_tag.dart';
import 'package:friday_sa/common/widgets/custom_asset_image_widget.dart';
import 'package:friday_sa/common/widgets/custom_favourite_widget.dart';
import 'package:friday_sa/common/widgets/custom_ink_well.dart';
import 'package:friday_sa/common/widgets/hover/text_hover.dart';
import 'package:friday_sa/features/item/controllers/item_controller.dart';
import 'package:friday_sa/features/language/controllers/language_controller.dart';
import 'package:friday_sa/features/splash/controllers/splash_controller.dart';
import 'package:friday_sa/features/favourite/controllers/favourite_controller.dart';
import 'package:friday_sa/features/item/domain/models/item_model.dart';
import 'package:friday_sa/common/models/module_model.dart';
import 'package:friday_sa/features/store/domain/models/store_model.dart';
import 'package:friday_sa/helper/date_converter.dart';
import 'package:friday_sa/helper/price_converter.dart';
import 'package:friday_sa/helper/responsive_helper.dart';
import 'package:friday_sa/helper/route_helper.dart';
import 'package:friday_sa/util/dimensions.dart';
import 'package:friday_sa/util/images.dart';
import 'package:friday_sa/util/styles.dart';
import 'package:friday_sa/common/widgets/custom_image.dart';
import 'package:friday_sa/common/widgets/discount_tag.dart';
import 'package:friday_sa/common/widgets/not_available_widget.dart';
import 'package:friday_sa/common/widgets/organic_tag.dart';
import 'package:friday_sa/features/store/screens/store_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:friday_sa/helper/free_delivery_helper.dart';

import 'custom_snackbar.dart';

class ItemWidget extends StatelessWidget {
  const ItemWidget({
    super.key,
    required this.item,
    required this.isStore,
    required this.store,
    required this.index,
    required this.length,
    this.inStore = false,
    this.isCampaign = false,
    this.isFeatured = false,
    this.fromCartSuggestion = false,
    this.imageHeight,
    this.imageWidth,
    this.isCornerTag = false,
  });
  final Item? item;
  final Store? store;
  final bool isStore;
  final int index;
  final int? length;
  final bool inStore;
  final bool isCampaign;
  final bool isFeatured;
  final bool fromCartSuggestion;
  final double? imageHeight;
  final double? imageWidth;
  final bool? isCornerTag;

  @override
  Widget build(BuildContext context) {
    // log("==>>> variante ${item?.toJson()}");
    final bool ltr = Get.find<LocalizationController>().isLtr;
    bool desktop = ResponsiveHelper.isDesktop(context);
    num? discount;
    String? discountType;
    bool isAvailable;
    String genericName = '';

    if (!isStore &&
        item!.genericName != null &&
        item!.genericName!.isNotEmpty) {
      for (String name in item!.genericName!) {
        genericName += name;
      }
    }
    if (isStore) {
      discount = store!.discount != null ? store!.discount!.discount : 0;
      discountType = store!.discount != null
          ? store!.discount!.discountType
          : 'percent';
      isAvailable = store!.open == 1 && store!.active!;
    } else {
      discount = (item!.storeDiscount == 0 || isCampaign)
          ? item!.discount
          : item!.storeDiscount;
      discountType = (item!.storeDiscount == 0 || isCampaign)
          ? item!.discountType
          : 'percent';
      isAvailable = DateConverter.isAvailable(
        item!.availableTimeStarts,
        item!.availableTimeEnds,
      );
    }

    bool isFoodModule =
        Get.find<SplashController>().module != null &&
        Get.find<SplashController>().module!.moduleType == 'food';
    if (isFoodModule) {
      isAvailable = true;
    }
    bool isOutOfStock =
        !isStore &&
        Get.find<SplashController>()
            .configModel!
            .moduleConfig!
            .module!
            .stock! &&
        (item!.stock ?? 0) <= 0;

    return Stack(
      children: [
        Container(
          margin: ResponsiveHelper.isDesktop(context) || inStore
              ? null
              : const EdgeInsets.only(bottom: Dimensions.paddingSizeSmall),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
            color: Theme.of(context).cardColor,
            boxShadow: const [
              BoxShadow(color: Colors.black12, blurRadius: 5, spreadRadius: 1),
            ],
          ),
          child: CustomInkWell(
            onTap: () {
              if (isStore) {
                if (store != null) {
                  if (store!.open == 0 || store!.active == false) {
                    showCustomSnackBar('this_store_is_closed_now'.tr);
                  } else {
                    if (isFeatured &&
                        Get.find<SplashController>().moduleList != null) {
                      for (ModuleModel module
                          in Get.find<SplashController>().moduleList!) {
                        if (module.id == store!.moduleId) {
                          Get.find<SplashController>().setModule(module);
                          break;
                        }
                      }
                    }
                    Get.toNamed(
                      RouteHelper.getStoreRoute(
                        id: store!.id,
                        page: isFeatured ? 'module' : 'item',
                      ),
                      arguments: StoreScreen(
                        store: store,
                        fromModule: isFeatured,
                      ),
                    );
                  }
                }
              } else {
                if (item!.storeOpen == 0 || item!.storeActive == false) {
                  showCustomSnackBar('this_store_is_closed_now'.tr);
                } else {
                  if (isFeatured &&
                      Get.find<SplashController>().moduleList != null) {
                    for (ModuleModel module
                        in Get.find<SplashController>().moduleList!) {
                      if (module.id == item!.moduleId) {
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
              }
            },
            radius: Dimensions.radiusDefault,
            padding: ResponsiveHelper.isDesktop(context)
                ? EdgeInsets.all(
                    fromCartSuggestion
                        ? Dimensions.paddingSizeExtraSmall
                        : Dimensions.paddingSizeSmall,
                  )
                : const EdgeInsets.symmetric(
                    horizontal: Dimensions.paddingSizeSmall,
                    vertical: Dimensions.paddingSizeExtraSmall,
                  ),
            child: TextHover(
              builder: (hovered) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: desktop
                              ? 0
                              : Dimensions.paddingSizeExtraSmall,
                        ),
                        child: Row(
                          children: [
                            Stack(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(
                                    Dimensions.radiusDefault,
                                  ),
                                  child: Container(
                                    height:
                                        imageHeight ??
                                        (desktop
                                            ? 120
                                            : length == null
                                            ? 100
                                            : 90),
                                    width: imageWidth ?? (desktop ? 120 : 90),
                                    padding: inStore
                                        ? const EdgeInsets.all(6)
                                        : EdgeInsets.zero,
                                    color: inStore
                                        ? Theme.of(context).cardColor
                                        : null,
                                    child: CustomImage(
                                      isHovered: hovered,
                                      image:
                                          '${isStore
                                              ? store != null
                                                    ? store!.logoFullUrl
                                                    : ''
                                              : item!.imageFullUrl}',
                                      height:
                                          imageHeight ??
                                          (desktop
                                              ? 120
                                              : length == null
                                              ? 100
                                              : 90),
                                      width: imageWidth ?? (desktop ? 120 : 90),
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                ),
                                (isStore || isCornerTag!)
                                    ? DiscountTag(
                                        discount: discount,
                                        discountType: discountType,
                                        freeDelivery: isStore
                                            ? FreeDeliveryHelper.isFreeDelivery(
                                                store,
                                              )
                                            : false,
                                      )
                                    : const SizedBox(),
                                !isStore
                                    ? OrganicTag(
                                        item: item!,
                                        placeInImage: true,
                                      )
                                    : const SizedBox(),
                                (isAvailable && !isOutOfStock)
                                    ? const SizedBox()
                                    : NotAvailableWidget(
                                        isStore: isStore,
                                        isOutOfStock: isOutOfStock,
                                      ),
                                 Positioned(
                                   top: 4,
                                   left: ltr ? 4 : null,
                                   right: ltr ? null : 4,
                                   child: GetBuilder<FavouriteController>(
                                     builder: (favouriteController) {
                                       bool isWished = isStore
                                           ? favouriteController.wishStoreIdList
                                                 .contains(store!.id)
                                           : favouriteController.wishItemIdList
                                                 .contains(item!.id);
                                       return Container(
                                         padding: const EdgeInsets.all(3),
                                         decoration: BoxDecoration(
                                           color: Theme.of(context).cardColor.withValues(alpha: 0.85),
                                           shape: BoxShape.circle,
                                           boxShadow: [
                                             BoxShadow(
                                               color: Colors.black.withValues(alpha: 0.1),
                                               blurRadius: 4,
                                             ),
                                           ],
                                         ),
                                         child: CustomFavouriteWidget(
                                           isWished: isWished,
                                           isStore: isStore,
                                           store: store,
                                           item: item,
                                           size: 16,
                                         ),
                                       );
                                     },
                                   ),
                                 ),
                              ],
                            ),
                            const SizedBox(width: Dimensions.paddingSizeSmall),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Flexible(
                                        child: Text(
                                          isStore ? store!.name! : item!.name!,
                                          style: robotoMedium.copyWith(
                                            fontSize: Dimensions.fontSizeSmall,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      const SizedBox(
                                        width: Dimensions.paddingSizeExtraSmall,
                                      ),
                                      (!isStore &&
                                              Get.find<SplashController>()
                                                  .configModel!
                                                  .moduleConfig!
                                                  .module!
                                                  .vegNonVeg! &&
                                              Get.find<SplashController>()
                                                  .configModel!
                                                  .toggleVegNonVeg!)
                                          ? Image.asset(
                                              item != null && item!.veg == 0
                                                  ? Images.nonVegImage
                                                  : Images.vegImage,
                                              height: 10,
                                              width: 10,
                                              fit: BoxFit.contain,
                                            )
                                          : const SizedBox(),
                                      (Get.find<SplashController>()
                                                  .configModel!
                                                  .moduleConfig!
                                                  .module!
                                                  .unit! &&
                                              item != null &&
                                              item!.unitType != null)
                                          ? Text(
                                              '(${item!.unitType ?? ''})',
                                              style: robotoRegular.copyWith(
                                                fontSize: Dimensions
                                                    .fontSizeExtraSmall,
                                                color: Theme.of(
                                                  context,
                                                ).hintColor,
                                              ),
                                            )
                                          : const SizedBox(),
                                      SizedBox(
                                        width:
                                            item!.isStoreHalalActive! &&
                                                item!.isHalalItem!
                                            ? Dimensions.paddingSizeExtraSmall
                                            : 0,
                                      ),
                                      !isStore &&
                                              item!.isStoreHalalActive! &&
                                              item!.isHalalItem!
                                          ? const CustomAssetImageWidget(
                                              Images.halalTag,
                                              height: 13,
                                              width: 13,
                                            )
                                          : const SizedBox(),
                                      SizedBox(
                                        width:
                                            ResponsiveHelper.isDesktop(context)
                                            ? 20
                                            : 0,
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 3),
                                  inStore
                                      ? const SizedBox()
                                      : (isStore
                                            ? store!.address != null
                                            : item!.storeName != null)
                                      ? Text(
                                          isStore
                                              ? store!.address ?? ''
                                              : item!.storeName ?? '',
                                          style: robotoRegular.copyWith(
                                            fontSize:
                                                Dimensions.fontSizeExtraSmall,
                                            color: Theme.of(
                                              context,
                                            ).disabledColor,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        )
                                      : const SizedBox(),
                                  (genericName.isNotEmpty)
                                      ? Flexible(
                                          child: Padding(
                                            padding: const EdgeInsets.only(
                                              top: 5.0,
                                            ),
                                            child: Text(
                                              genericName,
                                              style: robotoMedium.copyWith(
                                                fontSize:
                                                    Dimensions.fontSizeSmall,
                                                color: Theme.of(
                                                  context,
                                                ).disabledColor,
                                              ),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                        )
                                      : const SizedBox(),
                                  SizedBox(
                                    height:
                                        ((desktop || isStore) &&
                                            (isStore
                                                ? store!.address != null
                                                : item!.storeName != null))
                                        ? 3
                                        : 3,
                                  ),
                                  !isStore && (item!.ratingCount! > 0)
                                      ? Row(
                                          children: [
                                            Icon(
                                              Icons.star,
                                              size: 16,
                                              color: Theme.of(
                                                context,
                                              ).primaryColor,
                                            ),
                                            const SizedBox(
                                              width: Dimensions
                                                  .paddingSizeExtraSmall,
                                            ),
                                            Text(
                                              item!.avgRating!.toStringAsFixed(
                                                1,
                                              ),
                                              style: robotoMedium.copyWith(
                                                fontSize:
                                                    Dimensions.fontSizeSmall,
                                              ),
                                            ),
                                            const SizedBox(
                                              width: Dimensions
                                                  .paddingSizeExtraSmall,
                                            ),
                                            Text(
                                              '(${item!.ratingCount})',
                                              style: robotoRegular.copyWith(
                                                fontSize:
                                                    Dimensions.fontSizeSmall,
                                                color: Theme.of(
                                                  context,
                                                ).hintColor,
                                              ),
                                            ),
                                          ],
                                        )
                                      : const SizedBox(),
                                  SizedBox(
                                    height:
                                        (!isStore && desktop) ||
                                            (!isStore &&
                                                (item!.ratingCount! > 0))
                                        ? 3
                                        : 0,
                                  ),
                                  isStore &&
                                          (store != null &&
                                              store!.ratingCount! > 0)
                                      ? Row(
                                          children: [
                                            Icon(
                                              Icons.star,
                                              size: 16,
                                              color: Theme.of(
                                                context,
                                              ).primaryColor,
                                            ),
                                            const SizedBox(
                                              width: Dimensions
                                                  .paddingSizeExtraSmall,
                                            ),
                                            Text(
                                              store!.avgRating!.toStringAsFixed(
                                                1,
                                              ),
                                              style: robotoMedium,
                                            ),
                                            const SizedBox(
                                              width: Dimensions
                                                  .paddingSizeExtraSmall,
                                            ),
                                            Text(
                                              '(${store!.ratingCount})',
                                              style: robotoRegular.copyWith(
                                                fontSize:
                                                    Dimensions.fontSizeSmall,
                                                color: Theme.of(
                                                  context,
                                                ).hintColor,
                                              ),
                                            ),
                                          ],
                                        )
                                      : Wrap(
                                          crossAxisAlignment:
                                              WrapCrossAlignment.center,
                                          children: [
                                            Text(
                                              PriceConverter.convertPrice(
                                                item!.price,
                                                discount: discount,
                                                discountType: discountType,
                                              ),
                                              style: robotoMedium.copyWith(
                                                fontSize:
                                                    Dimensions.fontSizeSmall,
                                              ),
                                            ),
                                            if (discount! > 0) ...[
                                              const SizedBox(
                                                width: Dimensions
                                                    .paddingSizeExtraSmall,
                                              ),
                                              Text(
                                                PriceConverter.convertPrice(
                                                  item!.price,
                                                ),
                                                style: robotoMedium.copyWith(
                                                  fontSize: Dimensions
                                                      .fontSizeExtraSmall,
                                                  color: Theme.of(
                                                    context,
                                                  ).disabledColor,
                                                  decoration: TextDecoration
                                                      .lineThrough,
                                                ),
                                              ),
                                            ],
                                          ],
                                        ),
                                ],
                              ),
                            ),
                            Column(
                              mainAxisAlignment: isStore
                                  ? MainAxisAlignment.center
                                  : MainAxisAlignment.spaceBetween,
                              children: [
                                const SizedBox(),
                                CartCountView(
                                  item: item!,
                                  index: index,
                                  isCompact: true,
                                  isOutOfStock: isOutOfStock || !isAvailable,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
        (!isStore && isCornerTag! == false)
            ? Positioned(
                right: ltr ? 0 : null,
                left: ltr ? null : 0,
                child: CornerDiscountTag(
                  bannerPosition: ltr
                      ? CornerBannerPosition.topRight
                      : CornerBannerPosition.topLeft,
                  elevation: 0,
                  discount: discount,
                  discountType: discountType,
                  freeDelivery: isStore
                      ? FreeDeliveryHelper.isFreeDelivery(store)
                      : false,
                ),
              )
            : const SizedBox(),
      ],
    );
  }
}


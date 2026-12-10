import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:friday_sa/common/widgets/custom_asset_image_widget.dart';
import 'package:friday_sa/common/widgets/custom_tool_tip_widget.dart';
import 'package:friday_sa/features/item/controllers/item_controller.dart';
import 'package:friday_sa/features/splash/controllers/splash_controller.dart';
import 'package:friday_sa/features/favourite/controllers/favourite_controller.dart';
import 'package:friday_sa/features/item/domain/models/item_model.dart';
import 'package:friday_sa/helper/auth_helper.dart';
import 'package:friday_sa/helper/price_converter.dart';
import 'package:friday_sa/helper/responsive_helper.dart';
import 'package:friday_sa/helper/route_helper.dart';
import 'package:friday_sa/util/dimensions.dart';
import 'package:friday_sa/util/images.dart';
import 'package:friday_sa/util/styles.dart';
import 'package:friday_sa/common/widgets/custom_snackbar.dart';
import 'package:friday_sa/common/widgets/organic_tag.dart';
import 'package:friday_sa/common/widgets/rating_bar.dart';

class ItemTitleViewWidget extends StatelessWidget {
  const ItemTitleViewWidget({
    super.key,
    required this.item,
    this.inStorePage = false,
    this.isCampaign = false,
    required this.inStock,
  });
  final Item? item;
  final bool inStorePage;
  final bool isCampaign;
  final bool inStock;

  @override
  Widget build(BuildContext context) {
    if (kDebugMode) {
      debugPrint(inStock ? 'out_of_stock'.tr : 'in_stock'.tr);
    }
    final bool isLoggedIn = AuthHelper.isLoggedIn();

    num? discount =
        (Get.find<ItemController>().item!.availableDateStarts != null ||
            Get.find<ItemController>().item!.storeDiscount == 0)
        ? Get.find<ItemController>().item!.discount
        : Get.find<ItemController>().item!.storeDiscount;
    String? discountType =
        (Get.find<ItemController>().item!.availableDateStarts != null ||
            Get.find<ItemController>().item!.storeDiscount == 0)
        ? Get.find<ItemController>().item!.discountType
        : 'percent';

    return ResponsiveHelper.isDesktop(context)
        ? GetBuilder<ItemController>(
            builder: (itemController) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            Flexible(
                              child: Text(
                                item?.name ?? '',
                                style: robotoMedium.copyWith(
                                  fontSize: Dimensions.fontSizeOverLarge,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            SizedBox(
                              width:
                                  item!.isStoreHalalActive! &&
                                      item!.isHalalItem!
                                  ? Dimensions.paddingSizeSmall
                                  : 0,
                            ),
                            item!.isStoreHalalActive! && item!.isHalalItem!
                                ? CustomToolTip(
                                    message: 'this_is_a_halal_food'.tr,
                                    preferredDirection: AxisDirection.up,
                                    child: const CustomAssetImageWidget(
                                      Images.halalTag,
                                      height: 35,
                                      width: 35,
                                    ),
                                  )
                                : const SizedBox(),
                            const SizedBox(
                              width: Dimensions.paddingSizeExtraSmall,
                            ),
                            ((Get.find<SplashController>()
                                            .configModel!
                                            .moduleConfig!
                                            .module!
                                            .unit! &&
                                        item!.unitType != null) ||
                                    (Get.find<SplashController>()
                                            .configModel!
                                            .moduleConfig!
                                            .module!
                                            .vegNonVeg! &&
                                        Get.find<SplashController>()
                                            .configModel!
                                            .toggleVegNonVeg!))
                                ? Text(
                                    Get.find<SplashController>()
                                            .configModel!
                                            .moduleConfig!
                                            .module!
                                            .unit!
                                        ? '(${item!.unitType})'
                                        : item!.veg == 0
                                        ? '(${'non_veg'.tr})'
                                        : '(${'veg'.tr})',
                                    style: robotoRegular.copyWith(
                                      fontSize: Dimensions.fontSizeExtraSmall,
                                      color: Theme.of(context).disabledColor,
                                    ),
                                  )
                                : const SizedBox(),
                          ],
                        ),
                      ),
                      const SizedBox(width: Dimensions.paddingSizeSmall),
                      item!.availableTimeStarts != null
                          ? const SizedBox()
                          : Container(
                              padding: const EdgeInsets.all(8),
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: Theme.of(
                                  context,
                                ).primaryColor.withValues(alpha: 0.05),
                                borderRadius: BorderRadius.circular(
                                  Dimensions.radiusSmall,
                                ),
                              ),
                              child: GetBuilder<FavouriteController>(
                                builder: (favouriteController) {
                                  return InkWell(
                                    onTap: () {
                                      if (AuthHelper.isLoggedIn()) {
                                        if (favouriteController.wishItemIdList
                                            .contains(
                                              itemController.item!.id,
                                            )) {
                                          favouriteController
                                              .removeFromFavouriteList(
                                                itemController.item!.id,
                                                false,
                                              );
                                        } else {
                                          favouriteController
                                              .addToFavouriteList(
                                                itemController.item,
                                                null,
                                                false,
                                              );
                                        }
                                      } else {
                                        showCustomSnackBar(
                                          'you_are_not_logged_in'.tr,
                                        );
                                      }
                                    },
                                    child: Icon(
                                      favouriteController.wishItemIdList
                                              .contains(itemController.item!.id)
                                          ? Icons.favorite
                                          : Icons.favorite_border,
                                      size: 25,
                                      color: Theme.of(context).primaryColor,
                                    ),
                                  );
                                },
                              ),
                            ),
                    ],
                  ),
                  const SizedBox(height: Dimensions.paddingSizeSmall),

                  (itemController.item!.genericName != null &&
                          itemController.item!.genericName!.isNotEmpty)
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Wrap(
                              children: List.generate(
                                itemController.item!.genericName!.length,
                                (index) {
                                  return Text(
                                    '${itemController.item!.genericName![index]}${itemController.item!.genericName!.length - 1 == index ? '.' : ', '}',
                                    style: robotoRegular.copyWith(
                                      color: Theme.of(context)
                                          .textTheme
                                          .bodyLarge!
                                          .color
                                          ?.withValues(alpha: 0.5),
                                    ),
                                  );
                                },
                              ),
                            ),
                            const SizedBox(height: Dimensions.paddingSizeLarge),
                          ],
                        )
                      : const SizedBox(),
                  SizedBox(
                    height:
                        (itemController.item!.genericName != null &&
                            itemController.item!.genericName!.isNotEmpty)
                        ? Dimensions.paddingSizeSmall
                        : 0,
                  ),

                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: Dimensions.paddingSizeSmall,
                          vertical: Dimensions.paddingSizeExtraSmall,
                        ),
                        decoration: BoxDecoration(
                          color: inStock
                              ? Colors.red.shade50
                              : Colors.green.shade50,
                          borderRadius: BorderRadius.circular(
                            Dimensions.radiusSmall,
                          ),
                        ),
                        child: Text(
                          inStock ? 'out_of_stock'.tr : 'in_stock'.tr,
                          style: robotoRegular.copyWith(
                            color: Theme.of(context).primaryColor,
                            fontSize: Dimensions.fontSizeExtraSmall,
                          ),
                        ),
                      ),
                      const SizedBox(width: Dimensions.paddingSizeDefault),
                      OrganicTag(item: item!, fromDetails: true),
                    ],
                  ),
                  const SizedBox(height: Dimensions.paddingSizeSmall),

                  InkWell(
                    onTap: () {
                      if (inStorePage) {
                        Get.back();
                      } else {
                        Get.offNamed(
                          RouteHelper.getStoreRoute(
                            id: item!.storeId,
                            page: 'item',
                          ),
                        );
                      }
                    },
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(0, 5, 5, 5),
                      child: Text(
                        item!.storeName!,
                        style: robotoMedium.copyWith(
                          fontSize: Dimensions.fontSizeSmall,
                          color: Theme.of(context).primaryColor,
                        ),
                      ),
                    ),
                  ),

                  //const SizedBox(height: Dimensions.paddingSizeSmall),
                  if (item!.ratingCount! > 0)
                    RatingBar(
                      rating: item!.avgRating?.toDouble(),
                      ratingCount: item!.ratingCount,
                      size: 18,
                    ),
                  SizedBox(
                    height: item!.ratingCount! > 0
                        ? Dimensions.paddingSizeSmall
                        : 0,
                  ),

                  Row(
                    children: [
                      discount! > 0
                          ? Flexible(
                              child: Text(
                                PriceConverter.convertPrice(
                                  _getSelectedPrice(itemController),
                                ),
                                style: robotoRegular.copyWith(
                                  color: Theme.of(context).disabledColor,
                                  decoration: TextDecoration.lineThrough,
                                  fontSize: Dimensions.fontSizeExtraSmall,
                                ),
                              ),
                            )
                          : const SizedBox(),
                      SizedBox(width: discount > 0 ? 10 : 0),
                      Text(
                        PriceConverter.convertPrice(
                          _getSelectedPrice(itemController),
                          discount: discount,
                          discountType: discountType,
                        ),
                        style: robotoBold.copyWith(
                          fontSize: Dimensions.fontSizeLarge,
                        ),
                      ),
                    ],
                  ),
                ],
              );
            },
          )
        : Container(
            color: Theme.of(context).cardColor,
            padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
            child: GetBuilder<ItemController>(
              builder: (itemController) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              Flexible(
                                child: Text(
                                  item?.name ?? '',
                                  style: robotoMedium.copyWith(
                                    fontSize: Dimensions.fontSizeExtraLarge,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              SizedBox(
                                width:
                                    item!.isStoreHalalActive! &&
                                        item!.isHalalItem!
                                    ? Dimensions.paddingSizeExtraSmall
                                    : 0,
                              ),
                              item!.isStoreHalalActive! && item!.isHalalItem!
                                  ? CustomToolTip(
                                      message: 'this_is_a_halal_food'.tr,
                                      preferredDirection: AxisDirection.up,
                                      child: const CustomAssetImageWidget(
                                        Images.halalTag,
                                        height: 30,
                                        width: 30,
                                      ),
                                    )
                                  : const SizedBox(),
                              /*item!.availableTimeStarts != null ? const SizedBox() : */
                            ],
                          ),
                        ),
                        GetBuilder<FavouriteController>(
                          builder: (favouriteController) {
                            return InkWell(
                              onTap: () {
                                if (isLoggedIn) {
                                  if (favouriteController.wishItemIdList
                                      .contains(item!.id)) {
                                    favouriteController.removeFromFavouriteList(
                                      item!.id,
                                      false,
                                    );
                                  } else {
                                    favouriteController.addToFavouriteList(
                                      item,
                                      null,
                                      false,
                                    );
                                  }
                                } else {
                                  showCustomSnackBar(
                                    'you_are_not_logged_in'.tr,
                                  );
                                }
                              },
                              child: Icon(
                                favouriteController.wishItemIdList.contains(
                                      item!.id,
                                    )
                                    ? Icons.favorite
                                    : Icons.favorite_border,
                                size: 30,
                                color:
                                    favouriteController.wishItemIdList.contains(
                                      item!.id,
                                    )
                                    ? Theme.of(context).primaryColor
                                    : Theme.of(context).disabledColor,
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    (item!.genericName != null && item!.genericName!.isNotEmpty)
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Wrap(
                                children: List.generate(
                                  item!.genericName!.length,
                                  (index) {
                                    return Text(
                                      '${item!.genericName![index]}${item!.genericName!.length - 1 == index ? '.' : ', '}',
                                      style: robotoRegular.copyWith(
                                        color: Theme.of(context)
                                            .textTheme
                                            .bodyLarge!
                                            .color
                                            ?.withValues(alpha: 0.5),
                                      ),
                                    );
                                  },
                                ),
                              ),
                              const SizedBox(
                                height: Dimensions.paddingSizeExtraSmall,
                              ),
                            ],
                          )
                        : const SizedBox(),
                    InkWell(
                      onTap: () {
                        if (inStorePage) {
                          Get.back();
                        } else {
                          Get.offNamed(
                            RouteHelper.getStoreRoute(
                              id: item!.storeId,
                              page: 'item',
                            ),
                          );
                        }
                      },
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(0, 5, 5, 5),
                        child: Text(
                          item!.storeName!,
                          style: robotoRegular.copyWith(
                            fontSize: Dimensions.fontSizeSmall,
                            color: Theme.of(context).primaryColor,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: Dimensions.paddingSizeExtraSmall),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                PriceConverter.convertPrice(
                                  _getSelectedPrice(itemController),
                                  discount: discount,
                                  discountType: discountType,
                                ),
                                style: robotoMedium.copyWith(
                                  color: Theme.of(context).primaryColor,
                                  fontSize: Dimensions.fontSizeLarge,
                                ),
                              ),
                              const SizedBox(height: 5),
                              discount! > 0
                                  ? Text(
                                      PriceConverter.convertPrice(
                                        _getSelectedPrice(itemController),
                                      ),
                                      style: robotoRegular.copyWith(
                                        color: Theme.of(context).hintColor,
                                        decoration: TextDecoration.lineThrough,
                                      ),
                                    )
                                  : const SizedBox(),
                              SizedBox(height: discount > 0 ? 5 : 0),
                              !isCampaign
                                  ? Row(
                                      children: [
                                        Text(
                                          item!.avgRating!.toStringAsFixed(1),
                                          style: robotoRegular.copyWith(
                                            color: Theme.of(context).hintColor,
                                            fontSize: Dimensions.fontSizeLarge,
                                          ),
                                        ),
                                        const SizedBox(width: 5),
                                        RatingBar(
                                          rating: item!.avgRating?.toDouble(),
                                          ratingCount: item!.ratingCount,
                                        ),
                                      ],
                                    )
                                  : const SizedBox(),
                            ],
                          ),
                        ),
                        Column(
                          children: [
                            ((Get.find<SplashController>()
                                            .configModel!
                                            .moduleConfig!
                                            .module!
                                            .unit! &&
                                        item!.unitType != null) ||
                                    (Get.find<SplashController>()
                                            .configModel!
                                            .moduleConfig!
                                            .module!
                                            .vegNonVeg! &&
                                        Get.find<SplashController>()
                                            .configModel!
                                            .toggleVegNonVeg!))
                                ? Container(
                                    padding: const EdgeInsets.symmetric(
                                      vertical:
                                          Dimensions.paddingSizeExtraSmall,
                                      horizontal: Dimensions.paddingSizeSmall,
                                    ),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(
                                        Dimensions.radiusSmall,
                                      ),
                                      color: Theme.of(
                                        context,
                                      ).primaryColor.withValues(alpha: 0.1),
                                    ),
                                    child: Text(
                                      Get.find<SplashController>()
                                              .configModel!
                                              .moduleConfig!
                                              .module!
                                              .unit!
                                          ? item!.unitType ?? ''
                                          : item!.veg == 0
                                          ? 'non_veg'.tr
                                          : 'veg'.tr,
                                      style: robotoRegular.copyWith(
                                        fontSize: Dimensions.fontSizeExtraSmall,
                                        color: Theme.of(context).primaryColor,
                                      ),
                                    ),
                                  )
                                : const SizedBox(),
                            const SizedBox(
                              height: Dimensions.paddingSizeDefault,
                            ),
                            OrganicTag(item: item!, fromDetails: true),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: Dimensions.paddingSizeSmall,
                                vertical: Dimensions.paddingSizeExtraSmall,
                              ),
                              decoration: BoxDecoration(
                                color: inStock
                                    ? Theme.of(context).colorScheme.error
                                    : Theme.of(context).primaryColor,
                                borderRadius: BorderRadius.circular(
                                  Dimensions.radiusSmall,
                                ),
                              ),
                              child: Text(
                                inStock ? 'out_of_stock'.tr : 'in_stock'.tr,
                                style: robotoRegular.copyWith(
                                  color: Colors.white,
                                  fontSize: Dimensions.fontSizeSmall,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),
          );
  }

  num _getSelectedPrice(ItemController itemController) {
    num price = item?.price ?? 0;

    if (itemController.item != null &&
        itemController.item!.variations != null &&
        itemController.item!.variations!.isNotEmpty &&
        itemController.variationIndex != null) {
      List<String> variationList = [];
      for (
        int index = 0;
        index < (itemController.item!.choiceOptions?.length ?? 0);
        index++
      ) {
        if (itemController.variationIndex!.length > index &&
            itemController.item!.choiceOptions![index].options != null &&
            itemController.item!.choiceOptions![index].options!.isNotEmpty &&
            itemController.item!.choiceOptions![index].options!.length >
                itemController.variationIndex![index]) {
          variationList.add(
            itemController.item!.choiceOptions![index]
                .options![itemController.variationIndex![index]]
                .replaceAll(' ', ''),
          );
        }
      }
      String variationType = variationList.join('-');
      for (Variation v in itemController.item!.variations!) {
        if (v.type == variationType) {
          price = v.price ?? price;
          break;
        }
      }
    }

    if (itemController.item != null &&
        itemController.item!.foodVariations != null &&
        itemController.item!.foodVariations!.isNotEmpty &&
        itemController.selectedVariations.isNotEmpty) {
      for (int i = 0; i < itemController.item!.foodVariations!.length; i++) {
        for (
          int j = 0;
          j <
              (itemController
                      .item!
                      .foodVariations![i]
                      .variationValues
                      ?.length ??
                  0);
          j++
        ) {
          if (itemController.selectedVariations.length > i &&
              itemController.selectedVariations[i].length > j &&
              itemController.selectedVariations[i][j] == true) {
            price =
                price +
                (itemController
                        .item!
                        .foodVariations![i]
                        .variationValues![j]
                        .optionPrice ??
                    0);
          }
        }
      }
    }

    return price;
  }
}

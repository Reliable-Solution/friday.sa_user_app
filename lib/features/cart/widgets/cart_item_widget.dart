import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:friday_sa/common/widgets/custom_asset_image_widget.dart';
import 'package:friday_sa/common/widgets/custom_ink_well.dart';
import 'package:friday_sa/features/cart/controllers/cart_controller.dart';
import 'package:friday_sa/features/language/controllers/language_controller.dart';
import 'package:friday_sa/features/splash/controllers/splash_controller.dart';
import 'package:friday_sa/features/cart/domain/models/cart_model.dart';
import 'package:friday_sa/features/item/domain/models/item_model.dart';
import 'package:friday_sa/helper/price_converter.dart';
import 'package:friday_sa/helper/responsive_helper.dart';
import 'package:friday_sa/util/dimensions.dart';
import 'package:friday_sa/util/images.dart';
import 'package:friday_sa/util/styles.dart';
import 'package:friday_sa/common/widgets/custom_image.dart';
import 'package:friday_sa/common/widgets/item_bottom_sheet.dart';
import 'package:friday_sa/common/widgets/quantity_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CartItemWidget extends StatelessWidget {
  const CartItemWidget({
    super.key,
    required this.cart,
    required this.cartIndex,
    required this.isAvailable,
    required this.addOns,
  });
  final CartModel cart;
  final int cartIndex;
  final List<AddOns> addOns;
  final bool isAvailable;

  @override
  Widget build(BuildContext context) {
    String? variationText = _setupVariationText(cart: cart);
    String addOnText = _setupAddonsText(cart: cart) ?? '';
    bool isOutOfStock = Get.find<SplashController>().configModel!.moduleConfig!.module!.stock! && cart.item!.stock! <= 0;
    String genericName = '';

    num unitPrice = _getCartItemUnitPrice(cart);
    num? discount = (cart.item?.storeDiscount == 0)
        ? cart.item?.discount
        : cart.item?.storeDiscount;
    String? discountType = (cart.item?.storeDiscount == 0)
        ? cart.item?.discountType
        : 'percent';

    num unitDiscountedPrice = PriceConverter.convertWithDiscount(
          unitPrice,
          discount,
          discountType,
        ) ??
        unitPrice;

    if (cart.item!.genericName != null && cart.item!.genericName!.isNotEmpty) {
      for (String name in cart.item!.genericName!) {
        genericName += name;
      }
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 2.0),
      child: Slidable(
        key: UniqueKey(),
        endActionPane: ActionPane(
          motion: const ScrollMotion(),
          extentRatio: 0.2,
          children: [
            SlidableAction(
              onPressed: (context) {
                Get.find<CartController>().removeFromCart(
                  cartIndex,
                  item: cart.item,
                );
              },
              backgroundColor: Theme.of(context).colorScheme.error,
              borderRadius: BorderRadius.horizontal(
                right: Radius.circular(
                  Get.find<LocalizationController>().isLtr
                      ? Dimensions.radiusDefault
                      : 0,
                ),
                left: Radius.circular(
                  Get.find<LocalizationController>().isLtr
                      ? 0
                      : Dimensions.radiusDefault,
                ),
              ),
              foregroundColor: Colors.white,
              icon: Icons.delete_outline,
            ),
          ],
        ),
        child: Container(
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
            border: Border.all(color: Theme.of(context).hintColor.withValues(alpha: 0.1), width: 0.5),
          ),
          child: CustomInkWell(
            onTap: () {
              ResponsiveHelper.isMobile(context)
                  ? showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,
                      builder: (con) => ItemBottomSheet(
                        item: cart.item,
                        cartIndex: cartIndex,
                        cart: cart,
                      ),
                    )
                  : showDialog(
                      context: context,
                      builder: (con) => Dialog(
                        child: ItemBottomSheet(
                          item: cart.item,
                          cartIndex: cartIndex,
                          cart: cart,
                        ),
                      ),
                    );
            },
            radius: Dimensions.radiusDefault,
            padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(
                            Dimensions.radiusSmall,
                          ),
                          child: CustomImage(
                            image: '${cart.item!.imageFullUrl}',
                            height: ResponsiveHelper.isDesktop(context)
                                ? 90
                                : 65,
                            width: ResponsiveHelper.isDesktop(context)
                                ? 90
                                : 65,
                            fit: BoxFit.cover,
                          ),
                        ),
                        (isAvailable && !isOutOfStock)
                            ? const SizedBox()
                            : Positioned(
                                top: 0,
                                left: 0,
                                bottom: 0,
                                right: 0,
                                child: Container(
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(
                                      Dimensions.radiusDefault,
                                    ),
                                    color: Colors.black.withValues(alpha: 0.6),
                                  ),
                                  child: Text(
                                    isOutOfStock
                                        ? 'out_of_stock'.tr
                                        : 'not_available_now_break'.tr,
                                    textAlign: TextAlign.center,
                                    style: robotoRegular.copyWith(
                                      color: Colors.white,
                                      fontSize: 10,
                                    ),
                                  ),
                                ),
                              ),
                      ],
                    ),
                    const SizedBox(width: Dimensions.paddingSizeSmall),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Wrap(
                            crossAxisAlignment: WrapCrossAlignment.center,
                            spacing: Dimensions.paddingSizeExtraSmall,
                            runSpacing: Dimensions.paddingSizeExtraSmall,
                            children: [
                              Text(
                                cart.item!.name!,
                                style: robotoMedium.copyWith(
                                  fontSize: Dimensions.fontSizeSmall,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              ((Get.find<SplashController>()
                                              .configModel!
                                              .moduleConfig!
                                              .module!
                                              .vegNonVeg! &&
                                          Get.find<SplashController>()
                                              .configModel!
                                              .toggleVegNonVeg!) &&
                                      !Get.find<SplashController>()
                                          .configModel!
                                          .moduleConfig!
                                          .module!
                                          .unit!)
                                  ? CustomAssetImageWidget(
                                      cart.item!.veg == 0
                                          ? Images.nonVegImage
                                          : Images.vegImage,
                                      height: 11,
                                      width: 11,
                                    )
                                  : const SizedBox(),
                              cart.item!.isStoreHalalActive! &&
                                      cart.item!.isHalalItem!
                                  ? const CustomAssetImageWidget(
                                      Images.halalTag,
                                      height: 13,
                                      width: 13,
                                    )
                                  : const SizedBox(),
                            ],
                          ),
                          (Get.find<SplashController>()
                                          .configModel!
                                          .moduleConfig!
                                          .module!
                                          .unit! &&
                                      cart.item!.unitType != null &&
                                      !Get.find<SplashController>()
                                          .getModuleConfig(
                                            cart.item!.moduleType,
                                          )
                                          .newVariation!)
                              ? Padding(
                                  padding: const EdgeInsets.only(top: Dimensions.paddingSizeExtraSmall),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 3.0,
                                      horizontal: Dimensions.paddingSizeSmall,
                                    ),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                                      color: Theme.of(context)
                                          .primaryColor
                                          .withValues(alpha: 0.1),
                                    ),
                                    child: Text(
                                      cart.item!.unitType ?? '',
                                      style: robotoMedium.copyWith(
                                        fontSize: Dimensions.fontSizeExtraSmall,
                                        color: Theme.of(context).primaryColor,
                                      ),
                                    ),
                                  ),
                                )
                              : const SizedBox(),
                          (genericName.isNotEmpty)
                              ? Padding(
                                  padding: const EdgeInsets.only(top: 2.0),
                                  child: Row(
                                    children: [
                                      Flexible(
                                        child: Text(
                                          genericName,
                                          style: robotoMedium.copyWith(
                                            fontSize: Dimensions.fontSizeSmall,
                                            color: Theme.of(
                                              context,
                                            ).disabledColor,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : const SizedBox(),
                          const SizedBox(height: 2),
                          Wrap(
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              Text(
                                PriceConverter.convertPrice(unitDiscountedPrice),
                                style: robotoBold.copyWith(
                                  fontSize: Dimensions.fontSizeSmall,
                                ),
                              ),
                              if (discount != null && discount > 0) ...[
                                const SizedBox(width: Dimensions.paddingSizeExtraSmall),
                                Text(
                                  PriceConverter.convertPrice(unitPrice),
                                  style: robotoRegular.copyWith(
                                    color: Theme.of(context).disabledColor,
                                    decoration: TextDecoration.lineThrough,
                                    fontSize: Dimensions.fontSizeExtraSmall,
                                  ),
                                ),
                              ],
                            ],
                          ),
                          cart.item!.isPrescriptionRequired!
                              ? Padding(
                                  padding: EdgeInsets.symmetric(
                                    vertical:
                                        ResponsiveHelper.isDesktop(context)
                                        ? Dimensions.paddingSizeExtraSmall
                                        : 2,
                                  ),
                                  child: Text(
                                    '* ${'prescription_required'.tr}',
                                    style: robotoRegular.copyWith(
                                      fontSize: Dimensions.fontSizeExtraSmall,
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.error,
                                    ),
                                  ),
                                )
                              : const SizedBox(),
                          addOnText.isNotEmpty
                              ? Padding(
                                  padding: const EdgeInsets.only(
                                    top: Dimensions.paddingSizeExtraSmall,
                                  ),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        '${'addons'.tr}: ',
                                        style: robotoMedium.copyWith(
                                          fontSize: Dimensions.fontSizeSmall,
                                        ),
                                      ),
                                      Flexible(
                                        child: Text(
                                          addOnText,
                                          style: robotoRegular.copyWith(
                                            fontSize: Dimensions.fontSizeSmall,
                                            color: Theme.of(
                                              context,
                                            ).disabledColor,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : const SizedBox(),
                          variationText!.isNotEmpty
                              ? Padding(
                                  padding: const EdgeInsets.only(
                                    top: 4,
                                  ),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 6,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Theme.of(context).disabledColor.withValues(alpha: 0.08),
                                      borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                                    ),
                                    child: Text(
                                      variationText,
                                      style: robotoRegular.copyWith(
                                        fontSize: Dimensions.fontSizeExtraSmall,
                                        color: Theme.of(context).disabledColor,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                )
                              : const SizedBox(),
                        ],
                      ),
                    ),
                    const SizedBox(width: Dimensions.paddingSizeDefault),
                    GetBuilder<CartController>(
                      builder: (cartController) {
                        return Container(
                          decoration: BoxDecoration(
                            color: Theme.of(context).cardColor,
                            borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.1),
                                blurRadius: 10,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              QuantityButton(
                                onTap: (cart.id != null && cartController.isCartItemLoading(cart.id!))
                                    ? null
                                    : () {
                                        if (cart.quantity! > 1) {
                                          Get.find<CartController>()
                                              .setQuantity(
                                                false,
                                                cartIndex,
                                                cart.stock,
                                                cart.quantityLimit,
                                              );
                                        } else {
                                          Get.find<CartController>()
                                              .removeFromCart(
                                                cartIndex,
                                                item: cart.item,
                                              );
                                        }
                                      },
                                isIncrement: false,
                                showRemoveIcon: cart.quantity! == 1,
                              ),
                              (cart.id != null && cartController.isCartItemLoading(cart.id!))
                                  ? SizedBox(
                                      height: 18,
                                      width: 18,
                                      child: CircularProgressIndicator(
                                        color: Theme.of(context).primaryColor,
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : Text(
                                      cart.quantity.toString(),
                                      style: robotoMedium.copyWith(
                                        fontSize: Dimensions.fontSizeExtraLarge,
                                      ),
                                    ),
                              QuantityButton(
                                onTap: (cart.id != null && cartController.isCartItemLoading(cart.id!))
                                    ? null
                                    : () {
                                        Get.find<CartController>()
                                            .forcefullySetModule(
                                              Get.find<CartController>()
                                                  .cartList[0]
                                                  .item!
                                                  .moduleId!,
                                            );
                                        Get.find<CartController>().setQuantity(
                                          true,
                                          cartIndex,
                                          cart.stock,
                                          cart.quantityLimit,
                                        );
                                      },
                                isIncrement: true,
                                color: (cart.id != null && cartController.isCartItemLoading(cart.id!))
                                    ? Theme.of(context).disabledColor
                                    : null,
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }



  String? _setupVariationText({required CartModel cart}) {
    String? variationText = '';

    if (Get.find<SplashController>()
        .getModuleConfig(cart.item!.moduleType)
        .newVariation!) {
      if (cart.foodVariations!.isNotEmpty) {
        for (int index = 0; index < cart.foodVariations!.length; index++) {
          if (cart.foodVariations![index].contains(true)) {
            variationText =
                '${variationText!}${variationText.isNotEmpty ? ', ' : ''}${cart.item!.foodVariations![index].name} (';
            for (int i = 0; i < cart.foodVariations![index].length; i++) {
              if (cart.foodVariations![index][i]!) {
                variationText =
                    '${variationText!}${variationText.endsWith('(') ? '' : ', '}${cart.item!.foodVariations![index].variationValues![i].level}';
              }
            }
            variationText = '${variationText!})';
          }
        }
      }
    } else {
      if (cart.variation!.isNotEmpty) {
        List<String> variationTypes = cart.variation![0].type!.split('-');
        if (variationTypes.length == cart.item!.choiceOptions!.length) {
          int index0 = 0;
          for (var choice in cart.item!.choiceOptions!) {
            variationText =
                '${variationText!}${(index0 == 0) ? '' : ',  '}${choice.title} - ${variationTypes[index0]}';
            index0 = index0 + 1;
          }
        } else {
          variationText = cart.item!.variations![0].type;
        }
      }
    }
    return variationText;
  }

  String? _setupAddonsText({required CartModel cart}) {
    String addOnText = '';
    int index0 = 0;
    List<int?> ids = [];
    List<int?> qtys = [];
    for (var addOn in cart.addOnIds!) {
      ids.add(addOn.id);
      qtys.add(addOn.quantity);
    }
    for (var addOn in cart.item!.addOns!) {
      if (ids.contains(addOn.id)) {
        addOnText =
            '$addOnText${(index0 == 0) ? '' : ',  '}${addOn.name} (${qtys[index0]})';
        index0 = index0 + 1;
      }
    }
    return addOnText;
  }

  num _getCartItemUnitPrice(CartModel cart) {
    num price = cart.item?.price ?? 0;

    // 1. Non-food variations (e.g. 100g, 500g)
    if (cart.variation != null && cart.variation!.isNotEmpty) {
      if (cart.variation![0].price != null && cart.variation![0].price! > 0) {
        return cart.variation![0].price!;
      }
      String? type = cart.variation![0].type;
      if (type != null && cart.item?.variations != null) {
        for (var v in cart.item!.variations!) {
          if (v.type == type) {
            return v.price ?? price;
          }
        }
      }
    }

    // 2. Food variations
    if (cart.foodVariations != null &&
        cart.foodVariations!.isNotEmpty &&
        cart.item?.foodVariations != null) {
      for (int i = 0; i < cart.foodVariations!.length; i++) {
        if (i < cart.item!.foodVariations!.length) {
          for (int j = 0; j < cart.foodVariations![i].length; j++) {
            if (cart.foodVariations![i][j] == true &&
                j <
                    (cart
                            .item!
                            .foodVariations![i]
                            .variationValues
                            ?.length ??
                        0)) {
              price +=
                  (cart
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

    // 3. Fallback to cart.price
    if (cart.price != null && cart.price! > 0) {
      return cart.price!;
    }

    return price;
  }
}

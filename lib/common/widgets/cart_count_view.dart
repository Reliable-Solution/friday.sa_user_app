import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:friday_sa/common/widgets/custom_snackbar.dart';
import 'package:friday_sa/features/cart/controllers/cart_controller.dart';
import 'package:friday_sa/features/item/controllers/item_controller.dart';
import 'package:friday_sa/features/item/domain/models/item_model.dart';
import 'package:friday_sa/features/splash/controllers/splash_controller.dart';
import 'package:friday_sa/util/dimensions.dart';
import 'package:friday_sa/util/styles.dart';
import 'package:friday_sa/features/store/controllers/store_controller.dart';

class CartCountView extends StatelessWidget {
  const CartCountView({
    super.key,
    required this.item,
    this.child,
    this.index = -1,
    this.isCompact = false,
    this.isOutOfStock,
  });
  final Item item;
  final Widget? child;
  final int? index;
  final bool isCompact;
  final bool? isOutOfStock;

  @override
  Widget build(BuildContext context) {
    final bool outOfStock = isOutOfStock ??
        ((Get.find<SplashController>().configModel?.moduleConfig?.module?.stock ?? false) &&
            (item.stock ?? 0) <= 0);
    return GetBuilder<CartController>(
      builder: (cartController) {
        int cartQty = cartController.cartQuantity(item.id!);
        int cartIndex = cartController.isExistInCart(
          item.id,
          cartController.cartVariant(item.id!),
          false,
          null,
        );
        return cartQty != 0
            ? Center(
                child: Container(
                  width: isCompact ? 80 : 115,
                  height: isCompact ? 26 : 36,
                  decoration: BoxDecoration(
                    color: Theme.of(context).primaryColor,
                    borderRadius: BorderRadius.circular(
                      Dimensions.radiusExtraLarge,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
                        onTap: () {
                          if (cartController.isItemLoading(item.id!)) return;
                          if (item.storeOpen == 0 || item.storeActive == false || (item.storeOpen == null && Get.find<StoreController>().store != null && item.storeId == Get.find<StoreController>().store!.id && (Get.find<StoreController>().store!.open == 0 || Get.find<StoreController>().store!.active == false))) {
                            Get.find<ItemController>().showStoreClosedSnackbar();
                          } else {
                            if (cartController
                                    .cartList[cartIndex]
                                    .quantity! >
                                1) {
                              cartController.setDirectlyAddToCartIndex(
                                index,
                              );
                              cartController.setQuantity(
                                false,
                                cartIndex,
                                cartController.cartList[cartIndex].stock,
                                cartController
                                    .cartList[cartIndex]
                                    .item!
                                    .quantityLimit,
                              );
                            } else {
                              cartController.removeFromCart(cartIndex);
                            }
                          }
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: Theme.of(context).cardColor,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Theme.of(context).primaryColor,
                            ),
                          ),
                          padding: EdgeInsets.all(
                            isCompact ? 2 : Dimensions.paddingSizeExtraSmall,
                          ),
                          child: Icon(
                            Icons.remove,
                            size: isCompact ? 14 : 20,
                            color: Theme.of(context).primaryColor,
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: isCompact ? 3 : Dimensions.paddingSizeSmall,
                        ),
                        child:
                            cartController.isItemLoading(item.id!)
                            ? SizedBox(
                                height: isCompact ? 14 : 20,
                                width: isCompact ? 14 : 20,
                                child: CircularProgressIndicator(
                                  color: Theme.of(context).cardColor,
                                ),
                              )
                            : Text(
                                cartQty.toString(),
                                style: robotoMedium.copyWith(
                                  color: Theme.of(context).cardColor,
                                  fontSize: isCompact
                                      ? Dimensions.fontSizeSmall
                                      : Dimensions.fontSizeDefault,
                                ),
                              ),
                      ),
                      InkWell(
                        onTap: () {
                          if (cartController.isItemLoading(item.id!)) return;
                          if (item.storeOpen == 0 || item.storeActive == false || (item.storeOpen == null && Get.find<StoreController>().store != null && item.storeId == Get.find<StoreController>().store!.id && (Get.find<StoreController>().store!.open == 0 || Get.find<StoreController>().store!.active == false))) {
                            Get.find<ItemController>().showStoreClosedSnackbar();
                          } else {
                            cartController.setDirectlyAddToCartIndex(index);
                            cartController.setQuantity(
                              true,
                              cartIndex,
                              cartController.cartList[cartIndex].stock,
                              cartController
                                  .cartList[cartIndex]
                                  .quantityLimit,
                            );
                          }
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: Theme.of(context).cardColor,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Theme.of(context).primaryColor,
                            ),
                          ),
                          padding: EdgeInsets.all(
                            isCompact ? 2 : Dimensions.paddingSizeExtraSmall,
                          ),
                          child: Icon(
                            Icons.add,
                            size: isCompact ? 14 : 20,
                            color: Theme.of(context).primaryColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )
            : InkWell(
                onTap: () {
                  if (outOfStock) {
                    showCustomSnackBar('out_of_stock'.tr);
                    return;
                  }
                  if (cartController.isItemLoading(item.id!)) return;
                  if (item.storeOpen == 0 || item.storeActive == false || (item.storeOpen == null && Get.find<StoreController>().store != null && item.storeId == Get.find<StoreController>().store!.id && (Get.find<StoreController>().store!.open == 0 || Get.find<StoreController>().store!.active == false))) {
                    Get.find<ItemController>().showStoreClosedSnackbar();
                  } else {
                    cartController.setDirectlyAddToCartIndex(index);
                    Get.find<ItemController>().itemDirectlyAddToCart(
                      item,
                      context,
                    );
                  }
                },
                child: child != null
                    ? (outOfStock ? Opacity(opacity: 0.35, child: child) : child)
                    : Container(
                        height: isCompact ? 25 : 28,
                        width: isCompact ? 25 : 28,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: outOfStock
                              ? Theme.of(context).disabledColor.withValues(alpha: 0.12)
                              : Theme.of(context).cardColor,
                          border: outOfStock
                              ? Border.all(
                                  color: Theme.of(context).disabledColor.withValues(alpha: 0.3),
                                  width: 1,
                                )
                              : null,
                          boxShadow: outOfStock
                              ? null
                              : const [
                                  BoxShadow(
                                    color: Colors.black12,
                                    blurRadius: 5,
                                    spreadRadius: 1,
                                  ),
                                ],
                        ),
                        child: cartController.isItemLoading(item.id!)
                            ? Padding(
                                padding: const EdgeInsets.all(5.0),
                                child: CircularProgressIndicator(
                                  color: Theme.of(context).primaryColor,
                                  strokeWidth: 2,
                                ),
                              )
                            : Icon(
                                Icons.add,
                                size: isCompact ? 18 : 20,
                                color: outOfStock
                                    ? Theme.of(context).disabledColor
                                    : Theme.of(context).primaryColor,
                              ),
                      ),
              );
      },
    );
  }
}

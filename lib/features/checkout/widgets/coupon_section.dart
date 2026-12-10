import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:friday_sa/features/coupon/controllers/coupon_controller.dart';
import 'package:friday_sa/features/language/controllers/language_controller.dart';
import 'package:friday_sa/features/checkout/controllers/checkout_controller.dart';
import 'package:friday_sa/helper/price_converter.dart';
import 'package:friday_sa/helper/responsive_helper.dart';
import 'package:friday_sa/util/dimensions.dart';
import 'package:friday_sa/util/images.dart';
import 'package:friday_sa/util/styles.dart';
import 'package:friday_sa/common/widgets/custom_snackbar.dart';
import 'package:friday_sa/features/checkout/widgets/coupon_bottom_sheet.dart';

class CouponSection extends StatelessWidget {
  const CouponSection({
    super.key,
    this.storeId,
    required this.checkoutController,
    required this.total,
    required this.price,
    required this.discount,
    required this.addOns,
    required this.deliveryCharge,
    required this.variationPrice,
  });
  final int? storeId;
  final CheckoutController checkoutController;
  final num total;
  final num price;
  final num discount;
  final num addOns;
  final num deliveryCharge;
  final num variationPrice;

  @override
  Widget build(BuildContext context) {
    num totalPrice = total;
    return storeId == null
        ? GetBuilder<CouponController>(
            builder: (couponController) {
              final bool isApplied = (couponController.discount != null && couponController.discount! > 0) || couponController.freeDelivery;
              final String appliedCouponCode = checkoutController.couponController.text.isNotEmpty
                  ? checkoutController.couponController.text
                  : (couponController.coupon?.code ?? '');

              return Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: Dimensions.paddingSizeLarge,
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('promo_code'.tr, style: robotoMedium),
                        if (!isApplied)
                          InkWell(
                            onTap: () {
                              if (ResponsiveHelper.isDesktop(context)) {
                                Get.dialog(
                                  Dialog(
                                    child: CouponBottomSheet(
                                      storeId:
                                          checkoutController.store?.id,
                                      checkoutController: checkoutController,
                                    ),
                                  ),
                                );
                              } else {
                                showModalBottomSheet(
                                  context: context,
                                  isScrollControlled: true,
                                  backgroundColor: Colors.transparent,
                                  builder: (con) => CouponBottomSheet(
                                    storeId:
                                        checkoutController.store?.id,
                                    checkoutController: checkoutController,
                                  ),
                                );
                              }
                            },
                            child: Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: Row(
                                children: [
                                  Text(
                                    'add_voucher'.tr,
                                    style: robotoMedium.copyWith(
                                      fontSize: Dimensions.fontSizeSmall,
                                      color: Theme.of(context).primaryColor,
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 4,
                                  ),
                                  Icon(
                                    Icons.arrow_forward_ios_rounded,
                                    size: 13,
                                    color: Theme.of(context).primaryColor,
                                    textDirection: TextDirection.ltr,
                                  ),
                                ],
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: Dimensions.paddingSizeExtraSmall),
                    isApplied
                        ? Container(
                            height: 50,
                            padding: const EdgeInsets.symmetric(
                              horizontal: Dimensions.paddingSizeDefault,
                            ),
                            decoration: BoxDecoration(
                              color: Theme.of(context).cardColor,
                              borderRadius: BorderRadius.circular(
                                Dimensions.radiusDefault,
                              ),
                              border: Border.all(
                                color: Theme.of(context).primaryColor,
                                width: 0.8,
                              ),
                            ),
                            child: Row(
                              children: [
                                Image.asset(
                                  Images.couponIcon,
                                  height: 18,
                                  width: 18,
                                  color: Theme.of(context).primaryColor,
                                ),
                                const SizedBox(width: Dimensions.paddingSizeSmall),
                                Expanded(
                                  child: Row(
                                    children: [
                                      Flexible(
                                        child: Text(
                                          appliedCouponCode.toUpperCase(),
                                          style: robotoMedium.copyWith(
                                            fontSize: Dimensions.fontSizeDefault,
                                            color: Theme.of(context).textTheme.bodyLarge?.color,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      const SizedBox(width: Dimensions.paddingSizeExtraSmall),
                                      Text(
                                        couponController.freeDelivery
                                            ? '(${'free_delivery'.tr})'
                                            : '(-${PriceConverter.convertPrice(couponController.discount)})',
                                        style: robotoMedium.copyWith(
                                          fontSize: Dimensions.fontSizeSmall,
                                          color: Theme.of(context).primaryColor,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                InkWell(
                                  onTap: () {
                                    totalPrice = totalPrice + (couponController.discount ?? 0);
                                    Get.find<CouponController>().removeCouponData(true);
                                    checkoutController.couponController.text = '';
                                    if (checkoutController.isPartialPay ||
                                        checkoutController.paymentMethodIndex == 1) {
                                      checkoutController.checkBalanceStatus(
                                        totalPrice,
                                        0,
                                      );
                                    }
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.all(4.0),
                                    child: Icon(
                                      Icons.close,
                                      size: 20,
                                      color: Theme.of(context).colorScheme.error,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )
                        : Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(
                                Dimensions.radiusDefault,
                              ),
                              border: Border.all(
                                color: Theme.of(context).primaryColor.withValues(alpha: 0.3),
                                width: 1,
                              ),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: SizedBox(
                                    height: 48,
                                    child: TextField(
                                      controller: checkoutController.couponController,
                                      style: robotoRegular.copyWith(
                                        height: ResponsiveHelper.isMobile(context)
                                            ? null
                                            : 2,
                                      ),
                                      decoration: InputDecoration(
                                        hintText: 'enter_promo_code'.tr,
                                        hintStyle: robotoRegular.copyWith(
                                          color: Theme.of(context).hintColor,
                                        ),
                                        isDense: true,
                                        filled: true,
                                        fillColor: Theme.of(context).cardColor,
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.horizontal(
                                            left: Radius.circular(
                                              Get.find<LocalizationController>().isLtr
                                                  ? Dimensions.radiusDefault
                                                  : 0,
                                            ),
                                            right: Radius.circular(
                                              Get.find<LocalizationController>().isLtr
                                                  ? 0
                                                  : Dimensions.radiusDefault,
                                            ),
                                          ),
                                          borderSide: BorderSide.none,
                                        ),
                                        prefixIcon: Padding(
                                          padding: const EdgeInsets.all(14),
                                          child: Image.asset(
                                            Images.couponIcon,
                                            height: 16,
                                            width: 16,
                                            color: Theme.of(context).primaryColor,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                InkWell(
                                  onTap: () async {
                                    if (checkoutController
                                        .couponController
                                        .text
                                        .trim()
                                        .isNotEmpty) {
                                      if (!couponController.isLoading) {
                                        Get.find<CouponController>()
                                            .applyCoupon(
                                              checkoutController
                                                  .couponController
                                                  .text
                                                  .trim(),
                                              (price - discount) +
                                                  addOns +
                                                  variationPrice,
                                              deliveryCharge,
                                              checkoutController.store?.id,
                                            )
                                            .then((discount) {
                                              if (discount != null && discount > 0) {
                                                showCustomSnackBar(
                                                  '${'you_got_discount_of'.tr} ${PriceConverter.convertPrice(discount)}',
                                                  isError: false,
                                                );
                                                if (checkoutController
                                                        .isPartialPay ||
                                                    checkoutController
                                                            .paymentMethodIndex ==
                                                        1) {
                                                  totalPrice =
                                                      totalPrice - discount;
                                                  checkoutController
                                                      .checkBalanceStatus(
                                                        totalPrice,
                                                        discount,
                                                      );
                                                }
                                              }
                                            });
                                      }
                                    } else {
                                      showCustomSnackBar(
                                        'enter_a_coupon_code'.tr,
                                      );
                                    }
                                  },
                                  child: Container(
                                    height: 40,
                                    width: 90,
                                    alignment: Alignment.center,
                                    margin: const EdgeInsets.all(4),
                                    decoration: BoxDecoration(
                                      color: Theme.of(context).primaryColor,
                                      borderRadius: BorderRadius.circular(
                                        Dimensions.radiusDefault,
                                      ),
                                    ),
                                    child: !couponController.isLoading
                                        ? Text(
                                            'apply'.tr,
                                            style: robotoMedium.copyWith(
                                              color: Theme.of(
                                                context,
                                              ).cardColor,
                                            ),
                                          )
                                        : const SizedBox(
                                            height: 20,
                                            width: 20,
                                            child: CircularProgressIndicator(
                                              valueColor:
                                                  AlwaysStoppedAnimation<Color>(
                                                Colors.white,
                                              ),
                                              strokeWidth: 2,
                                            ),
                                          ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                    const SizedBox(height: Dimensions.paddingSizeLarge),
                  ],
                ),
              );
            },
          )
        : const SizedBox();
  }
}

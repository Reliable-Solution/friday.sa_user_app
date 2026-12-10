import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:friday_sa/features/cart/controllers/cart_controller.dart';
import 'package:friday_sa/features/checkout/widgets/prescription_image_picker_widget.dart';
import 'package:friday_sa/features/coupon/controllers/coupon_controller.dart';
import 'package:friday_sa/features/splash/controllers/splash_controller.dart';
import 'package:friday_sa/features/profile/controllers/profile_controller.dart';
import 'package:friday_sa/common/models/config_model.dart';
import 'package:friday_sa/features/checkout/controllers/checkout_controller.dart';
import 'package:friday_sa/helper/auth_helper.dart';
import 'package:friday_sa/helper/price_converter.dart';
import 'package:friday_sa/helper/responsive_helper.dart';
import 'package:friday_sa/util/dimensions.dart';
import 'package:friday_sa/util/styles.dart';
// import 'package:friday_sa/features/checkout/widgets/condition_check_box.dart';
import 'package:friday_sa/features/checkout/widgets/coupon_section.dart';
import 'package:friday_sa/features/checkout/widgets/note_prescription_section.dart';

class BottomSection extends StatelessWidget {
  const BottomSection({
    super.key,
    required this.checkoutController,
    required this.total,
    required this.module,
    required this.subTotal,
    required this.discount,
    required this.couponController,
    required this.taxIncluded,
    required this.tax,
    required this.deliveryCharge,
    required this.todayClosed,
    required this.tomorrowClosed,
    required this.orderAmount,
    this.maxCodOrderAmount,
    this.storeId,
    this.taxPercent,
    required this.price,
    required this.addOns,
    this.checkoutButton,
    required this.isPrescriptionRequired,
    required this.referralDiscount,
    required this.variationPrice,
  });
  final CheckoutController checkoutController;
  final num total;
  final Module module;
  final num subTotal;
  final num discount;
  final CouponController couponController;
  final bool taxIncluded;
  final num tax;
  final num deliveryCharge;
  final bool todayClosed;
  final bool tomorrowClosed;
  final num orderAmount;
  final num? maxCodOrderAmount;
  final int? storeId;
  final num? taxPercent;
  final num price;
  final num addOns;
  final Widget? checkoutButton;
  final bool isPrescriptionRequired;
  final num referralDiscount;
  final num variationPrice;

  @override
  Widget build(BuildContext context) {
    bool takeAway = checkoutController.orderType == 'take_away';
    bool isDesktop = ResponsiveHelper.isDesktop(context);
    bool isGuestLoggedIn = AuthHelper.isGuestLoggedIn();
    return Container(
      decoration: ResponsiveHelper.isDesktop(context)
          ? BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
              border: Border.all(
                color: Theme.of(context).hintColor.withValues(alpha: 0.1),
                width: 0.5,
              ),
            )
          : null,
      padding: EdgeInsets.symmetric(
        vertical: isDesktop ? Dimensions.paddingSizeSmall : 0,
      ),
      child: Column(
        children: [
          isDesktop
              ? pricingView(context: context, takeAway: takeAway)
              : const SizedBox(),

          const SizedBox(height: Dimensions.paddingSizeSmall),

          /// Coupon
          isDesktop && !isGuestLoggedIn
              ? CouponSection(
                  storeId: storeId,
                  checkoutController: checkoutController,
                  total: total,
                  price: price,
                  discount: discount,
                  addOns: addOns,
                  deliveryCharge: deliveryCharge,
                  variationPrice: variationPrice,
                )
              : const SizedBox(),

          Container(
            decoration: BoxDecoration(color: Theme.of(context).cardColor),
            padding: EdgeInsets.only(
              top: Dimensions.paddingSizeDefault,
              bottom: isDesktop ? Dimensions.paddingSizeDefault : 0,
              left: Dimensions.paddingSizeLarge,
              right: Dimensions.paddingSizeLarge,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ///Additional Note & prescription..
                NoteAndPrescriptionSection(
                  checkoutController: checkoutController,
                  storeId: storeId,
                ),

                // isDesktop && !isGuestLoggedIn
                //     ? PartialPayView(
                //         totalPrice: total,
                //         isPrescription: storeId != null,
                //       )
                //     : const SizedBox(),
                !isDesktop
                    ? pricingView(context: context, takeAway: takeAway)
                    : const SizedBox(),

                /// Prescription Image Picker (only show when enabled)
                (storeId == null &&
                        (Get.find<SplashController>()
                                .configModel
                                ?.moduleConfig
                                ?.module
                                ?.orderAttachment ??
                            false))
                    ? Padding(
                        padding: const EdgeInsets.only(
                          top: Dimensions.paddingSizeSmall,
                        ),
                        child: PrescriptionImagePickerWidget(
                          checkoutController: checkoutController,
                          storeId: storeId,
                          isPrescriptionRequired: isPrescriptionRequired,
                        ),
                      )
                    : const SizedBox(),
                ResponsiveHelper.isDesktop(context)
                    ? Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    'total_amount'.tr,
                                    style: robotoMedium.copyWith(
                                      fontSize: Dimensions.fontSizeLarge,
                                      color: Theme.of(context).primaryColor,
                                    ),
                                  ),
                                  if (taxIncluded && tax > 0) ...[
                                    const SizedBox(width: 4),
                                    Text(
                                      '(${'vat_included'.tr})',
                                      style: robotoRegular.copyWith(
                                        fontSize: Dimensions.fontSizeExtraSmall,
                                        color: Theme.of(context).primaryColor.withValues(alpha: 0.8),
                                      ),
                                    ),
                                  ],
                                  storeId == null
                                      ? const SizedBox()
                                      : Text(
                                          'Once_your_order_is_confirmed_you_will_receive'
                                              .tr,
                                          style: robotoRegular.copyWith(
                                            fontSize:
                                                Dimensions.fontSizeOverSmall,
                                            color: Theme.of(
                                              context,
                                            ).disabledColor,
                                          ),
                                        ),
                                ],
                              ),
                              storeId == null
                                  ? const SizedBox()
                                  : Text(
                                      'a_notification_with_your_bill_total'.tr,
                                      style: robotoRegular.copyWith(
                                        fontSize: Dimensions.fontSizeOverSmall,
                                        color: Theme.of(context).disabledColor,
                                      ),
                                    ),
                            ],
                          ),
                          ((checkoutController.viewTotalPrice == null ||
                                      checkoutController.viewTotalPrice == 0) &&
                                  (checkoutController.distance == -1 ||
                                      checkoutController.isAddressLoading))
                              ? Text(
                                  'calculating'.tr,
                                  style: robotoMedium.copyWith(
                                    fontSize: Dimensions.fontSizeLarge,
                                    color: Theme.of(context).primaryColor,
                                  ),
                                )
                              : PriceConverter.convertAnimationPrice(
                                  checkoutController.viewTotalPrice,
                                  textStyle: robotoMedium.copyWith(
                                    fontSize: Dimensions.fontSizeLarge,
                                    color: checkoutController.isPartialPay
                                        ? Theme.of(
                                            context,
                                          ).textTheme.bodyMedium!.color
                                        : Theme.of(context).primaryColor,
                                  ),
                                ),
                        ],
                      )
                    : const SizedBox(),
              ],
            ),
          ),

          ResponsiveHelper.isDesktop(context)
              ? Padding(
                  padding: const EdgeInsets.only(
                    top: Dimensions.paddingSizeLarge,
                  ),
                  child: checkoutButton,
                )
              : const SizedBox(),
        ],
      ),
    );
  }

  Widget pricingView({required BuildContext context, required bool takeAway}) {
    return Column(
      children: [
        ResponsiveHelper.isDesktop(context)
            ? Align(
                alignment: Alignment.topLeft,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: Dimensions.paddingSizeDefault,
                    vertical: Dimensions.paddingSizeSmall,
                  ),
                  child: Text(
                    'order_summary'.tr,
                    style: robotoBold.copyWith(
                      fontSize: Dimensions.fontSizeLarge,
                    ),
                  ),
                ),
              )
            : const SizedBox(),
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: ResponsiveHelper.isDesktop(context)
                ? Dimensions.paddingSizeLarge
                : 0,
          ),
          child: Column(
            children: [
              storeId == null
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          (module.addOn ?? false)
                              ? 'subtotal'.tr
                              : 'item_price'.tr,
                          style: robotoMedium,
                        ),
                        Text(
                          PriceConverter.convertPrice(subTotal),
                          style: robotoMedium,
                        ),
                      ],
                    )
                  : const SizedBox(),
              SizedBox(
                height: storeId == null ? Dimensions.paddingSizeSmall : 0,
              ),
              (storeId == null && discount > 0)
                  ? Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('discount'.tr, style: robotoRegular),
                            PriceConverter.convertAnimationPrice(
                              discount,
                              textStyle: robotoRegular,
                            ),
                          ],
                        ),
                        const SizedBox(height: Dimensions.paddingSizeSmall),
                      ],
                    )
                  : const SizedBox(),
              (couponController.discount! > 0 || couponController.freeDelivery)
                  ? Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('coupon_discount'.tr, style: robotoRegular),
                            (couponController.coupon != null &&
                                    couponController.coupon!.couponType ==
                                        'free_delivery')
                                ? Text(
                                    'free_delivery'.tr,
                                    style: robotoRegular.copyWith(
                                      color: Theme.of(context).primaryColor,
                                    ),
                                  )
                                : PriceConverter.convertAnimationPrice(
                                    couponController.discount,
                                    textStyle: robotoRegular,
                                  ),
                          ],
                        ),
                        const SizedBox(height: Dimensions.paddingSizeSmall),
                      ],
                    )
                  : const SizedBox(),
              referralDiscount > 0
                  ? Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('referral_discount'.tr, style: robotoRegular),
                            PriceConverter.convertAnimationPrice(
                              referralDiscount,
                              textStyle: robotoRegular,
                            ),
                          ],
                        ),
                        const SizedBox(height: Dimensions.paddingSizeSmall),
                      ],
                    )
                  : const SizedBox(),
              (storeId == null && tax > 0 && !taxIncluded)
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${'vat_tax'.tr} ($taxPercent%)',
                          style: robotoRegular,
                        ),
                        PriceConverter.convertAnimationPrice(
                          tax,
                          textStyle: robotoRegular,
                        ),
                      ],
                    )
                  : const SizedBox(),
              SizedBox(height: (tax > 0 && !taxIncluded) ? Dimensions.paddingSizeSmall : 0),
              (!takeAway &&
                      Get.find<SplashController>().configModel!.dmTipsStatus ==
                          1)
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('delivery_man_tips'.tr, style: robotoRegular),
                        PriceConverter.convertAnimationPrice(
                          checkoutController.tips,
                          textStyle: robotoRegular,
                        ),
                      ],
                    )
                  : const SizedBox.shrink(),
              SizedBox(
                height:
                    !takeAway &&
                        Get.find<SplashController>()
                                .configModel!
                                .dmTipsStatus ==
                            1
                    ? Dimensions.paddingSizeSmall
                    : 0.0,
              ),
              (checkoutController.store!.extraPackagingStatus! &&
                      Get.find<CartController>().needExtraPackage)
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('extra_packaging'.tr, style: robotoRegular),
                        PriceConverter.convertAnimationPrice(
                          checkoutController.store!.extraPackagingAmount,
                          textStyle: robotoRegular,
                        ),
                      ],
                    )
                  : const SizedBox.shrink(),
              SizedBox(
                height:
                    checkoutController.store!.extraPackagingStatus! &&
                        Get.find<CartController>().needExtraPackage
                    ? Dimensions.paddingSizeSmall
                    : 0.0,
              ),
              ((AuthHelper.isGuestLoggedIn() &&
                          checkoutController.guestAddress == null) ||
                      takeAway)
                  ? const SizedBox()
                  : Builder(
                      builder: (context) {
                        bool isFreeDelivery =
                            deliveryCharge == 0 ||
                            (couponController.coupon != null &&
                                couponController.coupon!.couponType ==
                                    'free_delivery');
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('delivery_fee'.tr, style: robotoRegular),
                            (deliveryCharge == -1 &&
                                    (checkoutController.distance == -1 ||
                                        checkoutController.isAddressLoading))
                                ? Text(
                                    'calculating'.tr,
                                    style: robotoRegular.copyWith(
                                      color: Theme.of(context).disabledColor,
                                    ),
                                  )
                                : isFreeDelivery
                                ? Text(
                                    'free'.tr,
                                    style: robotoMedium.copyWith(
                                      color: Colors.green,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  )
                                : PriceConverter.convertAnimationPrice(
                                    deliveryCharge,
                                    textStyle: robotoRegular,
                                  ),
                          ],
                        );
                      },
                    ),
              SizedBox(
                height:
                    Get.find<SplashController>()
                            .configModel!
                            .additionalChargeStatus! &&
                        !((AuthHelper.isGuestLoggedIn() &&
                                checkoutController.guestAddress == null) ||
                            takeAway)
                    ? Dimensions.paddingSizeSmall
                    : 0,
              ),
              Get.find<SplashController>().configModel!.additionalChargeStatus!
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          Get.find<SplashController>()
                              .configModel!
                              .additionalChargeName!,
                          style: robotoRegular,
                        ),
                        PriceConverter.convertAnimationPrice(
                          Get.find<SplashController>()
                              .configModel!
                              .additionCharge,
                          textStyle: robotoRegular,
                        ),
                      ],
                    )
                  : const SizedBox(),
              SizedBox(
                height: checkoutController.isPartialPay
                    ? Dimensions.paddingSizeSmall
                    : 0,
              ),
              checkoutController.isPartialPay
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('paid_by_wallet'.tr, style: robotoRegular),
                        PriceConverter.convertAnimationPrice(
                          Get.find<ProfileController>()
                              .userInfoModel!
                              .walletBalance,
                          textStyle: robotoRegular,
                        ),
                      ],
                    )
                  : const SizedBox(),
              SizedBox(
                height: checkoutController.isPartialPay
                    ? Dimensions.paddingSizeSmall
                    : 0,
              ),
              checkoutController.isPartialPay
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'due_payment'.tr,
                              style: robotoMedium.copyWith(
                                fontSize: Dimensions.fontSizeLarge,
                                color: !ResponsiveHelper.isDesktop(context)
                                    ? Theme.of(context).textTheme.bodyMedium!.color
                                    : Theme.of(context).primaryColor,
                              ),
                            ),
                            if (taxIncluded && tax > 0)
                              Text(
                                '(${'vat_included'.tr})',
                                style: robotoRegular.copyWith(
                                  fontSize: Dimensions.fontSizeExtraSmall,
                                  color: Theme.of(context).primaryColor.withValues(alpha: 0.8),
                                ),
                              ),
                          ],
                        ),
                        ((checkoutController.viewTotalPrice == null ||
                                    checkoutController.viewTotalPrice == 0) &&
                                (checkoutController.distance == -1 ||
                                    checkoutController.isAddressLoading))
                            ? Text(
                                'calculating'.tr,
                                style: robotoMedium.copyWith(
                                  fontSize: Dimensions.fontSizeLarge,
                                  color: !ResponsiveHelper.isDesktop(context)
                                      ? Theme.of(
                                          context,
                                        ).textTheme.bodyMedium!.color
                                      : Theme.of(context).primaryColor,
                                ),
                              )
                            : PriceConverter.convertAnimationPrice(
                                checkoutController.viewTotalPrice,
                                textStyle: robotoMedium.copyWith(
                                  fontSize: Dimensions.fontSizeLarge,
                                  color: !ResponsiveHelper.isDesktop(context)
                                      ? Theme.of(
                                          context,
                                        ).textTheme.bodyMedium!.color
                                      : Theme.of(context).primaryColor,
                                ),
                              ),
                      ],
                    )
                  : const SizedBox(),
              Padding(
                padding: EdgeInsets.only(
                  top: Dimensions.paddingSizeSmall,
                  bottom: ResponsiveHelper.isDesktop(context)
                      ? Dimensions.paddingSizeSmall
                      : 2,
                ),
                child: Divider(
                  thickness: 1,
                  color: Theme.of(context).hintColor.withValues(alpha: 0.5),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

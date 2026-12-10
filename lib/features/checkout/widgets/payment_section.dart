import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:friday_sa/features/splash/controllers/splash_controller.dart';
import 'package:friday_sa/features/checkout/controllers/checkout_controller.dart';
import 'package:friday_sa/helper/price_converter.dart';
import 'package:friday_sa/helper/responsive_helper.dart';
import 'package:friday_sa/util/dimensions.dart';
import 'package:friday_sa/util/images.dart';
import 'package:friday_sa/util/styles.dart';
import 'package:friday_sa/features/checkout/widgets/payment_method_bottom_sheet.dart';

class PaymentSection extends StatelessWidget {
  const PaymentSection({
    super.key,
    this.storeId,
    required this.isCashOnDeliveryActive,
    required this.isDigitalPaymentActive,
    required this.isWalletActive,
    required this.total,
    required this.checkoutController,
    required this.isOfflinePaymentActive,
  });
  final int? storeId;
  final bool isCashOnDeliveryActive;
  final bool isDigitalPaymentActive;
  final bool isWalletActive;
  final num total;
  final CheckoutController checkoutController;
  final bool isOfflinePaymentActive;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              storeId != null
                  ? 'payment_method'.tr
                  : 'choose_payment_method'.tr,
              style: robotoMedium,
            ),
            storeId == null && !ResponsiveHelper.isDesktop(context)
                ? InkWell(
                    onTap: () {
                      Get.bottomSheet(
                        PaymentMethodBottomSheet(
                          isCashOnDeliveryActive: isCashOnDeliveryActive,
                          isDigitalPaymentActive: isDigitalPaymentActive,
                          isWalletActive: isWalletActive,
                          storeId: storeId,
                          totalPrice: total,
                          isOfflinePaymentActive: isOfflinePaymentActive,
                        ),
                        backgroundColor: Colors.transparent,
                        isScrollControlled: true,
                      );
                    },
                    child: Image.asset(
                      Images.paymentSelect,
                      height: 24,
                      width: 24,
                    ),
                  )
                : const SizedBox(),
          ],
        ),
        !ResponsiveHelper.isDesktop(context)
            ? const Divider()
            : const SizedBox(height: Dimensions.paddingSizeSmall),
        SizedBox(
          height: !ResponsiveHelper.isDesktop(context)
              ? Dimensions.paddingSizeSmall
              : 0,
        ),
        Container(
          decoration: ResponsiveHelper.isDesktop(context)
              ? BoxDecoration(
                  borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                  color: Theme.of(context).cardColor,
                  border: Border.all(
                    color: Theme.of(
                      context,
                    ).disabledColor.withValues(alpha: 0.3),
                    width: 1,
                  ),
                )
              : const BoxDecoration(),
          padding: ResponsiveHelper.isDesktop(context)
              ? const EdgeInsets.symmetric(
                  vertical: Dimensions.paddingSizeSmall,
                  horizontal: Dimensions.radiusDefault,
                )
              : EdgeInsets.zero,
          child: storeId != null
              ? checkoutController.paymentMethodIndex == 0
                    ? Row(
                        children: [
                          Image.asset(
                            Images.cash,
                            width: 20,
                            height: 20,
                            color: Theme.of(
                              context,
                            ).textTheme.bodyMedium!.color,
                          ),
                          const SizedBox(width: Dimensions.paddingSizeSmall),
                          Expanded(
                            child: Text(
                              'cash_on_delivery'.tr,
                              style: robotoMedium.copyWith(
                                fontSize: Dimensions.fontSizeSmall,
                                color: Theme.of(context).disabledColor,
                              ),
                            ),
                          ),
                          Text(
                            PriceConverter.convertPrice(total),
                            textDirection: TextDirection.ltr,
                            style: robotoMedium.copyWith(
                              fontSize: Dimensions.fontSizeLarge,
                              color: Theme.of(context).primaryColor,
                            ),
                          ),
                        ],
                      )
                    : const SizedBox()
              : InkWell(
                  onTap: () {
                    if (ResponsiveHelper.isDesktop(context)) {
                      Get.dialog(
                        Dialog(
                          backgroundColor: Colors.transparent,
                          child: PaymentMethodBottomSheet(
                            isCashOnDeliveryActive: isCashOnDeliveryActive,
                            isDigitalPaymentActive: isDigitalPaymentActive,
                            isWalletActive: isWalletActive,
                            storeId: storeId,
                            totalPrice: total,
                            isOfflinePaymentActive: isOfflinePaymentActive,
                          ),
                        ),
                      );
                    } else {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        builder: (con) => PaymentMethodBottomSheet(
                          isCashOnDeliveryActive: isCashOnDeliveryActive,
                          isDigitalPaymentActive: isDigitalPaymentActive,
                          isWalletActive: isWalletActive,
                          storeId: storeId,
                          totalPrice: total,
                          isOfflinePaymentActive: isOfflinePaymentActive,
                        ),
                      );
                    }
                  },
                  child: Row(
                    children: [
                      checkoutController.paymentMethodIndex != -1
                          ? Image.asset(
                              checkoutController.paymentMethodIndex == 0
                                  ? Images.cash
                                  : checkoutController.paymentMethodIndex == 1
                                  ? Images.wallet
                                  : checkoutController.paymentMethodIndex == 2
                                  ? Images.digitalPayment
                                  : Images.cash,
                              width: 20,
                              height: 20,
                              color: Theme.of(
                                context,
                              ).textTheme.bodyMedium!.color,
                            )
                          : Icon(
                              !ResponsiveHelper.isDesktop(context)
                                  ? Icons.wallet_outlined
                                  : Icons.add_circle_outline_sharp,
                              size: 18,
                              color: !ResponsiveHelper.isDesktop(context)
                                  ? Theme.of(context).disabledColor
                                  : Theme.of(context).primaryColor,
                            ),
                      const SizedBox(width: Dimensions.paddingSizeSmall),

                      Expanded(
                        child: Row(
                          children: [
                            Text(
                              checkoutController.paymentMethodIndex == 0
                                  ? 'cash_on_delivery'.tr
                                  : checkoutController.paymentMethodIndex == 1
                                  ? 'wallet_payment'.tr
                                  : checkoutController.paymentMethodIndex == 2
                                  ? '${'digital_payment'.tr}${_getDigitalPaymentTitle(checkoutController).isNotEmpty ? ' (${_getDigitalPaymentTitle(checkoutController)})' : ''}'
                                  : checkoutController.paymentMethodIndex == 3
                                  ? '${'offline_payment'.tr}(${checkoutController.offlineMethodList![checkoutController.selectedOfflineBankIndex].methodName})'
                                  : !ResponsiveHelper.isDesktop(context)
                                  ? 'select_payment_method'.tr
                                  : 'add_payment_method'.tr,
                              style: robotoMedium.copyWith(
                                fontSize: Dimensions.fontSizeSmall,
                                color: !ResponsiveHelper.isDesktop(context)
                                    ? Theme.of(context).disabledColor
                                    : checkoutController.paymentMethodIndex ==
                                          -1
                                    ? Theme.of(context).primaryColor
                                    : Theme.of(context).disabledColor,
                              ),
                            ),
                            checkoutController.paymentMethodIndex == -1 &&
                                    !ResponsiveHelper.isDesktop(context)
                                ? Padding(
                                    padding: const EdgeInsets.only(
                                      left: Dimensions.paddingSizeExtraSmall,
                                    ),
                                    child: Icon(
                                      Icons.warning_rounded,
                                      size: 16,
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.error,
                                    ),
                                  )
                                : const SizedBox(),
                          ],
                        ),
                      ),
                      checkoutController.paymentMethodIndex != -1
                          ? ((checkoutController.viewTotalPrice == null ||
                                      checkoutController.viewTotalPrice == 0) &&
                                  (checkoutController.isAddressLoading ||
                                      (checkoutController.orderType != 'take_away' &&
                                          (checkoutController.distance == null ||
                                              checkoutController.distance == -1))))
                              ? Text(
                                  'calculating'.tr,
                                  style: robotoMedium.copyWith(
                                    fontSize: Dimensions.fontSizeSmall,
                                    color: Theme.of(context).disabledColor,
                                  ),
                                )
                              : PriceConverter.convertAnimationPrice(
                                  checkoutController.viewTotalPrice,
                                  textStyle: robotoMedium.copyWith(
                                    fontSize: Dimensions.fontSizeLarge,
                                    color: Theme.of(context).primaryColor,
                                  ),
                                )
                          : const SizedBox(),
                      // Text(
                      //   PriceConverter.convertPrice(total), textDirection: TextDirection.ltr,
                      //   style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeLarge, color: Theme.of(context).primaryColor),
                      // ),
                      SizedBox(
                        width: ResponsiveHelper.isDesktop(context)
                            ? Dimensions.paddingSizeSmall
                            : 0,
                      ),

                      storeId == null && ResponsiveHelper.isDesktop(context)
                          ? InkWell(
                              onTap: () {
                                Get.dialog(
                                  Dialog(
                                    backgroundColor: Colors.transparent,
                                    child: PaymentMethodBottomSheet(
                                      isCashOnDeliveryActive:
                                          isCashOnDeliveryActive,
                                      isDigitalPaymentActive:
                                          isDigitalPaymentActive,
                                      isWalletActive: isWalletActive,
                                      storeId: storeId,
                                      totalPrice: total,
                                      isOfflinePaymentActive:
                                          isOfflinePaymentActive,
                                    ),
                                  ),
                                );
                              },
                              child: Image.asset(
                                Images.paymentSelect,
                                height: 24,
                                width: 24,
                              ),
                            )
                          : const SizedBox(),
                    ],
                  ),
                ),
        ),
      ],
    );
  }

  String _getDigitalPaymentTitle(CheckoutController checkoutController) {
    if (checkoutController.digitalPaymentName != null &&
        checkoutController.digitalPaymentName!.isNotEmpty) {
      try {
        final activeGateways =
            Get.find<SplashController>().configModel?.activePaymentMethodList;
        if (activeGateways != null && activeGateways.isNotEmpty) {
          for (var gateway in activeGateways) {
            if (gateway.getWay?.toLowerCase() ==
                checkoutController.digitalPaymentName?.toLowerCase()) {
              if (gateway.getWayTitle != null &&
                  gateway.getWayTitle!.isNotEmpty) {
                return gateway.getWayTitle!;
              }
            }
          }
        }
      } catch (e) {
        debugPrint('Error getting gateway title: $e');
      }
      String name = checkoutController.digitalPaymentName!;
      if (name.toLowerCase() == 'elm') return 'ELM';
      if (name.toLowerCase() == 'clickpay') return 'Clickpay';
      return name.replaceAll('_', ' ').capitalizeFirst ?? name;
    }
    return '';
  }
}


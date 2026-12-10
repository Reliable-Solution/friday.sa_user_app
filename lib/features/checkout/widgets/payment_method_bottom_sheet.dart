import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:just_the_tooltip/just_the_tooltip.dart';
import 'package:friday_sa/features/splash/controllers/splash_controller.dart';
import 'package:friday_sa/features/profile/controllers/profile_controller.dart';
import 'package:friday_sa/features/checkout/controllers/checkout_controller.dart';
import 'package:friday_sa/helper/auth_helper.dart';
import 'package:friday_sa/helper/price_converter.dart';
import 'package:friday_sa/helper/responsive_helper.dart';
import 'package:friday_sa/util/dimensions.dart';
import 'package:friday_sa/util/images.dart';
import 'package:friday_sa/util/styles.dart';
import 'package:friday_sa/common/widgets/custom_button.dart';
import 'package:friday_sa/common/widgets/custom_snackbar.dart';
import 'package:friday_sa/features/payment/widgets/offline_payment_button.dart';
import 'package:friday_sa/features/checkout/widgets/payment_button_new.dart';

class PaymentMethodBottomSheet extends StatefulWidget {
  const PaymentMethodBottomSheet({
    super.key,
    required this.isCashOnDeliveryActive,
    required this.isDigitalPaymentActive,
    required this.isWalletActive,
    required this.storeId,
    required this.totalPrice,
    required this.isOfflinePaymentActive,
    this.onSelectPayment,
    this.buttonText,
  });
  final bool isCashOnDeliveryActive;
  final bool isDigitalPaymentActive;
  final bool isOfflinePaymentActive;
  final bool isWalletActive;
  final int? storeId;
  final num totalPrice;
  final Function()? onSelectPayment;
  final String? buttonText;

  @override
  State<PaymentMethodBottomSheet> createState() =>
      _PaymentMethodBottomSheetState();
}

class _PaymentMethodBottomSheetState extends State<PaymentMethodBottomSheet> {
  bool canSelectWallet = true;
  bool notHideCod = true;
  bool notHideWallet = true;
  bool notHideDigital = true;
  bool _isSubmitting = false;
  final JustTheController tooltipController = JustTheController();

  @override
  void initState() {
    super.initState();

    if (!AuthHelper.isGuestLoggedIn()) {
      num walletBalance =
          Get.find<ProfileController>().userInfoModel?.walletBalance ?? 0;
      if (walletBalance < widget.totalPrice) {
        canSelectWallet = false;
      }
      if (Get.find<CheckoutController>().isPartialPay) {
        notHideWallet = false;
        if (Get.find<SplashController>().configModel?.partialPaymentMethod ==
            'cod') {
          notHideCod = true;
          notHideDigital = false;
        } else if (Get.find<SplashController>()
                .configModel
                ?.partialPaymentMethod ==
            'digital_payment') {
          notHideCod = false;
          notHideDigital = true;
        } else if (Get.find<SplashController>()
                .configModel
                ?.partialPaymentMethod ==
            'both') {
          notHideCod = true;
          notHideDigital = true;
        }
      }
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final checkoutController = Get.find<CheckoutController>();
      if (checkoutController.paymentMethodIndex == -1) {
        bool hasCod = widget.isCashOnDeliveryActive && notHideCod;
        bool hasWallet = widget.isWalletActive &&
            notHideWallet &&
            AuthHelper.isLoggedIn() &&
            canSelectWallet;
        final activeDigitalList =
            Get.find<SplashController>().configModel?.activePaymentMethodList;
        bool hasDigital = widget.isDigitalPaymentActive &&
            notHideDigital &&
            (activeDigitalList?.isNotEmpty ?? false);
        final offlineList = checkoutController.offlineMethodList;
        bool hasOffline = widget.isOfflinePaymentActive &&
            (offlineList?.isNotEmpty ?? false);

        int totalCount = (hasCod ? 1 : 0) +
            (hasWallet ? 1 : 0) +
            (hasDigital ? (activeDigitalList?.length ?? 0) : 0) +
            (hasOffline ? (offlineList?.length ?? 0) : 0);

        if (totalCount == 1) {
          if (hasCod) {
            checkoutController.setPaymentMethod(0);
          } else if (hasWallet) {
            checkoutController.setPaymentMethod(1);
          } else if (hasDigital &&
              activeDigitalList != null &&
              activeDigitalList.isNotEmpty) {
            checkoutController.setPaymentMethod(2);
            if (activeDigitalList.first.getWay != null) {
              checkoutController.changeDigitalPaymentName(
                activeDigitalList.first.getWay!,
              );
            }
          } else if (hasOffline &&
              offlineList != null &&
              offlineList.isNotEmpty) {
            checkoutController.setPaymentMethod(3);
            checkoutController.selectOfflineBank(0);
          }
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    bool isLoggedIn = AuthHelper.isLoggedIn();
    bool isDesktop = ResponsiveHelper.isDesktop(context);

    return SizedBox(
      width: 550,
      child: Container(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.9,
        ),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.vertical(
            top: const Radius.circular(Dimensions.radiusLarge),
            bottom: Radius.circular(
              ResponsiveHelper.isDesktop(context) ? Dimensions.radiusLarge : 0,
            ),
          ),
        ),
        padding: EdgeInsets.symmetric(
          horizontal: isDesktop
              ? Dimensions.paddingSizeSmall
              : Dimensions.paddingSizeLarge,
          vertical: Dimensions.paddingSizeLarge,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ResponsiveHelper.isDesktop(context)
                ? Align(
                    alignment: Alignment.topRight,
                    child: InkWell(
                      onTap: Get.back,
                      child: Container(
                        height: 30,
                        width: 30,
                        margin: const EdgeInsets.symmetric(
                          vertical: Dimensions.paddingSizeExtraSmall,
                        ),
                        decoration: BoxDecoration(
                          color: Theme.of(context).cardColor,
                          borderRadius: BorderRadius.circular(50),
                        ),
                        child: const Icon(Icons.clear),
                      ),
                    ),
                  )
                : Align(
                    alignment: Alignment.center,
                    child: Container(
                      height: 4,
                      width: 35,
                      margin: const EdgeInsets.symmetric(
                        vertical: Dimensions.paddingSizeExtraSmall,
                      ),
                      decoration: BoxDecoration(
                        color: Theme.of(context).disabledColor,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
            const SizedBox(height: Dimensions.paddingSizeLarge),
            Flexible(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: isDesktop ? Dimensions.paddingSizeDefault : 0,
                  ),
                  child: GetBuilder<CheckoutController>(
                    builder: (checkoutController) {
                      bool hasCod = widget.isCashOnDeliveryActive && notHideCod;
                      bool hasWallet = widget.isWalletActive && notHideWallet && isLoggedIn;
                      bool hasDigital = widget.isDigitalPaymentActive &&
                          notHideDigital &&
                          (Get.find<SplashController>().configModel?.activePaymentMethodList?.isNotEmpty ?? false);
                      bool hasOffline = widget.isOfflinePaymentActive &&
                          (checkoutController.offlineMethodList?.isNotEmpty ?? false);
                      bool hasAnyPaymentMethod = hasCod || hasWallet || hasDigital || hasOffline;

                      if (!hasAnyPaymentMethod) {
                        return Container(
                          padding: const EdgeInsets.symmetric(
                            vertical: Dimensions.paddingSizeExtraLarge,
                            horizontal: Dimensions.paddingSizeDefault,
                          ),
                          alignment: Alignment.center,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              const SizedBox(height: Dimensions.paddingSizeDefault),
                              Container(
                                height: 75,
                                width: 75,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Theme.of(context).primaryColor.withValues(alpha: 0.1),
                                ),
                                child: Icon(
                                  Icons.credit_card_off_rounded,
                                  size: 38,
                                  color: Theme.of(context).primaryColor,
                                ),
                              ),
                              const SizedBox(height: Dimensions.paddingSizeLarge),
                              Text(
                                'no_payment_method_is_enabled'.tr,
                                style: robotoBold.copyWith(
                                  fontSize: Dimensions.fontSizeLarge,
                                  color: Theme.of(context).textTheme.bodyLarge?.color,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: Dimensions.paddingSizeExtraLarge),
                            ],
                          ),
                        );
                      }

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: Dimensions.paddingSizeDefault),
                          Align(
                            alignment: Alignment.center,
                            child: Text(
                              'payment_method'.tr,
                              style: robotoBold.copyWith(
                                fontSize: Dimensions.fontSizeLarge,
                              ),
                            ),
                          ),
                          const SizedBox(height: Dimensions.paddingSizeLarge),
                          notHideCod &&
                                      (widget.isCashOnDeliveryActive &&
                                          notHideCod) ||
                                  (widget.isWalletActive &&
                                      notHideWallet &&
                                      isLoggedIn)
                              ? Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'choose_payment_method'.tr,
                                      style: robotoBold.copyWith(
                                        fontSize: Dimensions.fontSizeDefault,
                                      ),
                                    ),
                                    const SizedBox(
                                      height: Dimensions.paddingSizeExtraSmall,
                                    ),
                                    Text(
                                      'click_one_of_the_option_below'.tr,
                                      style: robotoRegular.copyWith(
                                        fontSize: Dimensions.fontSizeSmall,
                                        color: Theme.of(context).hintColor,
                                      ),
                                    ),
                                    const SizedBox(
                                      height: Dimensions.paddingSizeLarge,
                                    ),
                                  ],
                                )
                              : const SizedBox(),
                          Row(
                            children: [
                              widget.isCashOnDeliveryActive && notHideCod
                                  ? Expanded(
                                      child: Padding(
                                        padding: EdgeInsets.only(
                                          right:
                                              widget.isWalletActive &&
                                                  notHideWallet &&
                                                  isLoggedIn
                                              ? Dimensions.paddingSizeSmall
                                              : 0,
                                        ),
                                        child: PaymentButtonNew(
                                          icon: Images.codIcon,
                                          title: 'cash_on_delivery'.tr,
                                          isSelected:
                                              checkoutController
                                                  .paymentMethodIndex ==
                                              0,
                                          onTap: () {
                                            checkoutController.setPaymentMethod(
                                              0,
                                            );
                                          },
                                        ),
                                      ),
                                    )
                                  : const SizedBox(),

                              // SizedBox(width: widget.storeId == null && widget.isWalletActive && notHideWallet && isLoggedIn ? 0 : Dimensions.paddingSizeLarge),
                              widget.isWalletActive &&
                                      notHideWallet &&
                                      isLoggedIn
                                  ? Expanded(
                                      child: Padding(
                                        padding: EdgeInsets.only(
                                          left:
                                              widget.isCashOnDeliveryActive &&
                                                  notHideCod
                                              ? Dimensions.paddingSizeSmall
                                              : 0,
                                        ),
                                        child: PaymentButtonNew(
                                          icon: Images.partialWallet,
                                          title: 'pay_via_wallet'.tr,
                                          isSelected:
                                              checkoutController
                                                  .paymentMethodIndex ==
                                              1,
                                          onTap: () {
                                            if (canSelectWallet) {
                                              checkoutController
                                                  .setPaymentMethod(1);
                                            } else if (checkoutController
                                                .isPartialPay) {
                                              showCustomSnackBar(
                                                'you_can_not_user_wallet_in_partial_payment'
                                                    .tr,
                                              );
                                              Get.back();
                                            } else {
                                              showCustomSnackBar(
                                                'your_wallet_have_not_sufficient_balance'
                                                    .tr,
                                              );
                                              Get.back();
                                            }
                                          },
                                        ),
                                      ),
                                    )
                                  : const SizedBox(),
                            ],
                          ),
                          if (hasDigital) ...[
                            const SizedBox(height: Dimensions.paddingSizeLarge),
                            Row(
                              children: [
                                Text(
                                  'pay_via_online'.tr,
                                  style: robotoBold.copyWith(
                                    fontSize: Dimensions.fontSizeDefault,
                                  ),
                                ),
                                Text(
                                  'faster_and_secure_way_to_pay_bill'.tr,
                                  style: robotoRegular.copyWith(
                                    fontSize: Dimensions.fontSizeSmall,
                                    color: Theme.of(context).hintColor,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: Dimensions.paddingSizeLarge),
                            ListView.builder(
                              physics: const NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              padding: EdgeInsets.zero,
                              itemCount: (Get.find<SplashController>()
                                          .configModel
                                          ?.activePaymentMethodList ??
                                      [])
                                  .length,
                              itemBuilder: (context, index) {
                                final paymentMethod = Get.find<SplashController>()
                                    .configModel!
                                    .activePaymentMethodList![index];
                                bool isSelected =
                                    checkoutController.paymentMethodIndex == 2 &&
                                        paymentMethod.getWay ==
                                            checkoutController.digitalPaymentName;
                                return InkWell(
                                  onTap: () {
                                    checkoutController.setPaymentMethod(2);
                                    if (paymentMethod.getWay != null) {
                                      checkoutController.changeDigitalPaymentName(
                                        paymentMethod.getWay!,
                                      );
                                    }
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: isSelected
                                          ? Theme.of(context)
                                              .primaryColor
                                              .withValues(alpha: 0.1)
                                          : Colors.transparent,
                                      borderRadius: BorderRadius.circular(
                                        Dimensions.radiusDefault,
                                      ),
                                      border: Border.all(
                                        color: isSelected
                                            ? Theme.of(context).primaryColor
                                            : Theme.of(
                                                context,
                                              ).disabledColor,
                                        width: 0.5,
                                      ),
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: Dimensions.paddingSizeSmall,
                                      vertical: Dimensions.paddingSizeLarge,
                                    ),
                                    margin: const EdgeInsets.only(
                                      bottom: Dimensions.paddingSizeSmall,
                                    ),
                                    child: Row(
                                      children: [
                                        Container(
                                          height: 20,
                                          width: 20,
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: isSelected
                                                ? Theme.of(
                                                    context,
                                                  ).primaryColor
                                                : Theme.of(
                                                    context,
                                                  ).cardColor,
                                            border: Border.all(
                                              color: Theme.of(
                                                context,
                                              ).disabledColor,
                                            ),
                                          ),
                                          child: Icon(
                                            Icons.check,
                                            color: Theme.of(
                                              context,
                                            ).cardColor,
                                            size: 16,
                                          ),
                                        ),
                                        const SizedBox(
                                          width: Dimensions.paddingSizeDefault,
                                        ),
                                        Expanded(
                                          child: Text(
                                            (paymentMethod.getWayTitle != null && paymentMethod.getWayTitle!.trim().isNotEmpty)
                                                ? paymentMethod.getWayTitle!
                                                : (paymentMethod.getWay ?? '').toUpperCase(),
                                            style: robotoMedium.copyWith(
                                              fontSize:
                                                  Dimensions.fontSizeDefault,
                                            ),
                                            overflow: TextOverflow.ellipsis,
                                            maxLines: 1,
                                          ),
                                        ),
                                        const SizedBox(
                                          width: Dimensions.paddingSizeSmall,
                                        ),
                                        ConstrainedBox(
                                          constraints: const BoxConstraints(
                                            maxHeight: 24,
                                            maxWidth: 80,
                                          ),
                                          child: (paymentMethod.getWayImageFullUrl ?? '').startsWith('http')
                                              ? CachedNetworkImage(
                                                  imageUrl: paymentMethod.getWayImageFullUrl!,
                                                  height: 24,
                                                  fit: BoxFit.contain,
                                                  fadeInDuration: Duration.zero,
                                                  fadeOutDuration: Duration.zero,
                                                  useOldImageOnUrlChange: true,
                                                  memCacheHeight: 48,
                                                  placeholder: (context, url) => const SizedBox(height: 24, width: 40),
                                                  errorWidget: (context, url, error) => const SizedBox(height: 24, width: 40),
                                                )
                                              : const SizedBox(height: 24, width: 40),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ],
                          OfflinePaymentButton(
                            isSelected:
                                checkoutController.paymentMethodIndex == 3,
                            offlineMethodList:
                                checkoutController.offlineMethodList,
                            isOfflinePaymentActive:
                                widget.isOfflinePaymentActive,
                            onTap: () {
                              checkoutController.setPaymentMethod(3);
                            },
                            checkoutController: checkoutController,
                            tooltipController: tooltipController,
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ),
            SafeArea(
              child: GetBuilder<CheckoutController>(
                builder: (checkoutController) {
                  bool hasCod = widget.isCashOnDeliveryActive && notHideCod;
                  bool hasWallet = widget.isWalletActive && notHideWallet && isLoggedIn;
                  bool hasDigital = widget.isDigitalPaymentActive &&
                      notHideDigital &&
                      (Get.find<SplashController>().configModel?.activePaymentMethodList?.isNotEmpty ?? false);
                  bool hasOffline = widget.isOfflinePaymentActive &&
                      (checkoutController.offlineMethodList?.isNotEmpty ?? false);
                  bool hasAnyPaymentMethod = hasCod || hasWallet || hasDigital || hasOffline;

                  return CustomButton(
                    isLoading: checkoutController.isLoading,
                    buttonText: !hasAnyPaymentMethod
                        ? 'close'.tr
                        : (widget.buttonText ?? 'select'.tr),
                    onPressed: () {
                      if (_isSubmitting || checkoutController.isLoading) {
                        return;
                      }
                      if (!hasAnyPaymentMethod) {
                        Get.back();
                      } else if (checkoutController.paymentMethodIndex == -1) {
                        showCustomSnackBar(
                          'please_select_payment_method'.tr,
                          getXSnackBar: true,
                        );
                      } else {
                        bool isElm = checkoutController.paymentMethodIndex == 2 &&
                            (checkoutController.digitalPaymentName?.toLowerCase().contains('elm') == true ||
                                checkoutController.digitalPaymentName?.toLowerCase().contains('dhamen') == true ||
                                checkoutController.digitalPaymentName?.toLowerCase().contains('apple') == true);
                        num minSdkAmt = Get.find<SplashController>().configModel?.minimumSdkAmt ?? 5;
                        if (isElm && widget.totalPrice < minSdkAmt) {
                          Get.back();
                          showCustomSnackBar(
                            '${'minimum_elm_amount_msg'.tr} ${PriceConverter.convertPrice(minSdkAmt)}',
                          );
                          return;
                        }
                        _isSubmitting = true;
                        Get.back();
                        if (widget.onSelectPayment != null) {
                          widget.onSelectPayment!();
                        }
                      }
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

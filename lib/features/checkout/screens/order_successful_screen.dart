import 'dart:async';
import 'package:friday_sa/features/auth/widgets/auth_dialog_widget.dart';
import 'package:friday_sa/features/splash/controllers/splash_controller.dart';
import 'package:friday_sa/common/controllers/theme_controller.dart';
import 'package:friday_sa/features/location/domain/models/zone_response_model.dart';
import 'package:friday_sa/features/auth/controllers/auth_controller.dart';
import 'package:friday_sa/features/order/controllers/order_controller.dart';
import 'package:friday_sa/features/order/domain/models/order_model.dart';
import 'package:friday_sa/helper/address_helper.dart';
import 'package:friday_sa/helper/auth_helper.dart';
import 'package:friday_sa/helper/responsive_helper.dart';
import 'package:friday_sa/helper/route_helper.dart';
import 'package:friday_sa/util/dimensions.dart';
import 'package:friday_sa/util/images.dart';
import 'package:friday_sa/util/styles.dart';
import 'package:friday_sa/common/widgets/custom_button.dart';
import 'package:friday_sa/common/widgets/footer_view.dart';
import 'package:friday_sa/common/widgets/menu_drawer.dart';
import 'package:friday_sa/common/widgets/web_menu_bar.dart';
import 'package:friday_sa/features/checkout/widgets/payment_failed_dialog.dart';
import 'package:friday_sa/features/checkout/widgets/order_success_animation_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrderSuccessfulScreen extends StatefulWidget {
  const OrderSuccessfulScreen({
    super.key,
    required this.orderID,
    this.contactPersonNumber,
    this.createAccount = false,
    required this.guestId,
  });
  final String? orderID;
  final String? contactPersonNumber;
  final bool? createAccount;
  final String guestId;

  @override
  State<OrderSuccessfulScreen> createState() => _OrderSuccessfulScreenState();
}

class _OrderSuccessfulScreenState extends State<OrderSuccessfulScreen> {
  bool? _isCashOnDeliveryActive = false;
  String? orderId;

  @override
  void initState() {
    super.initState();

    orderId = widget.orderID;
    if (widget.orderID != null) {
      if (widget.orderID!.contains('?')) {
        var parts = widget.orderID!.split('?');
        String id = parts[0].trim();
        orderId = id;
      }
    }

    if (orderId == 'test_debug') {
      Get.find<OrderController>().trackOrder(
        null,
        OrderModel(
          id: 100240,
          orderAmount: 150,
          orderStatus: 'pending',
          paymentMethod: 'cash_on_delivery',
          orderType: 'delivery',
        ),
        false,
      );
    } else {
      Get.find<OrderController>().trackOrder(
        orderId.toString(),
        null,
        false,
        contactNumber: widget.contactPersonNumber,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        await Get.offAllNamed(RouteHelper.getInitialRoute());
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).cardColor,
        appBar: ResponsiveHelper.isDesktop(context) ? const WebMenuBar() : null,
        endDrawer: const MenuDrawer(),
        endDrawerEnableOpenDragGesture: false,
        body: GetBuilder<OrderController>(
          builder: (orderController) {
            num total = 0;
            bool success = true;
            bool parcel = false;
            num? maximumCodOrderAmount;
            if (orderController.trackModel != null) {
              total =
                  ((orderController.trackModel?.orderAmount ?? 0) / 100) *
                  (Get.find<SplashController>()
                          .configModel
                          ?.loyaltyPointItemPurchasePoint ??
                      0);
              success =
                  orderController.trackModel?.paymentStatus == 'paid' ||
                  orderController.trackModel?.paymentMethod ==
                      'cash_on_delivery' ||
                  orderController.trackModel?.paymentMethod ==
                      'partial_payment';
              parcel = orderController.trackModel?.paymentMethod == 'parcel';

              var userAddress = AddressHelper.getUserAddressFromSharedPref();
              if (userAddress?.zoneData != null) {
                int? currentModuleId = Get.find<SplashController>().module?.id;
                for (ZoneData zData in userAddress!.zoneData!) {
                  if (zData.modules != null && currentModuleId != null) {
                    for (Modules m in zData.modules!) {
                      if (m.id == currentModuleId) {
                        maximumCodOrderAmount = m.pivot?.maximumCodOrderAmount;
                        break;
                      }
                    }
                  }
                  if (zData.id == userAddress.zoneId) {
                    _isCashOnDeliveryActive = zData.cashOnDelivery;
                  }
                }
              }

              if (!success &&
                  !(Get.isDialogOpen ?? false) &&
                  orderController.trackModel?.orderStatus != 'canceled' &&
                  Get.currentRoute.startsWith(RouteHelper.orderSuccess)) {
                Future.delayed(const Duration(seconds: 1), () {
                  if (mounted && !(Get.isDialogOpen ?? false)) {
                    Get.dialog(
                      PaymentFailedDialog(
                        orderID: orderId,
                        isCashOnDelivery: _isCashOnDeliveryActive,
                        orderAmount: total,
                        maxCodOrderAmount: maximumCodOrderAmount,
                        orderType: parcel ? 'parcel' : 'delivery',
                        guestId: widget.guestId,
                      ),
                      barrierDismissible: false,
                    );
                  }
                });
              }
            }

            return (orderController.trackModel != null || !orderController.isLoading)
                ? Center(
                    child: SingleChildScrollView(
                      child: FooterView(
                        child: SizedBox(
                          width: Dimensions.webMaxWidth,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              success
                                  ? const OrderSuccessAnimationWidget(size: 105)
                                  : Image.asset(
                                      Images.warning,
                                      width: 100,
                                      height: 100,
                                    ),
                              const SizedBox(
                                height: Dimensions.paddingSizeLarge,
                              ),
                              Text(
                                success
                                    ? parcel
                                          ? 'you_placed_the_parcel_request_successfully'
                                                .tr
                                          : 'you_placed_the_order_successfully'
                                                .tr
                                    : 'your_order_is_failed_to_place'.tr,
                                style: robotoMedium.copyWith(
                                  fontSize: Dimensions.fontSizeLarge,
                                ),
                              ),
                              const SizedBox(
                                height: Dimensions.paddingSizeSmall,
                              ),
                              widget.createAccount!
                                  ? Padding(
                                      padding: const EdgeInsets.only(
                                        bottom: Dimensions.paddingSizeSmall,
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            'and_create_account_successfully'
                                                .tr,
                                            style: robotoMedium,
                                          ),
                                          InkWell(
                                            onTap: () {
                                              if (ResponsiveHelper.isDesktop(
                                                context,
                                              )) {
                                                Get.dialog(
                                                  const Center(
                                                    child: AuthDialogWidget(
                                                      exitFromApp: false,
                                                      backFromThis: false,
                                                    ),
                                                  ),
                                                );
                                              } else {
                                                Get.toNamed(
                                                  RouteHelper.getSignInRoute(
                                                    RouteHelper.splash,
                                                  ),
                                                );
                                              }
                                            },
                                            child: Padding(
                                              padding: const EdgeInsets.all(
                                                Dimensions
                                                    .paddingSizeExtraSmall,
                                              ),
                                              child: Text(
                                                'sign_in'.tr,
                                                style: robotoMedium.copyWith(
                                                  color: Theme.of(
                                                    context,
                                                  ).primaryColor,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    )
                                  : const SizedBox(),
                              AuthHelper.isGuestLoggedIn()
                                  ? SelectableText(
                                      '${'order_id'.tr}: $orderId',
                                      style: robotoMedium.copyWith(
                                        fontSize: Dimensions.fontSizeLarge,
                                        color: Theme.of(context).primaryColor,
                                      ),
                                    )
                                  : const SizedBox(),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: Dimensions.paddingSizeLarge,
                                  vertical: Dimensions.paddingSizeSmall,
                                ),
                                child: Text(
                                  success
                                      ? parcel
                                            ? 'your_parcel_request_is_placed_successfully'
                                                  .tr
                                            : 'your_order_is_placed_successfully'
                                                  .tr
                                      : 'your_order_is_failed_to_place_because'
                                            .tr,
                                  style: robotoMedium.copyWith(
                                    fontSize: Dimensions.fontSizeSmall,
                                    color: Theme.of(context).disabledColor,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              ResponsiveHelper.isDesktop(context) &&
                                      (success &&
                                          Get.find<SplashController>()
                                                  .configModel!
                                                  .loyaltyPointStatus ==
                                              1 &&
                                          total.floor() > 0) &&
                                      AuthHelper.isLoggedIn()
                                  ? Column(
                                      children: [
                                        Image.asset(
                                          Get.find<ThemeController>().darkTheme
                                              ? Images.congratulationDark
                                              : Images.congratulationLight,
                                          width: 150,
                                          height: 150,
                                        ),
                                        Text(
                                          'congratulations'.tr,
                                          style: robotoMedium.copyWith(
                                            fontSize: Dimensions.fontSizeLarge,
                                          ),
                                        ),
                                        const SizedBox(
                                          height: Dimensions.paddingSizeSmall,
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal:
                                                Dimensions.paddingSizeLarge,
                                          ),
                                          child: Text(
                                            '${'you_have_earned'.tr} ${total.floor().toString()} ${'points_it_will_add_to'.tr}',
                                            style: robotoRegular.copyWith(
                                              fontSize:
                                                  Dimensions.fontSizeLarge,
                                              color: Theme.of(
                                                context,
                                              ).disabledColor,
                                            ),
                                            textAlign: TextAlign.center,
                                          ),
                                        ),
                                      ],
                                    )
                                  : const SizedBox.shrink(),
                              const SizedBox(height: 30),
                              Padding(
                                padding: const EdgeInsets.all(
                                  Dimensions.paddingSizeSmall,
                                ),
                                child: CustomButton(
                                  width: ResponsiveHelper.isDesktop(context)
                                      ? 300
                                      : double.infinity,
                                  buttonText: 'back_to_home'.tr,
                                  onPressed: () {
                                    if (AuthHelper.isLoggedIn()) {
                                      Get.find<AuthController>()
                                          .saveEarningPoint(
                                            total.toStringAsFixed(0),
                                          );
                                    }
                                    Get.offAllNamed(
                                      RouteHelper.getInitialRoute(),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  )
                : const Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }
}

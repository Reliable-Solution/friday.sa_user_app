import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:friday_sa/features/splash/controllers/splash_controller.dart';
import 'package:friday_sa/features/location/domain/models/zone_response_model.dart';
import 'package:friday_sa/features/order/controllers/order_controller.dart';
import 'package:friday_sa/helper/address_helper.dart';
import 'package:friday_sa/helper/responsive_helper.dart';
import 'package:friday_sa/helper/route_helper.dart';
import 'package:friday_sa/util/dimensions.dart';
import 'package:friday_sa/util/images.dart';
import 'package:friday_sa/util/styles.dart';
import 'package:friday_sa/features/checkout/widgets/payment_failed_dialog.dart';
import 'package:friday_sa/features/checkout/widgets/order_success_animation_widget.dart';

class OrderSuccessfulDialog extends StatefulWidget {
  const OrderSuccessfulDialog({super.key, required this.orderID});
  final String? orderID;

  @override
  State<OrderSuccessfulDialog> createState() => _OrderSuccessfulDialogState();
}

class _OrderSuccessfulDialogState extends State<OrderSuccessfulDialog> {
  bool? _isCashOnDeliveryActive = false;

  @override
  void initState() {
    super.initState();
    Get.find<OrderController>().trackOrder(
      widget.orderID.toString(),
      null,
      false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        await Get.offAllNamed(RouteHelper.getInitialRoute());
      },
      child: GetBuilder<OrderController>(
        builder: (orderController) {
          num total = 0;
          bool success = true;
          bool parcel = false;
          num? maximumCodOrderAmount;
          if (orderController.trackModel != null) {
            total =
                (orderController.trackModel!.orderAmount! / 100) *
                Get.find<SplashController>()
                    .configModel!
                    .loyaltyPointItemPurchasePoint!;
            success =
                orderController.trackModel!.paymentStatus == 'paid' ||
                orderController.trackModel!.paymentMethod ==
                    'cash_on_delivery' ||
                orderController.trackModel!.paymentMethod == 'partial_payment';
            parcel = orderController.trackModel!.paymentMethod == 'parcel';
            for (ZoneData zData
                in AddressHelper.getUserAddressFromSharedPref()!.zoneData!) {
              for (Modules m in zData.modules!) {
                if (m.id == Get.find<SplashController>().module!.id) {
                  maximumCodOrderAmount = m.pivot!.maximumCodOrderAmount;
                  break;
                }
              }
              if (zData.id ==
                  AddressHelper.getUserAddressFromSharedPref()!.zoneId) {
                _isCashOnDeliveryActive = zData.cashOnDelivery;
              }
            }

            if (!success &&
                !Get.isDialogOpen! &&
                orderController.trackModel!.orderStatus != 'canceled') {
              Future.delayed(const Duration(seconds: 1), () {
                Get.dialog(
                  PaymentFailedDialog(
                    orderID: widget.orderID,
                    isCashOnDelivery: _isCashOnDeliveryActive,
                    orderAmount: total,
                    maxCodOrderAmount: maximumCodOrderAmount,
                    orderType: parcel ? 'parcel' : 'delivery',
                    guestId: '',
                  ),
                  barrierDismissible: false,
                );
              });
            }
          }

          return orderController.trackModel != null
              ? Center(
                  child: Container(
                    width: 500,
                    height: 390,
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                      borderRadius: BorderRadius.circular(
                        Dimensions.radiusDefault,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        ResponsiveHelper.isDesktop(context)
                            ? Align(
                                alignment: Alignment.topRight,
                                child: IconButton(
                                  onPressed: Get.back,
                                  icon: const Icon(Icons.clear),
                                ),
                              )
                            : const SizedBox(),

                        const SizedBox(
                          height: Dimensions.paddingSizeExtraLarge,
                        ),
                        success
                            ? const OrderSuccessAnimationWidget(isDialog: true)
                            : Image.asset(
                                Images.warning,
                                width: 55,
                                height: 55,
                              ),
                        const SizedBox(height: Dimensions.paddingSizeLarge),

                        Text(
                          success
                              ? parcel
                                    ? 'you_placed_the_parcel_request_successfully'
                                          .tr
                                    : 'you_placed_the_order_successfully'.tr
                              : 'your_order_is_failed_to_place'.tr,
                          style: robotoMedium.copyWith(
                            fontSize: Dimensions.fontSizeLarge,
                          ),
                        ),
                        const SizedBox(height: Dimensions.paddingSizeDefault),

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
                                      : 'your_order_is_placed_successfully'.tr
                                : 'your_order_is_failed_to_place_because'.tr,
                            style: robotoMedium.copyWith(
                              fontSize: Dimensions.fontSizeSmall,
                              color: Theme.of(context).disabledColor,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        // const SizedBox(height: Dimensions.paddingSizeExtraLarge),
                        //
                        // Padding(
                        //   padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                        //   child: CustomButton( width: 400, height: 55, buttonText: 'back_to_home'.tr, isBold: false, onPressed: () => Get.offAllNamed(RouteHelper.getInitialRoute())),
                        // ),
                      ],
                    ),
                  ),
                )
              : const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}

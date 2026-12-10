import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:friday_sa/features/splash/controllers/splash_controller.dart';
import 'package:friday_sa/features/order/controllers/order_controller.dart';
import 'package:friday_sa/features/order/domain/models/order_model.dart';
import 'package:friday_sa/features/order/widgets/custom_order_animation_widget.dart';
import 'package:friday_sa/helper/date_converter.dart';
import 'package:friday_sa/common/widgets/custom_image.dart';

class OrderBannerViewWidget extends StatelessWidget {
  const OrderBannerViewWidget({
    super.key,
    required this.order,
    required this.ongoing,
    required this.parcel,
    required this.prescriptionOrder,
    required this.orderController,
  });
  final OrderModel order;
  final bool ongoing;
  final bool parcel;
  final bool prescriptionOrder;
  final OrderController orderController;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // ── 1. Food Module (with newVariation & schedule check) ──────────
        DateConverter.isBeforeTime(order.scheduleAt) &&
                Get.find<SplashController>()
                    .getModuleConfig(order.moduleType)
                    .newVariation!
            ? ongoing
                  ? CustomOrderAnimationWidget(
                      orderStatus: order.orderStatus ?? '',
                      moduleType: 'food',
                    )
                  : CustomImage(
                      image: '${order.store?.coverPhotoFullUrl}',
                      height: 150,
                      width: double.infinity,
                    )
            : const SizedBox(),

        // ── 2. Parcel Order Flow ─────────────────────────────────────────
        parcel
            ? ongoing
                  ? CustomOrderAnimationWidget(
                      orderStatus: order.orderStatus ?? '',
                      moduleType: 'parcel',
                    )
                  : Center(
                      child: CustomImage(
                        image: '${order.parcelCategory?.imageFullUrl}',
                        height: 140,
                      ),
                    )
            : const SizedBox(),

        // ── 3. Prescription Order Flow ───────────────────────────────────
        prescriptionOrder
            ? ongoing
                  ? CustomOrderAnimationWidget(
                      orderStatus: order.orderStatus ?? '',
                      moduleType: 'prescription',
                    )
                  : CustomImage(
                      image: '${order.store?.coverPhotoFullUrl}',
                      height: 150,
                      width: double.infinity,
                    )
            : const SizedBox(),

        // ── 4. Grocery Module Flow ───────────────────────────────────────
        orderController.orderDetails!.isNotEmpty &&
                orderController.orderDetails![0].itemDetails!.moduleType ==
                    'grocery'
            ? ongoing
                  ? CustomOrderAnimationWidget(
                      orderStatus: order.orderStatus ?? '',
                      moduleType: 'grocery',
                    )
                  : CustomImage(
                      image: '${order.store?.coverPhotoFullUrl}',
                      height: 150,
                      width: double.infinity,
                    )
            : const SizedBox(),

        // ── 5. Pharmacy Module Flow ──────────────────────────────────────
        orderController.orderDetails!.isNotEmpty &&
                orderController.orderDetails![0].itemDetails!.moduleType ==
                    'pharmacy'
            ? ongoing
                  ? CustomOrderAnimationWidget(
                      orderStatus: order.orderStatus ?? '',
                      moduleType: 'pharmacy',
                    )
                  : CustomImage(
                      image: '${order.store?.coverPhotoFullUrl}',
                      height: 150,
                      width: double.infinity,
                    )
            : const SizedBox(),

        // ── 6. Ecommerce Module Flow ─────────────────────────────────────
        orderController.orderDetails!.isNotEmpty &&
                orderController.orderDetails![0].itemDetails!.moduleType ==
                    'ecommerce'
            ? ongoing
                  ? CustomOrderAnimationWidget(
                      orderStatus: order.orderStatus ?? '',
                      moduleType: 'ecommerce',
                    )
                  : CustomImage(
                      image: '${order.store?.coverPhotoFullUrl}',
                      height: 150,
                      width: double.infinity,
                    )
            : const SizedBox(),
      ],
    );
  }
}

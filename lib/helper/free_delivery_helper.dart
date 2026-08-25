import 'package:friday_sa/features/splash/controllers/splash_controller.dart';
import 'package:friday_sa/features/store/domain/models/store_model.dart';
import 'package:friday_sa/common/models/config_model.dart';
import 'package:friday_sa/helper/price_converter.dart';
import 'package:get/get.dart';

class FreeDeliveryInfo {
  final bool isEligible;
  final String text; // e.g. "Free Delivery", "Free Delivery (< 5 km)", "Free Delivery (> SAR 50)"
  final String? subtitle; // e.g. "All orders", "Within 5 km", "On orders over SAR 50"

  FreeDeliveryInfo({
    required this.isEligible,
    required this.text,
    this.subtitle,
  });
}

class FreeDeliveryHelper {
  static FreeDeliveryInfo getFreeDeliveryInfo(Store? store, {num? distance}) {
    if (store == null) {
      return FreeDeliveryInfo(isEligible: false, text: '');
    }

    // 1. Direct Store Free Delivery
    if (store.freeDelivery == true) {
      return FreeDeliveryInfo(
        isEligible: true,
        text: 'free_delivery'.tr,
        subtitle: 'free_delivery'.tr,
      );
    }

    ConfigModel? configModel = Get.find<SplashController>().configModel;
    final adminFd = configModel?.adminFreeDelivery;

    if (adminFd?.status == true) {
      // 2. All Stores
      if (adminFd?.type == 'free_delivery_to_all_store') {
        return FreeDeliveryInfo(
          isEligible: true,
          text: 'free_delivery'.tr,
          subtitle: 'free_delivery'.tr,
        );
      }

      // 3. Store Wise (by Store IDs)
      if (adminFd?.type == 'free_delivery_by_store' &&
          adminFd?.storeIds != null &&
          adminFd!.storeIds!.contains(store.id)) {
        return FreeDeliveryInfo(
          isEligible: true,
          text: 'free_delivery'.tr,
          subtitle: 'free_delivery'.tr,
        );
      }

      // 4. KM Wise (Clean Short Text: "Within 20 km")
      if (adminFd?.type == 'free_delivery_by_min_km' &&
          adminFd?.freeDeliveryKm != null) {
        num rawDist = distance ?? (store.distance != null ? (store.distance! > 100 ? store.distance! / 1000 : store.distance!) : 0);
        if (rawDist <= adminFd!.freeDeliveryKm!) {
          return FreeDeliveryInfo(
            isEligible: true,
            text: 'free_delivery'.tr,
            subtitle: '${'within'.tr == 'within' ? 'Within' : 'within'.tr} ${adminFd.freeDeliveryKm} ${'km'.tr}',
          );
        }
      }

      // 5. Price / Order Amount Wise
      if (adminFd?.type == 'free_delivery_by_order_amount' &&
          adminFd?.freeDeliveryOver != null) {
        String formattedPrice = PriceConverter.convertPrice(adminFd!.freeDeliveryOver);
        return FreeDeliveryInfo(
          isEligible: true,
          text: 'free_delivery'.tr,
          subtitle: '${'on_orders_over'.tr} $formattedPrice',
        );
      }
    }

    return FreeDeliveryInfo(isEligible: false, text: '');
  }

  static bool isFreeDelivery(Store? store, {num? distance}) {
    return getFreeDeliveryInfo(store, distance: distance).isEligible;
  }

  static String? getFreeDeliveryOverAmount() {
    ConfigModel? configModel = Get.find<SplashController>().configModel;
    if (configModel?.adminFreeDelivery?.status == true &&
        configModel?.adminFreeDelivery?.type ==
            'free_delivery_by_order_amount') {
      return configModel?.adminFreeDelivery?.freeDeliveryOver?.toString();
    }
    return null;
  }
}


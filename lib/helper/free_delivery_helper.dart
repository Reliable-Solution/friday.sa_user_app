import 'package:friday_sa/features/splash/controllers/splash_controller.dart';
import 'package:friday_sa/features/store/domain/models/store_model.dart';
import 'package:friday_sa/common/models/config_model.dart';
import 'package:friday_sa/helper/price_converter.dart';
import 'package:friday_sa/helper/address_helper.dart';
import 'package:get/get.dart';

class FreeDeliveryInfo {
  final bool isEligible;
  final String
  text; // e.g. "Free Delivery", "Free Delivery (< 5 km)", "Free Delivery (> SAR 50)"
  final String?
  subtitle; // e.g. "All orders", "Within 5 km", "On orders over SAR 50"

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
        num rawDist =
            distance ??
            (store.distance != null
                ? (store.distance! > 100
                      ? store.distance! / 1000
                      : store.distance!)
                : 0);
        if (rawDist <= adminFd!.freeDeliveryKm!) {
          String kmText =
              '${'within'.tr == 'within' ? 'Within' : 'within'.tr} ${adminFd.freeDeliveryKm} ${'km'.tr}';
          return FreeDeliveryInfo(
            isEligible: true,
            text: kmText,
            subtitle: kmText,
          );
        }
      }

      // 5. Price / Order Amount Wise
      if (adminFd?.type == 'free_delivery_by_order_amount' &&
          adminFd?.freeDeliveryOver != null) {
        String formattedPrice = PriceConverter.convertPrice(
          adminFd!.freeDeliveryOver,
        );
        String amountText = '${'on_orders_over'.tr} $formattedPrice';
        return FreeDeliveryInfo(
          isEligible: true,
          text: amountText,
          subtitle: amountText,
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

  static num calculateDeliveryCharge(Store? store, {num? distance}) {
    if (store == null) return 0;

    num distanceInKm =
        distance ??
        (store.distance != null
            ? (store.distance! > 100 ? store.distance! / 1000 : store.distance!)
            : 0);

    // 1. If eligible for Free Delivery -> 0
    if (isFreeDelivery(store, distance: distanceInKm)) {
      return 0;
    }

    num perKmCharge = 0;
    num minimumCharge = 0;
    num? maximumCharge;

    // 2. LEVEL 1: Self Delivery System & Delivery Charges
    if (store.selfDeliverySystem == 1 && store.deliveryCharges == true) {
      perKmCharge = store.perKmShippingCharge ?? 0;
      minimumCharge = store.minimumShippingCharge ?? 0;
      maximumCharge = store.maximumShippingCharge;
    }
    // 3. LEVEL 2: Fallback to Zone & Module Rates
    else {
      try {
        final userAddress = AddressHelper.getUserAddressFromSharedPref();
        final currentModule = Get.find<SplashController>().module;
        if (userAddress?.zoneData != null && currentModule != null) {
          for (var zData in userAddress!.zoneData!) {
            if (zData.id == store.zoneId || zData.modules != null) {
              for (var m in (zData.modules ?? [])) {
                if (m.id == (store.moduleId ?? currentModule.id)) {
                  perKmCharge = m.pivot?.perKmShippingCharge ?? 0;
                  minimumCharge = m.pivot?.minimumShippingCharge ?? 0;
                  maximumCharge = m.pivot?.maximumShippingCharge;
                  break;
                }
              }
            }
          }
        }
      } catch (_) {}

      // Priority 3: Fallback to Global Config
      if (perKmCharge == 0 && minimumCharge == 0) {
        final config = Get.find<SplashController>().configModel;
        perKmCharge = config?.perKmShippingCharge ?? 0;
        minimumCharge = config?.minimumShippingCharge ?? 0;
      }
    }

    num rawCalculated = distanceInKm * perKmCharge;
    num finalDeliveryCharge = rawCalculated;

    if (finalDeliveryCharge < minimumCharge) {
      finalDeliveryCharge = minimumCharge;
    } else if (maximumCharge != null &&
        maximumCharge > 0 &&
        finalDeliveryCharge > maximumCharge) {
      finalDeliveryCharge = maximumCharge;
    }

    num surgeAmount = 0;
    // 4. LEVEL 3: Add Zone Surge Fee for Platform Delivery
    if (store.selfDeliverySystem == 0) {
      try {
        final userAddress = AddressHelper.getUserAddressFromSharedPref();
        if (userAddress?.zoneData != null) {
          for (var zData in userAddress!.zoneData!) {
            if (zData.id == store.zoneId &&
                zData.increaseDeliveryFeeStatus == 1 &&
                zData.increaseDeliveryFee != null) {
              surgeAmount =
                  (finalDeliveryCharge * (zData.increaseDeliveryFee! / 100));
              finalDeliveryCharge += surgeAmount;
              break;
            }
          }
        }
      } catch (_) {}
    }

    return finalDeliveryCharge;
  }

  static String getDeliveryFeeDisplay(Store? store, {num? distance}) {
    if (store == null) return '';
    num dist =
        distance ??
        (store.distance != null
            ? (store.distance! > 100 ? store.distance! / 1000 : store.distance!)
            : 0);

    if (isFreeDelivery(store, distance: dist)) {
      return 'free'.tr;
    }

    num fee = calculateDeliveryCharge(store, distance: dist);
    if (fee == 0) {
      return 'free'.tr;
    }
    return PriceConverter.convertPrice(fee);
  }
}

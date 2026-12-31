import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:friday_sa/features/splash/controllers/splash_controller.dart';
import 'package:friday_sa/features/store/domain/models/store_model.dart';
import 'package:friday_sa/common/models/config_model.dart';
import 'package:friday_sa/helper/price_converter.dart';
import 'package:friday_sa/helper/address_helper.dart';
import 'package:friday_sa/features/checkout/controllers/checkout_controller.dart';
import 'package:friday_sa/features/checkout/domain/services/checkout_service_interface.dart';
import 'package:friday_sa/features/store/controllers/store_controller.dart';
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
  static final Map<String, num> _vehicleCharges = {};
  static final Map<String, int> _vehicleChargeTimes = {};
  static final Set<String> _pendingVehicleFetches = {};
  static Timer? _storeUpdateDebounce;
  static const int cacheDurationMs = 5000;

  static void clearExtraChargeCache() {
    _vehicleCharges.clear();
    _vehicleChargeTimes.clear();
    _pendingVehicleFetches.clear();
    _storeUpdateDebounce?.cancel();
  }

  static void setExtraVehicleCharge(num distance, num amount) {
    String key = distance.toStringAsFixed(1);
    _vehicleCharges[key] = amount;
    _vehicleChargeTimes[key] = DateTime.now().millisecondsSinceEpoch;
  }

  static num getExtraVehicleCharge(num distance) {
    String key = distance.toStringAsFixed(1);
    final num? cachedAmount = _vehicleCharges[key];
    final int? lastTime = _vehicleChargeTimes[key];
    final int now = DateTime.now().millisecondsSinceEpoch;

    if (cachedAmount != null &&
        lastTime != null &&
        (now - lastTime) < cacheDurationMs) {
      return cachedAmount;
    }

    if (!_pendingVehicleFetches.contains(key)) {
      _pendingVehicleFetches.add(key);
      try {
        if (Get.isRegistered<CheckoutServiceInterface>()) {
          Get.find<CheckoutServiceInterface>().getExtraCharge(distance).then((charge) {
            _vehicleCharges[key] = charge;
            _vehicleChargeTimes[key] = DateTime.now().millisecondsSinceEpoch;
            _pendingVehicleFetches.remove(key);
            _storeUpdateDebounce?.cancel();
            _storeUpdateDebounce = Timer(const Duration(milliseconds: 150), () {
              if (Get.isRegistered<StoreController>()) {
                Get.find<StoreController>().update();
              }
            });
          }).catchError((_) {
            _pendingVehicleFetches.remove(key);
          });
        }
      } catch (_) {
        _pendingVehicleFetches.remove(key);
      }
    }

    if (cachedAmount != null) {
      return cachedAmount;
    }

    if (Get.isRegistered<CheckoutController>() &&
        Get.find<CheckoutController>().extraCharge != null) {
      num ccCharge = Get.find<CheckoutController>().extraCharge!;
      _vehicleCharges[key] = ccCharge;
      _vehicleChargeTimes[key] = now;
      return ccCharge;
    }

    return 0;
  }

  static FreeDeliveryInfo getFreeDeliveryInfo(
    Store? store, {
    num? distance,
    num? orderAmount,
  }) {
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

    // 2. Store Self-Delivery with custom charges:
    // Store charges its own custom rates and does not use Admin Platform Free Delivery
    if (store.selfDeliverySystem == 1 && store.deliveryCharges == true) {
      return FreeDeliveryInfo(isEligible: false, text: '');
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
        bool isEligible = orderAmount != null
            ? (orderAmount >= adminFd.freeDeliveryOver!)
            : false;
        return FreeDeliveryInfo(
          isEligible: isEligible,
          text: amountText,
          subtitle: amountText,
        );
      }
    }

    return FreeDeliveryInfo(isEligible: false, text: '');
  }

  static bool isFreeDelivery(Store? store, {num? distance, num? orderAmount}) {
    return getFreeDeliveryInfo(
      store,
      distance: distance,
      orderAmount: orderAmount,
    ).isEligible;
  }

  static bool isPriceWiseFreeDelivery(Store? store) {
    if (store == null) return false;
    if (store.selfDeliverySystem == 1 && store.deliveryCharges == true)
      return false;
    ConfigModel? configModel = Get.find<SplashController>().configModel;
    final adminFd = configModel?.adminFreeDelivery;
    return adminFd?.status == true &&
        adminFd?.type == 'free_delivery_by_order_amount' &&
        adminFd?.freeDeliveryOver != null;
  }

  static bool isKmWiseFreeDelivery(Store? store, {num? distance}) {
    if (store == null) return false;
    if (store.selfDeliverySystem == 1 && store.deliveryCharges == true)
      return false;
    ConfigModel? configModel = Get.find<SplashController>().configModel;
    final adminFd = configModel?.adminFreeDelivery;
    final num? fdKm = adminFd?.freeDeliveryKm;
    if (adminFd?.status == true &&
        adminFd?.type == 'free_delivery_by_min_km' &&
        fdKm != null) {
      num rawDist =
          distance ??
          (store.distance != null
              ? (store.distance! > 100
                    ? store.distance! / 1000
                    : store.distance!)
              : 0);
      return rawDist <= fdKm;
    }
    return false;
  }

  static bool isFreeDeliveryOffer(Store? store, {num? distance}) {
    return isPriceWiseFreeDelivery(store) ||
        isKmWiseFreeDelivery(store, distance: distance);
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

    num rawDistance =
        distance ??
        (store.distance != null
            ? (store.distance! > 100 ? store.distance! / 1000 : store.distance!)
            : 0);
    num distanceInKm = rawDistance;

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
    // 3. LEVEL 2: Config Distance-Wise Delivery Charge
    else if (Get.find<SplashController>().configModel?.deliveryChargeDistance != null &&
        Get.find<SplashController>().configModel?.deliveryChargeAmount != null &&
        distanceInKm <= Get.find<SplashController>().configModel!.deliveryChargeDistance!) {

      num baseAmount = Get.find<SplashController>().configModel!.deliveryChargeAmount!;
      if (store.selfDeliverySystem == 0) {
        num extra = getExtraVehicleCharge(distanceInKm);
        return baseAmount + extra;
      }
      return baseAmount;
    }

    // 4. LEVEL 3: Fallback to Zone & Module Rates
    else {
      try {
        final userAddress = AddressHelper.getUserAddressFromSharedPref();
        final currentModule = Get.find<SplashController>().module;
        if (userAddress?.zoneData != null) {
          // Priority 1: Match by store.zoneId & store.moduleId / currentModule
          for (var zData in userAddress!.zoneData!) {
            if (zData.id == store.zoneId || store.zoneId == null) {
              for (var m in (zData.modules ?? [])) {
                if (m.id == store.moduleId ||
                    (store.moduleId == null && m.id == currentModule?.id)) {
                  perKmCharge = m.pivot?.perKmShippingCharge ?? 0;
                  minimumCharge = m.pivot?.minimumShippingCharge ?? 0;
                  maximumCharge = m.pivot?.maximumShippingCharge;
                  break;
                }
              }
            }
            if (perKmCharge != 0 ||
                minimumCharge != 0 ||
                (maximumCharge != null && maximumCharge > 0)) {
              break;
            }
          }

          // Priority 2: Match by store.zoneId with first module in that zone
          if (perKmCharge == 0 &&
              minimumCharge == 0 &&
              (maximumCharge == null || maximumCharge == 0)) {
            for (var zData in userAddress.zoneData!) {
              if (zData.id == store.zoneId) {
                for (var m in (zData.modules ?? [])) {
                  if (m.pivot?.maximumShippingCharge != null &&
                      m.pivot!.maximumShippingCharge! > 0) {
                    perKmCharge = m.pivot?.perKmShippingCharge ?? perKmCharge;
                    minimumCharge =
                        m.pivot?.minimumShippingCharge ?? minimumCharge;
                    maximumCharge = m.pivot?.maximumShippingCharge;
                    break;
                  }
                }
              }
            }
          }

          // Priority 3: Match by moduleId or currentModule in any zone
          if (perKmCharge == 0 &&
              minimumCharge == 0 &&
              (maximumCharge == null || maximumCharge == 0)) {
            for (var zData in userAddress.zoneData!) {
              for (var m in (zData.modules ?? [])) {
                if (m.id == (store.moduleId ?? currentModule?.id)) {
                  perKmCharge = m.pivot?.perKmShippingCharge ?? 0;
                  minimumCharge = m.pivot?.minimumShippingCharge ?? 0;
                  maximumCharge = m.pivot?.maximumShippingCharge;
                  break;
                }
              }
              if (perKmCharge != 0 ||
                  minimumCharge != 0 ||
                  (maximumCharge != null && maximumCharge > 0)) {
                break;
              }
            }
          }
        }
      } catch (_) {}

      // Check if store directly defined maximum shipping charge
      if (maximumCharge == null || maximumCharge == 0) {
        if (store.maximumShippingCharge != null &&
            store.maximumShippingCharge! > 0) {
          maximumCharge = store.maximumShippingCharge;
        }
      }

      // Priority 4: Fallback to Global Config
      if (perKmCharge == 0 && minimumCharge == 0) {
        final config = Get.find<SplashController>().configModel;
        perKmCharge = config?.perKmShippingCharge ?? 0;
        minimumCharge = config?.minimumShippingCharge ?? 0;
      }
    }

    final configModel = Get.find<SplashController>().configModel;
    final bool hasSplitConfig =
        !(store.selfDeliverySystem == 1 && store.deliveryCharges == true) &&
        configModel?.deliveryChargeDistance != null &&
        configModel?.deliveryChargeAmount != null &&
        distanceInKm > configModel!.deliveryChargeDistance!;

    num rawCalculated = hasSplitConfig
        ? configModel.deliveryChargeAmount! +
            ((distanceInKm - configModel.deliveryChargeDistance!) *
                perKmCharge)
        : distanceInKm * perKmCharge;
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
      finalDeliveryCharge += getExtraVehicleCharge(distanceInKm);
    }

    return finalDeliveryCharge;
  }

  static String getDeliveryFeeDisplay(Store? store, {num? distance}) {
    if (store == null) return '';
    num rawDist =
        distance ??
        (store.distance != null
            ? (store.distance! > 100 ? store.distance! / 1000 : store.distance!)
            : 0);
    num dist = double.tryParse(rawDist.toStringAsFixed(1)) ?? rawDist;

    FreeDeliveryInfo info = getFreeDeliveryInfo(store, distance: dist);
    String conditionMatched = '';
    String displayFee = '';

    if (info.isEligible || info.text.isNotEmpty) {
      conditionMatched =
          'Free Delivery (${info.text.isNotEmpty ? info.text : 'free_delivery'})';
      displayFee =
          (info.text.isNotEmpty && info.text != 'free_delivery'.tr)
              ? info.text
              : 'free'.tr;
    } else {
      ConfigModel? configModel = Get.find<SplashController>().configModel;
      if (store.selfDeliverySystem == 1 && store.deliveryCharges == true) {
        conditionMatched =
            'Store Self-Delivery Custom Rates (Per KM: ${store.perKmShippingCharge}, Min: ${store.minimumShippingCharge}, Max: ${store.maximumShippingCharge})';
      } else if (configModel?.deliveryChargeDistance != null &&
          configModel?.deliveryChargeAmount != null &&
          dist <= configModel!.deliveryChargeDistance!) {
        conditionMatched =
            'Config Fixed Delivery Charge (distance $dist km <= ${configModel.deliveryChargeDistance} km -> Flat ${configModel.deliveryChargeAmount})';
      } else {
        conditionMatched =
            'Zone & Module Rates Fallback (distance > ${configModel?.deliveryChargeDistance ?? 'N/A'} km)';
      }

      num fee = calculateDeliveryCharge(store, distance: dist);
      if (fee == 0) {
        displayFee = 'free'.tr;
      } else {
        displayFee = PriceConverter.convertPrice(fee);
      }
    }

    final userAddress = AddressHelper.getUserAddressFromSharedPref();
    debugPrint(
      '--------------------------------------------------\n'
      '🏬 [HOME SCREEN STORE DELIVERY INFO]\n'
      '• Store Name       : ${store.name} (ID: ${store.id})\n'
      '• Store Lat/Lng    : ${store.latitude}, ${store.longitude}\n'
      '• User Lat/Lng     : ${userAddress?.latitude}, ${userAddress?.longitude}\n'
      '• Distance         : $dist km (From API: ${store.distance} km)\n'
      '• Matched Condition: $conditionMatched\n'
      '• Delivery Charge  : $displayFee\n'
      '--------------------------------------------------',
    );

    return displayFee;
  }
}

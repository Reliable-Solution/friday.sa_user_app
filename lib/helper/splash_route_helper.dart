import 'package:get/get.dart';
import 'package:flutter/foundation.dart';
import 'package:friday_sa/features/auth/controllers/auth_controller.dart';
import 'package:friday_sa/features/cart/controllers/cart_controller.dart';
import 'package:friday_sa/features/favourite/controllers/favourite_controller.dart';
import 'package:friday_sa/features/location/controllers/location_controller.dart';
import 'package:friday_sa/features/notification/domain/models/notification_body_model.dart';
import 'package:friday_sa/features/splash/controllers/splash_controller.dart';
import 'package:friday_sa/helper/address_helper.dart';
import 'package:friday_sa/helper/auth_helper.dart';
import 'package:friday_sa/helper/route_helper.dart';
import 'package:friday_sa/helper/string_extension.dart';
import 'package:friday_sa/util/app_constants.dart';

// class SplashRouteHelper{


Future<void> route({NotificationBodyModel? body}) async {
  try {
    String minimumVersion = _getMinimumVersion() ?? "0";
    bool isMaintenanceMode =
        Get.find<SplashController>().configModel?.maintenanceMode ?? false;
    bool needsUpdate = isHigherVersion(minimumVersion);

    debugPrint(
      "=====> Splash Screen: Version $minimumVersion, needsUpdate: $needsUpdate, maintenanceMode: $isMaintenanceMode",
    );

    if (needsUpdate || isMaintenanceMode) {
      debugPrint(
        "========> Navigating to Update/Maintenance Screen (isUpdate: $needsUpdate)",
      );
      Get.offNamed(RouteHelper.getUpdateRoute(needsUpdate));
      return; // Explicit return to prevent further navigation
    }

    if (!GetPlatform.isWeb) {
      if (body != null) {
        _forNotificationRouteProcess(body);
      } else {
        await _handleUserRouting().timeout(
          const Duration(seconds: 4),
          onTimeout: () {
            debugPrint(
              '⏱️ [SPLASH] _handleUserRouting timed out -> navigating to fallback',
            );
            if (AddressHelper.getUserAddressFromSharedPref() != null) {
              Get.offNamed(RouteHelper.getInitialRoute(fromSplash: true));
            } else {
              Get.find<LocationController>().navigateToLocationScreen(
                'splash',
                offNamed: true,
              );
            }
          },
        );
      }
    }
  } catch (e) {
    debugPrint('Route error: $e');
    // On error, still check for update requirement or maintenance as fallback
    try {
      String minimumVersion = _getMinimumVersion() ?? "0";
      bool isMaintenanceMode =
          Get.find<SplashController>().configModel?.maintenanceMode ?? false;
      bool needsUpdate = isHigherVersion(minimumVersion);
      if (needsUpdate || isMaintenanceMode) {
        Get.offNamed(RouteHelper.getUpdateRoute(needsUpdate));
        return;
      }
    } catch (_) {}
    // Final fallback - go to main screen
    Get.offNamed(RouteHelper.getInitialRoute(fromSplash: true));
  }
}

String? _getMinimumVersion() {
  if (GetPlatform.isAndroid) {
    return Get.find<SplashController>().configModel?.appMinimumVersionAndroid;
  } else if (GetPlatform.isIOS) {
    return Get.find<SplashController>().configModel?.appMinimumVersionIos;
  }
  return '0';
}

void _forNotificationRouteProcess(NotificationBodyModel? notificationBody) {
  final notificationType = notificationBody?.notificationType;

  final Map<NotificationType, Function> notificationActions = {
    NotificationType.order: () => Get.toNamed(
      RouteHelper.getOrderDetailsRoute(
        notificationBody!.orderId,
        fromNotification: true,
      ),
    ),
    NotificationType.block: () =>
        Get.offNamed(RouteHelper.getSignInRoute(RouteHelper.notification)),
    NotificationType.unblock: () =>
        Get.offNamed(RouteHelper.getSignInRoute(RouteHelper.notification)),
    NotificationType.message: () => Get.toNamed(
      RouteHelper.getChatRoute(
        notificationBody: notificationBody,
        conversationID: notificationBody!.conversationId,
        fromNotification: true,
      ),
    ),
    NotificationType.otp: () => null,
    NotificationType.add_fund: () =>
        Get.toNamed(RouteHelper.getWalletRoute(fromNotification: true)),
    NotificationType.referral_earn: () =>
        Get.toNamed(RouteHelper.getWalletRoute(fromNotification: true)),
    NotificationType.cashback: () =>
        Get.toNamed(RouteHelper.getWalletRoute(fromNotification: true)),
    NotificationType.loyalty_point: () =>
        Get.toNamed(RouteHelper.getLoyaltyRoute(fromNotification: true)),
    NotificationType.general: () =>
        Get.toNamed(RouteHelper.getNotificationRoute(fromNotification: true)),
    NotificationType.trip: () => Get.toNamed(
      RouteHelper.getOrderDetailsRoute(
        notificationBody!.orderId,
        fromNotification: true,
      ),
    ),
  };

  notificationActions[notificationType]?.call();
}

Future<void> _forLoggedInUserRouteProcess() async {
  Get.find<AuthController>().updateToken();
  if (AddressHelper.getUserAddressFromSharedPref() != null) {
    Get.find<CartController>().getCartDataOnline();
    if (Get.find<SplashController>().module != null) {
      await Get.find<FavouriteController>().getFavouriteList();
    }
    Get.offNamed(RouteHelper.getInitialRoute(fromSplash: true));
  } else {
    Get.find<LocationController>().navigateToLocationScreen(
      'splash',
      offNamed: true,
    );
  }
}

void _newlyRegisteredRouteProcess() {
  if (AppConstants.languages.length > 1) {
    Get.offNamed(RouteHelper.getLanguageRoute('splash'));
  } else {
    Get.offNamed(RouteHelper.getOnBoardingRoute());
  }
}

void _forGuestUserRouteProcess() {
  if (AddressHelper.getUserAddressFromSharedPref() != null) {
    Get.find<CartController>().getCartDataOnline();
    Get.offNamed(RouteHelper.getInitialRoute(fromSplash: true));
  } else {
    Get.find<LocationController>().navigateToLocationScreen(
      'splash',
      offNamed: true,
    );
  }
}

Future<void> _handleUserRouting() async {
  if (AuthHelper.isLoggedIn()) {
    _forLoggedInUserRouteProcess();
  } else if (Get.find<SplashController>().showIntro() == true) {
    _newlyRegisteredRouteProcess();
  } else if (AuthHelper.isGuestLoggedIn()) {
    _forGuestUserRouteProcess();
  } else {
    await Get.find<AuthController>().guestLogin();
    _forGuestUserRouteProcess();
  }
}

// }

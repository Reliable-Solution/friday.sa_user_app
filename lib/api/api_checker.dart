import 'dart:io';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:friday_sa/common/widgets/network_error_dialog.dart';
import 'package:friday_sa/common/widgets/session_expired_dialog.dart';
import 'package:friday_sa/features/favourite/controllers/favourite_controller.dart';
import 'package:friday_sa/features/auth/controllers/auth_controller.dart';
import 'package:friday_sa/helper/route_helper.dart';
import 'package:friday_sa/common/widgets/custom_snackbar.dart';
import 'package:get/get.dart';

class ApiChecker {
  static bool isNetworkDialogOpen = false;
  static bool _isSessionExpiredHandling = false;
  static DateTime? _lastNetworkToastTime;
  static DateTime? _lastDialogClosedTime;

  static Future<bool> isReallyConnected() async {
    try {
      List<ConnectivityResult> results = await Connectivity().checkConnectivity();
      if (results.isEmpty || (results.length == 1 && results.contains(ConnectivityResult.none))) {
        return false;
      }
      if (kIsWeb) return true;

      // Primary check with generous timeout for mobile data / KSA
      try {
        final lookup = await InternetAddress.lookup('google.com')
            .timeout(const Duration(milliseconds: 3500));
        if (lookup.isNotEmpty && lookup[0].rawAddress.isNotEmpty) {
          return true;
        }
      } catch (_) {
        // Fallback check on Cloudflare DNS in case google.com resolution is delayed or restricted
        try {
          final fallback = await InternetAddress.lookup('cloudflare.com')
              .timeout(const Duration(milliseconds: 2500));
          return fallback.isNotEmpty && fallback[0].rawAddress.isNotEmpty;
        } catch (_) {
          return false;
        }
      }
      return false;
    } catch (_) {
      return false;
    }
  }

  static void checkApi(
    Response response, {
    bool getXSnackBar = false,
    int? duration,
  }) {
    debugPrint('🔍 [ApiChecker Triggered] StatusCode: ${response.statusCode} | StatusText: ${response.statusText} | Body: ${response.body}');
    if (response.statusCode == 401) {
      if (_isSessionExpiredHandling) {
        debugPrint('⚠️ [ApiChecker] 401 Session Expired already being handled, ignoring duplicate trigger.');
        return;
      }
      _isSessionExpiredHandling = true;

      Get.find<AuthController>().clearSharedData(removeToken: false).then((
        value,
      ) {
        Get.find<FavouriteController>().removeFavourite();

        // Check if user is ALREADY on HomeScreen / Dashboard
        final String currentRoute = Get.currentRoute;
        final bool isAlreadyOnDashboard = currentRoute.isEmpty ||
            currentRoute == '/' ||
            currentRoute.startsWith('/?') ||
            currentRoute.contains('DashboardScreen') ||
            currentRoute.startsWith(RouteHelper.initial);

        debugPrint('🔍 [ApiChecker] 401 Handling: currentRoute=$currentRoute | isAlreadyOnDashboard=$isAlreadyOnDashboard');

        // Only do a full route reset if the user is on a protected inner screen (like checkout, profile, etc.)
        // If already on Dashboard, do NOT re-push the route to prevent screen flicker!
        if (!isAlreadyOnDashboard) {
          Get.offAllNamed(RouteHelper.getInitialRoute());
        }

        // Show Session Expired Dialog directly
        Future.delayed(const Duration(milliseconds: 300), () {
          if (!(Get.isDialogOpen ?? false)) {
            Get.dialog(
              const SessionExpiredDialog(),
              barrierDismissible: true,
            );
          }
        });

        // Reset flag after handling
        Future.delayed(const Duration(seconds: 3), () {
          _isSessionExpiredHandling = false;
        });
      });
    } else if (response.statusCode == 1 || response.statusCode == 0) {
      // Check if internet is REALLY disconnected before popping up the dialog
      isReallyConnected().then((connected) {
        if (!connected) {
          showNetworkDialog(isSlowInternet: false);
        } else {
          // Internet is actually working; do not block user with false dialog or false connection toast
          final text = response.statusText?.toLowerCase().trim() ?? '';
          final bool isConnectionErrorMsg = text == 'connection_to_api_server_failed'.tr.toLowerCase() ||
              text.contains('check internet connection') ||
              text.contains('التحقق من الاتصال') ||
              text.contains('socketexception') ||
              text.contains('failed host lookup') ||
              text.contains('network is unreachable') ||
              text.contains('no_internet_connection');

          // Prevent spamming snackbars if multiple APIs fail simultaneously
          final now = DateTime.now();
          if (_lastNetworkToastTime != null &&
              now.difference(_lastNetworkToastTime!) < const Duration(seconds: 4)) {
            return;
          }

          if (!isConnectionErrorMsg &&
              response.statusText != null &&
              response.statusText!.isNotEmpty) {
            _lastNetworkToastTime = now;
            showCustomSnackBar(response.statusText, getXSnackBar: getXSnackBar);
          }
        }
      });
    } else if (response.statusCode == 2) {
      // Slow Internet / Timeout
      isReallyConnected().then((connected) {
        if (!connected) {
          showNetworkDialog(isSlowInternet: false);
        } else {
          // If internet is connected, debounce "slow internet" message so user isn't spammed
          final now = DateTime.now();
          if (_lastNetworkToastTime != null &&
              now.difference(_lastNetworkToastTime!) < const Duration(seconds: 6)) {
            return;
          }
          _lastNetworkToastTime = now;
          showCustomSnackBar('it_seems_your_internet_is_slow'.tr, getXSnackBar: getXSnackBar);
        }
      });
    } else {
      if (response.statusText != 'The guest id field is required.') {
        String? message = response.statusText;
        final rawBody = response.body?.toString().trim().toLowerCase() ?? '';
        final rawMessage = message?.trim().toLowerCase() ?? '';

        if (response.statusCode == 500 ||
            message == 'Internal Server Error' ||
            message == 'Bad Request' ||
            rawMessage == 'none' ||
            rawMessage == '<none>' ||
            rawMessage.contains('<none>') ||
            RegExp(r'\bnone\b', caseSensitive: false).hasMatch(rawMessage) ||
            rawBody == 'none' ||
            rawBody == '<none>' ||
            rawBody.startsWith('<!doctype html') ||
            rawBody.startsWith('<html') ||
            rawBody.contains('error 400 (bad request)')) {
          message = '${'something_went_wrong'.tr.replaceAll('!', '')}!';
        }
        showCustomSnackBar(message, getXSnackBar: getXSnackBar);
      }
    }
  }

  static void showNetworkDialog({
    required bool isSlowInternet,
    Function? onRetry,
  }) {
    // Dismiss and clear any visible toasts or snackbars immediately
    try {
      Get.closeAllSnackbars();
      if (Get.context != null) {
        ScaffoldMessenger.maybeOf(Get.context!)?.clearSnackBars();
      }
    } catch (_) {}

    final now = DateTime.now();
    // Do not reopen dialog if closed recently within 5 seconds
    if (_lastDialogClosedTime != null &&
        now.difference(_lastDialogClosedTime!) < const Duration(seconds: 5)) {
      return;
    }

    if (!isNetworkDialogOpen && !(Get.isDialogOpen ?? false)) {
      isNetworkDialogOpen = true;
      Get.dialog(
        NetworkErrorDialog(
          isSlowInternet: isSlowInternet,
          onRetry: () {
            isNetworkDialogOpen = false;
            _lastDialogClosedTime = DateTime.now();
            if (onRetry != null) {
              onRetry();
            }
          },
        ),
        barrierDismissible: true,
      ).then((_) {
        isNetworkDialogOpen = false;
        _lastDialogClosedTime = DateTime.now();
      });
    }
  }

  static void closeNetworkDialog() {
    if (isNetworkDialogOpen) {
      isNetworkDialogOpen = false;
      _lastDialogClosedTime = DateTime.now();
      if (Get.isDialogOpen ?? false) {
        Get.back();
      }
    }
  }
}

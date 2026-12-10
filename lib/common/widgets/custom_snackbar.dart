import 'package:friday_sa/api/api_checker.dart';
import 'package:friday_sa/util/dimensions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'coustom_toast.dart';

String _sanitizeMessage(String? msg) {
  if (msg == null || msg.trim().isEmpty) return '';
  final lower = msg.toLowerCase();
  if (lower.contains('socketexception') ||
      lower.contains('failed host lookup') ||
      lower.contains('network is unreachable') ||
      lower.contains('connection refused') ||
      lower.contains('connection timed out')) {
    return '${'something_went_wrong'.tr.replaceAll('!', '')}!';
  }
  if (lower.contains('supplier') ||
      lower.contains('id not returned') ||
      lower.contains('failed to create') ||
      lower.contains('database') ||
      lower.contains('sql') ||
      lower.contains('exception') ||
      lower.contains('internal server error')) {
    return 'something_went_wrong_while_processing_payment'.tr;
  }
  return msg;
}

void showCustomSnackBar(
  String? message, {
  bool isError = true,
  bool getXSnackBar = false,
  int? showDuration,
}) {
  message = _sanitizeMessage(message);
  if (message.isEmpty) return;

  // Never show background toast if Network Dialog or any Dialog is currently open
  if (ApiChecker.isNetworkDialogOpen || (Get.isDialogOpen ?? false)) {
    return;
  }

  // If message is a connection/internet error, suppress toast if network dialog is handling it
  final lower = message.toLowerCase();
  final bool isConnectionMsg = lower.contains('internet') ||
      lower.contains('التحقق من الاتصال') ||
      lower.contains('connection_to_api_server_failed'.tr.toLowerCase()) ||
      lower.contains('no_internet_connection_description'.tr.toLowerCase());
  if (isConnectionMsg && ApiChecker.isNetworkDialogOpen) {
    return;
  }

  if (getXSnackBar) {
    try {
      Get.closeAllSnackbars();
    } catch (_) {}
    if (Get.context != null && Overlay.maybeOf(Get.context!) != null) {
      try {
        Get.showSnackbar(
          GetSnackBar(
            backgroundColor: Colors.transparent,
            messageText: CustomToast(text: message, isError: isError),
            maxWidth: 500,
            duration: Duration(seconds: showDuration ?? 3),
            snackStyle: SnackStyle.FLOATING,
            margin: const EdgeInsets.only(
              left: Dimensions.paddingSizeSmall,
              right: Dimensions.paddingSizeSmall,
              bottom: 100,
            ),
            borderRadius: 50,
            isDismissible: true,
            dismissDirection: DismissDirection.horizontal,
          ),
        );
        return;
      } catch (_) {}
    }
  }

  // Fallback to standard ScaffoldMessenger
  if (Get.context != null && ScaffoldMessenger.maybeOf(Get.context!) != null) {
    try {
      ScaffoldMessenger.of(Get.context!).clearSnackBars();
      ScaffoldMessenger.of(Get.context!).showSnackBar(
        SnackBar(
          dismissDirection: DismissDirection.endToStart,
          elevation: 0.0,
          backgroundColor: Colors.transparent,
          padding: EdgeInsets.zero,
          content: CustomToast(text: message, isError: isError),
          duration: Duration(seconds: showDuration ?? 2),
          behavior: SnackBarBehavior.floating,
        ),
      );
    } catch (_) {}
  }
}

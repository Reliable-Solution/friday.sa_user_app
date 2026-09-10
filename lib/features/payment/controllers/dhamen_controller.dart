import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:friday_sa/api/api_client.dart';

class DhamenController extends GetxController implements GetxService {
  final ApiClient apiClient;
  DhamenController({required this.apiClient});
  static const platform = MethodChannel('com.scan.sa/dhamen');

  @override
  void onInit() {
    super.onInit();
    platform.setMethodCallHandler((call) async {
      if (call.method == 'onNativeLog') {
        final log = call.arguments?['log'];
        debugPrint('$log');
      }
    });
  }

  static const String elmInitiatePaymentUri = '/api/v1/elm/initiate-payment';
  static const String elmVerifyPaymentUri = '/api/v1/elm/verify-payment';

  String _generateCurl({
    required String method,
    required String url,
    required Map<String, String> headers,
    required dynamic body,
  }) {
    final buffer = StringBuffer();
    buffer.writeln("curl --location --request $method '$url' \\");
    headers.forEach((key, value) {
      buffer.writeln("  --header '$key: $value' \\");
    });
    if (body != null) {
      final jsonBody = jsonEncode(body);
      buffer.writeln("  --data '$jsonBody'");
    }
    return buffer.toString().trimRight();
  }

  /// Step 2: Initiate Payment
  Future<Response> initiateElmPayment({
    int? orderId,
    int? customerId,
    String? guestId,
  }) async {
    final Map<String, dynamic> body = {
      'order_id': orderId,
    };

    if (customerId != null && customerId > 0) {
      body['customer_id'] = customerId;
    }
    if (guestId != null && guestId.isNotEmpty) {
      body['guest_id'] = guestId;
    }

    final headers = apiClient.getHeader();
    final fullUrl = apiClient.appBaseUrl + elmInitiatePaymentUri;
    final curl = _generateCurl(
      method: 'POST',
      url: fullUrl,
      headers: headers,
      body: body,
    );

    Response response = await apiClient.postData(
      elmInitiatePaymentUri,
      body,
      handleError: false,
    );

    debugPrint('\n============================================================');
    debugPrint('🚀 [ELM INITIATE PAYMENT] cURL COMMAND:');
    debugPrint('============================================================');
    debugPrint(curl);
    debugPrint('\n------------------------------------------------------------');
    debugPrint('📥 [ELM INITIATE PAYMENT] API RESPONSE:');
    debugPrint('------------------------------------------------------------');
    debugPrint('Status Code: ${response.statusCode}');
    debugPrint('Response Body: ${response.body is String ? response.body : jsonEncode(response.body)}');
    debugPrint('Status Text: ${response.statusText}');
    debugPrint('============================================================\n');

    return response;
  }

  /// Step 3: Launch Native SDK with checkoutId
  Future<Map<String, dynamic>> launchDhamen({
    required String checkoutId,
    String? paymentMethod,
  }) async {
    final completer = Completer<Map<String, dynamic>>();
    bool isDone = false;
    bool wasInBackground = false;

    void safeComplete(Map<String, dynamic> result) {
      if (!isDone) {
        isDone = true;
        completer.complete(result);
      }
    }

    // Listen to Flutter AppLifecycle to catch onResume when user comes back from SDK
    final lifecycleListener = AppLifecycleListener(
      onPause: () => wasInBackground = true,
      onInactive: () => wasInBackground = true,
      onHide: () => wasInBackground = true,
      onResume: () {
        debugPrint('📱 [LIFECYCLE] App onResume event received (wasInBackground: $wasInBackground)');
        if (wasInBackground) {
          // Give native callback a tiny delay to deliver first, otherwise resolve via onResume
          Future.delayed(const Duration(milliseconds: 300), () {
            safeComplete({'status': 'resumed'});
          });
        }
      },
    );

    try {
      debugPrint('💠 [BRIDGE] Calling Native Dhamen SDK...');
      debugPrint('💠 [BRIDGE] Checkout ID: $checkoutId, PaymentMethod: $paymentMethod');

      platform.invokeMethod('launchDhamen', {
        'checkoutId': checkoutId,
        if (paymentMethod != null) 'paymentMethod': paymentMethod,
      }).then((result) {
        debugPrint('💠 [BRIDGE] Native Result received: $result');
        safeComplete(Map<String, dynamic>.from(result ?? {}));
      }).catchError((e) {
        debugPrint('❌ [BRIDGE] Platform Error: $e');
        safeComplete({'status': 'error', 'message': e.toString()});
      });
    } catch (e) {
      debugPrint('❌ [BRIDGE] Generic Error: $e');
      safeComplete({'status': 'error', 'message': e.toString()});
    }

    final response = await completer.future;
    lifecycleListener.dispose();
    return response;
  }

  /// Step 4: Verify Payment with Backend
  Future<Response> verifyElmPayment(
    String checkoutId,
    String? paymentId,
    String? trxRef,
    String? customerIdentifier,
  ) async {
    final Map<String, dynamic> body = {
      'checkout_id': checkoutId,
    };
    if (paymentId != null && paymentId.isNotEmpty) {
      body['payment_id'] = paymentId;
    }
    if (trxRef != null && trxRef.isNotEmpty) {
      body['trxRef'] = trxRef;
    }
    if (customerIdentifier != null && customerIdentifier.isNotEmpty) {
      body['customerIdentifier'] = customerIdentifier;
    }

    final headers = apiClient.getHeader();
    final fullUrl = apiClient.appBaseUrl + elmVerifyPaymentUri;
    final curl = _generateCurl(
      method: 'POST',
      url: fullUrl,
      headers: headers,
      body: body,
    );

    Response response = await apiClient.postData(
      elmVerifyPaymentUri,
      body,
      handleError: false,
    );

    debugPrint('\n============================================================');
    debugPrint('🚀 [ELM VERIFY PAYMENT] cURL COMMAND:');
    debugPrint('============================================================');
    debugPrint(curl);
    debugPrint('\n------------------------------------------------------------');
    debugPrint('📥 [ELM VERIFY PAYMENT] API RESPONSE:');
    debugPrint('------------------------------------------------------------');
    debugPrint('Status Code: ${response.statusCode}');
    debugPrint('Response Body: ${response.body is String ? response.body : jsonEncode(response.body)}');
    debugPrint('Status Text: ${response.statusText}');
    debugPrint('============================================================\n');

    return response;
  }
}

import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

/// Lightweight, non-blocking production monitoring helper.
/// Never logs passwords, OTPs, tokens, phone numbers, or payment details.
class AppMonitoring {
  AppMonitoring._();

  static const int slowApiThresholdMs = 3000;

  static String _sanitizeEndpoint(String uri) {
    final qIndex = uri.indexOf('?');
    return qIndex == -1 ? uri : uri.substring(0, qIndex);
  }

  static String _currentScreen() {
    try {
      final route = Get.currentRoute;
      return route.isEmpty ? 'unknown' : route;
    } catch (_) {
      return 'unknown';
    }
  }

  /// Records failed APIs (HTTP 500+, timeouts, connection errors) to Crashlytics.
  static void recordApiFailure({
    required String uri,
    required String method,
    required int? statusCode,
    required int durationMs,
    Object? error,
    StackTrace? stackTrace,
  }) {
    if (kDebugMode) return;
    try {
      final endpoint = _sanitizeEndpoint(uri);
      final code = statusCode ?? -1;
      final screen = _currentScreen();
      if (code >= 500 || code == 1 || code == -1 || error != null) {
        FirebaseCrashlytics.instance.setCustomKey('last_api_screen', screen);
        FirebaseCrashlytics.instance.setCustomKey('last_api_endpoint', endpoint);
        FirebaseCrashlytics.instance.log(
          'API_FAIL screen=$screen $method $endpoint status=$code duration=${durationMs}ms',
        );
        FirebaseCrashlytics.instance.recordError(
          error ?? Exception('API Failure [$screen] $method $endpoint (status: $code)'),
          stackTrace ?? StackTrace.current,
          reason: 'API Failure [$screen]: $method $endpoint ($code)',
          fatal: false,
        );
      }
    } catch (_) {
      // Monitoring errors must never crash the app.
    }
  }

  /// Records slow APIs (> 3000ms) to Analytics & Crashlytics breadcrumbs.
  static void recordSlowApi({
    required String uri,
    required String method,
    required int durationMs,
  }) {
    if (kDebugMode || durationMs < slowApiThresholdMs) return;
    try {
      final endpoint = _sanitizeEndpoint(uri);
      final screen = _currentScreen();
      FirebaseCrashlytics.instance.log(
        'SLOW_API screen=$screen $method $endpoint duration=${durationMs}ms',
      );
      FirebaseAnalytics.instance.logEvent(
        name: 'slow_api',
        parameters: {
          'screen': screen.length > 100 ? screen.substring(0, 100) : screen,
          'endpoint': endpoint.length > 100 ? endpoint.substring(0, 100) : endpoint,
          'method': method,
          'duration_ms': durationMs,
        },
      );
    } catch (_) {}
  }

  /// Records Splash, Login, and Dashboard loading durations.
  static void recordScreenLoadTime(String screenName, int durationMs) {
    if (kDebugMode) return;
    try {
      FirebaseAnalytics.instance.logEvent(
        name: 'screen_load_time',
        parameters: {
          'screen': screenName,
          'duration_ms': durationMs,
        },
      );
    } catch (_) {}
  }
}

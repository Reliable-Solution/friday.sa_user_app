import 'dart:convert';
import 'dart:developer' as developer;
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class CurlLoggerInterceptor extends Interceptor {

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (!kDebugMode) {
      return handler.next(options);
    }
    options.extra['stopwatch'] = Stopwatch()..start();
    try {
      final method = options.method;
      final uri = options.uri;
      final headers = options.headers;
      final data = options.data;

      final curl = StringBuffer("curl --location --request $method '$uri' \\\n");

      headers.forEach((key, value) {
        if (key != 'cookie') {
          curl.write("  --header '$key: $value' \\\n");
        }
      });

      if (data != null) {
        if (data is FormData) {
          for (var field in data.fields) {
            String val = field.value.replaceAll("'", "'\\''");
            curl.write("  --form '${field.key}=$val' \\\n");
          }
          for (var file in data.files) {
            curl.write("  --form '${file.key}=@\"${file.value.filename}\"' \\\n");
          }
        } else {
          try {
            String raw = jsonEncode(data).replaceAll("'", "'\\''");
            curl.write("  --data-raw '$raw' \\\n");
          } catch (_) {
            String raw = data.toString().replaceAll("'", "'\\''");
            curl.write("  --data-raw '$raw' \\\n");
          }
        }
      }

      // Remove the trailing backslash and newline
      String curlString = curl.toString().trimRight();
      if (curlString.endsWith('\\')) {
        curlString = curlString.substring(0, curlString.length - 1).trimRight();
      }

      developer.log(
        '\n============================================================\n'
        '🚀 CURL COMMAND GENERATED\n'
        '============================================================\n'
        '$curlString\n'
        '============================================================',
        name: 'API_CURL',
      );

      debugPrint(
        '\n============================================================\n'
        '🚀 CURL COMMAND GENERATED\n'
        '============================================================\n'
        '$curlString\n'
        '============================================================',
      );
    } catch (e) {
      debugPrint('Error generating cURL: $e');
    }

    return handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (!kDebugMode) {
      return handler.next(response);
    }
    final stopwatch = response.requestOptions.extra['stopwatch'] as Stopwatch?;
    int duration = stopwatch != null ? (stopwatch..stop()).elapsedMilliseconds : 0;

    // Performance Color Coding
    String color = '\u001b[32m'; // Green (Fast)
    String tag = ' [FAST] ';
    if (duration > 1000) {
      color = '\u001b[31m'; // Red (High Load)
      tag = ' 🚨 [HIGH LOAD] ';
    } else if (duration > 500) {
      color = '\u001b[33m'; // Yellow (Medium Load)
      tag = ' ⚠️ [MEDIUM LOAD] ';
    }

    debugPrint(
      '$color$tag====> API Response: [${response.statusCode}] ${response.requestOptions.path} ($duration ms)\u001b[0m',
    );

    return handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (!kDebugMode) {
      return handler.next(err);
    }
    final stopwatch = err.requestOptions.extra['stopwatch'] as Stopwatch?;
    int duration = stopwatch != null ? (stopwatch..stop()).elapsedMilliseconds : 0;

    debugPrint(
      '\u001b[31m[ERROR] ====> API Error: [${err.response?.statusCode}] ${err.requestOptions.path} ($duration ms)\u001b[0m',
    );
    debugPrint('\u001b[31mError Message: ${err.message}\u001b[0m');

    return handler.next(err);
  }
}

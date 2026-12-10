import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:dio/io.dart' as dio_io;

import 'package:flutter/foundation.dart';

import 'package:friday_sa/api/api_checker.dart';
import 'package:friday_sa/features/address/domain/models/address_model.dart';
import 'package:friday_sa/common/models/error_response.dart';
import 'package:friday_sa/common/models/module_model.dart';

import 'package:friday_sa/util/app_constants.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:dio/dio.dart' as dio;
import 'package:friday_sa/api/curl_logger_interceptor.dart';

class ApiClient extends GetxService {
  static final Map<String, int> _apiPerformance = {};

  static void printPerformanceSummary() {
    debugPrint('\n\n\u001b[35m${'=' * 60}');
    debugPrint('          🚀 API PERFORMANCE SUMMARY (Slowest 10)');
    debugPrint('${'=' * 60}\u001b[0m');
    var sortedEntries = _apiPerformance.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    if (sortedEntries.isEmpty) {
      debugPrint('No API records yet.');
    } else {
      for (var entry in sortedEntries.take(10)) {
        String color = entry.value > 1000
            ? '\u001b[31m'
            : (entry.value > 500 ? '\u001b[33m' : '\u001b[32m');
        debugPrint(
          '$color${entry.value.toString().padLeft(6)} ms : ${entry.key}\u001b[0m',
        );
      }
    }
    debugPrint('\u001b[35m${'=' * 60}\u001b[0m\n\n');
  }

  ApiClient({required this.appBaseUrl, required this.sharedPreferences}) {
    _dio = dio.Dio();
    _dio.options.baseUrl = appBaseUrl;
    _dio.options.connectTimeout = Duration(seconds: timeoutInSeconds);
    _dio.options.receiveTimeout = Duration(seconds: timeoutInSeconds);
    _dio.options.validateStatus = (status) => status! < 600;

    if (!kIsWeb) {
      _dio.httpClientAdapter = dio_io.IOHttpClientAdapter(
        createHttpClient: () {
          final client = HttpClient();
          client.maxConnectionsPerHost =
              50; // Increase max concurrent connections per host
          return client;
        },
      );
    }

    token = sharedPreferences.getString(AppConstants.token);
    if (kDebugMode) {
      debugPrint('Token: $token');
    }
    AddressModel? addressModel;
    try {
      addressModel = AddressModel.fromJson(
        jsonDecode(sharedPreferences.getString(AppConstants.userAddress)!),
      );
    } catch (_) {}
    int? moduleID;
    if (GetPlatform.isWeb &&
        sharedPreferences.containsKey(AppConstants.moduleId)) {
      try {
        moduleID = ModuleModel.fromJson(
          jsonDecode(sharedPreferences.getString(AppConstants.moduleId)!),
        ).id;
      } catch (_) {}
    }
    updateHeader(
      token,
      addressModel?.zoneIds,
      addressModel?.areaIds,
      sharedPreferences.getString(AppConstants.languageCode),
      moduleID,
      addressModel?.latitude,
      addressModel?.longitude,
    );
    if (kDebugMode) {
      _dio.interceptors.add(CurlLoggerInterceptor());
    }
  }

  Response _handleCatchError(dynamic e, String uri, bool handleError) {
    if (e is dio.DioException && e.response != null) {
      return handleDioResponse(e.response!, uri, handleError);
    }
    debugPrint('🔴 API Client Error ($uri): $e');
    bool isTimeout =
        e is dio.DioException &&
        (e.type == dio.DioExceptionType.connectionTimeout ||
            e.type == dio.DioExceptionType.receiveTimeout ||
            e.type == dio.DioExceptionType.sendTimeout);
    Response response = Response(
      statusCode: isTimeout ? 2 : 1,
      statusText: isTimeout
          ? 'it_seems_your_internet_is_slow'.tr
          : noInternetMessage,
    );
    if (handleError) {
      ApiChecker.checkApi(response);
    }
    return response;
  }

  Future<Response> getCardData(
    String uri, {
    Map<String, dynamic>? query,
    Map<String, String>? headers,
    bool handleError = true,
  }) async {
    try {
      final usedHeaders = headers ?? _mainHeaders;
      final fullUrl = AppConstants.cardUrl + uri;

      final stopwatch = Stopwatch()..start();
      dio.Response response = await _dio.get(
        fullUrl,
        queryParameters: query,
        options: dio.Options(
          headers: usedHeaders,
          extra: {'isBackground': !handleError},
        ),
      );
      stopwatch.stop();

      return handleDioResponse(
        response,
        uri,
        handleError,
        duration: stopwatch.elapsedMilliseconds,
      );
    } catch (e) {
      return _handleCatchError(e, uri, handleError);
    }
  }

  late dio.Dio _dio;
  String appBaseUrl;
  final SharedPreferences sharedPreferences;
  static String get noInternetMessage => 'connection_to_api_server_failed'.tr;
  final int timeoutInSeconds = 30;

  void updateBaseUrl(String baseUrl) {
    appBaseUrl = baseUrl;
    _dio.options.baseUrl = baseUrl;
  }

  String? token;
  late Map<String, String> _mainHeaders;

  Map<String, String> updateHeader(
    String? token,
    List<int>? zoneIDs,
    List<int>? operationIds,
    String? languageCode,
    int? moduleID,
    String? latitude,
    String? longitude, {
    bool setHeader = true,
  }) {
    Map<String, String> header = {};

    if (moduleID != null ||
        sharedPreferences.getString(AppConstants.cacheModuleId) != null) {
      header.addAll({
        AppConstants.moduleId:
            '${moduleID ?? ModuleModel.fromJson(jsonDecode(sharedPreferences.getString(AppConstants.cacheModuleId)!)).id}',
      });
    }
    header.addAll({
      'Content-Type': 'application/json; charset=UTF-8',
      AppConstants.zoneId: zoneIDs != null ? jsonEncode(zoneIDs) : '',

      ///this will add in ride module
      // AppConstants.operationAreaId: operationIds != null ? jsonEncode(operationIds) : '',
      AppConstants.localizationKey:
          languageCode ?? AppConstants.languages[0].languageCode!,
      AppConstants.latitude: latitude != null ? jsonEncode(latitude) : '',
      AppConstants.longitude: longitude != null ? jsonEncode(longitude) : '',
      'Authorization': 'Bearer $token',
    });
    if (setHeader) {
      _mainHeaders = header;
      _dio.options.headers = header;
    }
    return header;
  }

  Map<String, String> getHeader() => _mainHeaders;

  Future<Response> getData(
    String uri, {
    String? baseUrl,
    Map<String, dynamic>? query,
    Map<String, String>? headers,
    bool handleError = true,
  }) async {
    try {
      final requestHeaders = headers ?? _mainHeaders;
      final fullUrl = (baseUrl ?? appBaseUrl) + uri;

      Map<String, dynamic>? savedHeaders;
      if (headers != null) {
        savedHeaders = Map<String, dynamic>.from(_dio.options.headers);
        _dio.options.headers = {};
      }

      final stopwatch = Stopwatch()..start();
      dio.Response response;
      try {
        response = await _dio.get(
          fullUrl,
          queryParameters: query,
          options: dio.Options(
            headers: requestHeaders,
            extra: {'isBackground': !handleError},
          ),
        );
      } catch (e) {
        // Safe 1-time auto-retry for transient network/timeout glitches on GET requests
        final bool isTransientHiccup = e is dio.DioException &&
            (e.type == dio.DioExceptionType.connectionTimeout ||
                e.type == dio.DioExceptionType.connectionError ||
                e.type == dio.DioExceptionType.receiveTimeout);
        if (isTransientHiccup) {
          debugPrint('🔄 [ApiClient] Transient network hiccup on $uri, retrying once after 600ms...');
          await Future.delayed(const Duration(milliseconds: 600));
          response = await _dio.get(
            fullUrl,
            queryParameters: query,
            options: dio.Options(
              headers: requestHeaders,
              extra: {'isBackground': !handleError},
            ),
          );
        } else {
          rethrow;
        }
      }

      if (response.statusCode == 500) {
        debugPrint('====> Retrying API due to 500 error: $uri');
        await Future.delayed(const Duration(milliseconds: 1000));
        response = await _dio.get(
          fullUrl,
          queryParameters: query,
          options: dio.Options(
            headers: requestHeaders,
            extra: {'isBackground': !handleError},
          ),
        );
      }
      stopwatch.stop();

      if (savedHeaders != null) {
        _dio.options.headers = savedHeaders;
      }

      return handleDioResponse(
        response,
        uri,
        handleError,
        duration: stopwatch.elapsedMilliseconds,
      );
    } catch (e) {
      return _handleCatchError(e, uri, handleError);
    }
  }

  Future<Response> postData(
    String uri,
    dynamic body, {
    Map<String, String>? headers,
    int? timeout,
    bool handleError = true,
  }) async {
    try {
      final requestHeaders = headers ?? _mainHeaders;
      final fullUrl = appBaseUrl + uri;

      final stopwatch = Stopwatch()..start();
      dio.Response response = await _dio.post(
        fullUrl,
        data: body,
        options: dio.Options(
          headers: requestHeaders,
          extra: {'isBackground': !handleError},
        ),
      );

      stopwatch.stop();

      return handleDioResponse(
        response,
        uri,
        handleError,
        duration: stopwatch.elapsedMilliseconds,
      );
    } catch (e) {
      return _handleCatchError(e, uri, handleError);
    }
  }

  Future<Response> postMultipartData(
    String uri,
    Map<String, String> body,
    List<MultipartBody> multipartBody, {
    Map<String, String>? headers,
    bool handleError = true,
  }) async {
    try {
      final requestHeaders = headers ?? _mainHeaders;
      final fullUrl = appBaseUrl + uri;

      dio.FormData formData = dio.FormData.fromMap(body);
      for (MultipartBody multipart in multipartBody) {
        if (multipart.file != null) {
          if (kIsWeb) {
            Uint8List list = await multipart.file!.readAsBytes();
            formData.files.add(
              MapEntry(
                multipart.key,
                dio.MultipartFile.fromBytes(
                  list,
                  filename: multipart.file!.name,
                ),
              ),
            );
          } else {
            formData.files.add(
              MapEntry(
                multipart.key,
                await dio.MultipartFile.fromFile(
                  multipart.file!.path,
                  filename: multipart.file!.name,
                ),
              ),
            );
          }
        }
      }

      final stopwatch = Stopwatch()..start();
      dio.Response response = await _dio.post(
        fullUrl,
        data: formData,
        options: dio.Options(
          headers: requestHeaders,
          extra: {'isBackground': !handleError},
        ),
      );
      stopwatch.stop();

      return handleDioResponse(
        response,
        uri,
        handleError,
        duration: stopwatch.elapsedMilliseconds,
      );
    } catch (e) {
      return _handleCatchError(e, uri, handleError);
    }
  }

  Future<Response> putData(
    String uri,
    dynamic body, {
    Map<String, String>? headers,
    bool handleError = true,
  }) async {
    try {
      final requestHeaders = headers ?? _mainHeaders;
      final fullUrl = appBaseUrl + uri;

      final stopwatch = Stopwatch()..start();
      dio.Response response = await _dio.put(
        fullUrl,
        data: body,
        options: dio.Options(
          headers: requestHeaders,
          extra: {'isBackground': !handleError},
        ),
      );

      stopwatch.stop();

      return handleDioResponse(
        response,
        uri,
        handleError,
        duration: stopwatch.elapsedMilliseconds,
      );
    } catch (e) {
      return _handleCatchError(e, uri, handleError);
    }
  }

  Future<Response> deleteData(
    String uri, {
    Map<String, String>? headers,
    dynamic body,
    bool handleError = true,
  }) async {
    try {
      final requestHeaders = headers ?? _mainHeaders;
      final fullUrl = appBaseUrl + uri;

      final stopwatch = Stopwatch()..start();
      dio.Response response = await _dio.delete(
        fullUrl,
        data: body,
        options: dio.Options(
          headers: requestHeaders,
          extra: {'isBackground': !handleError},
        ),
      );

      stopwatch.stop();

      return handleDioResponse(
        response,
        uri,
        handleError,
        duration: stopwatch.elapsedMilliseconds,
      );
    } catch (e) {
      return _handleCatchError(e, uri, handleError);
    }
  }

  Response handleDioResponse(
    dio.Response response,
    String uri,
    bool handleError, {
    int? duration,
  }) {
    if (duration != null) {
      String cleanUri = uri;
      try {
        cleanUri = Uri.parse(uri).path;
      } catch (_) {}
      _apiPerformance[cleanUri] = duration;
    }

    Response response0 = Response(
      body: response.data,
      bodyString: response.data is String ? response.data : null,
      headers: response.headers.map.map(
        (key, value) => MapEntry(key, value.join(',')),
      ),
      statusCode: response.statusCode,
      statusText: response.statusMessage,
    );

    // 🔍 [DEBUG TRACKER FOR NONE & ERRORS - Optimized to avoid stringifying large 200 OK JSON payloads]
    final dynamic bodyData = response0.body;
    if (response0.statusCode != 200 || bodyData is String) {
      final String responseBodyText = bodyData?.toString() ?? '';
      final String responseBodyLower = responseBodyText.toLowerCase();
      final bool isHtmlError = response0.statusCode != 200 &&
          (responseBodyLower.startsWith('<!doctype html') ||
              responseBodyLower.startsWith('<html') ||
              response0.headers?['content-type']?.toLowerCase().contains('text/html') == true);

      if (kDebugMode && (responseBodyLower.contains('none') || response0.statusCode != 200)) {
        debugPrint('🚨 [API DEBUG TRACKER] =====================================');
        debugPrint('🚨 URI: $uri');
        debugPrint('🚨 Status Code: ${response0.statusCode}');
        debugPrint('🚨 Status Text: ${response0.statusText}');
        if (responseBodyLower.contains('none')) {
          debugPrint('⚠️ [API RESPONSE CONTAINS "NONE"]: $responseBodyText');
        }
        if (isHtmlError) {
          debugPrint('⚠️ [API RETURNED RAW HTML ERROR PAGE]');
        }
        debugPrint('🚨 =========================================================');
      }

      if (responseBodyLower == 'none' ||
          responseBodyLower == '<none>' ||
          response0.statusText?.trim().toLowerCase() == 'none' ||
          response0.statusText?.trim().toLowerCase() == '<none>' ||
          isHtmlError) {
        final safeFallbackMsg =
            '${'something_went_wrong'.tr.replaceAll('!', '')}!';
        response0 = Response(
          statusCode: response0.statusCode != 200 ? response0.statusCode : 500,
          body: {'message': safeFallbackMsg},
          statusText: safeFallbackMsg,
        );
      }
    }

    if (response0.statusCode != 200 &&
        response0.body != null &&
        response0.body is! String) {
      if (response0.body.toString().startsWith('{errors: [{code:')) {
        ErrorResponse errorResponse = ErrorResponse.fromJson(response0.body);
        response0 = Response(
          statusCode: response0.statusCode,
          body: response0.body,
          statusText: errorResponse.errors![0].message,
        );
      } else if (response0.body.toString().startsWith('{message')) {
        response0 = Response(
          statusCode: response0.statusCode,
          body: response0.body,
          statusText: response0.body['message'],
        );
      }
    } else if (response0.statusCode != 200 && response0.body == null) {
      response0 = Response(statusCode: 0, statusText: noInternetMessage);
    }

    if (handleError) {
      if (response0.statusCode == 200) {
        return response0;
      } else {
        ApiChecker.checkApi(response0, duration: duration);
        return const Response();
      }
    } else {
      return response0;
    }
  }

  @override
  void onClose() {
    _dio.close();
    super.onClose();
  }
}

class MultipartBody {
  MultipartBody(this.key, this.file);

  String key;
  XFile? file;
}

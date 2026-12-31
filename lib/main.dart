import 'dart:async';
import 'dart:io';
import 'dart:ui';
import 'package:flutter/services.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:friday_sa/features/auth/controllers/auth_controller.dart';
import 'package:friday_sa/features/cart/controllers/cart_controller.dart';
import 'package:friday_sa/features/language/controllers/language_controller.dart';
import 'package:friday_sa/features/splash/controllers/splash_controller.dart';
import 'package:friday_sa/common/controllers/theme_controller.dart';
import 'package:friday_sa/features/notification/domain/models/notification_body_model.dart';
import 'package:friday_sa/helper/address_helper.dart';
import 'package:friday_sa/helper/auth_helper.dart';
import 'package:friday_sa/helper/notification_helper.dart';
import 'package:friday_sa/helper/responsive_helper.dart';
import 'package:friday_sa/helper/custom_scroll_behavior.dart';
import 'package:friday_sa/helper/route_helper.dart';
import 'package:friday_sa/theme/dark_theme.dart';
import 'package:friday_sa/theme/light_theme.dart';
import 'package:friday_sa/util/app_constants.dart';
import 'package:friday_sa/util/messages.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:friday_sa/features/home/widgets/cookies_view.dart';
import 'package:url_strategy/url_strategy.dart';
import 'helper/get_di.dart' as di;
import 'package:package_info_plus/package_info_plus.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:friday_sa/api/api_checker.dart';

String currentAppVersion = '1.0.0';

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

Future<void> initAppVersion() async {
  try {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    currentAppVersion = packageInfo.version; // e.g., "1.2.3"
  } catch (e) {
    print('Failed to get app version: $e');
    // Keep fallback
  }
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  // Forward all Flutter terminal logs (debugPrint) to Firebase Crashlytics
  final originalDebugPrint = debugPrint;
  debugPrint = (String? message, {int? wrapWidth}) {
    originalDebugPrint(message, wrapWidth: wrapWidth);
    if (message != null && message.trim().isNotEmpty) {
      final cleanMessage = message.replaceAll(
        RegExp(r'\x1B\[[0-?]*[ -/]*[@-~]'),
        '',
      );
      try {
        if (Firebase.apps.isNotEmpty) {
          FirebaseCrashlytics.instance.log(cleanMessage);
        }
      } catch (_) {}
    }
  };

  await initAppVersion();
  await initializeDateFormatting();

  if (ResponsiveHelper.isMobilePhone()) {
    HttpOverrides.global = MyHttpOverrides();
  }
  setPathUrlStrategy();

  ///Pass all uncaught "fatal" errors from the framework to Crashlytics
  FlutterError.onError = (errorDetails) {
    // Ignore image loading errors (404/403/500, network failures) — these are non-fatal
    final String exceptionStr = errorDetails.exception.toString();
    if (_isNetworkImageError(exceptionStr)) {
      return; // silently ignore image load failures
    }
    FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
  };

  ErrorWidget.builder = (FlutterErrorDetails details) {
    return Material(
      color: Colors.white,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, size: 42, color: Colors.grey),
              const SizedBox(height: 12),
              Text(
                'something_went_wrong'.tr,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 15, color: Colors.black87),
              ),
              if (Get.key.currentState?.canPop() ?? false) ...[
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => Get.back(),
                  child: Text('go_back'.tr),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  };

  ///Pass all uncaught asynchronous errors that aren't handled by the Flutter framework to Crashlytics
  PlatformDispatcher.instance.onError = (error, stack) {
    // Ignore image loading errors — non-fatal
    final String errorStr = error.toString();
    if (_isNetworkImageError(errorStr)) {
      return true; // handled, don't crash
    }
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };

  if (GetPlatform.isWeb) {
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: "AIzaSyD6PMya0uJoEDa8JUuqm8qCEXNPdx0X8sg",
        authDomain: "am-mart-vendor-app.firebaseapp.com",
        projectId: "am-mart-vendor-app",
        storageBucket: "am-mart-vendor-app.firebasestorage.app",
        messagingSenderId: "821750624287",
        appId: "1:821750624287:web:89a4883bf17af9e614652a",
        measurementId: "G-RE324LQKHV",
      ),
    );
  } else if (GetPlatform.isAndroid) {
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: "AIzaSyBiaAgyPtZTzn6HVHz_Iu_LogP_1S_hFp4",
        appId: "1:821750624287:android:537e4e47920afb8614652a",
        messagingSenderId: "821750624287",
        projectId: "am-mart-vendor-app",
        storageBucket: "am-mart-vendor-app.firebasestorage.app",
      ),
    );
  } else {
    await Firebase.initializeApp();
  }

  Map<String, Map<String, String>> languages = await di.init();

  NotificationBodyModel? body;
  try {
    if (GetPlatform.isMobile) {
      final RemoteMessage? remoteMessage = await FirebaseMessaging.instance
          .getInitialMessage();
      if (remoteMessage != null) {
        body = NotificationHelper.convertNotification(remoteMessage.data);
      }
      await NotificationHelper.initialize(flutterLocalNotificationsPlugin);
      FirebaseMessaging.onBackgroundMessage(myBackgroundMessageHandler);
    }
  } catch (_) {}

  if (ResponsiveHelper.isWeb()) {
    await FacebookAuth.instance.webAndDesktopInitialize(
      appId: "380903914182154",
      cookie: true,
      xfbml: true,
      version: "v15.0",
    );
  }

  /// Testing ke liye niche ki line uncomment karein (Only for testing!)
  /// Thoda delay diya hai taaki report upload ho sake
  // Future.delayed(const Duration(seconds: 10), () async {
  //   print("!!! TRIGGERING TEST CRASH NOW !!!");
  //   await FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(true);
  //   FirebaseCrashlytics.instance.crash();
  // });

  runApp(MyApp(languages: languages, body: body));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key, required this.languages, required this.body});

  final Map<String, Map<String, String>>? languages;
  final NotificationBodyModel? body;

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  StreamSubscription<List<ConnectivityResult>>? _connectivitySubscription;
  bool _firstConnectivityCheck = true;

  @override
  void initState() {
    super.initState();

    _initConnectivityListener();
    _route();
  }

  void _initConnectivityListener() {
    _connectivitySubscription = Connectivity().onConnectivityChanged.listen((
      results,
    ) async {
      if (_firstConnectivityCheck) {
        _firstConnectivityCheck = false;
        return;
      }
      bool hasNoInterface = results.isEmpty ||
          (results.length == 1 && results.contains(ConnectivityResult.none));

      if (hasNoInterface) {
        // 2.5s debounce to allow cell-tower/wifi-to-cellular handoff without false alerts
        await Future.delayed(const Duration(milliseconds: 2500));
        final currentResults = await Connectivity().checkConnectivity();
        bool stillNoInterface = currentResults.isEmpty ||
            (currentResults.length == 1 && currentResults.contains(ConnectivityResult.none));
        if (stillNoInterface) {
          bool reallyConnected = await ApiChecker.isReallyConnected();
          if (!reallyConnected) {
            ApiChecker.showNetworkDialog(isSlowInternet: false);
          }
        }
      } else {
        ApiChecker.closeNetworkDialog();
      }
    });
  }

  @override
  void dispose() {
    _connectivitySubscription?.cancel();
    super.dispose();
  }

  Future<void> _route() async {
    final baseUrl = Get.find<SharedPreferences>().getString('baseUrl');
    if (baseUrl?.isNotEmpty ?? false) {
      Get.find<SplashController>().changeCountry(baseUrl: baseUrl);
    }
    if (GetPlatform.isWeb) {
      Get.find<SplashController>().initSharedData();
      if (AddressHelper.getUserAddressFromSharedPref() != null &&
          AddressHelper.getUserAddressFromSharedPref()!.zoneIds == null) {
        Get.find<AuthController>().clearSharedAddress();
      }

      if (!AuthHelper.isLoggedIn() &&
          !AuthHelper.isGuestLoggedIn() /*&& !ResponsiveHelper.isDesktop(Get.context!)*/ ) {
        await Get.find<AuthController>().guestLogin();
      }

      if ((AuthHelper.isLoggedIn() || AuthHelper.isGuestLoggedIn()) &&
          Get.find<SplashController>().cacheModule != null) {
        Get.find<CartController>().getCartDataOnline();
      }

      Get.find<SplashController>().getConfigData(
        loadLandingData:
            GetPlatform.isWeb &&
            AddressHelper.getUserAddressFromSharedPref() == null,
        fromMainFunction: true,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
    );

    return GetBuilder<ThemeController>(
      builder: (themeController) {
        return GetBuilder<LocalizationController>(
          builder: (localizeController) {
            return GetBuilder<SplashController>(
              builder: (splashController) {
                return (GetPlatform.isWeb &&
                        splashController.configModel == null)
                    ? const SizedBox()
                    : GetMaterialApp(
                        title: AppConstants.appName,
                        debugShowCheckedModeBanner: false,
                        navigatorKey: Get.key,
                        navigatorObservers: [
                          FirebaseAnalyticsObserver(
                            analytics: FirebaseAnalytics.instance,
                          ),
                        ],
                        scrollBehavior: const CustomScrollBehavior(),
                        theme: themeController.darkTheme ? dark() : light(),
                        locale: localizeController.locale,
                        translations: Messages(languages: widget.languages),
                        fallbackLocale: Locale(
                          AppConstants.languages[0].languageCode!,
                          AppConstants.languages[0].countryCode,
                        ),
                        initialRoute: GetPlatform.isWeb
                            ? RouteHelper.getInitialRoute()
                            : RouteHelper.getSplashRoute(widget.body),
                        getPages: RouteHelper.routes,
                        defaultTransition: Transition.topLevel,
                        transitionDuration: const Duration(milliseconds: 500),
                        builder: (BuildContext context, widget) {
                          return MediaQuery(
                            data: MediaQuery.of(
                              context,
                            ).copyWith(textScaler: const TextScaler.linear(1)),
                            child: Material(
                              child: Stack(
                                children: [
                                  SafeArea(
                                    top: false,
                                    bottom: true,
                                    child:
                                        NotificationListener<
                                          ScrollNotification
                                        >(
                                          onNotification: (scrollNotification) {
                                            if (scrollNotification
                                                    is ScrollStartNotification &&
                                                scrollNotification
                                                        .dragDetails !=
                                                    null) {
                                              FocusManager
                                                  .instance
                                                  .primaryFocus
                                                  ?.unfocus();
                                            }
                                            return false;
                                          },
                                          child: GestureDetector(
                                            behavior:
                                                HitTestBehavior.translucent,
                                            onTap: () {
                                              FocusManager
                                                  .instance
                                                  .primaryFocus
                                                  ?.unfocus();
                                            },
                                            child: widget!,
                                          ),
                                        ),
                                  ),
                                  GetBuilder<SplashController>(
                                    builder: (splashController) {
                                      if (!splashController.savedCookiesData &&
                                          !splashController
                                              .getAcceptCookiesStatus(
                                                splashController.configModel !=
                                                        null
                                                    ? splashController
                                                          .configModel!
                                                          .cookiesText!
                                                    : '',
                                              )) {
                                        return ResponsiveHelper.isWeb()
                                            ? const Align(
                                                alignment:
                                                    Alignment.bottomCenter,
                                                child: CookiesView(),
                                              )
                                            : const SizedBox();
                                      } else {
                                        return const SizedBox();
                                      }
                                    },
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      );
              },
            );
          },
        );
      },
    );
  }
}

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}

/// Returns true if the error is a non-fatal network/image loading failure
/// or a Flutter framework internal race condition (e.g. deactivated widget ancestor lookup)
/// that should be silently ignored in Firebase Crashlytics.
bool _isNetworkImageError(String errorStr) {
  return errorStr.contains('HTTP request failed') ||
      errorStr.contains('HttpException') ||
      errorStr.contains('Invalid statusCode') ||
      errorStr.contains('NetworkImage') ||
      errorStr.contains('statusCode: 404') ||
      errorStr.contains('statusCode: 403') ||
      errorStr.contains('statusCode: 500') ||
      errorStr.contains('statusCode: 503') ||
      errorStr.contains('ImageCodecException') ||
      errorStr.contains('Failed to load network image') ||
      errorStr.contains("Looking up a deactivated widget's ancestor is unsafe") ||
      errorStr.contains('_HighlightModeManager');
}

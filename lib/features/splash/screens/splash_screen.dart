import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:video_player/video_player.dart';
import 'package:friday_sa/features/auth/controllers/auth_controller.dart';
import 'package:friday_sa/features/cart/controllers/cart_controller.dart';
import 'package:friday_sa/features/splash/controllers/splash_controller.dart';
import 'package:friday_sa/features/notification/domain/models/notification_body_model.dart';
import 'package:friday_sa/helper/address_helper.dart';
import 'package:friday_sa/helper/auth_helper.dart';
import 'package:friday_sa/util/app_constants.dart';
import 'package:friday_sa/common/widgets/no_internet_screen.dart';
import 'package:friday_sa/features/address/domain/models/address_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key, required this.body});
  final NotificationBodyModel? body;

  @override
  SplashScreenState createState() => SplashScreenState();
}

class SplashScreenState extends State<SplashScreen> {
  final GlobalKey<ScaffoldState> _globalKey = GlobalKey();
  StreamSubscription<List<ConnectivityResult>>? _onConnectivityChanged;
  VideoPlayerController? _videoController;
  bool _isVideoInitialized = false;
  bool _isVideoFinished = false;
  bool _navigationTriggered = false;

  void _checkAndNavigate() {
    final splashController = Get.find<SplashController>();
    if (_isVideoFinished && splashController.configModel != null && !_navigationTriggered) {
      _navigationTriggered = true;
      splashController.isSplashVideoFinished = true;
      splashController.route(body: widget.body);
    }
  }

  @override
  void initState() {
    super.initState();

    Get.find<SplashController>().isSplashVideoFinished = false;

    Timer? fallbackTimer;

    _videoController = VideoPlayerController.asset('assets/video/splash.mp4')
      ..initialize().then((_) {
        debugPrint('Splash video initialized successfully');
        _videoController!.setVolume(0.0);
        if (mounted) {
          setState(() {
            _isVideoInitialized = true;
          });
        }
        _videoController!.play();

        // Safety fallback set dynamically to (Video Duration + 3 Seconds)
        // Isse video kisi bhi device par poori khatam hone se pehle TIMEOUT SE CUT OFF NAHI HOGI.
        final videoDuration = _videoController!.value.duration;
        fallbackTimer?.cancel();
        fallbackTimer = Timer(videoDuration + const Duration(seconds: 3), () {
          if (!_isVideoFinished) {
            _isVideoFinished = true;
            _checkAndNavigate();
          }
        });
      }).catchError((error) {
        debugPrint('Splash video initialization error: $error');
        // Video initialize fail hone par safety fallback (10s)
        fallbackTimer = Timer(const Duration(seconds: 10), () {
          if (!_isVideoFinished) {
            _isVideoFinished = true;
            _checkAndNavigate();
          }
        });
      });

    _videoController!.addListener(() {
      if (_videoController != null &&
          _videoController!.value.isInitialized &&
          _videoController!.value.position >=
              _videoController!.value.duration &&
          !_isVideoFinished) {
        _isVideoFinished = true;
        fallbackTimer?.cancel();
        _checkAndNavigate();
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      AppConstants.appVersion = (await PackageInfo.fromPlatform()).version;
    });

    bool firstTime = true;
    _onConnectivityChanged = Connectivity().onConnectivityChanged.listen((
      List<ConnectivityResult> result,
    ) {
      bool isConnected =
          result.isNotEmpty && !result.contains(ConnectivityResult.none);

      if (!firstTime) {
        isConnected
            ? ScaffoldMessenger.of(Get.context!).hideCurrentSnackBar()
            : const SizedBox();
        ScaffoldMessenger.of(Get.context!).showSnackBar(
          SnackBar(
            backgroundColor: isConnected ? Colors.green : Colors.red,
            duration: Duration(seconds: isConnected ? 3 : 6000),
            content: Text(
              isConnected ? 'connected'.tr : 'no_connection'.tr,
              textAlign: TextAlign.center,
            ),
          ),
        );
        if (isConnected) {
          Get.find<SplashController>().getConfigData(
            notificationBody: widget.body,
          ).then((_) {
            _checkAndNavigate();
          });
        }
      }

      firstTime = false;
    });

    Get.find<SplashController>().initSharedData();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Get.find<SplashController>().getCountryData();
    });
    if ((AuthHelper.getGuestId().isNotEmpty || AuthHelper.isLoggedIn()) &&
        Get.find<SplashController>().cacheModule != null) {
      Get.find<CartController>().getCartDataOnline();
    }
    Get.find<SplashController>().getConfigData(notificationBody: widget.body).then((_) {
      _checkAndNavigate();
    });
  }

  @override
  void dispose() {
    _videoController?.dispose();
    _onConnectivityChanged?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Get.find<SplashController>().initSharedData();

    try {
      AddressModel? address = AddressHelper.getUserAddressFromSharedPref();
      if (address != null && address.zoneIds == null) {
        Get.find<AuthController>().clearSharedAddress();
      }
    } catch (e) {
      debugPrint('Splash screen address check error: $e');
    }

    return Scaffold(
      key: _globalKey,
      backgroundColor: const Color(0xFFE2E2E2),
      body: GetBuilder<SplashController>(
        builder: (splashController) {
          return Center(
            child: splashController.hasConnection
                ? (_isVideoInitialized && _videoController != null
                      ? SizedBox.expand(
                          child: FittedBox(
                            fit: BoxFit.cover,
                            child: SizedBox(
                              width: _videoController!.value.size.width,
                              height: _videoController!.value.size.height,
                              child: VideoPlayer(_videoController!),
                            ),
                          ),
                        )
                      : const SizedBox.shrink())
                : NoInternetScreen(child: SplashScreen(body: widget.body)),
          );
        },
      ),
    );
  }
}

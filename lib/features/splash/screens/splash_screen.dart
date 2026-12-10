import 'dart:async';
import 'dart:ui' as ui;
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:flutter/services.dart' show ByteData, rootBundle;
import 'package:friday_sa/features/auth/controllers/auth_controller.dart';
import 'package:friday_sa/features/cart/controllers/cart_controller.dart';
import 'package:friday_sa/features/splash/controllers/splash_controller.dart';
import 'package:friday_sa/features/notification/domain/models/notification_body_model.dart';
import 'package:friday_sa/helper/address_helper.dart';
import 'package:friday_sa/helper/auth_helper.dart';
import 'package:friday_sa/util/app_constants.dart';
import 'package:friday_sa/util/images.dart';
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
  bool _isAnimationFinished = false;
  bool _navigationTriggered = false;
  Timer? _fallbackTimer;

  void _checkAndNavigate() {
    final splashController = Get.find<SplashController>();
    if (_isAnimationFinished &&
        splashController.configModel != null &&
        !_navigationTriggered) {
      _navigationTriggered = true;
      splashController.isSplashVideoFinished = true;
      splashController.route(body: widget.body);
    }
  }

  void _onAnimationCompleted() {
    if (mounted && !_isAnimationFinished) {
      _isAnimationFinished = true;
      _checkAndNavigate();
    }
  }

  @override
  void initState() {
    super.initState();

    Get.find<SplashController>().isSplashVideoFinished = false;

    // Safety fallback timer (7 seconds) to ensure Splash screen never hangs indefinitely
    _fallbackTimer = Timer(const Duration(seconds: 7), () {
      if (mounted && !_navigationTriggered) {
        debugPrint('⏱️ [SPLASH] Fallback Timer triggered navigation');
        _isAnimationFinished = true;
        final splashController = Get.find<SplashController>();
        splashController.isSplashVideoFinished = true;
        if (splashController.configModel != null) {
          _checkAndNavigate();
        } else {
          _navigationTriggered = true;
          splashController.route(body: widget.body);
        }
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      try {
        AppConstants.appVersion = (await PackageInfo.fromPlatform()).version;
      } catch (e) {
        debugPrint('Error getting package info: $e');
      }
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
    _fallbackTimer?.cancel();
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
          if (!splashController.hasConnection) {
            return NoInternetScreen(child: SplashScreen(body: widget.body));
          }

          return SizedBox.expand(
            child: _OneShotGifWidget(
              assetPath: Images.splashGif,
              fit: BoxFit.cover,
              onComplete: _onAnimationCompleted,
            ),
          );
        },
      ),
    );
  }
}

class _OneShotGifWidget extends StatefulWidget {
  final String assetPath;
  final BoxFit fit;
  final VoidCallback onComplete;

  const _OneShotGifWidget({
    required this.assetPath,
    required this.fit,
    required this.onComplete,
  });

  @override
  State<_OneShotGifWidget> createState() => _OneShotGifWidgetState();
}

class _OneShotGifWidgetState extends State<_OneShotGifWidget> {
  ui.Image? _currentFrame;
  bool _disposed = false;
  bool _loadFailed = false;

  @override
  void initState() {
    super.initState();
    _playGifOnce();
  }

  Future<void> _playGifOnce() async {
    try {
      final ByteData data = await rootBundle.load(widget.assetPath);
      final ui.Codec codec = await ui.instantiateImageCodec(
        data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
      );

      for (int i = 0; i < codec.frameCount; i++) {
        if (_disposed) break;
        final ui.FrameInfo frameInfo = await codec.getNextFrame();
        if (_disposed) {
          try {
            frameInfo.image.dispose();
          } catch (_) {}
          break;
        }

        if (mounted) {
          final oldFrame = _currentFrame;
          setState(() {
            _currentFrame = frameInfo.image;
          });
          if (oldFrame != null) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              try {
                oldFrame.dispose();
              } catch (_) {}
            });
          }
        } else {
          try {
            frameInfo.image.dispose();
          } catch (_) {}
          break;
        }

        final duration = frameInfo.duration;
        await Future.delayed(
          duration > Duration.zero
              ? duration
              : const Duration(milliseconds: 40),
        );
      }

      if (!_disposed && mounted) {
        widget.onComplete();
      }
    } catch (e) {
      debugPrint('Error playing single-shot GIF: $e');
      if (mounted) {
        setState(() {
          _loadFailed = true;
        });
        widget.onComplete();
      }
    }
  }

  @override
  void dispose() {
    _disposed = true;
    _currentFrame?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_currentFrame == null || _loadFailed) {
      return Image.asset(
        widget.assetPath,
        fit: widget.fit,
        width: double.infinity,
        height: double.infinity,
        gaplessPlayback: true,
      );
    }
    return RawImage(
      image: _currentFrame,
      fit: widget.fit,
      width: double.infinity,
      height: double.infinity,
    );
  }
}


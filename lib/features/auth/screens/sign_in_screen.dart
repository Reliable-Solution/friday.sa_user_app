import 'dart:async';
import 'dart:io';
import 'package:friday_sa/features/auth/widgets/sign_in/sign_in_view.dart';
import 'package:friday_sa/helper/responsive_helper.dart';
import 'package:friday_sa/helper/route_helper.dart';
import 'package:friday_sa/helper/string_extension.dart';
import 'package:friday_sa/util/dimensions.dart';
import 'package:friday_sa/util/images.dart';
import 'package:friday_sa/common/widgets/menu_drawer.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../common/widgets/confirmation_dialog.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({
    super.key,
    required this.exitFromApp,
    required this.backFromThis,
    this.fromNotification = false,
    this.fromResetPassword = false,
    this.fromCountry = false,
  });

  final bool exitFromApp;
  final bool backFromThis;
  final bool fromNotification;
  final bool fromResetPassword;
  final bool fromCountry;

  @override
  SignInScreenState createState() => SignInScreenState();
}

class SignInScreenState extends State<SignInScreen> {
  bool _canExit = GetPlatform.isWeb ? true : false;

  Future<bool> _onBackPressed() async {
    Get.dialog(
      ConfirmationDialog(
        icon: Images.warning,
        title: 'are_you_sure'.tr,
        description: 'are_you_sure_to_go_back'.tr,
        onYesPressed: () {
          Get.back();
          Get.back();
        },
      ),
    );
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        if (widget.fromNotification ||
            widget.fromResetPassword ||
            widget.fromCountry) {
          if (widget.fromCountry) {
            Get.back();
          } else {
            Navigator.pushNamed(context, RouteHelper.getInitialRoute());
          }
        } else if (widget.exitFromApp) {
          if (_canExit) {
            if (GetPlatform.isAndroid) {
              SystemNavigator.pop();
            } else if (GetPlatform.isIOS) {
              exit(0);
            } else {
              Navigator.pushNamed(context, RouteHelper.getInitialRoute());
            }
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  'back_press_again_to_exit'.tr,
                  style: const TextStyle(color: Colors.white),
                ),
                behavior: SnackBarBehavior.floating,
                backgroundColor: Colors.green,
                duration: const Duration(seconds: 2),
                margin: const EdgeInsets.all(Dimensions.paddingSizeSmall),
              ),
            );
            _canExit = true;
            Timer(const Duration(seconds: 2), () {
              _canExit = false;
            });
          }
        } else {
          _onBackPressed();
        }
      },
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        backgroundColor: ResponsiveHelper.isDesktop(context)
            ? Colors.transparent
            : Theme.of(context).cardColor,
        appBar: (ResponsiveHelper.isDesktop(context)
            ? null
            : !widget.exitFromApp
            ? AppBar(
                leading: IconButton(
                  onPressed: () {
                    "=====widget.fromCountry ${widget.fromCountry}".print;
                    if (widget.fromNotification ||
                        widget.fromResetPassword ||
                        widget.fromCountry) {
                      if (widget.fromCountry) {
                        Get.back();
                      } else {
                        Navigator.pushNamed(
                          context,
                          RouteHelper.getInitialRoute(),
                        );
                      }
                    } else {
                      _onBackPressed();
                    }
                  },
                  icon: Icon(
                    Icons.arrow_back_ios_rounded,
                    color: Theme.of(context).textTheme.bodyLarge!.color,
                  ),
                ),
                elevation: 0,
                backgroundColor: Theme.of(context).cardColor,
                actions: [
                  TextButton(
                    onPressed: () {
                      Get.offNamed(
                        RouteHelper.getInitialRoute(fromSplash: true),
                      );
                    },
                    child: Text('skip'.tr),
                  ),
                ],
              )
            : null),
        endDrawer: const MenuDrawer(),
        endDrawerEnableOpenDragGesture: false,
        body: SafeArea(
          child: Align(
            alignment: Alignment.center,
            child: Container(
              width: context.width > 700 ? 500 : context.width,
              padding: context.width > 700
                  ? const EdgeInsets.all(50)
                  : const EdgeInsets.symmetric(
                      horizontal: Dimensions.paddingSizeExtraLarge,
                    ),
              margin: context.width > 700
                  ? const EdgeInsets.all(50)
                  : EdgeInsets.zero,
              decoration: context.width > 700
                  ? BoxDecoration(
                      color: Theme.of(context).cardColor,
                      borderRadius: BorderRadius.circular(
                        Dimensions.radiusSmall,
                      ),
                      boxShadow: ResponsiveHelper.isDesktop(context)
                          ? null
                          : const [
                              BoxShadow(
                                color: Colors.black12,
                                blurRadius: 5,
                                spreadRadius: 1,
                              ),
                            ],
                    )
                  : null,
              child: SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                physics: const ClampingScrollPhysics(),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    ResponsiveHelper.isDesktop(context)
                        ? Align(
                            alignment: Alignment.topRight,
                            child: IconButton(
                              onPressed: Get.back,
                              icon: const Icon(Icons.clear),
                            ),
                          )
                        : const SizedBox(),
                    const SizedBox(height: Dimensions.paddingSizeSmall),
                    Center(
                      child: Image.asset(
                        Images.splashLogo,
                        width: 205,
                        fit: BoxFit.contain,
                      ),
                    ),
                    const SizedBox(height: Dimensions.paddingSizeLarge),
                    SignInView(
                      exitFromApp: widget.exitFromApp,
                      backFromThis: widget.backFromThis,
                      fromResetPassword: widget.fromResetPassword,
                      isOtpViewEnable: (v) {},
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

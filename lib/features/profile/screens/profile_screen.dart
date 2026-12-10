import 'package:friday_sa/features/auth/widgets/auth_dialog_widget.dart';
import 'package:friday_sa/features/profile/widgets/notification_status_change_bottom_sheet.dart';
import 'package:friday_sa/features/splash/controllers/splash_controller.dart';
import 'package:friday_sa/common/controllers/theme_controller.dart';
import 'package:friday_sa/features/profile/controllers/profile_controller.dart';
import 'package:friday_sa/features/auth/controllers/auth_controller.dart';
import 'package:friday_sa/helper/auth_helper.dart';
import 'package:friday_sa/helper/date_converter.dart';
import 'package:friday_sa/helper/price_converter.dart';
import 'package:friday_sa/helper/responsive_helper.dart';
import 'package:friday_sa/helper/route_helper.dart';
import 'package:friday_sa/util/dimensions.dart';
import 'package:friday_sa/util/images.dart';
import 'package:friday_sa/util/styles.dart';
import 'package:friday_sa/common/widgets/confirmation_dialog.dart';
import 'package:friday_sa/common/widgets/custom_image.dart';
import 'package:friday_sa/common/widgets/footer_view.dart';
import 'package:friday_sa/common/widgets/menu_drawer.dart';
import 'package:friday_sa/common/widgets/web_menu_bar.dart';
import 'package:friday_sa/features/profile/widgets/profile_button_widget.dart';
import 'package:friday_sa/features/profile/widgets/profile_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:friday_sa/features/profile/widgets/web_profile_widget.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:friday_sa/common/widgets/custom_snackbar.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();

    if (AuthHelper.isLoggedIn() &&
        Get.find<ProfileController>().userInfoModel == null) {
      Get.find<ProfileController>().getUserInfo();
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool showWalletCard =
        Get.find<SplashController>().configModel!.customerWalletStatus == 1 ||
        Get.find<SplashController>().configModel!.loyaltyPointStatus == 1;

    const Color headerDarkGreen = Color(0xFF1B8A29);
    const Color headerDarkGreen2 = Color(0xFF146C20);

    return Scaffold(
      appBar: ResponsiveHelper.isDesktop(context) ? const WebMenuBar() : null,
      endDrawer: const MenuDrawer(),
      endDrawerEnableOpenDragGesture: false,
      backgroundColor: headerDarkGreen,
      key: UniqueKey(),
      body: GetBuilder<ProfileController>(
        builder: (profileController) {
          bool isLoggedIn = AuthHelper.isLoggedIn();
          return (isLoggedIn && profileController.userInfoModel == null)
              ? const Center(child: CircularProgressIndicator())
              : SingleChildScrollView(
                  physics: const ClampingScrollPhysics(),
                  child: FooterView(
                    minHeight: isLoggedIn
                        ? ResponsiveHelper.isDesktop(context)
                              ? 0.4
                              : 0.6
                        : 0.35,
                    child: (isLoggedIn && ResponsiveHelper.isDesktop(context))
                        ? const WebProfileWidget()
                        : SizedBox(
                            width: Dimensions.webMaxWidth,
                            child: Center(
                              child: Column(
                                children: [
                                  Container(
                                    decoration: const BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [
                                          headerDarkGreen,
                                          headerDarkGreen2,
                                        ],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      ),
                                    ),
                                    child: Column(
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal:
                                                Dimensions.paddingSizeLarge,
                                            vertical:
                                                Dimensions.paddingSizeSmall,
                                          ),
                                          child: SafeArea(
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                !ResponsiveHelper.isDesktop(
                                                      context,
                                                    )
                                                    ? InkWell(
                                                        onTap: Get.back,
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              50,
                                                            ),
                                                        child: Container(
                                                          height: 36,
                                                          width: 36,
                                                          decoration:
                                                              BoxDecoration(
                                                                shape: BoxShape
                                                                    .circle,
                                                                color: Colors
                                                                    .white
                                                                    .withValues(
                                                                      alpha:
                                                                          0.2,
                                                                    ),
                                                              ),
                                                          alignment:
                                                              Alignment.center,
                                                          child: const Icon(
                                                            Icons.arrow_back,
                                                            color: Colors.white,
                                                            size: 20,
                                                          ),
                                                        ),
                                                      )
                                                    : const SizedBox(),
                                                Text(
                                                  'profile'.tr,
                                                  style: robotoBold.copyWith(
                                                    fontSize: Dimensions
                                                        .fontSizeLarge,
                                                    color: Colors.white,
                                                  ),
                                                ),
                                                const SizedBox(width: 36),
                                              ],
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            left: Dimensions
                                                .paddingSizeExtremeLarge,
                                            right: Dimensions
                                                .paddingSizeExtremeLarge,
                                            bottom: Dimensions.paddingSizeLarge,
                                          ),
                                          child: Row(
                                            children: [
                                              Container(
                                                height: 68,
                                                width: 68,
                                                decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: Colors.white,
                                                  border: Border.all(
                                                    color: Colors.white,
                                                    width: 2.5,
                                                  ),
                                                  boxShadow: [
                                                    BoxShadow(
                                                      color: Colors.black
                                                          .withValues(
                                                            alpha: 0.15,
                                                          ),
                                                      blurRadius: 8,
                                                      offset: const Offset(
                                                        0,
                                                        3,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                child: ClipOval(
                                                  child:
                                                      (profileController
                                                                  .userInfoModel
                                                                  ?.imageFullUrl !=
                                                              null &&
                                                          profileController
                                                              .userInfoModel!
                                                              .imageFullUrl!
                                                              .isNotEmpty &&
                                                          profileController
                                                              .userInfoModel!
                                                              .imageFullUrl!
                                                              .startsWith(
                                                                'http',
                                                              ))
                                                      ? CustomImage(
                                                          placeholder:
                                                              Images.guestIcon,
                                                          image: profileController
                                                              .userInfoModel!
                                                              .imageFullUrl!,
                                                          height: 68,
                                                          width: 68,
                                                          fit: BoxFit.cover,
                                                        )
                                                      : Container(
                                                          color: Colors.white,
                                                          alignment:
                                                              Alignment.center,
                                                          child: Icon(
                                                            Icons
                                                                .person_rounded,
                                                            size: 44,
                                                            color: Theme.of(
                                                              context,
                                                            ).primaryColor,
                                                          ),
                                                        ),
                                                ),
                                              ),
                                              const SizedBox(
                                                width: Dimensions
                                                    .paddingSizeDefault,
                                              ),
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      isLoggedIn
                                                          ? '${profileController.userInfoModel?.fName ?? ''} ${profileController.userInfoModel?.lName ?? ''}'
                                                          : 'guest_user'.tr,
                                                      style: robotoBold.copyWith(
                                                        fontSize: Dimensions
                                                            .fontSizeExtraLarge,
                                                        color: Colors.white,
                                                      ),
                                                    ),
                                                    const SizedBox(
                                                      height: Dimensions
                                                          .paddingSizeExtraSmall,
                                                    ),
                                                    isLoggedIn
                                                        ? Text(
                                                            '${'joined'.tr} ${DateConverter.containTAndZToUTCFormat(profileController.userInfoModel!.createdAt!)}',
                                                            style: robotoRegular
                                                                .copyWith(
                                                                  fontSize:
                                                                      Dimensions
                                                                          .fontSizeSmall,
                                                                  color: Colors
                                                                      .white
                                                                      .withValues(
                                                                        alpha:
                                                                            0.85,
                                                                      ),
                                                                ),
                                                          )
                                                        : InkWell(
                                                            onTap: () async {
                                                              if (!ResponsiveHelper.isDesktop(
                                                                context,
                                                              )) {
                                                                await Get.toNamed(
                                                                  RouteHelper.getSignInRoute(
                                                                    Get.currentRoute,
                                                                  ),
                                                                );
                                                                if (AuthHelper.isLoggedIn()) {
                                                                  profileController
                                                                      .getUserInfo();
                                                                }
                                                              } else {
                                                                Get.dialog(
                                                                  const Center(
                                                                    child: AuthDialogWidget(
                                                                      exitFromApp:
                                                                          false,
                                                                      backFromThis:
                                                                          false,
                                                                    ),
                                                                  ),
                                                                );
                                                              }
                                                            },
                                                            child: Text(
                                                              'login_to_view_all_feature'
                                                                  .tr,
                                                              style: robotoMedium.copyWith(
                                                                fontSize: Dimensions
                                                                    .fontSizeSmall,
                                                                color: Colors
                                                                    .white
                                                                    .withValues(
                                                                      alpha:
                                                                          0.9,
                                                                    ),
                                                                decoration:
                                                                    TextDecoration
                                                                        .underline,
                                                                decorationColor:
                                                                    Colors
                                                                        .white,
                                                              ),
                                                            ),
                                                          ),
                                                  ],
                                                ),
                                              ),
                                              isLoggedIn
                                                  ? InkWell(
                                                      onTap: () => Get.toNamed(
                                                        RouteHelper.getUpdateProfileRoute(),
                                                      ),
                                                      child: Container(
                                                        decoration: BoxDecoration(
                                                          shape:
                                                              BoxShape.circle,
                                                          color: Colors.white,
                                                          boxShadow: [
                                                            BoxShadow(
                                                              color: Colors
                                                                  .black
                                                                  .withValues(
                                                                    alpha: 0.12,
                                                                  ),
                                                              blurRadius: 6,
                                                              offset:
                                                                  const Offset(
                                                                    0,
                                                                    2,
                                                                  ),
                                                            ),
                                                          ],
                                                        ),
                                                        padding:
                                                            const EdgeInsets.all(
                                                              8,
                                                            ),
                                                        child: Icon(
                                                          Icons.edit_outlined,
                                                          size: 20,
                                                          color: Theme.of(
                                                            context,
                                                          ).primaryColor,
                                                        ),
                                                      ),
                                                    )
                                                  : InkWell(
                                                      onTap: () async {
                                                        if (!ResponsiveHelper.isDesktop(
                                                          context,
                                                        )) {
                                                          await Get.toNamed(
                                                            RouteHelper.getSignInRoute(
                                                              Get.currentRoute,
                                                            ),
                                                          );
                                                          if (AuthHelper.isLoggedIn()) {
                                                            profileController
                                                                .getUserInfo();
                                                          }
                                                        } else {
                                                          Get.dialog(
                                                            const Center(
                                                              child:
                                                                  AuthDialogWidget(
                                                                    exitFromApp:
                                                                        false,
                                                                    backFromThis:
                                                                        false,
                                                                  ),
                                                            ),
                                                          );
                                                        }
                                                      },
                                                      child: Container(
                                                        decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                Dimensions
                                                                    .radiusDefault,
                                                              ),
                                                          color: Colors.white,
                                                        ),
                                                        padding: const EdgeInsets.symmetric(
                                                          vertical: Dimensions
                                                              .paddingSizeSmall,
                                                          horizontal: Dimensions
                                                              .paddingSizeLarge,
                                                        ),
                                                        child: Text(
                                                          'login'.tr,
                                                          style: robotoMedium
                                                              .copyWith(
                                                                color: Theme.of(
                                                                  context,
                                                                ).primaryColor,
                                                              ),
                                                        ),
                                                      ),
                                                    ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    constraints: BoxConstraints(
                                      minHeight:
                                          MediaQuery.of(context).size.height *
                                          0.75,
                                    ),
                                    decoration: BoxDecoration(
                                      borderRadius: const BorderRadius.vertical(
                                        top: Radius.circular(
                                          Dimensions.radiusExtraLarge,
                                        ),
                                      ),
                                      color: Theme.of(context).cardColor,
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: Dimensions.paddingSizeLarge,
                                      vertical: Dimensions.paddingSizeDefault,
                                    ),
                                    child: Column(
                                      children: [
                                        const SizedBox(
                                          height: Dimensions.paddingSizeLarge,
                                        ),
                                        (showWalletCard && isLoggedIn)
                                            ? Row(
                                                children: [
                                                  Get.find<SplashController>()
                                                              .configModel!
                                                              .loyaltyPointStatus ==
                                                          1
                                                      ? Expanded(
                                                          child: ProfileCardWidget(
                                                            image: Images
                                                                .loyaltyIcon,
                                                            data:
                                                                profileController
                                                                        .userInfoModel!
                                                                        .loyaltyPoint !=
                                                                    null
                                                                ? profileController
                                                                      .userInfoModel!
                                                                      .loyaltyPoint
                                                                      .toString()
                                                                : '0',
                                                            title:
                                                                'loyalty_points'
                                                                    .tr,
                                                            onTap: () =>
                                                                Get.toNamed(
                                                                  RouteHelper.getLoyaltyRoute(),
                                                                ),
                                                          ),
                                                        )
                                                      : const SizedBox(),
                                                  SizedBox(
                                                    width:
                                                        Get.find<
                                                                  SplashController
                                                                >()
                                                                .configModel!
                                                                .loyaltyPointStatus ==
                                                            1
                                                        ? Dimensions
                                                              .paddingSizeSmall
                                                        : 0,
                                                  ),
                                                  isLoggedIn
                                                      ? Expanded(
                                                          child: ProfileCardWidget(
                                                            image: Images
                                                                .shoppingBagIcon,
                                                            data: profileController
                                                                .userInfoModel!
                                                                .orderCount
                                                                .toString(),
                                                            title: 'total_order'
                                                                .tr,
                                                            onTap: () =>
                                                                Get.toNamed(
                                                                  RouteHelper.getOrderRoute(),
                                                                ),
                                                          ),
                                                        )
                                                      : const SizedBox(),
                                                  SizedBox(
                                                    width:
                                                        Get.find<
                                                                  SplashController
                                                                >()
                                                                .configModel!
                                                                .customerWalletStatus ==
                                                            1
                                                        ? Dimensions
                                                              .paddingSizeSmall
                                                        : 0,
                                                  ),
                                                  Get.find<SplashController>()
                                                              .configModel!
                                                              .customerWalletStatus ==
                                                          1
                                                      ? Expanded(
                                                          child: ProfileCardWidget(
                                                            image: Images
                                                                .walletProfile,
                                                            data: PriceConverter.convertPrice(
                                                              profileController
                                                                  .userInfoModel!
                                                                  .walletBalance,
                                                            ),
                                                            title:
                                                                'wallet_balance'
                                                                    .tr,
                                                            onTap: () =>
                                                                Get.toNamed(
                                                                  RouteHelper.getWalletRoute(),
                                                                ),
                                                          ),
                                                        )
                                                      : const SizedBox(),
                                                ],
                                              )
                                            : const SizedBox(),

                                        const SizedBox(
                                          height: Dimensions.paddingSizeDefault,
                                        ),

                                        ProfileButtonWidget(
                                          icon: Icons.tonality_outlined,
                                          title: 'dark_mode'.tr,
                                          isButtonActive: Get.isDarkMode,
                                          onTap: () {
                                            Get.find<ThemeController>()
                                                .toggleTheme();
                                          },
                                        ),
                                        const SizedBox(
                                          height: Dimensions.paddingSizeSmall,
                                        ),

                                        isLoggedIn
                                            ? GetBuilder<AuthController>(
                                                builder: (authController) {
                                                  return ProfileButtonWidget(
                                                    icon: Icons.notifications,
                                                    title: 'notification'.tr,
                                                    isButtonActive:
                                                        authController
                                                            .notification,
                                                    onTap: () {
                                                      Get.bottomSheet(
                                                        const NotificationStatusChangeBottomSheet(),
                                                      );
                                                      // authController.setNotificationActive(!authController.notification);
                                                    },
                                                  );
                                                },
                                              )
                                            : const SizedBox(),
                                        SizedBox(
                                          height: isLoggedIn
                                              ? Dimensions.paddingSizeSmall
                                              : 0,
                                        ),

                                        isLoggedIn &&
                                                Get.find<SplashController>()
                                                    .configModel!
                                                    .centralizeLoginSetup!
                                                    .manualLoginStatus!
                                            ? ProfileButtonWidget(
                                                icon: Icons.lock,
                                                title: 'change_password'.tr,
                                                onTap: () {
                                                  Get.toNamed(
                                                    RouteHelper.getResetPasswordRoute(
                                                      phone: '',
                                                      email: '',
                                                      token: '',
                                                      page: 'password-change',
                                                    ),
                                                  );
                                                },
                                              )
                                            : const SizedBox(),
                                        SizedBox(
                                          height:
                                              isLoggedIn &&
                                                  Get.find<SplashController>()
                                                      .configModel!
                                                      .centralizeLoginSetup!
                                                      .manualLoginStatus!
                                              ? Dimensions.paddingSizeSmall
                                              : 0,
                                        ),

                                        isLoggedIn
                                            ? ProfileButtonWidget(
                                                icon: Icons.delete,
                                                title: 'delete_account'.tr,
                                                iconImage: Images.profileDelete,
                                                color: Theme.of(
                                                  context,
                                                ).colorScheme.error,
                                                onTap: () {
                                                  Get.dialog(
                                                    ConfirmationDialog(
                                                      icon: Images.support,
                                                      title:
                                                          'are_you_sure_to_delete_account'
                                                              .tr,
                                                      description:
                                                          'it_will_remove_your_all_information'
                                                              .tr,
                                                      isLogOut: true,
                                                      onYesPressed: () =>
                                                          profileController
                                                              .deleteUser(),
                                                    ),
                                                    useSafeArea: false,
                                                  );
                                                },
                                              )
                                            : const SizedBox(),
                                        SizedBox(
                                          height: isLoggedIn
                                              ? Dimensions.paddingSizeLarge
                                              : 0,
                                        ),

                                        if (kDebugMode) ...[
                                          ProfileButtonWidget(
                                            icon: Icons.key_outlined,
                                            title: 'Get Bearer Token (Debug)',
                                            onTap: () {
                                              final token =
                                                  Get.find<AuthController>()
                                                      .getUserToken();
                                              final bearerToken =
                                                  'Bearer $token====';
                                              Clipboard.setData(
                                                ClipboardData(
                                                  text: bearerToken,
                                                ),
                                              );
                                              showCustomSnackBar(
                                                'Bearer Token copied to clipboard!',
                                                isError: false,
                                              );
                                              debugPrint(
                                                'Bearer Token: $bearerToken',
                                              );
                                            },
                                          ),
                                          const SizedBox(
                                            height: Dimensions.paddingSizeSmall,
                                          ),
                                        ],

                                        // Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                                        //   Text('${'version'.tr}:', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeExtraSmall)),
                                        //   const SizedBox(width: Dimensions.paddingSizeExtraSmall),
                                        //   Text(AppConstants.appVersion.toStringAsFixed(2), style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeExtraSmall)),
                                        // ],),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                  ),
                );
        },
      ),
    );
  }
}

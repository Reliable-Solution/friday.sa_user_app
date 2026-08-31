import 'package:flutter/cupertino.dart';
import 'package:flutter/rendering.dart';
import 'package:friday_sa/common/widgets/custom_image.dart';
import 'package:friday_sa/features/banner/controllers/banner_controller.dart';
import 'package:friday_sa/features/brands/controllers/brands_controller.dart';
import 'package:friday_sa/features/home/controllers/advertisement_controller.dart';
import 'package:friday_sa/features/home/controllers/home_controller.dart';
import 'package:friday_sa/features/home/widgets/all_store_filter_widget.dart';
import 'package:friday_sa/features/home/widgets/cashback_logo_widget.dart';
import 'package:friday_sa/features/home/widgets/cashback_dialog_widget.dart';
import 'package:friday_sa/features/home/widgets/refer_bottom_sheet_widget.dart';
import 'package:friday_sa/features/item/controllers/campaign_controller.dart';
import 'package:friday_sa/features/category/controllers/category_controller.dart';
import 'package:friday_sa/features/coupon/controllers/coupon_controller.dart';
import 'package:friday_sa/features/flash_sale/controllers/flash_sale_controller.dart';
import 'package:friday_sa/features/location/controllers/location_controller.dart';
import 'package:friday_sa/features/notification/controllers/notification_controller.dart';
import 'package:friday_sa/features/item/controllers/item_controller.dart';
import 'package:friday_sa/features/store/controllers/store_controller.dart';
import 'package:friday_sa/features/splash/controllers/splash_controller.dart';
import 'package:friday_sa/features/profile/controllers/profile_controller.dart';
import 'package:friday_sa/features/address/controllers/address_controller.dart';
import 'package:friday_sa/features/home/screens/modules/food_home_screen.dart';
import 'package:friday_sa/features/home/screens/modules/grocery_home_screen.dart';
import 'package:friday_sa/features/home/screens/modules/pharmacy_home_screen.dart';
import 'package:friday_sa/features/home/screens/modules/shop_home_screen.dart';
import 'package:friday_sa/features/parcel/controllers/parcel_controller.dart';
import 'package:friday_sa/features/rental_module/home/controllers/taxi_home_controller.dart';
import 'package:friday_sa/features/rental_module/home/screens/taxi_home_screen.dart';
import 'package:friday_sa/features/rental_module/rental_cart_screen/controllers/taxi_cart_controller.dart';
import 'package:friday_sa/helper/address_helper.dart';
import 'package:friday_sa/helper/auth_helper.dart';
import 'package:friday_sa/helper/responsive_helper.dart';
import 'package:friday_sa/helper/route_helper.dart';
import 'package:friday_sa/util/app_constants.dart';
import 'package:friday_sa/util/dimensions.dart';
import 'package:friday_sa/util/styles.dart';
import 'package:friday_sa/common/widgets/item_view.dart';
import 'package:friday_sa/common/widgets/menu_drawer.dart';
import 'package:friday_sa/common/widgets/paginated_list_view.dart';
import 'package:friday_sa/common/widgets/web_menu_bar.dart';
import 'package:friday_sa/features/home/screens/web_new_home_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:friday_sa/features/home/widgets/module_view.dart';
import 'package:friday_sa/features/parcel/screens/parcel_category_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, this.isLoad = false});

  final bool isLoad;

  static Future<void> loadData(bool reload, {bool fromModule = false}) async {
    Get.find<LocationController>().syncZoneData();
    Get.find<FlashSaleController>().setEmptyFlashSale(fromModule: fromModule);
    //debugPrint('------------call from home');
    // await Get.find<CartController>().getCartDataOnline();
    if (AuthHelper.isLoggedIn()) {
      Get.find<StoreController>().getVisitAgainStoreList(
        fromModule: fromModule,
      );
    }
    if (Get.find<SplashController>().module != null &&
        !Get.find<SplashController>()
            .configModel!
            .moduleConfig!
            .module!
            .isParcel! &&
        !Get.find<SplashController>()
            .configModel!
            .moduleConfig!
            .module!
            .isTaxi!) {
      // Priority 1: Primary Above-the-Fold Content (Immediate)
      Get.find<BannerController>().getBannerList(reload);
      Get.find<CategoryController>().getCategoryList(
        reload,
        fromRecall: !reload,
      );
      Get.find<StoreController>().getPopularStoreList(
        reload,
        'all',
        true,
        fromRecall: !reload,
      );
      Get.find<StoreController>().getRecommendedStoreList(fromRecall: !reload);

      // Immediate Parallel Fetching for Blazing Fast Shimmer Completion
      Get.find<ItemController>().getPopularItemList(
        reload,
        'all',
        true,
        fromRecall: !reload,
      );
      Get.find<ItemController>().getDiscountedItemList(
        reload,
        true,
        'all',
        fromRecall: !reload,
      );
      Get.find<CampaignController>().getBasicCampaignList(reload);

      if (Get.find<SplashController>().module!.moduleType.toString() ==
          AppConstants.grocery) {
        Get.find<FlashSaleController>().getFlashSale(reload, false);
      }
      if (Get.find<SplashController>().module!.moduleType.toString() ==
          AppConstants.eCommerce) {
        Get.find<ItemController>().getFeaturedCategoriesItemList(false, false);
        Get.find<FlashSaleController>().getFlashSale(reload, false);
        Get.find<BrandsController>().getBrandList();
      }

      Future.microtask(() {
        Future.wait([
          Get.find<BannerController>().getPromotionalBannerList(reload),
          Get.find<CampaignController>().getItemCampaignList(reload),
          Get.find<StoreController>().getLatestStoreList(
            reload,
            'all',
            true,
            fromRecall: !reload,
          ),
          Get.find<StoreController>().getTopOfferStoreList(
            reload,
            true,
            fromRecall: !reload,
          ),
          Get.find<ItemController>().getReviewedItemList(
            reload,
            'all',
            true,
            fromRecall: !reload,
          ),
          Get.find<ItemController>().getRecommendedItemList(
            reload,
            'all',
            true,
            fromRecall: !reload,
          ),
          Get.find<StoreController>().getStoreList(1, reload),
          Get.find<AdvertisementController>().getAdvertisementList(),
        ]);
      });
    }
    if (AuthHelper.isLoggedIn()) {
      // Get.find<StoreController>().getVisitAgainStoreList(fromModule: fromModule);
      await Get.find<ProfileController>().getUserInfo();
      Get.find<NotificationController>().getNotificationList(reload);
      Get.find<CouponController>().getCouponList();
    }
    Get.find<SplashController>().getModules();
    if (Get.find<SplashController>().module == null &&
        Get.find<SplashController>().configModel!.module == null) {
      Get.find<BannerController>().getFeaturedBanner();
      Get.find<StoreController>().getFeaturedStoreList();
      if (AuthHelper.isLoggedIn()) {
        Get.find<AddressController>().getAddressList();
      }
    }
    if (Get.find<SplashController>().module != null &&
        Get.find<SplashController>()
            .configModel!
            .moduleConfig!
            .module!
            .isParcel!) {
      Get.find<ParcelController>().getParcelCategoryList();
    }
    if (Get.find<SplashController>().module != null &&
        Get.find<SplashController>().module!.moduleType.toString() ==
            AppConstants.pharmacy) {
      Get.find<ItemController>().getBasicMedicine(reload, false);
      Get.find<StoreController>().getFeaturedStoreList();
      await Get.find<ItemController>().getCommonConditions(false);
      if (Get.find<ItemController>().commonConditions!.isNotEmpty) {
        Get.find<ItemController>().getConditionsWiseItem(
          Get.find<ItemController>().commonConditions![0].id!,
          false,
        );
      }
    }
  }

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();
  bool searchBgShow = false;
  final GlobalKey _headerKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      HomeScreen.loadData(widget.isLoad).then((value) {
        Get.find<SplashController>().getReferBottomSheetStatus();

        if ((Get.find<ProfileController>().userInfoModel?.isValidForDiscount ??
                false) &&
            Get.find<SplashController>().showReferBottomSheet) {
          _showReferBottomSheet();
        }
      });
    });

    if (!ResponsiveHelper.isWeb()) {
      Get.find<LocationController>().getZone(
        AddressHelper.getUserAddressFromSharedPref()!.latitude,
        AddressHelper.getUserAddressFromSharedPref()!.longitude,
        false,
        updateInAddress: true,
      );
    }

    _scrollController.addListener(() {
      if (_scrollController.position.userScrollDirection ==
          ScrollDirection.reverse) {
        if (Get.find<HomeController>().showFavButton) {
          Get.find<HomeController>().changeFavVisibility();
          Future.delayed(const Duration(milliseconds: 800), () {
            if (!Get.find<HomeController>().showFavButton) {
              Get.find<HomeController>().changeFavVisibility();
            }
          });
        }
      } else {
        if (!Get.find<HomeController>().showFavButton) {
          Get.find<HomeController>().changeFavVisibility();
        }
      }
    });
  }

  @override
  void dispose() {
    super.dispose();
    _scrollController.dispose();
  }

  void _showReferBottomSheet() {
    ResponsiveHelper.isDesktop(context)
        ? Get.dialog(
            Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                  Dimensions.radiusExtraLarge,
                ),
              ),
              insetPadding: const EdgeInsets.all(22),
              clipBehavior: Clip.antiAliasWithSaveLayer,
              child: const ReferBottomSheetWidget(),
            ),
            useSafeArea: false,
          ).then(
            (value) =>
                Get.find<SplashController>().saveReferBottomSheetStatus(false),
          )
        : showModalBottomSheet(
            isScrollControlled: true,
            useRootNavigator: true,
            context: Get.context!,
            backgroundColor: Colors.white,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(Dimensions.radiusExtraLarge),
                topRight: Radius.circular(Dimensions.radiusExtraLarge),
              ),
            ),
            builder: (context) {
              return ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.of(context).size.height * 0.8,
                ),
                child: const ReferBottomSheetWidget(),
              );
            },
          ).then(
            (value) =>
                Get.find<SplashController>().saveReferBottomSheetStatus(false),
          );
  }

  Future<void> loadTaxiApis() async {
    await Get.find<TaxiHomeController>().getTaxiBannerList(true);
    await Get.find<TaxiHomeController>().getTopRatedCarList(1, true);
    if (AuthHelper.isLoggedIn()) {
      await Get.find<AddressController>().getAddressList();
      await Get.find<TaxiHomeController>().getTaxiCouponList(true);
      await Get.find<TaxiCartController>().getCarCartList();
    }
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SplashController>(
      builder: (splashController) {
        bool showMobileModule =
            !ResponsiveHelper.isDesktop(context) &&
            splashController.module == null &&
            splashController.configModel?.module == null;
        // bool isParcel = splashController.module != null && splashController.configModel!.moduleConfig!.module!.isParcel!;
        bool isParcel =
            splashController.module != null &&
            splashController.module!.moduleType.toString() ==
                AppConstants.parcel;
        bool isPharmacy =
            splashController.module != null &&
            splashController.module!.moduleType.toString() ==
                AppConstants.pharmacy;
        bool isFood =
            splashController.module != null &&
            splashController.module!.moduleType.toString() == AppConstants.food;
        bool isShop =
            splashController.module != null &&
            splashController.module!.moduleType.toString() ==
                AppConstants.eCommerce;
        bool isGrocery =
            splashController.module != null &&
            splashController.module!.moduleType.toString() ==
                AppConstants.grocery;
        bool isTaxi =
            splashController.module != null &&
            splashController.module!.moduleType.toString() == AppConstants.taxi;
        debugPrint(
          'object bool $isGrocery $isTaxi $isParcel $isPharmacy $isFood $isShop $showMobileModule',
        );
        return GetBuilder<HomeController>(
          builder: (homeController) {
            return Scaffold(
              appBar: ResponsiveHelper.isDesktop(context)
                  ? const WebMenuBar()
                  : null,
              endDrawer: const MenuDrawer(),
              endDrawerEnableOpenDragGesture: false,
              backgroundColor: Theme.of(context).colorScheme.surface,
              body: isParcel
                  ? const ParcelCategoryScreen()
                  : RefreshIndicator(
                      onRefresh: () async {
                        splashController.setRefreshing(true);
                        await Get.find<SplashController>().getConfigData();
                        if (Get.find<SplashController>().module != null &&
                            !isTaxi) {
                          await Get.find<LocationController>().syncZoneData();
                          await Get.find<BannerController>().getBannerList(
                            true,
                          );
                          if (isGrocery) {
                            await Get.find<FlashSaleController>().getFlashSale(
                              true,
                              true,
                            );
                          }
                          await Get.find<BannerController>()
                              .getPromotionalBannerList(true);
                          await Get.find<ItemController>()
                              .getDiscountedItemList(true, false, 'all');
                          await Get.find<CategoryController>().getCategoryList(
                            true,
                          );
                          await Get.find<StoreController>().getPopularStoreList(
                            true,
                            'all',
                            false,
                          );
                          await Get.find<CampaignController>()
                              .getItemCampaignList(true);
                          Get.find<CampaignController>().getBasicCampaignList(
                            true,
                          );
                          await Get.find<ItemController>().getPopularItemList(
                            true,
                            'all',
                            false,
                          );
                          await Get.find<StoreController>().getLatestStoreList(
                            true,
                            'all',
                            false,
                          );
                          await Get.find<StoreController>()
                              .getTopOfferStoreList(true, false);
                          await Get.find<ItemController>().getReviewedItemList(
                            true,
                            'all',
                            false,
                          );
                          await Get.find<StoreController>().getStoreList(
                            1,
                            true,
                          );
                          Get.find<AdvertisementController>()
                              .getAdvertisementList();
                          if (AuthHelper.isLoggedIn()) {
                            await Get.find<ProfileController>().getUserInfo();
                            await Get.find<NotificationController>()
                                .getNotificationList(true);
                            Get.find<CouponController>().getCouponList();
                            await Get.find<StoreController>()
                                .getVisitAgainStoreList(fromModule: true);
                          }
                          if (isPharmacy) {
                            Get.find<ItemController>().getBasicMedicine(
                              true,
                              true,
                            );
                            Get.find<ItemController>().getCommonConditions(
                              true,
                            );
                          }
                          if (isShop) {
                            await Get.find<FlashSaleController>().getFlashSale(
                              true,
                              true,
                            );
                            Get.find<ItemController>()
                                .getFeaturedCategoriesItemList(true, true);
                            Get.find<BrandsController>().getBrandList();
                          }
                        } else if (isTaxi) {
                          await loadTaxiApis();
                        } else {
                          await Get.find<BannerController>()
                              .getFeaturedBanner();
                          await Get.find<SplashController>().getModules();
                          if (AuthHelper.isLoggedIn()) {
                            await Get.find<AddressController>()
                                .getAddressList();
                          }
                          await Get.find<StoreController>()
                              .getFeaturedStoreList();
                        }
                        splashController.setRefreshing(false);
                      },
                      child: ResponsiveHelper.isDesktop(context)
                          ? WebNewHomeScreen(
                              scrollController: _scrollController,
                            )
                          : CustomScrollView(
                              controller: _scrollController,
                              physics: const AlwaysScrollableScrollPhysics(),
                              slivers: [
                                /// App Bar
                                SliverAppBar(
                                  pinned: true,
                                  elevation: 0,
                                  toolbarHeight: 44,
                                  automaticallyImplyLeading: false,
                                  surfaceTintColor: Theme.of(
                                    context,
                                  ).colorScheme.surface,
                                  backgroundColor:
                                      ResponsiveHelper.isDesktop(context)
                                      ? Colors.transparent
                                      : Theme.of(context).colorScheme.surface,
                                  title: Center(
                                    child: Container(
                                      width: Dimensions.webMaxWidth,
                                      height: 42,
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.surface,
                                      child: Row(
                                        children: [
                                          if (splashController.module != null &&
                                              splashController
                                                      .configModel
                                                      ?.module ==
                                                  null &&
                                              splashController.moduleList !=
                                                  null &&
                                              splashController
                                                      .moduleList
                                                      ?.length !=
                                                  1) ...[
                                            InkWell(
                                              onTap: () {
                                                splashController.removeModule();
                                                Get.find<StoreController>()
                                                    .resetStoreData();
                                              },
                                              borderRadius:
                                                  BorderRadius.circular(
                                                    Dimensions.radiusDefault,
                                                  ),
                                              child: Container(
                                                padding: const EdgeInsets.all(
                                                  4.5,
                                                ),
                                                decoration: const BoxDecoration(
                                                  boxShadow: [
                                                    BoxShadow(
                                                      spreadRadius: -2,
                                                      blurRadius: 02,
                                                    ),
                                                  ],
                                                  color: Colors.white,
                                                  shape: BoxShape.circle,
                                                ),
                                                child: Icon(
                                                  Icons.arrow_back,
                                                  size: 18,
                                                  color: Theme.of(
                                                    context,
                                                  ).textTheme.bodyLarge!.color,
                                                ),
                                              ),
                                            ),
                                            const SizedBox(
                                              width: Dimensions
                                                  .paddingSizeExtraSmall,
                                            ),
                                          ],
                                          Expanded(
                                            child: InkWell(
                                              onTap: () =>
                                                  Get.find<LocationController>()
                                                      .navigateToLocationScreen(
                                                        'home',
                                                      ),
                                              child: Padding(
                                                padding: EdgeInsets.symmetric(
                                                  vertical: 2,
                                                  horizontal:
                                                      ResponsiveHelper.isDesktop(
                                                        context,
                                                      )
                                                      ? Dimensions
                                                            .paddingSizeSmall
                                                      : 0,
                                                ),
                                                child: GetBuilder<LocationController>(
                                                  builder: (locationController) {
                                                    return Column(
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Row(
                                                          children: [
                                                            Icon(
                                                              Icons.location_on,
                                                              color: Theme.of(
                                                                context,
                                                              ).primaryColor,
                                                              size: 16,
                                                            ),
                                                            const SizedBox(
                                                              width: 3,
                                                            ),
                                                            Text(
                                                              (AuthHelper.isLoggedIn() &&
                                                                      AddressHelper.getUserAddressFromSharedPref() !=
                                                                          null &&
                                                                      AddressHelper.getUserAddressFromSharedPref()!
                                                                              .addressType !=
                                                                          null)
                                                                  ? AddressHelper.getUserAddressFromSharedPref()!
                                                                        .addressType!
                                                                        .tr
                                                                  : 'your_location'
                                                                        .tr,
                                                              style: robotoBold.copyWith(
                                                                color:
                                                                    Theme.of(
                                                                          context,
                                                                        )
                                                                        .textTheme
                                                                        .bodyLarge
                                                                        ?.color,
                                                                fontSize: 13.5,
                                                              ),
                                                              maxLines: 1,
                                                              overflow:
                                                                  TextOverflow
                                                                      .ellipsis,
                                                            ),
                                                            const SizedBox(
                                                              width: 2,
                                                            ),
                                                            Icon(
                                                              Icons
                                                                  .keyboard_arrow_down_rounded,
                                                              color: Theme.of(
                                                                context,
                                                              ).primaryColor,
                                                              size: 16,
                                                            ),
                                                          ],
                                                        ),
                                                        Text(
                                                          AddressHelper.getUserAddressFromSharedPref()
                                                                  ?.address ??
                                                              '',
                                                          style: robotoRegular
                                                              .copyWith(
                                                                color: Colors
                                                                    .grey
                                                                    .shade600,
                                                                fontSize: 10,
                                                              ),
                                                          maxLines: 1,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                        ),
                                                      ],
                                                    );
                                                  },
                                                ),
                                              ),
                                            ),
                                          ),
                                          const SizedBox(
                                            width: Dimensions
                                                .paddingSizeExtraSmall,
                                          ),
                                          InkWell(
                                            child: GetBuilder<NotificationController>(
                                              builder: (notificationController) {
                                                return Stack(
                                                  children: [
                                                    Icon(
                                                      CupertinoIcons.bell,
                                                      size: 22,
                                                      color: Theme.of(context)
                                                          .textTheme
                                                          .bodyLarge!
                                                          .color,
                                                    ),
                                                    notificationController
                                                            .hasNotification
                                                        ? Positioned(
                                                            top: 0,
                                                            right: 0,
                                                            child: Container(
                                                              height: 8,
                                                              width: 8,
                                                              decoration: BoxDecoration(
                                                                color: Theme.of(
                                                                  context,
                                                                ).primaryColor,
                                                                shape: BoxShape
                                                                    .circle,
                                                                border: Border.all(
                                                                  width: 1,
                                                                  color: Theme.of(
                                                                    context,
                                                                  ).cardColor,
                                                                ),
                                                              ),
                                                            ),
                                                          )
                                                        : const SizedBox(),
                                                  ],
                                                );
                                              },
                                            ),
                                            onTap: () => Get.toNamed(
                                              RouteHelper.getNotificationRoute(),
                                            ),
                                          ),
                                          if (splashController.module != null &&
                                              splashController
                                                      .configModel
                                                      ?.module ==
                                                  null &&
                                              splashController.moduleList !=
                                                  null &&
                                              splashController
                                                      .moduleList
                                                      ?.length !=
                                                  1) ...[
                                            const SizedBox(width: 8),
                                            InkWell(
                                              onTap: () {
                                                splashController
                                                    .removeModule();
                                                Get.find<StoreController>()
                                                    .resetStoreData();
                                              },
                                              child: Container(
                                                height: 30,
                                                width: 30,
                                                padding: const EdgeInsets.all(3.5),
                                                decoration: BoxDecoration(
                                                  color: Theme.of(context)
                                                      .cardColor,
                                                  shape: BoxShape.circle,
                                                  boxShadow: [
                                                    BoxShadow(
                                                      color: Colors.black
                                                          .withValues(alpha: 0.08),
                                                      blurRadius: 4,
                                                      offset: const Offset(0, 1),
                                                    ),
                                                  ],
                                                ),
                                                child: ClipOval(
                                                  child: CustomImage(
                                                    image: splashController
                                                            .module
                                                            ?.iconFullUrl ??
                                                        '',
                                                    fit: BoxFit.contain,
                                                    height: 23,
                                                    width: 23,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ],
                                      ),
                                    ),
                                  ),
                                  actions: const [SizedBox()],
                                ),

                                /// Search Button
                                !showMobileModule && !isTaxi
                                    ? SliverPersistentHeader(
                                        pinned: true,
                                        delegate: SliverDelegate(
                                          height: 40,
                                          callback: (val) {},
                                          child: Center(
                                            child: Container(
                                              height: 42,
                                              width: Dimensions.webMaxWidth,
                                              color: Theme.of(
                                                context,
                                              ).colorScheme.surface,
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: Dimensions
                                                        .paddingSizeSmall,
                                                  ),
                                              child: InkWell(
                                                onTap: () => Get.toNamed(
                                                  RouteHelper.getSearchRoute(),
                                                ),
                                                child: Container(
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        horizontal: Dimensions
                                                            .paddingSizeSmall,
                                                      ),
                                                  margin:
                                                      const EdgeInsets.symmetric(
                                                        vertical: 2,
                                                      ),
                                                  decoration: BoxDecoration(
                                                    color: Theme.of(
                                                      context,
                                                    ).cardColor,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          Dimensions
                                                              .radiusExtraLarge,
                                                        ),
                                                    boxShadow: [
                                                      BoxShadow(
                                                        color: Colors.black
                                                            .withValues(
                                                              alpha: 0.05,
                                                            ),
                                                        blurRadius: 8,
                                                        spreadRadius: 0,
                                                        offset: const Offset(
                                                          0,
                                                          3,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  child: Row(
                                                    children: [
                                                      const SizedBox(width: 2),
                                                      Icon(
                                                        CupertinoIcons.search,
                                                        size: 18,
                                                        color: Theme.of(
                                                          context,
                                                        ).primaryColor,
                                                      ),
                                                      const SizedBox(width: 8),
                                                      Expanded(
                                                        child: Text(
                                                          'search_item_or_store'
                                                              .tr,
                                                          style: robotoRegular
                                                              .copyWith(
                                                                fontSize: 12,
                                                                color: Theme.of(
                                                                  context,
                                                                ).hintColor,
                                                              ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      )
                                    : const SliverToBoxAdapter(),

                                SliverToBoxAdapter(
                                  child: Center(
                                    child: SizedBox(
                                      width: Dimensions.webMaxWidth,
                                      child: !showMobileModule
                                          ? Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                isGrocery
                                                    ? const GroceryHomeScreen()
                                                    : isPharmacy
                                                    ? const PharmacyHomeScreen()
                                                    : isFood
                                                    ? const FoodHomeScreen()
                                                    : isShop
                                                    ? const ShopHomeScreen()
                                                    : isTaxi
                                                    ? const TaxiHomeScreen()
                                                    : const SizedBox(),
                                              ],
                                            )
                                          : ModuleView(
                                              splashController:
                                                  splashController,
                                            ),
                                    ),
                                  ),
                                ),

                                !showMobileModule && !isTaxi
                                    ? SliverPersistentHeader(
                                        key: _headerKey,
                                        pinned: true,
                                        delegate: SliverDelegate(
                                          height: 66,
                                          callback: (val) {
                                            searchBgShow = val;
                                          },
                                          child: const AllStoreFilterWidget(),
                                        ),
                                      )
                                    : const SliverToBoxAdapter(),

                                SliverToBoxAdapter(
                                  child: !showMobileModule && !isTaxi
                                      ? Center(
                                          child: GetBuilder<StoreController>(
                                            builder: (storeController) {
                                              return Padding(
                                                padding: EdgeInsets.only(
                                                  top: 0,
                                                  bottom:
                                                      ResponsiveHelper.isDesktop(
                                                        context,
                                                      )
                                                      ? 0
                                                      : 75,
                                                ),
                                                child: PaginatedListView(
                                                  scrollController:
                                                      _scrollController,
                                                  totalSize: storeController
                                                      .storeModel
                                                      ?.totalSize,
                                                  offset: storeController
                                                      .storeModel
                                                      ?.offset,
                                                  onPaginate:
                                                      (int? offset) async =>
                                                          storeController
                                                              .getStoreList(
                                                                offset!,
                                                                false,
                                                              ),
                                                  itemView: ItemsView(
                                                    isStore: true,
                                                    items: null,
                                                    isFoodOrGrocery:
                                                        isFood || isGrocery,
                                                    stores: storeController
                                                        .storeModel
                                                        ?.stores,
                                                    padding: EdgeInsets.symmetric(
                                                      horizontal:
                                                          ResponsiveHelper.isDesktop(
                                                            context,
                                                          )
                                                          ? Dimensions
                                                                .paddingSizeExtraSmall
                                                          : Dimensions
                                                                .paddingSizeSmall,
                                                      vertical: Dimensions
                                                          .paddingSizeExtraSmall,
                                                    ),
                                                  ),
                                                ),
                                              );
                                            },
                                          ),
                                        )
                                      : const SizedBox(),
                                ),
                              ],
                            ),
                    ),
              floatingActionButton:
                  AuthHelper.isLoggedIn() &&
                      homeController.cashBackOfferList != null &&
                      homeController.cashBackOfferList!.isNotEmpty
                  ? homeController.showFavButton
                        ? Padding(
                            padding: EdgeInsets.only(
                              bottom: 50.0,
                              right: ResponsiveHelper.isDesktop(context)
                                  ? 50
                                  : 0,
                            ),
                            child: InkWell(
                              onTap: () =>
                                  Get.dialog(const CashBackDialogWidget()),
                              child: const CashBackLogoWidget(),
                            ),
                          )
                        : null
                  : null,
            );
          },
        );
      },
    );
  }
}

class SliverDelegate extends SliverPersistentHeaderDelegate {
  SliverDelegate({required this.child, this.height = 50, this.callback});

  Widget child;
  double height;
  Function(bool isPinned)? callback;
  bool isPinned = false;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    isPinned = shrinkOffset == maxExtent /*|| shrinkOffset < maxExtent*/;
    callback!(isPinned);
    return child;
  }

  @override
  double get maxExtent => height;

  @override
  double get minExtent => height;

  @override
  bool shouldRebuild(SliverDelegate oldDelegate) {
    return oldDelegate.maxExtent != height ||
        oldDelegate.minExtent != height ||
        child != oldDelegate.child;
  }
}

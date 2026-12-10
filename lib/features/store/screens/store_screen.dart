import 'package:flutter/rendering.dart';
import 'package:friday_sa/features/cart/controllers/cart_controller.dart';
import 'package:friday_sa/features/category/controllers/category_controller.dart';
import 'package:friday_sa/features/item/controllers/item_controller.dart';
import 'package:friday_sa/features/favourite/controllers/favourite_controller.dart';

import 'package:friday_sa/features/store/controllers/store_controller.dart';
import 'package:friday_sa/features/splash/controllers/splash_controller.dart';

import 'package:friday_sa/features/category/domain/models/category_model.dart';
import 'package:friday_sa/features/item/domain/models/item_model.dart';
import 'package:friday_sa/features/store/domain/models/store_model.dart';
import 'package:friday_sa/features/store/widgets/cat_sub_widget.dart';
import 'package:friday_sa/helper/auth_helper.dart';
import 'package:friday_sa/helper/date_converter.dart';
import 'package:friday_sa/helper/price_converter.dart';
import 'package:friday_sa/helper/responsive_helper.dart';
import 'package:friday_sa/helper/route_helper.dart';
import 'package:friday_sa/util/dimensions.dart';
import 'package:friday_sa/util/images.dart';
import 'package:friday_sa/util/styles.dart';
import 'package:friday_sa/common/widgets/custom_button.dart';
import 'package:friday_sa/common/widgets/custom_image.dart';
import 'package:friday_sa/common/widgets/custom_snackbar.dart';
import 'package:friday_sa/common/widgets/footer_view.dart';
import 'package:friday_sa/common/widgets/item_view.dart';
import 'package:friday_sa/common/widgets/item_widget.dart';
import 'package:friday_sa/common/widgets/menu_drawer.dart';
import 'package:friday_sa/common/widgets/paginated_list_view.dart';
import 'package:friday_sa/common/widgets/veg_filter_widget.dart';
import 'package:friday_sa/common/widgets/web_item_view.dart';
import 'package:friday_sa/common/widgets/web_item_widget.dart';
import 'package:friday_sa/common/widgets/web_menu_bar.dart';

import 'package:friday_sa/features/search/widgets/custom_check_box_widget.dart';

import 'package:friday_sa/features/home/widgets/views/special_offer_view.dart';
import 'package:friday_sa/features/store/widgets/store_banner_widget.dart';
import 'package:friday_sa/features/store/widgets/store_description_view_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:friday_sa/features/store/widgets/store_details_screen_shimmer_widget.dart';

import '../widgets/bottom_cart_widget.dart';

class StoreScreen extends StatefulWidget {
  const StoreScreen({
    super.key,
    required this.store,
    required this.fromModule,
    this.slug = '',
  });
  final Store? store;
  final bool fromModule;
  final String slug;

  @override
  State<StoreScreen> createState() => _StoreScreenState();
}

class _StoreScreenState extends State<StoreScreen> {
  final ScrollController scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    Get.find<StoreController>().mainScrollController = scrollController;

    Get.find<StoreController>().clearStoreDetailData(newStore: widget.store);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      initDataCall();
    });

    scrollController.addListener(() {
      if (scrollController.position.userScrollDirection ==
          ScrollDirection.reverse) {
        if (Get.find<StoreController>().showFavButton) {
          Get.find<StoreController>().changeFavVisibility();
          Get.find<StoreController>().hideAnimation();
        }
      } else {
        if (!Get.find<StoreController>().showFavButton) {
          Get.find<StoreController>().changeFavVisibility();
          Get.find<StoreController>().showButtonAnimation();
        }
      }
    });
  }

  @override
  void dispose() {
    super.dispose();
    scrollController.dispose();
    Get.find<StoreController>().clearStoreDetailData();
  }

  Future<void> initDataCall({bool isRefresh = false}) async {
    final storeController = Get.find<StoreController>();
    int? currentCategoryId;
    int? currentSubCategoryId;

    if (isRefresh &&
        storeController.categoryList.isNotEmpty &&
        storeController.categoryIndex >= 0 &&
        storeController.categoryIndex < storeController.categoryList.length) {
      currentCategoryId = storeController.categoryList[storeController.categoryIndex].id;
      if (storeController.subCategoryList.isNotEmpty &&
          storeController.subCategoryIndex >= 0 &&
          storeController.subCategoryIndex < storeController.subCategoryList.length) {
        currentSubCategoryId = storeController.subCategoryList[storeController.subCategoryIndex].id;
      }
    }

    if (storeController.isSearching) {
      storeController.changeSearchStatus(isUpdate: false);
    }

    if (widget.store != null &&
        widget.store!.open != null &&
        (widget.store!.open == 0 || widget.store!.active == false)) {
      Future.delayed(Duration.zero, () {
        Get.back();
        showCustomSnackBar('this_store_is_closed_now'.tr);
      });
      return;
    }

    Get.find<StoreController>().hideAnimation();
    Get.find<CategoryController>().mainScrollController = scrollController;

    int? storeId = widget.store?.id;

    // Parallel Fetching: Store Details, Categories, Banners & Recommended Items simultaneously
    List<Future> futures = [];

    print("🏬 [STORE SCREEN] 🚀 initDataCall started for storeId: $storeId (name: ${widget.store?.name})");

    futures.add(
      Get.find<StoreController>().getStoreDetails(
        widget.store ?? Store(id: widget.store?.id),
        widget.fromModule,
        slug: widget.slug,
      ).then((loadedStore) async {
        print("🏬 [STORE SCREEN] ✅ getStoreDetails finished: ${loadedStore?.name} (open: ${loadedStore?.open}, active: ${loadedStore?.active})");
        if (loadedStore != null &&
            (loadedStore.open == 0 || loadedStore.active == false)) {
          Get.back();
          showCustomSnackBar('this_store_is_closed_now'.tr);
          return;
        }
        Get.find<StoreController>().showButtonAnimation();

        int? currentStoreId = loadedStore?.id ?? storeId;
        if (currentStoreId != null && currentStoreId > 0) {
          await Get.find<CategoryController>()
              .getStoreCategoryList(true, storeId: currentStoreId.toString());
          storeController.setCategoryList();

          int restoreIndex = 0;
          if (isRefresh && currentCategoryId != null && storeController.categoryList.isNotEmpty) {
            int foundIndex = storeController.categoryList.indexWhere((cat) => cat.id == currentCategoryId);
            if (foundIndex != -1) {
              restoreIndex = foundIndex;
            }
          }

          storeController.setCategoryIndex(restoreIndex, animate: false);

          if (isRefresh && currentSubCategoryId != null && storeController.subCategoryList.isNotEmpty) {
            int foundSubIndex = storeController.subCategoryList.indexWhere((sub) => sub.id == currentSubCategoryId);
            if (foundSubIndex > 0) {
              storeController.setSubCategoryIndex(foundSubIndex);
            }
          }

          if (storeController.categoryList.isEmpty) {
            storeController.getStoreItemList(
              currentStoreId,
              1,
              'all',
              false,
            );
          }
        }
      }),
    );

    if (storeId != null && storeId > 0) {
      futures.add(
        Get.find<StoreController>().getStoreBannerList(storeId),
      );

      futures.add(
        Get.find<StoreController>().getRestaurantRecommendedItemList(
          storeId,
          false,
        ),
      );
    }

    await Future.wait(futures);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ResponsiveHelper.isDesktop(context) ? const WebMenuBar() : null,
      endDrawer: const MenuDrawer(),
      endDrawerEnableOpenDragGesture: false,
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: GetBuilder<StoreController>(
        builder: (storeController) {
          return GetBuilder<CategoryController>(
            builder: (categoryController) {
              Store? store;
              if (storeController.store != null &&
                  storeController.store!.name != null) {
                store = storeController.store;
                if (store != null && widget.store != null) {
                  if (widget.store!.distance != null && widget.store!.distance! > 0) {
                    store.distance = widget.store!.distance;
                  }
                  if (widget.store!.selfDeliverySystem != null) {
                    store.selfDeliverySystem = widget.store!.selfDeliverySystem;
                  }
                  if (widget.store!.deliveryCharges != null) {
                    store.deliveryCharges = widget.store!.deliveryCharges;
                  }
                  if (widget.store!.freeDelivery != null) {
                    store.freeDelivery = widget.store!.freeDelivery;
                  }
                  if (widget.store!.minimumShippingCharge != null && widget.store!.minimumShippingCharge! > 0) {
                    store.minimumShippingCharge = widget.store!.minimumShippingCharge;
                  }
                  if (widget.store!.maximumShippingCharge != null && widget.store!.maximumShippingCharge! > 0) {
                    store.maximumShippingCharge = widget.store!.maximumShippingCharge;
                  }
                  if (widget.store!.perKmShippingCharge != null && widget.store!.perKmShippingCharge! > 0) {
                    store.perKmShippingCharge = widget.store!.perKmShippingCharge;
                  }
                  if (widget.store!.zoneId != null) {
                    store.zoneId = widget.store!.zoneId;
                  }
                  if (widget.store!.moduleId != null) {
                    store.moduleId = widget.store!.moduleId;
                  }
                }
              }
              return (storeController.store != null &&
                      storeController.store!.name != null)
                  ? Stack(
                      children: [
                        RefreshIndicator(
                          onRefresh: () async {
                            await initDataCall(isRefresh: true);
                          },
                          child: CustomScrollView(
                            physics: const AlwaysScrollableScrollPhysics(),
                            controller: scrollController,
                            slivers: [
                              if (!ResponsiveHelper.isDesktop(context))
                                SliverAppBar(
                                  pinned: true,
                                  floating: false,
                                  elevation: 0,
                                  scrolledUnderElevation: 0,
                                  shadowColor: Colors.transparent,
                                  surfaceTintColor: Colors.transparent,
                                  backgroundColor: Theme.of(context).cardColor,
                                  shape: const Border(),
                                  automaticallyImplyLeading: false,
                                  actions: const [SizedBox()],
                                  toolbarHeight: 52,
                                  titleSpacing: 0,
                                  flexibleSpace: Container(
                                    color: Theme.of(context).cardColor,
                                  ),
                                  title: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                           MainAxisAlignment.spaceBetween,
                                      children: [
                                        // Back Button
                                        ClipOval(
                                          child: Material(
                                            color: Colors.transparent,
                                            child: InkWell(
                                              customBorder: const CircleBorder(),
                                              onTap: () => Get.back(),
                                              child: Container(
                                                height: 36,
                                                width: 36,
                                                decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: Theme.of(context).primaryColor,
                                                ),
                                                alignment: Alignment.center,
                                                child: const Icon(
                                                  Icons.arrow_back,
                                                  color: Colors.white,
                                                  size: 20,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        // Heart Button (Wishlist)
                                        GetBuilder<FavouriteController>(
                                          builder: (favouriteController) {
                                            bool isWished =
                                                store?.id != null &&
                                                favouriteController
                                                    .wishStoreIdList
                                                    .contains(store!.id);
                                            final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
                                            return GestureDetector(
                                              behavior: HitTestBehavior.opaque,
                                              onTap: () {
                                                 if (store?.id != null) {
                                                   if (AuthHelper.isLoggedIn()) {
                                                     isWished
                                                         ? favouriteController
                                                               .removeFromFavouriteList(
                                                                 store!.id,
                                                                 true,
                                                               )
                                                         : favouriteController
                                                               .addToFavouriteList(
                                                                 null,
                                                                 store!.id,
                                                                 true,
                                                               );
                                                   } else {
                                                     showCustomSnackBar(
                                                       'you_are_not_logged_in'.tr,
                                                     );
                                                   }
                                                 }
                                               },
                                               child: Padding(
                                                 padding: const EdgeInsets.all(6.0),
                                                 child: Icon(
                                                   isWished
                                                       ? Icons.favorite
                                                       : Icons.favorite_border,
                                                   color: isWished
                                                       ? Theme.of(context).primaryColor
                                                       : (isDarkMode ? Colors.white : Colors.black87),
                                                   size: 24,
                                                 ),
                                               ),
                                             );
                                          },
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              if (ResponsiveHelper.isDesktop(context))
                                SliverToBoxAdapter(
                                  child: Container(
                                    color: const Color(0xFF171A29),
                                    padding: const EdgeInsets.all(
                                      Dimensions.paddingSizeLarge,
                                    ),
                                    alignment: Alignment.center,
                                    child: Center(
                                      child: SizedBox(
                                        width: Dimensions.webMaxWidth,
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal:
                                                Dimensions.paddingSizeSmall,
                                          ),
                                          child: Row(
                                            children: [
                                              Expanded(
                                                child: ClipRRect(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                        Dimensions
                                                            .radiusDefault,
                                                      ),
                                                  child: Stack(
                                                    children: [
                                                      CustomImage(
                                                        fit: BoxFit.fill,
                                                        alignment:
                                                            Alignment.center,
                                                        height: 240,
                                                        width: 590,
                                                        image:
                                                            store
                                                                ?.coverPhotoFullUrl ??
                                                            '',
                                                      ),
                                                      store?.discount != null
                                                          ? Positioned(
                                                              bottom: 0,
                                                              left: 0,
                                                              right: 0,
                                                              child: Container(
                                                                width: double
                                                                    .infinity,
                                                                decoration: BoxDecoration(
                                                                  color: Theme.of(
                                                                    context,
                                                                  ).primaryColor,
                                                                ),
                                                                padding:
                                                                    const EdgeInsets.all(
                                                                      Dimensions
                                                                          .paddingSizeExtraSmall,
                                                                    ),
                                                                child: Text(
                                                                  '${store?.discount!.discountType == 'percent' ? '${store?.discount!.discount}% ${'off'.tr}' : '${PriceConverter.convertPrice(store?.discount!.discount)} ${'off'.tr}'} '
                                                                  '${'on_all_products'.tr}, ${'after_minimum_purchase'.tr} ${PriceConverter.convertPrice(store?.discount!.minPurchase)},'
                                                                  ' ${'daily_time'.tr}: ${DateConverter.convertTimeToTime(store!.discount!.startTime!)} '
                                                                  '- ${DateConverter.convertTimeToTime(store.discount!.endTime!)}',
                                                                  style: robotoMedium.copyWith(
                                                                    fontSize:
                                                                        Dimensions
                                                                            .fontSizeSmall,
                                                                    color: Colors
                                                                        .black,
                                                                  ),
                                                                  textAlign:
                                                                      TextAlign
                                                                          .center,
                                                                  maxLines: 2,
                                                                  overflow:
                                                                      TextOverflow
                                                                          .ellipsis,
                                                                ),
                                                              ),
                                                            )
                                                          : const SizedBox(),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                              const SizedBox(
                                                width:
                                                    Dimensions.paddingSizeLarge,
                                              ),
                                              Expanded(
                                                child:
                                                    StoreDescriptionViewWidget(
                                                      store: store,
                                                    ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),

                              if (!ResponsiveHelper.isDesktop(context))
                                SliverToBoxAdapter(
                                  child: Container(
                                    color: Theme.of(context).cardColor,
                                    padding: EdgeInsets.zero,
                                    child: Column(
                                      children: [
                                        // Cover Image with rounded corners + Full-width StoreDescriptionViewWidget
                                        Stack(
                                          clipBehavior: Clip.none,
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 16,
                                                  ),
                                              child: ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(16),
                                                child: CustomImage(
                                                  fit: BoxFit.cover,
                                                  image:
                                                      '${store!.coverPhotoFullUrl}',
                                                  width: double.infinity,
                                                  height: 135,
                                                ),
                                              ),
                                            ),
                                            Column(
                                              children: [
                                                const SizedBox(height: 90),
                                                StoreDescriptionViewWidget(
                                                  store: store,
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),

                              if (ResponsiveHelper.isDesktop(context) &&
                                  storeController.recommendedItemModel !=
                                      null &&
                                  storeController.recommendedItemModel!.items !=
                                      null &&
                                  storeController
                                      .recommendedItemModel!
                                      .items!
                                      .isNotEmpty)
                                SliverToBoxAdapter(
                                  child: Container(
                                    color: Theme.of(
                                      context,
                                    ).primaryColor.withValues(alpha: 0.10),
                                    child: Center(
                                      child: SizedBox(
                                        width: Dimensions.webMaxWidth,
                                        height:
                                            ResponsiveHelper.isDesktop(context)
                                            ? 325
                                            : 125,
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            const SizedBox(
                                              height:
                                                  Dimensions.paddingSizeSmall,
                                            ),
                                            Text(
                                              'recommended_for_you'.tr,
                                              style: robotoMedium.copyWith(
                                                fontSize:
                                                    Dimensions.fontSizeLarge,
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                            const SizedBox(
                                              height: Dimensions
                                                  .paddingSizeExtraSmall,
                                            ),
                                            Text(
                                              'here_is_what_you_might_like'.tr,
                                              style: robotoRegular.copyWith(
                                                fontSize:
                                                    Dimensions.fontSizeSmall,
                                                color: Theme.of(
                                                  context,
                                                ).disabledColor,
                                              ),
                                            ),
                                            const SizedBox(
                                              height: Dimensions
                                                  .paddingSizeExtraSmall,
                                            ),
                                            SizedBox(
                                              height: 250,
                                              child: ListView.builder(
                                                shrinkWrap: true,
                                                scrollDirection:
                                                    Axis.horizontal,
                                                itemCount: storeController
                                                    .recommendedItemModel!
                                                    .items!
                                                    .length,
                                                physics:
                                                    const BouncingScrollPhysics(),
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      vertical: Dimensions
                                                          .paddingSizeExtraSmall,
                                                    ),
                                                itemBuilder: (context, index) {
                                                  return Container(
                                                    width: 225,
                                                    padding: const EdgeInsets.only(
                                                      right: Dimensions
                                                          .paddingSizeSmall,
                                                      left: Dimensions
                                                          .paddingSizeExtraSmall,
                                                    ),
                                                    margin:
                                                        const EdgeInsets.only(
                                                          right: Dimensions
                                                              .paddingSizeSmall,
                                                        ),
                                                    child: WebItemWidget(
                                                      isStore: false,
                                                      item: storeController
                                                          .recommendedItemModel!
                                                          .items![index],
                                                      store: null,
                                                      index: index,
                                                      length: null,
                                                      isCampaign: false,
                                                      inStore: true,
                                                    ),
                                                  );
                                                },
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),

                              ///web view..
                              ResponsiveHelper.isDesktop(context)
                                  ? SliverToBoxAdapter(
                                      child: FooterView(
                                        child: SizedBox(
                                          width: Dimensions.webMaxWidth,
                                          child: Padding(
                                            padding: const EdgeInsets.only(
                                              top: Dimensions.paddingSizeSmall,
                                            ),
                                            child: Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: [
                                                SizedBox(
                                                  width: 175,
                                                  child: Row(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Expanded(
                                                        child: ListView.builder(
                                                          shrinkWrap: true,
                                                          scrollDirection:
                                                              Axis.vertical,
                                                          itemCount:
                                                              storeController
                                                                  .categoryList
                                                                  .length,
                                                          padding:
                                                              const EdgeInsets.only(
                                                                left: Dimensions
                                                                    .paddingSizeSmall,
                                                              ),
                                                          physics:
                                                              const NeverScrollableScrollPhysics(),
                                                          itemBuilder: (context, index) {
                                                            return InkWell(
                                                              onTap: () {
                                                                storeController.setCategoryIndex(
                                                                  index,
                                                                  itemSearching:
                                                                      storeController
                                                                          .isSearching,
                                                                );
                                                              },
                                                              child: Padding(
                                                                padding: const EdgeInsets.only(
                                                                  bottom: Dimensions
                                                                      .paddingSizeSmall,
                                                                ),
                                                                child: Container(
                                                                  padding: const EdgeInsets.symmetric(
                                                                    horizontal:
                                                                        Dimensions
                                                                            .paddingSizeSmall,
                                                                    vertical:
                                                                        Dimensions
                                                                            .paddingSizeExtraSmall,
                                                                  ),
                                                                  decoration: BoxDecoration(
                                                                    gradient: LinearGradient(
                                                                      begin: Alignment
                                                                          .bottomRight,
                                                                      end: Alignment
                                                                          .topLeft,
                                                                      colors: <Color>[
                                                                        index ==
                                                                                storeController.categoryIndex
                                                                            ? Theme.of(
                                                                                context,
                                                                              ).primaryColor.withValues(
                                                                                alpha: 0.50,
                                                                              )
                                                                            : Colors.transparent,
                                                                        index ==
                                                                                storeController.categoryIndex
                                                                            ? Theme.of(
                                                                                context,
                                                                              ).cardColor
                                                                            : Colors.transparent,
                                                                      ],
                                                                    ),
                                                                  ),
                                                                  child: Column(
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .center,
                                                                    crossAxisAlignment:
                                                                        CrossAxisAlignment
                                                                            .start,
                                                                    children: [
                                                                      Text(
                                                                        storeController
                                                                            .categoryList[index]
                                                                            .name!,
                                                                        maxLines:
                                                                            1,
                                                                        overflow:
                                                                            TextOverflow.ellipsis,
                                                                        style:
                                                                            index ==
                                                                                storeController.categoryIndex
                                                                            ? robotoMedium.copyWith(
                                                                                fontSize: Dimensions.fontSizeSmall,
                                                                                color: Theme.of(
                                                                                  context,
                                                                                ).primaryColor,
                                                                              )
                                                                            : robotoRegular.copyWith(
                                                                                fontSize: Dimensions.fontSizeSmall,
                                                                              ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ),
                                                              ),
                                                            );
                                                          },
                                                        ),
                                                      ),
                                                      Container(
                                                        height:
                                                            storeController
                                                                .categoryList
                                                                .length *
                                                            50,
                                                        width: 1,
                                                        color: Theme.of(context)
                                                            .disabledColor
                                                            .withValues(
                                                              alpha: 0.5,
                                                            ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                const SizedBox(
                                                  width: Dimensions
                                                      .paddingSizeLarge,
                                                ),
                                                Expanded(
                                                  child: Column(
                                                    children: [
                                                      Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .end,
                                                        children: [
                                                          Container(
                                                            padding:
                                                                const EdgeInsets.all(
                                                                  Dimensions
                                                                      .paddingSizeExtraSmall,
                                                                ),
                                                            height: 45,
                                                            width: 430,
                                                            decoration: BoxDecoration(
                                                              borderRadius:
                                                                  BorderRadius.circular(
                                                                    Dimensions
                                                                        .radiusDefault,
                                                                  ),
                                                              color: Theme.of(
                                                                context,
                                                              ).cardColor,
                                                              border: Border.all(
                                                                color:
                                                                    Theme.of(
                                                                      context,
                                                                    ).primaryColor.withValues(
                                                                      alpha:
                                                                          0.40,
                                                                    ),
                                                              ),
                                                            ),
                                                            child: Row(
                                                              children: [
                                                                Expanded(
                                                                  child: TextField(
                                                                    controller:
                                                                        _searchController,
                                                                    textInputAction:
                                                                        TextInputAction
                                                                            .search,
                                                                    decoration: InputDecoration(
                                                                      contentPadding: const EdgeInsets.symmetric(
                                                                        horizontal:
                                                                            0,
                                                                        vertical:
                                                                            0,
                                                                      ),
                                                                      hintText:
                                                                          'search_for_items'
                                                                              .tr,
                                                                      hintStyle: robotoRegular.copyWith(
                                                                        fontSize:
                                                                            Dimensions.fontSizeSmall,
                                                                        color: Theme.of(
                                                                          context,
                                                                        ).disabledColor,
                                                                      ),
                                                                      border: OutlineInputBorder(
                                                                        borderRadius: BorderRadius.circular(
                                                                          Dimensions
                                                                              .radiusSmall,
                                                                        ),
                                                                        borderSide:
                                                                            BorderSide.none,
                                                                      ),
                                                                      filled:
                                                                          true,
                                                                      fillColor: Theme.of(
                                                                        context,
                                                                      ).cardColor,
                                                                      isDense:
                                                                          true,
                                                                      prefixIcon: Icon(
                                                                        Icons
                                                                            .search,
                                                                        color:
                                                                            Theme.of(
                                                                              context,
                                                                            ).primaryColor.withValues(
                                                                              alpha: 0.50,
                                                                            ),
                                                                      ),
                                                                    ),
                                                                    onSubmitted:
                                                                        (
                                                                          String?
                                                                          value,
                                                                        ) {
                                                                          if (value!
                                                                              .isNotEmpty) {
                                                                            Get.find<
                                                                                  StoreController
                                                                                >()
                                                                                .getStoreSearchItemList(
                                                                                  _searchController.text.trim(),
                                                                                  widget.store!.id.toString(),
                                                                                  1,
                                                                                  storeController.type,
                                                                                );
                                                                          }
                                                                        },
                                                                    onChanged:
                                                                        (
                                                                          String?
                                                                          value,
                                                                        ) {},
                                                                  ),
                                                                ),
                                                                const SizedBox(
                                                                  width: Dimensions
                                                                      .paddingSizeSmall,
                                                                ),
                                                                !storeController
                                                                        .isSearching
                                                                    ? CustomButton(
                                                                        radius:
                                                                            Dimensions.radiusSmall,
                                                                        height:
                                                                            40,
                                                                        width:
                                                                            74,
                                                                        buttonText:
                                                                            'search'.tr,
                                                                        isBold:
                                                                            false,
                                                                        fontSize:
                                                                            Dimensions.fontSizeSmall,
                                                                        onPressed: () {
                                                                          storeController.getStoreSearchItemList(
                                                                            _searchController.text.trim(),
                                                                            widget.store!.id.toString(),
                                                                            1,
                                                                            storeController.type,
                                                                          );
                                                                        },
                                                                      )
                                                                    : InkWell(
                                                                        onTap: () {
                                                                          _searchController.text =
                                                                              '';
                                                                          storeController
                                                                              .initSearchData();
                                                                          storeController
                                                                              .changeSearchStatus();
                                                                        },
                                                                        child: Container(
                                                                          decoration: BoxDecoration(
                                                                            color: Theme.of(
                                                                              context,
                                                                            ).primaryColor,
                                                                            borderRadius: BorderRadius.circular(
                                                                              Dimensions.radiusSmall,
                                                                            ),
                                                                          ),
                                                                          padding: const EdgeInsets.symmetric(
                                                                            vertical:
                                                                                3,
                                                                            horizontal:
                                                                                Dimensions.paddingSizeSmall,
                                                                          ),
                                                                          child: const Icon(
                                                                            Icons.clear,
                                                                            color:
                                                                                Colors.white,
                                                                          ),
                                                                        ),
                                                                      ),
                                                              ],
                                                            ),
                                                          ),
                                                          const SizedBox(
                                                            width: Dimensions
                                                                .paddingSizeSmall,
                                                          ),
                                                          (Get.find<
                                                                        SplashController
                                                                      >()
                                                                      .configModel!
                                                                      .moduleConfig!
                                                                      .module!
                                                                      .vegNonVeg! &&
                                                                  Get.find<
                                                                        SplashController
                                                                      >()
                                                                      .configModel!
                                                                      .toggleVegNonVeg!)
                                                              ? SizedBox(
                                                                  width: 300,
                                                                  height: 30,
                                                                  child: ListView.builder(
                                                                    shrinkWrap:
                                                                        true,
                                                                    scrollDirection:
                                                                        Axis.horizontal,
                                                                    itemCount:
                                                                        Get.find<
                                                                              ItemController
                                                                            >()
                                                                            .itemTypeList
                                                                            .length,
                                                                    padding: const EdgeInsets.only(
                                                                      left: Dimensions
                                                                          .paddingSizeSmall,
                                                                    ),
                                                                    physics:
                                                                        const NeverScrollableScrollPhysics(),
                                                                    itemBuilder:
                                                                        (
                                                                          context,
                                                                          index,
                                                                        ) {
                                                                          return Padding(
                                                                            padding: const EdgeInsets.only(
                                                                              right: Dimensions.paddingSizeSmall,
                                                                            ),
                                                                            child: CustomCheckBoxWidget(
                                                                              title:
                                                                                  Get.find<
                                                                                        ItemController
                                                                                      >()
                                                                                      .itemTypeList[index]
                                                                                      .tr,
                                                                              value:
                                                                                  storeController.type ==
                                                                                  Get.find<
                                                                                        ItemController
                                                                                      >()
                                                                                      .itemTypeList[index],
                                                                              onClick: () {
                                                                                if (storeController.isSearching) {
                                                                                  storeController.getStoreSearchItemList(
                                                                                    storeController.searchText,
                                                                                    widget.store!.id.toString(),
                                                                                    1,
                                                                                    Get.find<
                                                                                          ItemController
                                                                                        >()
                                                                                        .itemTypeList[index],
                                                                                  );
                                                                                } else {
                                                                                  storeController.getStoreItemList(
                                                                                    storeController.store!.id,
                                                                                    1,
                                                                                    Get.find<
                                                                                          ItemController
                                                                                        >()
                                                                                        .itemTypeList[index],
                                                                                    true,
                                                                                  );
                                                                                }
                                                                              },
                                                                            ),
                                                                          );
                                                                        },
                                                                  ),
                                                                )
                                                              : const SizedBox(),
                                                        ],
                                                      ),
                                                      const SizedBox(
                                                        height: Dimensions
                                                            .paddingSizeSmall,
                                                      ),
                                                      PaginatedListView(
                                                        scrollController:
                                                            scrollController,
                                                        onPaginate: (int? offset) {
                                                          if (storeController
                                                              .isSearching) {
                                                            storeController
                                                                .getStoreSearchItemList(
                                                                  storeController
                                                                      .searchText,
                                                                  widget
                                                                      .store!
                                                                      .id
                                                                      .toString(),
                                                                  offset!,
                                                                  storeController
                                                                      .type,
                                                                );
                                                          } else {
                                                            storeController
                                                                .getStoreItemList(
                                                                  widget
                                                                          .store!
                                                                          .id ??
                                                                      storeController
                                                                          .store!
                                                                          .id,
                                                                  offset!,
                                                                  storeController
                                                                      .type,
                                                                  false,
                                                                );
                                                          }
                                                        },
                                                        totalSize:
                                                            storeController
                                                                .isSearching
                                                            ? storeController
                                                                  .storeSearchItemModel
                                                                  ?.totalSize
                                                            : storeController
                                                                  .storeItemModel
                                                                  ?.totalSize,
                                                        offset:
                                                            storeController
                                                                .isSearching
                                                            ? storeController
                                                                  .storeSearchItemModel
                                                                  ?.offset
                                                            : storeController
                                                                  .storeItemModel
                                                                  ?.offset,
                                                        itemView: WebItemsView(
                                                          isStore: false,
                                                          stores: null,
                                                          fromStore: true,
                                                          items:
                                                              storeController
                                                                  .isSearching
                                                              ? storeController
                                                                    .storeSearchItemModel
                                                                    ?.items
                                                              : (storeController
                                                                        .categoryList
                                                                        .isNotEmpty &&
                                                                    storeController
                                                                            .storeItemModel !=
                                                                        null)
                                                              ? storeController
                                                                    .storeItemModel!
                                                                    .items
                                                              : null,
                                                          inStorePage: true,
                                                          padding: const EdgeInsets.symmetric(
                                                            horizontal: Dimensions
                                                                .paddingSizeSmall,
                                                            vertical: Dimensions
                                                                .paddingSizeSmall,
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    )
                                  : const SliverToBoxAdapter(child: SizedBox()),

                              ///mobile view..
                              ResponsiveHelper.isDesktop(context)
                                  ? const SliverToBoxAdapter(child: SizedBox())
                                  : (store?.announcementActive ?? false) ||
                                        (storeController.storeBanners != null &&
                                            storeController
                                                .storeBanners!
                                                .isNotEmpty) ||
                                        (storeController.recommendedItemModel !=
                                                null &&
                                            storeController
                                                .recommendedItemModel!
                                                .items != null &&
                                            storeController
                                                .recommendedItemModel!
                                                .items!
                                                .isNotEmpty) ||
                                        (Get.find<ItemController>()
                                                    .discountedItemList !=
                                                null &&
                                            Get.find<ItemController>()
                                                .discountedItemList!
                                                .any(
                                                  (item) =>
                                                      item.storeId ==
                                                          store?.id ||
                                                      (item.storeName != null &&
                                                          store?.name != null &&
                                                          item.storeName!
                                                                  .toLowerCase()
                                                                  .trim() ==
                                                              store!.name!
                                                                  .toLowerCase()
                                                                  .trim()),
                                                ))
                                  ? SliverToBoxAdapter(
                                      child: Center(
                                        child: Container(
                                          width: Dimensions.webMaxWidth,
                                          padding: const EdgeInsets.all(
                                            Dimensions.paddingSizeExtraSmall,
                                          ),
                                          color: Theme.of(context).cardColor,
                                          child: Column(
                                            children: [
                                              store?.announcementActive ?? false
                                                  ? Container(
                                                      decoration: BoxDecoration(
                                                        color: Theme.of(context)
                                                            .primaryColor
                                                            .withValues(
                                                              alpha: 0.05,
                                                            ),
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              Dimensions
                                                                  .radiusDefault,
                                                            ),
                                                        border: Border.all(
                                                          color:
                                                              Theme.of(context)
                                                                  .primaryColor
                                                                  .withValues(
                                                                    alpha: 0.2,
                                                                  ),
                                                        ),
                                                      ),
                                                      padding:
                                                          const EdgeInsets.all(
                                                            Dimensions
                                                                .paddingSizeSmall,
                                                          ),
                                                      margin: const EdgeInsets.only(
                                                        top: Dimensions
                                                            .paddingSizeExtraSmall,
                                                      ),
                                                      child: Row(
                                                        children: [
                                                          Image.asset(
                                                            Images.announcement,
                                                            height: 20,
                                                            width: 20,
                                                          ),
                                                          const SizedBox(
                                                            width: Dimensions
                                                                .paddingSizeSmall,
                                                          ),
                                                          Flexible(
                                                            child: Text(
                                                              store?.announcementMessage ??
                                                                  '',
                                                              style: robotoRegular
                                                                  .copyWith(
                                                                    fontSize:
                                                                        Dimensions
                                                                            .fontSizeSmall,
                                                                  ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    )
                                                  : const SizedBox(),
                                              StoreBannerWidget(
                                                storeController:
                                                    storeController,
                                              ),
                                              const SizedBox(height: 2),
                                              SpecialOfferView(
                                                isFood: false,
                                                isShop: false,
                                                storeId: store?.id,
                                                storeName: store?.name,
                                              ),
                                              const SizedBox(height: 2),
                                              (!ResponsiveHelper.isDesktop(
                                                        context,
                                                      ) &&
                                                      storeController
                                                              .recommendedItemModel !=
                                                          null &&
                                                      storeController
                                                              .recommendedItemModel!
                                                              .items !=
                                                          null &&
                                                      storeController
                                                          .recommendedItemModel!
                                                          .items!
                                                          .isNotEmpty)
                                                  ? Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                          'recommended_for_you'
                                                              .tr,
                                                          style: robotoMedium,
                                                        ),
                                                        const SizedBox(
                                                          height: Dimensions
                                                              .paddingSizeExtraSmall,
                                                        ),
                                                        SizedBox(
                                                          height:
                                                              ResponsiveHelper.isDesktop(
                                                                context,
                                                              )
                                                              ? 150
                                                              : 106,
                                                          child: ListView.builder(
                                                            scrollDirection:
                                                                Axis.horizontal,
                                                            itemCount:
                                                                storeController
                                                                    .recommendedItemModel!
                                                                    .items!
                                                                    .length,
                                                            physics:
                                                                const BouncingScrollPhysics(),
                                                            itemBuilder: (context, index) {
                                                              return Padding(
                                                                padding:
                                                                    ResponsiveHelper.isDesktop(
                                                                      context,
                                                                    )
                                                                    ? const EdgeInsets.symmetric(
                                                                        vertical:
                                                                            20,
                                                                      )
                                                                    : EdgeInsets
                                                                          .zero,
                                                                child: Container(
                                                                  width:
                                                                      ResponsiveHelper.isDesktop(
                                                                        context,
                                                                      )
                                                                      ? 500
                                                                      : 300,
                                                                  padding: const EdgeInsets.only(
                                                                    right: Dimensions
                                                                        .paddingSizeSmall,
                                                                    left: Dimensions
                                                                        .paddingSizeExtraSmall,
                                                                  ),
                                                                  margin:
                                                                      const EdgeInsets.only(
                                                                        top: 0,
                                                                      ),
                                                                  child: ItemWidget(
                                                                    isStore:
                                                                        false,
                                                                    item: storeController
                                                                        .recommendedItemModel!
                                                                        .items![index],
                                                                    store: null,
                                                                    index:
                                                                        index,
                                                                    length:
                                                                        null,
                                                                    isCampaign:
                                                                        false,
                                                                    inStore:
                                                                        true,
                                                                    imageHeight:
                                                                        85,
                                                                    imageWidth:
                                                                        85,
                                                                  ),
                                                                ),
                                                              );
                                                            },
                                                          ),
                                                        ),
                                                      ],
                                                    )
                                                  : const SizedBox(),
                                            ],
                                          ),
                                        ),
                                      ),
                                    )
                                  : const SliverToBoxAdapter(child: SizedBox()),

                              SliverPersistentHeader(
                                pinned: true,
                                delegate: StoreHeaderDelegate(
                                  height: storeController.categoryList.isEmpty
                                      ? 55
                                      : (!storeController.isSubCatLoad &&
                                              storeController
                                                  .subCategoryList
                                                  .isEmpty
                                          ? 120
                                          : 152),
                                  child: Center(
                                    child: Container(
                                      width: Dimensions.webMaxWidth,
                                      decoration: BoxDecoration(
                                        color: Theme.of(context).cardColor,
                                      ),
                                      padding: const EdgeInsets.only(
                                        top: 0,
                                        bottom: 2.0,
                                      ),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: Dimensions
                                                        .paddingSizeSmall,
                                                  ),
                                              child: Row(
                                                children: [
                                                  Expanded(
                                                    child: Text(
                                                      'all_products'.tr,
                                                      style: robotoBold.copyWith(
                                                        fontSize: Dimensions
                                                            .fontSizeDefault,
                                                      ),
                                                    ),
                                                  ),
                                                  const Expanded(
                                                    child: SizedBox(),
                                                  ),
                                                  if (!ResponsiveHelper.isDesktop(
                                                    context,
                                                  ))
                                                    InkWell(
                                                      onTap: () => Get.toNamed(
                                                        RouteHelper.getSearchStoreItemRoute(
                                                          store!.id,
                                                        ),
                                                      ),
                                                      child: Container(
                                                        decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                Dimensions
                                                                    .radiusDefault,
                                                              ),
                                                          color:
                                                              Theme.of(context)
                                                                  .primaryColor
                                                                  .withValues(
                                                                    alpha: 0.1,
                                                                  ),
                                                        ),
                                                        padding:
                                                            const EdgeInsets.all(
                                                              Dimensions
                                                                  .paddingSizeExtraSmall,
                                                            ),
                                                        child: Icon(
                                                          Icons.search,
                                                          size: 28,
                                                          color: Theme.of(
                                                            context,
                                                          ).primaryColor,
                                                        ),
                                                      ),
                                                    ),
                                                  storeController
                                                          .type
                                                          .isNotEmpty
                                                      ? VegFilterWidget(
                                                          type: storeController
                                                              .type,
                                                          onSelected: (String type) {
                                                            storeController
                                                                .getStoreItemList(
                                                                  storeController
                                                                      .store!
                                                                      .id,
                                                                  1,
                                                                  type,
                                                                  true,
                                                                );
                                                          },
                                                        )
                                                      : const SizedBox(),
                                                ],
                                              ),
                                            ),
                                            if (storeController
                                                    .categoryList
                                                    .isNotEmpty ||
                                                storeController.isSubCatLoad ||
                                                storeController
                                                    .subCategoryList
                                                    .isNotEmpty) ...[
                                              const SizedBox(height: 4),
                                              const CatSubCategoryWidget(),
                                            ],
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),

                              ResponsiveHelper.isDesktop(context)
                                  ? const SliverToBoxAdapter(child: SizedBox())
                                  : SliverToBoxAdapter(
                                      child: Container(
                                        width: Dimensions.webMaxWidth,
                                        decoration: BoxDecoration(
                                          color: Theme.of(
                                            context,
                                          ).colorScheme.surface,
                                        ),
                                        child: PaginatedListView(
                                          scrollController: scrollController,
                                          onPaginate: (int? offset) =>
                                              storeController.getStoreItemList(
                                                widget.store!.id ??
                                                    storeController.store!.id,
                                                offset!,
                                                storeController.type,
                                                false,
                                              ),
                                          totalSize: storeController
                                              .storeItemModel
                                              ?.totalSize,
                                          offset: storeController
                                              .storeItemModel
                                              ?.offset,
                                          itemView: ItemsView(
                                            isStore: false,
                                            stores: null,
                                            items:
                                                (storeController
                                                        .storeItemModel !=
                                                    null)
                                                ? storeController
                                                      .storeItemModel!
                                                      .items
                                                : null,
                                            inStorePage: true,
                                            padding: const EdgeInsets.only(
                                              left: Dimensions.paddingSizeSmall,
                                              right:
                                                  Dimensions.paddingSizeSmall,
                                              top: 4,
                                              bottom: 20,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                            ],
                          ),
                        ),
                      ],
                    )
                  : const StoreDetailsScreenShimmerWidget();
            },
          );
        },
      ),
      /*floatingActionButton: GetBuilder<StoreController>(
        builder: (storeController) {
          return Visibility(
            visible:
                storeController.showFavButton &&
                Get.find<SplashController>()
                    .configModel!
                    .moduleConfig!
                    .module!
                    .orderAttachment! &&
                (storeController.store != null &&
                    storeController.store!.prescriptionOrder!) &&
                Get.find<SplashController>().configModel!.prescriptionStatus! &&
                AuthHelper.isLoggedIn(),
            child: Container(
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                boxShadow: [
                  BoxShadow(
                    color: Theme.of(
                      context,
                    ).primaryColor.withValues(alpha: 0.5),
                    blurRadius: 10,
                    offset: const Offset(2, 2),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 800),
                    width: storeController.currentState == true
                        ? 0
                        : ResponsiveHelper.isDesktop(context)
                        ? 180
                        : 150,
                    height: 30,
                    curve: Curves.linear,
                    child: Center(
                      child: Text(
                        'prescription_order'.tr,
                        textAlign: TextAlign.center,
                        style: robotoMedium.copyWith(
                          color: Theme.of(context).primaryColor,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                  // const CircleAvatar(radius: 12),
                  InkWell(
                    onTap: () => Get.toNamed(
                      RouteHelper.getCheckoutRoute(
                        'prescription',
                        storeId: storeController.store!.id,
                      ),
                      arguments: CheckoutScreen(
                        fromCart: false,
                        cartList: null,
                        storeId: storeController.store!.id,
                      ),
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Theme.of(context).primaryColor,
                        borderRadius: BorderRadius.circular(
                          Dimensions.radiusSmall,
                        ),
                      ),
                      padding: const EdgeInsets.all(
                        Dimensions.paddingSizeSmall,
                      ),
                      child: Image.asset(
                        Images.prescriptionIcon,
                        height: 25,
                        width: 25,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),*/
      bottomNavigationBar: GetBuilder<CartController>(
        builder: (cartController) {
          return cartController.cartList.isNotEmpty &&
                  !ResponsiveHelper.isDesktop(context)
              ? const BottomCartWidget()
              : const SizedBox();
        },
      ),
    );
  }
}

class StoreHeaderDelegate extends SliverPersistentHeaderDelegate {
  StoreHeaderDelegate({
    required this.child,
    this.height = 110,
  });

  final Widget child;
  final double height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      color: Theme.of(context).cardColor,
      child: child,
    );
  }

  @override
  double get maxExtent => height;

  @override
  double get minExtent => height;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
    if (oldDelegate is! StoreHeaderDelegate) return true;
    return oldDelegate.height != height || oldDelegate.child != child;
  }
}

class CategoryProduct {
  CategoryProduct(this.category, this.products);
  CategoryModel category;
  List<Item> products;
}

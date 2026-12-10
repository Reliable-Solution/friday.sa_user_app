import 'package:flutter/foundation.dart';
import 'package:friday_sa/common/widgets/footer_view.dart';
import 'package:friday_sa/features/category/controllers/category_controller.dart';
import 'package:friday_sa/features/splash/controllers/splash_controller.dart';
import 'package:friday_sa/features/item/domain/models/item_model.dart';
import 'package:friday_sa/features/store/domain/models/store_model.dart';
import 'package:friday_sa/helper/responsive_helper.dart';
import 'package:friday_sa/helper/route_helper.dart';
import 'package:friday_sa/util/dimensions.dart';
import 'package:friday_sa/util/styles.dart';
import 'package:friday_sa/common/widgets/cart_widget.dart';
import 'package:friday_sa/common/widgets/item_view.dart';
import 'package:friday_sa/common/widgets/menu_drawer.dart';
import 'package:friday_sa/common/widgets/veg_filter_widget.dart';
import 'package:friday_sa/common/widgets/web_menu_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CategoryItemScreen extends StatefulWidget {
  const CategoryItemScreen({
    super.key,
    required this.categoryID,
    required this.categoryName,
    this.storeID,
  });
  final String? categoryID;
  final String categoryName;
  final String? storeID;

  @override
  CategoryItemScreenState createState() => CategoryItemScreenState();
}

class CategoryItemScreenState extends State<CategoryItemScreen>
    with TickerProviderStateMixin {
  final ScrollController scrollController = ScrollController();
  final ScrollController storeScrollController = ScrollController();
  TabController? _tabController;
  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();

    _tabController = TabController(length: 2, initialIndex: 0, vsync: this);
    Get.find<CategoryController>().mainScrollController = scrollController;
    Get.find<CategoryController>().getSubCategoryList(
      widget.categoryID,
      storeId: widget.storeID,
    );

    Get.find<CategoryController>().getCategoryStoreList(
      widget.categoryID,
      1,
      Get.find<CategoryController>().type,
      false,
    );

    scrollController.addListener(() {
      if (scrollController.position.pixels ==
              scrollController.position.maxScrollExtent &&
          Get.find<CategoryController>().categoryItemList != null &&
          !Get.find<CategoryController>().isLoading) {
        int pageSize = (Get.find<CategoryController>().pageSize! / 10).ceil();
        if (Get.find<CategoryController>().itemOffset < pageSize) {
          if (kDebugMode) {
            debugPrint('end of the page');
          }
          Get.find<CategoryController>().showBottomLoader();
          Get.find<CategoryController>().getCategoryItemList(
            (Get.find<CategoryController>().subCategoryIndex != -1 && Get.find<CategoryController>().subCategoryList != null && Get.find<CategoryController>().subCategoryList!.isNotEmpty)
                ? Get.find<CategoryController>()
                      .subCategoryList![Get.find<CategoryController>()
                          .subCategoryIndex]
                      .id
                      .toString()
                : widget.categoryID,
            Get.find<CategoryController>().itemOffset + 1,
            Get.find<CategoryController>().type,
            false,
          );
        }
      }
    });
    storeScrollController.addListener(() {
      if (storeScrollController.position.pixels ==
              storeScrollController.position.maxScrollExtent &&
          Get.find<CategoryController>().categoryStoreList != null &&
          !Get.find<CategoryController>().isLoading) {
        int pageSize = (Get.find<CategoryController>().restPageSize! / 10)
            .ceil();
        if (Get.find<CategoryController>().storeOffset < pageSize) {
          if (kDebugMode) {
            debugPrint('end of the page');
          }
          Get.find<CategoryController>().showBottomLoader();
          Get.find<CategoryController>().getCategoryStoreList(
            (Get.find<CategoryController>().subCategoryIndex != -1 && Get.find<CategoryController>().subCategoryList != null && Get.find<CategoryController>().subCategoryList!.isNotEmpty)
                ? Get.find<CategoryController>()
                      .subCategoryList![Get.find<CategoryController>()
                          .subCategoryIndex]
                      .id
                      .toString()
                : widget.categoryID,
            Get.find<CategoryController>().storeOffset + 1,
            Get.find<CategoryController>().type,
            false,
          );
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CategoryController>(
      builder: (catController) {
        List<Item>? item;
        List<Store>? stores;
        if (catController.isSearching
            ? catController.searchItemList != null
            : catController.categoryItemList != null) {
          item = [];
          if (catController.isSearching) {
            item.addAll(catController.searchItemList!);
          } else {
            item.addAll(catController.categoryItemList!);
          }
        }
        if (catController.isSearching
            ? catController.searchStoreList != null
            : catController.categoryStoreList != null) {
          stores = [];
          if (catController.isSearching) {
            stores.addAll(catController.searchStoreList!);
          } else {
            stores.addAll(catController.categoryStoreList!);
          }
        }

        return PopScope(
          canPop: true,
          onPopInvokedWithResult: (didPop, result) async {
            if (catController.isSearching) {
              catController.toggleSearch();
            } else {
              return;
            }
          },
          child: Scaffold(
            appBar: (ResponsiveHelper.isDesktop(context)
                ? const WebMenuBar()
                : AppBar(
                    backgroundColor: Theme.of(context).cardColor,
                    surfaceTintColor: Theme.of(context).cardColor,
                    shadowColor: Theme.of(
                      context,
                    ).disabledColor.withValues(alpha: 0.5),
                    elevation: 2,
                    title: catController.isSearching
                        ? SizedBox(
                            height: 45,
                            child: TextField(
                              autofocus: true,
                              textInputAction: TextInputAction.search,
                              decoration: InputDecoration(
                                hintText: 'search'.tr,
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(
                                    Dimensions.radiusDefault,
                                  ),
                                  borderSide: BorderSide(
                                    color: Theme.of(context).disabledColor,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(
                                    Dimensions.radiusDefault,
                                  ),
                                  borderSide: BorderSide(
                                    color: Theme.of(context).disabledColor,
                                  ),
                                ),
                                suffixIcon: IconButton(
                                  onPressed: () => catController.toggleSearch(),
                                  icon: Icon(
                                    catController.isSearching
                                        ? Icons.close_sharp
                                        : Icons.search,
                                    color: Theme.of(context).disabledColor,
                                  ),
                                ),
                              ),
                              style: robotoRegular.copyWith(
                                fontSize: Dimensions.fontSizeLarge,
                              ),
                              onSubmitted: (String query) {
                                catController.searchData(
                                  query,
                                  (catController.subCategoryIndex != -1 && catController.subCategoryList != null && catController.subCategoryList!.isNotEmpty)
                                  ? catController.subCategoryList![catController.subCategoryIndex].id.toString()
                                  : widget.categoryID,
                                  catController.type,
                                );
                              },
                            ),
                          )
                        : Text(
                            widget.categoryName,
                            style: robotoRegular.copyWith(
                              fontSize: Dimensions.fontSizeLarge,
                              color: Theme.of(
                                context,
                              ).textTheme.bodyLarge!.color,
                            ),
                          ),
                    centerTitle: false,
                    leading: Center(
                      child: InkWell(
                        onTap: () {
                          if (catController.isSearching) {
                            catController.toggleSearch();
                          } else {
                            Get.back();
                          }
                        },
                        borderRadius: BorderRadius.circular(50),
                        child: Container(
                          height: 34,
                          width: 34,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Theme.of(context).primaryColor,
                            boxShadow: [
                              BoxShadow(
                                color: Theme.of(context).primaryColor.withValues(alpha: 0.3),
                                blurRadius: 4,
                                offset: const Offset(0, 1.5),
                              ),
                            ],
                          ),
                          alignment: Alignment.center,
                          child: const Icon(
                            Icons.arrow_back,
                            color: Colors.white,
                            size: 18,
                          ),
                        ),
                      ),
                    ),
                    actions: [
                      !catController.isSearching
                          ? IconButton(
                              onPressed: () => catController.toggleSearch(),
                              icon: Icon(
                                catController.isSearching
                                    ? Icons.close_sharp
                                    : Icons.search,
                                color: Theme.of(
                                  context,
                                ).textTheme.bodyLarge!.color,
                              ),
                            )
                          : const SizedBox(),
                      IconButton(
                        onPressed: () =>
                            Get.toNamed(RouteHelper.getCartRoute()),
                        icon: CartWidget(
                          color: Theme.of(context).textTheme.bodyLarge!.color,
                          size: 25,
                        ),
                      ),
                      VegFilterWidget(
                        type: catController.type,
                        fromAppBar: true,
                        onSelected: (String type) {
                          if (catController.isSearching) {
                            catController.searchData(
                              (catController.subCategoryIndex != -1 && catController.subCategoryList != null && catController.subCategoryList!.isNotEmpty)
                                      ? catController.subCategoryList![catController.subCategoryIndex].id.toString()
                                      : widget.categoryID,
                              '1',
                              type,
                            );
                          } else {
                            if (catController.isStore) {
                              catController.getCategoryStoreList(
                                (catController.subCategoryIndex != -1 && catController.subCategoryList != null && catController.subCategoryList!.isNotEmpty)
                                    ? catController.subCategoryList![catController.subCategoryIndex].id.toString()
                                    : widget.categoryID,
                                1,
                                type,
                                true,
                              );
                            } else {
                              catController.getCategoryItemList(
                                (catController.subCategoryIndex != -1 && catController.subCategoryList != null && catController.subCategoryList!.isNotEmpty)
                                    ? catController.subCategoryList![catController.subCategoryIndex].id.toString()
                                    : widget.categoryID,
                                1,
                                type,
                                true,
                              );
                            }
                          }
                        },
                      ),
                      const SizedBox(width: Dimensions.paddingSizeSmall),
                    ],
                  )),
            endDrawer: const MenuDrawer(),
            endDrawerEnableOpenDragGesture: false,
            body: ResponsiveHelper.isDesktop(context)
                ? SingleChildScrollView(
                    child: FooterView(
                      child: Center(
                        child: SizedBox(
                          width: Dimensions.webMaxWidth,
                          child: Column(
                            children: [
                              (catController.subCategoryList != null &&
                                      !catController.isSearching)
                                  ? Center(
                                      child: Container(
                                        height: 40,
                                        width: Dimensions.webMaxWidth,
                                        color: Theme.of(context).cardColor,
                                        padding: const EdgeInsets.symmetric(
                                          vertical:
                                              Dimensions.paddingSizeExtraSmall,
                                        ),
                                        child: ListView.builder(
                                          controller: catController.subCatScrollController,
                                          key: scaffoldKey,
                                          scrollDirection: Axis.horizontal,
                                          itemCount: catController
                                              .subCategoryList!
                                              .length,
                                          padding: const EdgeInsets.only(
                                            left: Dimensions.paddingSizeSmall,
                                          ),
                                          physics:
                                              const BouncingScrollPhysics(),
                                          itemBuilder: (context, index) {
                                            return InkWell(
                                              onTap: () => catController
                                                  .setSubCategoryIndex(
                                                    index,
                                                    widget.categoryID,
                                                  ),
                                              child: Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: Dimensions
                                                          .paddingSizeSmall,
                                                      vertical: Dimensions
                                                          .paddingSizeExtraSmall,
                                                    ),
                                                margin: const EdgeInsets.only(
                                                  right: Dimensions
                                                      .paddingSizeSmall,
                                                ),
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                        Dimensions.radiusSmall,
                                                      ),
                                                  color:
                                                      index ==
                                                          catController
                                                              .subCategoryIndex
                                                      ? Theme.of(context)
                                                            .primaryColor
                                                            .withValues(
                                                              alpha: 0.1,
                                                            )
                                                      : Colors.transparent,
                                                ),
                                                child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    Text(
                                                      catController
                                                          .subCategoryList![index]
                                                          .name!,
                                                      style:
                                                          index ==
                                                              catController
                                                                  .subCategoryIndex
                                                          ? robotoMedium.copyWith(
                                                              fontSize: Dimensions
                                                                  .fontSizeSmall,
                                                              color: Theme.of(
                                                                context,
                                                              ).primaryColor,
                                                            )
                                                          : robotoRegular.copyWith(
                                                              fontSize: Dimensions
                                                                  .fontSizeSmall,
                                                            ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                    )
                                  : const SizedBox(),
                              Center(
                                child: Container(
                                  width: Dimensions.webMaxWidth,
                                  color: Theme.of(context).cardColor,
                                  child: TabBar(
                                    controller: _tabController,
                                    indicatorColor: Theme.of(
                                      context,
                                    ).primaryColor,
                                    indicatorWeight: 3,
                                    labelColor: Theme.of(context).primaryColor,
                                    unselectedLabelColor: Theme.of(
                                      context,
                                    ).disabledColor,
                                    unselectedLabelStyle: robotoRegular
                                        .copyWith(
                                          color: Theme.of(
                                            context,
                                          ).disabledColor,
                                          fontSize: Dimensions.fontSizeSmall,
                                        ),
                                    labelStyle: robotoBold.copyWith(
                                      fontSize: Dimensions.fontSizeSmall,
                                      color: Theme.of(context).primaryColor,
                                    ),
                                    tabs: [
                                      Tab(text: 'item'.tr),
                                      Tab(
                                        text:
                                            Get.find<SplashController>()
                                                .configModel!
                                                .moduleConfig!
                                                .module!
                                                .showRestaurantText!
                                            ? 'restaurants'.tr
                                            : 'stores'.tr,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              SizedBox(
                                height: 600,
                                child: NotificationListener(
                                  onNotification: (dynamic scrollNotification) {
                                    if (scrollNotification
                                        is ScrollEndNotification) {
                                      if ((_tabController!.index == 1 &&
                                              !catController.isStore) ||
                                          _tabController!.index == 0 &&
                                              catController.isStore) {
                                        catController.setRestaurant(
                                          _tabController!.index == 1,
                                        );
                                        if (catController.isSearching) {
                                          catController.searchData(
                                            catController.searchText,
                                            (catController.subCategoryIndex != -1 && catController.subCategoryList != null && catController.subCategoryList!.isNotEmpty)
                                                  ? catController.subCategoryList![catController.subCategoryIndex].id.toString()
                                                  : widget.categoryID,
                                            catController.type,
                                          );
                                        } else {
                                          if (_tabController!.index == 1) {
                                            catController.getCategoryStoreList(
                                              catController.subCategoryIndex ==
                                                      0
                                                  ? widget.categoryID
                                                  : catController
                                                        .subCategoryList![catController
                                                            .subCategoryIndex]
                                                        .id
                                                        .toString(),
                                              1,
                                              catController.type,
                                              false,
                                            );
                                          } else {
                                            catController.getCategoryItemList(
                                              catController.subCategoryIndex ==
                                                      0
                                                  ? widget.categoryID
                                                  : catController
                                                        .subCategoryList![catController
                                                            .subCategoryIndex]
                                                        .id
                                                        .toString(),
                                              1,
                                              catController.type,
                                              false,
                                            );
                                          }
                                        }
                                      }
                                    }
                                    return false;
                                  },
                                  child: TabBarView(
                                    controller: _tabController,
                                    children: [
                                      SingleChildScrollView(
                                        controller: scrollController,
                                        child: ItemsView(
                                          isStore: false,
                                          items: item,
                                          stores: null,
                                          noDataText:
                                              'no_category_item_found'.tr,
                                        ),
                                      ),
                                      SingleChildScrollView(
                                        controller: storeScrollController,
                                        child: ItemsView(
                                          isStore: true,
                                          items: null,
                                          stores: stores,
                                          noDataText:
                                              Get.find<SplashController>()
                                                  .configModel!
                                                  .moduleConfig!
                                                  .module!
                                                  .showRestaurantText!
                                              ? 'no_category_restaurant_found'
                                                    .tr
                                              : 'no_category_store_found'.tr,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              catController.isLoading
                                  ? Center(
                                      child: Padding(
                                        padding: const EdgeInsets.all(
                                          Dimensions.paddingSizeSmall,
                                        ),
                                        child: CircularProgressIndicator(
                                          valueColor:
                                              AlwaysStoppedAnimation<Color>(
                                                Theme.of(context).primaryColor,
                                              ),
                                        ),
                                      ),
                                    )
                                  : const SizedBox(),
                            ],
                          ),
                        ),
                      ),
                    ),
                  )
                : SizedBox(
                    width: Dimensions.webMaxWidth,
                    child: Column(
                      children: [
                        const SizedBox(height: 10),
                        (catController.subCategoryList != null &&
                                !catController.isSearching)
                            ? Center(
                                child: Container(
                                  height: 40,
                                  width: Dimensions.webMaxWidth,
                                  color: Theme.of(context).cardColor,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: Dimensions.paddingSizeExtraSmall,
                                  ),
                                  child: ListView.builder(
                                    controller: catController.subCatScrollController,
                                    key: scaffoldKey,
                                    scrollDirection: Axis.horizontal,
                                    itemCount:
                                        catController.subCategoryList!.length,
                                    padding: const EdgeInsets.only(
                                      left: Dimensions.paddingSizeSmall,
                                    ),
                                    physics: const BouncingScrollPhysics(),
                                    itemBuilder: (context, index) {
                                      return InkWell(
                                        onTap: () =>
                                            catController.setSubCategoryIndex(
                                              index,
                                              widget.categoryID,
                                            ),
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal:
                                                Dimensions.paddingSizeSmall,
                                            vertical: Dimensions
                                                .paddingSizeExtraSmall,
                                          ),
                                          margin: const EdgeInsets.only(
                                            right: Dimensions.paddingSizeSmall,
                                          ),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              Dimensions.radiusSmall,
                                            ),
                                            color:
                                                index ==
                                                    catController
                                                        .subCategoryIndex
                                                ? Theme.of(context).primaryColor
                                                      .withValues(alpha: 0.1)
                                                : Colors.transparent,
                                          ),
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Text(
                                                catController
                                                    .subCategoryList![index]
                                                    .name!,
                                                style:
                                                    index ==
                                                        catController
                                                            .subCategoryIndex
                                                    ? robotoMedium.copyWith(
                                                        fontSize: Dimensions
                                                            .fontSizeSmall,
                                                        color: Theme.of(
                                                          context,
                                                        ).primaryColor,
                                                      )
                                                    : robotoRegular.copyWith(
                                                        fontSize: Dimensions
                                                            .fontSizeSmall,
                                                      ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              )
                            : const SizedBox(),
                        Center(
                          child: Container(
                            width: Dimensions.webMaxWidth,
                            color: Theme.of(context).cardColor,
                            child: TabBar(
                              controller: _tabController,
                              indicatorColor: Theme.of(context).primaryColor,
                              indicatorWeight: 3,
                              labelColor: Theme.of(context).primaryColor,
                              unselectedLabelColor: Theme.of(
                                context,
                              ).disabledColor,
                              unselectedLabelStyle: robotoRegular.copyWith(
                                color: Theme.of(context).disabledColor,
                                fontSize: Dimensions.fontSizeSmall,
                              ),
                              labelStyle: robotoBold.copyWith(
                                fontSize: Dimensions.fontSizeSmall,
                                color: Theme.of(context).primaryColor,
                              ),
                              tabs: [
                                Tab(text: 'item'.tr),
                                Tab(
                                  text:
                                      Get.find<SplashController>()
                                          .configModel!
                                          .moduleConfig!
                                          .module!
                                          .showRestaurantText!
                                      ? 'restaurants'.tr
                                      : 'stores'.tr,
                                ),
                              ],
                            ),
                          ),
                        ),
                        Expanded(
                          child: NotificationListener(
                            onNotification: (dynamic scrollNotification) {
                              if (scrollNotification is ScrollEndNotification) {
                                if ((_tabController!.index == 1 &&
                                        !catController.isStore) ||
                                    _tabController!.index == 0 &&
                                        catController.isStore) {
                                  catController.setRestaurant(
                                    _tabController!.index == 1,
                                  );
                                  if (catController.isSearching) {
                                    catController.searchData(
                                      catController.searchText,
                                      (catController.subCategoryIndex != -1 && catController.subCategoryList != null && catController.subCategoryList!.isNotEmpty)
                                          ? widget.categoryID
                                          : catController
                                                .subCategoryList![catController
                                                    .subCategoryIndex]
                                                .id
                                                .toString(),
                                      catController.type,
                                    );
                                  } else {
                                    if (_tabController!.index == 1) {
                                      catController.getCategoryStoreList(
                                        (catController.subCategoryIndex != -1 && catController.subCategoryList != null && catController.subCategoryList!.isNotEmpty)
                                            ? widget.categoryID
                                            : catController
                                                  .subCategoryList![catController
                                                      .subCategoryIndex]
                                                  .id
                                                  .toString(),
                                        1,
                                        catController.type,
                                        false,
                                      );
                                    } else {
                                      catController.getCategoryItemList(
                                        (catController.subCategoryIndex != -1 && catController.subCategoryList != null && catController.subCategoryList!.isNotEmpty)
                                            ? widget.categoryID
                                            : catController
                                                  .subCategoryList![catController
                                                      .subCategoryIndex]
                                                  .id
                                                  .toString(),
                                        1,
                                        catController.type,
                                        false,
                                      );
                                    }
                                  }
                                }
                              }
                              return false;
                            },
                            child: TabBarView(
                              controller: _tabController,
                              children: [
                                SingleChildScrollView(
                                  controller: scrollController,
                                  child: ItemsView(
                                    isStore: false,
                                    items: item,
                                    stores: null,
                                    noDataText: 'no_category_item_found'.tr,
                                  ),
                                ),
                                SingleChildScrollView(
                                  controller: storeScrollController,
                                  child: ItemsView(
                                    isStore: true,
                                    items: null,
                                    stores: stores,
                                    noDataText:
                                        Get.find<SplashController>()
                                            .configModel!
                                            .moduleConfig!
                                            .module!
                                            .showRestaurantText!
                                        ? 'no_category_restaurant_found'.tr
                                        : 'no_category_store_found'.tr,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        catController.isLoading
                            ? Center(
                                child: Padding(
                                  padding: const EdgeInsets.all(
                                    Dimensions.paddingSizeSmall,
                                  ),
                                  child: CircularProgressIndicator(
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      Theme.of(context).primaryColor,
                                    ),
                                  ),
                                ),
                              )
                            : const SizedBox(),
                      ],
                    ),
                  ),
          ),
        );
      },
    );
  }
}

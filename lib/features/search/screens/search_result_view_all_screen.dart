import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:friday_sa/common/widgets/card_design/store_card_with_distance.dart';
import 'package:friday_sa/common/widgets/custom_app_bar.dart';
import 'package:friday_sa/common/widgets/item_shimmer.dart';
import 'package:friday_sa/common/widgets/menu_drawer.dart';
import 'package:friday_sa/common/widgets/no_data_screen.dart';
import 'package:friday_sa/common/widgets/web_page_title_widget.dart';
import 'package:friday_sa/features/cart/controllers/cart_controller.dart';
import 'package:friday_sa/features/favourite/widgets/fav_item_card_widget.dart';
import 'package:friday_sa/features/search/controllers/search_controller.dart'
    as search;
import 'package:friday_sa/features/search/widgets/filter_widget.dart';
import 'package:friday_sa/features/splash/controllers/splash_controller.dart';
import 'package:friday_sa/features/store/widgets/bottom_cart_widget.dart';
import 'package:friday_sa/helper/responsive_helper.dart';
import 'package:friday_sa/util/dimensions.dart';
import 'package:friday_sa/util/styles.dart';

class SearchResultViewAllScreen extends StatefulWidget {
  const SearchResultViewAllScreen({
    super.key,
    required this.isStore,
    required this.searchText,
  });

  final bool isStore;
  final String searchText;

  @override
  State<SearchResultViewAllScreen> createState() =>
      _SearchResultViewAllScreenState();
}

class _SearchResultViewAllScreenState extends State<SearchResultViewAllScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    Get.find<search.SearchController>().setStore(widget.isStore, canUpdate: false);
    _scrollController.addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Get.find<search.SearchController>().getPaginatedSearchData(
        query: widget.searchText,
        isStore: widget.isStore,
        offset: 1,
        limit: 20,
      );
    });
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;
    if (position.maxScrollExtent <= 0) return;

    if (position.pixels >= position.maxScrollExtent * 0.80) {
      final sc = Get.find<search.SearchController>();
      final bool isPaginating =
          widget.isStore ? sc.isStorePaginating : sc.isItemPaginating;
      final int currentOffset = widget.isStore ? sc.storeOffset : sc.itemOffset;
      final int totalSize =
          (widget.isStore ? sc.storeTotalSize : sc.itemTotalSize) ?? 0;
      final int loadedCount =
          (widget.isStore ? sc.allStoreList?.length : sc.allItemList?.length) ??
              0;

      if (!isPaginating && loadedCount < totalSize) {
        sc.getPaginatedSearchData(
          query: widget.searchText,
          isStore: widget.isStore,
          offset: currentOffset + 1,
          limit: 20,
        );
      }
    }
  }

  void _openFilterDialog(search.SearchController searchController) {
    num maxValue = 1000;
    if (!widget.isStore &&
        searchController.allItemList != null &&
        searchController.allItemList!.isNotEmpty) {
      num currentMax = 0;
      for (final product in searchController.allItemList!) {
        final price = product.price ?? 0;
        if (price > currentMax) {
          currentMax = price;
        }
      }
      if (currentMax > 0) {
        maxValue = currentMax;
      }
    }
    Get.dialog(
      FilterWidget(
        maxValue: maxValue,
        isStore: widget.isStore,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool showRestaurant = Get.find<SplashController>()
            .configModel
            ?.moduleConfig
            ?.module
            ?.showRestaurantText ??
        false;

    final String title = widget.isStore
        ? (showRestaurant ? 'restaurants'.tr : 'stores'.tr)
        : 'items'.tr;

    final bool isMobile = ResponsiveHelper.isMobile(context);

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: CustomAppBar(
        title: title,
        showCart: true,
      ),
      endDrawer: const MenuDrawer(),
      endDrawerEnableOpenDragGesture: false,
      body: GetBuilder<search.SearchController>(
        builder: (searchController) {
          final items = searchController.searchItemList;
          final stores = searchController.searchStoreList;
          final bool isNull = widget.isStore ? stores == null : items == null;
          final int length =
              widget.isStore ? (stores?.length ?? 0) : (items?.length ?? 0);
          final bool isPaginating = widget.isStore
              ? searchController.isStorePaginating
              : searchController.isItemPaginating;

          final int crossAxisCount =
              isMobile ? (widget.isStore ? 1 : 2) : 3;
          final double mainAxisExtent = widget.isStore
              ? (isMobile ? 118 : 125)
              : (isMobile ? 168 : 188);

          return Center(
            child: SizedBox(
              width: Dimensions.webMaxWidth,
              child: CustomScrollView(
                controller: _scrollController,
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  SliverToBoxAdapter(
                    child: WebScreenTitleWidget(title: title),
                  ),
                  if (!isNull)
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: Dimensions.paddingSizeDefault,
                          vertical: Dimensions.paddingSizeSmall,
                        ),
                        child: Row(
                          children: [
                            Text(
                              length.toString(),
                              style: robotoBold.copyWith(
                                color: Theme.of(context).primaryColor,
                                fontSize: Dimensions.fontSizeSmall,
                              ),
                            ),
                            const SizedBox(
                              width: Dimensions.paddingSizeExtraSmall,
                            ),
                            Expanded(
                              child: Text(
                                'results_found'.tr,
                                style: robotoRegular.copyWith(
                                  color: Theme.of(context).disabledColor,
                                  fontSize: Dimensions.fontSizeSmall,
                                ),
                              ),
                            ),
                            InkWell(
                              onTap: () => _openFilterDialog(searchController),
                              child: Container(
                                padding: const EdgeInsets.all(
                                  Dimensions.paddingSizeExtraSmall,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(
                                    Dimensions.radiusSmall,
                                  ),
                                  border: Border.all(
                                    color: Theme.of(context)
                                        .primaryColor
                                        .withValues(alpha: 0.2),
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.filter_list,
                                      size: 18,
                                      color: Theme.of(context).primaryColor,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      'filter'.tr,
                                      style: robotoMedium.copyWith(
                                        fontSize: Dimensions.fontSizeSmall,
                                        color: Theme.of(context).primaryColor,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  if (isNull)
                    SliverPadding(
                      padding: const EdgeInsets.all(
                        Dimensions.paddingSizeDefault,
                      ),
                      sliver: SliverGrid(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: crossAxisCount,
                          crossAxisSpacing: widget.isStore
                              ? Dimensions.paddingSizeExtraSmall
                              : Dimensions.paddingSizeSmall,
                          mainAxisSpacing: widget.isStore
                              ? 2
                              : Dimensions.paddingSizeSmall,
                          mainAxisExtent: mainAxisExtent,
                        ),
                        delegate: SliverChildBuilderDelegate(
                          (context, index) => ItemShimmer(
                            isEnabled: true,
                            hasDivider: false,
                            isStore: widget.isStore,
                          ),
                          childCount: 10,
                        ),
                      ),
                    )
                  else if (length == 0)
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: NoDataScreen(
                        text: widget.isStore
                            ? (showRestaurant
                                ? 'no_restaurant_available'.tr
                                : 'no_store_available'.tr)
                            : 'no_item_available'.tr,
                      ),
                    )
                  else
                    SliverPadding(
                      padding: const EdgeInsets.all(
                        Dimensions.paddingSizeDefault,
                      ),
                      sliver: SliverGrid(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: crossAxisCount,
                          crossAxisSpacing: widget.isStore
                              ? Dimensions.paddingSizeExtraSmall
                              : Dimensions.paddingSizeSmall,
                          mainAxisSpacing: widget.isStore
                              ? 2
                              : Dimensions.paddingSizeSmall,
                          mainAxisExtent: mainAxisExtent,
                        ),
                        delegate: SliverChildBuilderDelegate(
                          (context, index) {
                            return RepaintBoundary(
                              child: widget.isStore
                                  ? StoreCardWithDistance(
                                      store: stores![index],
                                      fromAllStore: true,
                                    )
                                  : FavItemCardWidget(
                                      item: items![index],
                                      index: index,
                                      length: length,
                                      isCompact: true,
                                    ),
                            );
                          },
                          childCount: length,
                        ),
                      ),
                    ),
                  if (isPaginating)
                    const SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: Dimensions.paddingSizeDefault,
                        ),
                        child: Center(child: CircularProgressIndicator()),
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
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

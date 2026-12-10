import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:friday_sa/common/widgets/custom_app_bar.dart';
import 'package:friday_sa/common/widgets/footer_view.dart';
import 'package:friday_sa/common/widgets/item_view.dart';
import 'package:friday_sa/common/widgets/menu_drawer.dart';
import 'package:friday_sa/common/widgets/web_item_view.dart';
import 'package:friday_sa/common/widgets/web_page_title_widget.dart';
import 'package:friday_sa/features/cart/controllers/cart_controller.dart';
import 'package:friday_sa/features/search/controllers/search_controller.dart' as search;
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
  State<SearchResultViewAllScreen> createState() => _SearchResultViewAllScreenState();
}

class _SearchResultViewAllScreenState extends State<SearchResultViewAllScreen> {
  @override
  void initState() {
    super.initState();
    Get.find<search.SearchController>().setStore(widget.isStore, canUpdate: false);
  }

  void _openFilterDialog(search.SearchController searchController) {
    List<num?> prices = [];
    if (!widget.isStore && searchController.allItemList != null) {
      for (var product in searchController.allItemList!) {
        prices.add(product.price);
      }
      prices.sort();
    }
    num? maxValue = prices.isNotEmpty ? prices[prices.length - 1] : 1000;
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
          final int length = widget.isStore
              ? (searchController.searchStoreList?.length ?? 0)
              : (searchController.searchItemList?.length ?? 0);
          final bool isNull = widget.isStore
              ? searchController.searchStoreList == null
              : searchController.searchItemList == null;

          return SingleChildScrollView(
            child: FooterView(
              child: SizedBox(
                width: Dimensions.webMaxWidth,
                child: Column(
                  children: [
                    WebScreenTitleWidget(title: title),
                    if (!isNull)
                      Padding(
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
                            const SizedBox(width: Dimensions.paddingSizeExtraSmall),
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
                                padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                                  border: Border.all(
                                    color: Theme.of(context).primaryColor.withValues(alpha: 0.2),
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
                    ResponsiveHelper.isDesktop(context)
                        ? WebItemsView(
                            isStore: widget.isStore,
                            items: searchController.searchItemList,
                            stores: searchController.searchStoreList,
                          )
                        : ItemsView(
                            isStore: widget.isStore,
                            items: searchController.searchItemList,
                            stores: searchController.searchStoreList,
                            isGrid: !widget.isStore,
                          ),
                  ],
                ),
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

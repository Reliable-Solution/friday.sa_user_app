import 'package:friday_sa/common/widgets/footer_view.dart';
import 'package:friday_sa/common/widgets/item_view.dart';
import 'package:friday_sa/common/widgets/no_data_screen.dart';
import 'package:friday_sa/common/widgets/web_item_view.dart';
import 'package:friday_sa/features/search/controllers/search_controller.dart'
    as search;
import 'package:friday_sa/features/search/screens/search_result_view_all_screen.dart';
import 'package:friday_sa/features/splash/controllers/splash_controller.dart';
import 'package:friday_sa/helper/responsive_helper.dart';
import 'package:friday_sa/util/dimensions.dart';
import 'package:friday_sa/util/styles.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SearchResultWidget extends StatefulWidget {
  const SearchResultWidget({
    super.key,
    required this.searchText,
    this.tabController,
  });
  final String searchText;
  final TabController? tabController;

  @override
  SearchResultWidgetState createState() => SearchResultWidgetState();
}

class SearchResultWidgetState extends State<SearchResultWidget> {
  @override
  Widget build(BuildContext context) {
    final bool showRestaurant = Get.find<SplashController>()
            .configModel
            ?.moduleConfig
            ?.module
            ?.showRestaurantText ??
        false;

    return GetBuilder<search.SearchController>(
      builder: (searchController) {
        final bool isItemsLoading = searchController.searchItemList == null;
        final bool isStoresLoading = searchController.searchStoreList == null;

        final bool hasItems =
            !isItemsLoading && searchController.searchItemList!.isNotEmpty;
        final bool hasStores =
            !isStoresLoading && searchController.searchStoreList!.isNotEmpty;

        // Both finished loading and both are empty
        if (!isItemsLoading && !isStoresLoading && !hasItems && !hasStores) {
          return Center(
            child: NoDataScreen(
              text: 'no_result_found'.tr,
            ),
          );
        }

        return SingleChildScrollView(
          child: FooterView(
            child: SizedBox(
              width: Dimensions.webMaxWidth,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // --- ITEMS SECTION ---
                  if (isItemsLoading || hasItems) ...[
                    _buildSectionHeader(
                      context: context,
                      title: 'items'.tr,
                      icon: Icons.local_mall_rounded,
                      onSeeAllTap: (hasItems &&
                              searchController.searchItemList!.length > 6)
                          ? () => Get.to(
                                () => SearchResultViewAllScreen(
                                  isStore: false,
                                  searchText: widget.searchText,
                                ),
                              )
                          : null,
                    ),
                    ResponsiveHelper.isDesktop(context)
                        ? WebItemsView(
                            isStore: false,
                            items: isItemsLoading
                                ? null
                                : searchController.searchItemList!
                                    .take(6)
                                    .toList(),
                            stores: null,
                            shimmerLength: 4,
                          )
                        : ItemsView(
                            isStore: false,
                            items: isItemsLoading
                                ? null
                                : searchController.searchItemList!
                                    .take(6)
                                    .toList(),
                            stores: null,
                            isScrollable: false,
                            isGrid: true,
                            shimmerLength: 4,
                            padding: const EdgeInsets.fromLTRB(
                              Dimensions.paddingSizeDefault,
                              6,
                              Dimensions.paddingSizeDefault,
                              Dimensions.paddingSizeSmall,
                            ),
                          ),
                    if (hasItems && searchController.searchItemList!.length > 6)
                      _buildViewMoreButton(
                        context: context,
                        isStore: false,
                      ),
                    const SizedBox(height: Dimensions.paddingSizeExtraSmall),
                  ],

                  // --- STORES SECTION ---
                  if (isStoresLoading || hasStores) ...[
                    _buildSectionHeader(
                      context: context,
                      title: showRestaurant ? 'restaurants'.tr : 'stores'.tr,
                      icon: Icons.storefront_rounded,
                      onSeeAllTap: (hasStores &&
                              searchController.searchStoreList!.length > 6)
                          ? () => Get.to(
                                () => SearchResultViewAllScreen(
                                  isStore: true,
                                  searchText: widget.searchText,
                                ),
                              )
                          : null,
                    ),
                    ResponsiveHelper.isDesktop(context)
                        ? WebItemsView(
                            isStore: true,
                            items: null,
                            stores: isStoresLoading
                                ? null
                                : searchController.searchStoreList!
                                    .take(6)
                                    .toList(),
                            shimmerLength: 4,
                          )
                        : ItemsView(
                            isStore: true,
                            items: null,
                            stores: isStoresLoading
                                ? null
                                : searchController.searchStoreList!
                                    .take(6)
                                    .toList(),
                            isScrollable: false,
                            shimmerLength: 4,
                            padding: const EdgeInsets.fromLTRB(
                              Dimensions.paddingSizeDefault,
                              6,
                              Dimensions.paddingSizeDefault,
                              Dimensions.paddingSizeSmall,
                            ),
                          ),
                    if (hasStores &&
                        searchController.searchStoreList!.length > 6)
                      _buildViewMoreButton(
                        context: context,
                        isStore: true,
                      ),
                    const SizedBox(height: Dimensions.paddingSizeDefault),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildViewMoreButton({
    required BuildContext context,
    required bool isStore,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: Dimensions.paddingSizeSmall,
        ),
        child: InkWell(
          onTap: () => Get.to(
            () => SearchResultViewAllScreen(
              isStore: isStore,
              searchText: widget.searchText,
            ),
          ),
          borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 9,
            ),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
              border: Border.all(
                color: Theme.of(context).primaryColor,
                width: 1.2,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'view_more'.tr,
                  style: robotoBold.copyWith(
                    fontSize: Dimensions.fontSizeDefault,
                    color: Theme.of(context).primaryColor,
                  ),
                ),
                const SizedBox(width: 6),
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 13,
                  color: Theme.of(context).primaryColor,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader({
    required BuildContext context,
    required String title,
    required IconData icon,
    VoidCallback? onSeeAllTap,
  }) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        Dimensions.paddingSizeDefault,
        Dimensions.paddingSizeSmall,
        Dimensions.paddingSizeDefault,
        6,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Icon(
                  icon,
                  size: 15,
                  color: Theme.of(context).primaryColor,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                title,
                style: robotoBold.copyWith(
                  fontSize: Dimensions.fontSizeLarge,
                  color: Theme.of(context).textTheme.bodyLarge?.color,
                ),
              ),
            ],
          ),
          if (onSeeAllTap != null)
            InkWell(
              onTap: onSeeAllTap,
              borderRadius: BorderRadius.circular(4),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 6,
                  vertical: 4,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'see_all'.tr,
                      style: robotoMedium.copyWith(
                        fontSize: Dimensions.fontSizeSmall,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                    const SizedBox(width: 3),
                    Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 11,
                      color: Theme.of(context).primaryColor,
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

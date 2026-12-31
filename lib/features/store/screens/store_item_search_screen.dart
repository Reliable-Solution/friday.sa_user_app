import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:friday_sa/common/widgets/custom_snackbar.dart';
import 'package:friday_sa/common/widgets/item_shimmer.dart';
import 'package:friday_sa/common/widgets/item_widget.dart';
import 'package:friday_sa/common/widgets/no_data_screen.dart';
import 'package:friday_sa/common/widgets/veg_filter_widget.dart';
import 'package:friday_sa/features/cart/controllers/cart_controller.dart';
import 'package:friday_sa/features/store/controllers/store_controller.dart';
import 'package:friday_sa/features/store/widgets/bottom_cart_widget.dart';
import 'package:friday_sa/helper/responsive_helper.dart';
import 'package:friday_sa/util/dimensions.dart';
import 'package:friday_sa/util/styles.dart';

class StoreItemSearchScreen extends StatefulWidget {
  const StoreItemSearchScreen({super.key, required this.storeID});
  final String? storeID;

  @override
  State<StoreItemSearchScreen> createState() => _StoreItemSearchScreenState();
}

class _StoreItemSearchScreenState extends State<StoreItemSearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  Timer? _debounceTimer;
  bool _isPaginating = false;

  @override
  void initState() {
    super.initState();
    Get.find<StoreController>().initSearchData();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _scrollController.removeListener(_onScroll);
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _onScroll() async {
    if (!_scrollController.hasClients || _isPaginating) return;
    final position = _scrollController.position;
    if (position.maxScrollExtent <= 0) return;

    if (position.pixels >= position.maxScrollExtent * 0.80) {
      final storeController = Get.find<StoreController>();
      final searchModel = storeController.storeSearchItemModel;
      final String query = storeController.searchText.trim();
      final int totalSize = searchModel?.totalSize ?? 0;
      final int loadedCount = searchModel?.items?.length ?? 0;
      final int currentOffset = searchModel?.offset ?? 1;

      if (query.isNotEmpty && loadedCount < totalSize) {
        setState(() {
          _isPaginating = true;
        });
        try {
          await storeController.getStoreSearchItemList(
            query,
            widget.storeID,
            currentOffset + 1,
            storeController.searchType,
            categoryID: 0,
          );
        } finally {
          if (mounted) {
            setState(() {
              _isPaginating = false;
            });
          }
        }
      }
    }
  }

  void _actionSearch(StoreController storeController) {
    String query = _searchController.text.trim();
    if (query.isEmpty) {
      showCustomSnackBar('write_item_name'.tr);
    } else {
      storeController.getStoreSearchItemList(
        query,
        widget.storeID,
        1,
        storeController.searchType,
        categoryID: 0,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isMobile = ResponsiveHelper.isMobile(context);

    return GetBuilder<StoreController>(
      builder: (storeController) {
        final searchModel = storeController.storeSearchItemModel;
        final items = searchModel?.items;
        final bool isNull = searchModel == null || items == null;
        final int length = items?.length ?? 0;

        final int crossAxisCount = isMobile ? 1 : 3;
        final double mainAxisExtent = isMobile ? 105 : 118;

        return Scaffold(
          appBar: PreferredSize(
            preferredSize: const Size(Dimensions.webMaxWidth, 60),
            child: Container(
              height: 60 + context.mediaQueryPadding.top,
              width: Dimensions.webMaxWidth,
              padding: EdgeInsets.only(top: context.mediaQueryPadding.top),
              color: Theme.of(context).cardColor,
              alignment: Alignment.center,
              child: SizedBox(
                width: Dimensions.webMaxWidth,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: Dimensions.paddingSizeSmall,
                    vertical: Dimensions.paddingSizeSmall,
                  ),
                  child: Row(
                    children: [
                      InkWell(
                        onTap: Get.back,
                        borderRadius: BorderRadius.circular(50),
                        child: Container(
                          height: 34,
                          width: 34,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Theme.of(context).primaryColor,
                            boxShadow: [
                              BoxShadow(
                                color: Theme.of(context)
                                    .primaryColor
                                    .withValues(alpha: 0.3),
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
                      const SizedBox(width: Dimensions.paddingSizeExtraSmall),
                      Expanded(
                        child: ValueListenableBuilder<TextEditingValue>(
                          valueListenable: _searchController,
                          builder: (context, value, child) {
                            return TextField(
                              controller: _searchController,
                              autofocus: true,
                              style: robotoRegular.copyWith(
                                fontSize: Dimensions.fontSizeLarge,
                              ),
                              textInputAction: TextInputAction.search,
                              cursorColor: Theme.of(context).primaryColor,
                              textAlignVertical: TextAlignVertical.center,
                              decoration: InputDecoration(
                                hintText: 'search_item_in_store'.tr,
                                hintStyle: robotoRegular.copyWith(
                                  fontSize: Dimensions.fontSizeLarge,
                                  color: Theme.of(context).hintColor,
                                ),
                                isDense: true,
                                contentPadding: const EdgeInsets.all(
                                  Dimensions.paddingSizeSmall,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(
                                    Dimensions.radiusSmall,
                                  ),
                                  borderSide: BorderSide(
                                    color: Theme.of(context)
                                        .primaryColor
                                        .withValues(alpha: 0.3),
                                    width: 1,
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(
                                    Dimensions.radiusSmall,
                                  ),
                                  borderSide: BorderSide(
                                    color: Theme.of(context)
                                        .primaryColor
                                        .withValues(alpha: 0.3),
                                    width: 1,
                                  ),
                                ),
                                suffixIcon: value.text.isNotEmpty
                                    ? IconButton(
                                        icon: const Icon(Icons.clear, size: 20),
                                        color: Theme.of(context).hintColor,
                                        onPressed: () {
                                          _searchController.clear();
                                          _debounceTimer?.cancel();
                                          storeController.initSearchData();
                                          storeController.update();
                                        },
                                      )
                                    : IconButton(
                                        icon: Icon(
                                          Icons.search,
                                          color: Theme.of(context).hintColor,
                                          size: 25,
                                        ),
                                        onPressed: () =>
                                            _actionSearch(storeController),
                                      ),
                              ),
                              onChanged: (text) {
                                _debounceTimer?.cancel();
                                if (text.trim().isEmpty) {
                                  storeController.initSearchData();
                                  storeController.update();
                                } else {
                                  _debounceTimer = Timer(
                                    const Duration(milliseconds: 500),
                                    () {
                                      storeController.getStoreSearchItemList(
                                        text.trim(),
                                        widget.storeID,
                                        1,
                                        storeController.searchType,
                                        categoryID: 0,
                                      );
                                    },
                                  );
                                }
                              },
                              onSubmitted: (text) {
                                _debounceTimer?.cancel();
                                _actionSearch(storeController);
                              },
                            );
                          },
                        ),
                      ),
                      const SizedBox(width: Dimensions.paddingSizeSmall),
                      VegFilterWidget(
                        type: storeController.searchText.isNotEmpty
                            ? storeController.searchType
                            : null,
                        onSelected: (String type) {
                          if (storeController.searchText.isNotEmpty) {
                            storeController.getStoreSearchItemList(
                              storeController.searchText,
                              widget.storeID,
                              1,
                              type,
                              categoryID: 0,
                            );
                          }
                        },
                        fromAppBar: true,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          body: storeController.searchText.isEmpty
              ? Center(
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(height: 100),
                        Container(
                          height: 90,
                          width: 90,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Theme.of(context)
                                .primaryColor
                                .withValues(alpha: 0.1),
                          ),
                          child: Icon(
                            Icons.search,
                            size: 45,
                            color: Theme.of(context).primaryColor,
                          ),
                        ),
                        const SizedBox(height: Dimensions.paddingSizeDefault),
                        Text(
                          'search_item_in_store'.tr,
                          style: robotoMedium.copyWith(
                            fontSize: Dimensions.fontSizeLarge,
                            color: Theme.of(context).disabledColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              : Center(
                  child: SizedBox(
                    width: Dimensions.webMaxWidth,
                    child: CustomScrollView(
                      controller: _scrollController,
                      physics: const AlwaysScrollableScrollPhysics(),
                      slivers: [
                        if (isNull)
                          SliverPadding(
                            padding: ResponsiveHelper.isDesktop(context)
                                ? EdgeInsets.zero
                                : const EdgeInsets.all(
                                    Dimensions.paddingSizeSmall,
                                  ),
                            sliver: SliverGrid(
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: crossAxisCount,
                                    crossAxisSpacing:
                                        Dimensions.paddingSizeLarge,
                                    mainAxisSpacing:
                                        Dimensions.paddingSizeSmall,
                                    mainAxisExtent: mainAxisExtent,
                                  ),
                              delegate: SliverChildBuilderDelegate(
                                (context, index) => const ItemShimmer(
                                  isEnabled: true,
                                  hasDivider: false,
                                  isStore: false,
                                ),
                                childCount: 10,
                              ),
                            ),
                          )
                        else if (length == 0)
                          SliverFillRemaining(
                            hasScrollBody: false,
                            child: NoDataScreen(
                              text: 'no_item_available'.tr,
                            ),
                          )
                        else
                          SliverPadding(
                            padding: ResponsiveHelper.isDesktop(context)
                                ? EdgeInsets.zero
                                : const EdgeInsets.all(
                                    Dimensions.paddingSizeSmall,
                                  ),
                            sliver: SliverGrid(
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: crossAxisCount,
                                    crossAxisSpacing:
                                        Dimensions.paddingSizeLarge,
                                    mainAxisSpacing:
                                        Dimensions.paddingSizeSmall,
                                    mainAxisExtent: mainAxisExtent,
                                  ),
                              delegate: SliverChildBuilderDelegate(
                                (context, index) {
                                  return RepaintBoundary(
                                    child: ItemWidget(
                                      isStore: false,
                                      item: items[index],
                                      isFeatured: false,
                                      store: null,
                                      index: index,
                                      length: length,
                                      inStore: true,
                                    ),
                                  );
                                },
                                childCount: length,
                              ),
                            ),
                          ),
                        if (_isPaginating)
                          const SliverToBoxAdapter(
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                vertical: Dimensions.paddingSizeDefault,
                              ),
                              child: Center(
                                child: CircularProgressIndicator(),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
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
      },
    );
  }
}

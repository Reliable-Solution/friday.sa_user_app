import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:friday_sa/common/widgets/custom_snackbar.dart';
import 'package:friday_sa/features/cart/controllers/cart_controller.dart';
import 'package:friday_sa/features/store/controllers/store_controller.dart';
import 'package:friday_sa/helper/responsive_helper.dart';
import 'package:friday_sa/util/dimensions.dart';
import 'package:friday_sa/util/styles.dart';
import 'package:friday_sa/common/widgets/footer_view.dart';
import 'package:friday_sa/common/widgets/item_view.dart';
import 'package:friday_sa/common/widgets/paginated_list_view.dart';
import 'package:friday_sa/common/widgets/veg_filter_widget.dart';
import 'package:friday_sa/features/store/widgets/bottom_cart_widget.dart';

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

  @override
  void initState() {
    super.initState();
    Get.find<StoreController>().initSearchData();
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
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
    return GetBuilder<StoreController>(
      builder: (storeController) {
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
                      const SizedBox(width: Dimensions.paddingSizeExtraSmall),
                      Expanded(
                        child: TextField(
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
                                color: Theme.of(
                                  context,
                                ).primaryColor.withValues(alpha: 0.3),
                                width: 1,
                              ),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(
                                Dimensions.radiusSmall,
                              ),
                              borderSide: BorderSide(
                                color: Theme.of(
                                  context,
                                ).primaryColor.withValues(alpha: 0.3),
                                width: 1,
                              ),
                            ),
                            suffixIcon: _searchController.text.isNotEmpty
                                ? IconButton(
                                    icon: const Icon(Icons.clear, size: 20),
                                    color: Theme.of(context).hintColor,
                                    onPressed: () {
                                      _searchController.clear();
                                      _debounceTimer?.cancel();
                                      storeController.initSearchData();
                                      storeController.update();
                                      setState(() {});
                                    },
                                  )
                                : IconButton(
                                    icon: Icon(
                                      Icons.search,
                                      color: Theme.of(context).hintColor,
                                      size: 25,
                                    ),
                                    onPressed: () => _actionSearch(storeController),
                                  ),
                          ),
                          onChanged: (text) {
                            setState(() {});
                            _debounceTimer?.cancel();
                            if (text.trim().isEmpty) {
                              storeController.initSearchData();
                              storeController.update();
                            } else {
                              _debounceTimer = Timer(const Duration(milliseconds: 500), () {
                                storeController.getStoreSearchItemList(
                                  text.trim(),
                                  widget.storeID,
                                  1,
                                  storeController.searchType,
                                  categoryID: 0,
                                );
                              });
                            }
                          },
                          onSubmitted: (text) {
                            _debounceTimer?.cancel();
                            _actionSearch(storeController);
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
                            color: Theme.of(context).primaryColor.withValues(alpha: 0.1),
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
              : SingleChildScrollView(
                  controller: _scrollController,
                  padding: ResponsiveHelper.isDesktop(context)
                      ? null
                      : const EdgeInsets.all(Dimensions.paddingSizeSmall),
                  child: FooterView(
                    child: SizedBox(
                      width: Dimensions.webMaxWidth,
                      child: PaginatedListView(
                        scrollController: _scrollController,
                        onPaginate: (int? offset) {
                          if (storeController.searchText.trim().isNotEmpty) {
                            storeController.getStoreSearchItemList(
                              storeController.searchText.trim(),
                              widget.storeID,
                              offset!,
                              storeController.searchType,
                              categoryID: 0,
                            );
                          }
                        },
                        totalSize: storeController.storeSearchItemModel?.totalSize,
                        offset: storeController.storeSearchItemModel?.offset,
                        itemView: ItemsView(
                          isStore: false,
                          stores: null,
                          items: storeController.storeSearchItemModel?.items,
                          inStorePage: true,
                        ),
                      ),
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

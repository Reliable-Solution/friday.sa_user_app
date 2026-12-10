import 'package:friday_sa/features/item/controllers/item_controller.dart';
import 'package:friday_sa/features/splash/controllers/splash_controller.dart';
import 'package:friday_sa/util/app_constants.dart';
import 'package:friday_sa/util/dimensions.dart';
import 'package:friday_sa/common/widgets/custom_app_bar.dart';
import 'package:friday_sa/common/widgets/footer_view.dart';
import 'package:friday_sa/common/widgets/item_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:friday_sa/common/widgets/menu_drawer.dart';
import 'package:friday_sa/common/widgets/web_page_title_widget.dart';

class PopularItemScreen extends StatefulWidget {
  const PopularItemScreen({
    super.key,
    required this.isPopular,
    required this.isSpecial,
    this.storeId,
  });
  final bool isPopular;
  final bool isSpecial;
  final int? storeId;

  @override
  State<PopularItemScreen> createState() => _PopularItemScreenState();
}

class _PopularItemScreenState extends State<PopularItemScreen> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();

    if (widget.isPopular) {
      Get.find<ItemController>().getPopularItemList(
        true,
        Get.find<ItemController>().popularType,
        false,
      );
    } else if (widget.isSpecial) {
      Get.find<ItemController>().getDiscountedItemList(
        true,
        false,
        Get.find<ItemController>().discountedType,
      );
    } else {
      Get.find<ItemController>().getReviewedItemList(
        true,
        Get.find<ItemController>().reviewType,
        false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    bool isShop =
        Get.find<SplashController>().module != null &&
        Get.find<SplashController>().module!.moduleType.toString() ==
            AppConstants.eCommerce;

    final resolvedStoreId =
        widget.storeId ??
        (Get.arguments is int
            ? Get.arguments as int
            : (Get.arguments != null
                  ? int.tryParse(Get.arguments.toString())
                  : null)) ??
        (Get.parameters['store_id'] != null
            ? int.tryParse(Get.parameters['store_id']!)
            : null);

    return GetBuilder<ItemController>(
      builder: (itemController) {
        debugPrint('=== DEBUG POPULAR ITEM SCREEN ===');
        debugPrint('widget.storeId: ${widget.storeId}');
        debugPrint('resolvedStoreId: $resolvedStoreId');
        debugPrint('widget.isSpecial: ${widget.isSpecial}');
        if (itemController.discountedItemList != null) {
          debugPrint(
            'discountedItemList size: ${itemController.discountedItemList!.length}',
          );
          for (var item in itemController.discountedItemList!) {
            debugPrint(
              'Item: ${item.name}, itemStoreId: ${item.storeId}, itemStoreName: ${item.storeName}',
            );
          }
        } else {
          debugPrint('discountedItemList is NULL');
        }
        debugPrint('==================================');
        return Scaffold(
          backgroundColor: Theme.of(context).colorScheme.surface,
          appBar: CustomAppBar(
            key: scaffoldKey,
            title: widget.isPopular
                ? isShop
                      ? 'most_popular_products'.tr
                      : 'most_popular_items'.tr
                : widget.isSpecial
                ? 'special_offer'.tr
                : 'best_reviewed_item'.tr,
            showCart: true,
            type: widget.isPopular
                ? itemController.popularType
                : widget.isSpecial
                ? itemController.discountedType
                : itemController.reviewType,
            onVegFilterTap: (String type) {
              if (widget.isPopular) {
                itemController.getPopularItemList(true, type, true);
              } else if (widget.isSpecial) {
                itemController.getDiscountedItemList(true, true, type);
              } else {
                itemController.getReviewedItemList(true, type, true);
              }
            },
          ),
          endDrawer: const MenuDrawer(),
          endDrawerEnableOpenDragGesture: false,
          body: SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            child: FooterView(
              child: Column(
                children: [
                  WebScreenTitleWidget(
                    title: widget.isPopular
                        ? isShop
                              ? 'most_popular_products'.tr
                              : 'most_popular_items'.tr
                        : widget.isSpecial
                        ? 'special_offer'.tr
                        : 'best_reviewed_item'.tr,
                  ),
                  SizedBox(
                    width: Dimensions.webMaxWidth,
                    child: ItemsView(
                      isStore: false,
                      stores: null,
                      items: widget.isPopular
                          ? itemController.popularItemList
                          : widget.isSpecial
                          ? (resolvedStoreId != null
                                ? itemController.discountedItemList
                                      ?.where(
                                        (item) =>
                                            item.storeId == resolvedStoreId,
                                      )
                                      .toList()
                                : itemController.discountedItemList)
                          : itemController.reviewedItemList,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

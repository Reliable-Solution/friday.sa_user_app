import 'package:friday_sa/common/widgets/card_design/store_card_with_distance.dart';
import 'package:friday_sa/features/splash/controllers/splash_controller.dart';
import 'package:friday_sa/features/item/domain/models/item_model.dart';
import 'package:friday_sa/features/store/domain/models/store_model.dart';
import 'package:friday_sa/helper/responsive_helper.dart';
import 'package:friday_sa/util/dimensions.dart';
import 'package:friday_sa/common/widgets/no_data_screen.dart';
import 'package:friday_sa/common/widgets/item_shimmer.dart';
import 'package:friday_sa/common/widgets/item_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:friday_sa/features/favourite/widgets/fav_item_card_widget.dart';

class ItemsView extends StatefulWidget {
  const ItemsView({
    super.key,
    required this.stores,
    required this.items,
    required this.isStore,
    this.isScrollable = false,
    this.shimmerLength = 20,
    this.padding = const EdgeInsets.all(Dimensions.paddingSizeDefault),
    this.noDataText,
    this.isCampaign = false,
    this.inStorePage = false,
    this.isFeatured = false,
    this.isFoodOrGrocery = true,
    this.isFavourite = false,
    this.isGrid = false,
    this.itemExtent,
  });
  final List<Item?>? items;
  final List<Store?>? stores;
  final bool isStore;
  final EdgeInsetsGeometry padding;
  final bool isScrollable;
  final int shimmerLength;
  final String? noDataText;
  final bool isCampaign;
  final bool inStorePage;
  final bool isFeatured;
  final bool? isFoodOrGrocery;
  final bool isFavourite;
  final bool isGrid;
  final double? itemExtent;

  @override
  State<ItemsView> createState() => _ItemsViewState();
}

class _ItemsViewState extends State<ItemsView> {
  @override
  Widget build(BuildContext context) {
    bool isNull = true;
    int length = 0;
    if (widget.isStore) {
      isNull = widget.stores == null;
      if (!isNull) {
        length = widget.stores!.length;
      }
    } else {
      isNull = widget.items == null;
      if (!isNull) {
        length = widget.items!.length;
      }
    }

    final bool isGridMode = widget.isGrid || widget.isFavourite;

    return Column(
      children: [
        !isNull
            ? length > 0
                  ? GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisSpacing: isGridMode
                            ? (widget.isStore
                                ? Dimensions.paddingSizeExtraSmall
                                : Dimensions.paddingSizeSmall)
                            : ResponsiveHelper.isDesktop(context)
                            ? Dimensions.paddingSizeExtremeLarge
                            : widget.stores != null
                            ? Dimensions.paddingSizeExtraSmall
                            : Dimensions.paddingSizeLarge,
                        mainAxisSpacing: isGridMode
                            ? (widget.isStore
                                ? 2
                                : Dimensions.paddingSizeSmall)
                            : ResponsiveHelper.isDesktop(context)
                            ? Dimensions.paddingSizeExtremeLarge
                            : widget.stores != null && widget.isStore
                            ? 2
                            : Dimensions.paddingSizeSmall,
                        mainAxisExtent: widget.itemExtent ??
                            (isGridMode
                                ? (widget.isStore
                                    ? (ResponsiveHelper.isMobile(context)
                                        ? 118
                                        : 125)
                                    : (ResponsiveHelper.isMobile(context)
                                        ? 168
                                        : 188))
                                : ResponsiveHelper.isDesktop(context) &&
                                      widget.isStore
                                ? 225
                                : ResponsiveHelper.isMobile(context)
                                ? widget.stores != null && widget.isStore
                                      ? 118
                                      : 105
                                : 118),
                        crossAxisCount: isGridMode
                            ? (ResponsiveHelper.isMobile(context)
                                  ? (widget.isStore ? 1 : 2)
                                  : 3)
                            : ResponsiveHelper.isMobile(context)
                            ? 1
                            : ResponsiveHelper.isDesktop(context) &&
                                  widget.stores != null
                            ? 3
                            : 3,
                      ),
                      physics: widget.isScrollable
                          ? const BouncingScrollPhysics()
                          : const NeverScrollableScrollPhysics(),
                      shrinkWrap: widget.isScrollable ? false : true,
                      itemCount: length,
                      padding: widget.padding,
                      itemBuilder: (context, index)  {
                        if (isGridMode) {
                          return widget.isStore
                              ? StoreCardWithDistance(
                                  store: widget.stores![index]!,
                                  fromAllStore: true,
                                )
                              : FavItemCardWidget(
                                  item: widget.items![index]!,
                                  index: index,
                                  length: length,
                                  isCampaign: widget.isCampaign,
                                  isFeatured: widget.isFeatured,
                                  inStore: widget.inStorePage,
                                  isCompact: isGridMode,
                                );
                        }
                        return widget.stores != null && widget.isStore
                            ? StoreCardWithDistance(
                                store: widget.stores![index]!,
                                fromAllStore: true,
                              )
                            : ItemWidget(
                                isStore: widget.isStore,
                                item: widget.isStore
                                    ? null
                                    : widget.items![index],
                                isFeatured: widget.isFeatured,
                                store: widget.isStore
                                    ? widget.stores![index]
                                    : null,
                                index: index,
                                length: length,
                                isCampaign: widget.isCampaign,
                                inStore: widget.inStorePage,
                              );
                      },
                    )
                  : NoDataScreen(
                      text:
                          widget.noDataText ??
                          (widget.isStore
                              ? Get.find<SplashController>()
                                        .configModel!
                                        .moduleConfig!
                                        .module!
                                        .showRestaurantText!
                                    ? 'no_restaurant_available'.tr
                                    : 'no_store_available'.tr
                              : 'no_item_available'.tr),
                    )
            : GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisSpacing: isGridMode
                      ? (widget.isStore
                          ? Dimensions.paddingSizeExtraSmall
                          : Dimensions.paddingSizeSmall)
                      : ResponsiveHelper.isDesktop(context)
                      ? Dimensions.paddingSizeExtremeLarge
                      : widget.isStore
                      ? Dimensions.paddingSizeExtraSmall
                      : Dimensions.paddingSizeLarge,
                  mainAxisSpacing: isGridMode
                      ? (widget.isStore
                          ? 2
                          : Dimensions.paddingSizeSmall)
                      : ResponsiveHelper.isDesktop(context)
                      ? Dimensions.paddingSizeExtremeLarge
                      : widget.isStore
                      ? 2
                      : Dimensions.paddingSizeSmall,
                  mainAxisExtent: widget.itemExtent ??
                      (isGridMode
                          ? (widget.isStore
                              ? (ResponsiveHelper.isMobile(context)
                                  ? 118
                                  : 125)
                              : (ResponsiveHelper.isMobile(context)
                                  ? 168
                                  : 188))
                          : ResponsiveHelper.isDesktop(context) &&
                                widget.isStore
                          ? 225
                          : ResponsiveHelper.isMobile(context)
                          ? widget.isStore
                                ? 118
                                : 105
                          : 118),
                  crossAxisCount: isGridMode
                      ? (ResponsiveHelper.isMobile(context)
                            ? (widget.isStore ? 1 : 2)
                            : 3)
                      : ResponsiveHelper.isMobile(context)
                      ? 1
                      : ResponsiveHelper.isDesktop(context) &&
                            widget.isStore
                      ? 3
                      : 3,
                ),
                physics: widget.isScrollable
                    ? const BouncingScrollPhysics()
                    : const NeverScrollableScrollPhysics(),
                shrinkWrap: widget.isScrollable ? false : true,
                itemCount: widget.shimmerLength,
                padding: widget.padding,
                itemBuilder: (context, index) {
                  if (isGridMode) {
                    return widget.isStore
                        ? const StoreCardWithDistanceShimmer(fromAllStore: true)
                        : FavItemCardShimmer(isCompact: isGridMode);
                  }
                  return widget.isStore
                      ? const StoreCardWithDistanceShimmer(fromAllStore: true)
                      : ItemShimmer(
                          isEnabled: isNull,
                          isStore: widget.isStore,
                          hasDivider: index != widget.shimmerLength - 1,
                        );
                },
              ),
      ],
    );
  }
}

class NewOnShimmerView extends StatelessWidget {
  const NewOnShimmerView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.zero,
      child: Stack(
        children: [
          Container(
            // width: fromAllStore ?  MediaQuery.of(context).size.width : 260,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
            ),
            child: Column(
              children: [
                Expanded(
                  flex: 1,
                  child: ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(Dimensions.radiusDefault),
                      topRight: Radius.circular(Dimensions.radiusDefault),
                    ),
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                          height: double.infinity,
                          width: double.infinity,
                          color: Theme.of(
                            context,
                          ).primaryColor.withValues(alpha: 0.1),
                        ),
                        Positioned(
                          top: 15,
                          right: 15,
                          child: Container(
                            padding: const EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Theme.of(
                                context,
                              ).cardColor.withValues(alpha: 0.8),
                            ),
                            child: Icon(
                              Icons.favorite_border,
                              color: Theme.of(context).primaryColor,
                              size: 20,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Column(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Padding(
                          padding: const EdgeInsets.only(left: 95),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Container(
                                  height: 5,
                                  width: 100,
                                  color: Theme.of(context).cardColor,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.location_on_outlined,
                                    color: Colors.blue,
                                    size: 15,
                                  ),
                                  const SizedBox(
                                    width: Dimensions.paddingSizeExtraSmall,
                                  ),
                                  Expanded(
                                    child: Container(
                                      height: 10,
                                      width: 100,
                                      color: Theme.of(context).cardColor,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 3,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: Dimensions.paddingSizeDefault,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                height: 10,
                                width: 70,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 3,
                                  horizontal: Dimensions.paddingSizeSmall,
                                ),
                                decoration: BoxDecoration(
                                  color: Theme.of(
                                    context,
                                  ).primaryColor.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(
                                    Dimensions.radiusLarge,
                                  ),
                                ),
                              ),
                              Container(
                                height: 20,
                                width: 65,
                                decoration: BoxDecoration(
                                  color: Theme.of(context).cardColor,
                                  borderRadius: BorderRadius.circular(
                                    Dimensions.radiusSmall,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: 60,
            left: 15,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: 65,
                  width: 65,
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

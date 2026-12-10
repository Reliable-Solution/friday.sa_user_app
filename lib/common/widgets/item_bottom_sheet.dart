import 'package:friday_sa/common/widgets/custom_asset_image_widget.dart';
import 'package:friday_sa/common/widgets/custom_tool_tip_widget.dart';
import 'package:friday_sa/features/cart/controllers/cart_controller.dart';
import 'package:friday_sa/features/item/controllers/item_controller.dart';
import 'package:friday_sa/features/splash/controllers/splash_controller.dart';
import 'package:friday_sa/features/favourite/controllers/favourite_controller.dart';
import 'package:friday_sa/features/checkout/domain/models/place_order_body_model.dart';
import 'package:friday_sa/features/cart/domain/models/cart_model.dart';
import 'package:friday_sa/features/item/domain/models/item_model.dart';
import 'package:friday_sa/common/models/module_model.dart';
import 'package:friday_sa/helper/auth_helper.dart';
import 'package:friday_sa/helper/date_converter.dart';
import 'package:friday_sa/helper/price_converter.dart';
import 'package:friday_sa/helper/responsive_helper.dart';
import 'package:friday_sa/helper/route_helper.dart';
import 'package:friday_sa/util/dimensions.dart';
import 'package:friday_sa/util/images.dart';
import 'package:friday_sa/util/styles.dart';
import 'package:friday_sa/common/widgets/confirmation_dialog.dart';
import 'package:friday_sa/common/widgets/custom_button.dart';
import 'package:friday_sa/common/widgets/custom_image.dart';
import 'package:friday_sa/common/widgets/custom_snackbar.dart';
import 'package:friday_sa/common/widgets/discount_tag.dart';
import 'package:friday_sa/common/widgets/quantity_button.dart';
import 'package:friday_sa/common/widgets/rating_bar.dart';
import 'package:friday_sa/features/checkout/screens/checkout_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../features/store/controllers/store_controller.dart';
import '../../features/store/domain/models/store_model.dart' as store_model;

class ItemBottomSheet extends StatefulWidget {
  const ItemBottomSheet({
    super.key,
    required this.item,
    this.isCampaign = false,
    this.cart,
    this.cartIndex,
    this.inStorePage = false,
  });
  final Item? item;
  final bool isCampaign;
  final CartModel? cart;
  final int? cartIndex;
  final bool inStorePage;

  @override
  State<ItemBottomSheet> createState() => _ItemBottomSheetState();
}

class _ItemBottomSheetState extends State<ItemBottomSheet> {
  bool _newVariation = false;
  int? _initialQuantity;
  List<int>? _initialVariationIndex;
  List<List<bool?>>? _initialSelectedVariations;
  List<bool>? _initialAddOnActiveList;
  List<int?>? _initialAddOnQtyList;
  int _lastCartIndex = -2;

  void _initInitialState() {
    ItemController itemController = Get.find<ItemController>();
    _initialQuantity = itemController.quantity;
    _initialVariationIndex = itemController.variationIndex != null
        ? List.from(itemController.variationIndex!)
        : null;
    _initialSelectedVariations = itemController.selectedVariations
        .map((list) => List<bool?>.from(list))
        .toList();
    _initialAddOnActiveList = List.from(itemController.addOnActiveList);
    _initialAddOnQtyList = List.from(itemController.addOnQtyList);
  }

  bool _areListsEqual(List? list1, List? list2) {
    if (list1 == null && list2 == null) return true;
    if (list1 == null || list2 == null) return false;
    if (list1.length != list2.length) return false;
    for (int i = 0; i < list1.length; i++) {
      if (list1[i] is List && list2[i] is List) {
        if (!_areListsEqual(list1[i], list2[i])) return false;
      } else if (list1[i] != list2[i]) {
        return false;
      }
    }
    return true;
  }

  @override
  void initState() {
    super.initState();

    if (Get.find<SplashController>().module == null) {
      if (Get.find<SplashController>().cacheModule != null) {
        Get.find<SplashController>().setCacheConfigModule(
          Get.find<SplashController>().cacheModule,
        );
      }
    }
    _newVariation =
        Get.find<SplashController>()
            .getModuleConfig(widget.item!.moduleType)
            .newVariation ??
        false;
    Get.find<ItemController>().initData(widget.item, widget.cart);
    Get.find<StoreController>().getStoreDetails(
      store_model.Store(id: widget.item!.storeId),
      false,
      fromCart: widget.cart != null,
    );
    _initInitialState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 550,
      margin: EdgeInsets.only(top: GetPlatform.isWeb ? 0 : 30),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: GetPlatform.isWeb
            ? const BorderRadius.all(Radius.circular(Dimensions.radiusDefault))
            : const BorderRadius.vertical(
                top: Radius.circular(Dimensions.radiusExtraLarge),
              ),
      ),
      child: GetBuilder<ItemController>(
        builder: (itemController) {
          if (_lastCartIndex != itemController.cartIndex) {
            _lastCartIndex = itemController.cartIndex;
            _initInitialState();
          }

          bool isChanged = false;
          if (itemController.cartIndex != -1) {
            bool quantityChanged = _initialQuantity != itemController.quantity;
            bool variationsChanged = !_areListsEqual(
              _initialVariationIndex,
              itemController.variationIndex,
            );
            bool foodVariationsChanged = !_areListsEqual(
              _initialSelectedVariations,
              itemController.selectedVariations,
            );
            bool addonsActiveChanged = !_areListsEqual(
              _initialAddOnActiveList,
              itemController.addOnActiveList,
            );
            bool addonsQtyChanged = !_areListsEqual(
              _initialAddOnQtyList,
              itemController.addOnQtyList,
            );

            isChanged =
                quantityChanged ||
                variationsChanged ||
                foodVariationsChanged ||
                addonsActiveChanged ||
                addonsQtyChanged;
          }

          num? startingPrice;
          num? endingPrice;
          if (widget.item!.choiceOptions!.isNotEmpty &&
              widget.item!.foodVariations!.isEmpty &&
              !_newVariation) {
            List<num?> priceList = [];
            for (var variation in widget.item!.variations!) {
              priceList.add(variation.price);
            }
            priceList.sort((a, b) => a!.compareTo(b!));
            startingPrice = priceList[0];
            if (priceList[0]! < priceList[priceList.length - 1]!) {
              endingPrice = priceList[priceList.length - 1];
            }
          } else {
            startingPrice = widget.item!.price;
          }

          num? price = widget.item!.price;
          num variationPrice = 0;
          Variation? variation;
          num? initialDiscount =
              (widget.isCampaign || widget.item!.storeDiscount == 0)
              ? widget.item!.discount
              : widget.item!.storeDiscount;
          num? discount = (widget.isCampaign || widget.item!.storeDiscount == 0)
              ? widget.item!.discount
              : widget.item!.storeDiscount;
          String? discountType =
              (widget.isCampaign || widget.item!.storeDiscount == 0)
              ? widget.item!.discountType
              : 'percent';
          int? stock = widget.item!.stock ?? 0;

          if (discountType == 'amount') {
            discount = discount! * itemController.quantity!;
          }

          if (_newVariation) {
            for (
              int index = 0;
              index < widget.item!.foodVariations!.length;
              index++
            ) {
              for (
                int i = 0;
                i < widget.item!.foodVariations![index].variationValues!.length;
                i++
              ) {
                if (itemController.selectedVariations[index][i]!) {
                  variationPrice += widget
                      .item!
                      .foodVariations![index]
                      .variationValues![i]
                      .optionPrice!;
                }
              }
            }
          } else {
            List<String> variationList = [];
            for (
              int index = 0;
              index < widget.item!.choiceOptions!.length;
              index++
            ) {
              variationList.add(
                widget
                    .item!
                    .choiceOptions![index]
                    .options![itemController.variationIndex![index]]
                    .replaceAll(' ', ''),
              );
            }
            String variationType = '';
            bool isFirst = true;
            for (var variation in variationList) {
              if (isFirst) {
                variationType = '$variationType$variation';
                isFirst = false;
              } else {
                variationType = '$variationType-$variation';
              }
            }

            for (Variation variations in widget.item!.variations!) {
              if (variations.type == variationType) {
                price = variations.price;
                variation = variations;
                stock = variations.stock;
                break;
              }
            }
          }

          price = price! + variationPrice;
          num priceWithDiscount = PriceConverter.convertWithDiscount(
            price,
            discount,
            discountType,
          )!;
          num addonsCost = 0;
          List<AddOn> addOnIdList = [];
          List<AddOns> addOnsList = [];
          for (int index = 0; index < widget.item!.addOns!.length; index++) {
            if (itemController.addOnActiveList[index]) {
              addonsCost =
                  addonsCost +
                  (widget.item!.addOns![index].price! *
                      itemController.addOnQtyList[index]!);
              addOnIdList.add(
                AddOn(
                  id: widget.item!.addOns![index].id,
                  quantity: itemController.addOnQtyList[index],
                ),
              );
              addOnsList.add(widget.item!.addOns![index]);
            }
          }
          priceWithDiscount = priceWithDiscount;
          num? priceWithDiscountAndAddons = priceWithDiscount + addonsCost;
          bool isAvailable = DateConverter.isAvailable(
            widget.item!.availableTimeStarts,
            widget.item!.availableTimeEnds,
          );

          return ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(context).size.height * 0.9,
            ),
            child: Stack(
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(height: Dimensions.paddingSizeLarge),

                    Flexible(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.only(
                          left: Dimensions.paddingSizeDefault,
                          bottom: Dimensions.paddingSizeDefault,
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Padding(
                              padding: EdgeInsets.only(
                                right: Dimensions.paddingSizeDefault,
                                top: ResponsiveHelper.isDesktop(context)
                                    ? 0
                                    : Dimensions.paddingSizeDefault,
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  //Product
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      InkWell(
                                        onTap: widget.isCampaign
                                            ? null
                                            : () {
                                                if (!widget.isCampaign) {
                                                  Get.toNamed(
                                                    RouteHelper.getItemImagesRoute(
                                                      widget.item!,
                                                    ),
                                                  );
                                                }
                                              },
                                        child: Stack(
                                          children: [
                                            ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(
                                                    Dimensions.radiusSmall,
                                                  ),
                                              child: CustomImage(
                                                image:
                                                    '${widget.item!.imageFullUrl}',
                                                width:
                                                    ResponsiveHelper.isMobile(
                                                      context,
                                                    )
                                                    ? 100
                                                    : 140,
                                                height:
                                                    ResponsiveHelper.isMobile(
                                                      context,
                                                    )
                                                    ? 100
                                                    : 140,
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                            DiscountTag(
                                              discount: initialDiscount,
                                              discountType: discountType,
                                              fromTop: 20,
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              widget.item!.name!,
                                              style: robotoMedium.copyWith(
                                                fontSize:
                                                    Dimensions.fontSizeLarge,
                                              ),
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                            InkWell(
                                              onTap: () {
                                                if (widget.inStorePage) {
                                                  Get.back();
                                                } else {
                                                  Get.back();
                                                  Get.find<CartController>()
                                                      .forcefullySetModule(
                                                        widget.item!.moduleId!,
                                                      );
                                                  Get.toNamed(
                                                    RouteHelper.getStoreRoute(
                                                      id: widget.item!.storeId,
                                                      page: 'item',
                                                    ),
                                                  );
                                                  Get.offNamed(
                                                    RouteHelper.getStoreRoute(
                                                      id: widget.item!.storeId,
                                                      page: 'item',
                                                    ),
                                                  );
                                                }
                                              },
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.fromLTRB(
                                                      0,
                                                      5,
                                                      5,
                                                      5,
                                                    ),
                                                child: Text(
                                                  widget.item!.storeName!,
                                                  style: robotoRegular.copyWith(
                                                    fontSize: Dimensions
                                                        .fontSizeSmall,
                                                    color: Theme.of(
                                                      context,
                                                    ).primaryColor,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            !widget.isCampaign
                                                ? RatingBar(
                                                    rating: widget
                                                        .item!
                                                        .avgRating
                                                        ?.toDouble(),
                                                    size: 15,
                                                    ratingCount: widget
                                                        .item!
                                                        .ratingCount,
                                                  )
                                                : const SizedBox(),
                                            Text(
                                              PriceConverter.convertPrice(
                                                PriceConverter.convertWithDiscount(
                                                  price,
                                                  initialDiscount,
                                                  discountType,
                                                ),
                                              ),
                                              style: robotoMedium.copyWith(
                                                fontSize:
                                                    Dimensions.fontSizeLarge,
                                              ),
                                            ),
                                            price > priceWithDiscount
                                                ? Text(
                                                    PriceConverter.convertPrice(price),
                                                    style: robotoMedium
                                                        .copyWith(
                                                          color: Theme.of(
                                                            context,
                                                          ).disabledColor,
                                                          decoration:
                                                              TextDecoration
                                                                  .lineThrough,
                                                        ),
                                                  )
                                                : const SizedBox(),
                                          ],
                                        ),
                                      ),
                                      Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.end,
                                        children: [
                                          widget.isCampaign
                                              ? const SizedBox(height: 25)
                                              : GetBuilder<FavouriteController>(
                                                  builder: (wishList) {
                                                    return InkWell(
                                                      onTap: () {
                                                        if (AuthHelper.isLoggedIn()) {
                                                          wishList.wishItemIdList
                                                                  .contains(
                                                                    widget
                                                                        .item!
                                                                        .id,
                                                                  )
                                                              ? wishList
                                                                    .removeFromFavouriteList(
                                                                      widget
                                                                          .item!
                                                                          .id,
                                                                      false,
                                                                      getXSnackBar:
                                                                          true,
                                                                    )
                                                              : wishList
                                                                    .addToFavouriteList(
                                                                      widget
                                                                          .item,
                                                                      null,
                                                                      false,
                                                                      getXSnackBar:
                                                                          true,
                                                                    );
                                                        } else {
                                                          showCustomSnackBar(
                                                            'you_are_not_logged_in'
                                                                .tr,
                                                            getXSnackBar: true,
                                                          );
                                                        }
                                                      },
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
                                                                    alpha: 0.05,
                                                                  ),
                                                        ),
                                                        padding:
                                                            const EdgeInsets.all(
                                                              Dimensions
                                                                  .paddingSizeSmall,
                                                            ),
                                                        margin: const EdgeInsets.only(
                                                          top: Dimensions
                                                              .paddingSizeSmall,
                                                        ),
                                                        child: Icon(
                                                          wishList.wishItemIdList
                                                                  .contains(
                                                                    widget
                                                                        .item!
                                                                        .id,
                                                                  )
                                                              ? Icons.favorite
                                                              : Icons
                                                                    .favorite_border,
                                                          color:
                                                              wishList
                                                                  .wishItemIdList
                                                                  .contains(
                                                                    widget
                                                                        .item!
                                                                        .id,
                                                                  )
                                                              ? Theme.of(
                                                                  context,
                                                                ).primaryColor
                                                              : Theme.of(
                                                                  context,
                                                                ).disabledColor,
                                                        ),
                                                      ),
                                                    );
                                                  },
                                                ),
                                          const SizedBox(
                                            height:
                                                Dimensions.paddingSizeDefault,
                                          ),
                                          widget.item!.isStoreHalalActive! &&
                                                  widget.item!.isHalalItem!
                                              ? Padding(
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        vertical: Dimensions
                                                            .paddingSizeSmall,
                                                        horizontal: Dimensions
                                                            .paddingSizeExtraSmall,
                                                      ),
                                                  child: CustomToolTip(
                                                    message:
                                                        'this_is_a_halal_food'
                                                            .tr,
                                                    preferredDirection:
                                                        AxisDirection.up,
                                                    child:
                                                        const CustomAssetImageWidget(
                                                          Images.halalTag,
                                                          height: 35,
                                                          width: 35,
                                                        ),
                                                  ),
                                                )
                                              : const SizedBox(),
                                        ],
                                      ),
                                    ],
                                  ),

                                  const SizedBox(
                                    height: Dimensions.paddingSizeLarge,
                                  ),

                                  (widget.item!.description != null &&
                                          widget.item!.description!.isNotEmpty)
                                      ? Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text(
                                                  'description'.tr,
                                                  style: robotoBold.copyWith(
                                                    fontSize: Dimensions
                                                        .fontSizeLarge,
                                                  ),
                                                ),
                                                ((Get.find<SplashController>()
                                                                .configModel!
                                                                .moduleConfig!
                                                                .module!
                                                                .unit! &&
                                                            widget
                                                                    .item!
                                                                    .unitType !=
                                                                null) ||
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
                                                                .toggleVegNonVeg!))
                                                    ? Container(
                                                        padding: const EdgeInsets.symmetric(
                                                          vertical: Dimensions
                                                              .paddingSizeExtraSmall,
                                                          horizontal: Dimensions
                                                              .paddingSizeSmall,
                                                        ),
                                                        decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                Dimensions
                                                                    .radiusExtraLarge,
                                                              ),
                                                          color: Theme.of(
                                                            context,
                                                          ).cardColor,
                                                          boxShadow: [
                                                            BoxShadow(
                                                              color:
                                                                  Theme.of(
                                                                        context,
                                                                      )
                                                                      .primaryColor
                                                                      .withValues(
                                                                        alpha:
                                                                            0.2,
                                                                      ),
                                                              blurRadius: 5,
                                                            ),
                                                          ],
                                                        ),
                                                        child:
                                                            Get.find<
                                                                  SplashController
                                                                >()
                                                                .configModel!
                                                                .moduleConfig!
                                                                .module!
                                                                .unit!
                                                            ? Text(
                                                                widget
                                                                        .item!
                                                                        .unitType ??
                                                                    '',
                                                                style: robotoMedium.copyWith(
                                                                  fontSize:
                                                                      Dimensions
                                                                          .fontSizeExtraSmall,
                                                                  color: Theme.of(
                                                                    context,
                                                                  ).primaryColor,
                                                                ),
                                                              )
                                                            : Row(
                                                                children: [
                                                                  Image.asset(
                                                                    widget.item!.veg ==
                                                                            1
                                                                        ? Images
                                                                              .vegLogo
                                                                        : Images
                                                                              .nonVegLogo,
                                                                    height: 20,
                                                                    width: 20,
                                                                  ),
                                                                  const SizedBox(
                                                                    width: Dimensions
                                                                        .paddingSizeSmall,
                                                                  ),
                                                                  Text(
                                                                    widget.item!.veg ==
                                                                            1
                                                                        ? 'veg'
                                                                              .tr
                                                                        : 'non_veg'
                                                                              .tr,
                                                                    style: robotoMedium.copyWith(
                                                                      fontSize:
                                                                          Dimensions
                                                                              .fontSizeDefault,
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                      )
                                                    : const SizedBox(),
                                              ],
                                            ),
                                            const SizedBox(
                                              height: Dimensions
                                                  .paddingSizeExtraSmall,
                                            ),
                                            Text(
                                              widget.item!.description!,
                                              style: robotoRegular.copyWith(
                                                color: Theme.of(context)
                                                    .textTheme
                                                    .bodyLarge!
                                                    .color
                                                    ?.withValues(alpha: 0.5),
                                              ),
                                            ),
                                            const SizedBox(
                                              height:
                                                  Dimensions.paddingSizeLarge,
                                            ),
                                          ],
                                        )
                                      : const SizedBox(),

                                  (widget.item!.nutritionsName != null &&
                                          widget
                                              .item!
                                              .nutritionsName!
                                              .isNotEmpty)
                                      ? Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'nutrition_details'.tr,
                                              style: robotoBold.copyWith(
                                                fontSize:
                                                    Dimensions.fontSizeLarge,
                                              ),
                                            ),
                                            const SizedBox(
                                              height: Dimensions
                                                  .paddingSizeExtraSmall,
                                            ),
                                            Wrap(
                                              children: List.generate(
                                                widget
                                                    .item!
                                                    .nutritionsName!
                                                    .length,
                                                (index) {
                                                  return Text(
                                                    '${widget.item!.nutritionsName![index]}${widget.item!.nutritionsName!.length - 1 == index ? '.' : ', '}',
                                                    style: robotoRegular
                                                        .copyWith(
                                                          color:
                                                              Theme.of(context)
                                                                  .textTheme
                                                                  .bodyLarge!
                                                                  .color
                                                                  ?.withValues(
                                                                    alpha: 0.5,
                                                                  ),
                                                        ),
                                                  );
                                                },
                                              ),
                                            ),
                                            const SizedBox(
                                              height:
                                                  Dimensions.paddingSizeLarge,
                                            ),
                                          ],
                                        )
                                      : const SizedBox(),

                                  (widget.item!.allergiesName != null &&
                                          widget
                                              .item!
                                              .allergiesName!
                                              .isNotEmpty)
                                      ? Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'allergic_ingredients'.tr,
                                              style: robotoBold.copyWith(
                                                fontSize:
                                                    Dimensions.fontSizeLarge,
                                              ),
                                            ),
                                            const SizedBox(
                                              height: Dimensions
                                                  .paddingSizeExtraSmall,
                                            ),
                                            Wrap(
                                              children: List.generate(
                                                widget
                                                    .item!
                                                    .allergiesName!
                                                    .length,
                                                (index) {
                                                  return Text(
                                                    '${widget.item!.allergiesName![index]}${widget.item!.allergiesName!.length - 1 == index ? '.' : ', '}',
                                                    style: robotoRegular
                                                        .copyWith(
                                                          color:
                                                              Theme.of(context)
                                                                  .textTheme
                                                                  .bodyLarge!
                                                                  .color
                                                                  ?.withValues(
                                                                    alpha: 0.5,
                                                                  ),
                                                        ),
                                                  );
                                                },
                                              ),
                                            ),
                                            const SizedBox(
                                              height:
                                                  Dimensions.paddingSizeLarge,
                                            ),
                                          ],
                                        )
                                      : const SizedBox(),

                                  (widget.item!.genericName != null &&
                                          widget.item!.genericName!.isNotEmpty)
                                      ? Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'generic_name'.tr,
                                              style: robotoBold.copyWith(
                                                fontSize:
                                                    Dimensions.fontSizeLarge,
                                              ),
                                            ),
                                            const SizedBox(
                                              height: Dimensions
                                                  .paddingSizeExtraSmall,
                                            ),
                                            Wrap(
                                              children: List.generate(
                                                widget
                                                    .item!
                                                    .genericName!
                                                    .length,
                                                (index) {
                                                  return Text(
                                                    '${widget.item!.genericName![index]}${widget.item!.genericName!.length - 1 == index ? '.' : ', '}',
                                                    style: robotoRegular
                                                        .copyWith(
                                                          color:
                                                              Theme.of(context)
                                                                  .textTheme
                                                                  .bodyLarge!
                                                                  .color
                                                                  ?.withValues(
                                                                    alpha: 0.5,
                                                                  ),
                                                        ),
                                                  );
                                                },
                                              ),
                                            ),
                                            const SizedBox(
                                              height:
                                                  Dimensions.paddingSizeLarge,
                                            ),
                                          ],
                                        )
                                      : const SizedBox(),

                                  // Variation
                                  _newVariation
                                      ? NewVariationView(
                                          item: widget.item,
                                          itemController: itemController,
                                          discount: initialDiscount,
                                          discountType: discountType,
                                          showOriginalPrice:
                                              (price > priceWithDiscount) &&
                                              (discountType == 'percent'),
                                        )
                                      : VariationView(
                                          item: widget.item,
                                          itemController: itemController,
                                        ),
                                  SizedBox(
                                    height:
                                        (Get.find<SplashController>()
                                                .configModel!
                                                .moduleConfig!
                                                .module!
                                                .addOn! &&
                                            widget.item!.addOns!.isNotEmpty)
                                        ? Dimensions.paddingSizeLarge
                                        : 0,
                                  ),

                                  // Addons
                                  (Get.find<SplashController>()
                                              .configModel!
                                              .moduleConfig!
                                              .module!
                                              .addOn! &&
                                          widget.item!.addOns!.isNotEmpty)
                                      ? AddonView(
                                          itemController: itemController,
                                          item: widget.item!,
                                        )
                                      : const SizedBox(),

                                  isAvailable
                                      ? const SizedBox()
                                      : Container(
                                          alignment: Alignment.center,
                                          padding: const EdgeInsets.all(
                                            Dimensions.paddingSizeSmall,
                                          ),
                                          margin: const EdgeInsets.only(
                                            bottom: Dimensions.paddingSizeSmall,
                                          ),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              Dimensions.radiusSmall,
                                            ),
                                            color: Theme.of(context)
                                                .primaryColor
                                                .withValues(alpha: 0.1),
                                          ),
                                          child: Column(
                                            children: [
                                              Text(
                                                'not_available_now'.tr,
                                                style: robotoMedium.copyWith(
                                                  color: Theme.of(
                                                    context,
                                                  ).primaryColor,
                                                  fontSize:
                                                      Dimensions.fontSizeLarge,
                                                ),
                                              ),
                                              Text(
                                                '${'available_will_be'.tr} ${DateConverter.convertTimeToTime(widget.item!.availableTimeStarts!)} '
                                                '- ${DateConverter.convertTimeToTime(widget.item!.availableTimeEnds!)}',
                                                style: robotoRegular,
                                              ),
                                            ],
                                          ),
                                        ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    ///Bottom side..
                    (!widget.item!.scheduleOrder! && !isAvailable)
                        ? const SizedBox()
                        : Container(
                            decoration: BoxDecoration(
                              color: Theme.of(context).cardColor,
                              borderRadius: GetPlatform.isWeb
                                  ? const BorderRadius.only(
                                      bottomLeft: Radius.circular(20),
                                      bottomRight: Radius.circular(40),
                                    )
                                  : const BorderRadius.all(Radius.circular(0)),
                              boxShadow: ResponsiveHelper.isDesktop(context)
                                  ? null
                                  : const [
                                      BoxShadow(
                                        color: Colors.black12,
                                        blurRadius: 5,
                                        spreadRadius: 1,
                                      ),
                                    ],
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: Dimensions.paddingSizeDefault,
                              vertical: Dimensions.paddingSizeDefault,
                            ),
                            child: Column(
                              children: [
                                Builder(
                                  builder: (context) {
                                    num? cost =
                                        PriceConverter.convertWithDiscount(
                                          price! * itemController.quantity!,
                                          discount,
                                          discountType,
                                        );
                                    num withAddonCost = cost! + addonsCost;
                                    return Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          '${'total_amount'.tr}:',
                                          style: robotoMedium.copyWith(
                                            fontSize:
                                                Dimensions.fontSizeDefault,
                                            color: Theme.of(
                                              context,
                                            ).primaryColor,
                                          ),
                                        ),
                                        const SizedBox(
                                          width:
                                              Dimensions.paddingSizeExtraSmall,
                                        ),
                                        Row(
                                          children: [
                                            discount! > 0
                                                ? PriceConverter.convertAnimationPrice(
                                                    (price *
                                                            itemController
                                                                .quantity!) +
                                                        addonsCost,
                                                    textStyle: robotoMedium
                                                        .copyWith(
                                                          color: Theme.of(
                                                            context,
                                                          ).disabledColor,
                                                          fontSize: Dimensions
                                                              .fontSizeSmall,
                                                          decoration:
                                                              TextDecoration
                                                                  .lineThrough,
                                                        ),
                                                  )
                                                : const SizedBox(),
                                            const SizedBox(
                                              width: Dimensions
                                                  .paddingSizeExtraSmall,
                                            ),
                                            PriceConverter.convertAnimationPrice(
                                              withAddonCost,
                                              textStyle: robotoBold.copyWith(
                                                color: Theme.of(
                                                  context,
                                                ).primaryColor,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    );
                                  },
                                ),
                                if (itemController.stockError != null)
                                  Container(
                                    width: double.infinity,
                                    padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeExtraSmall, horizontal: Dimensions.paddingSizeSmall),
                                    margin: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeExtraSmall),
                                    decoration: BoxDecoration(
                                      color: Theme.of(context).colorScheme.error.withValues(alpha: 0.1),
                                      borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                                      border: Border.all(color: Theme.of(context).colorScheme.error.withValues(alpha: 0.2), width: 0.5),
                                    ),
                                    child: Row(children: [
                                      Icon(Icons.info_outline, color: Theme.of(context).colorScheme.error, size: 18),
                                      const SizedBox(width: Dimensions.paddingSizeSmall),
                                      Expanded(
                                        child: Text(
                                          itemController.stockError!,
                                          style: robotoMedium.copyWith(color: Theme.of(context).colorScheme.error, fontSize: Dimensions.fontSizeSmall),
                                        ),
                                      ),
                                    ]),
                                  ),
                                const SizedBox(
                                  height: Dimensions.paddingSizeSmall,
                                ),
                                SafeArea(
                                  child: Row(
                                    children: [
                                      // Quantity
                                      Row(
                                        children: [
                                          QuantityButton(
                                            onTap: () {
                                              if (itemController.cartIndex !=
                                                      -1 ||
                                                  (widget.cartIndex != null &&
                                                      widget.cartIndex != -1)) {
                                                if (itemController.quantity! >
                                                    1) {
                                                  itemController.setQuantity(
                                                    false,
                                                    stock,
                                                    widget.item!.quantityLimit,
                                                    getxSnackBar: true,
                                                  );
                                                } else {
                                                  int index =
                                                      itemController
                                                              .cartIndex !=
                                                          -1
                                                      ? itemController.cartIndex
                                                      : (widget.cartIndex ??
                                                            -1);
                                                  if (index != -1) {
                                                    Get.find<CartController>()
                                                        .removeFromCart(
                                                          index,
                                                          item: widget.item,
                                                        );
                                                  }
                                                  Get.back();
                                                }
                                              } else {
                                                if (itemController.quantity! >
                                                    0) {
                                                  itemController.setQuantity(
                                                    false,
                                                    stock,
                                                    widget.item!.quantityLimit,
                                                    getxSnackBar: true,
                                                  );
                                                }
                                              }
                                            },
                                            isIncrement: false,
                                            fromSheet: true,
                                            showRemoveIcon:
                                                itemController.quantity == 1,
                                          ),
                                          Text(
                                            itemController.quantity.toString(),
                                            style: robotoMedium.copyWith(
                                              fontSize:
                                                  Dimensions.fontSizeLarge,
                                            ),
                                          ),
                                          QuantityButton(
                                            onTap: ((Get.find<SplashController>().configModel?.moduleConfig?.module?.stock ?? false) && (stock ?? 0) <= 0)
                                                ? () => showCustomSnackBar('out_of_stock'.tr)
                                                : () =>
                                                itemController.setQuantity(
                                                  true,
                                                  stock,
                                                  widget.item!.quantityLimit,
                                                  getxSnackBar: true,
                                                ),
                                            isIncrement: true,
                                            fromSheet: true,
                                            color: ((Get.find<SplashController>().configModel?.moduleConfig?.module?.stock ?? false) && (stock ?? 0) <= 0)
                                                ? Theme.of(context).disabledColor
                                                : null,
                                          ),
                                        ],
                                      ),
                                      const SizedBox(
                                        width: Dimensions.paddingSizeSmall,
                                      ),

                                      Expanded(
                                        child: GetBuilder<StoreController>(
                                          builder: (storeController) {
                                             bool isStoreClosed = (widget.item!.storeOpen == 0 || widget.item!.storeActive == false) ||
                                                 ((widget.cart != null ? storeController.cartStore : storeController.store) != null &&
                                                 ((widget.cart != null ? storeController.cartStore : storeController.store)!.open == 0 ||
                                                 (widget.cart != null ? storeController.cartStore : storeController.store)!.active == false));


                                            return GetBuilder<CartController>(
                                              builder: (cartController) {
                                                return CustomButton(
                                                  width:
                                                      ResponsiveHelper.isDesktop(
                                                        context,
                                                      )
                                                      ? MediaQuery.of(
                                                              context,
                                                            ).size.width /
                                                            2.0
                                                      : null,
                                                  /*buttonText: isCampaign ? 'order_now'.tr : isExistInCart ? 'already_added_in_cart'.tr : fromCart
                                          ? 'update_in_cart'.tr : 'add_to_cart'.tr,*/
                                                  isLoading:
                                                      cartController.isLoading,
                                                  buttonText: isStoreClosed
                                                      ? 'this_store_is_closed_now'.tr
                                                      : (Get.find<SplashController>()
                                                              .configModel!
                                                              .moduleConfig!
                                                              .module!
                                                              .stock! &&
                                                          stock! <= 0)
                                                      ? 'out_of_stock'.tr
                                                      : widget.isCampaign
                                                      ? 'order_now'.tr
                                                      : (widget.cart != null ||
                                                            itemController
                                                                    .cartIndex !=
                                                                -1)
                                                      ? 'update_in_cart'.tr
                                                      : 'add_to_cart'.tr,
                                                  color: isStoreClosed
                                                      ? Theme.of(context).disabledColor
                                                      : (itemController.cartIndex !=
                                                              -1 &&
                                                          !isChanged)
                                                      ? Theme.of(
                                                          context,
                                                        ).disabledColor
                                                      : Theme.of(
                                                          context,
                                                        ).primaryColor,
                                                  onPressed: isStoreClosed ? null :
                                                      (stock! > 0 &&
                                                          (itemController
                                                                      .cartIndex !=
                                                                  -1
                                                              ? isChanged
                                                              : itemController
                                                                        .quantity! >
                                                                    0))
                                                      ? () async {
                                                      String? invalid;
                                                      if (_newVariation) {
                                                        for (
                                                          int index = 0;
                                                          index <
                                                              widget
                                                                  .item!
                                                                  .foodVariations!
                                                                  .length;
                                                          index++
                                                        ) {
                                                          if (!widget
                                                                  .item!
                                                                  .foodVariations![index]
                                                                  .multiSelect! &&
                                                              widget
                                                                  .item!
                                                                  .foodVariations![index]
                                                                  .required! &&
                                                              !itemController
                                                                  .selectedVariations[index]
                                                                  .contains(
                                                                    true,
                                                                  )) {
                                                            invalid =
                                                                '${'choose_a_variation_from'.tr} ${widget.item!.foodVariations![index].name}';
                                                            break;
                                                          } else if (widget
                                                                  .item!
                                                                  .foodVariations![index]
                                                                  .multiSelect! &&
                                                              (widget
                                                                      .item!
                                                                      .foodVariations![index]
                                                                      .required! ||
                                                                  itemController
                                                                      .selectedVariations[index]
                                                                      .contains(
                                                                        true,
                                                                      )) &&
                                                              widget
                                                                      .item!
                                                                      .foodVariations![index]
                                                                      .min! >
                                                                  itemController
                                                                      .selectedVariationLength(
                                                                        itemController
                                                                            .selectedVariations,
                                                                        index,
                                                                      )) {
                                                            invalid =
                                                                '${'select_minimum'.tr} ${widget.item!.foodVariations![index].min} '
                                                                '${'and_up_to'.tr} ${widget.item!.foodVariations![index].max} ${'options_from'.tr}'
                                                                ' ${widget.item!.foodVariations![index].name} ${'variation'.tr}';
                                                            break;
                                                          }
                                                        }
                                                      }

                                                      if (Get.find<
                                                                SplashController
                                                              >()
                                                              .moduleList !=
                                                          null) {
                                                        for (ModuleModel module
                                                            in Get.find<
                                                                  SplashController
                                                                >()
                                                                .moduleList!) {
                                                          if (module.id ==
                                                              widget
                                                                  .item!
                                                                  .moduleId) {
                                                            Get.find<
                                                                  SplashController
                                                                >()
                                                                .setModule(
                                                                  module,
                                                                );
                                                            break;
                                                          }
                                                        }
                                                      }

                                                      if (invalid != null) {
                                                        showCustomSnackBar(
                                                          invalid,
                                                          getXSnackBar: true,
                                                        );
                                                      } else {
                                                        CartModel
                                                        cartModel = CartModel(
                                                          null,
                                                          price,
                                                          priceWithDiscountAndAddons,
                                                          variation != null
                                                              ? [variation]
                                                              : [],
                                                          itemController
                                                              .selectedVariations,
                                                          price! -
                                                              PriceConverter.convertWithDiscount(
                                                                price,
                                                                discount,
                                                                discountType,
                                                              )!,
                                                          itemController
                                                              .quantity,
                                                          addOnIdList,
                                                          addOnsList,
                                                          widget.isCampaign,
                                                          stock,
                                                          widget.item,
                                                          widget
                                                              .item
                                                              ?.quantityLimit,
                                                        );

                                                        List<OrderVariation>
                                                        variations = _getSelectedVariations(
                                                          isFoodVariation:
                                                              Get.find<
                                                                    SplashController
                                                                  >()
                                                                  .getModuleConfig(
                                                                    widget
                                                                        .item!
                                                                        .moduleType,
                                                                  )
                                                                  .newVariation!,
                                                          foodVariations: widget
                                                              .item!
                                                              .foodVariations,
                                                          selectedVariations:
                                                              itemController
                                                                  .selectedVariations,
                                                        );
                                                        List<int?>
                                                        listOfAddOnId =
                                                            _getSelectedAddonIds(
                                                              addOnIdList:
                                                                  addOnIdList,
                                                            );
                                                        List<int?>
                                                        listOfAddOnQty =
                                                            _getSelectedAddonQtnList(
                                                              addOnIdList:
                                                                  addOnIdList,
                                                            );

                                                        OnlineCart
                                                        onlineCart = OnlineCart(
                                                          (widget.cart !=
                                                                      null ||
                                                                  itemController
                                                                          .cartIndex !=
                                                                      -1)
                                                              ? widget
                                                                        .cart
                                                                        ?.id ??
                                                                    cartController
                                                                        .cartList[itemController
                                                                            .cartIndex]
                                                                        .id
                                                              : null,
                                                          widget.isCampaign
                                                              ? null
                                                              : widget.item!.id,
                                                          widget.isCampaign
                                                              ? widget.item!.id
                                                              : null,
                                                          priceWithDiscountAndAddons
                                                              .toString(),
                                                          '',
                                                          variation != null
                                                              ? [variation]
                                                              : null,
                                                          Get.find<
                                                                    SplashController
                                                                  >()
                                                                  .getModuleConfig(
                                                                    widget
                                                                        .item!
                                                                        .moduleType,
                                                                  )
                                                                  .newVariation!
                                                              ? variations
                                                              : null,
                                                          itemController
                                                              .quantity,
                                                          listOfAddOnId,
                                                          addOnsList,
                                                          listOfAddOnQty,
                                                          'Item',
                                                        );

                                                        if (widget.isCampaign) {
                                                          Get.toNamed(
                                                            RouteHelper.getCheckoutRoute(
                                                              'campaign',
                                                            ),
                                                            arguments:
                                                                CheckoutScreen(
                                                                  storeId: null,
                                                                  fromCart:
                                                                      false,
                                                                  cartList: [
                                                                    cartModel,
                                                                  ],
                                                                ),
                                                          );
                                                        } else {
                                                          if (Get.find<
                                                                CartController
                                                              >()
                                                              .existAnotherStoreItem(
                                                                cartModel
                                                                    .item!
                                                                    .storeId,
                                                                Get.find<
                                                                              SplashController
                                                                            >()
                                                                            .module !=
                                                                        null
                                                                    ? Get.find<
                                                                            SplashController
                                                                          >()
                                                                          .module!
                                                                          .id
                                                                    : Get.find<
                                                                            SplashController
                                                                          >()
                                                                          .cacheModule!
                                                                          .id,
                                                              )) {
                                                            Get.dialog(
                                                              ConfirmationDialog(
                                                                icon: Images
                                                                    .warning,
                                                                title:
                                                                    'are_you_sure_to_reset'
                                                                        .tr,
                                                                description:
                                                                    Get.find<
                                                                          SplashController
                                                                        >()
                                                                        .configModel!
                                                                        .moduleConfig!
                                                                        .module!
                                                                        .showRestaurantText!
                                                                    ? 'if_you_continue'
                                                                          .tr
                                                                    : 'if_you_continue_without_another_store'
                                                                          .tr,
                                                                onYesPressed: () {
                                                                  Get.back();
                                                                  Get.find<
                                                                        CartController
                                                                      >()
                                                                      .clearCartOnline()
                                                                      .then((
                                                                        success,
                                                                      ) async {
                                                                        if (success) {
                                                                          await Get.find<
                                                                                CartController
                                                                              >()
                                                                              .addToCartOnline(
                                                                                onlineCart,
                                                                              );
                                                                          Navigator.pop(Get.context!);
                                                                          //showCartSnackBar();
                                                                        }
                                                                      });
                                                                },
                                                              ),
                                                              barrierDismissible:
                                                                  false,
                                                            );
                                                          } else {
                                                            if (widget.cart !=
                                                                    null ||
                                                                itemController
                                                                        .cartIndex !=
                                                                    -1) {
                                                              await Get.find<
                                                                    CartController
                                                                  >()
                                                                  .updateCartOnline(
                                                                    onlineCart,
                                                                  )
                                                                  .then((
                                                                    success,
                                                                  ) {
                                                                    if (success) {
                                                                      Navigator.pop(Get.context!);
                                                                    }
                                                                  });
                                                            } else {
                                                              await Get.find<
                                                                    CartController
                                                                  >()
                                                                  .addToCartOnline(
                                                                    onlineCart,
                                                                    )
                                                                  .then((
                                                                    success,
                                                                  ) {
                                                                    if (success) {
                                                                      Navigator.pop(Get.context!);
                                                                    }
                                                                  });
                                                            }

                                                            //showCartSnackBar();
                                                          }
                                                        }
                                                      }
                                                    }
                                                  : null,
                                               );
                                             },
                                           );
                                         },
                                       ),
                                     ),
                                   ],
                                 ),
                                ),
                              ],
                            ),
                          ),
                  ],
                ),
                Positioned(
                  top: 5,
                  right: 10,
                  child: InkWell(
                    onTap: Get.back,
                    child: Container(
                      padding: const EdgeInsets.all(
                        Dimensions.paddingSizeExtraSmall,
                      ),
                      decoration: BoxDecoration(
                        color: Theme.of(context).cardColor,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Theme.of(
                              context,
                            ).primaryColor.withValues(alpha: 0.3),
                            blurRadius: 5,
                          ),
                        ],
                      ),
                      child: const Icon(Icons.close, size: 14),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  List<OrderVariation> _getSelectedVariations({
    required bool isFoodVariation,
    required List<FoodVariation>? foodVariations,
    required List<List<bool?>> selectedVariations,
  }) {
    List<OrderVariation> variations = [];
    if (isFoodVariation) {
      for (int i = 0; i < foodVariations!.length; i++) {
        if (selectedVariations[i].contains(true)) {
          variations.add(
            OrderVariation(
              name: foodVariations[i].name,
              values: OrderVariationValue(label: []),
            ),
          );
          for (int j = 0; j < foodVariations[i].variationValues!.length; j++) {
            if (selectedVariations[i][j]!) {
              variations[variations.length - 1].values!.label!.add(
                foodVariations[i].variationValues![j].level,
              );
            }
          }
        }
      }
    }
    return variations;
  }

  List<int?> _getSelectedAddonIds({required List<AddOn> addOnIdList}) {
    List<int?> listOfAddOnId = [];
    for (var addOn in addOnIdList) {
      listOfAddOnId.add(addOn.id);
    }
    return listOfAddOnId;
  }

  List<int?> _getSelectedAddonQtnList({required List<AddOn> addOnIdList}) {
    List<int?> listOfAddOnQty = [];
    for (var addOn in addOnIdList) {
      listOfAddOnQty.add(addOn.quantity);
    }
    return listOfAddOnQty;
  }
}

class AddonView extends StatelessWidget {
  const AddonView({
    super.key,
    required this.item,
    required this.itemController,
  });
  final Item item;
  final ItemController itemController;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('addons'.tr, style: robotoMedium),
            Container(
              decoration: BoxDecoration(
                color: Theme.of(context).disabledColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
              ),
              padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
              child: Text(
                'optional'.tr,
                style: robotoRegular.copyWith(
                  color: Theme.of(context).hintColor,
                  fontSize: Dimensions.fontSizeSmall,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: Dimensions.paddingSizeExtraSmall),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.zero,
          itemCount: item.addOns!.length,
          itemBuilder: (context, index) {
            return InkWell(
              onTap: () {
                if (!itemController.addOnActiveList[index]) {
                  itemController.addAddOn(true, index);
                } else if (itemController.addOnQtyList[index] == 1) {
                  itemController.addAddOn(false, index);
                }
              },
              child: Padding(
                padding: const EdgeInsets.only(
                  bottom: Dimensions.paddingSizeExtraSmall,
                ),
                child: Row(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Checkbox(
                          value: itemController.addOnActiveList[index],
                          activeColor: Theme.of(context).primaryColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              Dimensions.radiusSmall,
                            ),
                          ),
                          onChanged: (bool? newValue) {
                            if (!itemController.addOnActiveList[index]) {
                              itemController.addAddOn(true, index);
                            } else if (itemController.addOnQtyList[index] ==
                                1) {
                              itemController.addAddOn(false, index);
                            }
                          },
                          visualDensity: const VisualDensity(
                            horizontal: -3,
                            vertical: -3,
                          ),
                          side: BorderSide(
                            width: 2,
                            color: Theme.of(context).hintColor,
                          ),
                        ),
                        Text(
                          item.addOns![index].name!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: itemController.addOnActiveList[index]
                              ? robotoMedium
                              : robotoRegular.copyWith(
                                  color: Theme.of(context).hintColor,
                                ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    Text(
                      item.addOns![index].price! > 0
                          ? PriceConverter.convertPrice(
                              item.addOns![index].price,
                            )
                          : 'free'.tr,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: itemController.addOnActiveList[index]
                          ? robotoMedium.copyWith(
                              fontSize: Dimensions.fontSizeSmall,
                            )
                          : robotoRegular.copyWith(
                              fontSize: Dimensions.fontSizeSmall,
                              color: Theme.of(context).disabledColor,
                            ),
                    ),
                    itemController.addOnActiveList[index]
                        ? Container(
                            height: 25,
                            width: 90,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(
                                Dimensions.radiusSmall,
                              ),
                              color: Theme.of(context).cardColor,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Expanded(
                                  child: InkWell(
                                    onTap: () {
                                      if (itemController.addOnQtyList[index]! >
                                          1) {
                                        itemController.setAddOnQuantity(
                                          false,
                                          index,
                                        );
                                      } else {
                                        itemController.addAddOn(false, index);
                                      }
                                    },
                                    child: Center(
                                      child: Icon(
                                        (itemController.addOnQtyList[index]! >
                                                1)
                                            ? Icons.remove
                                            : Icons.delete_outline_outlined,
                                        size: 18,
                                        color:
                                            (itemController
                                                    .addOnQtyList[index]! >
                                                1)
                                            ? Theme.of(context).primaryColor
                                            : Theme.of(
                                                context,
                                              ).colorScheme.error,
                                      ),
                                    ),
                                  ),
                                ),
                                Text(
                                  itemController.addOnQtyList[index].toString(),
                                  style: robotoMedium.copyWith(
                                    fontSize: Dimensions.fontSizeDefault,
                                  ),
                                ),
                                Expanded(
                                  child: InkWell(
                                    onTap: () => itemController
                                        .setAddOnQuantity(true, index),
                                    child: Center(
                                      child: Icon(
                                        Icons.add,
                                        size: 18,
                                        color: Theme.of(context).primaryColor,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )
                        : const SizedBox(),
                  ],
                ),
              ),
            );
          },
        ),
        const SizedBox(height: Dimensions.paddingSizeExtraSmall),
      ],
    );
  }
}

class VariationView extends StatelessWidget {
  const VariationView({
    super.key,
    required this.item,
    required this.itemController,
  });
  final Item? item;
  final ItemController itemController;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: item!.choiceOptions!.length,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.only(
        bottom: item!.choiceOptions!.isNotEmpty
            ? Dimensions.paddingSizeLarge
            : 0,
      ),
      itemBuilder: (context, index) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(item!.choiceOptions![index].title!, style: robotoMedium),
            const SizedBox(height: Dimensions.paddingSizeSmall),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                color: Theme.of(context).cardColor,
              ),
              padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
              child: ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.zero,
                itemCount: item!.choiceOptions![index].options!.length,
                itemBuilder: (context, i) {
                  return Padding(
                    padding: const EdgeInsets.only(
                      bottom: Dimensions.paddingSizeExtraSmall,
                    ),
                    child: InkWell(
                      onTap: () {
                        itemController.setCartVariationIndex(index, i, item);
                      },
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              item!.choiceOptions![index].options![i].trim(),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: robotoRegular,
                            ),
                          ),
                          const SizedBox(width: Dimensions.paddingSizeSmall),
                          Radio<int>(
                            value: i,
                            groupValue: itemController.variationIndex![index],
                            onChanged: (int? value) => itemController
                                .setCartVariationIndex(index, i, item),
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                            activeColor: Theme.of(context).primaryColor,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(
              height: index != item!.choiceOptions!.length - 1
                  ? Dimensions.paddingSizeLarge
                  : 0,
            ),
          ],
        );
      },
    );
  }
}

class NewVariationView extends StatelessWidget {
  const NewVariationView({
    super.key,
    required this.item,
    required this.itemController,
    required this.discount,
    required this.discountType,
    required this.showOriginalPrice,
  });
  final Item? item;
  final ItemController itemController;
  final num? discount;
  final String? discountType;
  final bool showOriginalPrice;

  @override
  Widget build(BuildContext context) {
    return item!.foodVariations != null
        ? ListView.builder(
            shrinkWrap: true,
            itemCount: item!.foodVariations!.length,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.only(
              bottom:
                  (item!.foodVariations != null &&
                      item!.foodVariations!.isNotEmpty)
                  ? Dimensions.paddingSizeLarge
                  : 0,
            ),
            itemBuilder: (context, index) {
              int selectedCount = 0;
              if (item!.foodVariations![index].required!) {
                for (var value in itemController.selectedVariations[index]) {
                  if (value == true) {
                    selectedCount++;
                  }
                }
              }
              return Container(
                padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                margin: EdgeInsets.only(
                  bottom: index != item!.foodVariations!.length - 1
                      ? Dimensions.paddingSizeLarge
                      : 0,
                ),
                decoration: BoxDecoration(
                  color: itemController.selectedVariations[index].contains(true)
                      ? Theme.of(context).primaryColor.withValues(alpha: 0.01)
                      : Theme.of(context).disabledColor.withValues(alpha: 0.05),
                  border: Border.all(
                    color:
                        itemController.selectedVariations[index].contains(true)
                        ? Theme.of(context).primaryColor
                        : Theme.of(context).disabledColor,
                    width: 0.5,
                  ),
                  borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          item!.foodVariations![index].name!,
                          style: robotoMedium.copyWith(
                            fontSize: Dimensions.fontSizeLarge,
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color:
                                item!.foodVariations![index].required! &&
                                    (item!.foodVariations![index].multiSelect!
                                            ? item!.foodVariations![index].min!
                                            : 1) >
                                        selectedCount
                                ? Theme.of(
                                    context,
                                  ).colorScheme.error.withValues(alpha: 0.1)
                                : Theme.of(
                                    context,
                                  ).disabledColor.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(
                              Dimensions.radiusSmall,
                            ),
                          ),
                          padding: const EdgeInsets.all(
                            Dimensions.paddingSizeExtraSmall,
                          ),
                          child: Text(
                            item!.foodVariations![index].required!
                                ? (item!.foodVariations![index].multiSelect!
                                              ? item!
                                                    .foodVariations![index]
                                                    .min!
                                              : 1) <=
                                          selectedCount
                                      ? 'completed'.tr
                                      : 'required'.tr
                                : 'optional'.tr,
                            style: robotoRegular.copyWith(
                              color: item!.foodVariations![index].required!
                                  ? (item!.foodVariations![index].multiSelect!
                                                ? item!
                                                      .foodVariations![index]
                                                      .min!
                                                : 1) <=
                                            selectedCount
                                        ? Theme.of(context).hintColor
                                        : Theme.of(context).colorScheme.error
                                  : Theme.of(context).hintColor,
                              fontSize: Dimensions.fontSizeSmall,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: Dimensions.paddingSizeExtraSmall),
                    item!.foodVariations![index].multiSelect!
                        ? Text(
                            '${'select_minimum'.tr} ${'${item!.foodVariations![index].min}'
                                ' ${'and_up_to'.tr} ${item!.foodVariations![index].max} ${'options'.tr}'}',
                            style: robotoMedium.copyWith(
                              fontSize: Dimensions.fontSizeExtraSmall,
                              color: Theme.of(context).disabledColor,
                            ),
                          )
                        : Text(
                            'select_one'.tr,
                            style: robotoMedium.copyWith(
                              fontSize: Dimensions.fontSizeExtraSmall,
                              color: Theme.of(context).primaryColor,
                            ),
                          ),
                    SizedBox(
                      height: item!.foodVariations![index].multiSelect!
                          ? Dimensions.paddingSizeExtraSmall
                          : 0,
                    ),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      padding: EdgeInsets.zero,
                      itemCount: itemController.collapseVariation[index]
                          ? item!
                                        .foodVariations![index]
                                        .variationValues!
                                        .length >
                                    4
                                ? 5
                                : item!
                                      .foodVariations![index]
                                      .variationValues!
                                      .length
                          : item!
                                .foodVariations![index]
                                .variationValues!
                                .length,
                      itemBuilder: (context, i) {
                        if (i == 4 && itemController.collapseVariation[index]) {
                          return Padding(
                            padding: const EdgeInsets.all(
                              Dimensions.paddingSizeExtraSmall,
                            ),
                            child: InkWell(
                              onTap: () =>
                                  itemController.showMoreSpecificSection(index),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.expand_more,
                                    size: 18,
                                    color: Theme.of(context).primaryColor,
                                  ),
                                  const SizedBox(
                                    width: Dimensions.paddingSizeExtraSmall,
                                  ),
                                  Text(
                                    '${'view'.tr} ${item!.foodVariations![index].variationValues!.length - 4} ${'more_option'.tr}',
                                    style: robotoMedium.copyWith(
                                      color: Theme.of(context).primaryColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        } else {
                          return Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: ResponsiveHelper.isDesktop(context)
                                  ? Dimensions.paddingSizeExtraSmall
                                  : 0,
                            ),
                            child: InkWell(
                              onTap: () {
                                itemController.setNewCartVariationIndex(
                                  index,
                                  i,
                                  item!,
                                );
                              },
                              child: Row(
                                children: [
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      item!.foodVariations![index].multiSelect!
                                          ? Checkbox(
                                              value: itemController
                                                  .selectedVariations[index][i],
                                              activeColor: Theme.of(
                                                context,
                                              ).primaryColor,
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(
                                                      Dimensions.radiusSmall,
                                                    ),
                                              ),
                                              onChanged: (bool? newValue) {
                                                itemController
                                                    .setNewCartVariationIndex(
                                                      index,
                                                      i,
                                                      item!,
                                                    );
                                              },
                                              visualDensity:
                                                  const VisualDensity(
                                                    horizontal: -3,
                                                    vertical: -3,
                                                  ),
                                              side: BorderSide(
                                                width: 2,
                                                color: Theme.of(
                                                  context,
                                                ).hintColor,
                                              ),
                                            )
                                          : Radio(
                                              value: i,
                                              groupValue: itemController
                                                  .selectedVariations[index]
                                                  .indexOf(true),
                                              onChanged: (dynamic value) {
                                                itemController
                                                    .setNewCartVariationIndex(
                                                      index,
                                                      i,
                                                      item!,
                                                    );
                                              },
                                              activeColor: Theme.of(
                                                context,
                                              ).primaryColor,
                                              toggleable: false,
                                              visualDensity:
                                                  const VisualDensity(
                                                    horizontal: -3,
                                                    vertical: -3,
                                                  ),
                                            ),
                                      Text(
                                        item!
                                            .foodVariations![index]
                                            .variationValues![i]
                                            .level!
                                            .trim(),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style:
                                            itemController
                                                .selectedVariations[index][i]!
                                            ? robotoMedium
                                            : robotoRegular.copyWith(
                                                color: Theme.of(
                                                  context,
                                                ).hintColor,
                                              ),
                                      ),
                                    ],
                                  ),
                                  const Spacer(),
                                  showOriginalPrice
                                      ? Text(
                                          PriceConverter.convertPriceWithSign(
                                            item!
                                                .foodVariations![index]
                                                .variationValues![i]
                                                .optionPrice,
                                            isPositive: true,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: robotoRegular.copyWith(
                                            fontSize:
                                                Dimensions.fontSizeExtraSmall,
                                            color: Theme.of(
                                              context,
                                            ).disabledColor,
                                            decoration:
                                                TextDecoration.lineThrough,
                                          ),
                                        )
                                      : const SizedBox(),
                                  SizedBox(
                                    width: showOriginalPrice
                                        ? Dimensions.paddingSizeExtraSmall
                                        : 0,
                                  ),
                                  Text(
                                    PriceConverter.convertPriceWithSign(
                                      item!
                                          .foodVariations![index]
                                          .variationValues![i]
                                          .optionPrice,
                                      discount: discount,
                                      discountType: discountType,
                                      isFoodVariation: true,
                                      isPositive: true,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style:
                                        itemController
                                            .selectedVariations[index][i]!
                                        ? robotoMedium.copyWith(
                                            fontSize:
                                                Dimensions.fontSizeExtraSmall,
                                          )
                                        : robotoRegular.copyWith(
                                            fontSize:
                                                Dimensions.fontSizeExtraSmall,
                                            color: Theme.of(
                                              context,
                                            ).disabledColor,
                                          ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }
                      },
                    ),
                  ],
                ),
              );
            },
          )
        : const SizedBox();
  }
}

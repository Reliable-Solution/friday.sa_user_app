import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:friday_sa/helper/price_converter.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:shimmer_animation/shimmer_animation.dart';
import 'package:friday_sa/common/widgets/card_design/store_card_with_distance.dart';
import 'package:friday_sa/features/language/controllers/language_controller.dart';
import 'package:friday_sa/features/splash/controllers/splash_controller.dart';
import 'package:friday_sa/features/store/controllers/store_controller.dart';
import 'package:friday_sa/features/favourite/controllers/favourite_controller.dart';
import 'package:friday_sa/features/store/domain/models/store_model.dart';
import 'package:friday_sa/helper/auth_helper.dart';
import 'package:friday_sa/helper/route_helper.dart';
import 'package:friday_sa/util/app_constants.dart';
import 'package:friday_sa/util/dimensions.dart';
import 'package:friday_sa/util/styles.dart';
import 'package:friday_sa/common/widgets/custom_image.dart';
import 'package:friday_sa/common/widgets/custom_snackbar.dart';
import 'package:friday_sa/common/widgets/title_widget.dart';
import 'package:friday_sa/features/store/screens/store_screen.dart';

class BestStoreNearbyView extends StatelessWidget {
  const BestStoreNearbyView({super.key});

  @override
  Widget build(BuildContext context) {
    bool isPharmacy =
        Get.find<SplashController>().module != null &&
        Get.find<SplashController>().module!.moduleType.toString() ==
            AppConstants.pharmacy;
    bool isFood =
        Get.find<SplashController>().module != null &&
        Get.find<SplashController>().module!.moduleType.toString() ==
            AppConstants.food;
    final bool ltr = Get.find<LocalizationController>().isLtr;

    return GetBuilder<StoreController>(
      builder: (storeController) {
        List<Store>? dummmy = (isPharmacy && storeController.featuredStoreList != null)
            ? storeController.featuredStoreList
            : storeController.popularStoreList;

        final storeList = dummmy
            ?.where(
              (e) => e.moduleId == Get.find<SplashController>().module?.id,
            )
            .toList();

        if (dummmy == null) {
          return BestStoreNearbyShimmer(isPharmacy: isPharmacy, isFood: isFood);
        }

        return storeList != null && storeList.isNotEmpty
            ? Padding(
                      padding: const EdgeInsets.only(top: 2, bottom: 2),
                      child: Container(
                        color: isPharmacy
                            ? null
                            : Theme.of(
                                context,
                              ).disabledColor.withValues(alpha: 0.1),
                        child: Column(
                          children: [
                            isPharmacy
                                ? Padding(
                                    padding: const EdgeInsets.only(
                                      top: Dimensions.paddingSizeDefault,
                                      left: Dimensions.paddingSizeDefault,
                                      right: Dimensions.paddingSizeDefault,
                                    ),
                                    child: TitleWidget(
                                      title: 'featured_store'.tr,
                                      onTap: () => Get.toNamed(
                                        RouteHelper.getAllStoreRoute(
                                          'featured',
                                          isNearbyStore: true,
                                        ),
                                      ),
                                    ),
                                  )
                                : Padding(
                                    padding: EdgeInsets.only(
                                      top: 4,
                                      left: ltr
                                          ? Dimensions.paddingSizeLarge
                                          : Dimensions.paddingSizeDefault,
                                      right: ltr
                                          ? Dimensions.paddingSizeDefault
                                          : Dimensions.paddingSizeLarge,
                                    ),
                                    child: FittedBox(
                                      child: Row(
                                        children: [
                                          Container(
                                            height: 2,
                                            width: context.width * 0.75,
                                            color: Theme.of(context)
                                                .primaryColor
                                                .withValues(alpha: 0.4),
                                          ),
                                          Icon(
                                            Icons.arrow_forward,
                                            size: 18,
                                            color: Theme.of(context)
                                                .primaryColor
                                                .withValues(alpha: 0.5),
                                          ),
                                          InkWell(
                                            onTap: () => Get.toNamed(
                                              RouteHelper.getAllStoreRoute(
                                                'popular',
                                                isNearbyStore: true,
                                              ),
                                            ),
                                            child: Padding(
                                              padding: EdgeInsets.fromLTRB(
                                                ltr ? 10 : 0,
                                                5,
                                                ltr ? 0 : 10,
                                                5,
                                              ),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Text(
                                                    'see_all'.tr,
                                                    style: robotoMedium
                                                        .copyWith(
                                                          fontSize: Dimensions
                                                              .fontSizeSmall,
                                                          color: Theme.of(
                                                            context,
                                                          ).primaryColor,
                                                        ),
                                                  ),
                                                  const SizedBox(width: 4),
                                                  Icon(
                                                    Icons.arrow_forward_ios,
                                                    size: 11,
                                                    color: Theme.of(
                                                      context,
                                                    ).primaryColor,
                                                    textDirection: TextDirection.ltr,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                            isPharmacy
                                ? SizedBox(
                                    height: 125,
                                    width: Get.width,
                                    child: ListView.builder(
                                      scrollDirection: Axis.horizontal,
                                      physics: const BouncingScrollPhysics(),
                                      padding: const EdgeInsets.only(
                                        left: Dimensions.paddingSizeDefault,
                                      ),
                                      itemCount: storeList.length,
                                      itemBuilder: (context, index) {
                                        return Padding(
                                          padding: const EdgeInsets.only(
                                            right:
                                                Dimensions.paddingSizeSmall,
                                          ),
                                          child: StoreCardWithDistance(
                                            store: storeList[index],
                                          ),
                                        );
                                      },
                                    ),
                                  )
                                : SizedBox(
                                    height: 138,
                                    width: Get.width,
                                    child: ListView.builder(
                                      scrollDirection: Axis.horizontal,
                                      physics: const BouncingScrollPhysics(),
                                      clipBehavior: Clip.none,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal:
                                            Dimensions.paddingSizeDefault,
                                      ),
                                      itemCount: storeList.length + 1,
                                      itemBuilder: (context, index) {
                                        if (index == 0) {
                                          return Padding(
                                            padding: const EdgeInsets.only(
                                              right: 8,
                                              top: 4,
                                              bottom: 4,
                                            ),
                                            child: RotatedBox(
                                              quarterTurns: 3,
                                              child: Text(
                                                (storeList.isNotEmpty &&
                                                        storeList.every(
                                                          (e) => e.open == 0,
                                                        ))
                                                    ? 'closed'.tr
                                                    : 'best_store_nearby'.tr,
                                                style: robotoBold.copyWith(
                                                  fontSize: Dimensions
                                                      .fontSizeSmall,
                                                  color: (storeList
                                                              .isNotEmpty &&
                                                          storeList.every(
                                                            (e) => e.open == 0,
                                                          ))
                                                      ? Theme.of(
                                                          context,
                                                        ).colorScheme.error
                                                      : Theme.of(
                                                          context,
                                                        ).primaryColor,
                                                ),
                                              ),
                                            ),
                                          );
                                        }

                                        final store = storeList[index - 1];
                                        num distance =
                                            Get.find<StoreController>()
                                                .getRestaurantDistance(
                                                  LatLng(
                                                    double.parse(
                                                      store.latitude!,
                                                    ),
                                                    double.parse(
                                                      store.longitude!,
                                                    ),
                                                  ),
                                                );

                                         return Opacity(
                                           opacity: 1.0,
                                           child: Padding(
                                             padding: const EdgeInsets.only(
                                               right: Dimensions.paddingSizeDefault,
                                               top: 18,
                                               bottom: 2,
                                             ),
                                             child: Stack(
                                               clipBehavior: Clip.none,
                                               children: [
                                                 InkWell(
                                                   onTap: () {
                                                     if (store.open == 0 ||
                                                         store.active == false) {
                                                       showCustomSnackBar(
                                                         'this_store_is_closed_now'
                                                             .tr,
                                                       );
                                                     } else {
                                                       Get.toNamed(
                                                         RouteHelper
                                                             .getStoreRoute(
                                                           id: store.id,
                                                           page: 'store',
                                                         ),
                                                         arguments: StoreScreen(
                                                           store: store,
                                                           fromModule: false,
                                                         ),
                                                       );
                                                     }
                                                   },
                                                child: Container(
                                                  width: 135,
                                                  padding:
                                                      const EdgeInsets.fromLTRB(
                                                        6,
                                                        32,
                                                        6,
                                                        6,
                                                      ),
                                                  decoration: BoxDecoration(
                                                    color: Theme.of(
                                                      context,
                                                    ).cardColor,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          12,
                                                        ),
                                                    boxShadow: [
                                                      BoxShadow(
                                                        color: Colors.black
                                                            .withValues(
                                                              alpha: 0.05,
                                                            ),
                                                        blurRadius: 8,
                                                        offset: const Offset(
                                                          0,
                                                          3,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    children: [
                                                      Text(
                                                        store.name ?? '',
                                                        maxLines: 1,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        style:
                                                            robotoBold.copyWith(
                                                          fontSize: 11,
                                                        ),
                                                        textAlign:
                                                            TextAlign.center,
                                                      ),
                                                      const SizedBox(
                                                        height: 1,
                                                      ),
                                                      Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .center,
                                                        children: [
                                                          Icon(
                                                            Icons.star,
                                                            size: 10,
                                                            color: Theme.of(
                                                              context,
                                                            ).primaryColor,
                                                          ),
                                                          const SizedBox(
                                                            width: 2,
                                                          ),
                                                          Text(
                                                            store.avgRating!
                                                                .toStringAsFixed(
                                                                  1,
                                                                ),
                                                            style: robotoMedium
                                                                .copyWith(
                                                                  fontSize: 9,
                                                                ),
                                                          ),
                                                        ],
                                                      ),
                                                      const SizedBox(
                                                        height: 1,
                                                      ),
                                                      Text(
                                                        '${distance > 10 ? '10+' : distance.toStringAsFixed(1)} ${'km'.tr} ${'from_you'.tr}',
                                                        style: robotoRegular
                                                            .copyWith(
                                                          color: Theme.of(
                                                            context,
                                                          ).primaryColor,
                                                          fontSize: 8,
                                                        ),
                                                      ),
                                                      const SizedBox(
                                                        height: 3,
                                                      ),
                                                      Builder(
                                                        builder: (context) {
                                                          bool isOpen =
                                                              (store.open == 1) &&
                                                              (store.active ??
                                                                  true);
                                                          if (Get.isRegistered<
                                                              StoreController>()) {
                                                            isOpen = Get.find<
                                                                    StoreController>()
                                                                .isOpenNow(store);
                                                          }
                                                          return Container(
                                                            padding:
                                                                const EdgeInsets
                                                                    .symmetric(
                                                              horizontal: 7,
                                                              vertical: 2,
                                                            ),
                                                            decoration:
                                                                BoxDecoration(
                                                              color: isOpen
                                                                  ? Theme.of(
                                                                          context)
                                                                      .primaryColor
                                                                      .withValues(
                                                                        alpha: 0.1,
                                                                      )
                                                                  : Theme.of(
                                                                          context)
                                                                      .colorScheme
                                                                      .error
                                                                      .withValues(
                                                                        alpha: 0.1,
                                                                      ),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                        50,
                                                                      ),
                                                            ),
                                                            child: Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .min,
                                                              children: [
                                                                Container(
                                                                  width: 5,
                                                                  height: 5,
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    color: isOpen
                                                                        ? Theme.of(
                                                                                context)
                                                                            .primaryColor
                                                                        : Theme.of(
                                                                                context)
                                                                            .colorScheme
                                                                            .error,
                                                                    shape: BoxShape
                                                                        .circle,
                                                                  ),
                                                                ),
                                                                const SizedBox(
                                                                  width: 3,
                                                                ),
                                                                Text(
                                                                  isOpen
                                                                      ? 'open_now'
                                                                          .tr
                                                                      : 'closed'
                                                                          .tr,
                                                                  style:
                                                                      robotoMedium
                                                                          .copyWith(
                                                                    fontSize:
                                                                        8.5,
                                                                    color: isOpen
                                                                        ? Theme.of(
                                                                                context)
                                                                            .primaryColor
                                                                        : Theme.of(
                                                                                context)
                                                                            .colorScheme
                                                                            .error,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          );
                                                        },
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                              Positioned(
                                                top: -16,
                                                left: 0,
                                                right: 0,
                                                child: Center(
                                                  child: Stack(
                                                    children: [
                                                      Container(
                                                        height: 46,
                                                        width: 46,
                                                        padding:
                                                            const EdgeInsets
                                                                .all(3),
                                                        decoration:
                                                            BoxDecoration(
                                                          color: Colors.white,
                                                          shape:
                                                              BoxShape.circle,
                                                          border: Border.all(
                                                            color: Colors
                                                                .grey.shade200,
                                                            width: 1,
                                                          ),
                                                          boxShadow: [
                                                            BoxShadow(
                                                              color: Colors
                                                                  .black
                                                                  .withValues(
                                                                    alpha:
                                                                        0.08,
                                                                  ),
                                                              blurRadius: 6,
                                                              offset:
                                                                  const Offset(
                                                                    0,
                                                                    2,
                                                                  ),
                                                            ),
                                                          ],
                                                        ),
                                                        child: ClipOval(
                                                          child: CustomImage(
                                                            image:
                                                                '${store.logoFullUrl}',
                                                            fit: BoxFit.contain,
                                                          ),
                                                        ),
                                                      ),
                                                      (store.open == 0 ||
                                                              !store.active!)
                                                          ? Positioned.fill(
                                                              child: Container(
                                                                decoration:
                                                                    BoxDecoration(
                                                                  color: Colors
                                                                      .black
                                                                      .withValues(
                                                                        alpha:
                                                                            0.5,
                                                                      ),
                                                                  shape:
                                                                      BoxShape
                                                                          .circle,
                                                                ),
                                                                child: Center(
                                                                  child: Text(
                                                                    'closed'
                                                                        .tr,
                                                                    style:
                                                                        robotoMedium
                                                                            .copyWith(
                                                                      color: Colors
                                                                          .white,
                                                                      fontSize:
                                                                          8,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            )
                                                          : const SizedBox(),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                              Positioned(
                                                top: 5,
                                                right: ltr ? 5 : null,
                                                left: ltr ? null : 5,
                                                child: GetBuilder<
                                                  FavouriteController
                                                >(
                                                  builder: (
                                                    favouriteController,
                                                  ) {
                                                    bool isWished =
                                                        favouriteController
                                                            .wishStoreIdList
                                                            .contains(
                                                              store.id,
                                                            );
                                                    return GestureDetector(
                                                      behavior: HitTestBehavior.opaque,
                                                      onTap: () {
                                                        if (AuthHelper
                                                            .isLoggedIn()) {
                                                          isWished
                                                              ? favouriteController
                                                                  .removeFromFavouriteList(
                                                                    store.id,
                                                                    true,
                                                                  )
                                                              : favouriteController
                                                                  .addToFavouriteList(
                                                                    null,
                                                                    store.id,
                                                                    true,
                                                                  );
                                                        } else {
                                                          showCustomSnackBar(
                                                            'you_are_not_logged_in'
                                                                .tr,
                                                          );
                                                        }
                                                      },
                                                      child: Padding(
                                                        padding: const EdgeInsets.all(4.0),
                                                        child: Icon(
                                                          isWished
                                                              ? Icons.favorite
                                                              : Icons
                                                                  .favorite_border,
                                                          color: isWished
                                                              ? Theme.of(
                                                                context,
                                                              ).primaryColor
                                                              : Theme.of(
                                                                context,
                                                              ).disabledColor,
                                                          size: 18,
                                                        ),
                                                      ),
                                                    );
                                                  },
                                                ),
                                              ),
                                              Builder(
                                                builder: (context) {
                                                  num? discount =
                                                      storeController
                                                          .getDiscount(store);
                                                  String? discountType =
                                                      storeController
                                                          .getDiscountType(
                                                            store,
                                                          );
                                                  if (discount == null ||
                                                      discount <= 0) {
                                                    return const SizedBox();
                                                  }

                                                  String discountText =
                                                      discountType == 'percent'
                                                          ? '${discount.toInt() == discount ? discount.toInt() : discount}%'
                                                          : PriceConverter
                                                              .convertPrice(
                                                                discount,
                                                              );

                                                  return Positioned(
                                                    top: 0,
                                                    left: ltr ? 0 : null,
                                                    right: ltr ? null : 0,
                                                    child: Container(
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                        horizontal: 4,
                                                        vertical: 1.2,
                                                      ),
                                                      decoration:
                                                          BoxDecoration(
                                                        color: const Color(
                                                          0xFFE53935,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius.only(
                                                          topLeft:
                                                              Radius.circular(
                                                                ltr ? 12 : 0,
                                                              ),
                                                          topRight:
                                                              Radius.circular(
                                                                ltr ? 0 : 12,
                                                              ),
                                                          bottomRight:
                                                              Radius.circular(
                                                                ltr ? 5 : 0,
                                                              ),
                                                          bottomLeft:
                                                              Radius.circular(
                                                                ltr ? 0 : 5,
                                                              ),
                                                        ),
                                                      ),
                                                      child: Row(
                                                        mainAxisSize:
                                                            MainAxisSize.min,
                                                        children: [
                                                          const Icon(
                                                            Icons.local_offer,
                                                            size: 6.5,
                                                            color:
                                                                Colors.white,
                                                          ),
                                                          const SizedBox(
                                                            width: 1.5,
                                                          ),
                                                          Text(
                                                            '$discountText ${'off'.tr}',
                                                            style: robotoBlack
                                                                .copyWith(
                                                                  color: Colors
                                                                      .white,
                                                                  fontSize:
                                                                      6.5,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w900,
                                                                ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  );
                                                },
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                      },
                                    ),
                                  ),
                          ],
                        ),
                      ),
                    )
                  : const SizedBox();
      },
    );
  }
}

class BestStoreNearbyShimmer extends StatelessWidget {
  const BestStoreNearbyShimmer({
    super.key,
    required this.isPharmacy,
    required this.isFood,
  });
  final bool isPharmacy;
  final bool isFood;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        isPharmacy
            ? Padding(
                padding: const EdgeInsets.only(
                  top: Dimensions.paddingSizeDefault,
                  left: Dimensions.paddingSizeDefault,
                  right: Dimensions.paddingSizeDefault,
                ),
                child: TitleWidget(
                  title: 'featured_store'.tr,
                ),
              )
            : Padding(
                padding: const EdgeInsets.only(
                  top: Dimensions.paddingSizeDefault,
                  left: Dimensions.paddingSizeLarge,
                  right: Dimensions.paddingSizeDefault,
                ),
                child: FittedBox(
                  child: Row(
                    children: [
                      Container(
                        height: 2,
                        width: context.width * 0.75,
                        color: Theme.of(
                          context,
                        ).primaryColor.withValues(alpha: 0.2),
                      ),
                      Container(
                        transform: Matrix4.translationValues(-5, 0, 0),
                        child: Icon(
                          Icons.arrow_forward,
                          size: 18,
                          color: Theme.of(
                            context,
                          ).primaryColor.withValues(alpha: 0.5),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(10, 5, 0, 5),
                        child: Text(
                          'see_all'.tr,
                          style: robotoMedium.copyWith(
                            fontSize: Dimensions.fontSizeSmall,
                            color: Theme.of(context).primaryColor,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
        isPharmacy
            ? SizedBox(
                height: 125,
                width: Get.width,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.only(
                    left: Dimensions.paddingSizeDefault,
                  ),
                  itemCount: 4,
                  itemBuilder: (context, index) {
                    return const Padding(
                      padding: EdgeInsets.only(
                        right: Dimensions.paddingSizeSmall,
                      ),
                      child: StoreCardWithDistanceShimmer(
                        fromAllStore: false,
                      ),
                    );
                  },
                ),
              )
            : SizedBox(
                height: 140,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  clipBehavior: Clip.none,
                  padding: const EdgeInsets.symmetric(
                    horizontal: Dimensions.paddingSizeDefault,
                  ),
                  itemCount: 5,
                  itemBuilder: (context, index) {
                    if (index == 0) {
                      return Padding(
                        padding: const EdgeInsets.only(
                          right: 8,
                          top: 4,
                          bottom: 4,
                        ),
                        child: RotatedBox(
                          quarterTurns: 3,
                          child: Text(
                            'best_store_nearby'.tr,
                            style: robotoBold.copyWith(
                              fontSize: Dimensions.fontSizeSmall,
                              color: Theme.of(context).primaryColor,
                            ),
                          ),
                        ),
                      );
                    }

                    return Padding(
                      padding: const EdgeInsets.only(
                        right: Dimensions.paddingSizeDefault,
                        top: 18,
                        bottom: 2,
                      ),
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            width: 135,
                            padding: const EdgeInsets.fromLTRB(6, 32, 6, 6),
                            decoration: BoxDecoration(
                              color: Theme.of(context).cardColor,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: Colors.grey.shade100,
                                width: 1,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.03),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Shimmer(
                              duration: const Duration(seconds: 2),
                              enabled: true,
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  // Store Name
                                  Container(
                                    height: 10,
                                    width: 85,
                                    decoration: BoxDecoration(
                                      color: Theme.of(context).shadowColor,
                                      borderRadius: BorderRadius.circular(3),
                                    ),
                                  ),
                                  const SizedBox(height: 5),

                                  // Rating
                                  Container(
                                    height: 9,
                                    width: 40,
                                    decoration: BoxDecoration(
                                      color: Theme.of(context).shadowColor,
                                      borderRadius: BorderRadius.circular(3),
                                    ),
                                  ),
                                  const SizedBox(height: 4),

                                  // Distance
                                  Container(
                                    height: 8,
                                    width: 70,
                                    decoration: BoxDecoration(
                                      color: Theme.of(context).shadowColor,
                                      borderRadius: BorderRadius.circular(3),
                                    ),
                                  ),
                                  const Spacer(),

                                  // "Visit Now" Button
                                  Container(
                                    height: 20,
                                    width: 75,
                                    decoration: BoxDecoration(
                                      color: Theme.of(context).shadowColor,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          // Floating Circle Logo Shimmer
                          Positioned(
                            top: -18,
                            left: 0,
                            right: 0,
                            child: Center(
                              child: Shimmer(
                                duration: const Duration(seconds: 2),
                                enabled: true,
                                child: Container(
                                  width: 48,
                                  height: 48,
                                  decoration: BoxDecoration(
                                    color: Theme.of(context).shadowColor,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.white,
                                      width: 2,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
      ],
    );
  }
}

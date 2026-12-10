import 'package:shimmer_animation/shimmer_animation.dart';
import 'package:friday_sa/features/banner/controllers/banner_controller.dart';
import 'package:friday_sa/features/home/widgets/popular_store_view.dart';
import 'package:friday_sa/features/splash/controllers/splash_controller.dart';
import 'package:friday_sa/helper/responsive_helper.dart';
import 'package:friday_sa/util/dimensions.dart';
import 'package:friday_sa/util/styles.dart';
import 'package:friday_sa/common/widgets/custom_image.dart';
import 'package:friday_sa/common/widgets/title_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:friday_sa/features/home/widgets/banner_view.dart';


class ModuleView extends StatelessWidget {
  const ModuleView({super.key, required this.splashController});
  final SplashController splashController;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GetBuilder<BannerController>(
          builder: (bannerController) {
            return const BannerView(isFeatured: true);
          },
        ),
        splashController.moduleList != null
            ? splashController.moduleList!.isNotEmpty
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(10, 6, 10, 6),
                          child: TitleWidget(
                            title: 'browse_by_category'.tr,
                          ),
                        ),
                        GridView.builder(
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 4,
                            mainAxisSpacing: 10,
                            crossAxisSpacing: 10,
                            childAspectRatio: 1.0,
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeDefault),
                          itemCount: splashController.moduleList!.length,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                            final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
                            final List<Color> lightBgColors = [
                              const Color(0xFFEAF8F1), // Light mint green
                              const Color(0xFFFDF0EE), // Light peach/pink
                              const Color(0xFFF2F5F8), // Soft lavender/gray
                              const Color(0xFFEBF5FA), // Light sky blue
                              const Color(0xFFFFF8E7), // Light warm yellow
                            ];

                            final List<Color> darkBgColors = [
                              const Color(0xFF132E1F), // Dark Emerald Green
                              const Color(0xFF331A1E), // Dark Warm Coral / Rose
                              const Color(0xFF241B38), // Dark Purple / Lavender
                              const Color(0xFF132638), // Dark Deep Cyan / Sky Blue
                              const Color(0xFF332612), // Dark Golden Amber
                            ];

                            final List<Color> darkBorderColors = [
                              const Color(0xFF2E7D32).withValues(alpha: 0.55),
                              const Color(0xFFE53935).withValues(alpha: 0.5),
                              const Color(0xFF8E24AA).withValues(alpha: 0.55),
                              const Color(0xFF0288D1).withValues(alpha: 0.55),
                              const Color(0xFFFFB300).withValues(alpha: 0.5),
                            ];

                            Color cardBg = isDarkMode
                                ? darkBgColors[index % darkBgColors.length]
                                : lightBgColors[index % lightBgColors.length];

                            Color borderColor = isDarkMode
                                ? darkBorderColors[index % darkBorderColors.length]
                                : Colors.transparent;

                            return InkWell(
                              onTap: () => splashController.switchModule(index, true),
                              borderRadius: BorderRadius.circular(16),
                              child: Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  color: cardBg,
                                  border: Border.all(
                                    color: borderColor,
                                    width: 1.2,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: isDarkMode
                                          ? cardBg.withValues(alpha: 0.6)
                                          : Colors.black.withValues(alpha: 0.02),
                                      blurRadius: 8,
                                      offset: const Offset(0, 2),
                                    ),
                                  ],
                                ),
                                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    // Big Centered Icon Inside Square Card
                                    Expanded(
                                      child: CustomImage(
                                        image: '${splashController.moduleList![index].iconFullUrl}',
                                        fit: BoxFit.contain,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    // Module Name with 2-line multiline wrap Inside Square Card
                                    Text(
                                      splashController.moduleList![index].moduleName!,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      textAlign: TextAlign.center,
                                      style: robotoMedium.copyWith(
                                        fontSize: 10,
                                        height: 1.1,
                                        color: isDarkMode
                                            ? Colors.white
                                            : Colors.black87,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    )
                  : Center(
                      child: Padding(
                        padding: const EdgeInsets.only(
                          top: Dimensions.paddingSizeSmall,
                        ),
                        child: Text('no_module_found'.tr),
                      ),
                    )
            : ModuleShimmer(isEnabled: splashController.moduleList == null),
        // GetBuilder<AddressController>(
        //   builder: (locationController) {
        //     List<AddressModel?> addressList = [];
        //     if (AuthHelper.isLoggedIn() &&
        //         locationController.addressList != null) {
        //       addressList = [];
        //       bool contain = false;
        //       if (AddressHelper.getUserAddressFromSharedPref()!.id != null) {
        //         for (
        //           int index = 0;
        //           index < locationController.addressList!.length;
        //           index++
        //         ) {
        //           if (locationController.addressList![index].id ==
        //               AddressHelper.getUserAddressFromSharedPref()!.id) {
        //             contain = true;
        //             break;
        //           }
        //         }
        //       }
        //       if (!contain) {
        //         addressList.add(AddressHelper.getUserAddressFromSharedPref());
        //       }
        //       addressList.addAll(locationController.addressList!);
        //     }
        //     return (!AuthHelper.isLoggedIn() ||
        //             locationController.addressList != null)
        //         ? addressList.isNotEmpty
        //               ? Column(
        //                   children: [
        //                     const SizedBox(height: Dimensions.paddingSizeLarge),
        //                     Padding(
        //                       padding: const EdgeInsets.symmetric(
        //                         horizontal: Dimensions.paddingSizeSmall,
        //                       ),
        //                       child: TitleWidget(title: 'deliver_to'.tr),
        //                     ),
        //                     const SizedBox(
        //                       height: Dimensions.paddingSizeExtraSmall,
        //                     ),
        //                     SizedBox(
        //                       height: 95,
        //                       child: ListView.builder(
        //                         physics: const BouncingScrollPhysics(),
        //                         itemCount: addressList.length,
        //                         scrollDirection: Axis.horizontal,
        //                         padding: const EdgeInsets.only(
        //                           left: Dimensions.paddingSizeSmall,
        //                           right: Dimensions.paddingSizeSmall,
        //                           top: Dimensions.paddingSizeExtraSmall,
        //                         ),
        //                         itemBuilder: (context, index) {
        //                           return Container(
        //                             width: 300,
        //                             padding: const EdgeInsets.only(
        //                               right: Dimensions.paddingSizeSmall,
        //                             ),
        //                             child: AddressWidget(
        //                               address: addressList[index],
        //                               fromAddress: false,
        //                               onTap: () {
        //                                 if (AddressHelper.getUserAddressFromSharedPref()!
        //                                         .id !=
        //                                     addressList[index]!.id) {
        //                                   Get.dialog(
        //                                     const CustomLoaderWidget(),
        //                                     barrierDismissible: false,
        //                                   );
        //                                   Get.find<LocationController>()
        //                                       .saveAddressAndNavigate(
        //                                         addressList[index],
        //                                         false,
        //                                         null,
        //                                         false,
        //                                         ResponsiveHelper.isDesktop(
        //                                           context,
        //                                         ),
        //                                       );
        //                                 }
        //                               },
        //                             ),
        //                           );
        //                         },
        //                       ),
        //                     ),
        //                   ],
        //                 )
        //               : const SizedBox()
        //         : AddressShimmer(
        //             isEnabled:
        //                 AuthHelper.isLoggedIn() &&
        //                 locationController.addressList == null,
        //           );
        //   },
        // ),
        const PopularStoreView(isPopular: false, isFeatured: true),
        const SizedBox(height: 120),
      ],
    );
  }
}

class ModuleShimmer extends StatelessWidget {
  const ModuleShimmer({super.key, required this.isEnabled});
  final bool isEnabled;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(10, 6, 10, 6),
          child: TitleWidget(
            title: 'browse_by_category'.tr,
          ),
        ),
        GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.0,
          ),
          padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeDefault),
          itemCount: 8,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: Theme.of(context).cardColor,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.03),
                    blurRadius: 15,
                    spreadRadius: 0,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Shimmer(
                duration: const Duration(seconds: 2),
                enabled: isEnabled,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      height: 42,
                      width: 42,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.black12,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      height: 10,
                      width: 45,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                        color: Colors.black12,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

class AddressShimmer extends StatelessWidget {
  const AddressShimmer({super.key, required this.isEnabled});
  final bool isEnabled;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: Dimensions.paddingSizeLarge),
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: Dimensions.paddingSizeSmall,
          ),
          child: TitleWidget(title: 'deliver_to'.tr),
        ),
        const SizedBox(height: Dimensions.paddingSizeExtraSmall),
        SizedBox(
          height: 85,
          child: ListView.builder(
            physics: const BouncingScrollPhysics(),
            itemCount: 5,
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(
              horizontal: Dimensions.paddingSizeSmall,
            ),
            itemBuilder: (context, index) {
              return Container(
                width: 300,
                padding: const EdgeInsets.only(
                  right: Dimensions.paddingSizeSmall,
                ),
                child: Container(
                  padding: EdgeInsets.all(
                    ResponsiveHelper.isDesktop(context)
                        ? Dimensions.paddingSizeDefault
                        : Dimensions.paddingSizeSmall,
                  ),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 5,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.location_on,
                        size: ResponsiveHelper.isDesktop(context) ? 50 : 40,
                        color: Theme.of(context).primaryColor,
                      ),
                      const SizedBox(width: Dimensions.paddingSizeSmall),
                      Expanded(
                        child: Shimmer(
                          duration: const Duration(seconds: 2),
                          enabled: isEnabled,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                height: 15,
                                width: 100,
                                color: Colors.grey[300],
                              ),
                              const SizedBox(
                                height: Dimensions.paddingSizeExtraSmall,
                              ),
                              Container(
                                height: 10,
                                width: 150,
                                color: Colors.grey[300],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

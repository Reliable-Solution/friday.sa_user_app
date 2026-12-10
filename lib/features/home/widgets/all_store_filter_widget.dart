import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:friday_sa/features/home/widgets/filter_view.dart';
import 'package:friday_sa/features/home/widgets/store_filter_button_widget.dart';
import 'package:friday_sa/features/splash/controllers/splash_controller.dart';
import 'package:friday_sa/features/store/controllers/store_controller.dart';
import 'package:friday_sa/helper/responsive_helper.dart';
import 'package:friday_sa/util/dimensions.dart';
import 'package:friday_sa/util/styles.dart';

class AllStoreFilterWidget extends StatelessWidget {
  const AllStoreFilterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<StoreController>(
      builder: (storeController) {
        return Align(
          alignment: Alignment.topCenter,
          child: Container(
            width: Dimensions.webMaxWidth,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
            ),
            padding: EdgeInsets.zero,
            child: SingleChildScrollView(
              physics: const NeverScrollableScrollPhysics(),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: Dimensions.paddingSizeDefault,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                Get.find<SplashController>()
                                        .configModel!
                                        .moduleConfig!
                                        .module!
                                        .showRestaurantText!
                                    ? 'restaurants'.tr
                                    : 'stores'.tr,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: robotoBold.copyWith(fontSize: 13),
                              ),
                              Text(
                                '${storeController.getFilteredStoreList()?.length ?? (storeController.storeModel?.totalSize ?? 0)} ${Get.find<SplashController>().configModel!.moduleConfig!.module!.showRestaurantText! ? 'restaurants_near_you'.tr : 'stores_near_you'.tr}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: robotoMedium.copyWith(
                                  color: Colors.black87,
                                  fontSize: 9.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 4),
                  filter(context, storeController),
                  const SizedBox(height: 8),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget filter(BuildContext context, StoreController storeController) {
    return SizedBox(
      height: ResponsiveHelper.isDesktop(context) ? 40 : 28,
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: ListView(
          scrollDirection: Axis.horizontal,
          shrinkWrap: true,
          padding: const EdgeInsets.symmetric(
            horizontal: Dimensions.paddingSizeDefault,
          ),
          children: [
            ResponsiveHelper.isDesktop(context)
                ? const SizedBox()
                : FilterView(storeController: storeController),
            const SizedBox(width: 6),
            StoreFilterButtonWidget(
              buttonText: 'all'.tr,
              onTap: () {
                storeController.setStoreStatus('all');
                storeController.setStoreType('all');
                storeController.setFilterType('all');
              },
              isSelected:
                  storeController.storeStatus == 'all' &&
                  storeController.storeType == 'all' &&
                  storeController.filterType == 'all',
            ),
            const SizedBox(width: 6),
            StoreFilterButtonWidget(
              buttonText: 'nearest'.tr,
              onTap: () {
                storeController.setStoreStatus('nearest');
                if (storeController.storeType != 'all') {
                  storeController.setStoreType('all');
                }
              },
              isSelected:
                  storeController.storeStatus == 'nearest' &&
                  storeController.storeType == 'all',
            ),
            const SizedBox(width: 6),
            StoreFilterButtonWidget(
              buttonText: 'open'.tr,
              onTap: () {
                storeController.setStoreStatus('open');
                if (storeController.storeType != 'all') {
                  storeController.setStoreType('all');
                }
              },
              isSelected:
                  storeController.storeStatus == 'open' &&
                  storeController.storeType == 'all',
            ),
            const SizedBox(width: 6),
            StoreFilterButtonWidget(
              buttonText: 'closed'.tr,
              onTap: () {
                storeController.setStoreStatus('closed');
                if (storeController.storeType != 'all') {
                  storeController.setStoreType('all');
                }
              },
              isSelected:
                  storeController.storeStatus == 'closed' &&
                  storeController.storeType == 'all',
            ),
            const SizedBox(width: 6),
            StoreFilterButtonWidget(
              buttonText: 'free_delivery'.tr,
              onTap: () {
                storeController.setStoreStatus('free_delivery');
                if (storeController.storeType != 'all') {
                  storeController.setStoreType('all');
                }
              },
              isSelected:
                  storeController.storeStatus == 'free_delivery' &&
                  storeController.storeType == 'all',
            ),
            // const SizedBox(width: 6),
            // StoreFilterButtonWidget(
            //   buttonText: 'newly_joined'.tr,
            //   onTap: () {
            //     storeController.setStoreStatus('all');
            //     storeController.setStoreType('newly_joined');
            //   },
            //   isSelected: storeController.storeStatus == 'all' && storeController.storeType == 'newly_joined',
            // ),
            // const SizedBox(width: 6),
            // StoreFilterButtonWidget(
            //   buttonText: 'popular'.tr,
            //   onTap: () {
            //     storeController.setStoreStatus('all');
            //     storeController.setStoreType('popular');
            //   },
            //   isSelected: storeController.storeStatus == 'all' && storeController.storeType == 'popular',
            // ),
            const SizedBox(width: 6),
            StoreFilterButtonWidget(
              buttonText: 'top_rated'.tr,
              onTap: () {
                storeController.setStoreStatus('all');
                storeController.setStoreType('top_rated');
              },
              isSelected:
                  storeController.storeStatus == 'all' &&
                  storeController.storeType == 'top_rated',
            ),
            const SizedBox(width: 6),
            ResponsiveHelper.isDesktop(context)
                ? FilterView(storeController: storeController)
                : const SizedBox(),
          ],
        ),
      ),
    );
  }
}

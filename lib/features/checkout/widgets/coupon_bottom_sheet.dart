import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:friday_sa/features/checkout/controllers/checkout_controller.dart';
import 'package:friday_sa/features/coupon/controllers/coupon_controller.dart';
import 'package:friday_sa/features/splash/controllers/splash_controller.dart';
import 'package:friday_sa/features/coupon/domain/models/coupon_model.dart';
import 'package:friday_sa/helper/responsive_helper.dart';
import 'package:friday_sa/util/dimensions.dart';
import 'package:friday_sa/util/images.dart';
import 'package:friday_sa/util/styles.dart';
import 'package:friday_sa/features/coupon/widgets/coupon_card_widget.dart';

class CouponBottomSheet extends StatelessWidget {
  const CouponBottomSheet({
    super.key,
    required this.storeId,
    required this.checkoutController,
  });
  final int? storeId;
  final CheckoutController checkoutController;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: Dimensions.webMaxWidth,
      margin: EdgeInsets.only(top: GetPlatform.isWeb ? 0 : 30),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: ResponsiveHelper.isMobile(context)
            ? const BorderRadius.vertical(
                top: Radius.circular(Dimensions.radiusExtraLarge),
              )
            : const BorderRadius.all(
                Radius.circular(Dimensions.radiusExtraLarge),
              ),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(
          horizontal: Dimensions.paddingSizeLarge,
          vertical: Dimensions.paddingSizeLarge,
        ),
        child: Column(
          children: [
            !ResponsiveHelper.isDesktop(context)
                ? Container(
                    height: 4,
                    width: 35,
                    margin: const EdgeInsets.symmetric(
                      vertical: Dimensions.paddingSizeSmall,
                    ),
                    decoration: BoxDecoration(
                      color: Theme.of(context).disabledColor,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  )
                : const SizedBox(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'available_promo'.tr,
                  style: robotoBold.copyWith(
                    fontSize: Dimensions.fontSizeDefault,
                  ),
                ),
                IconButton(
                  onPressed: Get.back,
                  icon: Icon(
                    Icons.clear,
                    color: Theme.of(context).disabledColor,
                  ),
                ),
              ],
            ),
            GetBuilder<CouponController>(
              builder: (couponController) {
                List<CouponModel>? couponList;
                if (couponController.couponList != null) {
                  couponList = [];
                  for (CouponModel coupon in couponController.couponList!) {
                    if (coupon.storeId == null ||
                        (coupon.couponType != 'store_wise' &&
                            coupon.couponType != 'default' &&
                            coupon.couponType != 'free_delivery') ||
                        coupon.storeId == storeId) {
                      couponList.add(coupon);
                    }
                  }
                }
                return couponList != null
                    ? couponList.isNotEmpty
                          ? GridView.builder(
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount:
                                        ResponsiveHelper.isDesktop(context)
                                        ? 3
                                        : ResponsiveHelper.isTab(context)
                                        ? 2
                                        : 1,
                                    mainAxisSpacing:
                                        Dimensions.paddingSizeSmall,
                                    crossAxisSpacing:
                                        Dimensions.paddingSizeSmall,
                                    childAspectRatio:
                                        ResponsiveHelper.isMobile(context)
                                        ? 2.45
                                        : 3,
                                  ),
                              itemCount: couponList.length,
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              padding: const EdgeInsets.all(
                                Dimensions.paddingSizeLarge,
                              ),
                              itemBuilder: (context, index) {
                                return InkWell(
                                  onTap: () {
                                    if (couponList![index].code != null) {
                                      checkoutController.couponController.text =
                                          couponList[index].code.toString();
                                    }
                                    Get.back();
                                  },
                                  child: CouponCardWidget(
                                    coupon: couponList![index],
                                    index: index,
                                  ),
                                );
                              },
                            )
                          : Column(
                              children: [
                                const SizedBox(height: 12),
                                Container(
                                  width: 80,
                                  height: 80,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    gradient: RadialGradient(
                                      colors: [
                                        Theme.of(context).primaryColor.withValues(alpha: 0.16),
                                        Theme.of(context).primaryColor.withValues(alpha: 0.03),
                                      ],
                                    ),
                                  ),
                                  child: Center(
                                    child: Container(
                                      width: 56,
                                      height: 56,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Theme.of(context).cardColor,
                                        boxShadow: [
                                          BoxShadow(
                                            color: Theme.of(context).primaryColor.withValues(alpha: 0.18),
                                            blurRadius: 14,
                                            offset: const Offset(0, 4),
                                          ),
                                        ],
                                      ),
                                      child: Icon(
                                        Icons.confirmation_number_outlined,
                                        size: 28,
                                        color: Theme.of(context).primaryColor,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  'no_promo_available'.tr,
                                  style: robotoBold.copyWith(
                                    fontSize: Dimensions.fontSizeDefault,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 24),
                                  child: Text(
                                    '${'please_add_manually_or_collect_promo_from'.tr}'
                                    ' ${Get.find<SplashController>().configModel!.businessName!}',
                                    style: robotoRegular.copyWith(
                                      fontSize: Dimensions.fontSizeSmall,
                                      color: Theme.of(context).disabledColor,
                                      height: 1.35,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                                const SizedBox(height: 24),
                              ],
                            )
                    : const Center(child: CircularProgressIndicator());
              },
            ),
          ],
        ),
      ),
    );
  }
}

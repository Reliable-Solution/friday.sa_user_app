import 'package:friday_sa/features/category/controllers/category_controller.dart';
import 'package:friday_sa/features/splash/controllers/splash_controller.dart';
import 'package:friday_sa/helper/route_helper.dart';
import 'package:friday_sa/util/dimensions.dart';
import 'package:friday_sa/util/styles.dart';
import 'package:friday_sa/common/widgets/custom_image.dart';
import 'package:friday_sa/common/widgets/title_widget.dart';
import 'package:flutter/material.dart';
import 'package:shimmer_animation/shimmer_animation.dart';
import 'package:get/get.dart';

class CategoryView extends StatelessWidget {
  const CategoryView({super.key});

  @override
  Widget build(BuildContext context) {
    ScrollController scrollController = ScrollController();

    return GetBuilder<SplashController>(
      builder: (splashController) {
        return GetBuilder<CategoryController>(
          builder: (categoryController) {
            if (categoryController.categoryList != null &&
                categoryController.categoryList!.isEmpty) {
              return const SizedBox();
            }

            final List<Color> bgColors = [
              const Color(0xFFEAF8F1), // Light mint green
              const Color(0xFFFDF0EE), // Light peach/pink
              const Color(0xFFF2F5F8), // Soft lavender/gray
              const Color(0xFFEBF5FA), // Light sky blue
              const Color(0xFFFFF8E7), // Light warm yellow
            ];

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
                  child: TitleWidget(
                    title: 'browse_by_category'.tr,
                    onTap: () => Get.toNamed(RouteHelper.getCategoryRoute()),
                  ),
                ),
                SizedBox(
                  height: 125,
                  child: categoryController.categoryList != null
                      ? ListView.builder(
                          controller: scrollController,
                          cacheExtent: 500,
                          itemCount: categoryController.categoryList!.length > 10
                              ? 10
                              : categoryController.categoryList!.length,
                          padding: const EdgeInsets.symmetric(
                            horizontal: Dimensions.paddingSizeDefault,
                          ),
                          physics: const BouncingScrollPhysics(),
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (context, index) {
                            Color cardBg = bgColors[index % bgColors.length];

                            return Padding(
                              padding: const EdgeInsets.only(
                                right: Dimensions.paddingSizeDefault,
                                bottom: Dimensions.paddingSizeExtraSmall,
                              ),
                              child: InkWell(
                                onTap: () {
                                  if (index == 9 &&
                                      categoryController.categoryList!.length > 10) {
                                    Get.toNamed(RouteHelper.getCategoryRoute());
                                  } else {
                                    Get.toNamed(
                                      RouteHelper.getCategoryItemRoute(
                                        categoryController.categoryList![index].id,
                                        categoryController.categoryList![index].name!,
                                      ),
                                    );
                                  }
                                },
                                borderRadius: BorderRadius.circular(20),
                                child: SizedBox(
                                  width: 80,
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      // Square Pastel Container with Image Inside
                                      Container(
                                        height: 75,
                                        width: 75,
                                        padding: const EdgeInsets.all(10),
                                        decoration: BoxDecoration(
                                          color: cardBg,
                                          borderRadius: BorderRadius.circular(14),
                                        ),
                                        child: Center(
                                          child: CustomImage(
                                            image:
                                                '${categoryController.categoryList![index].imageFullUrl}',
                                            fit: BoxFit.contain,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      // Category Name Below the container
                                      Text(
                                        (index == 9 &&
                                                categoryController.categoryList!.length >
                                                    10)
                                            ? 'see_all'.tr
                                            : categoryController
                                                .categoryList![index].name!,
                                        style: robotoMedium.copyWith(
                                          fontSize: 11.5,
                                          height: 1.15,
                                          color: Theme.of(context)
                                              .textTheme
                                              .bodyLarge
                                              ?.color,
                                        ),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        textAlign: TextAlign.center,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        )
                      : CategoryShimmer(
                          categoryController: categoryController,
                        ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

class PharmacyCategoryView extends StatelessWidget {
  const PharmacyCategoryView({super.key, required this.categoryController});
  final CategoryController categoryController;

  @override
  Widget build(BuildContext context) {
    return const CategoryView();
  }
}

class FoodCategoryView extends StatelessWidget {
  const FoodCategoryView({super.key, required this.categoryController});
  final CategoryController categoryController;

  @override
  Widget build(BuildContext context) {
    return const CategoryView();
  }
}

class CategoryShimmer extends StatelessWidget {
  final CategoryController categoryController;
  const CategoryShimmer({super.key, required this.categoryController});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 8,
      padding: const EdgeInsets.only(left: Dimensions.paddingSizeDefault),
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      scrollDirection: Axis.horizontal,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(right: Dimensions.paddingSizeDefault),
          child: Shimmer(
            duration: const Duration(seconds: 2),
            enabled: categoryController.categoryList == null,
            child: Column(
              children: [
                Container(
                  height: 75,
                  width: 80,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                const SizedBox(height: 6),
                Container(
                  height: 12,
                  width: 55,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class PharmacyCategoryShimmer extends StatelessWidget {
  final CategoryController categoryController;
  const PharmacyCategoryShimmer({super.key, required this.categoryController});

  @override
  Widget build(BuildContext context) {
    return CategoryShimmer(categoryController: categoryController);
  }
}

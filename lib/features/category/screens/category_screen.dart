import 'package:friday_sa/features/category/controllers/category_controller.dart';
import 'package:friday_sa/helper/responsive_helper.dart';
import 'package:friday_sa/helper/route_helper.dart';
import 'package:friday_sa/util/dimensions.dart';
import 'package:friday_sa/util/styles.dart';
import 'package:friday_sa/common/widgets/custom_app_bar.dart';
import 'package:friday_sa/common/widgets/custom_image.dart';
import 'package:friday_sa/common/widgets/footer_view.dart';
import 'package:friday_sa/common/widgets/menu_drawer.dart';
import 'package:friday_sa/common/widgets/no_data_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:friday_sa/common/widgets/web_page_title_widget.dart';

class CategoryScreen extends StatefulWidget {
  const CategoryScreen({super.key});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  final ScrollController scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    Get.find<CategoryController>().getCategoryList(false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: CustomAppBar(title: 'categories'.tr),
      endDrawer: const MenuDrawer(),
      endDrawerEnableOpenDragGesture: false,
      body: SafeArea(
        child: SingleChildScrollView(
          controller: scrollController,
          child: FooterView(
            child: Column(
              children: [
                WebScreenTitleWidget(title: 'categories'.tr),
                SizedBox(
                  width: Dimensions.webMaxWidth,
                  child: GetBuilder<CategoryController>(
                    builder: (catController) {
                      if (catController.categoryList == null) {
                        return const Center(
                          child: CircularProgressIndicator(),
                        );
                      }
                      if (catController.categoryList!.isEmpty) {
                        return NoDataScreen(text: 'no_category_found'.tr);
                      }

                      final List<Color> bgColors = [
                        const Color(0xFFEAF8F1), // Light mint green
                        const Color(0xFFFDF0EE), // Light peach/pink
                        const Color(0xFFF2F5F8), // Soft lavender/gray
                        const Color(0xFFEBF5FA), // Light sky blue
                        const Color(0xFFFFF8E7), // Light warm yellow
                      ];

                      return GridView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        gridDelegate:
                            SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount:
                              ResponsiveHelper.isDesktop(context)
                                  ? 6
                                  : ResponsiveHelper.isTab(context)
                                  ? 4
                                  : 3,
                          childAspectRatio: 0.75,
                          mainAxisSpacing: Dimensions.paddingSizeDefault,
                          crossAxisSpacing: Dimensions.paddingSizeDefault,
                        ),
                        padding: const EdgeInsets.all(
                          Dimensions.paddingSizeDefault,
                        ),
                        itemCount: catController.categoryList!.length,
                        itemBuilder: (context, index) {
                          Color cardBg = bgColors[index % bgColors.length];

                          return InkWell(
                            onTap: () => Get.toNamed(
                              RouteHelper.getCategoryItemRoute(
                                catController.categoryList![index].id,
                                catController.categoryList![index].name!,
                              ),
                            ),
                            borderRadius: BorderRadius.circular(14),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                // Square Pastel Container with Image Inside
                                AspectRatio(
                                  aspectRatio: 1,
                                  child: Container(
                                    width: double.infinity,
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: cardBg,
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    child: Center(
                                      child: CustomImage(
                                        image:
                                            '${catController.categoryList![index].imageFullUrl}',
                                        fit: BoxFit.contain,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                // Category Name Below the square container
                                Text(
                                  catController.categoryList![index].name!,
                                  textAlign: TextAlign.center,
                                  style: robotoMedium.copyWith(
                                    fontSize: 12,
                                    height: 1.15,
                                    color: Theme.of(context)
                                        .textTheme
                                        .bodyLarge
                                        ?.color,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

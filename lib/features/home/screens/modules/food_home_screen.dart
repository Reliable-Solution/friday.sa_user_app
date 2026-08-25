import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:friday_sa/common/controllers/theme_controller.dart';
import 'package:friday_sa/features/home/widgets/highlight_widget.dart';
import 'package:friday_sa/features/home/widgets/views/category_view.dart';
import 'package:friday_sa/features/home/widgets/views/top_offers_near_me.dart';
import 'package:friday_sa/util/images.dart';
import 'package:friday_sa/features/home/widgets/views/best_store_nearby_view.dart';
import 'package:friday_sa/features/home/widgets/views/item_that_you_love_view.dart';
import 'package:friday_sa/features/home/widgets/views/just_for_you_view.dart';
import 'package:friday_sa/features/home/widgets/views/most_popular_item_view.dart';
import 'package:friday_sa/features/home/widgets/views/new_on_mart_view.dart';
import 'package:friday_sa/features/home/widgets/banner_view.dart';

class FoodHomeScreen extends StatelessWidget {
  const FoodHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RepaintBoundary(
          child: Container(
            width: MediaQuery.of(context).size.width,
            decoration: Get.find<ThemeController>().darkTheme
                ? null
                : const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(Images.foodModuleBannerBg),
                      fit: BoxFit.cover,
                    ),
                  ),
            child: const Column(
              children: [
                // BadWeatherWidget(),
                BannerView(isFeatured: false),
                SizedBox(height: 12),
              ],
            ),
          ),
        ),
        const RepaintBoundary(child: CategoryView()),
        // isLoggedIn ? const VisitAgainView(fromFood: true) : const SizedBox(),
        // const SpecialOfferView(isFood: true, isShop: false),
        const RepaintBoundary(child: HighlightWidget()),
        const RepaintBoundary(child: TopOffersNearMe()),
        // const BestReviewItemView(),
        const RepaintBoundary(child: BestStoreNearbyView()),
        const RepaintBoundary(child: ItemThatYouLoveView(forShop: false)),
        const RepaintBoundary(child: MostPopularItemView(isFood: true, isShop: false)),
        const RepaintBoundary(child: JustForYouView()),
        const RepaintBoundary(child: NewOnMartView(isNewStore: true, isPharmacy: false, isShop: false)),
      ],
    );
  }
}

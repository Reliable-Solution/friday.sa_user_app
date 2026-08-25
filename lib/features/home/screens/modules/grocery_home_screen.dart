import 'package:flutter/material.dart';
import 'package:friday_sa/features/flash_sale/widgets/flash_sale_view_widget.dart';
import 'package:friday_sa/features/home/widgets/highlight_widget.dart';
import 'package:friday_sa/features/home/widgets/views/banner_view.dart';
import 'package:friday_sa/features/home/widgets/views/best_store_nearby_view.dart';
import 'package:friday_sa/features/home/widgets/views/category_view.dart';
import 'package:friday_sa/features/home/widgets/views/promo_code_banner_view.dart';
import 'package:friday_sa/features/home/widgets/views/item_that_you_love_view.dart';
import 'package:friday_sa/features/home/widgets/views/just_for_you_view.dart';
import 'package:friday_sa/features/home/widgets/views/most_popular_item_view.dart';
import 'package:friday_sa/features/home/widgets/views/new_on_mart_view.dart';
import 'package:friday_sa/features/home/widgets/views/middle_section_banner_view.dart';
import 'package:friday_sa/features/home/widgets/views/promotional_banner_view.dart';
import 'package:friday_sa/features/home/widgets/views/top_offers_near_me.dart';
import 'package:friday_sa/helper/auth_helper.dart';

class GroceryHomeScreen extends StatelessWidget {
  const GroceryHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    bool isLoggedIn = AuthHelper.isLoggedIn();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RepaintBoundary(
          child: Container(
            width: MediaQuery.of(context).size.width,
            color: Theme.of(context).disabledColor.withValues(alpha: 0.1),
            child: const Column(
              children: [
                // BadWeatherWidget(),
                BannerView(isFeatured: false),
                SizedBox(height: 4),
              ],
            ),
          ),
        ),
        const RepaintBoundary(child: CategoryView()),
        // isLoggedIn ? const VisitAgainView() : const SizedBox(),
        // const SpecialOfferView(isFood: false, isShop: false),
        const RepaintBoundary(child: HighlightWidget()),
        const RepaintBoundary(child: FlashSaleViewWidget()),
        const RepaintBoundary(child: BestStoreNearbyView()),
        const RepaintBoundary(child: MostPopularItemView(isFood: false, isShop: false)),
        const RepaintBoundary(child: MiddleSectionBannerView()),
        // const BestReviewItemView(),
        const RepaintBoundary(child: JustForYouView()),
        const RepaintBoundary(child: TopOffersNearMe()),
        const RepaintBoundary(child: ItemThatYouLoveView(forShop: false)),
        isLoggedIn ? const RepaintBoundary(child: PromoCodeBannerView()) : const SizedBox(),
        const RepaintBoundary(child: NewOnMartView(isPharmacy: false, isShop: false)),
        const RepaintBoundary(child: PromotionalBannerView()),
      ],
    );
  }
}

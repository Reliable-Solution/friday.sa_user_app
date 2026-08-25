import 'package:flutter/material.dart';
import 'package:friday_sa/features/home/widgets/highlight_widget.dart';
import 'package:friday_sa/features/home/widgets/views/best_store_nearby_view.dart';
import 'package:friday_sa/features/home/widgets/views/common_condition_view.dart';
import 'package:friday_sa/features/home/widgets/views/just_for_you_view.dart';
import 'package:friday_sa/features/home/widgets/views/middle_section_banner_view.dart';
import 'package:friday_sa/features/home/widgets/views/new_on_mart_view.dart';
import 'package:friday_sa/features/home/widgets/views/promotional_banner_view.dart';
import 'package:friday_sa/features/home/widgets/views/top_offers_near_me.dart';
import 'package:friday_sa/features/home/widgets/banner_view.dart';
import 'package:friday_sa/features/home/widgets/views/category_view.dart';

class PharmacyHomeScreen extends StatelessWidget {
  const PharmacyHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
                SizedBox(height: 12),
              ],
            ),
          ),
        ),
        const RepaintBoundary(child: CategoryView()),
        // isLoggedIn ? const VisitAgainView() : const SizedBox(),
        // const ProductWithCategoriesView(),
        const RepaintBoundary(child: HighlightWidget()),
        const RepaintBoundary(child: MiddleSectionBannerView()),
        const RepaintBoundary(child: BestStoreNearbyView()),
        const RepaintBoundary(child: JustForYouView()),
        const RepaintBoundary(child: TopOffersNearMe()),
        const RepaintBoundary(child: NewOnMartView(isShop: false, isPharmacy: true, isNewStore: true)),
        const RepaintBoundary(child: CommonConditionView()),
        const RepaintBoundary(child: PromotionalBannerView()),
      ],
    );
  }
}

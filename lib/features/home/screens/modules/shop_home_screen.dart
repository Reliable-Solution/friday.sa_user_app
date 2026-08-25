import 'package:flutter/material.dart';
import 'package:friday_sa/features/home/widgets/brands_view_widget.dart';
import 'package:friday_sa/features/home/widgets/highlight_widget.dart';
import 'package:friday_sa/features/home/widgets/views/top_offers_near_me.dart';
import 'package:friday_sa/util/images.dart';
import 'package:friday_sa/features/flash_sale/widgets/flash_sale_view_widget.dart';
import 'package:friday_sa/features/home/widgets/views/product_with_categories_view.dart';
import 'package:friday_sa/features/home/widgets/views/featured_categories_view.dart';
import 'package:friday_sa/features/home/widgets/views/popular_store_view.dart';
import 'package:friday_sa/features/home/widgets/views/item_that_you_love_view.dart';
import 'package:friday_sa/features/home/widgets/views/just_for_you_view.dart';
import 'package:friday_sa/features/home/widgets/views/most_popular_item_view.dart';
import 'package:friday_sa/features/home/widgets/views/new_on_mart_view.dart';
import 'package:friday_sa/features/home/widgets/views/middle_section_banner_view.dart';
import 'package:friday_sa/features/home/widgets/views/promotional_banner_view.dart';
import 'package:friday_sa/features/home/widgets/banner_view.dart';
import 'package:friday_sa/features/home/widgets/views/category_view.dart';

class ShopHomeScreen extends StatelessWidget {
  const ShopHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RepaintBoundary(
          child: Container(
            width: MediaQuery.of(context).size.width,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage(Images.shopModuleBannerBg),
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
        // isLoggedIn ? const VisitAgainView() : const SizedBox(),
        const RepaintBoundary(child: MostPopularItemView(isFood: false, isShop: true)),
        const RepaintBoundary(child: FlashSaleViewWidget()),
        const RepaintBoundary(child: MiddleSectionBannerView()),
        const RepaintBoundary(child: HighlightWidget()),
        const RepaintBoundary(child: PopularStoreView()),
        const RepaintBoundary(child: BrandsViewWidget()),
        // const SpecialOfferView(isFood: false, isShop: true),
        const RepaintBoundary(child: ProductWithCategoriesView(fromShop: true)),
        const RepaintBoundary(child: JustForYouView()),
        const RepaintBoundary(child: TopOffersNearMe()),
        const RepaintBoundary(child: FeaturedCategoriesView()),
        // const StoreWiseBannerView(),
        const RepaintBoundary(child: ItemThatYouLoveView(forShop: true)),
        const RepaintBoundary(child: NewOnMartView(isShop: true, isPharmacy: false)),
        const RepaintBoundary(child: PromotionalBannerView()),
      ],
    );
  }
}

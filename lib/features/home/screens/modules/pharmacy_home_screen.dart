import 'package:flutter/material.dart';
import 'package:friday_sa/features/home/widgets/views/best_store_nearby_view.dart';
import 'package:friday_sa/features/home/widgets/views/middle_section_banner_view.dart';
import 'package:friday_sa/features/home/widgets/banner_view.dart';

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
                BannerView(isFeatured: false),
                SizedBox(height: 12),
              ],
            ),
          ),
        ),
        // const RepaintBoundary(child: BestStoreNearbyView()),
        const RepaintBoundary(child: MiddleSectionBannerView()),
      ],
    );
  }
}

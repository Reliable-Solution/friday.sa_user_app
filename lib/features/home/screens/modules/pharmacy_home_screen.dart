import 'package:flutter/material.dart';
import 'package:friday_sa/features/home/widgets/views/banner_view.dart';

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
            color: Theme.of(context).cardColor,
            child: const Column(
              children: [BannerView(isFeatured: false), SizedBox(height: 12)],
            ),
          ),
        ),
      ],
    );
  }
}

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:friday_sa/features/store/controllers/store_controller.dart';
import 'package:friday_sa/util/dimensions.dart';
import 'package:friday_sa/common/widgets/custom_image.dart';
import 'package:friday_sa/common/widgets/custom_snackbar.dart';
import 'package:url_launcher/url_launcher_string.dart';

class StoreBannerWidget extends StatelessWidget {
  const StoreBannerWidget({super.key, required this.storeController});
  final StoreController storeController;

  @override
  Widget build(BuildContext context) {
    final banners = storeController.storeBanners;
    return (banners != null && banners.isNotEmpty)
        ? Container(
            height: context.width * 0.22,
            width: double.infinity,
            margin: const EdgeInsets.only(top: 4),
            child: CarouselSlider.builder(
              options: CarouselOptions(
                autoPlay: true,
                enlargeCenterPage: true,
                disableCenter: true,
                viewportFraction: 1,
                autoPlayInterval: const Duration(seconds: 4),
              ),
              itemCount: banners.length,
              itemBuilder: (context, index, _) {
                if (index >= banners.length) return const SizedBox();
                final banner = banners[index];
                return InkWell(
                  onTap: () async {
                    String? url = banner.defaultLink;
                    if (url != null &&
                        url.isNotEmpty &&
                        await canLaunchUrlString(url)) {
                      await launchUrlString(
                        url,
                        mode: LaunchMode.externalApplication,
                      );
                    } else {
                      showCustomSnackBar('unable_to_found_url'.tr);
                    }
                  },
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(
                      Dimensions.radiusDefault,
                    ),
                    child: CustomImage(
                      image: '${banner.imageFullUrl ?? ''}',
                    ),
                  ),
                );
              },
            ),
          )
        : const SizedBox();
  }
}

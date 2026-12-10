
import 'package:get/get.dart';
import 'package:friday_sa/features/language/controllers/language_controller.dart';
import 'package:friday_sa/util/dimensions.dart';
import 'package:friday_sa/util/styles.dart';
import 'package:flutter/material.dart';

class TitleWidget extends StatelessWidget {
  const TitleWidget({
    super.key,
    required this.title,
    this.onTap,
    this.image,
    this.fontSize,
  });
  final String title;
  final Function? onTap;
  final String? image;
  final double? fontSize;

  @override
  Widget build(BuildContext context) {
    final bool ltr = Get.find<LocalizationController>().isLtr;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Text(
              title,
              style: robotoBold.copyWith(
                fontSize: fontSize ?? Dimensions.fontSizeLarge,
                color: Theme.of(context).textTheme.bodyLarge?.color,
              ),
            ),
            const SizedBox(width: Dimensions.paddingSizeSmall),
            image != null
                ? Image.asset(
                    image!,
                    height: fontSize != null ? (fontSize! + 2) : 20,
                    width: fontSize != null ? (fontSize! + 2) : 20,
                  )
                : const SizedBox(),
          ],
        ),
        (onTap != null)
            ? InkWell(
                onTap: onTap as void Function()?,
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    ltr ? 10 : 0,
                    5,
                    ltr ? 0 : 10,
                    5,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'see_all'.tr,
                        style: robotoBold.copyWith(
                          fontSize: Dimensions.fontSizeSmall,
                          color: const Color(0xFF1B8A29),
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Icon(
                        Icons.arrow_forward_ios,
                        size: 11,
                        color: Color(0xFF1B8A29),
                        textDirection: TextDirection.ltr,
                      ),
                    ],
                  ),
                ),
              )
            : const SizedBox(),
      ],
    );
  }
}

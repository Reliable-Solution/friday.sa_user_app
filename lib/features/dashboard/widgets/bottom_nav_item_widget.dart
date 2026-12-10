import 'package:flutter/material.dart';
import 'package:friday_sa/util/dimensions.dart';
import 'package:friday_sa/util/styles.dart';

class BottomNavItemWidget extends StatelessWidget {
  const BottomNavItemWidget({
    super.key,
    this.onTap,
    this.isSelected = false,
    required this.title,
    required this.selectedIcon,
    required this.unSelectedIcon,
  });
  final String selectedIcon;
  final String unSelectedIcon;
  final String title;
  final Function? onTap;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final Color itemColor = isSelected
        ? Theme.of(context).primaryColor
        : (isDarkMode ? const Color(0xFF9CA3AF) : const Color(0xFF6B7280));

    return Expanded(
      child: InkWell(
        onTap: onTap as void Function()?,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              isSelected ? selectedIcon : unSelectedIcon,
              height: 25,
              width: 25,
              color: itemColor,
            ),
            SizedBox(
              height: isSelected
                  ? Dimensions.paddingSizeExtraSmall
                  : Dimensions.paddingSizeSmall,
            ),
            Text(
              title,
              style: robotoRegular.copyWith(
                color: itemColor,
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

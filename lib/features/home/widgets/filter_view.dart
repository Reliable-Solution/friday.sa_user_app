import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:friday_sa/helper/responsive_helper.dart';
import 'package:friday_sa/features/store/controllers/store_controller.dart';
import 'package:friday_sa/util/dimensions.dart';
import 'package:friday_sa/util/styles.dart';

class FilterView extends StatelessWidget {
  const FilterView({super.key, required this.storeController});
  final StoreController storeController;

  @override
  Widget build(BuildContext context) {
    bool isFilterActive = storeController.filterType != 'all';

    return storeController.storeModel != null
        ? PopupMenuButton<String>(
            padding: EdgeInsets.zero,
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
            ),
            itemBuilder: (context) {
              return [
                _buildPopupItem(context, 'all', 'all'.tr),
                _buildPopupItem(context, 'take_away', 'take_away'.tr),
                _buildPopupItem(context, 'delivery', 'delivery'.tr),
              ];
            },
            onSelected: (String value) => storeController.setFilterType(value),
            child: Container(
              height: ResponsiveHelper.isDesktop(context) ? 31 : 28,
              width: ResponsiveHelper.isDesktop(context) ? 31 : 28,
              decoration: BoxDecoration(
                color: isFilterActive
                    ? Theme.of(context).primaryColor
                    : Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                border: Border.all(
                  color: isFilterActive
                      ? Theme.of(context).primaryColor
                      : Theme.of(context).primaryColor.withValues(alpha: 0.6),
                  width: 1.2,
                ),
                boxShadow: isFilterActive
                    ? [
                        BoxShadow(
                          color: Theme.of(context).primaryColor.withValues(alpha: 0.25),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ]
                    : null,
              ),
              child: Icon(
                Icons.filter_list_rounded,
                color: isFilterActive ? Colors.white : Theme.of(context).primaryColor,
                size: 18,
              ),
            ),
          )
        : Container(
            height: ResponsiveHelper.isDesktop(context) ? 31 : 28,
            width: ResponsiveHelper.isDesktop(context) ? 31 : 28,
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
              border: Border.all(
                color: Theme.of(context).primaryColor.withValues(alpha: 0.4),
              ),
            ),
            child: Icon(
              Icons.filter_list_rounded,
              color: Theme.of(context).primaryColor.withValues(alpha: 0.4),
              size: 18,
            ),
          );
  }

  PopupMenuItem<String> _buildPopupItem(
    BuildContext context,
    String value,
    String title,
  ) {
    bool isSelected = storeController.filterType == value;
    return PopupMenuItem<String>(
      value: value,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: robotoMedium.copyWith(
              color: isSelected
                  ? Theme.of(context).primaryColor
                  : Theme.of(context).textTheme.bodyLarge?.color,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              fontSize: 13,
            ),
          ),
          if (isSelected)
            Icon(
              Icons.check_rounded,
              color: Theme.of(context).primaryColor,
              size: 17,
            ),
        ],
      ),
    );
  }
}

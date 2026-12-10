import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:friday_sa/features/checkout/controllers/checkout_controller.dart';
import 'package:friday_sa/util/app_constants.dart';
import 'package:friday_sa/util/dimensions.dart';
import 'package:friday_sa/util/styles.dart';

class DeliveryInstructionView extends StatefulWidget {
  const DeliveryInstructionView({super.key});

  @override
  State<DeliveryInstructionView> createState() =>
      _DeliveryInstructionViewState();
}

class _DeliveryInstructionViewState extends State<DeliveryInstructionView> {
  ExpansibleController controller = ExpansibleController();

  IconData _getInstructionIcon(int index) {
    switch (index) {
      case 0:
        return Icons.meeting_room_outlined;
      case 1:
        return Icons.table_restaurant_outlined;
      case 2:
        return Icons.phone_paused_outlined;
      case 3:
        return Icons.volume_mute_outlined;
      default:
        return Icons.local_shipping_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: Dimensions.paddingSizeLarge,
        vertical: Dimensions.paddingSizeExtraSmall,
      ),
      child: GetBuilder<CheckoutController>(
        builder: (orderController) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Theme(
                data: Theme.of(
                  context,
                ).copyWith(dividerColor: Colors.transparent),
                child: ExpansionTile(
                  key: widget.key,
                  controller: controller,
                  title: Text(
                    'add_more_delivery_instruction'.tr,
                    style: robotoMedium,
                  ),
                  subtitle: orderController.selectedInstruction != -1
                      ? Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: Theme.of(context)
                                      .primaryColor
                                      .withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(
                                    Dimensions.radiusSmall,
                                  ),
                                  border: Border.all(
                                    color: Theme.of(context)
                                        .primaryColor
                                        .withValues(alpha: 0.25),
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      _getInstructionIcon(
                                          orderController.selectedInstruction),
                                      size: 13,
                                      color: Theme.of(context).primaryColor,
                                    ),
                                    const SizedBox(width: 5),
                                    Text(
                                      AppConstants
                                          .deliveryInstructionList[
                                              orderController.selectedInstruction]
                                          .tr,
                                      style: robotoMedium.copyWith(
                                        fontSize:
                                            Dimensions.fontSizeExtraSmall + 1,
                                        color: Theme.of(context).primaryColor,
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    InkWell(
                                      onTap: () {
                                        orderController.setInstruction(-1);
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.all(2),
                                        decoration: BoxDecoration(
                                          color: Theme.of(context)
                                              .primaryColor
                                              .withValues(alpha: 0.15),
                                          shape: BoxShape.circle,
                                        ),
                                        child: Icon(
                                          Icons.close,
                                          size: 11,
                                          color: Theme.of(context).primaryColor,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        )
                      : null,
                  trailing: Icon(
                    orderController.isExpanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    size: 22,
                    color: Theme.of(context).primaryColor,
                  ),
                  tilePadding: const EdgeInsets.symmetric(
                    horizontal: 0,
                    vertical: 0,
                  ),
                  onExpansionChanged: (value) =>
                      orderController.expandedUpdate(value),
                  children: [
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: AppConstants.deliveryInstructionList.length,
                      itemBuilder: (context, index) {
                        bool isSelected =
                            orderController.selectedInstruction == index;
                        return InkWell(
                          borderRadius: BorderRadius.circular(
                            Dimensions.radiusSmall,
                          ),
                          onTap: () {
                            if (isSelected) {
                              orderController.setInstruction(-1);
                            } else {
                              orderController.setInstruction(index);
                              if (controller.isExpanded) {
                                controller.collapse();
                              }
                            }
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? Theme.of(context)
                                      .primaryColor
                                      .withValues(alpha: 0.08)
                                  : Theme.of(context).cardColor,
                              borderRadius: BorderRadius.circular(
                                Dimensions.radiusSmall,
                              ),
                              border: Border.all(
                                color: isSelected
                                    ? Theme.of(context).primaryColor
                                    : Theme.of(context)
                                        .disabledColor
                                        .withValues(alpha: 0.25),
                                width: isSelected ? 1.2 : 1.0,
                              ),
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: Dimensions.paddingSizeSmall,
                              vertical: 8,
                            ),
                            margin: const EdgeInsets.only(
                              bottom: 6,
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  _getInstructionIcon(index),
                                  color: isSelected
                                      ? Theme.of(context).primaryColor
                                      : Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.color
                                          ?.withValues(alpha: 0.7),
                                  size: 16,
                                ),
                                const SizedBox(
                                  width: Dimensions.paddingSizeSmall,
                                ),
                                Expanded(
                                  child: Text(
                                    AppConstants
                                        .deliveryInstructionList[index]
                                        .tr,
                                    style: isSelected
                                        ? robotoMedium.copyWith(
                                            fontSize: Dimensions.fontSizeSmall,
                                            color:
                                                Theme.of(context).primaryColor,
                                          )
                                        : robotoRegular.copyWith(
                                            fontSize: Dimensions.fontSizeSmall,
                                            color: Theme.of(context)
                                                .textTheme
                                                .bodyLarge
                                                ?.color,
                                          ),
                                  ),
                                ),
                                Icon(
                                  isSelected
                                      ? Icons.check_circle
                                      : Icons.radio_button_off,
                                  color: isSelected
                                      ? Theme.of(context).primaryColor
                                      : Theme.of(context)
                                          .disabledColor
                                          .withValues(alpha: 0.35),
                                  size: 16,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),

            ],
          );
        },
      ),
    );
  }
}

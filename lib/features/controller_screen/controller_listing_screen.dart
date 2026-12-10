import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer_animation/shimmer_animation.dart';
import 'package:friday_sa/common/widgets/custom_app_bar.dart';
import 'package:friday_sa/features/controller_screen/controller/controller_screen_controller.dart';
import 'package:friday_sa/features/controller_screen/screens/add_controller_sheet.dart';
import 'package:friday_sa/helper/route_helper.dart';

class ControllerListingScreen extends StatefulWidget {
  const ControllerListingScreen({super.key});

  @override
  State<ControllerListingScreen> createState() =>
      _ControllerListingScreenState();
}

class _ControllerListingScreenState extends State<ControllerListingScreen> {
  ScrollController scrollController = ScrollController();

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      await Get.find<ControllerController>().getController();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: CustomAppBar(title: "myControllers".tr),
      endDrawerEnableOpenDragGesture: false,
      body: GetBuilder<ControllerController>(
        builder: (controller) {
          return RefreshIndicator(
            onRefresh: () {
              return Get.find<ControllerController>().getController();
            },
            child: ListView(
              children: [
                ListView.builder(
                  shrinkWrap: true,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: (controller.controllerList?.length ?? 3) + 1,
                  itemBuilder: (context, index) {
                    final docData =
                        (controller.controllerList?.length ?? 3) <= index
                            ? null
                            : controller.controllerList?[index];

                    return (controller.controllerList?.length ?? 3) <= index
                        ? GestureDetector(
                            onTap: showControllerSheet,
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: Theme.of(context).primaryColor.withValues(alpha: 0.6),
                                  width: 1.5,
                                ),
                                color: isDark
                                    ? Theme.of(context).cardColor
                                    : Theme.of(context).primaryColor.withValues(alpha: 0.06),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.03),
                                    blurRadius: 8,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              height: 85,
                              alignment: Alignment.center,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.add_circle_outline_rounded,
                                    color: Theme.of(context).primaryColor,
                                    size: 22,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    "addController".tr,
                                    style: TextStyle(
                                      color: isDark
                                          ? Colors.white
                                          : Theme.of(context).primaryColor,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                        : Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: controller.controllerList == null
                                    ? (isDark ? Colors.white12 : Colors.grey.shade300)
                                    : Theme.of(context).primaryColor.withValues(alpha: 0.35),
                                width: 1.2,
                              ),
                              color: controller.controllerList == null
                                  ? (isDark ? Theme.of(context).cardColor : Colors.grey.shade100)
                                  : (isDark
                                      ? Theme.of(context).cardColor
                                      : Theme.of(context).primaryColor.withValues(alpha: .06)),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.03),
                                  blurRadius: 6,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 14,
                            ),
                            margin: const EdgeInsets.only(bottom: 12),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      controller.controllerList == null
                                          ? Shimmer(
                                              child: Container(
                                                height: 16,
                                                width: 140,
                                                decoration: BoxDecoration(
                                                  color: isDark
                                                      ? Colors.grey.shade800
                                                      : Colors.grey.shade300,
                                                  borderRadius: BorderRadius.circular(4),
                                                ),
                                              ),
                                            )
                                          : Text(
                                              "${'controller'.tr} ${index + 1}",
                                              style: TextStyle(
                                                fontWeight: FontWeight.w600,
                                                fontSize: 15,
                                                color: isDark ? Colors.white : Colors.black87,
                                              ),
                                            ),
                                      const SizedBox(height: 6),
                                      controller.controllerList == null
                                          ? Shimmer(
                                              child: Container(
                                                height: 12,
                                                width: 100,
                                                decoration: BoxDecoration(
                                                  color: isDark
                                                      ? Colors.grey.shade800
                                                      : Colors.grey.shade300,
                                                  borderRadius: BorderRadius.circular(4),
                                                ),
                                              ),
                                            )
                                          : Text(
                                              "${'channel_id'.tr}: ${docData?.channelId ?? ""}",
                                              style: TextStyle(
                                                fontSize: 13,
                                                color: isDark
                                                    ? Colors.grey.shade400
                                                    : Colors.grey.shade600,
                                              ),
                                            ),
                                    ],
                                  ),
                                ),
                                if (controller.controllerList != null)
                                  IconButton(
                                    onPressed: () {
                                      Get.toNamed(
                                        RouteHelper.getControllerRoute(
                                          channelId: docData?.channelId ?? '',
                                          readKey: docData?.readKey ?? '',
                                          writeKey: docData?.writeKey ?? '',
                                        ),
                                      );
                                    },
                                    icon: Icon(
                                      Icons.remove_red_eye_rounded,
                                      color: isDark ? Colors.white70 : Colors.black54,
                                    ),
                                  ),
                                if (controller.controllerList != null)
                                  controller.isDeleteLoading &&
                                          controller.deleteId == docData?.id
                                      ? Container(
                                          height: 24,
                                          width: 24,
                                          margin: const EdgeInsets.symmetric(horizontal: 10),
                                          child: const CircularProgressIndicator(
                                            strokeWidth: 2.5,
                                          ),
                                        )
                                      : IconButton(
                                          onPressed: () =>
                                              controller.deleteController(
                                                docData?.id ?? 0,
                                              ),
                                          icon: const Icon(
                                            Icons.delete_outline_rounded,
                                            color: Colors.redAccent,
                                          ),
                                        ),
                              ],
                            ),
                          );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  String capLatter(String value) {
    return value.split('').first.toUpperCase() +
        value.substring(1, value.length);
  }
}

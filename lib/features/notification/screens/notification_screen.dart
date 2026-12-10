import 'package:friday_sa/common/widgets/custom_asset_image_widget.dart';
import 'package:friday_sa/common/widgets/web_page_title_widget.dart';
import 'package:friday_sa/features/notification/controllers/notification_controller.dart';
import 'package:friday_sa/features/notification/widgets/notification_bottom_sheet.dart';
import 'package:friday_sa/features/splash/controllers/splash_controller.dart';
import 'package:friday_sa/helper/auth_helper.dart';
import 'package:friday_sa/helper/date_converter.dart';
import 'package:friday_sa/helper/responsive_helper.dart';
import 'package:friday_sa/helper/route_helper.dart';
import 'package:friday_sa/util/dimensions.dart';
import 'package:friday_sa/util/images.dart';
import 'package:friday_sa/util/styles.dart';
import 'package:friday_sa/common/widgets/custom_app_bar.dart';
import 'package:friday_sa/common/widgets/custom_image.dart';
import 'package:friday_sa/common/widgets/footer_view.dart';
import 'package:friday_sa/common/widgets/menu_drawer.dart';
import 'package:friday_sa/common/widgets/no_data_screen.dart';
import 'package:friday_sa/common/widgets/not_logged_in_screen.dart';
import 'package:friday_sa/features/notification/widgets/notification_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key, this.fromNotification = false});
  final bool fromNotification;

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  Future<void> _loadData() async {
    Get.find<NotificationController>().clearNotification();
    if (Get.find<SplashController>().configModel == null) {
      await Get.find<SplashController>().getConfigData();
    }
    if (AuthHelper.isLoggedIn()) {
      Get.find<NotificationController>().getNotificationList(true);
    }
  }

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (didPop, result) async {
        if (widget.fromNotification) {
          Get.offAllNamed(RouteHelper.getInitialRoute());
        } else {
          return;
        }
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).brightness == Brightness.dark
            ? Theme.of(context).scaffoldBackgroundColor
            : const Color(0xFFF9FAFB),
        appBar: CustomAppBar(
          title: 'notification'.tr,
          onBackPressed: () {
            if (widget.fromNotification) {
              Get.offAllNamed(RouteHelper.getInitialRoute());
            } else {
              Get.back();
            }
          },
        ),
        endDrawer: const MenuDrawer(),
        endDrawerEnableOpenDragGesture: false,
        body: AuthHelper.isLoggedIn()
            ? GetBuilder<NotificationController>(
                builder: (notificationController) {
                  if (notificationController.notificationList != null) {
                    notificationController.saveSeenNotificationCount(
                      notificationController.notificationList!.length,
                    );
                  }
                  List<DateTime> dateTimeList = [];
                  return notificationController.notificationList != null
                      ? notificationController.notificationList!.isNotEmpty
                            ? RefreshIndicator(
                                onRefresh: () async {
                                  await notificationController
                                      .getNotificationList(true);
                                },
                                child: SingleChildScrollView(
                                  physics: const AlwaysScrollableScrollPhysics(
                                    parent: ClampingScrollPhysics(),
                                  ),
                                  child: FooterView(
                                    child: Column(
                                      children: [
                                        WebScreenTitleWidget(
                                          title: 'notification'.tr,
                                        ),
                                        Builder(
                                          builder: (context) {
                                            final bool hasUnread =
                                                notificationController
                                                    .hasUnreadNotification();
                                            final int
                                            unreadCount = notificationController
                                                .getUnreadNotificationCount();
                                            final Color activeColor = Theme.of(
                                              context,
                                            ).primaryColor;
                                            final Color disabledColor =
                                                Theme.of(context).disabledColor;

                                            return Center(
                                              child: SizedBox(
                                                width: Dimensions.webMaxWidth,
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                        left: Dimensions
                                                            .paddingSizeDefault,
                                                        right: Dimensions
                                                            .paddingSizeDefault,
                                                        top: 4,
                                                        bottom: 0,
                                                      ),
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      // Unread count badge (Modern Outlined)
                                                      Container(
                                                        padding:
                                                            const EdgeInsets.symmetric(
                                                              horizontal: 10,
                                                              vertical: 5,
                                                            ),
                                                        decoration: BoxDecoration(
                                                          color: hasUnread
                                                              ? activeColor
                                                                    .withValues(
                                                                      alpha:
                                                                          0.08,
                                                                    )
                                                              : disabledColor
                                                                    .withValues(
                                                                      alpha:
                                                                          0.05,
                                                                    ),
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                8,
                                                              ),
                                                          border: Border.all(
                                                            color: hasUnread
                                                                ? activeColor
                                                                      .withValues(
                                                                        alpha:
                                                                            0.3,
                                                                      )
                                                                : disabledColor
                                                                      .withValues(
                                                                        alpha:
                                                                            0.2,
                                                                      ),
                                                            width: 1,
                                                          ),
                                                        ),
                                                        child: Row(
                                                          mainAxisSize:
                                                              MainAxisSize.min,
                                                          children: [
                                                            Container(
                                                              height: 6,
                                                              width: 6,
                                                              decoration: BoxDecoration(
                                                                color: hasUnread
                                                                    ? activeColor
                                                                    : disabledColor,
                                                                shape: BoxShape
                                                                    .circle,
                                                              ),
                                                            ),
                                                            const SizedBox(
                                                              width: 6,
                                                            ),
                                                            Text(
                                                              '$unreadCount ${'unread'.tr}',
                                                              style: robotoMedium.copyWith(
                                                                fontSize: Dimensions
                                                                    .fontSizeSmall,
                                                                color: hasUnread
                                                                    ? activeColor
                                                                    : disabledColor,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),

                                                      // Mark all as read button (Modern Outlined Button)
                                                      InkWell(
                                                        onTap: hasUnread
                                                            ? () => notificationController
                                                                  .markAllAsRead()
                                                            : null,
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              8,
                                                            ),
                                                        child: Container(
                                                          padding:
                                                              const EdgeInsets.symmetric(
                                                                horizontal: 12,
                                                                vertical: 6,
                                                              ),
                                                          decoration: BoxDecoration(
                                                            color: hasUnread
                                                                ? activeColor
                                                                      .withValues(
                                                                        alpha:
                                                                            0.08,
                                                                      )
                                                                : Theme.of(
                                                                    context,
                                                                  ).cardColor,
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                  8,
                                                                ),
                                                            border: Border.all(
                                                              color: hasUnread
                                                                  ? activeColor
                                                                  : disabledColor
                                                                        .withValues(
                                                                          alpha:
                                                                              0.25,
                                                                        ),
                                                              width: 1.2,
                                                            ),
                                                          ),
                                                          child: Text(
                                                            'mark_all_as_read'
                                                                .tr,
                                                            style: robotoMedium.copyWith(
                                                              fontSize: Dimensions
                                                                  .fontSizeSmall,
                                                              color: hasUnread
                                                                  ? activeColor
                                                                  : disabledColor,
                                                              fontWeight:
                                                                  hasUnread
                                                                  ? FontWeight
                                                                        .w600
                                                                  : FontWeight
                                                                        .normal,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            );
                                          },
                                        ),
                                        Center(
                                          child: SizedBox(
                                            width: Dimensions.webMaxWidth,
                                            child: ListView.builder(
                                              itemCount: notificationController
                                                  .notificationList!
                                                  .length,
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: Dimensions
                                                        .paddingSizeDefault,
                                                    vertical: Dimensions
                                                        .paddingSizeSmall,
                                                  ),
                                              physics:
                                                  const NeverScrollableScrollPhysics(),
                                              shrinkWrap: true,
                                              itemBuilder: (context, index) {
                                                final bool isDarkMode =
                                                    Theme.of(
                                                      context,
                                                    ).brightness ==
                                                    Brightness.dark;
                                                final notification =
                                                    notificationController
                                                        .notificationList![index];
                                                DateTime originalDateTime =
                                                    DateConverter.dateTimeStringToDate(
                                                      notification.createdAt!,
                                                    );
                                                DateTime convertedDate =
                                                    DateTime(
                                                      originalDateTime.year,
                                                      originalDateTime.month,
                                                      originalDateTime.day,
                                                    );
                                                bool addTitle = false;
                                                if (!dateTimeList.contains(
                                                  convertedDate,
                                                )) {
                                                  addTitle = true;
                                                  dateTimeList.add(
                                                    convertedDate,
                                                  );
                                                }

                                                bool
                                                isSeen = notificationController
                                                    .getSeenNotificationIdList()!
                                                    .contains(notification.id);

                                                final String type =
                                                    notification.data?.type ??
                                                    '';
                                                final String title =
                                                    notification.data?.title ??
                                                    '';
                                                final String description =
                                                    notification
                                                        .data
                                                        ?.description ??
                                                    '';
                                                final String? imageFullUrl =
                                                    notification.imageFullUrl;

                                                return Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    // Clean subtle date title
                                                    if (addTitle)
                                                      Padding(
                                                        padding:
                                                            const EdgeInsets.only(
                                                              top: 14,
                                                              bottom: 8,
                                                              left: 2,
                                                            ),
                                                        child: Text(
                                                          DateConverter.dateTimeStringToDateOnly(
                                                            notification
                                                                .createdAt!,
                                                          ),
                                                          style: robotoMedium.copyWith(
                                                            fontSize: Dimensions
                                                                .fontSizeSmall,
                                                            color: Theme.of(
                                                              context,
                                                            ).hintColor,
                                                          ),
                                                        ),
                                                      ),

                                                    // --- Clean Card with Clear Read/Unread Distinction ---
                                                    Container(
                                                      margin:
                                                          const EdgeInsets.only(
                                                            bottom: 8,
                                                          ),
                                                      decoration: BoxDecoration(
                                                        color: isDarkMode
                                                            ? (isSeen
                                                                  ? Theme.of(
                                                                      context,
                                                                    ).cardColor
                                                                  : Theme.of(
                                                                      context,
                                                                    ).cardColor.withValues(
                                                                      alpha:
                                                                          0.95,
                                                                    ))
                                                            : (isSeen
                                                                  ? Theme.of(
                                                                      context,
                                                                    ).cardColor
                                                                  : Theme.of(
                                                                      context,
                                                                    ).primaryColor.withValues(
                                                                      alpha:
                                                                          0.05,
                                                                    )),
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              12,
                                                            ),
                                                        border: Border.all(
                                                          color: isDarkMode
                                                              ? (isSeen
                                                                    ? Colors
                                                                          .white
                                                                          .withValues(
                                                                            alpha:
                                                                                0.08,
                                                                          )
                                                                    : Theme.of(
                                                                        context,
                                                                      ).primaryColor.withValues(
                                                                        alpha:
                                                                            0.45,
                                                                      ))
                                                              : (isSeen
                                                                    ? Colors
                                                                          .grey
                                                                          .shade100
                                                                    : Theme.of(
                                                                        context,
                                                                      ).primaryColor.withValues(
                                                                        alpha:
                                                                            0.28,
                                                                      )),
                                                          width: isSeen
                                                              ? 1.0
                                                              : 1.2,
                                                        ),
                                                        boxShadow: [
                                                          BoxShadow(
                                                            color: isDarkMode
                                                                ? Colors.black
                                                                      .withValues(
                                                                        alpha:
                                                                            0.25,
                                                                      )
                                                                : (isSeen
                                                                      ? Colors.black.withValues(
                                                                          alpha:
                                                                              0.02,
                                                                        )
                                                                      : Theme.of(
                                                                          context,
                                                                        ).primaryColor.withValues(
                                                                          alpha:
                                                                              0.06,
                                                                        )),
                                                            blurRadius: 6,
                                                            spreadRadius: 0,
                                                            offset:
                                                                const Offset(
                                                                  0,
                                                                  1,
                                                                ),
                                                          ),
                                                        ],
                                                      ),
                                                      child: Material(
                                                        color:
                                                            Colors.transparent,
                                                        child: InkWell(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                12,
                                                              ),
                                                          onTap: () {
                                                            notificationController
                                                                .addSeenNotificationId(
                                                                  notification
                                                                      .id!,
                                                                );

                                                            if (ResponsiveHelper.isDesktop(
                                                              context,
                                                            )) {
                                                              showDialog(
                                                                context:
                                                                    context,
                                                                builder:
                                                                    (
                                                                      BuildContext
                                                                      context,
                                                                    ) {
                                                                      return NotificationDialogWidget(
                                                                        notificationModel:
                                                                            notification,
                                                                      );
                                                                    },
                                                              );
                                                            } else {
                                                              showModalBottomSheet(
                                                                isScrollControlled:
                                                                    true,
                                                                useRootNavigator:
                                                                    true,
                                                                context: Get
                                                                    .context!,
                                                                backgroundColor:
                                                                    Theme.of(
                                                                      context,
                                                                    ).cardColor,
                                                                shape: const RoundedRectangleBorder(
                                                                  borderRadius: BorderRadius.only(
                                                                    topLeft: Radius.circular(
                                                                      Dimensions
                                                                          .radiusExtraLarge,
                                                                    ),
                                                                    topRight: Radius.circular(
                                                                      Dimensions
                                                                          .radiusExtraLarge,
                                                                    ),
                                                                  ),
                                                                ),
                                                                builder: (context) {
                                                                  return ConstrainedBox(
                                                                    constraints: BoxConstraints(
                                                                      maxHeight:
                                                                          MediaQuery.of(
                                                                            context,
                                                                          ).size.height *
                                                                          0.8,
                                                                    ),
                                                                    child: NotificationBottomSheet(
                                                                      notificationModel:
                                                                          notification,
                                                                    ),
                                                                  );
                                                                },
                                                              );
                                                            }
                                                          },
                                                          child: Padding(
                                                            padding:
                                                                const EdgeInsets.all(
                                                                  12,
                                                                ),
                                                            child: Row(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .center,
                                                              children: [
                                                                // Left Icon
                                                                Container(
                                                                  width: 42,
                                                                  height: 42,
                                                                  decoration: BoxDecoration(
                                                                    color:
                                                                        isDarkMode
                                                                        ? (isSeen
                                                                              ? Colors.white.withValues(
                                                                                  alpha: 0.06,
                                                                                )
                                                                              : Theme.of(
                                                                                  context,
                                                                                ).primaryColor.withValues(
                                                                                  alpha: 0.18,
                                                                                ))
                                                                        : (isSeen
                                                                              ? Theme.of(
                                                                                  context,
                                                                                ).primaryColor.withValues(
                                                                                  alpha: 0.08,
                                                                                )
                                                                              : Theme.of(context).primaryColor.withValues(
                                                                                  alpha: 0.16,
                                                                                )),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                          10,
                                                                        ),
                                                                  ),
                                                                  child: Center(
                                                                    child:
                                                                        type ==
                                                                            'push_notification'
                                                                        ? Icon(
                                                                            Icons.notifications_active_rounded,
                                                                            size:
                                                                                20,
                                                                            color:
                                                                                isDarkMode
                                                                                ? (isSeen
                                                                                      ? Colors.white70
                                                                                      : const Color(
                                                                                          0xFF4CAF50,
                                                                                        ))
                                                                                : Theme.of(
                                                                                    context,
                                                                                  ).primaryColor,
                                                                          )
                                                                        : type ==
                                                                              'order_status'
                                                                        ? Icon(
                                                                            Icons.local_mall_rounded,
                                                                            size:
                                                                                20,
                                                                            color:
                                                                                isDarkMode
                                                                                ? (isSeen
                                                                                      ? Colors.white70
                                                                                      : const Color(
                                                                                          0xFF4CAF50,
                                                                                        ))
                                                                                : Theme.of(
                                                                                    context,
                                                                                  ).primaryColor,
                                                                          )
                                                                        : const CustomAssetImageWidget(
                                                                            Images.referEarnIcon,
                                                                            height:
                                                                                20,
                                                                            width:
                                                                                20,
                                                                            fit:
                                                                                BoxFit.cover,
                                                                          ),
                                                                  ),
                                                                ),
                                                                const SizedBox(
                                                                  width: 12,
                                                                ),

                                                                // Content Text
                                                                Expanded(
                                                                  child: Column(
                                                                    crossAxisAlignment:
                                                                        CrossAxisAlignment
                                                                            .start,
                                                                    children: [
                                                                      Row(
                                                                        crossAxisAlignment:
                                                                            CrossAxisAlignment.center,
                                                                        children: [
                                                                          // Unread Green Dot Indicator
                                                                          if (!isSeen) ...[
                                                                            Container(
                                                                              width: 8,
                                                                              height: 8,
                                                                              margin: const EdgeInsets.only(
                                                                                right: 6,
                                                                              ),
                                                                              decoration: BoxDecoration(
                                                                                color: isDarkMode
                                                                                    ? const Color(
                                                                                        0xFF4CAF50,
                                                                                      )
                                                                                    : Theme.of(
                                                                                        context,
                                                                                      ).primaryColor,
                                                                                shape: BoxShape.circle,
                                                                              ),
                                                                            ),
                                                                          ],
                                                                          Expanded(
                                                                            child: Text(
                                                                              title,
                                                                              maxLines: 1,
                                                                              overflow: TextOverflow.ellipsis,
                                                                              style: robotoBold.copyWith(
                                                                                fontSize: Dimensions.fontSizeDefault,
                                                                                color: isDarkMode
                                                                                    ? (isSeen
                                                                                          ? Colors.white70
                                                                                          : Colors.white)
                                                                                    : (isSeen
                                                                                          ? Colors.black87.withValues(
                                                                                              alpha: 0.7,
                                                                                            )
                                                                                          : Colors.black87),
                                                                                fontWeight: isSeen
                                                                                    ? FontWeight.w500
                                                                                    : FontWeight.w700,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                          const SizedBox(
                                                                            width:
                                                                                6,
                                                                          ),
                                                                          Text(
                                                                            DateConverter.dateTimeStringToFormattedTime(
                                                                              notification.createdAt!,
                                                                            ),
                                                                            style: robotoRegular.copyWith(
                                                                              fontSize: Dimensions.fontSizeExtraSmall,
                                                                              color: isSeen
                                                                                  ? (isDarkMode
                                                                                        ? Colors.white38
                                                                                        : Theme.of(
                                                                                            context,
                                                                                          ).hintColor)
                                                                                  : (isDarkMode
                                                                                        ? const Color(
                                                                                            0xFF4CAF50,
                                                                                          )
                                                                                        : Theme.of(
                                                                                            context,
                                                                                          ).primaryColor),
                                                                              fontWeight: isSeen
                                                                                  ? FontWeight.normal
                                                                                  : FontWeight.w600,
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                      const SizedBox(
                                                                        height:
                                                                            4,
                                                                      ),
                                                                      Text(
                                                                        description,
                                                                        maxLines:
                                                                            2,
                                                                        overflow:
                                                                            TextOverflow.ellipsis,
                                                                        style: robotoRegular.copyWith(
                                                                          fontSize:
                                                                              Dimensions.fontSizeSmall,
                                                                          height:
                                                                              1.3,
                                                                          color:
                                                                              isDarkMode
                                                                              ? (isSeen
                                                                                    ? Colors.white54
                                                                                    : Colors.white70)
                                                                              : (isSeen
                                                                                    ? Theme.of(
                                                                                        context,
                                                                                      ).disabledColor
                                                                                    : const Color(
                                                                                        0xFF4B5563,
                                                                                      )),
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ),

                                                                // Image thumbnail if available
                                                                if (type ==
                                                                        'push_notification' &&
                                                                    imageFullUrl !=
                                                                        null &&
                                                                    imageFullUrl
                                                                        .isNotEmpty) ...[
                                                                  const SizedBox(
                                                                    width: 10,
                                                                  ),
                                                                  ClipRRect(
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                          Dimensions
                                                                              .radiusSmall,
                                                                        ),
                                                                    child: CustomImage(
                                                                      image:
                                                                          imageFullUrl,
                                                                      height:
                                                                          42,
                                                                      width: 55,
                                                                      fit: BoxFit
                                                                          .cover,
                                                                    ),
                                                                  ),
                                                                ],
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                );
                                              },
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              )
                            : NoDataScreen(
                                text: 'no_notification_found'.tr,
                                showFooter: true,
                              )
                      : const Center(child: CircularProgressIndicator());
                },
              )
            : NotLoggedInScreen(
                callBack: (value) {
                  _loadData();
                  setState(() {});
                },
              ),
      ),
    );
  }
}

import 'package:friday_sa/features/order/controllers/order_controller.dart';
import 'package:friday_sa/features/rental_module/rental_order/controllers/taxi_order_controller.dart';
import 'package:friday_sa/features/rental_module/rental_order/widgets/trip_order_view_widget.dart';
import 'package:friday_sa/helper/auth_helper.dart';
import 'package:friday_sa/helper/responsive_helper.dart';
import 'package:friday_sa/helper/taxi_helper.dart';
import 'package:friday_sa/util/dimensions.dart';
import 'package:friday_sa/util/styles.dart';
import 'package:friday_sa/common/widgets/custom_app_bar.dart';
import 'package:friday_sa/common/widgets/menu_drawer.dart';
import 'package:friday_sa/features/order/widgets/guest_track_order_input_view_widget.dart';
import 'package:friday_sa/features/order/widgets/order_view_widget.dart';
import 'package:friday_sa/features/checkout/screens/order_successful_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key, this.index = 0, this.tabIndex = 0});
  final int? index;
  final int tabIndex;

  @override
  OrderScreenState createState() => OrderScreenState();
}

class OrderScreenState extends State<OrderScreen>
    with TickerProviderStateMixin {
  TabController? _tabController;
  bool _isLoggedIn = AuthHelper.isLoggedIn();
  List<String> type = ['orders', 'trips'];
  int selectTypeIndex = 0;
  bool haveTaxiModule = false;

  @override
  void initState() {
    super.initState();

    _tabController = TabController(length: 2, initialIndex: widget.tabIndex, vsync: this);
    selectTypeIndex = widget.index!;
    haveTaxiModule = TaxiHelper.haveTaxiModule();

    initCall();
  }

  void initCall() {
    if (AuthHelper.isLoggedIn()) {
      if (selectTypeIndex == 0) {
        Get.find<OrderController>().getRunningOrders(1);
        Get.find<OrderController>().getHistoryOrders(1);
      } else {
        Get.find<TaxiOrderController>().getTripList(1, isRunning: true);
        Get.find<TaxiOrderController>().getTripList(1, isRunning: false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    _isLoggedIn = AuthHelper.isLoggedIn();
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: haveTaxiModule && !ResponsiveHelper.isDesktop(context)
          ? null
          : CustomAppBar(
              title: 'my_orders'.tr,
              backButton: ResponsiveHelper.isDesktop(context),
            ),
      endDrawer: const MenuDrawer(),
      endDrawerEnableOpenDragGesture: false,
      body: SafeArea(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
          child: GetBuilder<OrderController>(
            builder: (orderController) {
              return Column(
              children: [
                haveTaxiModule && !ResponsiveHelper.isDesktop(context)
                    ? Container(
                        decoration: BoxDecoration(
                          color: Theme.of(context).cardColor,
                          boxShadow: [
                            BoxShadow(
                              color: Theme.of(
                                context,
                              ).disabledColor.withValues(alpha: 0.1),
                              blurRadius: 5,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: Dimensions.paddingSizeSmall,
                          vertical: Dimensions.paddingSizeSmall,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: Dimensions.paddingSizeSmall),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'my_orders'.tr,
                                  style: robotoBold.copyWith(
                                    fontSize: Dimensions.fontSizeLarge,
                                  ),
                                ),
                                IconButton(
                                  tooltip: 'Check Order Success',
                                  icon: Container(
                                    padding: const EdgeInsets.all(5),
                                    decoration: BoxDecoration(
                                      color: Theme.of(context).primaryColor.withValues(alpha: 0.12),
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      Icons.check_circle_outline,
                                      color: Theme.of(context).primaryColor,
                                      size: 20,
                                    ),
                                  ),
                                  onPressed: () {
                                    Get.to(() => const OrderSuccessfulScreen(
                                      orderID: 'test_debug',
                                      guestId: '',
                                    ));
                                  },
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: Dimensions.paddingSizeDefault,
                            ),
                            Container(
                              height: 46,
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: Theme.of(context).disabledColor.withValues(alpha: 0.06),
                                borderRadius: BorderRadius.circular(Dimensions.radiusLarge),
                              ),
                              child: Row(
                                children: List.generate(type.length, (index) {
                                  bool selected = index == selectTypeIndex;
                                  return Expanded(
                                    child: GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          selectTypeIndex = index;
                                        });
                                        initCall();
                                      },
                                      child: AnimatedContainer(
                                        duration: const Duration(milliseconds: 200),
                                        decoration: BoxDecoration(
                                          color: selected
                                              ? Theme.of(context).cardColor
                                              : Colors.transparent,
                                          borderRadius: BorderRadius.circular(Dimensions.radiusLarge - 2),
                                          boxShadow: selected
                                              ? [
                                                  BoxShadow(
                                                    color: Colors.black.withValues(alpha: 0.05),
                                                    blurRadius: 5,
                                                    offset: const Offset(0, 2),
                                                  ),
                                                ]
                                              : null,
                                        ),
                                        alignment: Alignment.center,
                                        child: Text(
                                          type[index].tr,
                                          style: robotoBold.copyWith(
                                            fontSize: Dimensions.fontSizeDefault,
                                            color: selected
                                                ? Theme.of(context).primaryColor
                                                : Theme.of(context).disabledColor,
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                }),
                              ),
                            ),
                          ],
                        ),
                      )
                    : const SizedBox(),
                _isLoggedIn
                    ? Expanded(
                        child: Column(
                          children: [
                            ResponsiveHelper.isDesktop(context)
                                ? Container(
                                    color: ResponsiveHelper.isDesktop(context)
                                        ? Theme.of(
                                            context,
                                          ).primaryColor.withValues(alpha: 0.1)
                                        : Colors.transparent,
                                    child: Column(
                                      children: [
                                        ResponsiveHelper.isDesktop(context)
                                            ? Center(
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                        top: Dimensions
                                                            .paddingSizeSmall,
                                                      ),
                                                  child: Text(
                                                    'my_orders'.tr,
                                                    style: robotoMedium,
                                                  ),
                                                ),
                                              )
                                            : const SizedBox(),
                                        Center(
                                          child: SizedBox(
                                            width: Dimensions.webMaxWidth,
                                            child: Align(
                                              alignment:
                                                  ResponsiveHelper.isDesktop(
                                                    context,
                                                  )
                                                  ? Alignment.centerLeft
                                                  : Alignment.center,
                                              child: Container(
                                                width:
                                                    ResponsiveHelper.isDesktop(
                                                      context,
                                                    )
                                                    ? 300
                                                    : Dimensions.webMaxWidth,
                                                color:
                                                    ResponsiveHelper.isDesktop(
                                                      context,
                                                    )
                                                    ? Colors.transparent
                                                    : Theme.of(
                                                        context,
                                                      ).cardColor,
child: TabBar(
                                                  controller: _tabController,
                                                  indicatorSize: TabBarIndicatorSize.label,
                                                  dividerColor: Colors.transparent,
                                                  indicatorColor: Theme.of(context).primaryColor,
                                                  indicatorWeight: 3,
                                                  labelColor: Theme.of(context).primaryColor,
                                                  unselectedLabelColor: Theme.of(context).disabledColor,
                                                  unselectedLabelStyle: robotoMedium.copyWith(
                                                    fontSize: Dimensions.fontSizeDefault,
                                                  ),
                                                  labelStyle: robotoBold.copyWith(
                                                    fontSize: Dimensions.fontSizeDefault,
                                                    color: Theme.of(context).primaryColor,
                                                  ),
                                                  tabs: [
                                                    Tab(text: 'running'.tr),
                                                    Tab(text: 'history'.tr),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                : Container(
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                      color: Theme.of(context).cardColor,
                                      border: Border(
                                        bottom: BorderSide(
                                          color: Theme.of(context).disabledColor.withValues(alpha: 0.15),
                                          width: 1,
                                        ),
                                      ),
                                    ),
                                    child: Align(
                                      alignment: Alignment.centerLeft,
                                      child: TabBar(
                                        controller: _tabController,
                                        isScrollable: haveTaxiModule ? true : false,
                                        padding: EdgeInsets.zero,
                                        tabAlignment: haveTaxiModule ? TabAlignment.start : null,
                                        indicatorSize: TabBarIndicatorSize.label,
                                        dividerColor: Colors.transparent,
                                        indicatorColor: Theme.of(context).primaryColor,
                                        indicatorWeight: 3,
                                        labelColor: Theme.of(context).primaryColor,
                                        unselectedLabelColor: Theme.of(context).disabledColor,
                                        unselectedLabelStyle: robotoMedium.copyWith(
                                          fontSize: Dimensions.fontSizeDefault,
                                        ),
                                        labelStyle: robotoBold.copyWith(
                                          fontSize: Dimensions.fontSizeDefault,
                                          color: Theme.of(context).primaryColor,
                                        ),
                                        tabs: [
                                          Tab(text: 'running'.tr),
                                          Tab(text: 'history'.tr),
                                        ],
                                      ),
                                    ),
                                  ),
                            selectTypeIndex == 0
                                ? Expanded(
                                    child: TabBarView(
                                      controller: _tabController,
                                      children: const [
                                        OrderViewWidget(isRunning: true),
                                        OrderViewWidget(isRunning: false),
                                      ],
                                    ),
                                  )
                                : Expanded(
                                    child: TabBarView(
                                      controller: _tabController,
                                      children: const [
                                        TripOrderViewWidget(isRunning: true),
                                        TripOrderViewWidget(isRunning: false),
                                      ],
                                    ),
                                  ),
                          ],
                        ),
                      )
                    : GuestTrackOrderInputViewWidget(
                        selectType: selectTypeIndex,
                      ),
              ],
            );
          },
        ),
      ),
    ),
  );
}
}

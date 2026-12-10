import 'dart:async';
import 'package:photo_view/photo_view.dart';
import 'package:friday_sa/features/auth/controllers/auth_controller.dart';
import 'package:friday_sa/features/splash/controllers/splash_controller.dart';
import 'package:friday_sa/features/order/controllers/order_controller.dart';
import 'package:friday_sa/features/order/domain/models/order_details_model.dart';
import 'package:friday_sa/features/order/domain/models/order_model.dart';
import 'package:friday_sa/features/location/domain/models/zone_response_model.dart';
import 'package:friday_sa/helper/address_helper.dart';
import 'package:friday_sa/helper/auth_helper.dart';
import 'package:friday_sa/helper/price_converter.dart';
import 'package:friday_sa/helper/responsive_helper.dart';
import 'package:friday_sa/helper/route_helper.dart';
import 'package:friday_sa/util/dimensions.dart';
import 'package:friday_sa/util/images.dart';
import 'package:friday_sa/util/styles.dart';
import 'package:friday_sa/common/widgets/confirmation_dialog.dart';
import 'package:friday_sa/common/widgets/custom_app_bar.dart';
import 'package:friday_sa/common/widgets/custom_button.dart';
import 'package:friday_sa/common/widgets/custom_dialog.dart';
import 'package:friday_sa/common/widgets/custom_snackbar.dart';
import 'package:friday_sa/common/widgets/footer_view.dart';
import 'package:friday_sa/common/widgets/menu_drawer.dart';
import 'package:friday_sa/features/checkout/widgets/offline_success_dialog.dart';
import 'package:friday_sa/features/order/widgets/cancellation_dialogue_widget.dart';
import 'package:friday_sa/features/order/widgets/order_calcuation_widget.dart';
import 'package:friday_sa/features/order/widgets/order_info_widget.dart';
import 'package:friday_sa/features/review/screens/rate_review_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrderDetailsScreen extends StatefulWidget {
  const OrderDetailsScreen({
    super.key,
    required this.orderModel,
    required this.orderId,
    this.fromNotification = false,
    this.fromOfflinePayment = false,
    this.contactNumber,
  });
  final OrderModel? orderModel;
  final int? orderId;
  final bool fromNotification;
  final bool fromOfflinePayment;
  final String? contactNumber;

  @override
  OrderDetailsScreenState createState() => OrderDetailsScreenState();
}

class OrderDetailsScreenState extends State<OrderDetailsScreen> {
  Timer? _timer;
  num? _maxCodOrderAmount;
  bool? _isCashOnDeliveryActive = false;
  final ScrollController scrollController = ScrollController();
  bool _isLoading = true;

  Future<void> _loadData(BuildContext context, bool reload) async {
    if (mounted) {
      setState(() {
        _isLoading = true;
      });
    }
    try {
      await Get.find<OrderController>()
          .trackOrder(
            widget.orderId.toString(),
            reload ? null : widget.orderModel,
            false,
            contactNumber: widget.contactNumber,
          )
          .then((value) {
            if (widget.fromOfflinePayment) {
              Future.delayed(const Duration(seconds: 2), () {
                if (mounted) {
                  showAnimatedDialog(
                    Get.context!,
                    OfflineSuccessDialog(orderId: widget.orderId),
                  );
                }
              });
            }
          });
      await Get.find<OrderController>().getOrderDetails(
        widget.orderId.toString(),
      );
    } catch (e) {
      debugPrint('Error loading order details: $e');
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _startApiCall() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 10), (timer) async {
      final orderController = Get.find<OrderController>();
      final String? orderStatus = orderController.trackModel?.orderStatus;
      if (orderStatus == 'delivered' ||
          orderStatus == 'canceled' ||
          orderStatus == 'failed' ||
          orderStatus == 'refund_requested' ||
          orderStatus == 'refund_request_canceled' ||
          orderStatus == 'refunded') {
        _timer?.cancel();
        return;
      }
      await orderController.timerTrackOrder(
        widget.orderId.toString(),
        contactNumber: widget.contactNumber,
      );
      final String? updatedStatus = orderController.trackModel?.orderStatus;
      if (updatedStatus == 'delivered' ||
          updatedStatus == 'canceled' ||
          updatedStatus == 'failed' ||
          updatedStatus == 'refunded') {
        _timer?.cancel();
      }
    });
  }

  @override
  void initState() {
    super.initState();

    _loadData(context, false);

    _startApiCall();
  }

  @override
  void dispose() {
    _timer?.cancel();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: Navigator.canPop(context),
      onPopInvokedWithResult: (didPop, result) async {
        if (widget.fromNotification || widget.fromOfflinePayment) {
          Get.offAllNamed(RouteHelper.getInitialRoute());
        } else {
          return;
        }
      },
      child: Scaffold(
        appBar: CustomAppBar(
          title: 'order_details'.tr,
          onBackPressed: () {
            if (widget.fromNotification || widget.fromOfflinePayment) {
              Get.offAllNamed(RouteHelper.getInitialRoute());
            } else {
              Get.back();
            }
          },
        ),
        endDrawer: const MenuDrawer(),
        endDrawerEnableOpenDragGesture: false,
        backgroundColor: Theme.of(context).colorScheme.surface,
        body: SafeArea(
          child: GetBuilder<OrderController>(
            builder: (orderController) {
              num deliveryCharge = 0;
              num itemsPrice = 0;
              num discount = 0;
              num couponDiscount = 0;
              num tax = 0;
              num addOns = 0;
              num dmTips = 0;
              num additionalCharge = 0;
              num extraPackagingCharge = 0;
              num referrerBonusAmount = 0;
              OrderModel? order = orderController.trackModel;
              bool parcel = false;
              bool prescriptionOrder = false;
              bool taxIncluded = false;
              bool ongoing = false;
              bool showChatPermission = true;
              if (orderController.orderDetails != null && order != null) {
                parcel = order.orderType == 'parcel';
                prescriptionOrder = order.prescriptionOrder!;
                deliveryCharge = order.deliveryCharge!;
                couponDiscount = order.couponDiscountAmount!;
                discount =
                    order.storeDiscountAmount! +
                    order.flashAdminDiscountAmount! +
                    order.flashStoreDiscountAmount!;
                tax = order.totalTaxAmount!;
                dmTips = order.dmTips!;
                taxIncluded = order.taxStatus!;
                additionalCharge = order.additionalCharge!;
                extraPackagingCharge = order.extraPackagingAmount!;
                referrerBonusAmount = order.referrerBonusAmount!;
                if (prescriptionOrder) {
                  num orderAmount = order.orderAmount ?? 0;
                  itemsPrice =
                      (orderAmount + discount) -
                      ((taxIncluded ? 0 : tax) + deliveryCharge) -
                      dmTips -
                      additionalCharge;
                } else {
                  for (OrderDetailsModel orderDetails
                      in orderController.orderDetails!) {
                    for (AddOn addOn in orderDetails.addOns!) {
                      addOns = addOns + (addOn.price! * addOn.quantity!);
                    }
                    itemsPrice =
                        itemsPrice +
                        (orderDetails.price! * orderDetails.quantity!);
                  }
                }

                if (!parcel && order.store != null) {
                  for (ZoneData zData
                      in AddressHelper.getUserAddressFromSharedPref()!
                          .zoneData!) {
                    if (zData.id == order.store!.zoneId) {
                      _isCashOnDeliveryActive = zData.cashOnDelivery;
                    }
                    for (Modules m in zData.modules!) {
                      if (m.id == order.store!.moduleId) {
                        _maxCodOrderAmount = m.pivot!.maximumCodOrderAmount;
                        break;
                      }
                    }
                  }
                }

                if (order.store != null) {
                  if (order.store!.storeBusinessModel == 'commission') {
                    showChatPermission = true;
                  } else if (order.store!.storeSubscription != null &&
                      order.store!.storeBusinessModel == 'subscription') {
                    showChatPermission =
                        order.store!.storeSubscription!.chat == 1;
                  } else {
                    showChatPermission = false;
                  }
                } else {
                  showChatPermission = AuthHelper.isLoggedIn();
                }

                ongoing =
                    order.orderStatus != 'delivered' &&
                    order.orderStatus != 'failed' &&
                    order.orderStatus != 'canceled' &&
                    order.orderStatus != 'refund_requested' &&
                    order.orderStatus != 'refunded' &&
                    order.orderStatus != 'refund_request_canceled';
              }
              num subTotal = itemsPrice + addOns;
              num total =
                  itemsPrice +
                  addOns -
                  discount +
                  (taxIncluded ? 0 : tax) +
                  deliveryCharge -
                  couponDiscount +
                  dmTips +
                  additionalCharge +
                  extraPackagingCharge -
                  referrerBonusAmount;

              return orderController.orderDetails != null &&
                      order != null &&
                      orderController.trackModel != null
                  ? Column(
                      children: [
                        ResponsiveHelper.isDesktop(context)
                            ? Container(
                                height: 64,
                                color: Theme.of(
                                  context,
                                ).primaryColor.withValues(alpha: 0.10),
                                child: Center(
                                  child: Text(
                                    'order_details'.tr,
                                    style: robotoMedium,
                                  ),
                                ),
                              )
                            : const SizedBox(),
                        Expanded(
                          child: RefreshIndicator(
                            onRefresh: () async {
                              await _loadData(context, true);
                            },
                            child: SingleChildScrollView(
                              controller: scrollController,
                              physics: const ClampingScrollPhysics(),
                              child: FooterView(
                                child: SizedBox(
                                  width: Dimensions.webMaxWidth,
                                  child: Column(
                                    children: [
                                      ResponsiveHelper.isDesktop(context)
                                          ? Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Expanded(
                                                  flex: 6,
                                                  child: OrderInfoWidget(
                                                    order: order,
                                                    ongoing: ongoing,
                                                    parcel: parcel,
                                                    prescriptionOrder:
                                                        prescriptionOrder,
                                                    timerCancel: () =>
                                                        _timer?.cancel(),
                                                    startApiCall: _startApiCall,
                                                    orderController:
                                                        orderController,
                                                    showChatPermission:
                                                        showChatPermission,
                                                  ),
                                                ),
                                                const SizedBox(
                                                  width: Dimensions
                                                      .paddingSizeLarge,
                                                ),
                                                Expanded(
                                                  flex: 4,
                                                  child: OrderCalculationWidget(
                                                    orderController:
                                                        orderController,
                                                    order: order,
                                                    ongoing: ongoing,
                                                    parcel: parcel,
                                                    prescriptionOrder:
                                                        prescriptionOrder,
                                                    deliveryCharge:
                                                        deliveryCharge,
                                                    itemsPrice: itemsPrice,
                                                    discount: discount,
                                                    couponDiscount:
                                                        couponDiscount,
                                                    tax: tax,
                                                    addOns: addOns,
                                                    dmTips: dmTips,
                                                    taxIncluded: taxIncluded,
                                                    subTotal: subTotal,
                                                    total: total,
                                                    bottomView: _bottomView(
                                                      orderController,
                                                      order,
                                                      parcel,
                                                      total,
                                                    ),
                                                    extraPackagingAmount:
                                                        extraPackagingCharge,
                                                    referrerBonusAmount:
                                                        referrerBonusAmount,
                                                    timerCancel: () =>
                                                        _timer?.cancel(),
                                                    startApiCall: _startApiCall,
                                                  ),
                                                ),
                                              ],
                                            )
                                          : const SizedBox(),
                                      ResponsiveHelper.isDesktop(context)
                                          ? const SizedBox()
                                          : OrderInfoWidget(
                                              order: order,
                                              ongoing: ongoing,
                                              parcel: parcel,
                                              prescriptionOrder:
                                                  prescriptionOrder,
                                              timerCancel: () =>
                                                  _timer?.cancel(),
                                              startApiCall: _startApiCall,
                                              orderController: orderController,
                                              showChatPermission:
                                                  showChatPermission,
                                            ),
                                      ResponsiveHelper.isDesktop(context)
                                          ? const SizedBox()
                                          : OrderCalculationWidget(
                                              orderController: orderController,
                                              order: order,
                                              ongoing: ongoing,
                                              parcel: parcel,
                                              prescriptionOrder:
                                                  prescriptionOrder,
                                              deliveryCharge: deliveryCharge,
                                              itemsPrice: itemsPrice,
                                              discount: discount,
                                              couponDiscount: couponDiscount,
                                              tax: tax,
                                              addOns: addOns,
                                              dmTips: dmTips,
                                              taxIncluded: taxIncluded,
                                              subTotal: subTotal,
                                              total: total,
                                              bottomView: _bottomView(
                                                orderController,
                                                order,
                                                parcel,
                                                total,
                                              ),
                                              extraPackagingAmount:
                                                  extraPackagingCharge,
                                              referrerBonusAmount:
                                                  referrerBonusAmount,
                                              timerCancel: () =>
                                                  _timer?.cancel(),
                                              startApiCall: _startApiCall,
                                            ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        ResponsiveHelper.isDesktop(context)
                            ? const SizedBox()
                            : _bottomView(
                                orderController,
                                order,
                                parcel,
                                total,
                              ),
                      ],
                    )
                  : (_isLoading || orderController.isLoading)
                  ? const Center(child: CircularProgressIndicator())
                  : Center(
                      child: SingleChildScrollView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.all(
                          Dimensions.paddingSizeDefault,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Image.asset(
                              Images.noDataFound,
                              width: 140,
                              height: 140,
                              fit: BoxFit.contain,
                            ),
                            const SizedBox(height: Dimensions.paddingSizeLarge),
                            Text(
                              'no_data_found'.tr,
                              style: robotoBold.copyWith(
                                fontSize: Dimensions.fontSizeLarge,
                                color: Theme.of(
                                  context,
                                ).textTheme.bodyLarge?.color,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: Dimensions.paddingSizeSmall),
                            Text(
                              'no_internet_connection_description'.tr,
                              style: robotoRegular.copyWith(
                                fontSize: Dimensions.fontSizeSmall,
                                color: Theme.of(context).disabledColor,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(
                              height: Dimensions.paddingSizeExtraLarge,
                            ),
                            CustomButton(
                              buttonText: 'retry'.tr,
                              width: 130,
                              height: 42,
                              radius: Dimensions.radiusDefault,
                              onPressed: () => _loadData(context, true),
                            ),
                          ],
                        ),
                      ),
                    );
            },
          ),
        ),
      ),
    );
  }

  void openDialog(BuildContext context, String imageUrl) => showDialog(
    context: context,
    builder: (BuildContext context) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Dimensions.radiusLarge),
        ),
        child: Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(Dimensions.radiusLarge),
              child: PhotoView(
                tightMode: true,
                imageProvider: NetworkImage(imageUrl),
                heroAttributes: PhotoViewHeroAttributes(tag: imageUrl),
              ),
            ),
            Positioned(
              top: 0,
              right: 0,
              child: IconButton(
                splashRadius: 5,
                onPressed: Get.back,
                icon: const Icon(Icons.cancel, color: Colors.red),
              ),
            ),
          ],
        ),
      );
    },
  );

  Widget _bottomView(
    OrderController orderController,
    OrderModel order,
    bool parcel,
    num totalPrice,
  ) {
    bool showTrack =
        ((order.orderStatus == 'pending' &&
            order.paymentMethod != 'digital_payment') ||
        order.orderStatus == 'accepted' ||
        order.orderStatus == 'confirmed' ||
        order.orderStatus == 'processing' ||
        order.orderStatus == 'handover' ||
        order.orderStatus == 'picked_up');
    bool showCod =
        (order.orderStatus == 'pending' &&
        order.paymentStatus == 'unpaid' &&
        order.paymentMethod == 'digital_payment' &&
        _isCashOnDeliveryActive! &&
        (order.store != null ? order.store!.cashPaymentPermission == 1 : true));
    bool showCancel =
        (order.orderStatus == 'pending' &&
        (Get.find<AuthController>().isLoggedIn()
            ? true
            : (orderController.orderDetails != null &&
                      orderController.orderDetails!.isNotEmpty &&
                      orderController.orderDetails?[0].isGuest == 1
                  ? true
                  : false)));

    return Column(
      children: [
        !orderController.showCancelled
            ? Center(
                child: Container(
                  width: Dimensions.webMaxWidth,
                  padding: ResponsiveHelper.isDesktop(context)
                      ? EdgeInsets.zero
                      : const EdgeInsets.symmetric(
                          horizontal: Dimensions.paddingSizeSmall,
                          vertical: Dimensions.paddingSizeSmall,
                        ),
                  child: Row(
                    children: [
                      showTrack
                          ? Expanded(
                              child: CustomButton(
                                buttonText: parcel
                                    ? 'track_delivery'.tr
                                    : 'track_order'.tr,
                                height: 48,
                                fontSize: Dimensions.fontSizeDefault,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                radius: Dimensions.radiusDefault,
                                onPressed: () async {
                                  _timer?.cancel();
                                  await Get.toNamed(
                                    RouteHelper.getOrderTrackingRoute(
                                      order.id,
                                      widget.contactNumber,
                                    ),
                                  )?.whenComplete(_startApiCall);
                                },
                              ),
                            )
                          : const SizedBox(),
                      showCod
                          ? Expanded(
                              child: Padding(
                                padding: EdgeInsetsDirectional.only(
                                  start: showTrack
                                      ? Dimensions.paddingSizeSmall
                                      : 0,
                                ),
                                child: CustomButton(
                                  buttonText: 'switch_to_cod'.tr,
                                  height: 48,
                                  fontSize: Dimensions.fontSizeSmall,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  radius: Dimensions.radiusDefault,
                                  onPressed: () {
                                    Get.dialog(
                                      ConfirmationDialog(
                                        icon: Images.warning,
                                        description:
                                            'are_you_sure_to_switch'.tr,
                                        onYesPressed: () {
                                          if ((((_maxCodOrderAmount != null &&
                                                          totalPrice <
                                                              _maxCodOrderAmount!) ||
                                                      _maxCodOrderAmount ==
                                                          null ||
                                                      _maxCodOrderAmount ==
                                                          0) &&
                                                  !parcel) ||
                                              parcel) {
                                            orderController.switchToCOD(
                                              order.id.toString(),
                                            );
                                          } else {
                                            if (Get.isDialogOpen!) {
                                              Get.back();
                                            }
                                            showCustomSnackBar(
                                              '${'you_cant_order_more_then'.tr} ${PriceConverter.convertPrice(_maxCodOrderAmount)} ${'in_cash_on_delivery'.tr}',
                                            );
                                          }
                                        },
                                      ),
                                    );
                                  },
                                ),
                              ),
                            )
                          : const SizedBox(),
                      showCancel
                          ? Expanded(
                              child: Padding(
                                padding: EdgeInsetsDirectional.only(
                                  start: (showTrack || showCod)
                                      ? Dimensions.paddingSizeSmall
                                      : 0,
                                ),
                                child: TextButton(
                                  style: TextButton.styleFrom(
                                    backgroundColor: Theme.of(
                                      context,
                                    ).cardColor,
                                    minimumSize: const Size(1, 48),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: Dimensions.paddingSizeSmall,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(
                                        Dimensions.radiusDefault,
                                      ),
                                      side: BorderSide(
                                        width: 1.2,
                                        color: Theme.of(context).primaryColor,
                                      ),
                                    ),
                                  ),
                                  onPressed: () {
                                    orderController.setOrderCancelReason('');
                                    Get.dialog(
                                      CancellationDialogueWidget(
                                        orderId: order.id,
                                        contactNumber: widget.contactNumber,
                                      ),
                                    );
                                  },
                                  child: Text(
                                    parcel
                                        ? 'cancel_delivery'.tr
                                        : 'cancel_order'.tr,
                                    textAlign: TextAlign.center,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: robotoBold.copyWith(
                                      color: Theme.of(context).primaryColor,
                                      fontSize: Dimensions.fontSizeDefault,
                                    ),
                                  ),
                                ),
                              ),
                            )
                          : const SizedBox(),
                    ],
                  ),
                ),
              )
            : Center(
                child: Container(
                  width: Dimensions.webMaxWidth,
                  height: 50,
                  margin: ResponsiveHelper.isDesktop(context)
                      ? null
                      : const EdgeInsets.all(Dimensions.paddingSizeSmall),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    border: Border.all(
                      width: 2,
                      color: Theme.of(context).primaryColor,
                    ),
                    borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                  ),
                  child: Text(
                    'order_cancelled'.tr,
                    style: robotoMedium.copyWith(
                      color: Theme.of(context).primaryColor,
                    ),
                  ),
                ),
              ),
        !AuthHelper.isGuestLoggedIn() &&
                (order.orderStatus == 'delivered' &&
                    (parcel
                        ? order.deliveryMan != null
                        : (orderController.orderDetails!.isNotEmpty &&
                              orderController.orderDetails![0].itemCampaignId ==
                                  null)))
            ? Center(
                child: Container(
                  width: Dimensions.webMaxWidth,
                  padding: ResponsiveHelper.isDesktop(context)
                      ? null
                      : const EdgeInsets.all(Dimensions.paddingSizeSmall),
                  child: CustomButton(
                    buttonText: 'review'.tr,
                    onPressed: () {
                      List<OrderDetailsModel> orderDetailsList = [];
                      List<int?> orderDetailsIdList = [];
                      for (var orderDetail in orderController.orderDetails!) {
                        if (!orderDetailsIdList.contains(
                          orderDetail.itemDetails!.id,
                        )) {
                          orderDetailsList.add(orderDetail);
                          orderDetailsIdList.add(orderDetail.itemDetails!.id);
                        }
                      }
                      Get.toNamed(
                        RouteHelper.getReviewRoute(),
                        arguments: RateReviewScreen(
                          orderDetailsList: orderDetailsList,
                          deliveryMan: order.deliveryMan,
                          orderID: order.id,
                        ),
                      );
                    },
                  ),
                ),
              )
            : const SizedBox(),
        (order.orderStatus == 'failed' &&
                Get.find<SplashController>().configModel!.cashOnDelivery! &&
                (order.store != null
                    ? order.store!.cashPaymentPermission == 1
                    : true))
            ? Center(
                child: Container(
                  width: Dimensions.webMaxWidth,
                  padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                  child: CustomButton(
                    buttonText: 'switch_to_cash_on_delivery'.tr,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    onPressed: () {
                      Get.dialog(
                        ConfirmationDialog(
                          icon: Images.warning,
                          description: 'are_you_sure_to_switch'.tr,
                          onYesPressed: () {
                            orderController
                                .switchToCOD(order.id.toString())
                                .then((isSuccess) {
                                  Get.back();
                                  if (isSuccess) {
                                    Get.back();
                                  }
                                });
                          },
                        ),
                      );
                    },
                  ),
                ),
              )
            : const SizedBox(),
      ],
    );
  }
}
